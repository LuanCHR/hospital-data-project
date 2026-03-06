# hospital-data-project
Hospital data pipeline project using PostgreSQL, Python (ETL) and SQL analytics.

# Hospital Data Project

Projeto de análise de dados hospitalares utilizando **Python, PostgreSQL e SQL**.

O objetivo do projeto é simular um banco de dados hospitalar com pacientes, médicos, consultas e internações, permitindo realizar análises de dados como receita hospitalar, volume de consultas e especialidades mais demandadas.

---

# Tecnologias utilizadas

- Python
- PostgreSQL
- SQL
- DBeaver

---

# Estrutura do Projeto

hospital-data-project

SQL/
create_tables.sql → criação das tabelas
analises.sql → consultas analíticas

gerar_pacientes.py → geração de pacientes
gerar_medicos.py → geração de médicos
gerar_consultas.py → geração de consultas
gerar_internacoes.py → geração de internações

pacientes_fake.csv → base de pacientes

---

# Estrutura do Banco de Dados

O banco contém 4 tabelas principais:

Pacientes  
- id_paciente  
- nome  
- idade  
- sexo  
- cidade  

Médicos  
- id_medico  
- nome  
- especialidade  

Consultas  
- id_consulta  
- id_paciente  
- id_medico  
- data_consulta  
- tempo_atendimento  
- valor_consulta  

Internações  
- id_internacao  
- id_paciente  
- data_entrada  
- data_saida  
- custo_total  

---

# Exemplos de análises

Algumas análises realizadas no projeto:

- Receita total do hospital
- Total de consultas realizadas
- Tempo médio de atendimento
- Especialidades que mais geram receita
- Médicos com maior número de consultas
- Volume de consultas por mês

---

# Objetivo

Projeto desenvolvido para **portfólio na área de dados**, demonstrando habilidades em:

- Modelagem de banco de dados
- SQL para análise de dados
- Geração de dados com Python
- Integração Python + PostgreSQL
