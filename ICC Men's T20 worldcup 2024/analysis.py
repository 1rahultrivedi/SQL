from query_utils import run_query
import matplotlib.pyplot as plt

query = """
SELECT t.team_name, COUNT(*) as total_wins
FROM Matches m
JOIN Teams t ON m.winner_id = t.team_id
GROUP BY t.team_name
ORDER BY total_wins DESC;
"""

df = run_query(query)

print(df)

plt.figure()
plt.bar(df['team_name'], df['total_wins'])
plt.show()