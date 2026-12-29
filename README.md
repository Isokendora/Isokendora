<p align="center"><img src="assets/banner.svg" alt="Isoken Theodora Osai, Healthcare Data Analyst" width="100%"></p>

I turn healthcare data into clear answers: who is most at risk, where care is falling short, and what to do next.

![SQL](https://img.shields.io/badge/SQL-0E2A33?style=for-the-badge) ![Power BI](https://img.shields.io/badge/Power_BI-2F9C8A?style=for-the-badge) ![Tableau](https://img.shields.io/badge/Tableau-C4532A?style=for-the-badge) ![Excel](https://img.shields.io/badge/Excel-2F6B5E?style=for-the-badge)

## Projects at a glance

| | Project | Tool | What I found |
|---|---|---|---|
| 1 | [Global HIV Trends](#1-global-hiv-trends) | Power BI | Deaths are down 70% from their peak, but one region is being left behind |
| 2 | [CityCare Trust](#2-citycare-trust-hospital-performance) | Power BI | Oncology mortality is three times the overall rate |
| 3 | [VitalLink Health](#3-vitallink-patient-alerts) | Tableau | Nearly half of critical alerts miss the 2-hour target |
| 4 | [Skin Cancer Risk](#4-skin-cancer-risk) | SQL | Patients aged 60+ have the most malignant diagnoses |
| 5 | [Green Valley Medical Center](#5-green-valley-medical-center) | Excel | Surgery costs three times as much as therapy, with similar recovery scores |

---

## 1. Global HIV Trends

**Power BI · 150 countries · 2000 to 2024 · Team capstone with Pod Nova**

**Question:** Is HIV treatment working, and who is being missed?

![Bar chart of HIV treatment coverage by region](assets/hiv.svg)

- New infections are down **59%** since 2000, and deaths are down **70%** from their 2004 peak.
- The Eastern Mediterranean has the lowest treatment coverage and the highest mortality rate (**3.81%**).
- **Data quality catch:** the raw data shows deaths rising 1.2% in 2024. Comparing the same countries in both years shows a **4.4% fall**.

**Recommendation:** direct funding by the number of untreated people, not by coverage percentage alone.

[Open the presentation](https://github.com/Isokendora/Isokendora/blob/main/HIV_Trends_Deck.pptx)

---

## 2. CityCare Trust: hospital performance

**Power BI · 4,000 admissions · 2,007 patients · 36 hospitals · Practice dataset**

**Question:** How well are the hospitals performing, and where should leaders look first?

![Bar chart of mortality by department](assets/citycare.svg)

- **77.5%** of admissions ended in recovery, and **6.5%** were readmissions.
- Average bed occupancy was **74%**, and the average wait was **7 days**.
- Insurers reimbursed **95.5%** of the amount billed.

**Recommendation:** review oncology first, taking into account how ill its patients are on arrival.

[Open the Power BI file page](https://github.com/Isokendora/Isokendora/blob/main/power%20BI%20Project%2012.pbix)

---

## 3. VitalLink: patient alerts

**Tableau · 10,500 alerts · 4,417 patients · January 2026 · Practice dataset**

**Question:** Are clinicians responding to remote patient alerts in time?

![Bar chart of alerts answered within 2 hours](assets/vitalink.svg)

- **3,408** critical and warning alerts took longer than 2 hours to answer.
- Results are similar across all four regions (**34% to 36%** on time), so this is not one team's problem.

**Recommendation:** fix how alerts are prioritized across the whole service, starting with critical alerts.

[Open the Tableau file page](https://github.com/Isokendora/Isokendora/blob/main/Vitalink%20telehealth%20solutions%20using%20Tableau.twbx)

---

## 4. Skin Cancer Risk

**SQL · Team capstone with Pod Nova**

**Question:** Which patients should be screened first?

- Patients aged 60+ have the most malignant diagnoses (**203**).
- The face is the body region with the most diagnoses (**278**).
- Actinic keratosis (ACK) is the most common diagnosis (**461**).

**Recommendation:** offer earlier screening to patients aged 60+, with close checks of the face.

<details>
<summary><b>See a sample query</b></summary>

~~~sql
SELECT
  CASE
    WHEN t1.age < 18 THEN '0-17'
    WHEN t1.age BETWEEN 18 AND 39 THEN '18-39'
    WHEN t1.age BETWEEN 40 AND 59 THEN '40-59'
    ELSE '60+'
  END AS age_group,
  COUNT(*) AS number_of_diagnosis
FROM table1 AS t1
LEFT JOIN table2 AS t2
  ON t1.patient_id = t2.patient_id
WHERE t2.diagnostic IN ('SCC', 'BCC', 'MEL')
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;
~~~

</details>

[View the presentation](https://github.com/Isokendora/Isokendora/blob/main/DORI_Skin_Cancer_Capstone_v2%20using%20SQL.pdf) · [View the SQL code](https://github.com/Isokendora/Isokendora/blob/main/DORI%20CANCER.sql)

---

## 5. Green Valley Medical Center

**Excel · 400 patients · 7 departments · Practice dataset**

**Question:** What shapes patient recovery and cost?

![Bar chart of average treatment cost by type](assets/greenvalley.svg)

- The average recovery score is **75.3**, and the average stay is **5.4 days**.
- Department scores sit close together, from **72.9** (Cardiology) to **76.6** (Dermatology).

**Recommendation:** focus on cost and length of stay by treatment type, where the differences are largest.

[View the Excel dashboard](https://github.com/Isokendora/Isokendora/tree/main/green-valley) · [View the patient data](https://github.com/Isokendora/Isokendora/blob/main/green-valley/patient-data.csv) · [Open the presentation](https://github.com/Isokendora/Isokendora/blob/main/Presentation%20for%20the%20green%20valley%20mediacal%20center%20using%20Excel.pptx)

*Note: the presentation and the original Excel file show an early 5-patient sample. The dashboard and figures here use all 400 patients.*

---

## Let's connect

I'm interested in healthcare analytics projects and opportunities. Find me here on GitHub: [@Isokendora](https://github.com/Isokendora)
