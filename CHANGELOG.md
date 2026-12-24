## 1.1.0

Vídeos do YouTube no site. Só acrescenta.

- `Video`: vídeo que a organização escolheu para o site mostrar no player, com o título, o
  código no YouTube (`youtubeId`) e a ordem de exibição. `watchUrl` é a página dele.
- `VideoInputJsonKeys`: chaves do corpo com que o painel cria e edita o vídeo. O painel manda o
  link (`url`), e a API tira o código.
- `PublishedData.videos`: os vídeos no arquivo publicado, chave `videos`. O formato continua 1:
  sem a chave, a lista fica vazia.
- `TextLimits.videoTitle` (100) e `TextLimits.videoLink` (1000).

## 1.0.0

Autalização do dart e dos pacotes.

- Suporte ao dart 3.14.0.
- Suporte ao meta 1.19.0.
- Suporte ao lints 6.1.0.
- Suporte ao test 1.33.0.

## 0.15.0

Os dados publicados num arquivo só. Só acrescenta.

- `PublishedData`: o que o site publicou (duplas, agenda, conteúdo, patrocinadores, lista,
  desafios pendentes e histórico), com a data da leitura (`publishedAt`), o endereço de onde
  saem as fotos (`mediaBaseUrl`) e a versão do formato (`formatVersion`, hoje 1). O build do
  site grava o arquivo para o app ler o mesmo que o site mostra. Só tipos públicos.
- `fromJson` recusa versão do formato diferente de `PublishedData.currentFormatVersion`.

## 0.14.0

Descrição do evento e limites dos textos. Só acrescenta.

- `RaceEvent.description`: texto opcional da organização para quem vai (como chegar, o que
  levar, horário), chave `description`. É público. Sem a chave ou com `null`, fica sem
  descrição.
- `TextLimits`: tamanho máximo, em caracteres (ponto de código), de cada texto livre que o
  painel manda. O painel mostra o número no campo e a API recusa o que passar dele.

## 0.13.0

As fotos passam a ser `Photo`, tratada pela API, no lugar dos links. Quebra o contrato, o que
vale antes da 1.0.0.

- **Quebra:** `Driver.photoUrl` e `Driver.logoUrl` viram `Driver.photo` e `Driver.logo`
  (`Photo?`, chaves `photo` e `logo`).
- **Quebra:** `Car.photoUrls` vira `Car.photos` (`List<Photo>`, chave `photos`).
- **Quebra:** `Sponsor.logoUrl` vira `Sponsor.logo` (`Photo`, obrigatória, chave `logo`).
- O painel manda de volta a `Photo` que recebeu do envio; a API usa só o `id` dela.

## 0.12.0

Foto tratada pela API. Só acrescenta: os campos de link (`Driver.photoUrl`, `Driver.logoUrl`,
`Car.photoUrls`, `Sponsor.logoUrl`) continuam e saem quando os consumidores trocarem para a
foto nova.

- `Photo`: foto enviada pelo painel e tratada uma vez pela API, com um id tirado do conteúdo
  e os tamanhos (`PhotoSize`: largura, altura e caminho a partir do endereço da API), do
  menor para o maior. `atLeast` escolhe o menor tamanho que chega numa largura.
- `PhotoUploadFields`: o campo do arquivo no envio da foto (`multipart/form-data`).

## 0.11.0

Login dos editores do painel (6.1), no lugar do token fixo. Só acrescenta.

- `Editor`: quem entra no painel, com nome e usuário.
- `EditorSession`: a sessão do login e da renovação, com o token de acesso, quando ele
  vence, o token de renovação e o editor.
- `LoginInputJsonKeys`, `RefreshInputJsonKeys` e `PasswordChangeInputJsonKeys`: chaves dos
  corpos do login, da renovação e da saída, e da troca de senha.
- `AdminMovement`: o `Movement` mais o editor que fez a mudança, só para o painel. O site
  continua recebendo o `Movement` sem o editor.

## 0.10.0

Lista livre: o sistema não aplica as regras da escada (8.2). A organização edita a lista na
mão, e desafio e corrida são só registro. Quebra o contrato, o que vale antes da 1.0.0.

