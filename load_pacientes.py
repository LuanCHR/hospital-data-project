import pandas as pd
from sqlalchemy import create_engine

usuario = "postgres"
senha = "SENHA"
host = "localhost"
porta = "5432"
banco = "postgres"

engine = create_engine(f"postgresql://{usuario}:{senha}@{host}:{porta}/{banco}")

df = pd.read_csv("pacientes_fake.csv")

df.to_sql("pacientes", engine, if_exists="append", index=False)

print("Pacientes inseridos no banco com sucesso!")