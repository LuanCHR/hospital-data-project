CREATE TABLE pacientes (
    id_paciente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT,
    sexo VARCHAR(10),
    cidade VARCHAR(100)
);

CREATE TABLE medicos (
    id_medico SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100)
);

CREATE TABLE consultas (
    id_consulta SERIAL PRIMARY KEY,
    id_paciente INT,
    id_medico INT,
    data_consulta DATE,
    tempo_atendimento INT,
    valor_consulta DECIMAL(10,2),
    CONSTRAINT fk_paciente
        FOREIGN KEY (id_paciente)
        REFERENCES pacientes(id_paciente),
    CONSTRAINT fk_medico
        FOREIGN KEY (id_medico)
        REFERENCES medicos(id_medico)
);

CREATE TABLE internacoes (
    id_internacao SERIAL PRIMARY KEY,
    id_paciente INT,
    data_entrada DATE,
    data_saida DATE,
    custo_total DECIMAL(10,2),
    CONSTRAINT fk_paciente_internacao
        FOREIGN KEY (id_paciente)
        REFERENCES pacientes(id_paciente)
);

INSERT INTO pacientes (nome, idade, sexo, cidade) VALUES
('Stephen Curry', 36, 'Masculino', 'Akron'),
('Jimmy Butler', 35, 'Masculino', 'Houston'),
('Rodrygo', 24, 'Masculino', 'Osasco'),
('LeBron James', 40, 'Masculino', 'Akron'),
('Kyrie Irving', 32, 'Masculino', 'Melbourne'),
('Neymar Jr', 33, 'Masculino', 'Santos'),
('Alvaro Martins', 45, 'Masculino', 'Irecê');

INSERT INTO internacoes (id_paciente, data_entrada, data_saida, custo_total)
SELECT
    FLOOR(RANDOM() * 107 + 1)::INT,
    CURRENT_DATE - (RANDOM() * 365)::INT,
    CURRENT_DATE - (RANDOM() * 100)::INT,
    ROUND((RANDOM() * 20000 + 500)::numeric, 2)
FROM generate_series(1,40);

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
LIMIT 30;

SELECT
i.id_internacao,
p.nome AS paciente,
p.cidade,
i.data_entrada,
i.data_saida,
i.custo_total
FROM internacoes i
JOIN pacientes p ON i.id_paciente = p.id_paciente
LIMIT 20;

SELECT 
m.nome,
COUNT(*) AS total_consultas
FROM consultas c
JOIN medicos m ON c.id_medico = m.id_medico
GROUP BY m.nome
ORDER BY total_consultas DESC
LIMIT 10;

SELECT 
m.especialidade,
SUM(c.valor_consulta) AS receita_total
FROM consultas c
JOIN medicos m ON c.id_medico = m.id_medico
GROUP BY m.especialidade
ORDER BY receita_total DESC;

