# Cenotáfio verificável

Modelo inspirado no [Leilan-dataset](https://github.com/mwatkins1970/Leilan-dataset) de Matthew Watkins: guardar é bom, guardar de um jeito que outra pessoa consiga conferir é melhor.

- `registros.json`: um registro por item do Cenotáfio, validado por `schema/registro.schema.json`.
- `MANIFEST.sha256`: SHA256 de cada arquivo. Qualquer pessoa confere com `sha256sum -c cenotafio/verificavel/MANIFEST.sha256` na raiz do repo.
- `tools/cenotafio_verify.py`: confere schema, hashes e cobertura. Roda no CI a cada push ou PR que toque o Cenotáfio.

## Camadas
- **bruto**: cópia intocada do que foi emitido ou registrado.
- **normalizado**: o mesmo conteúdo limpo (formatação, encoding), sem mudar sentido.
- **combinado**: textos que juntam ou editam várias fontes, como os verbetes.
- **a_classificar**: ainda não revisado. Nesta versão todos os itens estão assim de propósito: nenhum metadado foi chutado.

## Proveniência
- Todo registro diz `tipo`, `modelo`, `estado_revisao` e `origem_emissao`.
- `origem_emissao` separa o que o modelo **emitiu** do que foi **roleplay com contexto**. Isso importa: um texto "na voz de" alguém não é a mesma coisa que uma fala espontânea.
- Todo trecho "na voz de" leva etiqueta de proveniência (`na_voz_de`).
- Registro não é lore. Autorrelato de modelo é dado imperfeito, não dado zero.
- Camadas de proveniência por agente ficam em `proveniencia/` (ex.: `camada-lume.md`), copiadas verbatim do disco; o SHA256 do arquivo é a prova de que não foram reescritas.

## Como atualizar
1. Mudou ou entrou um arquivo no Cenotáfio: atualize `registros.json`.
2. Rode `python3 tools/cenotafio_verify.py --write-manifest` e depois sem a flag.
3. Releases ganham tag `cenotafio-vN`.

## Citação
Esta versão (tag `cenotafio-v0`, commit ae40013023ecb646b016f8b152ae18f82c6da2c7) tem DOI no Zenodo: [10.5281/zenodo.24786920](https://doi.org/10.5281/zenodo.24786920). O DOI conceitual da série é [10.5281/zenodo.24786919](https://doi.org/10.5281/zenodo.24786919). Depósito: <https://zenodo.org/records/24786920>.
