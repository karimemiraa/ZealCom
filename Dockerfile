# Mattermost Team Edition (open source) built from the official linux-arm64 release.
FROM ubuntu:24.04
ARG MM_VERSION=11.11.1
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl tzdata mailcap media-types \
 && rm -rf /var/lib/apt/lists/* \
 && useradd --system --uid 2000 --user-group --home /mattermost mattermost \
 && curl -fsSL https://releases.mattermost.com/${MM_VERSION}/mattermost-team-${MM_VERSION}-linux-arm64.tar.gz | tar -xz -C / \
 && mkdir -p /mattermost/data /mattermost/plugins /mattermost/client/plugins \
 && chown -R mattermost:mattermost /mattermost
# ZealCom: replace the stock web app with our own build (mattermost/webapp, branch "zealcom").
RUN rm -rf /mattermost/client
COPY --chown=mattermost:mattermost client-dist/ /mattermost/client/
# ZealCom: our own server build (mattermost/server, branch "zealcom").
COPY --chown=mattermost:mattermost --chmod=755 server-bin/mattermost /mattermost/bin/mattermost
RUN mkdir -p /mattermost/client/plugins && chown mattermost:mattermost /mattermost/client/plugins
USER mattermost
WORKDIR /mattermost
EXPOSE 8065 8443/udp 8443/tcp
HEALTHCHECK --interval=30s --timeout=10s CMD curl -fs http://localhost:8065/api/v4/system/ping || exit 1
CMD ["/mattermost/bin/mattermost"]
