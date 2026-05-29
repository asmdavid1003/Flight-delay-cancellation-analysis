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

airline,

ROUND(
AVG(CAST(departure_delay AS SIGNED)),2
)

AS avg_delay

FROM flights

WHERE cancelled='0'
AND departure_delay <> ''

GROUP BY airline

ORDER BY avg_delay DESC;

"""

# Load SQL query into pandas dataframe
df = pd.read_sql(query, conn)

# Print dataframe
print(df)

# Create bar chart
df.plot(
    x='airline',
    y='avg_delay',
    kind='bar'
)

# Chart title
plt.title('Average Delay by Airline')

# X-axis label
plt.xlabel('Airline')

# Y-axis label
plt.ylabel('Average Delay (Minutes)')

# Prevent chart cutoff
plt.tight_layout()

# Display chart
plt.show()