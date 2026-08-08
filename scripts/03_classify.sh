#!/bin/bash
# 03_classify.sh
#
# Kraken2로 리드 taxonomic classification 수행 후,
# Bracken으로 species-level 상대풍부도(relative abundance) 재추정
#
# 01_build_kraken2_db.sh가 완료된 후에 실행하세요.

set -euo pipefail

DB_DIR="data/kraken2_db"
DATA_DIR="data/raw"
OUT_DIR="results/reports"
THREADS=16

mkdir -p "$OUT_DIR"

for r1 in "$DATA_DIR"/*_1.fastq.gz; do
  base=$(basename "$r1" _1.fastq.gz)
  r2="$DATA_DIR/${base}_2.fastq.gz"

  echo ">>> Classifying $base"

  kraken2 \
    --db "$DB_DIR" \
    --threads "$THREADS" \
    --paired "$r1" "$r2" \
    --report "$OUT_DIR/${base}.kraken2.report" \
    --output "$OUT_DIR/${base}.kraken2.output" \
    --use-names

  echo ">>> Bracken 재추정 (species level) for $base"
  bracken \
    -d "$DB_DIR" \
    -i "$OUT_DIR/${base}.kraken2.report" \
    -o "$OUT_DIR/${base}.bracken" \
    -w "$OUT_DIR/${base}.bracken.report" \
    -r 150 \
    -l S \
    -t 10
done

echo ">>> 분류 완료. results/reports/ 확인"
