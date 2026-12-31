# Why are deliveries late, and what should the company fix first?

A delivery performance project using SQL, Python and Power BI, by Richard Uyah.

![Dashboard](images/dashboard.jpg)

**Short version:** 57% of orders arrive late because the company promises delivery times it cannot meet. Three changes to those promises would bring that down to about 16%. Read the [one-page recommendation](RECOMMENDATION.md).

## The question
A company promises each order will arrive in a set number of days. More than half arrive late.
Which three fixes would make the biggest difference?

## The data
- **DataCo Smart Supply Chain for Big Data Analysis**, version 5, by Fabian Constante, Fernando Silva and António Pereira. Mendeley Data, DOI 10.17632/8gx2fvg2k6.5
- Licence: CC BY 4.0. Free to use, including for paid work, as long as this credit stays in place. Changes made: personal columns removed, one row kept per order.
- The original has 180,519 rows and 53 columns. Each row is one item in an order. There are 65,752 orders, from January 2015 to January 2018.

## Rules used
- An order is late when its real shipping days are more than the days promised.
- Delivery figures are counted per order, not per item, so big orders are not counted several times.
- Cancelled shipments are left out of the late rate.
- Customer names, streets, emails and passwords are removed and are not in this repository.

## Limits
- This is public practice data, not data from any employer or client of mine.
- Some patterns are too regular for real operations (every First Class order takes exactly 2 days), so the data is probably partly simulated. The project shows the method; the numbers should not be quoted as industry facts.
- The data has no carrier, warehouse or weather columns, so it shows where lateness happens but cannot fully prove why.

## What it found
1. Lateness follows the shipping promise. Market, region, customer type and season make almost no difference.
2. First Class promises 1 day and takes 2, so all 9,602 orders were late.
3. Second Class promises 2 days but is no faster than Standard Class. Both take 2 to 6 days.
4. Same Day orders placed before noon are always on time. From noon onwards they are always late.

**Three fixes:** promise 2 days for First Class, sell Second and Standard Class as one 5-day service, and stop Same Day orders at noon. On the same orders, the late rate would fall from 57% to 16%. This makes the promises true. It does not make deliveries faster, so it should be tried in one market first.

## What is in here
| File | What it does |
|---|---|
| `01_get_and_check_the_data.ipynb` | Loads the data, checks it, removes personal columns, keeps one row per order |
| `02_answer_the_questions_in_sql.ipynb` | Answers six business questions in SQL (`queries.sql` has the queries alone) |
| `03_test_the_findings.ipynb` | Tests the findings in Python and works out what each fix would do |
| `Late-Deliveries-Dashboard.pbix` | The Power BI dashboard. Download it and open it in Power BI Desktop |
| `RECOMMENDATION.md` | One page for a busy manager |
| `data/orders_clean.csv` | The cleaned orders, with no names or addresses |

## How to run
Notebooks 2 and 3 run straight away with the clean file. For notebook 1, download `DataCoSupplyChainDataset.csv` from [the official page](https://data.mendeley.com/datasets/8gx2fvg2k6/5) and put it in the `data` folder. It is not included here because it holds customer names and street addresses.
