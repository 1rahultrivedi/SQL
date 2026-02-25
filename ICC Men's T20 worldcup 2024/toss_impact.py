from query_utils import run_query
import matplotlib.pyplot as plt
import pandas as pd

query2 = """
SELECT 
    SUM(CASE WHEN toss_winner_id = winner_id THEN 1 ELSE 0 END) as toss_match_win,
    COUNT(*) as total_matches
FROM Matches;
"""

df2 = run_query(query2)

toss_win = df2['toss_match_win'][0]
total = df2['total_matches'][0]

labels = ['Toss Win = Match Win', 'Toss Win ≠ Match Win']
values = [toss_win, total - toss_win]

plt.figure()
plt.pie(values, labels=labels, autopct='%1.1f%%')
plt.title("Toss Impact on Match Result")

plt.show()