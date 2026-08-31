# 🍬 Candy Co. Satış Analitikası | Sales Analytics Project

**Python (Pandas/EDA) • SQL (SQLite) • Power BI** ilə hazırlanmış uçdan-uca (end-to-end) məlumat analitikası layihəsi.

> **EN:** An end-to-end data analytics project (Python EDA, SQL, Power BI) exploring 4 years (2021–2024) of a fictional candy company's US sales data — regional performance, product/factory profitability, shipping efficiency, seasonality, and target vs. actual achievement. See the [English summary](#-english-summary) below for a quick overview.

---

## 📌 Layihə Ssenarisi

Şirniyyat istehsalçısı olan **Candy Co.** ölkə üzrə müxtəlif mağazalara məhsul satışı həyata keçirir. Bu layihədə 2021–2024-cü illər arasındakı satış məlumatları təhlil edilərək aşağıdakı suallara cavab axtarılır:

- Hansı **region/ştat** ən çox satış gətirir?
- **Göndərmə metodu (Ship Mode)** çatdırılma müddətinə və satışa necə təsir edir?
- Hansı **bölmə (Division)** və **fabrik (Factory)** ən çox gəlir/qazanc gətirir?
- Real satış **hədəflərə (Target)** çatıbmı?
- Satışlarda **mövsümilik** varmı?
- **Əhali sıxlığı** satış həcminə təsir edirmi?

Layihə üç qatda həyata keçirilib: **SQL** (verilənlər bazası sorğuları) → **Python** (təmizləmə, EDA, statistika, vizuallaşdırma) → **Power BI** (interaktiv idarə paneli).

---

## 🗂️ Repo Strukturu

```
candy-sales-analytics/
├── data/                       # Xam CSV mənbələri
│   ├── Candy_Sales.csv         # Əsas satış fakt cədvəli (~10K sətir)
│   ├── Candy_Products.csv      # Məhsul → Fabrik → Qiymət lüğəti
│   ├── Candy_Factories.csv     # Fabrik koordinatları (lat/long)
│   ├── Candy_Targets.csv       # Bölmə üzrə satış hədəfləri
│   └── Candy_uszips.csv        # ABŞ zip-kod → əhali/sıxlıq lüğəti
├── notebooks/
│   └── candy_sales_analysis.ipynb   # Tam EDA: təmizləmə, feature engineering, statistika, qrafiklər
├── sql/
│   └── candy_sales_analysis.sql     # Biznes suallarına cavab verən SQL sorğuları (SQLite)
├── database/
│   └── candy_sales.db          # Təmizlənmiş və zənginləşdirilmiş SQLite bazası (candy_sales, factories, targets)
├── powerbi/
│   └── bda_powerbi_yekun.pbix  # İki səhifəli interaktiv Power BI idarə paneli
├── images/                     # Notebook qrafikləri + Power BI ekran görüntüləri
├── requirements.txt
└── README.md
```

---

## 🛠️ İstifadə olunan alətlər

| Qat | Alət | Nə üçün |
|---|---|---|
| Data Cleaning & EDA | **Python** (pandas, numpy, matplotlib, seaborn) | Tarix anomaliyasının aşkarlanması/düzəlişi, feature engineering, statistik testlər, vizuallaşdırma |
| Sorğulama | **SQL** (SQLite) | Aqreqasiya, Pareto (ABC) analizi, window funksiyaları, join-lər |
| Hesabatlılıq | **Power BI** | İki səhifəli interaktiv idarə paneli (KPI kartları, xəritə, trend, gauge) |

---

## 🔍 Data Təmizləmə — Əsas Tapıntı

Xam datada `Ship Date - Order Date` fərqi bütün sətirlərdə **2000–2011 gün (~5.5 il)** kimi görünürdü ki, bu real çatdırılma müddəti ola bilməz. Ship Mode üzrə qruplaşdırma göstərdi ki, sabit **2000 günlük ofset** çıxarıldıqdan sonra nəticələr məntiqli aralığa (0–7 gün) düşür və Ship Mode kateqoriyalarına uyğunlaşır (Same Day ≈ 0, Standard Class ≈ 5 gün və s.). Bu düzəliş `notebooks/candy_sales_analysis.ipynb`-də sənədləşdirilib və düzəldilmiş `Delivery Days` sütunu `candy_sales.db`-yə yazılıb.

---

## 📊 Əsas Tapıntılar

- **Region:** Pacific və Atlantic ən yüksək satış həcminə malikdir, Gulf regionu isə ən aşağı göstəricilərə sahibdir (regionlar arasında ~2x fərq). Ştat səviyyəsində California və New York açıq liderlərdir.
- **Çatdırılma müddəti vs Satış:** Çatdırılma müddəti ilə satış/qazanc arasında praktiki olaraq korrelyasiya yoxdur (≈ 0.01) — daha sürətli çatdırılma daha yüksək satışa səbəb olmur.
- **Bölmə & Fabrik:** Chocolate bölməsi ümumi satışın ~93%-ni təşkil edir; Sugar bölməsi demək olar ki, əhəmiyyətsizdir. Lot's O' Nuts və Wicked Choccy's ən böyük gəlir mənbələridir.
- **Hədəf vs Real:** Chocolate (487.8%) və Other (322.1%) bölmələri hədəfi əhəmiyyətli dərəcədə aşıb, lakin Sugar bölməsi hədəfin cəmi 2.8%-ni yerinə yetirib — portfeldə ciddi balanssızlıq var.
- **Mövsümilik:** Satış ilbəil artan trend göstərir (2021→2024). Sentyabr–Dekabr (məktəbin başlanması, Halloween, Milad) ilin ən güclü dövrüdür, Yanvar–Fevral isə ən zəifdir.
- **Əhali sıxlığı:** Aşağı/Orta/Yüksək sıxlıqlı bölgələr arasında satış demək olar ki, eynidir — sıx əhalinin daha çox satış gətirdiyi fərziyyəsi bu datada təsdiqlənmir.
- **Ship Mode:** Standard Class bütün regionlarda üstünlük təşkil edən göndərmə metodudur.

