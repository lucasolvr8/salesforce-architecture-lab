# Salesforce Architecture Lab

Simulated domain scenarios on the Salesforce platform,
focused on architectural decisions, bulk-safe operations
and separation of responsibilities.

---

## Ticket 01 — Booking Domain

Business rules implemented:

- Validate active Account before insert/update
- Prevent double confirmation (state validation)
- Calculate total via Roll-Up Summary
- Flag manual review when threshold is exceeded

Architecture applied:

- Minimal Trigger (orchestration only)
- Service layer for business rules
- Bulk-safe operations (Set/Map usage)
- Deterministic recalculation using Aggregate SOQL when required
- Test classes covering positive, negative and bulk scenarios

---

## Stack

Apex  
SOQL  
Lightning Platform  
SFDX Project Structure  

---

## Versão em Português

Cenários simulados de domínio na plataforma Salesforce,
com foco em decisões arquiteturais, operações seguras em massa
e separação clara de responsabilidades.