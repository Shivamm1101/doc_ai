use database doc_demo;

use schema doc;

PUT file:///Users/shivammisra/doc_ai/documents/URA-Circular_on_GFA_area_definition.pdf
    @doc
    OVERWRITE = TRUE;


snowsql -a YSFEBKV-QB55751.snowflakecomputing.com -u SHIVAMMISRA1 -r ACCOUNTADMIN -d DOC_DEMO -s DOC
