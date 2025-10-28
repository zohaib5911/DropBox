# Simple DropBox (Socket-based Client/Server)

This small project implements a basic client-server file storage system using TCP sockets in C. It provides signup/login, upload, download, list, and delete operations for user-specific file storage.

Files
- `Server.c` — multithreaded server (pthreads) handling authentication and per-user file operations.
- `Client.c` — client that connects to the server and provides a simple interactive CLI for commands.
- `users.txt` — plain text database of users (created/used by the server).
- `database/` — directory where per-user folders and files are stored.

Requirements
- Linux (or POSIX-compatible OS)
- gcc (or compatible C compiler)
- make

Build
1. From the project root, run:

   make all

This will produce two executables: `server` and `client`.

Makefile targets
- `make all` — build both `server` and `client`.
- `make server` — build server only.
- `make client` — build client only.
- `make create-db` — create the `database/` directory.
- `make run-server` — run `./server` (creates `database/` first).
- `make run-client` — run `./client`.
- `make clean` — remove build artifacts.

Run
1. Start the server in one terminal:

   ./server

   The server listens on port 8080 and will create `users.txt` and `database/` (if missing).

2. In another terminal, start the client:

   ./client

3. Use the client interactive prompt to Signup (S) or Login (L). After authentication, use commands:

- `$UPLOAD$/path/to/local/file` — upload a local file to your user folder on server.
- `$DOWNLOAD$/filename` — download a file from your user folder (saved to `~/Downloads`).
- `$LIST` — list files stored for your user (shows filename and size).
- `$DELETE$/filename` — delete a file from your user folder.

Notes & Troubleshooting
- Default server address: `127.0.0.1`, port `8080` (both client and server use these by default).
- Ensure the `database/` directory is writable by the user running the server. You can create it explicitly:

  mkdir -p database

- If you change ports or addresses, update `PORT` in both `Server.c` and `Client.c` and recompile.
- The server stores users in `users.txt` in the format: `username password storage`.


