.PHONY: init test update pdf help

init: ## 安裝 requirements.txt 中的套件
	pip install -r requirements.txt

test: ## 執行 tests 目錄下的測試
	nosetests tests

update: ## 推送 main 分支到 origin (git push -u origin main)
	git push -u origin main

pdf: ## 使用 uv 執行 simple_table_grid.py 產生 PDF
	uv run src/simple_table_grid.py

help: ## 顯示所有可用指令及其功能
	@grep -hE '^[a-zA-Z_-]+:.*##' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*## "}; {printf "  %-10s %s\n", $$1, $$2}'
