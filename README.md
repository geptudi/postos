# Cestas de Natal — postos

Aplicativo Flutter publicado no GitHub Pages.

## Atualizar os dados dos postos

Edite [`web/postos.txt`](web/postos.txt) na branch `main`. Cada bloco entre
colchetes representa um posto. Altere apenas os valores depois de `=`:

```text
[Nome do posto]
endereco = Rua e número
bairro = Nome do bairro
coordenador1 = Nome - telefone
coordenador2 = Outro nome - telefone
entrega = Dia, horário e instruções para entrega
```

`coordenador2` pode ficar vazio. Os outros campos são obrigatórios. Mantenha o
nome do posto entre colchetes igual ao nome exibido no aplicativo.

Ao salvar a alteração na branch `main`, o workflow `Publish post information`
copia somente `postos.txt` para a branch `gh-pages`. O Flutter não é recompilado.
Quem já está com a página aberta precisa recarregá-la para ver os novos dados.

Na primeira publicação da versão do aplicativo que lê o arquivo de texto,
execute uma vez o workflow `Deploy Flutter Web (WASM)`. Depois disso, atualizações
apenas em `web/postos.txt` usam o workflow de publicação rápida.
