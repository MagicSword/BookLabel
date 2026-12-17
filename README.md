# BookLabel

Simple BookLabel program.

使用 Python + reportlab 產生書籍標籤 PDF，搭配 uv 管理依賴、Makefile 統一操作入口。

## 環境需求

- Python >= 3.13（見 `pyproject.toml`）
- [uv](https://docs.astral.sh/uv/)（用於執行腳本與管理套件）
- 相依套件：numpy、pandas、pillow、reportlab

## 安裝

```bash
# 使用 pip 安裝 requirements.txt
make init

# 或使用 uv 同步 pyproject.toml / uv.lock 的套件
uv sync
```

## Makefile 指令

執行 `make help` 可隨時列出所有指令與功能：

| 指令 | 功能 | 實際執行內容 |
|------|------|--------------|
| `make init` | 安裝 `requirements.txt` 中的套件 | `pip install -r requirements.txt` |
| `make test` | 執行 `tests` 目錄下的測試 | `nosetests tests` |
| `make update` | 推送 `main` 分支到 `origin` | `git push -u origin main` |
| `make pdf` | 產生書籍標籤 PDF | `uv run src/simple_table_grid.py` |
| `make help` | 列出所有可用指令及其功能 | 自動讀取 Makefile 中的 `##` 註解 |

> `help` 為自文件化設計：在 Makefile 的 target 後方加上 `## 說明` 即會自動出現在列表中。

## 產生 PDF

```bash
make pdf
```

流程說明：

1. 以 `uv` 執行 `src/simple_table_grid.py`（會自動使用 `uv.lock` 的依賴環境）。
2. 腳本讀取 **`src/bookshelf_main.csv`** 作為書籍資料來源（優先從腳本所在目錄尋找）。
3. 依據資料分頁輸出檔名格式為 `src/BookTags<格式>_<時間>-p<頁碼>.pdf` 的 A4 橫向 PDF 檔案。
   - 例如：`src/BookTags10x14_2026.12.17-23.02-p00.pdf`
4. 中文字型會自動搜尋常見路徑（Windows 的 cwTeXQHei、Linux 的文泉驛正黑／微米黑、macOS 系統字型等），無需手動修改路徑。

## GitHub

首次推送前需先完成 GitHub CLI 認證：

```bash
gh auth login
```

推送 `main` 分支：

```bash
make update
# 等同於 git push -u origin main
```

## 專案結構

```
.
├── Makefile              # 指令入口（init / test / update / pdf / help）
├── pyproject.toml        # uv 專案設定與相依套件
├── uv.lock               # uv 鎖定檔
├── requirements.txt      # pip 相依套件
├── src/
│   ├── simple_table_grid.py   # 產生標籤 PDF 的主程式
│   ├── bookshelf_main.csv     # 書籍資料來源
│   ├── bookshelf_main.ods
│   └── BookTags*.pdf          # 產出的標籤 PDF
└── tests/                # 測試程式
```
