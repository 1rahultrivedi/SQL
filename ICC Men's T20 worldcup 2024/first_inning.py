
from query_utils import run_query
import matplotlib.pyplot as plt
import pandas as pd

query3 = """
SELECT AVG(score) as avg_score
FROM Innings
WHERE innings_number = 1;
"""

df3 = run_query(query3)
print(df3)


avg_score = df3['avg_score'][0]

plt.figure()
plt.bar(["First Innings"], [avg_score])
plt.title("Average First Innings Score")
plt.ylabel("Average Runs")

plt.show()