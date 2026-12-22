"""Teste a conexão com o MySQL local do PI Potiguar."""
from mysql.connector import Error
from config import HOST, PORT, USER, DATABASE
from db import conectar


if __name__ == "__main__":
    try:
        conexao = conectar()
        cursor = conexao.cursor()
        cursor.execute("SELECT DATABASE(), VERSION()")
        banco, versao = cursor.fetchone()
        print("Conexão local realizada com sucesso.")
        print(f"Servidor: {HOST}:{PORT}")
        print(f"Usuário: {USER}")
        print(f"Banco selecionado: {banco or DATABASE}")
        print(f"Versão do MySQL: {versao}")
        cursor.close()
        conexao.close()
    except Error as erro:
        print("Não foi possível conectar ao MySQL local.")
        print("Confira se o MySQL Server está iniciado e se o arquivo .env contém a senha correta.")
        print(f"Detalhe: {erro}")
