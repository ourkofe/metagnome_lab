#!/bin/bash
# 01_build_kraken2_db.sh
#
# Kraken2 표준 데이터베이스 구축 (archaea, bacteria, viral, plasmid, human, UniVec_Core)
# NCBI RefSeq에서 참조 genome을 다운로드하고 k-mer 해시 테이블을 만드는 과정이라
# 서버 사양에 따라 수 시간 ~ 반나절 이상 걸립니다.
#
# 실행 예시 (백그라운드):
#   nohup bash scripts/01_build_kraken2_db.sh > logs/01_build_db.log 2>&1 &
#   disown
#
# 진행상황 확인:
#   tail -f logs/01_build_db.log

set -euo pipefail

DB_DIR="data/kraken2_db"
THREADS=16   # 서버 코어 수에 맞게 조정하세요

mkdir -p "$(dirname "$DB_DIR")"

echo ">>> [$(date)] Kraken2 표준 DB 구축 시작 (threads=$THREADS)"
echo ">>> DB 경로: $DB_DIR"
echo ">>> 예상 최종 크기: 약 80GB, 디스크 여유공간 100GB+ 권장"

kraken2-build --standard \
  --threads "$THREADS" \
  --db "$DB_DIR"

echo ">>> [$(date)] DB 구축 완료. 불필요한 중간 파일 정리 (용량 절약)"
kraken2-build --clean --db "$DB_DIR"

echo ">>> [$(date)] Bracken용 k-mer distribution 생성 (read length는 실제 사용할 리드 길이에 맞추세요, 기본 150bp 예시)"
bracken-build -d "$DB_DIR" -t "$THREADS" -l 150

echo ">>> [$(date)] 전체 완료. $DB_DIR 확인:"
du -sh "$DB_DIR"
ls -lh "$DB_DIR"
