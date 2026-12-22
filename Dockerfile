
# Stage 1: Build
FROM golang:1.24-alpine AS builder

WORKDIR /app

# Copy Go module files
COPY go.mod ./

# Download dependencies
RUN go mod download

# Copy application source
COPY . .

# Build Go application
RUN CGO_ENABLED=0 GOOS=linux go build -o app .

# Stage 2: Runtime
FROM alpine:3.21

WORKDIR /app

# Copy compiled binary
COPY --from=builder /app/app .

# Copy static HTML files
COPY --from=builder /app/static ./static

# Expose application port
EXPOSE 8080

# Start application
CMD ["./app"]
