CREATE TABLE public.insurance_raw_import (
    agency_id TEXT,
    primary_agency_id TEXT,
    prod_abbr TEXT,
    prod_line TEXT,
    state_abbr TEXT,
    stat_profile_date_year TEXT,
    retention_poly_qty TEXT,
    poly_inforce_qty TEXT,
    prev_poly_inforce_qty TEXT,
    nb_wrtn_prem_amt TEXT,
    wrtn_prem_amt TEXT,
    prev_wrtn_prem_amt TEXT,
    prd_ernd_prem_amt TEXT,
    prd_incrd_losses_amt TEXT,
    months TEXT,
    retention_ratio TEXT,
    loss_ratio TEXT,
    loss_ratio_3yr TEXT,
    growth_rate_3yr TEXT,
    agency_appointment_year TEXT,
    active_producers TEXT,
    max_age TEXT,
    min_age TEXT,
    vendor_ind TEXT,
    vendor TEXT,
    pl_start_year TEXT,
    commisions_start_year TEXT,
    cl_start_year TEXT,
    activity_notes_start_year TEXT,
    cl_bound_ct_mds TEXT,
    cl_quo_ct_mds TEXT,
    cl_bound_ct_sbz TEXT,
    cl_quo_ct_sbz TEXT,
    cl_bound_ct_eqt TEXT,
    cl_quo_ct_eqt TEXT,
    pl_bound_ct_elinks TEXT,
    pl_quo_ct_elinks TEXT,
    pl_bound_ct_plrank TEXT,
    pl_quo_ct_plrank TEXT,
    pl_bound_ct_eqtte TEXT,
    pl_quo_ct_eqtte TEXT,
    pl_bound_ct_applied TEXT,
    pl_quo_ct_applied TEXT,
    pl_bound_ct_transactnow TEXT,
    pl_quo_ct_transactnow TEXT
);
-- Counting the total number of columns and records in the raw import table.

SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'insurance_raw_import';

SELECT COUNT(*) AS total_records
FROM insurance_raw_import;


-- Converting text values into numeric format and handle blank values as NULL

SELECT
    ROUND(SUM(NULLIF(TRIM(wrtn_prem_amt), '')::NUMERIC), 2)
        AS total_written_premium,

    ROUND(SUM(NULLIF(TRIM(nb_wrtn_prem_amt), '')::NUMERIC), 2)
        AS total_new_business_premium

FROM insurance_raw_import;

--Creating Table for analysis

DROP TABLE IF EXISTS public.insurance_analysis;

CREATE TABLE public.insurance_analysis AS
SELECT
    agency_id::INTEGER AS agency_id,

    NULLIF(NULLIF(BTRIM(primary_agency_id), ''), '99999')::INTEGER
        AS primary_agency_id,

    BTRIM(prod_abbr) AS prod_abbr,
    BTRIM(prod_line) AS prod_line,
    BTRIM(state_abbr) AS state_abbr,

    NULLIF(BTRIM(stat_profile_date_year), '')::INTEGER
        AS stat_profile_date_year,

    NULLIF(BTRIM(retention_poly_qty), '')::INTEGER
        AS retention_poly_qty,

    NULLIF(BTRIM(poly_inforce_qty), '')::INTEGER
        AS poly_inforce_qty,

    NULLIF(NULLIF(BTRIM(prev_poly_inforce_qty), ''), '99999')::INTEGER
        AS prev_poly_inforce_qty,

    NULLIF(NULLIF(BTRIM(nb_wrtn_prem_amt), ''), '99999')::NUMERIC
        AS nb_wrtn_prem_amt,

    NULLIF(BTRIM(wrtn_prem_amt), '')::NUMERIC AS wrtn_prem_amt,

    NULLIF(NULLIF(BTRIM(prev_wrtn_prem_amt), ''), '99999')::NUMERIC
        AS prev_wrtn_prem_amt,

    NULLIF(BTRIM(prd_ernd_prem_amt), '')::NUMERIC
        AS prd_ernd_prem_amt,

    NULLIF(BTRIM(prd_incrd_losses_amt), '')::NUMERIC
        AS prd_incrd_losses_amt,

    NULLIF(BTRIM(months), '')::INTEGER AS months,

    NULLIF(BTRIM(retention_ratio), '')::NUMERIC AS retention_ratio,

    CASE
        WHEN BTRIM(loss_ratio) IN ('', '99997', '99998', '99999')
        THEN NULL
        ELSE BTRIM(loss_ratio)::NUMERIC
    END AS loss_ratio,

    NULLIF(BTRIM(loss_ratio_3yr), '')::NUMERIC AS loss_ratio_3yr,

    NULLIF(BTRIM(growth_rate_3yr), '')::NUMERIC AS growth_rate_3yr,

    NULLIF(NULLIF(BTRIM(agency_appointment_year), ''), '99999')::INTEGER
        AS agency_appointment_year,

    NULLIF(NULLIF(BTRIM(active_producers), ''), '99999')::INTEGER
        AS active_producers,

    NULLIF(NULLIF(BTRIM(max_age), ''), '99999')::INTEGER AS max_age,
    NULLIF(NULLIF(BTRIM(min_age), ''), '99999')::INTEGER AS min_age,

    BTRIM(vendor_ind) AS vendor_ind,
    BTRIM(vendor) AS vendor,

    NULLIF(NULLIF(BTRIM(pl_start_year), ''), '99999')::INTEGER
        AS pl_start_year,

    NULLIF(NULLIF(BTRIM(commisions_start_year), ''), '99999')::INTEGER
        AS commisions_start_year,

    NULLIF(NULLIF(BTRIM(cl_start_year), ''), '99999')::INTEGER
        AS cl_start_year,

    NULLIF(NULLIF(BTRIM(activity_notes_start_year), ''), '99999')::INTEGER
        AS activity_notes_start_year,

    NULLIF(NULLIF(BTRIM(cl_bound_ct_mds), ''), '99999')::INTEGER
        AS cl_bound_ct_mds,

    NULLIF(NULLIF(BTRIM(cl_quo_ct_mds), ''), '99999')::INTEGER
        AS cl_quo_ct_mds,

    NULLIF(NULLIF(BTRIM(cl_bound_ct_sbz), ''), '99999')::INTEGER
        AS cl_bound_ct_sbz,

    NULLIF(NULLIF(BTRIM(cl_quo_ct_sbz), ''), '99999')::INTEGER
        AS cl_quo_ct_sbz,

    NULLIF(NULLIF(BTRIM(cl_bound_ct_eqt), ''), '99999')::INTEGER
        AS cl_bound_ct_eqt,

    NULLIF(NULLIF(BTRIM(cl_quo_ct_eqt), ''), '99999')::INTEGER
        AS cl_quo_ct_eqt,

    NULLIF(NULLIF(BTRIM(pl_bound_ct_elinks), ''), '99999')::INTEGER
        AS pl_bound_ct_elinks,

    NULLIF(NULLIF(BTRIM(pl_quo_ct_elinks), ''), '99999')::INTEGER
        AS pl_quo_ct_elinks,

    NULLIF(NULLIF(BTRIM(pl_bound_ct_plrank), ''), '99999')::INTEGER
        AS pl_bound_ct_plrank,

    NULLIF(NULLIF(BTRIM(pl_quo_ct_plrank), ''), '99999')::INTEGER
        AS pl_quo_ct_plrank,

    NULLIF(NULLIF(BTRIM(pl_bound_ct_eqtte), ''), '99999')::INTEGER
        AS pl_bound_ct_eqtte,

    NULLIF(NULLIF(BTRIM(pl_quo_ct_eqtte), ''), '99999')::INTEGER
        AS pl_quo_ct_eqtte,

    NULLIF(NULLIF(BTRIM(pl_bound_ct_applied), ''), '99999')::INTEGER
        AS pl_bound_ct_applied,

    NULLIF(NULLIF(BTRIM(pl_quo_ct_applied), ''), '99999')::INTEGER
        AS pl_quo_ct_applied,

    NULLIF(NULLIF(BTRIM(pl_bound_ct_transactnow), ''), '99999')::INTEGER
        AS pl_bound_ct_transactnow,

    NULLIF(NULLIF(BTRIM(pl_quo_ct_transactnow), ''), '99999')::INTEGER
        AS pl_quo_ct_transactnow

