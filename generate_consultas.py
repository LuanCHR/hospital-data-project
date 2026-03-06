import pandas as pd
import random
from faker import Faker
from sqlalchemy import create_engine

fake = Faker()

usuario = "postgres"
senha = "SENHA"
host = "localhost"
porta = "5432"
banco = "postgres"

engine = create_engine(f"postgresql://{usuario}:{senha}@{host}:{porta}/{banco}")

pacientes = pd.read_sql("SELECT id_paciente FROM pacientes", engine)
medicos = pd.read_sql("SELECT id_medico FROM medicos", engine)

dados = []

for i in range(5000):

    id_paciente = random.choice(pacientes["id_paciente"])
    id_medico = random.choice(medicos["id_medico"])

    data_consulta = fake.date_between(start_date="-3y", end_date="today")
    tempo_atendimento = random.randint(10, 60)
    valor_consulta = random.randint(100, 800)

    dados.append([
        id_paciente,
        id_medico,
        data_consulta,
        tempo_atendimento,
        valor_consulta
    ])

df = pd.DataFrame(
    dados,
    columns=[
        "id_paciente",
        "id_medico",
        "data_consulta",
        "tempo_atendimento",
        "valor_consulta"
    ]
)

df.to_sql("consultas", engine, if_exists="append", index=False)

print("5000 consultas inseridas com sucesso!")