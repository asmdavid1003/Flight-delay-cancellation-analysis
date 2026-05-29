import pandas as pd
import matplotlib.pyplot as plt
import mysql.connector

conn = mysql.connector.connect(
    host='localhost',
    user='root',
    password='ad10066909',
    database='flight_analysis'
)

query = """

SELECT 
    CASE
        WHEN HOUR(scheduled_departure) BETWEEN 5 AND 11 THEN 'Morning'
        WHEN HOUR(scheduled_departure) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS time_period,
    ROUND(AVG(CAST(departure_delay AS SIGNED)), 2) AS avg_delay
FROM flights
WHERE cancelled = '0'
  AND departure_delay <> ''
GROUP BY time_period
ORDER BY avg_delay DESC;

"""

df = pd.read_sql(query, conn)

print(df)

df.plot(
    x='time_period',
    y='avg_delay',
    kind='bar'
)

plt.title('Average Delay by Time Period')
plt.xlabel('Time Period')
plt.ylabel('Average Delay (Minutes)')
plt.tight_layout()

plt.savefig('python_graphics/04_time_period_delay.png')
plt.show()