---

## 🖼️ Ekran Görüntüləri

### Power BI İdarə Paneli

| Səhifə 1 — Ümumi Baxış | Səhifə 2 — Coğrafiya & Ship Mode |
|---|---|
| ![Dashboard 1](images/01_dashboard.png) | ![Dashboard 2](images/02_dashboard.png) |

### Python EDA Vizuallaşdırmaları

| | |
|---|---|
| ![Region üzrə satış](images/01_sales_by_region.png) | ![Top 15 ştat](images/02_top15_states.png) |
| ![Çatdırılma təsiri](images/03_delivery_days_impact.png) | ![Bölmə & Fabrik](images/04_division_factory_sales.png) |
| ![Hədəf vs Real](images/05_target_vs_actual.png) | ![Aylıq trend](images/06_monthly_sales_trend.png) |
| ![Mövsümi satış](images/07_seasonal_sales.png) | ![Əhali/Region/ShipMode](images/08_population_region_shipmode.png) |
| ![Korrelyasiya](images/09_correlation_heatmap.png) | |

---

## 🚀 Necə işə salmaq olar

### 1) Python / Jupyter Notebook

```bash
git clone https://github.com/<username>/candy-sales-analytics.git
cd candy-sales-analytics
pip install -r requirements.txt
jupyter notebook notebooks/candy_sales_analysis.ipynb
```

### 2) SQL (SQLite)

```bash
sqlite3 database/candy_sales.db
.read sql/candy_sales_analysis.sql
```

və ya istənilən SQLite GUI-si (DB Browser for SQLite, DBeaver və s.) ilə `database/candy_sales.db` faylını açıb `sql/candy_sales_analysis.sql`-dəki sorğuları icra edə bilərsiniz.

### 3) Power BI

`powerbi/bda_powerbi_yekun.pbix` faylını Power BI Desktop ilə açın (Power BI Desktop tələb olunur, pulsuz yüklənə bilər).

---

## 📁 Data Mənbələri

| Fayl | Təsvir |
|---|---|
| `Candy_Sales.csv` | Sifariş sətri səviyyəsində satış faktları (tarix, region, ştat, məhsul, satış, qazanc və s.) |
| `Candy_Products.csv` | Məhsul → Bölmə → Fabrik → Vahid qiymət/maya dəyəri lüğəti |
| `Candy_Factories.csv` | Hər fabrikin coğrafi koordinatları |
| `Candy_Targets.csv` | Bölmə üzrə illik satış hədəfləri |
| `Candy_uszips.csv` | ABŞ zip-kodları üzrə əhali və sıxlıq məlumatları (ictimai mənbə) |

> Qeyd: Bu, təlim/portfolio məqsədli **sintetik (fiktiv)** bir datasetdir (Roald Dahl-ın "Charlie and the Chocolate Factory" əsərindən ilhamlanan fabrik/məhsul adları ilə); real bir şirkətə aid deyil.

---

## 🇬🇧 English Summary

This repository contains an end-to-end data analytics project built on a synthetic candy-company sales dataset (2021–2024, US market):

- **`notebooks/candy_sales_analysis.ipynb`** — Full Python EDA workflow: data quality investigation (a systematic 2000-day offset found in `Ship Date`), cleaning, feature engineering, hypothesis-driven exploratory analysis, and matplotlib/seaborn visualizations.
- **`sql/candy_sales_analysis.sql`** — SQLite queries answering core business questions: revenue/profit by region, monthly & seasonal trends, Pareto (80/20) product analysis, target vs. actual by division, top zip codes by revenue and population, and shipping-mode performance.
- **`database/candy_sales.db`** — The cleaned, enriched SQLite database used by the SQL queries.
- **`powerbi/bda_powerbi_yekun.pbix`** — A two-page interactive Power BI dashboard (KPIs, map, trend chart, gauge, breakdowns by ship mode/factory/customer).
- **`data/`** — Raw source CSVs (sales, products, factories, targets, US zip demographics).

**Key findings:** Chocolate accounts for ~93% of total sales; Pacific and Atlantic are the strongest regions; delivery speed has virtually no correlation with sales (~0.01); sales show clear year-over-year growth with a strong Sep–Dec seasonal peak; and the Sugar division is falling far short of its target (2.8% achievement).

---

## 📄 Lisenziya

Bu layihə portfolio/təlim məqsədilə paylaşılır. İstifadə və yenidən istifadə sərbəstdir.