- **Quebra:** saem `ChallengeKind`, `EntryQualifier` (com `QualifierRound` e
  `QualifierPairing`), `AdminLadder`, `AdminLadderEntry`, `AdminChallenge`,
  `TiebreakCriterion` e as ações liberadas (`ChallengeAction`, `DuoAction`, `LadderAction`).
- **Quebra:** `Challenge` perde `kind` e `position`. Desafiante e desafiado são livres.
- **Quebra:** `Movement` perde `challengeId` e `eventId`; o `reason` é sempre opcional.
- **Quebra:** `MovementCause` fica com `left`, `duoChange` e `manualAdjustment`. A primeira
  ordem da lista também é `manualAdjustment`.
- **Quebra:** `RaceOutcome` fica com `finishedBehind`, `falseStart`, `crossedCenterLine`,
  `didNotFinish` e `noShow`, escolhidos pela organização. Saem `tiebreak`, `coinToss` e
  `deadlineExpired`.
- **Quebra:** `AdminRaceRun` perde `jumpedStart`, `crossedCenterLine` e `didNotFinish`: a
  falta vira o motivo da corrida.
- `AdminRace`: corrida de um desafio ou avulsa, com o vencedor, o motivo, uma observação e os
  tempos.
- `LadderOrderInputJsonKeys`, `LadderExitInputJsonKeys`, `ChallengeInputJsonKeys` e
  `RaceInputJsonKeys`: chaves dos corpos que o painel manda.

## 0.9.0

- `MovementCause.qualifier` (`qualifier`): o vencedor da disputa de entrada, ou o candidato
  único, entra direto na vaga aberta da lista incompleta, sem desafiar ninguém (1.3).

## 0.8.0

Cadastro por dupla: um piloto, um carro (1.2), e o histórico é da dupla (5.3). Quebra o
contrato, o que vale antes da 1.0.0.

- **Quebra:** `showsHistory` sai do `Car` e vai para o `Duo` (padrão `false`; ausente no JSON
  também vale `false`). O carro que vai para outro piloto não leva o histórico.
- **Quebra:** `MovementCause.carChange` (`carChange`) vira `MovementCause.duoChange`
  (`duoChange`): mudou o carro ou o piloto, a dupla sai da lista e os dados novos viram outra
  dupla.
- `AdminDuo`, só para o painel: a dupla com o `AdminDriver`, a marca do histórico e a posição
  na lista (`null` fora dela).
- `DuoInputJsonKeys`: chaves do corpo com que o painel cria e edita a dupla, com o piloto e o
  carro juntos, e `leaveLadder` para tirar da lista ao salvar.

## 0.7.0

- `Car` ganha `showsHistory` (padrão `false`; ausente no JSON também vale `false`): a
  organização escolhe quais carros mostram no site o histórico de desafios (5.3). O
  histórico em si usa o `Challenge` que já existe, só com a reação na largada (3.6).

## 0.6.0

Desafio, Corrida, Disputa de entrada e Movimento da lista (etapa 4 do `ESTRUTURA_LISTA16.md`),
com as respostas do dono de 2026-11-12.

- `public/`, o que o site recebe (da corrida, só a reação na largada, 3.6):
  - `LadderEntry`: posição de 1 a 10 e a dupla. A lista pode ter menos de 10 (1.3).
  - `Challenge`: desafio por posição ou de entrada, posição em jogo, evento, se foi marcado
    antes ou feito no evento (`ChallengeOrigin`, 2.7), situação (`ChallengeStatus`), resultado
    e a reação de cada um.
  - `Movement`: mudança de posição com a causa (`MovementCause`), o motivo escrito pela
    organização, o desafio e o evento de origem e a ordem no registro.
  - `EntryQualifier`, `QualifierRound` e `QualifierPairing`: disputa de entrada com as rodadas
    sorteadas, o W.O. e o desafio que o vencedor lançou contra o 10º (2.2).
