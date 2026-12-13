FROM alpine:3.20
RUN apk add --no-cache curl ca-certificates python3
WORKDIR /app
RUN curl -fsSL -o /app/cf-probe https://github.com/huilang-me/cfsm-agent/releases/latest/download/cf-probe-linux-amd64 \
 && chmod +x /app/cf-probe
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh
CMD ["/app/entrypoint.sh"]
