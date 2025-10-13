#!/usr/bin/env bash

git config --local user.signingkey /home/vscode/.ssh/id_rsa.pub

go version

# Install protoc
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install github.com/go-micro/generator/cmd/protoc-gen-micro@latest

# Install micro
go install github.com/micro/micro/v5@latest

# Generate protobuf
go generate

# Set env
go env -w GONOSUMDB=dc01dgitlab01v.atempo.com/*
go env -w GOPRIVATE=dc01dgitlab01v.atempo.com/*

# Get modules
go get .

# Finally build
go build
