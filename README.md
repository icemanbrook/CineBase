# CineBase

CineBase is a movie database web app inspired by TMDB. The backend is built in C++ with raw Winsock2 sockets and SQLite (no frameworks); the frontend is vanilla HTML/CSS/JS. Features genre-based browsing (Romance, Action, Thriller), live search, and a detail view with cast, director, ratings, and user reviews. 50 movies, 5 REST endpoints.

## Features

- 50 movies across 3 genres — Romance, Action, Thriller
- Live search with debounced input
- Movie detail view with cast, director, runtime, and rating
- User reviews embedded per movie
- Dark, cinematic UI with genre-coded colors
- Zero external dependencies — pure C++ backend, vanilla JS frontend

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | C++ (Winsock2 sockets, raw HTTP server) |
| Database | SQLite 3 (embedded, single file) |
| Frontend | HTML / CSS / JavaScript (Fetch API) |

## API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/movies/popular` | All movies sorted by rating |
| GET | `/api/movies/search?q=...` | Search movies by title |
| GET | `/api/movies/genre/:genre` | Filter movies by genre |
| GET | `/api/movies/:id` | Movie details with embedded reviews |
| GET | `/api/genres` | List of all genres |

## Getting Started

### Prerequisites

- [MinGW-w64](https://www.mingw-w64.org/) (provides `g++` and `gcc`)
- [SQLite CLI](https://www.sqlite.org/download.html)

Verify both are installed:

```bash
g++ --version
sqlite3 --version
```

### Setup & Run

1. Clone the repository:
   ```bash
   git clone https://github.com/icemanbrook/CineBase.git
   cd CineBase
   ```

2. Run the build script:
   ```bash
   build.bat
   ```

   This will:
   - Seed the SQLite database from `db/seed.sql`
   - Compile `sqlite3.c` and `server.cpp`
   - Start the server at `http://localhost:8080`

3. Open your browser and visit:
   ```
   http://localhost:8080
   ```

## Project Structure

```
CineBase/
├── build.bat           # One-step build & run script
├── db/
│   ├── seed.sql         # Database schema + 50 movies + reviews
│   ├── sqlite3.c
│   └── sqlite3.h
├── src/
│   └── server.cpp       # C++ HTTP server
└── public/
    └── index.html       # Frontend (HTML/CSS/JS)
```

## License

This project was developed as part of an academic mini-project for educational purposes.
