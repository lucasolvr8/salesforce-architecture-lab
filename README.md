# Salesforce Architecture Lab

Simulated domain scenarios on the Salesforce platform focused on architectural decisions,
bulk-safe operations and clear separation of responsibilities.

The goal of this repository is to model small but realistic problems that appear in
Salesforce implementations and explore how to design maintainable solutions using
Apex, platform features and testing strategies.

Each ticket represents a domain scenario where the focus is not only the implementation,
but also the architectural reasoning behind the solution.

## Goals

- Practice the Trigger → Service pattern
- Design bulk-safe logic (Set/Map usage, SOQL outside loops)
- Write meaningful test classes
- Explore platform constraints (governor limits, roll-up timing)
- Document architectural decisions

## Tickets

- [Ticket 01 — Booking Domain](docs/ticket-01-booking-domain.md)

More tickets will be added as new scenarios are explored.

## Stack

Apex  
SOQL  
Lightning Platform  
Flow Builder  
Git / GitHub

---

# Versão em Português

Este repositório reúne cenários simulados de domínio na plataforma Salesforce,
com foco em decisões arquiteturais, separação clara de responsabilidades
e desenvolvimento seguro para operações em massa.

A proposta é modelar problemas pequenos, porém próximos de situações reais de
implementação, explorando não apenas a solução técnica, mas também o raciocínio
por trás das escolhas de arquitetura.

Cada ticket representa um cenário específico, documentando contexto,
regras de negócio, decisões de design e estratégias de teste aplicadas
durante a implementação.

## Objetivos

- Praticar o padrão Trigger → Service
- Projetar lógica segura para processamento em massa
- Escrever testes significativos
- Explorar limitações da plataforma (governor limits, roll-ups)
- Documentar decisões arquiteturais