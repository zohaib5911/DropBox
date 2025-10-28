CC = gcc
CFLAGS = -Wall -Wextra -pthread

SERVER_SRC = Server.c
CLIENT_SRC = Client.c

all: server client

server: $(SERVER_SRC)
	$(CC) $(CFLAGS) -o server $(SERVER_SRC)

client: $(CLIENT_SRC)
	$(CC) $(CFLAGS) -o client $(CLIENT_SRC)

create-db:
	mkdir -p database

run-server: server create-db
	./server

run-client: client
	./client

clean:
	rm -f server client

.PHONY: all server client clean create-db run-server run-client
