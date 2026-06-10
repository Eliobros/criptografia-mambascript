# 🔐 criptografia

Biblioteca oficial de criptografia para MambaScript.
Oferece funções de hash e proteção de senhas.

## 📦 Instalação

mambas instalar criptografia

## 🚀 Uso básico

importar criptografia de "criptografia"

variavel h = criptografia.hash("olá mundo")
escrever(h)  # sha256 em hex

variavel senha = criptografia.hashSenha("minha_senha")
escrever(senha)  # hash bcrypt

variavel valido = criptografia.verificarSenha("minha_senha", senha)
escrever(valido)  # verdadeiro

## 📖 API

### hash(texto)
Gera um hash SHA-256 do texto fornecido.
- `texto` — string a ser hasheada
- Retorna uma string hexadecimal de 64 caracteres

### hashSenha(senha)
Gera um hash seguro da senha usando bcrypt (salt automático, 10 rounds).
- `senha` — string da senha
- Retorna o hash bcrypt

### verificarSenha(senha, hash)
Verifica se uma senha corresponde a um hash bcrypt.
- `senha` — senha em texto simples
- `hash` — hash gerado pelo hashSenha
- Retorna verdadeiro ou falso

## 📄 Licença
MIT
