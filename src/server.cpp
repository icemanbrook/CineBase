// CineBase server.cpp
// This is the backend server of the project.
// It works like a small TMDB-style API server.

// Standard input/output
#include <iostream>

// Strings
#include <string>

// String streams for building JSON and parsing requests
#include <sstream>

// C string functions
#include <cstring>

// Character handling
#include <cctype>

// Windows socket libraries
// These are used to create the server and communicate over TCP
#include <winsock2.h>
#include <ws2tcpip.h>

// Link Winsock library automatically
#pragma comment(lib, "ws2_32.lib")

// SQLite database library
// This allows the server to read movie data from the database
#include "sqlite3.h"

#define PORT 8080   // Server runs on port 8080

// Global database pointer
// This will hold the connection to the SQLite database
sqlite3* db;

// Base directory of the project
// Used so the program can find files correctly
std::string g_base;

// Returns the full path of a file by adding the relative path to base path
std::string base_path(const std::string& rel) { 
    return g_base + rel; 
}

// Opens the database and checks if movie records exist
void init_db() {
    // Path to database file
    std::string path = base_path("db\\movies.db");

    std::cout << "Opening DB: " << path << "\n";

    // Open the SQLite database
    if (sqlite3_open(path.c_str(), &db) != SQLITE_OK) {
        std::cerr << "DB open error: " << sqlite3_errmsg(db) << "\n";
        exit(1); // Stop program if database cannot be opened
    }

    // Statement pointer for SQL query
    sqlite3_stmt* s;

    // Count how many movies are stored in the database
    // [cast] is written in brackets because CAST is a reserved SQL keyword
    if (sqlite3_prepare_v2(db, "SELECT COUNT(*) FROM movies;", -1, &s, nullptr) != SQLITE_OK) {
        std::cerr << "Count error: " << sqlite3_errmsg(db) << "\n";
        exit(1);
    }

    int n = 0;

    // Run the query and get the movie count
    if (sqlite3_step(s) == SQLITE_ROW)
        n = sqlite3_column_int(s, 0);

    // Free memory used by the SQL statement
    sqlite3_finalize(s);

    std::cout << "DB opened — " << n << " movies.\n";

    // If no movies exist, stop the program
    if (n == 0) { 
        std::cerr << "ERROR: 0 movies!\n"; 
        exit(1); 
    }
}

// Escapes special characters so they can be safely used in JSON
std::string esc(const std::string& s) {
    std::string o;

    for (char c : s) {
        if      (c=='"')  o += "\\\"";  // Escape quotation marks
        else if (c=='\\') o += "\\\\";  // Escape backslash
        else if (c=='\n') o += "\\n";    // Escape newline
        else if (c=='\r') o += "\\r";    // Escape carriage return
        else if (c=='\t') o += "\\t";    // Escape tab
        else              o += c;       // Keep normal characters as they are
    }

    return o;
}

// Gets text from a SQLite column
std::string col(sqlite3_stmt* s, int i) {
    const char* v = (const char*)sqlite3_column_text(s, i);
    return v ? v : "";
}

// Converts one movie row from the database into JSON format
// Column order:
// 0=id, 1=title, 2=year, 3=rating, 4=genre, 5=plot, 6=cast, 7=director, 8=duration
std::string movie_row(sqlite3_stmt* s) {
    std::ostringstream j;

    j << "{"
      << "\"id\":"          << sqlite3_column_int(s, 0)    << ","
      << "\"title\":\""     << esc(col(s, 1))              << "\","
      << "\"year\":"        << sqlite3_column_int(s, 2)    << ","
      << "\"rating\":"      << sqlite3_column_double(s, 3) << ","
      << "\"genre\":\""     << esc(col(s, 4))              << "\","
      << "\"plot\":\""      << esc(col(s, 5))              << "\","
      << "\"cast\":\""      << esc(col(s, 6))              << "\","
      << "\"director\":\""  << esc(col(s, 7))              << "\","
      << "\"duration\":"    << sqlite3_column_int(s, 8)
      << "}";

    return j.str();
}

// Converts one hexadecimal character into its integer value
// Used while decoding URL-encoded text
static int hx(char c) {
    if (c>='0'&&c<='9') return c-'0';
    if (c>='a'&&c<='f') return c-'a'+10;
    if (c>='A'&&c<='F') return c-'A'+10;
    return -1;
}

// Decodes URL-encoded strings
// Example: hello%20world -> hello world
std::string url_decode(const std::string& s) {
    std::string o;

    for (size_t i = 0; i < s.size(); ++i) {
        if (s[i]=='+') {
            o += ' ';   // In URLs, + often means space
        }
        else if (s[i]=='%' && i+2<s.size() && hx(s[i+1])>=0 && hx(s[i+2])>=0) {
            // Decode %xx hex value into a character
            o += (char)((hx(s[i+1])<<4)|hx(s[i+2]));
            i += 2;
        } 
        else {
            o += s[i];
        }
    }

    return o;
}

