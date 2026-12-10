ARG MC_VERSION=26.4
#FROM ghcr.io/lanslide-team/minecraft-base:v${MC_VERSION}
FROM minecraft-base:v${MC_VERSION}

#RUN apt-get update && apt-get install -y yq

WORKDIR /mc

COPY --chown=mc:mc commands.yml settings.sh ./
COPY --chown=mc:mc config/paper-global.yml ./config/paper-global.yml
COPY --chown=mc:mc worlds/plotworld/ ./worlds/plotworld/
COPY --chown=mc:mc plugins/ ./plugins/

RUN chown mc:mc /mc -R
RUN chmod +x /mc/settings.sh

ENTRYPOINT ["./entrypoint.sh"]
