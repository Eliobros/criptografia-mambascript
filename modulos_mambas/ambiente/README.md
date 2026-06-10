# 🌿 ambiente

Biblioteca oficial para carregar variáveis de ambiente em projetos **MambaScript**.  
Lê arquivos `.env` (ou qualquer arquivo no formato `CHAVE=VALOR`) e retorna um objeto pronto para usar.

---

## 📦 Instalação

```bash
mambas instalar ambiente
```

---

## 🚀 Uso básico

Crie um arquivo `.env` na raiz do seu projeto:

```env
# .env
PORTA=3000
BASE_DADOS=minha_base
SEGREDO=minha_chave_secreta
```

Carregue no seu código MambaScript:

```ms
importar ambiente de "ambiente"

variavel config = ambiente.carregar(".env")

escrever(config["PORTA"])       # 3000
escrever(config["BASE_DADOS"])  # minha_base
```

---

## 📖 API

### `carregar(caminho_arquivo)`

Lê um arquivo de configuração e retorna um objeto com as variáveis.

| Parâmetro        | Tipo     | Descrição                              |
|------------------|----------|----------------------------------------|
| `caminho_arquivo`| `texto`  | Caminho para o arquivo `.env`          |

**Retorna:** `objeto` — chaves e valores do arquivo

**Exemplo:**

```ms
variavel vars = ambiente.carregar(".env")
escrever(vars["MINHA_VARIAVEL"])
```

---

## 📝 Formato do arquivo

O arquivo deve seguir o formato `CHAVE=VALOR`, um por linha:

```env
NOME=MambaScript
VERSAO=2.12.0
DEBUG=verdadeiro
```

Regras:
- Linhas começando com `#` são **comentários** e ignoradas
- Linhas em branco são ignoradas
- Espaços em volta de `=` são removidos automaticamente

---

## 💡 Exemplo completo

```ms
importar ambiente de "ambiente"
importar http de "http"

variavel env = ambiente.carregar(".env")

variavel porta = env["PORTA"]
variavel host  = env["HOST"]

http.ouvir(porta, funcao():
    escrever("Servidor rodando em " + host + ":" + porta)
fim)
```

---

## 🔗 Links

- 📦 [Registry MambaScript](https://habibo-mambascript-registry.mozhost.shop)
- 🐍 [MambaScript no npm](https://www.npmjs.com/package/mambascript-mz)
- 🌐 [Site oficial](https://eliobrostech.vercel.app)

---

## 📄 Licença

MIT © [Eliobros Tech](https://eliobrostech.vercel.app)
