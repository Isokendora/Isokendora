# Hi, I'm Isoken Osai 👋

### Healthcare Data Analyst | SQL · Power BI · Excel · Tableau

I turn healthcare data into clear answers: who is most at risk, where care is falling short, and what to do next.

![SQL](https://img.shields.io/badge/SQL-336791?style=for-the-badge)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logoColor=black)
![Excel](https://img.shields.io/badge/Excel-217346?style=for-the-badge)
![Tableau](https://img.shields.io/badge/Tableau-E97627?style=for-the-badge)

---

## 📊 Featured projects

| Project | Tool | Question |
|---|---|---|
| [Global HIV Trends](#-global-hiv-trends--treatment-effectiveness) | Power BI | Is treatment working, and who is being missed? |
| [Skin Cancer Risk](#-skin-cancer-risk-intelligence) | SQL | Which patients should be screened first? |
| [Green Valley Medical Center](#-green-valley-medical-center) | Excel | What shapes patient recovery and cost? |
| [Vitalink Telehealth Solutions](#-vitalink-telehealth-solutions) | Tableau | Telehealth dashboard |

---

## 🌍 Global HIV Trends & Treatment Effectiveness
**Power BI · 150 countries · 9,763 records · 2000–2024 · Team capstone with Pod Nova**

- New infections are down **59%** since 2000, and deaths are down **70%** from their 2004 peak.
- Treatment coverage rose from **1.4%** to **79%**.
- The Eastern Mediterranean has the lowest coverage (**26.2%**) and the highest mortality rate (**3.81%**) of any region.
- **Data quality catch:** the raw data shows deaths rising 1.2% in 2024. Comparing the same countries in both years shows a **4.4% fall**.

**Recommendation:** direct funding by the number of untreated people, not by coverage percentage alone.

---

## 🔬 Skin Cancer Risk Intelligence
**SQL · Team capstone with Pod Nova**

- Patients aged 60+ have the most malignant diagnoses (**203**).
- The face is the body region with the most diagnoses (**278**).
- **510** lesions were reported as growing, and **458** were biopsied.

**Recommendation:** screen patients aged 60+ earlier, and fast-track growing lesions for biopsy review.

<details>
<summary>Sample query: which age group has the most skin cancer diagnoses?</summary>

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

---

## 🏥 Green Valley Medical Center
**Excel · 400 patients · 7 departments**

- The average recovery score is **75.3**, and the average stay is **5.4 days**.
- Department averages sit close together, from **72.9** (Cardiology) to **76.6** (Dermatology).
- Surgery averages **$12,619** per patient against **$3,954** for therapy, with similar recovery scores (**76.8** and **76.1**).

**Recommendation:** look at cost and length of stay by treatment type, where the differences are much larger than between departments.

---

## 💻 Vitalink Telehealth Solutions
**Tableau**

An interactive telehealth dashboard. Full write-up coming soon.

---

## 🤝 Let's connect

I'm interested in healthcare analytics projects and opportunities. Find me here on GitHub: [@Isokendora](https://github.com/Isokendora)
