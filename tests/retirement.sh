#!/bin/sh
# nuuz#1: nuuz.org is served by nuuz/site on the cluster, so this repo must not
# carry a CNAME (GitHub Pages would claim the domain). Fails while CNAME exists.
set -eu
if [ -e CNAME ]; then
  echo "FAIL: CNAME is still present; remove it (WorldEnterpriseGroup/nuuz#1)" >&2
  exit 1
fi
echo "ok: no CNAME"
