CREATE VIEW vw_consultas_analiticas AS
SELECT 
c.id_consulta,
p.nome AS paciente,
p.cidade,
p.idade,
m.nome AS medico,
m.especialidade,
c.data_consulta,
c.tempo_atendimento,
c.valor_consulta
FROM consultas c
JOIN pacientes p ON c.id_paciente = p.id_paciente
JOIN medicos m ON c.id_medico = m.id_medico;

SELECT * 
FROM vw_consultas_analiticas
LIMIT 20;