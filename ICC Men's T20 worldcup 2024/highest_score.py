from query_utils import run_query
import matplotlib.pyplot as plt
import pandas as pd


query4 = """
SELECT top_scorer, MAX(highest_score) as max_score
FROM Player_Performance
GROUP BY top_scorer
ORDER BY max_score DESC
LIMIT 10;
"""

df4 = run_query(query4)
plt.style.use("ggplot")

plt.figure()
plt.bar(df4['top_scorer'], df4['max_score'])

plt.xticks(rotation=60)
plt.title("Top 10 Highest Individual Scores")
plt.xlabel("Player")
plt.ylabel("Runs")

plt.show()