# Everything from here until WORKDIR should be kept in sync with the analyzer.
FROM rust:1.100.1-alpine3.23@sha256:3157e5819a3f58357087727fe303b55d8a135258d965fc99ad6060f33dd870c3 AS builder

RUN apk add --no-cache linux-headers make musl-dev

RUN cargo install uiua@0.19.0

FROM alpine:3.24.4@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf

RUN apk add --no-cache jq

COPY --from=builder /usr/local/cargo/bin/uiua /usr/local/bin
# Everything until here should be kept in sync with the analyzer.

WORKDIR /opt/test-runner
COPY . .
ENTRYPOINT ["/opt/test-runner/bin/run.sh"]
