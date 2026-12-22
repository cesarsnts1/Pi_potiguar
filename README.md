# PI Potiguar

Projeto Flask com banco de dados MySQL **local**.

## Início rápido

1. Instale e inicie o MySQL Server na própria máquina.
2. Copie `.env.example` para `.env` e preencha a senha do usuário MySQL local.
3. Instale dependências: `pip install -r requirements.txt`.
4. Crie as tabelas: `py createdb.py`.
5. Rode o site: `py app.py`.

Consulte [BANCO_LOCAL.md](BANCO_LOCAL.md) para o passo a passo completo.

O banco não é hospedado na internet. Cada computador que executar o projeto deverá ter seu próprio MySQL Server e executar o script de criação local.
