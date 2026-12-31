```mermaid
sequenceDiagram
    participant DB as PostgreSQL
    participant Job as Notification job
    participant Notify as GC Notify

    Job->>DB: Claim due rows with a time-limited lease
    DB-->>Job: Message, case and task IDs
    Job->>DB: Recheck eligibility and register attempt
    Job->>Notify: Send template with unique reference
    Notify-->>Job: Notification ID if accepted
    Job->>DB: Record acceptance or unknown outcome
    Job->>Notify: Look up ID or unresolved reference
    Notify-->>Job: Matching delivery status
    Job->>DB: Update attempt and flag exceptions
```
