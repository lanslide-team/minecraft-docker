rcon \
    "op Nukecoder"

# BedWars automatic round restart
case "${BEDWARS_AUTO_RESTART,,}" in
    true|1)
        echo "Starting BedWars AutoRestart..."
        /mc/auto-restart.sh &
        ;;
    *)
        echo "BedWars AutoRestart disabled."
        ;;
esac