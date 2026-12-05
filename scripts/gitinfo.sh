#!/bin/sh
# Writes main/gitHeadInfo.gin for the LaTeX "gitinfo" package (version stamp in the PDFs).
# Optional: documents compile fine without it. Called by CI (and you can run it by hand before a local build).
cd "$(dirname "$0")/.." || exit 1
git rev-parse --git-dir >/dev/null 2>&1 || exit 0
git log -1 --date=short \
  --pretty=format:"\usepackage[%
	shash={%h},
	lhash={%H},
	authname={%an},
	authemail={%ae},
	authsdate={%ad},
	authidate={%ai},
	authudate={%at},
	commname={%cn},
	commemail={%ce},
	commsdate={%cd},
	commidate={%ci},
	commudate={%ct},
	refnames={%d}
]{gitsetinfo}" HEAD > main/gitHeadInfo.gin