FROM public.insurance_raw_import;

-- Checking total records

SELECT COUNT(*) AS total_records
FROM public.insurance_analysis;


-- Inspecting column names and data types

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'insurance_analysis'
ORDER BY ordinal_position;

-- Identifying special placeholder values in ratio columns

SELECT
    'retention_ratio' AS column_name,
    COUNT(*) FILTER (WHERE retention_ratio = 99999) AS special_values
FROM insurance_analysis

UNION ALL

SELECT
    'loss_ratio',
    COUNT(*) FILTER (WHERE loss_ratio IN (99997, 99998, 99999))
FROM insurance_analysis

UNION ALL

SELECT
    'loss_ratio_3yr',
    COUNT(*) FILTER (WHERE loss_ratio_3yr = 99999)
FROM insurance_analysis;

-- STEP 4: Verify all three ratio columns

SELECT
    retention_ratio,
    loss_ratio,
    loss_ratio_3yr
FROM insurance_analysis
LIMIT 5;


-- Checking the minimum and maximum ratio values

SELECT
    MIN(retention_ratio) AS min_retention_ratio,
    MAX(retention_ratio) AS max_retention_ratio,
    MIN(loss_ratio) AS min_loss_ratio,
    MAX(loss_ratio) AS max_loss_ratio,
    MIN(loss_ratio_3yr) AS min_loss_ratio_3yr,
    MAX(loss_ratio_3yr) AS max_loss_ratio_3yr
FROM insurance_analysis;

-- Inspecting the 10 highest loss ratio values

SELECT
    agency_id,
    prod_line,
    state_abbr,
    stat_profile_date_year,
    loss_ratio
FROM insurance_analysis
WHERE loss_ratio IS NOT NULL
ORDER BY loss_ratio DESC
LIMIT 10;

-- Investigating the highest loss ratio record

SELECT
    agency_id,
    prod_line,
    state_abbr,
    stat_profile_date_year,
    prd_ernd_prem_amt,
    prd_incrd_losses_amt,
    loss_ratio
FROM insurance_analysis
WHERE agency_id = 3593
  AND prod_line = 'CL'
  AND state_abbr = 'MI'
  AND stat_profile_date_year = 2015;

  -- Inspecting reporting periods for agency 3593

SELECT
    agency_id,
    months,
    prd_ernd_prem_amt,
    prd_incrd_losses_amt,
    loss_ratio
FROM insurance_analysis
WHERE agency_id = 3593
  AND prod_line = 'CL'
  AND state_abbr = 'MI'
  AND stat_profile_date_year = 2015;

  -- Comparing the original imported ratio with the analysis table

SELECT
    agency_id,
    months,
    prd_ernd_prem_amt,
    prd_incrd_losses_amt,
    loss_ratio
FROM insurance_raw_import
WHERE agency_id = '3593'
  AND prod_line = 'CL'
  AND state_abbr = 'MI'
  AND stat_profile_date_year = '2015';

  -- Counting negative loss ratios

SELECT
    COUNT(*) AS negative_loss_ratio_records
FROM insurance_analysis
WHERE loss_ratio < 0;

-- Counting loss ratios above 100%

SELECT
    COUNT(*) AS loss_ratio_above_100
FROM insurance_analysis
WHERE loss_ratio > 100;

-- Counting loss ratios within the 0 to 100 range

SELECT
    COUNT(*) AS normal_range_records
FROM insurance_analysis
WHERE loss_ratio BETWEEN 0 AND 100;

-- Assessing missing values in key business columns

SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE agency_id IS NULL) AS missing_agency_id,
    COUNT(*) FILTER (WHERE prod_line IS NULL) AS missing_prod_line,
    COUNT(*) FILTER (WHERE state_abbr IS NULL) AS missing_state,
    COUNT(*) FILTER (WHERE wrtn_prem_amt IS NULL) AS missing_written_premium,
    COUNT(*) FILTER (WHERE nb_wrtn_prem_amt IS NULL) AS missing_new_business_premium,
    COUNT(*) FILTER (WHERE retention_ratio IS NULL) AS missing_retention_ratio,
    COUNT(*) FILTER (WHERE loss_ratio IS NULL) AS missing_loss_ratio,
    COUNT(*) FILTER (WHERE loss_ratio_3yr IS NULL) AS missing_loss_ratio_3yr
FROM insurance_analysis;

-- Checking duplicate agency, product, state and reporting-period records

SELECT
    agency_id,
    prod_abbr,
    state_abbr,
    stat_profile_date_year,
    months,
    COUNT(*) AS duplicate_count
FROM insurance_analysis
GROUP BY
    agency_id,
    prod_abbr,
    state_abbr,
    stat_profile_date_year,
    months
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

-- Checking negative values in financial columns

SELECT
    COUNT(*) FILTER (WHERE wrtn_prem_amt < 0) AS negative_written_premium,
    COUNT(*) FILTER (WHERE nb_wrtn_prem_amt < 0) AS negative_new_business_premium,
    COUNT(*) FILTER (WHERE prd_ernd_prem_amt < 0) AS negative_earned_premium,
    COUNT(*) FILTER (WHERE prd_incrd_losses_amt < 0) AS negative_incurred_losses
FROM insurance_analysis;

-- Inspecting records with negative written premium

SELECT
    agency_id,
    prod_abbr,
    prod_line,
    state_abbr,
    stat_profile_date_year,
    months,
    wrtn_prem_amt
FROM insurance_analysis
WHERE wrtn_prem_amt < 0
ORDER BY wrtn_prem_amt ASC
LIMIT 10;


-- Checking the distribution of reporting months

SELECT
    months,
    COUNT(*) AS record_count
FROM insurance_analysis
GROUP BY months
ORDER BY months;

-- Checking reporting months by year

SELECT
    stat_profile_date_year,
    months,
    COUNT(*) AS record_count
FROM insurance_analysis
GROUP BY
    stat_profile_date_year,
    months
ORDER BY
    stat_profile_date_year,
    months;


-- Summarising dataset coverage by year

SELECT
    stat_profile_date_year,
    COUNT(*) AS total_records,
    COUNT(DISTINCT agency_id) AS unique_agencies
