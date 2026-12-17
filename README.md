# Analisando Dados de Redes Sociais com Base em Consultas de Grafos

Projeto da formação Neo4j da DIO, desenvolvido com apoio de IA. A amostra é inteiramente fictícia. O objetivo é responder quem recebe mais conexões, como sugerir novos perfis e como encontrar caminhos entre pessoas.

## Modelo

O relacionamento SEGUE é direcionado. Assim, o grafo representa conexões assimétricas e permite percorrer a rede em até dois passos para explicar sugestões.

```mermaid
flowchart LR
    A["Perfil · id, nome"] -->|SEGUE| B["Perfil · id, nome"]
```

## Executar

1. Abra um banco de teste no Neo4j Desktop.
2. Copie `perfis.csv` e `conexoes.csv` para a pasta de importação do banco.
3. Execute cada instrução de `01-carga.cypher` no Neo4j Browser.
4. Execute as consultas de `02-analise.cypher`. Repita a carga para conferir que a contagem permanece em seis perfis e nove conexões.

## Resultados verificados

| Pergunta | Resultado no Neo4j |
| --- | --- |
| Quem tem mais seguidores? | Bia, com três. |
| Quem Ana poderia seguir? | Duda, por Bia e Caio. Eva, por Caio. |
| Qual é o menor caminho direcionado de Ana até Eva? | Ana → Caio → Eva, em dois passos. |

A recomendação exclui o próprio perfil e as conexões diretas.

## Evidências visuais

As imagens foram exportadas do Neo4j Browser com Neo4j Community 5.26.

**Esquema retornado por `CALL db.schema.visualization()`**

![Esquema com o rótulo Perfil e o relacionamento SEGUE](esquema.png)

**Menor caminho direcionado de Ana até Eva**

![Ana segue Caio, que segue Eva](menor-caminho.png)

A [saída das consultas](consultas.txt) registra o ranking, as recomendações e a contagem final após duas cargas consecutivas.

## Solução de problemas

- Se `LOAD CSV` não encontrar os arquivos, confira a pasta de importação do banco ativo.
- Se as contagens divergirem, teste em um banco vazio e confira se os dois CSVs pertencem à mesma amostra.
- Se o caminho não aparecer, confira a direção de `SEGUE` e os identificadores dos perfis.