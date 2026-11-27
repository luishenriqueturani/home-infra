#!/bin/sh
# Junta os fragmentos de /etc/prometheus/scrape.d num único prometheus.yml.
# Cada projeto deixa lá o seu job (com o token já substituído, fora do git).
set -eu

out=/tmp/prometheus.yml
{
  echo "global:"
  echo "  scrape_interval: 15s"
  echo "  evaluation_interval: 15s"
  echo
  echo "scrape_configs:"
} > "$out"

found=0
for f in /etc/prometheus/scrape.d/*.yml; do
  if [ -f "$f" ]; then
    found=1
    cat "$f" >> "$out"
    echo >> "$out"
  fi
done

if [ "$found" -eq 0 ]; then
  echo "Nenhum fragmento em /etc/prometheus/scrape.d" >&2
  exit 1
fi

exec /bin/prometheus \
  --config.file="$out" \
  --storage.tsdb.path=/prometheus
