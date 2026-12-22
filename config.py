"""Configurações do PI Potiguar.

O banco é local: por padrão conecta ao MySQL instalado nesta máquina.
Personalize os valores no arquivo .env (copie de .env.example).
"""
import os
from dotenv import load_dotenv

load_dotenv()

HOST = os.getenv("MYSQL_HOST", "127.0.0.1")
PORT = int(os.getenv("MYSQL_PORT", "3306"))
USER = os.getenv("MYSQL_USER", "root")
PASSWORD = os.getenv("MYSQL_PASSWORD", "icaro")
DATABASE = os.getenv("MYSQL_DATABASE", "pi_potiguar")

AUTO_CREATE_DATABASE = os.getenv(
    "AUTO_CREATE_DATABASE", "true"
).strip().lower() in {"1", "true", "yes", "sim"}

ADMIN_SENHA = os.getenv("ADMIN_SENHA", "poti345")
ADMIN_MATRICULAS = [
    os.getenv("ADMIN_MATRICULA_1", "20231101110023"),
    os.getenv("ADMIN_MATRICULA_2", "20231101110049"),
    os.getenv("ADMIN_MATRICULA_3", "20231101110015"),
    os.getenv("ADMIN_MATRICULA_4", "20221101110009"),
]

FLASK_SECRET_KEY = os.getenv(
    "FLASK_SECRET_KEY", "chave-local-pi-potiguar-altere-antes-de-publicar"
)
