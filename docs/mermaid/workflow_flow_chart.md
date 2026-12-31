```mermaid
flowchart TD
    staff[FSDH staff] --> app[Streamlit on Databricks Apps]
    app -->|Upload CSV| blob[Private Blob container]
    app <-->|Read and write| db[Azure PostgreSQL]
    
    blob <-->|Retrieve and confirm| ingestion2[Files ingestion job]

    forms[GC Forms API] <-->|Retrieve and confirm| ingestion[Forms ingestion job]
    ingestion --> db
    ingestion2 --> db

    db <--> notification[Notification job]
    notification <-->|Send and check status| notify[GC Notify]
    notify --> contact[Prospect or FSDH contact]
```