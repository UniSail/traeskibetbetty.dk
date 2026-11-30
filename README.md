# traeskibetbetty.dk

## Installation

Hugo guides: https://gohugo.io/getting-started/quick-start/

After cloning:

```shell
git submodule update --init --recursive
```

### Run with Docker

Create a `.env` file:

```env
TS_AUTHKEY=your-tailscale-auth-key
HUGO_BASEURL=https://your-tailscale-hostname.ts.net/
```

Start:

```shell
docker compose up -d
```

Stop:

```shell
docker compose down
```

View logs:

```shell
docker compose logs -f
```

### Run Hugo locally

```shell
hugo serve
```

### Convert Markdown to PDF

```shell
pandoc "April 2024.md" -o test.pdf --pdf-engine=xelatex
```

### Vis et udkast for bestyrelsen

Den lokale server (`compose.yaml`) viser også kladder (`draft: true`) på https://traeskibetbetty.sapsucker-daggertooth.ts.net. Som standard kan den kun ses på tailnettet.

```shell
./offentlig.sh til      # på internettet via Funnel, fx når bestyrelsen skal læse et referat før det udgives
./offentlig.sh fra      # kun tailnettet igen
./offentlig.sh status
```

Valget gemmes i `.env` (`OFFENTLIG=ja|nej`) og holder efter en genstart. Den rigtige hjemmeside er GitHub Pages, som aldrig viser kladder.