- `admin/`, só o painel:
  - `AdminRaceRun`: os tempos da cronometragem e as faltas (3.2 a 3.4).
  - `AdminChallenge`: o `Challenge` mais os tempos, o critério de desempate
    (`TiebreakCriterion`), os eventos que já contam no prazo e as ações que a API libera
    (`ChallengeAction`).
  - `AdminLadder` e `AdminLadderEntry`: a lista com as ações liberadas para a lista
    (`LadderAction`) e para cada dupla (`DuoAction`), se ela deve defesa (2.4) e por que não
    pode desafiar.
- `Car` ganha `workshop` (`Workshop`, opcional): a oficina que prepara o carro, com nome e
  Instagram opcional. Aparece no top 10 e na página da dupla (5.2).
- `RaceOutcome` ganha `didNotFinish` (quebrou antes dos 201 m, 3.3) e `noShow` (não apareceu,
  2.2 e 2.3). Os valores que já existiam não mudam.

## 0.5.0

Publicação do site (seção 3 do `ESTRUTURA_LISTA16.md`). Só acrescenta tipos.

- `AdminPublication`: a situação que o painel mostra. Fila (`PublicationQueue`: nada, pedido
  ou gerando), se há alteração ainda não publicada, quando o site no ar foi gerado e a última
  tentativa (`PublicationAttempt`, com o resultado e o motivo da falha).
- Instantes em ISO 8601 com fuso; o modelo devolve sempre em UTC.

## 0.4.0

Respostas do dono ao cadastro (2.5, 5.1 e 5.4). Quebra o contrato da 0.3.0.

- `Driver.nickname` passa a ser opcional (`String?`). O novo `displayName` devolve o apelido,
  ou o nome quando o piloto não tem apelido.
- `AdminDriver.phone` passa a ser obrigatório: todo piloto tem telefone com WhatsApp.
- `EventStatus.cancelled`: evento cancelado ou adiado, que fica marcado para todos saberem.
- `Sponsor.description`: texto opcional de detalhes do patrocinador.

## 0.3.0

Conteúdo das páginas fixas do site (resposta 5.4). Só acrescenta tipos: o que já existia não
muda.

- `SiteTexts`: textos de "Sobre" e "Regulamento", texto puro com parágrafos separados por linha
  em branco. Opcionais: `null` enquanto o dono não mandou.
- `SiteContacts`: WhatsApp (só dígitos, com DDD), Instagram (sem `@`) e e-mail da organização.
  Opcionais. Não é o contato do piloto.
- `SiteContent`: os dois juntos, como o site recebe.
- `Sponsor`: nome, logo, link opcional e a ordem de exibição (`position`).

O formato dos textos e dos contatos, o que é opcional e os campos do patrocinador são
provisórios: podem mudar quando o dono da lista responder.

## 0.2.0

Modelos refeitos a partir das respostas do dono (`QUESTOES_LISTA16.md`) e da seção 6, passo 1,
do `ESTRUTURA_LISTA16.md`. Quebra o contrato da 0.1.0.

- Removidos `AboutModel`, `CarModel`, `DriverModel` e `HistoryModel`: contradiziam a 5.1 e a 5.2.
- `public/`, o que o site recebe:
  - `Driver`: nome, apelido, cidade, foto e logo do banner opcionais. Sem contato.
  - `Car`: nome e fotos. Sem marca, modelo, ano nem placa.
  - `Duo`: piloto + carro, quem ocupa a posição (1.1).
  - `RaceEvent`: data (`AAAA-MM-DD`), pista e `EventStatus`.
- `admin/`, o que o painel recebe: `AdminDriver`, o `Driver` mais telefone e e-mail.
- Enums `EventStatus` (`scheduled`, `inProgress`, `finished`), `ChallengeKind` (`position`,
  `entry`) e `RaceOutcome` (`finishedBehind`, `falseStart`, `crossedCenterLine`, `tiebreak`,
  `coinToss`, `deadlineExpired`).
- Chaves JSON em classes `*JsonKeys`; `fromJson` lança `FormatException` em campo ausente ou
  de tipo errado.

## 0.1.0

- Estrutura inicial do pacote.
