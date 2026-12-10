ARG MC_VERSION=26.4
#FROM ghcr.io/lanslide-team/minecraft-base:v${MC_VERSION}
FROM minecraft-base:v${MC_VERSION}

WORKDIR /mc
RUN apt-get update && apt-get install -y --no-install-recommends gettext-base && rm -rf /var/lib/apt/lists/*

COPY --chown=mc:mc auto-restart.sh /mc/auto-restart.sh
COPY --chown=mc:mc openworld.yml.template ./defaults/openworld.yml.template
COPY --chown=mc:mc plugins/ ./plugins/
COPY --chown=mc:mc shop.yml ./plugins/BedWars
COPY --chown=mc:mc settings.sh ./


RUN chmod +x /mc/auto-restart.sh /mc/settings.sh

ENTRYPOINT ["./entrypoint.sh"]
