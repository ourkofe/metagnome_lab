# 메타지놈 분석 실습

메타지놈 관련 여러 분석을 하나의 리포지토리에서 관리합니다. 각 분석은 독립된 폴더로 존재하며, 각자 고유한 conda 환경과 데이터를 가집니다.

## 분석 목록

| 분석 | 폴더 | 설명 | 상태 |
|---|---|---|---|
| Kraken2 taxonomic classification | [`kraken2-taxonomic-classification`](kraken2-taxonomic-classification) | Kraken2 표준 DB 구축 + Bracken 상대풍부도 + Krona 시각화 | 진행 중 |

새 분석을 추가할 때는 최상위에 새 폴더를 만들고 이 표에 추가합니다.

## 폴더 구조
metagenome-practice/
├── README.md
├── docs/ # 전체 프로젝트 공통 노트
└── kraken2-taxonomic-classification/
├── README.md
├── .gitignore
├── envs/environment.yml
├── scripts/
├── data/
├── results/
└── docs/notes.md
## 새 분석 추가하는 방법

```bash
mkdir -p 새분석이름/{envs,scripts,data,results,docs}
```