FROM insurance_analysis
GROUP BY stat_profile_date_year
ORDER BY stat_profile_date_year;


-- Checking product line distribution

SELECT
    prod_line,
    COUNT(*) AS total_records,
    COUNT(DISTINCT agency_id) AS unique_agencies
FROM insurance_analysis
GROUP BY prod_line
ORDER BY total_records DESC;


-- Checking state distribution

SELECT
    state_abbr,
    COUNT(*) AS total_records,
    COUNT(DISTINCT agency_id) AS unique_agencies
FROM insurance_analysis
GROUP BY state_abbr
ORDER BY total_records DESC;


-- Analysing product line distribution by state

SELECT
    state_abbr,
    prod_line,
    COUNT(*) AS total_records,
    COUNT(DISTINCT agency_id) AS unique_agencies
FROM insurance_analysis
GROUP BY
    state_abbr,
    prod_line
ORDER BY
    state_abbr,
    total_records DESC;


-- Comparing premium performance by state and product line

SELECT
    state_abbr,
    prod_line,
    SUM(wrtn_prem_amt) AS total_written_premium,
    SUM(nb_wrtn_prem_amt) AS total_new_business_premium,
    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0 /
        NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct
FROM insurance_analysis
GROUP BY
    state_abbr,
    prod_line
ORDER BY
    state_abbr,
    prod_line;


-- Analysing written premium by individual product

SELECT
    prod_line,
    prod_abbr,
    COUNT(*) AS total_records,
    SUM(wrtn_prem_amt) AS total_written_premium,
    SUM(nb_wrtn_prem_amt) AS total_new_business_premium,
    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0 /
        NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct
FROM insurance_analysis
GROUP BY
    prod_line,
    prod_abbr
ORDER BY total_written_premium DESC;



-- Identifying products with zero or negative written premium

SELECT
    prod_line,
    prod_abbr,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE wrtn_prem_amt = 0
    ) AS zero_premium_records,
    COUNT(*) FILTER (
        WHERE wrtn_prem_amt < 0
    ) AS negative_premium_records,
    SUM(wrtn_prem_amt) AS total_written_premium
FROM insurance_analysis
GROUP BY
    prod_line,
    prod_abbr
HAVING
    COUNT(*) FILTER (WHERE wrtn_prem_amt <= 0) > 0
ORDER BY total_written_premium;



-- Identifying products with zero or negative written premium

SELECT
    prod_line,
    prod_abbr,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE wrtn_prem_amt = 0
    ) AS zero_premium_records,
    COUNT(*) FILTER (
        WHERE wrtn_prem_amt < 0
    ) AS negative_premium_records,
    SUM(wrtn_prem_amt) AS total_written_premium
FROM insurance_analysis
GROUP BY
    prod_line,
    prod_abbr
HAVING
    COUNT(*) FILTER (WHERE wrtn_prem_amt <= 0) > 0
ORDER BY total_written_premium;



-- Identifying the top 10 agencies by written premium

SELECT
    agency_id,
    COUNT(*) AS total_records,
    SUM(wrtn_prem_amt) AS total_written_premium,
    SUM(nb_wrtn_prem_amt) AS total_new_business_premium,
    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0 /
        NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct
FROM insurance_analysis
GROUP BY agency_id
ORDER BY total_written_premium DESC
LIMIT 10;


-- Comparing average written premium per agency record

SELECT
    agency_id,
    COUNT(*) AS total_records,
    SUM(wrtn_prem_amt) AS total_written_premium,
    ROUND(
        SUM(wrtn_prem_amt) / NULLIF(COUNT(*), 0),
        2
    ) AS avg_premium_per_record
FROM insurance_analysis
GROUP BY agency_id
ORDER BY avg_premium_per_record DESC
LIMIT 10;


-- Summarising written premium distribution across agencies

SELECT
    COUNT(*) AS total_agencies,
    ROUND(AVG(total_written_premium), 2) AS average_agency_premium,
    ROUND(MIN(total_written_premium), 2) AS minimum_agency_premium,
    ROUND(MAX(total_written_premium), 2) AS maximum_agency_premium,
    ROUND(
        PERCENTILE_CONT(0.25)
        WITHIN GROUP (ORDER BY total_written_premium)::NUMERIC,
        2
    ) AS q1_premium,
    ROUND(
        PERCENTILE_CONT(0.50)
        WITHIN GROUP (ORDER BY total_written_premium)::NUMERIC,
        2
    ) AS median_agency_premium,
    ROUND(
        PERCENTILE_CONT(0.75)
        WITHIN GROUP (ORDER BY total_written_premium)::NUMERIC,
        2
    ) AS q3_premium
FROM (
    SELECT
        agency_id,
        SUM(wrtn_prem_amt) AS total_written_premium
    FROM insurance_analysis
    GROUP BY agency_id
) agency_summary;



-- Ranking agencies by NB contribution using the median premium threshold

SELECT
    agency_id,
    COUNT(*) AS total_records,
    SUM(wrtn_prem_amt) AS total_written_premium,
    SUM(nb_wrtn_prem_amt) AS total_new_business_premium,
    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0 /
        NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct
FROM insurance_analysis
GROUP BY agency_id
HAVING SUM(wrtn_prem_amt) >= 571029.11
ORDER BY nb_contribution_pct DESC
LIMIT 10;



-- Identifying agencies with the highest average retention ratio

SELECT
    agency_id,
    COUNT(*) AS total_records,
    ROUND(AVG(retention_ratio), 4) AS avg_retention_ratio,
    ROUND(AVG(retention_ratio) * 100, 2) AS retention_pct,
    SUM(wrtn_prem_amt) AS total_written_premium
FROM insurance_analysis
GROUP BY agency_id
HAVING
    COUNT(retention_ratio) > 0
    AND SUM(wrtn_prem_amt) >= 571029.11
ORDER BY avg_retention_ratio DESC
LIMIT 10;



-- Comparing agency retention and new-business contribution

SELECT
    agency_id,
    COUNT(*) AS total_records,
    SUM(wrtn_prem_amt) AS total_written_premium,
    ROUND(AVG(retention_ratio) * 100, 2) AS retention_pct,
    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0 /
        NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct
FROM insurance_analysis
GROUP BY agency_id
HAVING
    SUM(wrtn_prem_amt) >= 571029.11
    AND AVG(retention_ratio) IS NOT NULL
ORDER BY
    retention_pct DESC,
    nb_contribution_pct DESC
LIMIT 15;



-- Comparing agency performance across product lines

SELECT
    agency_id,
    prod_line,
    COUNT(*) AS total_records,
    SUM(wrtn_prem_amt) AS total_written_premium,
    SUM(nb_wrtn_prem_amt) AS total_new_business_premium,
    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0 /
        NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct
FROM insurance_analysis
GROUP BY
    agency_id,
    prod_line
ORDER BY
    agency_id,
    prod_line;


-- Comparing CL and PL performance side by side

