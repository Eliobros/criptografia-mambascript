importar caminho de "caminho"
importar fs de "fs"

funcao carregar(caminho_arquivo):
    variavel caminho_completo = caminho.absoluto(caminho_arquivo)
    variavel resultado = {}

    se nao fs.existe(caminho_completo):
        retorna resultado   # retorna vazio em vez de dar erro

    variavel conteudo = fs.ler(caminho_completo)
    variavel linhas = conteudo.substituir("\r", "").dividir("\n")

    para cada linha de linhas:
        variavel linha = linha.aparar()

        se linha == "" ou linha.começa_com("#"):
            continuar

        # Divide apenas na primeira ocorrência de "="
        variavel pos = linha.indice_de("=")
        se pos > 0:
            variavel chave = linha.substring(0, pos).aparar()
            variavel valor = linha.substring(pos + 1).aparar()

            # Remove aspas simples ou duplas do valor
            se (valor.começa_com('"') e valor.termina_com('"')) ou 
               (valor.começa_com("'") e valor.termina_com("'")):
                valor = valor.substring(1, valor.tamanho - 1)
            fim

            resultado[chave] = valor
        fim
    fim

    retorna resultado
fim
