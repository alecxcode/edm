#!/bin/sh
cd internal/config
go generate
cd ../../internal/core
go generate
cd ../../cmd/edm
CGO_ENABLED=0 go build
cd ../..
mv cmd/edm/edm ./edm
#chmod +x ./edm
./edm --consolelog
