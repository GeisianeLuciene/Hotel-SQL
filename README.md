# 🏨 Sistema de Gestão de Reservas - Hotel Boutique "Oásis Urbano"

![Status](https://img.shields.io/badge/STATUS-CONCLUÍDO-green)
![Database](https://img.shields.io/badge/DATABASE-SQLite-blue)
![Language](https://img.shields.io/badge/LANG-SQL-orange)

## 📝 Sobre o Projeto
Este projeto consiste na modelagem e implementação de um banco de dados relacional para gerenciar as operações fundamentais de um Hotel Boutique. O sistema foi projetado para controlar o fluxo de **reservas, ocupação de quartos, cadastro de hóspedes e transações financeiras**, garantindo a integridade dos dados e a eficiência operacional.

O projeto foi desenvolvido como parte das Experiências Práticas da disciplina de Banco de Dados, cobrindo desde a modelagem conceitual até a manipulação avançada de dados via SQL.

---

## ⚙️ Funcionalidades e Estrutura

O banco de dados foi estruturado seguindo as regras de normalização (até a **3ª Forma Normal**) para evitar redundâncias. As principais entidades gerenciadas são:

* **Gestão de Quartos:** Classificação por tipos (Standard, Luxo, Suíte Master) e controle de status (Livre, Ocupado, Limpeza).
* **Gestão de Hóspedes:** Cadastro completo com validação de unicidade (CPF).
* **Controle de Reservas:** Sistema de datas (Check-in/Check-out), cálculo de valores e status da reserva.
* **Financeiro:** Registro de pagamentos vinculados às reservas.
* **Associativa (N:M):** Resolução do relacionamento "Muitos para Muitos" entre Hóspedes e Reservas, permitindo múltiplos hóspedes em uma única reserva.

---

## 🗂️ Estrutura do Repositório

Os scripts SQL foram organizados sequencialmente para facilitar a execução e manutenção:

```text
📂 Hotel_SQL
│
├── 📄 criacao_e_inserts.sql  # SCRIPT PRINCIPAL: Criação das tabelas (DDL) e inserção de dados iniciais (DML).
├── 📄 consultas.sql          # Consultas analíticas (JOINs, Filtros, Agregações).
├── 📄 manipulacao.sql        # Comandos de manutenção (UPDATE e DELETE).
└── 📄 README.md              # Documentação do projeto.