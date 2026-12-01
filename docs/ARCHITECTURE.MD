# Arquitetura do TempoHub

## Filosofia

O TempoHub será desenvolvido utilizando a arquitetura **Feature First**, com evolução gradual para **MVVM**.

Cada funcionalidade será independente, organizada em seu próprio módulo.

---

## Estrutura

lib/

core/
features/

---

## Core

O diretório `core` contém tudo que é compartilhado pelo projeto.

Exemplos:

- Tema
- Rotas
- Utilitários
- Constantes

---

## Features

Cada funcionalidade possui sua própria estrutura.

Exemplo:

features/

sessions/
categories/
dashboard/
settings/

---

## Estrutura de uma Feature

sessions/

models/
viewmodels/
views/
widgets/
services/

---

## Responsabilidades

### Model

Representa dados.

Não contém lógica de negócio.

---

### View

Exibe informações ao usuário.

Não contém regras de negócio.

---

### ViewModel

Responsável pelas regras da funcionalidade.

Coordena Models e Services.

---

### Service

Responsável por acesso a banco, APIs e outras integrações.

---

### Widget

Componentes reutilizáveis da interface.

---

## Princípios

- Uma classe deve ter uma única responsabilidade.
- A interface não deve conter regras de negócio.
- O código deve ser simples antes de ser complexo.
- Funcionalidades são independentes.
- Refatoração faz parte do desenvolvimento.