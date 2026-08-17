# Lotto Lab — 專案工作記憶（CLAUDE.md）

> 最後更新：2026-08-17（本檔為新建）
> **本檔的「現況」會過期。** 開工第一件事是自己抓現況，不要拿本檔當現況的證據（憲章第二章軸二）：
> `git log --oneline -20`、`pytest -q`、`config/config.json`（凍結參數）、`data/results/` 最新快照、`docs/academic.html` 的自動生成數字。
> 本檔可信的是**規則與紅線**（§0–§2、§6），那些不隨開發進度變動；§3 的數字一律以實跑為準。
> 定位：這**不是**報明牌系統，是一台「證明或推翻大樂透隨機性」的實驗裝置。
> 預設假說 **H0：所有策略的長期每元回收，統計上無法與純隨機對照組區分。**

---

## 0. 規則層級（衝突時由上而下）

| 層 | 檔案 | 管什麼 | 誰能改 |
|---|---|---|---|
| L0 協作 | `協作模式憲章_v3_1.md` | 模型與洛伊的授權邊界：Level 1/2/3 行動風險、可驗證性分區、委派守則、完成宣告標準 | 洛伊 |
| L1 規格 | `lotto-lab-spec-v1.2.md` | **凍結規格**。架構與統計決策已在規格層完成 | 洛伊（實作端不得自行變更） |
| L2 裁決書 | `ref/lotto-lab-r1-adjudication-v1.md`、`ref/*appendix-j/k.md` | 已核可的一級裁決（詞條審定、檢定力、雙終點） | 洛伊核可後生效 |
| L3 實作裁決 | `DECISIONS.md` | 小於模組邊界的細節裁決留痕 | Opus 可裁決，**必須記錄** |
| L4 工作記憶 | 本檔 | 現況、坑、慣例 | 模型隨時更新 |

**規格 §0 已明訂的授權分層（與憲章第二章 Level 分層對齊）：**
- 規格未覆蓋、且**小於模組邊界**的實作細節 → Opus 裁決，寫進 `DECISIONS.md`（日期／模組／決策／理由／是否需回報洛伊）。
- **涉及統計方法或資料語意**的任何變更 → 一律回報洛伊，**不得自行變更**。這是 Level 3，沒有例外。

---

## 1. 不可跨越的紅線（動到就是 Level 3）

1. **預先註冊凍結。** 啟動期 `115000072`（2026-07-21），`config/config.json` 凍結 commit 的時間戳即為註冊時點。**不得**在看到結果後增刪梯次一策略、改 FDR 的 N、改檢定口徑。這條守不住，整個實驗沒有公信力。
2. **私人層明文永不進 repo**（規格 §7.2）。只有 `data/private/bets.enc`（AES-256-GCM 密文）可進版控，明文已由 `.gitignore` 排除——**不要放寬那幾條規則**。
3. **真錢防火牆**（規格 §5.3）。系統只算虛擬損益；洛伊的實際投注僅供個人分析，**不回饋任何策略評分**。
4. **加碼獎項兩軌均不計入**（規格 §4.2）。大紅包「完全對中」制零鑑別力，單次撞中會摧毀運氣雲比較。私人層則**必須**比對加碼獎號（§7.3）——兩者不要搞混。
5. **本 repo 是公開的**（GitHub Pages: `lowie-mmd.github.io/lottolab`）。寫進 repo 等於發布。`協作模式憲章_v3_1.md` 已在 `.gitignore` 排除，不要取消。

---

## 2. 可驗證性分區（憲章原則八）之於本專案

洛伊看得懂結論頁與白話敘述，**但統計核心在他的盲區內**。以下防護為強制，且**不隨信任建立而遞減**：

- **前視保護測試**（`tests/test_lookahead.py`）與**密文無明文檢查**（M5）是規格點名的**不可跳過**項目。
- **合成資料驗收**：改動 M4 統計時，必須先確認「植入偏差被偵測到、純隨機不誤報」，再看真實資料。先看真實資料等於自欺。
- **跨語言互通**：`src/engine`（Python）與 `docs/engine.js`（JS，私人層用）共用 `tests/vectors/scoring_vectors.json`。動任一邊要跑對拍，逐項全等才算過。
- p 值變好看**永遠不是**驗證通過的證據。要能說出「這個改動為什麼在統計上是對的」。

---

## 3. 現況（2026-08-17 快照，**開工時請自行重抓**）

