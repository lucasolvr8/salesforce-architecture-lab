# Ticket 01 — Domínio de Booking

## Contexto

Neste cenário, `Booking__c` representa uma reserva no sistema e
`BookingItem__c` representa os itens que compõem essa reserva.

O objetivo deste ticket foi modelar um pequeno domínio de forma
previsível, testável e segura para operações em massa.

---

## Regras de Negócio

Durante a criação ou atualização de um Booking:

- validar se a Account associada está ativa
- impedir que um Booking seja confirmado duas vezes

Além disso:

- o total do Booking deve refletir seus itens
- se o total ultrapassar um limite (ex: 10.000), o registro deve ser marcado para revisão manual

---

## Modelagem de Dados

Estrutura utilizada:

- `Booking__c` (objeto principal)
- `BookingItem__c` (Master-Detail com Booking)

O campo `Total__c` é calculado via **Roll-Up Summary** com base nos itens.

Essa decisão permite delegar o cálculo para a própria plataforma,
reduzindo lógica customizada.

---

## Arquitetura

Foi aplicado o padrão **Trigger → Service**.

Nesse modelo:

- a **Trigger** atua apenas como orquestradora
- a lógica de negócio permanece isolada em uma **Service class**

Isso mantém a trigger pequena e facilita testes e manutenção.

---

## Considerações Técnicas

A implementação foi pensada para suportar processamento em massa:

- uso de `Set` para coleta de IDs
- consultas SOQL fora de loops
- uso de `Map` para acesso eficiente aos registros

Esses cuidados evitam problemas com **governor limits**.

---

## Testes

Os testes cobrem:

- bloqueio de Booking com Account inativa
- tentativa de confirmação duplicada
- inserção em massa de registros
- atualização da flag de revisão manual quando o total ultrapassa o limite

---

## Aprendizados

Um ponto importante foi perceber a diferença entre **implementar uma solução**
e **modelar corretamente o problema antes de codificar**.

Decidir onde cada regra deve viver (trigger, service ou plataforma)
impacta diretamente a previsibilidade e a manutenção do sistema.

A prática de implementar, lidar com erros e refatorar a solução
também ajuda a entender melhor as limitações e o comportamento da plataforma.