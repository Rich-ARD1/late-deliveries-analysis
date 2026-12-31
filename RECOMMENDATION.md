# Recommendation: fix the promise first

**Late rate today: 57%. After three changes: about 16%.**

![Dashboard](images/dashboard.jpg)

## The problem
Of 62,897 shipped orders, 36,048 arrived later than promised. The late rate is almost the same in every market, between 56% and 58%, so this is not a regional problem. It depends on the shipping option the customer picked.

| Shipping option | Days promised | Average days taken | Late |
|---|---|---|---|
| First Class | 1 | 2.0 | 100% |
| Second Class | 2 | 4.0 | 80% |
| Same Day | 0 | 0.5 | 48% |
| Standard Class | 4 | 4.0 | 40% |

## What to change
| Change | Late rate after it |
|---|---|
| 1. Promise 2 days for First Class. Every order takes exactly 2. | 42% |
| 2. Sell Second Class and Standard Class as one service with a 5-day promise. They take the same time. | 19% |
| 3. Stop taking Same Day orders at noon. Every order before noon was on time, and every later one was late. | 16% |

Each rate includes the changes above it. They come from replaying the same orders with the new promises.

## What this will not do
- **It will not make parcels arrive faster.** It makes the promise true.
- **It may cost some sales.** A longer promise could put some buyers off, and this data cannot show how many.
- **It does not prove that lateness loses customers.** In this data, people came back at the same rate whether their first order was late or not.

## Next steps
1. Try the new promises in one market, and compare sales and complaints with the other markets.
2. Find out why the same service takes anything from 2 to 6 days. That needs carrier and warehouse data, which this dataset does not have.

*Based on public practice data that is probably partly simulated. See the [README](README.md) for the source and the rules used.*