- **前瞻段跑動中**：啟動期 115000072（2026-07-21）已開出。正式結論以跑滿約 200 期後的報告為準，**目前所有數字都是觀察段，不得寫成結論**。
- **M1–M7 全數完成上線**。R1 詞條審定、R2 學術切片（`docs/academic.html`）、R3 梯次二技術基礎（`src/cohort2/`）皆已落地。
- **測試 78 個**（`pytest --collect-only -q` 實測；README 仍寫 44，已過期——見下方待辦）。
- **已知的結構性問題（核心討論點）**：主實驗「策略競技場」對現實效應近乎沒有偵測力——200 期 N=68 單注的 δ₈₀ 是**每 100 元需多拿回 1,310 元**；頭獎通道偵測率 0.001，是完全盲區。此事已誠實寫進學術頁，也是附錄 K 新增「小獎通道」第二終點的理由（δ₈₀≈126 元/100，具實用檢定力）。
- **梯次二（cohort2）尚未凍結**：`config/cohort2.json` 清單為空。技術基礎已備（manifest 驗證、cohort 隔離 A2 對照組、雙終點與多重性校正、交件檢查 CLI），但**開放徵集與凍結時點是洛伊的決策**，不要自行啟動。
- 觀察段科學結果：硬體審計 MC 校準後單號 p=0.8245、特別號 p=0.0442（未校準，維持原值）、配對 p=0.9446；策略驗證 FDR 校正後 **0/68 顯著** → 符合 H0。

---

## 4. 專案結構

```
config/config.json      凍結參數（啟動期、seed、theoretical_prizes 凍結中位數）— 改動＝破壞預先註冊
config/cohort2.json     梯次二策略清單（未凍結，目前空）
src/scraper/            台彩 JSON API + 北銀 2004–2006 第三方雙源對帳
src/engine/             Game 抽象、walk-forward + 前視保護、雙軌 ROI
src/strategies/         A–F 共 68 策略（A50 對照組 / B統計5 / C序列3 / D養牌3 / E包牌5 / F反熱門2）
src/stats/              permutation、BH-FDR、卡方審計、power（δ₈₀）
src/cohort2/            梯次二：manifest 驗證四關、cohort 隔離、雙終點、交件檢查 CLI
src/tools/              build_site_data / build_academic / add_bet / freeze_numbers
docs/                   GitHub Pages 靜態站（index/personal/playground/guide/academic）
data/                   draws.json、pre2007、results/、private/bets.enc（密文）
```

**資料信任分層（勿混用）：** 官方源 2007+ 約 2,153 期全 `full`，是主結論唯一依據；北銀 2004–2006 共 312 期為 `numbers_only` 延伸視圖，**不進策略推論**。

## 5. 常用指令

```bash
source .venv/bin/activate && pytest                      # 78 tests，前視保護與密文檢查不可跳過
PYTHONPATH=src python -m scraper.build_draws --update    # 冪等抓新期數，無新期即 no-op
PYTHONPATH=src python -m engine.run_backtest --group A --group B --group C --group D --group E --group F
PYTHONPATH=src python -m stats.run_stats --audit         # 硬體審計（自動含延伸視圖）
PYTHONPATH=src python -m tools.build_site_data           # 產生 dashboard 資料
PYTHONPATH=src python -m tools.build_academic            # 產生學術頁資料
PYTHONPATH=src python -m cohort2.check path/to/manifest.json   # 梯次二交件四關
npm test                                                 # vitest（JS 引擎與加密封裝）
```

## 6. 坑

- **`.venv` 是 Python 3.9**，但 CI（`.github/workflows/update.yml`）跑 3.11。本機過了不代表 CI 過。
- **workflow 檔需要 token 的 `workflow` scope**：曾發生「暫撤 workflow 變更、改由洛伊在網頁補一行」（commit `69c2be5`）。要改 `.github/workflows/` 前先確認推得上去，否則會卡在 push 被拒。
- **每日排程是冪等的**（UTC 15:00 ＝ 台北 23:00，因應春節連續開獎改為每日跑）。無新期數就 no-op，不要把「今天沒有 commit」當成故障。
- **`theoretical_prizes.frozen_median` 全實驗期凍結不變**，不是「定期更新的參考值」。
- 現況數字（p 值、δ₈₀、期數）散落在 `docs/academic.html`（自動生成，最可信）、`RETROSPECTIVE.md`（2026-07-19 快照）與本檔 §3（快照）。**動到統計口徑時，三處要同日對齊**（憲章第八章第五層：架構／現況事實不得落後）。有衝突時信自動生成的那份。

## 7. 待辦（文件層，已知不一致）

- `README.md` 的「44 tests」與模組表已過期（實際 78 tests，且 R1–R3 未列）。
- `RETROSPECTIVE.md` 撰寫時點 2026-07-19，早於 R2/R3 落地與檢定力重排。讀它時要知道它是**當時的快照**，不是現況。