// Extracts the value of a query parameter from the URL
// Example: /search?q=batman  -> q = batman
std::string qparam(const std::string& path, const std::string& key) {
    std::string k = key + "=";
    size_t p = path.find(k);

    if (p==std::string::npos) return "";

    p += k.size();
    size_t e = path.find('&', p);

    return url_decode(path.substr(p, e==std::string::npos ? std::string::npos : e-p));
}

// SQL query used to select movie columns from the database
// [cast] is written in brackets because CAST is a reserved keyword
#define MOVIE_SELECT \
    "SELECT id,title,year,rating,genre,plot,[cast],director,duration FROM movies "

// Converts a list of database rows into a JSON array
std::string run_list(sqlite3_stmt* s) {
    std::ostringstream j;
    j << "[";

    bool first = true;

    while (sqlite3_step(s) == SQLITE_ROW) {
        if (!first) j << ",";
        j << movie_row(s);   // Convert one row to JSON
        first = false;
    }

    j << "]";
    sqlite3_finalize(s);     // Free statement after use
    return j.str();
}

// Returns all movies sorted by highest rating
std::string get_popular() {
    sqlite3_stmt* s;

    int rc = sqlite3_prepare_v2(db, MOVIE_SELECT "ORDER BY rating DESC;", -1, &s, nullptr);
    if (rc != SQLITE_OK) {
        std::cerr << "popular err: " << sqlite3_errmsg(db) << "\n";
        return "[]";
    }

    return run_list(s);
}

// Searches movies by title using a LIKE query
std::string search_movies(const std::string& q) {
    sqlite3_stmt* s;

    sqlite3_prepare_v2(db, MOVIE_SELECT "WHERE LOWER(title) LIKE LOWER(?) ORDER BY rating DESC;", -1, &s, nullptr);

    // Search pattern like %keyword%
    std::string pat = "%" + q + "%";

    // Bind the search string safely into the SQL query
    sqlite3_bind_text(s, 1, pat.c_str(), -1, SQLITE_TRANSIENT);

    return run_list(s);
}

// Returns movies of a particular genre
std::string get_by_genre(const std::string& g) {
    sqlite3_stmt* s;

    sqlite3_prepare_v2(db, MOVIE_SELECT "WHERE LOWER(genre)=LOWER(?) ORDER BY rating DESC;", -1, &s, nullptr);
    sqlite3_bind_text(s, 1, g.c_str(), -1, SQLITE_TRANSIENT);

    return run_list(s);
}

// Returns all unique genres from the database
std::string get_genres() {
    sqlite3_stmt* s;

    sqlite3_prepare_v2(db, "SELECT DISTINCT genre FROM movies ORDER BY genre;", -1, &s, nullptr);

    std::ostringstream j;
    j << "[";

    bool first = true;

    while (sqlite3_step(s) == SQLITE_ROW) {
        if (!first) j << ",";
        j << "\"" << esc(col(s, 0)) << "\"";
        first = false;
    }

    j << "]";
    sqlite3_finalize(s);
    return j.str();
}

// Returns a single movie with all its details and reviews
std::string get_movie(int id) {
    sqlite3_stmt* s;

    // Get movie details by ID
    sqlite3_prepare_v2(db, MOVIE_SELECT "WHERE id=?;", -1, &s, nullptr);
    sqlite3_bind_int(s, 1, id);

    // If no movie is found, return error JSON
    if (sqlite3_step(s) != SQLITE_ROW) {
        sqlite3_finalize(s);
        return "{\"error\":\"not found\"}";
    }

    std::ostringstream j;
    j << "{"
      << "\"id\":"         << sqlite3_column_int(s, 0)    << ","
      << "\"title\":\""    << esc(col(s, 1))              << "\","
      << "\"year\":"       << sqlite3_column_int(s, 2)    << ","
      << "\"rating\":"     << sqlite3_column_double(s, 3) << ","
      << "\"genre\":\""    << esc(col(s, 4))              << "\","
      << "\"plot\":\""     << esc(col(s, 5))              << "\","
      << "\"cast\":\""     << esc(col(s, 6))              << "\","
      << "\"director\":\"" << esc(col(s, 7))              << "\","
      << "\"duration\":"   << sqlite3_column_int(s, 8)    << ","
      << "\"reviews\":[";

    sqlite3_finalize(s); // Movie query finished

    // Now fetch reviews for this movie
    sqlite3_stmt* r;
    sqlite3_prepare_v2(db, "SELECT author,stars,body FROM reviews WHERE movie_id=?;", -1, &r, nullptr);
    sqlite3_bind_int(r, 1, id);

    bool first = true;

    while (sqlite3_step(r) == SQLITE_ROW) {
        if (!first) j << ",";

        j << "{\"author\":\"" << esc(col(r,0)) << "\","
          << "\"stars\":"     << sqlite3_column_int(r,1)  << ","
          << "\"body\":\""    << esc(col(r,2)) << "\"}";

        first = false;
    }

    sqlite3_finalize(r);

    j << "]}";
    return j.str();
}

