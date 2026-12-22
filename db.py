"""Conexão com o MySQL instalado localmente."""
import mysql.connector
from config import HOST, PORT, USER, PASSWORD, DATABASE


def parametros_conexao(incluir_database=True):
    parametros = {
        "host": HOST,
        "port": PORT,
        "user": USER,
        "password": PASSWORD,
        "connection_timeout": 10,
        "charset": "utf8mb4",
    }
    if incluir_database:
        parametros["database"] = DATABASE
    return parametros


def conectar():
    """Abre uma conexão com o banco local do PI Potiguar."""
    return mysql.connector.connect(**parametros_conexao(incluir_database=True))
