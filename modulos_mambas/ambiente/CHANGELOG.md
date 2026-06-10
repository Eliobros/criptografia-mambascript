# CHANGELOG

Todas as mudanças notáveis da lib **ambiente** serão documentadas aqui.

---

## [2.0.0] - 2026

### ⚠️ Breaking Change
Esta versão requer **MambaScript 2.13.0 ou superior** devido a mudanças no Parser da linguagem.

### ✅ Corrigido
- `carregar()` agora funciona corretamente — a versão anterior retornava `undefined` para todas as chaves
- Corrigido bug onde valores com `\r\n` (Windows) quebravam o parsing do `.env`
- Corrigido bug onde linhas com múltiplos `=` no valor (ex: URIs) eram cortadas incorretamente

### 🔧 Requer
- Suporte a `objeto[chave] = valor` no Parser (`IndexAccess` em `Assignment`)
- Suporte a `.tamanho` como propriedade em arrays e strings no Evaluator

---

## [1.2.0] - 2026

### Notas
- Versão inicial publicada no Registry MambaScript
- Funcionalidade básica de `carregar()` implementada
- Incompatível com versões do MambaScript que não suportam atribuição por índice em objetos
