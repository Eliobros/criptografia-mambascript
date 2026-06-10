importar crypto de "crypto"
importar bcrypt de "bcrypt"

funcao hash(texto):
    retorna crypto.sha256(texto)
fim

funcao hashSenha(senha):
    retorna bcrypt.hashSenha(senha)
fim

funcao verificarSenha(senha, hash):
    retorna bcrypt.verificar(senha, hash)
fim
