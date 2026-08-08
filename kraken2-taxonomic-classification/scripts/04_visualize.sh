#!/bin/bash
# 04_visualize.sh
#
# Kraken2 리포트를 Krona interactive pie chart로 시각화

set -euo pipefail

REPORT_DIR="results/reports"
FIG_DIR="results/figures"

mkdir -p "$FIG_DIR"

# Krona taxonomy DB 최초 1회 설정 (설치 후 한 번만 필요)
if [ ! -d "$(ktGetLibPath 2>/dev/null || echo /nonexistent)" ]; then
  echo ">>> Krona taxonomy DB 업데이트 (최초 1회)"
  ktUpdateTaxonomy.sh
fi

for report in "$REPORT_DIR"/*.bracken.report; do
  base=$(basename "$report" .bracken.report)

  echo ">>> Generating Krona plot for $base"
  # kreport2krona.py는 KrakenTools(https://github.com/jenniferlu717/KrakenTools)에 포함되어 있습니다.
  # conda install -c bioconda krakentools 로 설치하거나 위 저장소를 clone해서 PATH에 추가하세요.
  kreport2krona.py -r "$report" -o "$FIG_DIR/${base}.krona.txt"

  ktImportText "$FIG_DIR/${base}.krona.txt" -o "$FIG_DIR/${base}.krona.html"
done

echo ">>> 시각화 완료. results/figures/*.krona.html 을 브라우저로 열어서 확인하세요"