SELECT
    agency_id,

    SUM(wrtn_prem_amt) FILTER (
        WHERE prod_line = 'CL'
    ) AS cl_written_premium,

    ROUND(
        SUM(nb_wrtn_prem_amt) FILTER (
            WHERE prod_line = 'CL'
        ) * 100.0 /
        NULLIF(
            SUM(wrtn_prem_amt) FILTER (
                WHERE prod_line = 'CL'
            ), 0
        ), 2
    ) AS cl_nb_contribution_pct,

    SUM(wrtn_prem_amt) FILTER (
        WHERE prod_line = 'PL'
    ) AS pl_written_premium,

    ROUND(
        SUM(nb_wrtn_prem_amt) FILTER (
            WHERE prod_line = 'PL'
        ) * 100.0 /
        NULLIF(
            SUM(wrtn_prem_amt) FILTER (
                WHERE prod_line = 'PL'
            ), 0
        ), 2
    ) AS pl_nb_contribution_pct

FROM insurance_analysis
GROUP BY agency_id

HAVING SUM(wrtn_prem_amt) >= 571029.11

ORDER BY SUM(wrtn_prem_amt) DESC
LIMIT 15;



-- Comparing average retention by agency and product line

SELECT
    agency_id,

    COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'CL'
    ) AS cl_retention_records,

    ROUND(
        AVG(retention_ratio) FILTER (
            WHERE prod_line = 'CL'
        ) * 100, 2
    ) AS cl_retention_pct,

    COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'PL'
    ) AS pl_retention_records,

    ROUND(
        AVG(retention_ratio) FILTER (
            WHERE prod_line = 'PL'
        ) * 100, 2
    ) AS pl_retention_pct

FROM insurance_analysis
GROUP BY agency_id

HAVING SUM(wrtn_prem_amt) >= 571029.11

ORDER BY agency_id;


-- Identifying agencies with the largest CL and PL retention gaps

SELECT
    agency_id,

    COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'CL'
    ) AS cl_retention_records,

    ROUND(
        AVG(retention_ratio) FILTER (
            WHERE prod_line = 'CL'
        ) * 100, 2
    ) AS cl_retention_pct,

    COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'PL'
    ) AS pl_retention_records,

    ROUND(
        AVG(retention_ratio) FILTER (
            WHERE prod_line = 'PL'
        ) * 100, 2
    ) AS pl_retention_pct,

    ROUND(
        (
            AVG(retention_ratio) FILTER (
                WHERE prod_line = 'CL'
            ) -
            AVG(retention_ratio) FILTER (
                WHERE prod_line = 'PL'
            )
        ) * 100, 2
    ) AS retention_gap_pct

FROM insurance_analysis
GROUP BY agency_id

HAVING
    SUM(wrtn_prem_amt) >= 571029.11
    AND COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'CL'
    ) >= 10
    AND COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'PL'
    ) >= 10

ORDER BY ABS(
    AVG(retention_ratio) FILTER (
        WHERE prod_line = 'CL'
    ) -
    AVG(retention_ratio) FILTER (
        WHERE prod_line = 'PL'
    )
) DESC

LIMIT 15;


-- Identifying agencies with strong retention in both product lines

SELECT
    agency_id,

    COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'CL'
    ) AS cl_retention_records,

    ROUND(
        AVG(retention_ratio) FILTER (
            WHERE prod_line = 'CL'
        ) * 100, 2
    ) AS cl_retention_pct,

    COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'PL'
    ) AS pl_retention_records,

    ROUND(
        AVG(retention_ratio) FILTER (
            WHERE prod_line = 'PL'
        ) * 100, 2
    ) AS pl_retention_pct

FROM insurance_analysis
GROUP BY agency_id

HAVING
    SUM(wrtn_prem_amt) >= 571029.11

    AND COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'CL'
    ) >= 10

    AND COUNT(retention_ratio) FILTER (
        WHERE prod_line = 'PL'
    ) >= 10

    AND AVG(retention_ratio) FILTER (
        WHERE prod_line = 'CL'
    ) >= 0.85

    AND AVG(retention_ratio) FILTER (
        WHERE prod_line = 'PL'
    ) >= 0.85

ORDER BY
    (
        AVG(retention_ratio) FILTER (
            WHERE prod_line = 'CL'
        ) +
        AVG(retention_ratio) FILTER (
            WHERE prod_line = 'PL'
        )
    ) / 2 DESC

LIMIT 15;


-- Examining the distribution of three year agency growth rates

SELECT
    COUNT(growth_rate_3yr) AS valid_records,

    COUNT(*) FILTER (
        WHERE growth_rate_3yr IS NULL
    ) AS missing_records,

    ROUND(AVG(growth_rate_3yr), 2) AS average_growth_rate,

    ROUND(MIN(growth_rate_3yr), 2) AS minimum_growth_rate,

    ROUND(
        PERCENTILE_CONT(0.50)
        WITHIN GROUP (ORDER BY growth_rate_3yr)::NUMERIC, 2
    ) AS median_growth_rate,

    ROUND(
        PERCENTILE_CONT(0.75)
        WITHIN GROUP (ORDER BY growth_rate_3yr)::NUMERIC, 2
    ) AS third_quartile_growth_rate,

    ROUND(MAX(growth_rate_3yr), 2) AS maximum_growth_rate

FROM insurance_analysis;



-- Categorizing threeyear growth performance

SELECT
    CASE
        WHEN growth_rate_3yr > 0 THEN 'Positive Growth'
        WHEN growth_rate_3yr < 0 THEN 'Negative Growth'
        WHEN growth_rate_3yr = 0 THEN 'No Growth'
        ELSE 'Missing'
    END AS growth_category,

    COUNT(*) AS record_count,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM insurance_analysis), 2
    ) AS percentage

FROM insurance_analysis

GROUP BY
    CASE
        WHEN growth_rate_3yr > 0 THEN 'Positive Growth'
        WHEN growth_rate_3yr < 0 THEN 'Negative Growth'
        WHEN growth_rate_3yr = 0 THEN 'No Growth'
        ELSE 'Missing'
    END

ORDER BY record_count DESC;


-- Ranking agencies by average three year growth

SELECT
    agency_id,

    COUNT(growth_rate_3yr) AS valid_growth_records,

    ROUND(
        AVG(growth_rate_3yr) * 100, 2
    ) AS avg_growth_pct,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium

FROM insurance_analysis

GROUP BY agency_id

HAVING
    COUNT(growth_rate_3yr) >= 10
    AND SUM(wrtn_prem_amt) >= 571029.11

ORDER BY AVG(growth_rate_3yr) DESC

LIMIT 15;



-- Inspecting the highest individual three year growth values

SELECT
    agency_id,
    prod_line,
    prod_abbr,
    state_abbr,
    stat_profile_date_year,
    months,
    growth_rate_3yr,
    wrtn_prem_amt,
    prev_wrtn_prem_amt

FROM insurance_analysis

WHERE growth_rate_3yr IS NOT NULL

ORDER BY growth_rate_3yr DESC

LIMIT 15;



-- Checking distinct growth rates within each agency

SELECT
    agency_id,

    COUNT(*) AS total_records,

    COUNT(growth_rate_3yr) AS valid_growth_records,

    COUNT(DISTINCT growth_rate_3yr) AS distinct_growth_rates,

    MIN(growth_rate_3yr) AS minimum_growth_rate,

    MAX(growth_rate_3yr) AS maximum_growth_rate

FROM insurance_analysis

WHERE growth_rate_3yr IS NOT NULL

GROUP BY agency_id

HAVING COUNT(growth_rate_3yr) >= 10

