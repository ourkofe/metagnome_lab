# Kraken2 + Bracken 기반 Taxonomic Classification

Kraken2 표준 데이터베이스를 직접 구축하고, 사람 장내미생물 shotgun 메타지놈 샘플을 분류해서 균종 구성을 확인하는 분석입니다.

**DB 구축 자체가 반나절~하루 정도 걸리기 때문에 서버에 백그라운드로 돌려놓기 좋은 작업입니다.**

## 파이프라인
1. Kraken2 표준 DB 구축 (NCBI RefSeq archaea/bacteria/viral/human/UniVec_Core)
→ 가장 오래 걸리는 단계, 백그라운드 실행 대상
2. 메타지놈 샘플 다운로드 (SRA)
3. Kraken2로 리드 분류 (taxonomic classification)
4. Bracken으로 species-level 상대풍부도(relative abundance) 재추정
5. Krona plot으로 시각화

## 데이터셋

사람 장내미생물 shotgun 메타지놈: **BioProject PRJNA827663** (분변 샘플, Illumina 시퀀싱)
- 정확한 SRR accession은 [NCBI SRA Run Selector](https://www.ncbi.nlm.nih.gov/Traces/study/?acc=PRJNA827663)에서 확인 후 `scripts/02_download_sample.sh`에 채워 넣으세요.

이 분석 전용 데이터는 `data/`에 저장됩니다 (다른 분석과 공유하지 않음).

## 실행 방법

```bash
cd kraken2-taxonomic-classification

conda env create -f envs/environment.yml
conda activate kraken2-taxonomic-classification

mkdir -p logs
nohup bash scripts/01_build_kraken2_db.sh > logs/01_build_db.log 2>&1 &
disown

bash scripts/02_download_sample.sh
bash scripts/03_classify.sh
bash scripts/04_visualize.sh
```

## 리소스 요구사항

- 디스크: ~100GB+ 여유 공간 필요
- RAM: 최소 DB 크기(~80GB) 이상 권장
- 스레드: `kraken2-build --threads`를 서버 코어 수에 맞게 조정

## 진행 상황

- [ ] Kraken2 표준 DB 구축
- [ ] 메타지놈 샘플 다운로드
- [ ] Kraken2 분류
- [ ] Bracken 상대풍부도 재추정
- [ ] Krona 시각화 및 결과 해석
