```mermaid
erDiagram
    STAFF ||--o{ CASE_FILE : owns
    DEPARTMENT ||--o{ CASE_FILE : groups
    CASE_FILE ||--o{ DEMO : books
    CASE_FILE ||--o{ DECISION : records
    CASE_FILE ||--o| TRIAL : starts
    CASE_FILE ||--o| PAID : acquires
    DEMO ||--o{ INVITEE : includes
    TRIAL |o--o| PAID : converts

    STAFF {
        uuid id PK
        text subject UK
        text email
        bool active
    }

    CASE_FILE {
        uuid id PK
        uuid owner_id FK
        uuid dept_id FK
        text name
        text email
        text language
        text stage
        int version
    }

    DEPARTMENT {
        uuid id PK
        text code UK
        text name_en
        text name_fr
    }

    DEMO {
        uuid id PK
        uuid case_id FK
        timestamptz booked_for
        text outcome
    }

    DECISION {
        uuid id PK
        uuid case_id FK
        text outcome
        date follow_up_on
        text reason
    }

    TRIAL {
        uuid id PK
        uuid case_id FK, UK
        text name
        date started_on
        text status
    }

    INVITEE {
        uuid id PK
        uuid demo_id FK
        text name
        text email
    }

    PAID {
        uuid id PK
        uuid case_id FK, UK
        uuid trial_id FK, UK
        text name
        date created_on
    }
```
