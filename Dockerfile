# Only the Docker CLI and the script. The base is pinned so it changes when this file does;
# there is no RUN step, so both platforms build without emulation.
FROM docker:29-cli@sha256:4e60c31615e83523afbb59773b25d055c0da9edcd5f80a4c6a6eebad49de1a25
COPY autoheal.sh /usr/local/bin/autoheal
# The script marks every pass; raise this window when AUTOHEAL_INTERVAL goes above a few minutes.
HEALTHCHECK --interval=60s --timeout=5s --start-period=30s --retries=3 \
    CMD find /state/alive -mmin -5 | grep -q .
ENTRYPOINT ["/bin/sh", "/usr/local/bin/autoheal"]
