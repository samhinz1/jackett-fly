# Fly.io cannot run linuxserver's s6 init as PID 1 (Fly's own init is PID 1),
# so run the Jackett binary directly instead of /init.
# The base image sets TMPDIR=/run/jackett-temp, a directory s6 normally
# creates; point temp at /tmp instead so Jackett can start without s6.
FROM lscr.io/linuxserver/jackett:latest

ENV TMPDIR=/tmp
RUN mkdir -p /run/jackett-temp

ENTRYPOINT ["/app/Jackett/jackett"]
CMD ["--NoUpdates"]







