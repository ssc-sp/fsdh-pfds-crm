```mermaid
flowchart TD
    pr[Public pull request] --> tests[Tests and scans]
    tests --> release[Reviewed release]
    release --> staging[Staging deployment]
    values[Private environment values] --> staging

    staging --> checks{{Checks pass?}}
    checks -->|Yes| promote[Promote release]
    checks -->|No| fix[Fix and retest]
    fix --> staging
```
