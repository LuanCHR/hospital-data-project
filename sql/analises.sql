SELECT 
c.id_consulta,
p.nome AS paciente,
m.nome AS medico,
m.especialidade,
c.data_consulta,
c.tempo_atendimento,
c.valor_consulta
FROM consultas c
JOIN pacientes p ON c.id_paciente = p.id_paciente
JOIN medicos m ON c.id_medico = m.id_medico
LIMIT 50;

SELECT 
m.nome AS medico,
COUNT(c.id_consulta) AS total_consultas
FROM consultas c
JOIN medicos m ON c.id_medico = m.id_medico
GROUP BY m.nome
ORDER BY total_consultas DESC;

SELECT 
AVG(tempo_atendimento) AS tempo_medio_atendimento
FROM consultas;

SELECT 
COUNT(id_consulta) AS total_consultas
FROM consultas;

SELECT 
DATE_TRUNC('month', data_consulta) AS mes,
COUNT(id_consulta) AS total_consultas
FROM consultas
GROUP BY mes
ORDER BY mes;

SELECT 
SUM(valor_consulta) AS receita_total
FROM consultas;

SELECT 
m.especialidade,
SUM(c.valor_consulta) AS receita_total
FROM consultas c
JOIN medicos m ON c.id_medico = m.id_medico
GROUP BY m.especialidade
ORDER BY receita_total DESC;