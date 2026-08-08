#!/bin/bash
# 02_download_sample.sh
#
# 사람 장내미생물 shotgun 메타지놈 샘플 다운로드
# BioProject PRJNA827663 (분변 샘플, Illumina 시퀀싱)에서 원하는 SRR을 선택하세요.
# 정확한 accession은 https://www.ncbi.nlm.nih.gov/Traces/study/?acc=PRJNA827663 의
# SRA Run Selector에서 확인 후 아래 SRR_ID를 교체하세요.
#
# DB 구축(01)이 백그라운드로 돌아가는 동안 이 스크립트는 별도로 실행해도 됩니다.

set -euo pipefail

# TODO: SRA Run Selector에서 확인한 실제 SRR accession으로 교체
SRR_ID="SRRxxxxxxx"

DATA_DIR="data/raw"
mkdir -p "$DATA_DIR"

echo ">>> Downloading $SRR_ID"
prefetch "$SRR_ID" -O "$DATA_DIR"

fasterq-dump "$DATA_DIR/$SRR_ID/$SRR_ID.sra" \
  -O "$DATA_DIR" \
  --split-files \
  --threads 4

gzip "$DATA_DIR/${SRR_ID}_1.fastq" "$DATA_DIR/${SRR_ID}_2.fastq"
rm -rf "$DATA_DIR/$SRR_ID"

echo ">>> 다운로드 완료:"
ls -lh "$DATA_DIR"
