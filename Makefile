BIN = BIN

all: build

build:
		@echo "Compiling binary..."
		@go build -o $(BIN)/server ./cmd/server
		@echo "Compilation complete"

install:
		@echo "Installing dependencies..."
		@go mod download
		@echo "Installation complete"

run-server:
		@echo "Starting server..."
		@go run ./cmd/server

run-client:
		@echo "Starting client..."
		@go run ./cmd/client

run-client-gui:
		@echo "Starting GUI client..."
		@go run ./cmd/gui

lint:	
		@echo "Checking linting..."
		@test -z "$$(gofmt -l .)" || (gofmt -l . && exit 1)
		@go vet ./...

test:	
		@echo "Running tests..."
		@go test -race ./...

clean:
		@echo "Cleaning build files..."
		@rm -rf $(BIN)
		@echo "Cleanup complete"

.PHONY: all build install run-server run-client run-client-gui lint test clean