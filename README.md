# 메타지놈 분류 실습 (Kraken2 + Bracken)

RNA-seq 실습과는 별개의 프로젝트입니다. Kraken2 표준 데이터베이스를 직접 구축하고, 사람 장내미생물 shotgun 메타지놈 샘플을 분류해서 균종 구성을 확인하는 실습입니다.

**DB 구축 자체가 반나절~하루 정도 걸리기 때문에 서버에 백그라운드로 돌려놓기 좋은 작업입니다.**

## 파이프라인
Kraken2 표준 DB 구축 (NCBI RefSeq archaea/bacteria/viral/human/UniVec_Core)
→ 가장 오래 걸리는 단계, 백그라운드 실행 대상
메타지놈 샘플 다운로드 (SRA)
Kraken2로 리드 분류 (taxonomic classification)
Bracken으로 species-level 상대풍부도(relative abundance) 재추정
Krona plot으로 시각화
## 데이터셋

사람 장내미생물 shotgun 메타지놈: **BioProject PRJNA827663** (분변 샘플, Illumina 시퀀싱)
- 실습용으로는 이 중 샘플 1~2개만 사용해도 충분합니다. 정확한 SRR accession은 [NCBI SRA Run Selector](https://www.ncbi.nlm.nih.gov/Traces/study/?acc=PRJNA827663)에서 확인 후 `scripts/02_download_sample.sh`에 채워 넣으세요.
- 다른 공개 장내미생물 메타지놈 데이터로 바꿔서 사용해도 무방합니다 (Human Microbiome Project 등).

## 폴더 구조
scripts/ 실행 스크립트 (번호 순서대로)
envs/ conda 환경 정의
data/ 원본 FASTQ, DB 파일 — git 추적 안 함 (용량 매우 큼)
results/ 분류 리포트, Krona plot 등 — git 추적함 (가벼움)
docs/ 실습 기록
## 실행 방법

```bash
# 1. 환경 세팅
conda env create -f envs/environment.yml
conda activate metagenome-practice

# 2. DB 구축 (백그라운드로 오래 걸리는 단계)
mkdir -p logs
nohup bash scripts/01_build_kraken2_db.sh > logs/01_build_db.log 2>&1 &
disown
# 진행상황: tail -f logs/01_build_db.log

# 3. DB 구축되는 동안 샘플 데이터 준비
bash scripts/02_download_sample.sh

# 4. DB 구축 완료 후 분류 실행
bash scripts/03_classify.sh

# 5. 시각화
bash scripts/04_visualize.sh
```

## 리소스 요구사항

- 디스크: DB 구축에 ~100GB+ 여유 공간 필요 (원본 genome 다운로드 + 최종 DB ~80GB)
- RAM: 최소 DB 크기(~80GB) 이상 권장. 부족하면 `--memory-mapping` 옵션으로 디스크에서 읽어오되 속도는 느려짐
- 스레드: `kraken2-build --threads`를 서버 코어 수에 맞게 조정 (많을수록 빠름)

## 진행 상황

- [ ] Kraken2 표준 DB 구축
- [ ] 메타지놈 샘플 다운로드
- [ ] Kraken2 분류
- [ ] Bracken 상대풍부도 재추정
- [ ] Krona 시각화 및 결과 해석