ORDER BY distinct_growth_rates ASC, valid_growth_records DESC

LIMIT 15;



-- Examining how many distinct growth rates agencies have

SELECT
    distinct_growth_rates,

    COUNT(*) AS agency_count

FROM (
    SELECT
        agency_id,
        COUNT(DISTINCT growth_rate_3yr) AS distinct_growth_rates

    FROM insurance_analysis

    WHERE growth_rate_3yr IS NOT NULL

    GROUP BY agency_id
) AS agency_growth

GROUP BY distinct_growth_rates

ORDER BY distinct_growth_rates;



-- Examineing distinct growth rates within each agency and year

WITH agency_year_growth AS (
    SELECT
        agency_id,
        stat_profile_date_year,
        COUNT(growth_rate_3yr) AS valid_records,
        COUNT(DISTINCT growth_rate_3yr) AS distinct_growth_rates
    FROM insurance_analysis
    WHERE growth_rate_3yr IS NOT NULL
    GROUP BY agency_id, stat_profile_date_year
)

SELECT
    COUNT(*) AS agency_year_groups,

    COUNT(*) FILTER (
        WHERE distinct_growth_rates = 1
    ) AS groups_with_one_growth_rate,

    COUNT(*) FILTER (
        WHERE distinct_growth_rates > 1
    ) AS groups_with_multiple_growth_rates,

    ROUND(
        AVG(distinct_growth_rates), 2
    ) AS average_distinct_growth_rates,

    MAX(distinct_growth_rates) AS maximum_distinct_growth_rates

FROM agency_year_growth;


-- Checking growth rate variation by agency, year and product line

SELECT
    prod_line,
    COUNT(*) AS total_records,
    COUNT(growth_rate_3yr) AS valid_growth_records,
    COUNT(DISTINCT growth_rate_3yr) AS distinct_growth_rates,
    ROUND(AVG(growth_rate_3yr) * 100, 2) AS average_growth_pct

FROM insurance_analysis

WHERE growth_rate_3yr IS NOT NULL

GROUP BY prod_line

ORDER BY prod_line;


-- Compare three year growth rates by product line and year

SELECT
    stat_profile_date_year,
    prod_line,

    COUNT(growth_rate_3yr) AS valid_records,

    ROUND(
        AVG(growth_rate_3yr) * 100, 2
    ) AS average_growth_pct,

    ROUND(
        MIN(growth_rate_3yr) * 100, 2
    ) AS minimum_growth_pct,

    ROUND(
        MAX(growth_rate_3yr) * 100, 2
    ) AS maximum_growth_pct

FROM insurance_analysis

WHERE growth_rate_3yr IS NOT NULL

GROUP BY stat_profile_date_year, prod_line

ORDER BY stat_profile_date_year, prod_line;



-- Compare stored growth rates with written premium changes

SELECT
    agency_id,
    prod_line,
    prod_abbr,
    state_abbr,
    stat_profile_date_year,
    months,
    wrtn_prem_amt,
    prev_wrtn_prem_amt,
    growth_rate_3yr,

    ROUND(
        (
            (wrtn_prem_amt - prev_wrtn_prem_amt)
            / NULLIF(prev_wrtn_prem_amt, 0)
        ) * 100,
        2
    ) AS calculated_growth_pct

FROM insurance_analysis

WHERE growth_rate_3yr IS NOT NULL
  AND prev_wrtn_prem_amt > 0
  AND wrtn_prem_amt IS NOT NULL

ORDER BY agency_id, stat_profile_date_year

LIMIT 15;


-- Checking growth rate consistency within agency, year and product line

WITH growth_groups AS (
    SELECT
        agency_id,
        stat_profile_date_year,
        prod_line,

        COUNT(*) AS total_records,

        COUNT(DISTINCT growth_rate_3yr) AS distinct_growth_rates

    FROM insurance_analysis

    WHERE growth_rate_3yr IS NOT NULL

    GROUP BY
        agency_id,
        stat_profile_date_year,
        prod_line
)

SELECT
    COUNT(*) AS total_groups,

    COUNT(*) FILTER (
        WHERE distinct_growth_rates = 1
    ) AS groups_with_one_growth_rate,

    COUNT(*) FILTER (
        WHERE distinct_growth_rates > 1
    ) AS groups_with_multiple_growth_rates,

    ROUND(
        AVG(distinct_growth_rates), 2
    ) AS average_distinct_growth_rates,

    MAX(distinct_growth_rates) AS maximum_distinct_growth_rates

FROM growth_groups;


-- Counting agencies with valid growth data by year and product line

SELECT
    stat_profile_date_year,
    prod_line,

    COUNT(DISTINCT agency_id) AS agencies_with_growth_data,

    COUNT(*) AS total_records,

    ROUND(
        AVG(growth_rate_3yr) * 100, 2
    ) AS average_growth_pct

FROM insurance_analysis

WHERE growth_rate_3yr IS NOT NULL

GROUP BY
    stat_profile_date_year,
    prod_line

ORDER BY
    stat_profile_date_year,
    prod_line;


-- Counting agencies with growth data in both product lines by year

SELECT
    stat_profile_date_year,

    COUNT(*) AS agencies_with_both_lines,

    COUNT(*) FILTER (
        WHERE has_cl = 1
    ) AS agencies_with_cl,

    COUNT(*) FILTER (
        WHERE has_pl = 1
    ) AS agencies_with_pl

FROM (
    SELECT
        agency_id,
        stat_profile_date_year,

        MAX(CASE WHEN prod_line = 'CL' THEN 1 ELSE 0 END) AS has_cl,

        MAX(CASE WHEN prod_line = 'PL' THEN 1 ELSE 0 END) AS has_pl

    FROM insurance_analysis

    WHERE growth_rate_3yr IS NOT NULL

    GROUP BY agency_id, stat_profile_date_year
) AS agency_lines

WHERE has_cl = 1
  AND has_pl = 1

GROUP BY stat_profile_date_year

ORDER BY stat_profile_date_year;


-- Comparing CL and PL growth within the same agencies

WITH agency_growth AS (
    SELECT
        agency_id,
        stat_profile_date_year,

        AVG(growth_rate_3yr) FILTER (
            WHERE prod_line = 'CL'
        ) AS cl_growth,

        AVG(growth_rate_3yr) FILTER (
            WHERE prod_line = 'PL'
        ) AS pl_growth

    FROM insurance_analysis

    WHERE growth_rate_3yr IS NOT NULL

    GROUP BY
        agency_id,
        stat_profile_date_year
    HAVING
        COUNT(DISTINCT prod_line) = 2
)

SELECT
    stat_profile_date_year,

    COUNT(*) AS comparable_agencies,

    ROUND(AVG(cl_growth) * 100, 2) AS average_cl_growth_pct,

    ROUND(AVG(pl_growth) * 100, 2) AS average_pl_growth_pct,

    ROUND(
        AVG(cl_growth - pl_growth) * 100, 2
    ) AS average_growth_gap_pct

FROM agency_growth

GROUP BY stat_profile_date_year

ORDER BY stat_profile_date_year;



-- Summarizing CL versus PL growth across all comparable agency-years

