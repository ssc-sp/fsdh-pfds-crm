```mermaid
flowchart TD
    request[Request for a demo] -->|Book demo| demo[Demo]
    demo{{Decision after demo}} -->|Not yet| followUp[Follow up]
    followUp -->|Revisit| demo
    demo -->|Not interested| closed[Closed]
    demo -->|Trial| trialSetup[Trial setup]
    demo -->|Paid| paidSetup[Paid setup]

    trialSetup -->|Name and start date| activeTrial[Active trial]
    activeTrial --> trialDecision{{Trial decision}}
    trialDecision -->|Extend| manualFollowUp[Manual follow-up]
    manualFollowUp -->|Review| trialDecision
    trialDecision -->|Close| closed
    trialDecision -->|Convert| paidSetup

    paidSetup -->|Name and creation date| paidWorkspace[Paid workspace]
```
