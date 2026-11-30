#!/bin/sh
# Slår den lokale Hugo-server på internettet (Funnel) eller kun på tailnettet (Serve).
# Serveren viser kladder, så brug "til", når bestyrelsen skal læse et udkast, og "fra" bagefter.
#
# Brug: ./offentlig.sh til | fra | status
set -eu
cd "$(dirname "$0")"
TS=traeskibetbettydk-tailscale-1
ADRESSE=https://traeskibetbetty.sapsucker-daggertooth.ts.net/

husk() {
    # Valget gemmes i .env, så det holder efter en genstart. Resten af .env røres ikke.
    if grep -q '^OFFENTLIG=' .env; then
        sed -i "s/^OFFENTLIG=.*/OFFENTLIG=$1/" .env
    else
        [ -z "$(tail -c1 .env)" ] || echo >> .env
        echo "OFFENTLIG=$1" >> .env
    fi
}

case "${1:-status}" in
    til)
        husk ja
        docker exec $TS tailscale serve reset
        docker exec $TS tailscale funnel --bg 1313 >/dev/null
        echo "Offentlig: $ADRESSE kan ses af alle, også kladderne. Slå fra med: ./offentlig.sh fra"
        ;;
    fra)
        husk nej
        docker exec $TS tailscale serve reset
        docker exec $TS tailscale serve --bg 1313 >/dev/null
        echo "Kun tailnettet: $ADRESSE"
        ;;
    status)
        docker exec $TS tailscale funnel status
        ;;
    *)
        echo "Brug: $0 til | fra | status" >&2
        exit 2
        ;;
esac