WITH agency_growth AS (
    SELECT
        agency_id,
        stat_profile_date_year,

        AVG(growth_rate_3yr) FILTER (
            WHERE prod_line = 'CL'
        ) AS cl_growth,

        AVG(growth_rate_3yr) FILTER (
            WHERE prod_line = 'PL'
        ) AS pl_growth

    FROM insurance_analysis

    WHERE growth_rate_3yr IS NOT NULL

    GROUP BY
        agency_id,
        stat_profile_date_year

    HAVING COUNT(DISTINCT prod_line) = 2
)

SELECT
    COUNT(*) AS total_agency_year_comparisons,

    ROUND(AVG(cl_growth) * 100, 2) AS overall_cl_growth_pct,

    ROUND(AVG(pl_growth) * 100, 2) AS overall_pl_growth_pct,

    ROUND(
        AVG(cl_growth - pl_growth) * 100,
        2
    ) AS overall_growth_gap_pct,

    COUNT(*) FILTER (
        WHERE cl_growth > pl_growth
    ) AS cl_higher_count,

    COUNT(*) FILTER (
        WHERE pl_growth > cl_growth
    ) AS pl_higher_count,

    COUNT(*) FILTER (
        WHERE cl_growth = pl_growth
    ) AS equal_count

FROM agency_growth;



-- Segmenting agencies into written premium quartiles

WITH agency_premium AS (
    SELECT
        agency_id,
        SUM(wrtn_prem_amt) AS total_written_premium
    FROM insurance_analysis
    GROUP BY agency_id
),

agency_segments AS (
    SELECT
        agency_id,
        total_written_premium,

        NTILE(4) OVER (
            ORDER BY total_written_premium
        ) AS premium_quartile

    FROM agency_premium
)

SELECT
    premium_quartile,

    COUNT(*) AS agency_count,

    ROUND(
        MIN(total_written_premium), 2
    ) AS minimum_premium,

    ROUND(
        MAX(total_written_premium), 2
    ) AS maximum_premium,

    ROUND(
        AVG(total_written_premium), 2
    ) AS average_premium,

    ROUND(
        SUM(total_written_premium), 2
    ) AS total_premium

FROM agency_segments

GROUP BY premium_quartile

ORDER BY premium_quartile;



-- Comparing new business contribution across premium segments

WITH agency_performance AS (
    SELECT
        agency_id,
        SUM(wrtn_prem_amt) AS total_written_premium,
        SUM(nb_wrtn_prem_amt) AS total_new_business_premium
    FROM insurance_analysis
    GROUP BY agency_id
),

agency_segments AS (
    SELECT
        *,
        NTILE(4) OVER (
            ORDER BY total_written_premium
        ) AS premium_quartile
    FROM agency_performance
)

SELECT
    premium_quartile,

    COUNT(*) AS agency_count,

    COUNT(*) FILTER (
        WHERE total_written_premium <= 0
    ) AS agencies_with_zero_or_negative_premium,

    ROUND(
        SUM(total_written_premium), 2
    ) AS total_written_premium,

    ROUND(
        SUM(total_new_business_premium), 2
    ) AS total_new_business_premium,

    ROUND(
        SUM(total_new_business_premium) * 100.0
        / NULLIF(SUM(total_written_premium), 0),
        2
    ) AS nb_contribution_pct

FROM agency_segments

GROUP BY premium_quartile

ORDER BY premium_quartile;



-- Comparing average retention across agency premium segments

WITH agency_performance AS (
    SELECT
        agency_id,
        SUM(wrtn_prem_amt) AS total_written_premium,
        AVG(retention_ratio) AS avg_retention
    FROM insurance_analysis
    GROUP BY agency_id
),

agency_segments AS (
    SELECT
        *,
        NTILE(4) OVER (
            ORDER BY total_written_premium
        ) AS premium_quartile
    FROM agency_performance
)

SELECT
    premium_quartile,

    COUNT(*) AS agency_count,

    COUNT(avg_retention) AS agencies_with_retention_data,

    ROUND(
        AVG(avg_retention) * 100,
        2
    ) AS average_retention_pct,

    ROUND(
        MIN(avg_retention) * 100,
        2
    ) AS minimum_retention_pct,

    ROUND(
        MAX(avg_retention) * 100,
        2
    ) AS maximum_retention_pct

FROM agency_segments

GROUP BY premium_quartile

ORDER BY premium_quartile;


-- Comparing average loss ratios across agency premium segments

WITH agency_performance AS (
    SELECT
        agency_id,
        SUM(wrtn_prem_amt) AS total_written_premium,
        AVG(loss_ratio) AS avg_loss_ratio
    FROM insurance_analysis
    GROUP BY agency_id
),

agency_segments AS (
    SELECT
        *,
        NTILE(4) OVER (
            ORDER BY total_written_premium
        ) AS premium_quartile
    FROM agency_performance
)

SELECT
    premium_quartile,

    COUNT(*) AS agency_count,

    COUNT(avg_loss_ratio) AS agencies_with_loss_ratio_data,

    ROUND(
        AVG(avg_loss_ratio) * 100,
        2
    ) AS average_loss_ratio_pct,

    ROUND(
        MIN(avg_loss_ratio) * 100,
        2
    ) AS minimum_loss_ratio_pct,

    ROUND(
        MAX(avg_loss_ratio) * 100,
        2
    ) AS maximum_loss_ratio_pct

FROM agency_segments

GROUP BY premium_quartile

ORDER BY premium_quartile;



-- Comparing median loss ratios across agency premium segments

WITH agency_performance AS (
    SELECT
        agency_id,
        SUM(wrtn_prem_amt) AS total_written_premium,
        AVG(loss_ratio) AS avg_loss_ratio
    FROM insurance_analysis
    GROUP BY agency_id
),

agency_segments AS (
    SELECT
        *,
        NTILE(4) OVER (
            ORDER BY total_written_premium
        ) AS premium_quartile
    FROM agency_performance
)

SELECT
    premium_quartile,

    COUNT(avg_loss_ratio) AS agencies_with_loss_ratio_data,

    ROUND(
        (PERCENTILE_CONT(0.25) WITHIN GROUP (
            ORDER BY avg_loss_ratio
        ))::numeric * 100, 2
    ) AS lower_quartile_loss_ratio_pct,

    ROUND(
        (PERCENTILE_CONT(0.50) WITHIN GROUP (
            ORDER BY avg_loss_ratio
        ))::numeric * 100, 2
    ) AS median_loss_ratio_pct,

    ROUND(
        (PERCENTILE_CONT(0.75) WITHIN GROUP (
            ORDER BY avg_loss_ratio
        ))::numeric * 100, 2
    ) AS upper_quartile_loss_ratio_pct

FROM agency_segments

GROUP BY premium_quartile

ORDER BY premium_quartile;



-- Classifying agency loss ratios by premium segment

WITH agency_performance AS (
    SELECT
        agency_id,
        SUM(wrtn_prem_amt) AS total_written_premium,
        AVG(loss_ratio) AS avg_loss_ratio
    FROM insurance_analysis
    GROUP BY agency_id
),

agency_segments AS (
    SELECT
        *,
        NTILE(4) OVER (
            ORDER BY total_written_premium
        ) AS premium_quartile
    FROM agency_performance
)

