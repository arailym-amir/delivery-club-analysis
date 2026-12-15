# Did the Delivery Club Deliver?
**Mailer campaign A/B test analysis** · SQL · Python · Excel · Tableau

![Dashboard](images/Delivery%20Club%20Dashboard.png)

🔗 **[Interactive dashboard on Tableau Public](https://public.tableau.com/app/profile/arailym.amir5535/viz/DidtheDeliveryClubDeliver/DeliveryClubDashboard)**

---

## Business problem
A grocery store launched a **Delivery Club** ($100/year for free grocery delivery) on July 1, 2020, and promoted it with mailers. Customers were randomly split into three groups: **Mailer 1 (basic)**, **Mailer 2 (premium, full color)**, and a **Control group** that received no mailer.

Marketing wanted to know: **Did the mailers work, was the premium mailer worth it, and who should we target next time?**

## Key findings
1. **The mailers worked.** 35.2% of mailed customers signed up vs 11.9% of the Control group (chi-square, p < 0.001).
2. **The premium mailer did not clearly win.** Mailer 2 had a higher signup rate (37.8% vs 32.8%), but the difference is not statistically significant (p = 0.164).
3. **Members spent more after joining.** Average spend rose 44.6% for members ($1,173 → $1,697 over 3 months) while non-members stayed flat (+0.3%).
4. **Members were profitable.** Average profit per member rose by about $105 in 3 months, plus the $100 membership fee.
5. **Distance drives signups.** Signup rate rose from 4.8% (under 1 mile) to 73.8% (3+ miles). Customers 3+ miles away were 25% of customers but 59% of all signups.

## Recommendation
- **Target customers living 2+ miles from the store.**
- **Use the premium Mailer 2 only if it costs less than about $10 more per customer** than Mailer 1 (break-even based on extra signups × value per member). Otherwise, the cheaper Mailer 1 is the safer choice.

## Data & method
- **Data source:** grocery database provided by the **Data Science Infinity**, used for educational purposes. The raw database is not included in this repository; `data/` contains only the customer-level summary I built with SQL.
- **Data scope:** 870 campaign customers, transactions Apr–Sep 2020 (3 months before and after the campaign).
- **SQL:** signup rates by group, spending and profit before vs after, customer profile and distance bands (CTEs, joins, CASE WHEN).
- **Python:** chi-square tests (`scipy.stats.chi2_contingency`) for mailers vs Control and Mailer 1 vs Mailer 2.
- **Excel:** pivot-table summaries and a mailer value / break-even model with adjustable cost assumptions.
- **Tableau:** one-page dashboard.

## Limitations
- **Self-selection:** customers chose to join, so members were already bigger spenders. I compared the *change* in spending, not the level, but part of the increase may not be caused by the club.
- **Delivery costs are not in the data**, so the real profit per member is lower than shown.
- **Mailer costs are assumptions** ($1 vs $3 per customer); the break-even figure shows how much the cost gap can be before Mailer 2 stops being worth it.
- The documentation lists the campaign as 2019, but the data shows July 1, 2020, which matches the transaction dates. I used 2020.

## Repository structure
| Folder | Contents |
|---|---|
| `sql/` | 6 SQL files: exploration, signup rates, spending, profit, customer profile, customer-level table |
| `python/` | Chi-square tests |
| `excel/` | Summary workbook with pivot tables and mailer value model |
| `data/` | Customer-level dataset used for Excel and Tableau |
| `images/` | Dashboard screenshot |

---
**Arailym Amir** · Data & Business Analyst · [Portfolio](https://arailym-amir.github.io) · [Tableau Public](https://public.tableau.com/app/profile/arailym.amir5535)
