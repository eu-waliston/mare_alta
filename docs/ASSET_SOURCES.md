# Fontes e licenças dos assets

## Texturas de terreno fornecidas pelo projeto

Arquivos de origem enviados junto com esta tarefa:

- `grass_64x64_s7.png`
- `water_64x64_s7.png`

Foram combinados em `assets/tilesets/ground_textures_atlas.png`, com quatro variações por textura (transformações espelhadas/rotacionadas e pequenos ajustes tonais).

**Licença:** os arquivos enviados não continham um arquivo de licença ou informação de autoria. O projeto registra a origem como material fornecido pelo responsável pelo repositório. Antes de uma distribuição comercial, confirmar que o responsável possui os direitos necessários ou obter a licença do autor original.

## Sprites ambientais SpriteLab

Foram selecionados sprites dos pacotes `trees.zip`, `bushes.zip`, `logs-and-stumps.zip`, `houses(1).zip` e `cats-and-dogs(1).zip`, todos fornecidos pelo responsável pelo projeto.

Os pacotes foram inspecionados e a licença foi preservada no repositório. O atlas combinado chegou a apresentar falha de importação no Godot 4.8 e foi removido desta entrega; os sprites desses pacotes ainda não estão ligados à cena do jogo.

A licença incluída nos pacotes declara que os sprites podem ser usados em projetos pessoais e comerciais, podem ser editados, não exigem atribuição e não podem ser revendidos como pacote isolado. Uma cópia foi preservada em `assets/external/spritelab/LICENSE.txt`.

## Assets recebidos, mas não incorporados nesta etapa

- `sea-creatures(1).zip`: espécies marinhas; reservado para uma futura região de água salgada, sem misturar animais marinhos ao catálogo inicial de água doce.
- `cacti.zip`: vegetação de clima árido; reservado para um bioma futuro.
- `demo_spritesheet.zip`: folha de criaturas aquáticas ainda sem mapeamento confirmado de espécies; não foi ligada ao catálogo para evitar nomes incorretos.
- `Fishing_Rod_Asset.zip`: contém arquivos Blender/FBX/GLB de um modelo 3D muito pesado. Não foi incluído no projeto 2D para evitar aumentar o repositório e introduzir um asset incompatível com a apresentação atual.
- `all(1).zip`: pacote agregado redundante dos conjuntos individuais; não foi copiado para evitar duplicação.

## Situação atual

O jogo utiliza nesta versão o spritesheet de natureza 128×64 que já existia no projeto. Os assets SpriteLab recebidos permanecem aprovados pela licença incluída, mas a integração visual dos sprites adicionais está pendente de um atlas reexportado e validado pelo editor Godot.

## Regra para novas incorporações

Antes de adicionar novos assets, registrar fonte, licença, escala/pixel density e destino no jogo. Não incluir pacotes brutos inteiros quando um atlas otimizado e um manifesto forem suficientes.
