import pandas as pd
import matplotlib.pyplot as plt
import mysql.connector

# Connect to MySQL database
conn = mysql.connector.connect(
    host='localhost',
    user='root',
    password='ad10066909',
    database='flight_analysis'
)

# SQL query
query = """

SELECT

origin,

ROUND(
AVG(CAST(departure_delay AS SIGNED)),2
)

AS avg_delay

FROM flights

WHERE cancelled='0'
AND departure_delay <> ''

GROUP BY origin

ORDER BY avg_delay DESC;

"""

# Load SQL results into dataframe
df = pd.read_sql(query, conn)

# Print dataframe
print(df)

# Create bar chart
df.plot(
    x='origin',
    y='avg_delay',
    kind='bar'
)

# Chart title
plt.title('Average Delay by Airport')

# Axis labels
plt.xlabel('Airport')
plt.ylabel('Average Delay (Minutes)')

# Prevent chart cutoff
plt.tight_layout()

# Save chart image
plt.savefig('python_graphics/03_airport_delay_analysis.png')

# Display chart
plt.show()