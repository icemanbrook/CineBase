@echo off
cd /d "%~dp0"
echo === CineBase Build Script ===

echo [1/3] Seeding database...
if exist db\movies.db del db\movies.db
sqlite3 db/movies.db ".read db/seed.sql"
if %errorlevel% neq 0 ( echo FAILED: database & pause & exit /b 1 )
for /f %%i in ('sqlite3 db/movies.db "SELECT COUNT(*) FROM movies;"') do set CNT=%%i
echo     OK — %CNT% movies in database.

echo [2/3] Compiling...
gcc -c db/sqlite3.c -o db/sqlite3.o -I db
if %errorlevel% neq 0 ( echo FAILED: sqlite3 compile & pause & exit /b 1 )
g++ src/server.cpp db/sqlite3.o -o server.exe -lws2_32 -I db
if %errorlevel% neq 0 ( echo FAILED: server compile & pause & exit /b 1 )
echo     OK — server.exe ready.

echo [3/3] Starting server at http://localhost:8080
server.exe
