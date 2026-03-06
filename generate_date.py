import pandas as pd
import random

nomes = [
    "Carlos Silva", "Maria Souza", "João Santos",
    "Ana Oliveira", "Pedro Costa", "Juliana Lima",
    "Hiago Roy", "Erik Silva", "Lara Crosara",
    "Maxson Santos", "Breno Jacket", "Douglas Santana",
    "Nikola Jokic", "Rodrigo Garro", "Breno Bidon"
]

cidades = [
    "São Paulo", "Rio de Janeiro", "Campinas",
    "Santos", "Curitiba", "Belo Horizonte", "São Mateus"
]

dados = []

for i in range(100):
    nome = random.choice(nomes)
    idade = random.randint(18, 80)
    sexo = random.choice(["Masculino", "Feminino"])
    cidade = random.choice(cidades)

    dados.append([nome, idade, sexo, cidade])

df = pd.DataFrame(dados, columns=["nome", "idade", "sexo", "cidade"])

df.to_csv("pacientes_fake.csv", index=False)

print("Arquivo pacientes_fake.csv gerado com sucesso!")