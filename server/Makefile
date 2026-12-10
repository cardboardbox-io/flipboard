VERSION ?= $(shell git describe --tags --always --dirty 2>/dev/null || echo dev)
LDFLAGS := -s -w -X main.version=$(VERSION)
PREFIX  ?= /usr/local

.PHONY: build mac test run install uninstall clean

build:                 ## build for this machine
	go build -trimpath -ldflags "$(LDFLAGS)" -o bin/flipoffd ./cmd/flipoffd

mac:                   ## universal macOS binary (Apple silicon + Intel Mac minis)
	GOOS=darwin GOARCH=arm64 go build -trimpath -ldflags "$(LDFLAGS)" -o bin/flipoffd-darwin-arm64 ./cmd/flipoffd
	GOOS=darwin GOARCH=amd64 go build -trimpath -ldflags "$(LDFLAGS)" -o bin/flipoffd-darwin-amd64 ./cmd/flipoffd
	@if command -v lipo >/dev/null; then \
		lipo -create -output bin/flipoffd-darwin-universal bin/flipoffd-darwin-arm64 bin/flipoffd-darwin-amd64 && \
		echo "bin/flipoffd-darwin-universal"; fi

test:
	go vet ./...
	go test -race ./...

run: build             ## run in the foreground with data in ./data
	./bin/flipoffd serve --data ./data

install: build         ## copy to $(PREFIX)/bin and start at boot (asks for your password)
	sudo install -d $(PREFIX)/bin
	sudo install -m 755 bin/flipoffd $(PREFIX)/bin/flipoffd
	sudo $(PREFIX)/bin/flipoffd install

uninstall:
	sudo $(PREFIX)/bin/flipoffd uninstall
	sudo rm -f $(PREFIX)/bin/flipoffd

clean:
	rm -rf bin data