SELECT
    premium_quartile,

    COUNT(*) FILTER (
        WHERE avg_loss_ratio IS NULL
    ) AS missing_loss_ratio,

    COUNT(*) FILTER (
        WHERE avg_loss_ratio = 0
    ) AS zero_loss_ratio,

    COUNT(*) FILTER (
        WHERE avg_loss_ratio < 0
    ) AS negative_loss_ratio,

    COUNT(*) FILTER (
        WHERE avg_loss_ratio > 0
    ) AS positive_loss_ratio

FROM agency_segments

GROUP BY premium_quartile

ORDER BY premium_quartile;



-- Checking joint retention and loss ratio data coverage by premium segment

WITH agency_performance AS (
    SELECT
        agency_id,
        SUM(wrtn_prem_amt) AS total_written_premium,
        AVG(retention_ratio) AS avg_retention,
        AVG(loss_ratio) AS avg_loss_ratio
    FROM insurance_analysis
    GROUP BY agency_id
),

agency_segments AS (
    SELECT
        *,
        NTILE(4) OVER (
            ORDER BY total_written_premium
        ) AS premium_quartile
    FROM agency_performance
)

SELECT
    premium_quartile,

    COUNT(*) AS total_agencies,

    COUNT(*) FILTER (
        WHERE avg_retention IS NOT NULL
          AND avg_loss_ratio IS NOT NULL
    ) AS agencies_with_both_metrics,

    COUNT(*) FILTER (
        WHERE avg_retention IS NOT NULL
          AND avg_loss_ratio IS NULL
    ) AS retention_only,

    COUNT(*) FILTER (
        WHERE avg_retention IS NULL
          AND avg_loss_ratio IS NOT NULL
    ) AS loss_ratio_only,

    COUNT(*) FILTER (
        WHERE avg_retention IS NULL
          AND avg_loss_ratio IS NULL
    ) AS missing_both

FROM agency_segments

GROUP BY premium_quartile

ORDER BY premium_quartile;



-- Comparing retention and loss ratios across agency premium segments

WITH agency_performance AS (
    SELECT
        agency_id,
        SUM(wrtn_prem_amt) AS total_written_premium,
        AVG(retention_ratio) AS avg_retention,
        AVG(loss_ratio) AS avg_loss_ratio
    FROM insurance_analysis
    GROUP BY agency_id
),

agency_segments AS (
    SELECT
        *,
        NTILE(4) OVER (
            ORDER BY total_written_premium
        ) AS premium_quartile
    FROM agency_performance
)

SELECT
    premium_quartile,

    COUNT(*) AS agencies_with_both_metrics,

    ROUND(
        AVG(avg_retention) * 100, 2
    ) AS average_retention_pct,

    ROUND(
        PERCENTILE_CONT(0.50) WITHIN GROUP (
            ORDER BY avg_loss_ratio
        )::numeric * 100, 2
    ) AS median_loss_ratio_pct,

    ROUND(
        CORR(avg_retention, avg_loss_ratio)::numeric,
        3
    ) AS retention_loss_correlation

FROM agency_segments

WHERE avg_retention IS NOT NULL
  AND avg_loss_ratio IS NOT NULL

GROUP BY premium_quartile

ORDER BY premium_quartile;



-- Identifying agencies with balanced premium, retention and loss ratio performance

SELECT
    agency_id,

    COUNT(*) AS total_records,

    ROUND(SUM(wrtn_prem_amt), 2) AS total_written_premium,

    ROUND(
        AVG(retention_ratio) * 100, 2
    ) AS average_retention_pct,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct,

    ROUND(
        AVG(loss_ratio) * 100, 2
    ) AS average_loss_ratio_pct

FROM insurance_analysis

GROUP BY agency_id

HAVING
    SUM(wrtn_prem_amt) >= 571029.11

    AND AVG(retention_ratio) >= 0.85

    AND SUM(nb_wrtn_prem_amt) > 0

    AND AVG(loss_ratio) BETWEEN 0 AND 1

ORDER BY
    SUM(wrtn_prem_amt) DESC

LIMIT 20;



-- Identifying high premium agencies with lower retention

SELECT
    agency_id,

    COUNT(*) AS total_records,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium,

    ROUND(
        AVG(retention_ratio) * 100, 2
    ) AS average_retention_pct,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct,

    ROUND(
        AVG(loss_ratio) * 100, 2
    ) AS average_loss_ratio_pct

FROM insurance_analysis

GROUP BY agency_id

HAVING
    SUM(wrtn_prem_amt) >= 571029.11

    AND AVG(retention_ratio) < 75

ORDER BY
    SUM(wrtn_prem_amt) DESC

LIMIT 20;



-- Verifying the retention filter for the two qualifying agencies

SELECT
    agency_id,
    ROUND(AVG(retention_ratio) * 100, 2) AS average_retention_pct

FROM insurance_analysis

WHERE agency_id IN (8652, 9969)

GROUP BY agency_id

ORDER BY agency_id;



-- Analysing overall insurance performance trends by year

SELECT
    stat_profile_date_year AS reporting_year,

    COUNT(DISTINCT agency_id) AS total_agencies,

    COUNT(*) AS total_records,

    ROUND(SUM(wrtn_prem_amt), 2) AS total_written_premium,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct,

    ROUND(
        AVG(retention_ratio) * 100, 2
    ) AS average_retention_pct,

    ROUND(
        AVG(loss_ratio) * 100, 2
    ) AS average_loss_ratio_pct

FROM insurance_analysis

GROUP BY stat_profile_date_year

ORDER BY reporting_year;




-- Comparing annual written premium across product lines

SELECT
    stat_profile_date_year AS reporting_year,

    prod_line,

    COUNT(DISTINCT agency_id) AS total_agencies,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct

FROM insurance_analysis

GROUP BY
    stat_profile_date_year,
    prod_line

ORDER BY
    reporting_year,
    prod_line;


-- Comparing annual retention across product lines

SELECT
    stat_profile_date_year AS reporting_year,

    prod_line,

    COUNT(*) AS total_records,

    COUNT(retention_ratio) AS valid_retention_records,

    ROUND(
        AVG(retention_ratio) * 100, 2
    ) AS average_retention_pct

FROM insurance_analysis

GROUP BY
    stat_profile_date_year,
    prod_line

ORDER BY
    reporting_year,
    prod_line;



-- Comparing annual loss ratios across product lines

SELECT
    stat_profile_date_year AS reporting_year,

    prod_line,

    COUNT(*) AS total_records,

    COUNT(loss_ratio) AS valid_loss_ratio_records,

    ROUND(
        AVG(loss_ratio) * 100, 2
    ) AS average_loss_ratio_pct,

    ROUND(
        (
            PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY loss_ratio)
        )::NUMERIC * 100,
        2
    ) AS median_loss_ratio_pct

FROM insurance_analysis

GROUP BY
    stat_profile_date_year,
    prod_line

ORDER BY
    reporting_year,
    prod_line;


	-- Analysing loss ratio categories by product line

