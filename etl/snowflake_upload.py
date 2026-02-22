import snowflake.connector

conn = snowflake.connector.connect(
    user="SHIVAMMISRA1",
    password="Shivamm@110119",
    account="YSFEBKV-QB55751.snowflakecomputing.com",
    database="DOC_DEMO",
    schema="DOC"
)

cur = conn.cursor()
cur.execute("""
PUT file:///Users/shivammisra/doc_ai/documents/URA-Circular_on_GFA_area_definition.pdf
@doc
OVERWRITE = TRUE
""")

print(cur.fetchall())
cur.close()
conn.close()
