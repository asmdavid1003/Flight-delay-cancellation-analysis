import pandas as pd
import matplotlib.pyplot as plt
import mysql.connector

# Connect to MySQL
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

SUM(CAST(cancelled AS SIGNED)) * 100.0 / COUNT(*),

2

)

AS cancel_rate

FROM flights

GROUP BY airline

ORDER BY cancel_rate DESC;

"""

# Load dataframe
df = pd.read_sql(query, conn)

# Print results
print(df)

# Create chart
df.plot(
    x='airline',
    y='cancel_rate',
    kind='bar'
)

# Title
plt.title('Cancellation Rate by Airline')

# Axis labels
plt.xlabel('Airline')
plt.ylabel('Cancellation Rate (%)')

# Prevent cutoff
plt.tight_layout()

# Save chart
plt.savefig('python_graphics/02_cancellation_rate.png')

# Show chart
plt.show()