SELECT
    prod_line,

    COUNT(*) AS total_records,

    COUNT(loss_ratio) AS valid_loss_ratio_records,

    COUNT(*) FILTER (
        WHERE loss_ratio < 0
    ) AS negative_loss_ratio_records,

    COUNT(*) FILTER (
        WHERE loss_ratio = 0
    ) AS zero_loss_ratio_records,

    COUNT(*) FILTER (
        WHERE loss_ratio > 0
    ) AS positive_loss_ratio_records,

    ROUND(
        COUNT(*) FILTER (WHERE loss_ratio < 0) * 100.0
        / NULLIF(COUNT(loss_ratio), 0),
        2
    ) AS negative_pct,

    ROUND(
        COUNT(*) FILTER (WHERE loss_ratio = 0) * 100.0
        / NULLIF(COUNT(loss_ratio), 0),
        2
    ) AS zero_pct,

    ROUND(
        COUNT(*) FILTER (WHERE loss_ratio > 0) * 100.0
        / NULLIF(COUNT(loss_ratio), 0),
        2
    ) AS positive_pct

FROM insurance_analysis

GROUP BY prod_line

ORDER BY prod_line;



-- Analysing loss ratios between 0% and 100% by product line

SELECT
    prod_line,

    COUNT(*) AS qualifying_records,

    ROUND(
        AVG(loss_ratio) * 100, 2
    ) AS average_loss_ratio_pct,

    ROUND(
        (
            PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY loss_ratio)
        )::NUMERIC * 100,
        2
    ) AS median_loss_ratio_pct,

    ROUND(
        MIN(loss_ratio) * 100, 2
    ) AS minimum_loss_ratio_pct,

    ROUND(
        MAX(loss_ratio) * 100, 2
    ) AS maximum_loss_ratio_pct

FROM insurance_analysis

WHERE loss_ratio BETWEEN 0 AND 1

GROUP BY prod_line

ORDER BY prod_line;



-- Comparing annual new-business contribution and retention

SELECT
    stat_profile_date_year AS reporting_year,

    prod_line,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct,

    ROUND(
        AVG(retention_ratio) * 100,
        2
    ) AS average_retention_pct

FROM insurance_analysis

GROUP BY
    stat_profile_date_year,
    prod_line

ORDER BY
    reporting_year,
    prod_line;



	-- Identifying strong new business and retention performance

SELECT
    stat_profile_date_year AS reporting_year,

    prod_line,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct,

    ROUND(
        AVG(retention_ratio) * 100,
        2
    ) AS average_retention_pct,

    CASE
        WHEN
            SUM(nb_wrtn_prem_amt) * 100.0
            / NULLIF(SUM(wrtn_prem_amt), 0) >= 0.12

            AND AVG(retention_ratio) >= 0.80
        THEN 'Strong on Both'

        ELSE 'Does Not Meet Both'
    END AS performance_category

FROM insurance_analysis

GROUP BY
    stat_profile_date_year,
    prod_line

ORDER BY
    reporting_year,
    prod_line;



-- Analysing annual agency participation and written premium

SELECT
    stat_profile_date_year AS reporting_year,

    COUNT(DISTINCT agency_id) AS total_agencies,

    COUNT(*) AS total_records,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium,

    ROUND(
        SUM(wrtn_prem_amt)
        / NULLIF(COUNT(DISTINCT agency_id), 0),
        2
    ) AS premium_per_agency

FROM insurance_analysis

GROUP BY stat_profile_date_year

ORDER BY reporting_year;



-- Comparing written premium productivity by product line

SELECT
    prod_line,

    COUNT(DISTINCT agency_id) AS total_agencies,

    COUNT(*) AS total_records,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium,

    ROUND(
        AVG(wrtn_prem_amt), 2
    ) AS average_premium_per_record,

    ROUND(
        SUM(wrtn_prem_amt)
        / NULLIF(COUNT(DISTINCT agency_id), 0),
        2
    ) AS premium_per_agency

FROM insurance_analysis

GROUP BY prod_line

ORDER BY total_written_premium DESC;



-- Ranking agencies by average written premium per record

SELECT
    agency_id,

    COUNT(*) AS total_records,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium,

    ROUND(
        AVG(wrtn_prem_amt), 2
    ) AS average_premium_per_record,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct

FROM insurance_analysis

GROUP BY agency_id

HAVING COUNT(*) >= 100

ORDER BY AVG(wrtn_prem_amt) DESC

LIMIT 15;



-- Analysing agency performance by state

SELECT
    state_abbr,

    COUNT(DISTINCT agency_id) AS total_agencies,

    COUNT(*) AS total_records,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium,

    ROUND(
        SUM(nb_wrtn_prem_amt), 2
    ) AS total_new_business_premium,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct

FROM insurance_analysis

GROUP BY state_abbr

ORDER BY SUM(wrtn_prem_amt) DESC;



-- Comparing state level written premium by product line

SELECT
    state_abbr,

    prod_line,

    COUNT(DISTINCT agency_id) AS total_agencies,

    COUNT(*) AS total_records,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct

FROM insurance_analysis

GROUP BY
    state_abbr,
    prod_line

ORDER BY
    state_abbr,
    prod_line;



-- Rank state and product line combinations by premium contribution

SELECT
    state_abbr,

    prod_line,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium,

    ROUND(
        SUM(wrtn_prem_amt) * 100.0
        / NULLIF(
            SUM(SUM(wrtn_prem_amt)) OVER (),
            0
        ),
        2
    ) AS portfolio_premium_share_pct,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct

FROM insurance_analysis

GROUP BY
    state_abbr,
    prod_line

ORDER BY
    SUM(wrtn_prem_amt) DESC;



-- Creating a final shortlist of balanced performing agencies

SELECT
    agency_id,

    COUNT(*) AS total_records,

    ROUND(
        SUM(wrtn_prem_amt), 2
    ) AS total_written_premium,

    ROUND(
        AVG(retention_ratio) * 100, 2
    ) AS average_retention_pct,

    ROUND(
        SUM(nb_wrtn_prem_amt) * 100.0
        / NULLIF(SUM(wrtn_prem_amt), 0),
        2
    ) AS nb_contribution_pct,

    ROUND(
        AVG(loss_ratio) * 100, 2
    ) AS average_loss_ratio_pct

FROM insurance_analysis

GROUP BY agency_id

HAVING
    SUM(wrtn_prem_amt) >= 571029.11

    AND AVG(retention_ratio) >= 0.85

    AND SUM(nb_wrtn_prem_amt) > 0

    AND AVG(loss_ratio) BETWEEN 0 AND 1

ORDER BY
    SUM(wrtn_prem_amt) DESC

LIMIT 20;



-- Performing final validation of the insurance analysis table

SELECT
    COUNT(*) AS total_records,

    COUNT(DISTINCT agency_id) AS unique_agencies,

    COUNT(DISTINCT state_abbr) AS unique_states,

    COUNT(DISTINCT prod_line) AS unique_product_lines,

    MIN(stat_profile_date_year) AS first_reporting_year,

    MAX(stat_profile_date_year) AS last_reporting_year,

    ROUND(SUM(wrtn_prem_amt), 2) AS total_written_premium,

    ROUND(SUM(nb_wrtn_prem_amt), 2) AS total_new_business_premium,

    COUNT(*) FILTER (
        WHERE agency_id IS NULL
    ) AS missing_agency_ids,

    COUNT(*) FILTER (
        WHERE wrtn_prem_amt IS NULL
    ) AS missing_written_premium

FROM insurance_analysis;
	








	
