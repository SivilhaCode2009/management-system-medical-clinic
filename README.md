# Sistema de Gestão para Clínica Médica — Clínica Vida Plena

Banco de dados MySQL para uma clínica médica que atende particular e convênios.

Projeto desenvolvido no 1º bimestre do Curso Técnico em Informática, na disciplina de Banco de Dados no 2 ano do ensino médio dos colégios UNIVAP. Primeiro contato com MySQL. 

## Problema
 
A clínica usa planilhas e sofre com dados duplicados, divergência de valores e perda de histórico quando alguém sai da equipe. O objetivo é registrar a operação da clínica em um banco de dados relacional.
 
## Estrutura do banco (`clinica`)
 
| Tabela | Armazena | Relaciona-se com |
|---|---|---|
| `paciente` | nome, CPF (único), telefone, e-mail, data de nascimento | — |
| `profissional` | nome, especialidade | — |
| `consulta` | data, status (`agendada`, `realizada`, `cancelada`), valor total | `paciente`, `profissional` |
| `atendimento` | anotações, procedimentos, prescrição | `consulta` |
| `pagamento` | valor, data, forma (`avista`, `parcelado`) | `consulta` |
 
## Como executar
 
1. Instale o MySQL Server (o MySQL Workbench é opcional).
2. Execute o script: `mysql -u root -p < clinica.sql`
 
O script cria o banco e as tabelas, insere dados fictícios de exemplo e executa as consultas.
 
## Consultas incluídas
 
1. Pacientes em ordem alfabética
2. Busca de paciente por CPF
3. Consultas de uma data
4. Consultas canceladas em abril de 2026
5. Histórico de consultas de um paciente
6. Total recebido em abril de 2026
7. Consultas sem registro de pagamento
8. Profissionais sem consulta realizada em abril de 2026
9. Os 3 pacientes com mais consultas realizadas nos últimos 3 meses
10. Valor pago e saldo dos pagamentos parcelados
 
## Observações e limitações
 
- A consulta 9 usa a data atual (`curdate()`), então o resultado muda com o tempo. Os dados de exemplo são de abril de 2026 e, em dezembro de 2026, já não entram nos últimos 3 meses.
- Os convênios ainda não têm uma tabela própria.
 



# Clinic Management System — Clínica Vida Plena
 
 
MySQL database for a medical clinic that serves private and health insurance patients.

Built during the 3rd term of the Technical Course in Computer Science, for the Databases class during my 2nd year of high school at UNIVAP. First contact with MySQL.

## Problem
 
The clinic relies on spreadsheets and suffers from duplicated data, conflicting amounts and lost history when staff members leave. The goal is to record the clinic’s operation in a relational database.
 
## Database structure (`clinica`)
 
| Table | Stores | Related to |
|---|---|---|
| `paciente` (patient) | name, CPF (unique Brazilian ID), phone, email, birth date | — |
| `profissional` (professional) | name, specialty | — |
| `consulta` (appointment) | date, status (`agendada` scheduled, `realizada` completed, `cancelada` cancelled), total amount | `paciente`, `profissional` |
| `atendimento` (medical record) | notes, procedures, prescription | `consulta` |
| `pagamento` (payment) | amount, date, method (`avista` in full, `parcelado` installments) | `consulta` |
 
## How to run
 
1. Install MySQL Server (MySQL Workbench is optional).
2. Run the script: `mysql -u root -p < clinica.sql`
 
The script creates the database and tables, inserts fictitious sample data and runs the queries.
 
## Queries included
 
1. Patients sorted by name
2. Patient search by CPF
3. Appointments on a given date
4. Cancelled appointments in April 2026
5. Appointment history of a patient
6. Total received in April 2026
7. Appointments with no payment record
8. Professionals with no completed appointment in April 2026
9. Top 3 patients by completed appointments in the last 3 months
10. Amount paid and balance of installment payments
 
## Notes and limitations
 
- Query 9 uses the current date (`curdate()`), so its result changes over time. The sample data is from April 2026 and no longer falls within the last 3 months as of December 2026.
- Health insurance plans do not have their own table yet.
 