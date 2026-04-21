# Використовуємо великі літери для FROM та AS (усуваємо Warning)
FROM quay.io/projectquay/golang:1.20 AS builder

ARG TARGETOS
ARG TARGETARCH

WORKDIR /app
COPY . .

# Ініціалізуємо модуль, якщо його немає, та збираємо бінарник
RUN if [ ! -f go.mod ]; then go mod init product; fi && \
    GOOS=${TARGETOS} GOARCH=${TARGETARCH} go build -o product_bin .

# Фінальний образ
FROM quay.io/projectquay/golang:1.20
WORKDIR /root/
COPY --from=builder /app/product_bin .

CMD ["./product_bin"]
