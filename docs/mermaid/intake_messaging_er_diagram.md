```mermaid
erDiagram
    CSV_BATCH |o--o{ INTAKE : contains
    INTAKE ||--o| CASE_FILE : creates
    CASE_FILE ||--o{ NOTE : has
    CASE_FILE ||--o{ EVENT : logs
    CASE_FILE ||--o{ TASK : requires
    CASE_FILE ||--o{ MESSAGE : schedules
    TASK |o--o{ MESSAGE : prompts
    MESSAGE ||--o{ ATTEMPT : tracks

    CSV_BATCH {
        uuid id PK
        text blob_key
        text digest
        timestamptz expires_at
    }

    INTAKE {
        uuid id PK
        uuid batch_id FK
        text source
        text source_key
        text receipt_state
    }

    CASE_FILE {
        uuid id PK
        uuid intake_id FK, UK
        text hold_reason
        timestamptz requested_at
    }

    NOTE {
        uuid id PK
        uuid case_id FK
        uuid author_id FK
        text body
    }

    EVENT {
        uuid id PK
        uuid case_id FK
        text actor
        text event_type
        timestamptz occurred_at
    }

    TASK {
        uuid id PK
        uuid case_id FK
        text kind
        timestamptz due_at
        text status
    }

    MESSAGE {
        uuid id PK
        uuid case_id FK
        uuid task_id FK
        text logical_key UK
        timestamptz due_at
        text status
    }

    ATTEMPT {
        uuid id PK
        uuid message_id FK
        text reference UK
        text provider_id
        text result
    }
```
