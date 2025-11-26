# 🐉 Sistema de Gestão - Mila Tattoo Lounge

Este repositório contém os scripts SQL desenvolvidos para a **Experiência Prática 4** da disciplina de Análise e Desenvolvimento de Sistemas. O projeto simula o banco de dados de um estúdio de tatuagem.

## 📋 Estrutura do Projeto
O banco de dados `DB_MILATATTOO` gerencia:
- **Clientes:** Dados pessoais e ficha de anamnese (alergias).
- **Artistas:** Tatuadores/Piercers e suas especialidades.
- **Agendamentos:** Controle de horário e status (Confirmado, Cancelado, Concluído).
- **Procedimentos:** Registro financeiro e histórico detalhado dos serviços realizados.

## 🛠️ Tecnologias Utilizadas
- **SGBD:** MySQL Server 8.0
- **Ferramenta:** MySQL Workbench
- **Linguagem:** SQL (DDL e DML)

## 📂 Como executar
1. Abra o script `01_criacao_tabelas.sql` no MySQL Workbench para criar a estrutura.
2. Execute o script `02_insercao_dados.sql` para popular o banco com dados iniciais.
3. Utilize o script `03_consultas_e_atualizacoes.sql` para testar as manipulações de dados (Relatórios, Updates e Deletes).

## 📊 Requisitos Atendidos
- [x] Criação de tabelas com Chaves Primárias e Estrangeiras.
- [x] Scripts de `INSERT` para todas as tabelas.
- [x] Consultas com `JOIN`, `GROUP BY` e filtros `WHERE`.
- [x] Comandos de `UPDATE` e `DELETE` funcionais.

---
