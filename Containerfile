FROM docker.io/library/golang:latest AS builder

WORKDIR /app

COPY . .

RUN CGO_ENABLED=0 go build -o fake-rest .

FROM scratch

ENV DELAY_SECONDS=0 ERROR_PERCENTAGE=0 HTTP_STATUS_CODE=200 HTTP_RESPONSE_MESSAGE="OK"

EXPOSE 8080

COPY --from=builder /app/fake-rest /app/fake-rest


CMD ["/app/fake-rest"]

