# Fly.io cannot run linuxserver's s6 init as PID 1 (Fly's own init is PID 1),
# so run the Jackett binary directly instead of /init.
FROM lscr.io/linuxserver/jackett:latest

ENTRYPOINT ["/app/Jackett/jackett"]
CMD ["--NoUpdates"]




