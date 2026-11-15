# Insurance Agency Performance Analysis

## 📌 Project Overview

This project evaluates historical insurance agency performance across written premium, new-business production, retention, product mix, geography, and agency-level contribution.

The project follows a multi-tool technical workflow combining Excel-based summaries, PostgreSQL data preparation and analytical queries, and a two-page Power BI dashboard. The analysis covers an 11-year historical period from 2005 to 2015, encompassing approximately $4.19 billion in written premium across 1,623 agencies, 6 states, and 2 product lines.

The objective is to identify meaningful patterns, evaluate performance variations across dimensions, and provide actionable business recommendations based on descriptive analysis.

---

## 🛠️ Tools & Technologies

- **Excel**: Used for reviewing dataset structures, agency-level formula analysis, PivotTable summaries, and headline portfolio metric presentation.
- **PostgreSQL & SQL**: Used for raw data staging, creating typed analysis tables, text trimming, data type conversion, placeholder handling (e.g., converting 99999 to NULL), data-quality checks, and advanced queries using CTEs, window functions, percentiles, and conditional aggregation.
- **Power BI**: Used for building a two-page interactive dashboard (Executive Overview and Agency Performance Analysis) with synchronized slicers for year, state, and product line.

---

## 📂 Dataset Overview

The project uses a structured workbook and database containing:
- **Records**: 213,328 cleaned records.
- **Fields**: 45 cleaned fields in the analysis table.
- **Agencies**: 1,623 distinct agency IDs.
- **Geographic Coverage**: 6 states (IN, KY, MI, OH, PA, and WV).
- **Product Lines**: Commercial Lines (CL) and Personal Lines (PL).
- **Reporting Window**: 2005 through 2015 (with 2005 and 2015 identified as partial reporting years).
- **Main Measures**: Written premium, new-business premium, earned premium, incurred losses, retention ratio, loss ratio, policy counts, and channel quote/bind fields.

---

### Dataset Files

The complete raw dataset and Excel analysis workbook are available through Google Drive.

- **Raw Dataset (CSV):** Original insurance dataset.
- **Excel Analysis Workbook:** Contains raw data, cleaned data, formula analysis, PivotTable analysis, and dashboard.

[Access Dataset and Excel Workbook – Google Drive]([PASTE_YOUR_GOOGLE_DRIVE_LINK_HERE](https://drive.google.com/drive/folders/1CraU9t3ivMZMc1KmA0UrAVAlS89IGl5l?usp=sharing))

## 🔄 Project Workflow

### 1. Excel-Based Exploration & Summaries
- Inspected raw and cleaned dataset structures.
- Built agency-level formula analyses to compare premium, new-business contribution, record volume, and rankings.
- Constructed PivotTable summaries for agency premium, state, product line, reporting year, product code, and retention ratio.

### 2. PostgreSQL Data Preparation & Advanced Queries
- Imported source fields into a raw staging table and created a typed `insurance_analysis` table.
- Standardized text fields, converted numeric and year types, and handled placeholder values (such as 99999 to NULL).
- Performed data-quality audits for missing values, duplicate business keys, negative financial values, unusual ratio values, and reporting-period coverage.
- Leveraged aggregations, conditional aggregation, CTEs, window functions, percentiles, and ranking to evaluate agency, state, product, and time-based performance.

### 3. Power BI Executive Dashboard
- Designed a two-page dashboard containing an Executive Overview and Agency Performance Analysis.
- Integrated portfolio KPI cards, annual premium trends, state and product-line comparisons, agency rankings, retention/quote-bind indicators, and synchronized cross-page slicers.

---

## 📊 Key Findings

- **Overall Volume & New Business**: Total written premium is $4.188 billion. New-business premium is $478.63 million, representing 11.43% of written premium.
- **Agency Concentration**: Agency premium is right-skewed and highly dispersed. The average written premium per agency is ~$2.58 million, while the median is ~$571,029. The largest agency (ID 5468) accounts for 1.10% of total written premium (~$46.08M), and the top 10 agencies represent 7.26%.
- **State Performance**: Ohio (OH) is the dominant market, generating $2.450 billion (58.50% portfolio share) with a 9.41% new-business contribution. Kentucky (15.93%), Pennsylvania (13.27%), and Indiana (12.73%) exhibit above-average new-business contributions. Michigan accounts for 1.09% of premium ($45.65M) with a 34.92% new-business share on its smaller base.
- **Product Mix**: Personal Lines (PL) represents the larger share of written premium at 58.76% ($2.461B), whereas Commercial Lines (CL) achieves a higher new-business contribution at 13.86% (compared to 9.72% for PL). Top product codes include ANNIV (32.27%), HOMEOWNERS (21.37%), and COMMAUTO (11.20%).
- **Retention & Loss Ratios**: The average record-level retention ratio is 77.96% across 83,350 valid records, with Commercial Lines averaging 80.55% and Personal Lines averaging 77.53%. The portfolio-weighted loss ratio stands at 56.90% ($2.362B incurred losses divided by $4.151B earned premium). Significant data-quality variations were noted in record-level loss ratios, including missing, negative, and >100% values.

---

## 💡 Business Recommendations

Based on the analysis findings, the following recommendations are suggested for management review:
- **Protect and Review the Ohio Portfolio**: Safeguard Ohio’s massive 58.50% premium base while addressing its below-average new-business contribution (9.41%) through targeted agency and product mix reviews.
- **Study High-Contribution Markets**: Analyze successful practices in high-contribution states like Kentucky (15.93%), Pennsylvania (13.27%), and Indiana (12.73%) to test potential strategies in other markets.
- **Evaluate Product-Line Roles**: Understand the distinct growth and retention roles of PL and CL before shifting sales or retention priorities.
- **Establish Agency Peer Tiers**: Move beyond simple flat ranks by creating agency segments using premium bands, new-business contribution, retention coverage, and validated loss-ratio measures.
- **Prioritize Personal Lines Retention**: Investigate renewal patterns, product mix, and agency cohorts within PL given its lower record-level average retention ratio.
- **Strengthen Loss-Ratio & Quote/Bind Validation**: Investigate negative, above-100%, and missing loss-ratio records, and document channel quote/bind definitions before utilizing them as sales KPIs.

---

## 📁 Project Structure

```text
Insurance-Agency-Performance-Analysis/
│
├── data/
│   └── raw_insurance_data.csv
│
├── sql/
│   └── insurance_analysis_workflow.sql
│
├── excel/
│   └── Insurance_Agency_Performance_Analysis.xlsx
│
├── dashboard/
│   └── Insurance_Agency_Performance_Dashboard.pbix
│
├── reports/
│   └── Insurance_Agency_Business_Analysis_Findings_and_Recommendations.docx
│
└── README.md
