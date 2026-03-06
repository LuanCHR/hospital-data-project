import pandas as pd
from faker import Faker
import random
from sqlalchemy import create_engine

fake = Faker('pt_BR')

especialidades = [
    "Cardiologia",
    "Ortopedia",
    "Neurologia",
    "Pediatria",
    "Dermatologia",
    "Psiquiatria",
    "Endocrinologia",
    "Gastroenterologia",
    "Oncologia",
    "Urologia"
]

dados = []

for i in range(50):
    nome = fake.name()
    especialidade = random.choice(especialidades)

    dados.append([nome, especialidade])

df = pd.DataFrame(dados, columns=["nome", "especialidade"])

usuario = "postgres"
senha = "SENHA"
host = "localhost"
porta = "5432"
banco = "postgres"

engine = create_engine(f"postgresql://{usuario}:{senha}@{host}:{porta}/{banco}")

df.to_sql("medicos", engine, if_exists="append", index=False)

print("50 médicos inseridos no banco com sucesso!")