// Returns a normal HTTP 200 response with JSON body
std::string ok_json(const std::string& b) {
    return "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\n"
           "Access-Control-Allow-Origin: *\r\nConnection: close\r\n"
           "Content-Length: " + std::to_string(b.size()) + "\r\n\r\n" + b;
}

// Returns a normal HTTP 200 response with HTML body
std::string ok_html(const std::string& b) {
    return "HTTP/1.1 200 OK\r\nContent-Type: text/html; charset=utf-8\r\nConnection: close\r\n"
           "Content-Length: " + std::to_string(b.size()) + "\r\n\r\n" + b;
}

// Returns 404 response when route is invalid
std::string not_found() {
    std::string b = "{\"error\":\"not found\"}";
    return "HTTP/1.1 404 Not Found\r\nContent-Type: application/json\r\n"
           "Content-Length: " + std::to_string(b.size()) + "\r\n\r\n" + b;
}

// Reads an entire file from disk and returns its content as a string
std::string read_file(const std::string& p) {
    FILE* f = fopen(p.c_str(), "rb");
    if (!f) { 
        std::cerr << "Cannot open: " << p << "\n"; 
        return ""; 
    }

    fseek(f, 0, SEEK_END);
    long len = ftell(f);
    rewind(f);

    std::string c(len, '\0');
    fread(&c[0], 1, len, f);
    fclose(f);

    return c;
}

// Handles one HTTP request and decides which route to respond to
std::string handle(const std::string& req) {
    std::istringstream ss(req);

    std::string method, path;
    ss >> method >> path;

    std::cout << method << " " << path << "\n";

    // Remove query string from route
    std::string route = path;
    size_t qp = route.find('?');
    if (qp != std::string::npos) route = route.substr(0, qp);

    // Serve homepage
    if (route == "/" || route == "/index.html") {
        std::string html = read_file(base_path("public\\index.html"));
        return html.empty() ? not_found() : ok_html(html);
    }

    // Ignore favicon requests
    if (route == "/favicon.ico")              return not_found();

    // Return popular movies
    if (route == "/api/movies/popular")       return ok_json(get_popular());

    // Search movies using q parameter
    if (route == "/api/movies/search")        return ok_json(search_movies(qparam(path, "q")));

    // Return all genres
    if (route == "/api/genres")               return ok_json(get_genres());

    // Get movies by genre
    if (route.find("/api/movies/genre/") == 0)
        return ok_json(get_by_genre(url_decode(route.substr(18))));

    // Get one movie by ID
    if (route.find("/api/movies/") == 0) {
        try { 
            return ok_json(get_movie(std::stoi(route.substr(12)))); 
        } catch (...) {}
    }

    // If no route matches, return 404
    return not_found();
}

// Main function: starts the server
int main(int argc, char* argv[]) {
    // Find the folder where the executable is located
    std::string exe = argv[0];
    for (char& c : exe) if (c=='/') c='\\';

    size_t last = exe.rfind('\\');
    g_base = (last != std::string::npos) ? exe.substr(0, last+1) : ".\\";

    std::cout << "Base dir: " << g_base << "\n";

    // Start Windows socket system
    WSADATA wsa;
    WSAStartup(MAKEWORD(2,2), &wsa);

    // Open database
    init_db();

    // Create server socket
    SOCKET srv = socket(AF_INET, SOCK_STREAM, 0);

    // Allow address reuse
    int opt = 1;
    setsockopt(srv, SOL_SOCKET, SO_REUSEADDR, (char*)&opt, sizeof(opt));

    // Set up server address
    sockaddr_in addr{};
    addr.sin_family = AF_INET;
    addr.sin_addr.s_addr = INADDR_ANY;
    addr.sin_port = htons(PORT);

    // Bind socket to port
    bind(srv, (sockaddr*)&addr, sizeof(addr));

    // Start listening for client connections
    listen(srv, 10);

    std::cout << "Server at http://localhost:" << PORT << "\n";

    // Main server loop
    while (true) {
        // Accept a client connection
        SOCKET cli = accept(srv, nullptr, nullptr);
        if (cli == INVALID_SOCKET) continue;

        // Receive HTTP request
        char buf[8192] = {};
        recv(cli, buf, sizeof(buf)-1, 0);

        // Handle request and create response
        std::string resp = handle(std::string(buf));

        // Send response back to client
        send(cli, resp.c_str(), (int)resp.size(), 0);

        // Close client connection
        closesocket(cli);
    }

    // Cleanup
    sqlite3_close(db);
    WSACleanup();
    return 0;
}