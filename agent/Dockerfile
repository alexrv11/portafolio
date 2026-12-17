FROM golang:1.26-alpine AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY *.go ./
RUN CGO_ENABLED=0 go build -o /agent .

FROM alpine:3.21
COPY --from=build /agent /agent
EXPOSE 8080
ENTRYPOINT ["/agent"]
