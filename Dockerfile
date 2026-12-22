FROM golang:1.26

WORKDIR /edm

COPY . .
COPY ./testfiles/edm-system.cfg /root/.edm/edm-system.cfg

RUN go mod download
RUN CGO_ENABLED=0 go build -o edm ./cmd/edm

EXPOSE 8090

CMD ["./edm", "--consolelog"]
