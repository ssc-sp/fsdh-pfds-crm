```mermaid
sequenceDiagram
    participant Forms as GC Forms
    participant Intake as Intake job
    participant DB as PostgreSQL

    Intake->>Forms: Authenticate and list new submissions
    Forms-->>Intake: Names, versions and timestamps
    Intake->>Forms: Fetch one encrypted response
    Forms-->>Intake: Encrypted response and key material
    Intake->>DB: Save verified request and pending receipt
    DB-->>Intake: Commit succeeds or record already exists
    Intake->>Forms: Confirm this committed submission
    Forms-->>Intake: Confirmed or already confirmed
    Intake->>DB: Mark confirmed and clear receipt secret
```
