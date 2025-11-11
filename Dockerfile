FROM minio/minio:latest

# Install MinIO client (mc)
RUN wget https://dl.min.io/client/mc/release/linux-amd64/mc \
    && chmod +x mc \
    && mv mc /usr/bin/

# Default MinIO command
CMD ["server", "/data", "--console-address", ":9001"]
