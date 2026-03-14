# IPO企业AI披露真实性研究包

本研究包围绕题目：

**《数字化转型还是叙事包装？IPO企业AI相关披露真实性对上市后经营表现的影响研究——基于招股说明书与问询回复的文本证据》**

面向一名大数据管理与应用专业本科生的真实执行边界，提供一套可直接推进的会议论文工作包，包括：

1. `paper/`：LaTeX论文全稿与可编译 PDF；
2. `materials/`：关键词词表、样本筛选规则、标注规范、变量定义表、开题提纲、摘要与引言草稿、数据采集清单；
3. `code/`：文本抽取、关键词筛选、相关段落提取、标注任务生成、真实性指数构建、经营表现数据合并与回归分析脚本；
4. `data_demo/` 与 `outputs_demo/`：用于测试流程的合成示例数据与示例回归输出。

## 重要说明

- 本研究包**不伪造实证结果**。由于原始 IPO 文本、问询回复与上市后财务数据尚未在本次会话中完整上传，因此论文正文使用“完整研究设计 + 结果表模板”的方式交付。
- 为了兼顾会议时间节点与上市后一年经营数据可得性，建议基准样本先做 **2019-2023 年 A 股 IPO 企业**；后续如时间允许，再把 2024-2025 年样本作为扩展。
- 研究主线保持不变：**IPO 披露中的 AI / 数字化叙事真实性与包装性**，而不是泛泛讨论“AI 是否提升绩效”。

## 推荐执行顺序

### 一、先读论文稿

- `paper/main.tex`
- `paper/main.pdf`

### 二、先看方法材料

- `materials/01_keywords_ai_disclosure.csv`
- `materials/02_sample_screening_rules.md`
- `materials/03_annotation_manual.md`
- `materials/04_variable_definition_table.csv`

### 三、准备原始数据后运行代码

```bash
cd code
pip install -r requirements.txt
python 01_build_sample_manifest.py --input ../data/raw/ipo_raw.xlsx --output ../data/interim/ipo_manifest.csv --year-start 2019 --year-end 2023
python 02_extract_pdf_text.py --manifest ../data/interim/ipo_manifest.csv --output-dir ../data/interim/text
python 03_keyword_screening.py --manifest ../data/interim/ipo_manifest.csv --text-index ../data/interim/text/document_index.csv --lexicon ../materials/01_keywords_ai_disclosure.csv --output ../data/interim/firm_screening.csv
python 04_extract_relevant_paragraphs.py --text-index ../data/interim/text/document_index.csv --lexicon ../materials/01_keywords_ai_disclosure.csv --output ../data/interim/relevant_paragraphs.csv
python 05_prepare_annotation_tasks.py --paragraphs ../data/interim/relevant_paragraphs.csv --screening ../data/interim/firm_screening.csv --output ../data/interim/annotation_tasks.csv --max-firms 120
python 06_score_authenticity.py --screening ../data/interim/firm_screening.csv --labels ../data/raw/firm_labels.csv --output ../data/interim/firm_auth_index.csv
python 07_merge_post_ipo_financials.py --auth ../data/interim/firm_auth_index.csv --financials ../data/raw/post_ipo_financials.csv --output ../data/interim/analysis_sample.csv
python 08_run_regression.py --input ../data/interim/analysis_sample.csv --output-dir ../outputs
```

## Demo 流程

如果你想先检查脚本结构是否能跑通：

```bash
cd code
pip install -r requirements.txt
python demo_generate_synthetic_data.py --output-dir ../data_demo
python 06_score_authenticity.py --screening ../data_demo/synthetic_firm_screening.csv --labels ../data_demo/synthetic_labels.csv --output ../data_demo/synthetic_auth_index.csv
python 07_merge_post_ipo_financials.py --auth ../data_demo/synthetic_auth_index.csv --financials ../data_demo/synthetic_financials.csv --output ../data_demo/synthetic_analysis_sample.csv
python 08_run_regression.py --input ../data_demo/synthetic_analysis_sample.csv --output-dir ../outputs_demo
```

## 文件结构

```text
ipo_ai_disclosure_research_package/
├── README.md
├── paper/
│   ├── main.tex
│   ├── main.pdf
│   └── build.sh
├── materials/
│   ├── 01_keywords_ai_disclosure.csv
│   ├── 02_sample_screening_rules.md
│   ├── 03_annotation_manual.md
│   ├── 04_variable_definition_table.csv
│   ├── 05_proposal_outline.md
│   ├── 06_abstract_draft.md
│   ├── 07_introduction_draft.md
│   ├── 08_llm_prompt_template.md
│   ├── 09_data_collection_checklist.md
│   └── 10_research_schedule.md
├── code/
│   ├── requirements.txt
│   ├── 01_build_sample_manifest.py
│   ├── 02_extract_pdf_text.py
│   ├── 03_keyword_screening.py
│   ├── 04_extract_relevant_paragraphs.py
│   ├── 05_prepare_annotation_tasks.py
│   ├── 06_score_authenticity.py
│   ├── 07_merge_post_ipo_financials.py
│   ├── 08_run_regression.py
│   └── demo_generate_synthetic_data.py
├── data_demo/
└── outputs_demo/
```
