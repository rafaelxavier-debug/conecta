# Convenções do app Aride / MotoChefe Conecta (customer-app)

> **Regra de ouro do acordo:** a MotoChefe vai revisar nosso PR e exige **manter a
> arquitetura, a nomenclatura e as definições já adotadas**. Todo código que a gente
> escrever no `customer-app` (módulo de oficina) **DEVE** seguir o que está aqui.
> Repo: Bitbucket `aride/customer-app`, branch `feature/services-schedule`.
> Sempre que descobrirmos um padrão novo deles, **anotar aqui**.

## 1. Arquitetura (Clean Architecture)
Fluxo de dependência: `presentation → domain ← data`, fiado pelo `di`.

```
lib/
  domain/        # regras puras (não conhece Dio/Flutter)
    entities/        # modelos (fromJson/toJson)
    repositories/    # INTERFACES (abstract class)
    usecases/        # 1 ação por classe
  data/          # implementações de IO
    datasources/     # *_remote_datasource_impl / *_local_datasource_impl
    repositories/    # *_repository_impl (implementa a interface do domain)
    mappers/         # conversões
    network/         # DioApiClient, AuthInterceptor, TokenProvider
  presentation/  # UI
    pages/ , fragments/ , components/ , builders/ , routes/ , enums/
    *_viewmodel.dart # stacked (BaseViewModel / FutureViewModel)
  di/            # injection.dart + injection_usecases.dart (GetIt)
  core/          # errors/, state/ (AppState), extensions/
  app/           # config/ (AppConfig, ArideConfig, MotochefeConfig), service/, theme/
```

## 2. Nomenclatura
- Arquivos: **snake_case** (`schedule_service_store_page.dart`).
- Classes: **PascalCase** (`ScheduleServiceStoreViewModel`).
- Membros privados e State: prefixo **`_`** (`_LoginPageState`, `_client`, `_entrar()`).
- Sufixos por papel: `*_page`, `*_fragment`, `*_content`, `*_skeleton`, `*_viewmodel`,
  `*_repository` (interface) / `*_repository_impl`, `*_usecase`, `*_params`,
  `*_remote_datasource(_impl)`.
- Indentação: **TABS** (o projeto usa tab, não espaços). Respeitar.

## 3. Padrões de cada camada (copiar exatamente)

**Entity**: classe simples + `fromJson` usando `safe_parsing_extension`:
```dart
factory ServiceType.fromJson(Map<String, dynamic> json) => ServiceType(
  id: json.getInt('id'),
  name: json.getString('name'),
  isOther: json.getBool('is_other'),
);
```
Helpers de parse seguro: `getString`/`getInt`/`getBool`/`getDouble` (nunca acessar `json['x']` cru).

**Repository**: interface em `domain/repositories`, impl em `data/repositories` recebendo `DioApiClient`:
```dart
class StoreRepositoryImpl implements StoreRepository {
  static const String _url = 'v1/...';
  final DioApiClient _client;
  StoreRepositoryImpl(this._client);
}
```

**UseCase**: `extends UseCase<Output, Input>`, devolve `Either<Failure, Output>`, try/catch com `ErrorHandler.handle`:
```dart
class SubmitScheduleServiceUseCase extends UseCase<void, SubmitScheduleServiceParams> {
  final AppointmentRepository _repository;
  SubmitScheduleServiceUseCase(this._repository);
  @override
  Future<Either<Failure, void>> run(SubmitScheduleServiceParams params) async {
    try { await _repository.submitScheduleService(request: params.request); return const Right(null); }
    catch (e) { return Left(ErrorHandler.handle(e)); }
  }
}
```
Sem input → `NoParams`. Com input → classe `*_params`.

**ViewModel**: `stacked` (`BaseViewModel` ou `FutureViewModel<T>`), `ReactiveValue<...>`,
estado assíncrono via `AppState<T>`, resolve dependência com `getIt<...>()`, e faz `fold` do `Either`:
```dart
final _useCase = getIt<GetStoreListUseCase>();
final state = ReactiveValue<AppState<List<Store>>>(AppState.initial());
...
result.fold((f) => state.value = AppState.error(f),
            (data) => state.value = data.isEmpty ? AppState.empty() : AppState.success(data));
```
`AppState` tem `initial/loading/success/empty/error` + getters `isLoading/isSuccess/...`.

**DI**: em `injection.dart`: `getIt.registerLazySingleton<Interface>(() => Impl(getIt<Dep>()))`
(repos, datasources, services). Em `injection_usecases.dart`: `..registerFactory(() => UseCase(getIt<Repo>()))`.
Estilo cascade `..`.

## 4. Rede / Auth / Envelope
- HTTP: **`DioApiClient`** (base URL por flavor/ambiente vinda do `AppConfig`).
- Token: **`AuthInterceptor`** anexa `Authorization: Bearer <access_token>` (vem do `TokenProvider`, login Keycloak).
- Sucesso: `{ "data": ... }`. Erro: `{ "errors": { "code", "message" } }` (lido por `error_data_extension`).
- Erros viram `Failure` via `ErrorHandler.handle` (subclasses em `core/errors/failures/`).

## 5. Convenção de integração (o "encaixe")
A busca/escrita de dados mora no **`*_repository_impl`**. Eles deixaram os pontos a integrar
marcados com `// TODO: remover mock e descomentar chamada real quando a API estiver pronta`.
**Nosso trabalho é substituir esses mocks por chamadas à NOSSA API**, sem mexer em UI/usecase/viewmodel
além do necessário.

## 6. Decisões da integração de oficina (travadas)
- **Base URL nossa:** as chamadas de oficina vão para a **nossa** API (`/v1/app/*`), não para a `api.aride.com.br`.
  A URL fica dentro do **`MotochefeConfig`** (nome de variável **em inglês**, ex.: `oficinaApiUrl`; o getter `apiUrl` é o modelo). Confirmado por eles.
- **Cliente HTTP:** criar **outro client Dio**, separado do `DioApiClient` deles (instância própria/`instanceName`), **reaproveitando o `TokenProvider`**. Confirmado por eles.
- **Auth V1 (decisão do CTO 2026-06-10):** V1 vai **sem validar token**. A identidade vem por **nome + email + whatsapp no corpo** da requisição. A gente cria um cliente automático por **email** (senha aleatória, login só via app deles). Risco aceito porque V1 é **só Agendar** (escrita) e o agendamento é solicitação que a loja confirma. **Histórico/Próxima revisão (leituras) NÃO entram em V1**. Quando entrarem, exigir **token verificado (id_token via JWKS)**, senão vaza dado por email não verificado.
- **Lojas:** vêm da nossa `GET /v1/app/lojas` (marketplace), não dos `points-of-sale` deles. Cada loja traz o nosso `loja_id`.
- **Categoria de serviço:** é **metadado** no agendamento (texto). NÃO vira nosso `servico_id` nem exige endpoint de categorias.
- **Slots:** `GET /v1/app/lojas/:id/horarios` (mapear nosso `{data_hora,disponivel}` → `AvailableSlot{time,available}`).
- **Submit:** `POST /v1/app/agendamentos`. Combinar `date`+`time` em `data_hora` ISO **com offset**. Corpo carrega: cliente{nome,email,whatsapp}, categoria, veiculo{external_ref,marca,modelo,km}, observacoes, loja_id, data_hora, confirmacao{canal,consentimento}.
- **Veículo:** resolvido. O `ScheduleServiceRequest.toJson()` já manda `veiculo{external_ref,marca,modelo,placa,km}` e `observacoes`.
- **WhatsApp/notificação:** capturar o whatsapp + o canal/consentimento no agendamento. Envio automático ("agendado e confirmado pela loja") é **futuro** (usa nossa fila de notificação já existente); exige número WhatsApp Business + templates Meta quando ligar.

## 7. Processo (acordo com a MotoChefe)
- Desenvolver na branch deles → quando o módulo estiver pronto e testado, abrir **PR atribuído a eles**.
- Eles revisam (arquitetura/clean code) e **publicam nas lojas**. O release é deles.
- **Manutenção do módulo (bugs + evoluções) é nossa.**

## 8. Ambientes (NÃO errar), confirmado por eles
- O app usa **`flutterMode`** pra definir o ambiente: **Homologação = debug**, **Debug de produção = profile**, **Produção = release**.
- Ambientes e flavors já estão no **`launch.json`** da pasta **`.vscode`**. Escolher flavor+ambiente no **"Run and Debug"** do VSCode.
- **Sempre usar o flavor `motochefe`.** Configs disponíveis: `Motochefe (Homolog)`, `Motochefe (ProdDebug)`, `Motochefe (Prod)` (e os equivalentes `Aride`, que NÃO usamos).
- Pra desenvolver/testar a oficina: rodar **`Motochefe (Homolog)`**.
- A URL da nossa API por ambiente (homolog/prod) entra no `MotochefeConfig` (ver §6). Eu (Rafael) passo as URLs da nossa API; o app só parametriza qual usar conforme o ambiente.

## 9. Clean code deles: o que o review reprovou (PR #117, revisor João Martins)

42 comentários no PR do histórico + redesign. Nenhum era de arquitetura: **todos de
estilo/clean code**. Escrever já assim da próxima vez.

- **Sem comentário explicativo.** Nenhum `///` de classe, nenhum `//` de trecho.
  Palavras dele: *"o código deve ser claro o suficiente para ser entendido sem eles"*.
  Comentário só sobrevive quando registra decisão de negócio (existe um `//` assim no
  `Store.id`, escrito por eles).
- **Uma classe por arquivo.** Model auxiliar, widget auxiliar e `*_params` de usecase
  vão cada um no seu arquivo (`service_order_item.dart`, `store_monogram.dart`,
  `get_service_order_details_params.dart`). Vale para tudo que é público.
- **Constante de tipo é privada** (`_typeService`), exposta só pelo getter de negócio
  (`isService`). Constante que ninguém usa: apagar, não privar.
- **`fromJson` sem variável intermediária.** Passar `json['campo']` direto e mover a
  complexidade para `static` privado da própria classe (`_items`, `_checklist`,
  `_vehicleLabel`). Nada de `final dynamic x = json['x']` antes do construtor.
- **Usecase:** `return Left(ErrorHandler.handle(error));`, sem variável `failure`.
- **Nome de variável curto reprova.** `n` → `normalizedName` / `normalizedStatus`.
- **Predicado de negócio mora no model, não no layout.** `store.type != StoreType.unknown`
  dentro do widget vira `Store.isUnknown`. Mesma regra: `ServiceType.getIcon()` em vez
  de uma extension em `presentation/extensions`.
  → Corolário: **entity pode importar `flutter/material`** (já havia precedente em
  `support_card_contact.dart`) e **domain pode importar `presentation/enums` e
  `presentation/extensions`** (o `Store` deles já faz). Não é a clean-arch de manual,
  é a deles.
- **Lógica repetida em duas classes vira extension de `String`** (`toMonogram()` em
  `presentation/extensions/string_extension.dart`), e a string mágica vai para
  `StringConstants`.
- **Não criar classe de design tokens paralela.** Cor vai em **`AppColors`**, fonte vai
  em **`TextStyles`** (`app/theme/text_styles.dart`), mesmo que a família visual seja
  nova. Sobra na classe própria só o que não é cor nem fonte (raio, gradiente, sombra).
  Cuidado com colisão de nome: `TextStyles.cardTitle(double)` já existe (deprecated), daí
  o nosso virou `cardHeading({color})`. E antes de criar token novo, checar se já existe
  equivalente: `meta()` é `bodySmall()` com outra cor padrão, então delega em vez de
  redefinir a fonte.
- **`StatelessWidget` não mora em `theme/`.** Widget é `presentation/components/`.
  `theme/` só guarda token. (Painter privado no mesmo arquivo do widget é aceito: eles
  não reclamaram do `_DashPainter`/`_StripePainter`.)
- **Espaçamento nunca é `SizedBox` cru:** `SpacerWidths.wN` / `SpacerHeights.hN`. Se o
  valor não existe no catálogo, **adicionar o getter lá** (foi o caso do `h2`).
- **`Column`/`children` grande reprova.** Quebrar em métodos privados que retornam
  `Widget` (`_summaryContent`, `_receiptCard`, `_phoneField`, `_contactOptions`,
  `_cancelButton`). Método privado, não classe nova, porque classe nova exigiria
  arquivo novo.
- **Declarações do mesmo tipo agrupadas:** `final String id, storeName, status;` e
  `static const double cardRadius = 16, sheetRadius = 24;`.
- **Formatação é util reusável, não campo de tela.** `DateFormat`/`NumberFormat` dentro
  do `State` reprovou duas vezes. Moeda já existia: **`CurrencyUtils.toCurrency(double)`**
  em `lib/utils/currency_utils.dart`. **Procurar em `lib/utils/` antes de criar formatador**.
  Data virou `DateFormatUtils.toDateBr(isoDate)`. (`DateUtils` é nome do Material, não usar.)
- **ViewModel não recebe id/valor mutável no construtor.** Palavras dele: *"o valor é
  extremamente mutável"*. O certo é um método
  `Future<void> getOrderDetails(String id)`, chamado no
  `onViewModelReady: (model) => model.getOrderDetails(...)`, e `BaseViewModel`
  em vez de `FutureViewModel`. `FutureViewModel` só quando a carga não tem parâmetro.
- **Estado derivado é do ViewModel, não da tela.** `canBook = store != null && slot != null`
  calculado no `build` reprovou → `bool get canBook` no ViewModel.
- **Widget privado não recebe o ViewModel.** Recebe valor pronto (rótulo já montado,
  `VoidCallback?` para a ação). `onBook == null` já codifica "desabilitado".

### Lint personalizado (`dart_code_linter`): vale ler o `analysis_options.yaml`
Ele **cita o lint nos comentários**, então rodar antes de subir evita comentário fácil:
- `use-design-system-item`: `SizedBox`→`SpacerHeights/SpacerWidths`, `Colors`→`AppColors`,
  `AppBar`→`MainAppBar`, `Drawer`→`MainDrawer`, `TextFormField`→`MainTextFormField`,
  `ElevatedButton/TextButton/OutlinedButton`→`MainAppButton`. Serve até para `SizedBox` de
  dimensão: no `DashedDivider` a saída foi `CustomPaint(size: Size(double.infinity, 1))`.
  (`TextButton` tem precedente nas telas de senha deles, então lá passa.)
- Métricas: `number-of-parameters: 4` (não estourar em método privado de widget),
  `source-lines-of-code: 90`, `maximum-nesting-level: 5`, anti-patterns `long-method` e
  `long-parameter-list`.
- Rules: `newline-before-return`, `prefer-first`/`prefer-last`, `avoid-unused-parameters`,
  `prefer-async-await`, `avoid-redundant-async`.
- Lints do Dart que já pegam: `always_declare_return_types`, `prefer_final_locals`,
  `unawaited_futures`, `cascade_invocations`, `eol_at_end_of_file`, `prefer_single_quotes`,
  `always_use_package_imports`.

### Segunda rodada de review (PR #118, paridade do cliente)

18 comentários, de novo nenhum de arquitetura. O que ele cobrou além do que já está acima:

- **Nome em inglês, camelCase, sempre.** Vale para constante privada e para campo que
  espelha JSON: `_statusPendente` vira `_statusPending`, `tipo` vira `type`. O **valor** da
  string continua em português (`'pendente'`, `'peca'`), porque é a chave da nossa API. Só
  o identificador Dart muda.
- **Ordem de declaração é regra, não gosto.** Método privado fica logo abaixo do primeiro
  que o usa (`_data` embaixo de `getQuotes`), e helpers seguem a ordem em que a função
  pública os chama (`setStore` chama `_fetchSlots` e depois `_fetchStoreServices`, então é
  nessa ordem que os dois aparecem no arquivo).
- **`runBusyFuture` em vez de `setBusy` manual.** O `stacked` já coordena o `busy` quando o
  future roda dentro dele. Em `FutureViewModel`, o próprio `futureToRun` também:
  `Future<void> futureToRun() => runBusyFuture(loadAppointments());`.
- **Futures independentes rodam em paralelo.** `futureToRun` com dois `await` em sequência
  soma latência à toa: `return Future.wait([_fetchServiceTypes(), _fetchNextRevision()]);`.
- **A Page não orquestra fluxo, só interação.** Foi o comentário mais longo dele. A tela
  chama `viewModel.approve()`; o ViewModel valida os itens, resolve a sessão e, quando
  precisa de UI, **emite um evento** (`ReactiveValue<bool>` que a page escuta com
  `onChange.listen`, mais um `acknowledgeX()` para rearmar). A page abre o `SignatureDialog`
  e devolve o resultado por outro método (`confirmApproval(signature)`). Regra e fluxo ficam
  no ViewModel.
- **Layout repetido vira átomo.** Três cards com a mesma pílula de status viraram
  `presentation/components/status_pill.dart`.
- **Rótulo e cor de status são do model**, não do componente: `getStatusLabel(l10n)`,
  `statusBackground`, `statusForeground` na entidade. O `l10n` entra como parâmetro.
- **Variável usada uma vez só não existe.** `final bool done = item.isDone;` some, usa
  `item.isDone` direto. Mesma régua da variável `vehicle` no #117.

### A renomeação para inglês NÃO pode tocar string (custou um 404 no #118)

O contrato da nossa API é em português: caminho de rota (`/horarios`, `/servicos`,
`/proxima-revisao`, `/ordens-servico`), chave de JSON (`data_hora`, `valor_total`,
`loja_nome`) e valor de enum (`'pendente'`, `'aprovado'`, `'peca'`). Só o **identificador
Dart** vira inglês.

No #118 a rodada de renomeação passou um replace largo e trocou o segmento da URL
`GET /v1/app/lojas/:id/horarios` por `/slots`, junto com o identificador. A rota não
existe: a etapa de escolher horário quebrava com 404 e ninguém conseguia agendar. O
`analyze` não pega isso, porque a string é válida. Foi o revisor deles que desconfiou
("mudou de verdade ou um replaceAll trocou por engano?").

**Como não repetir:** depois de qualquer renomeação em massa, rodar a conferência de
contrato antes do push, comparando o que o app chama com o que a API expõe:

```bash
# rotas que a API expõe
grep -oE "app\.(get|post|patch)\('/v1/app/[^']*'" oficina_api/src/app/routes.ts
# URLs que o app chama
grep -rhoE "'v1/app/[^']*'" customer-app/lib --include='*.dart' | sort -u
# caminhos montados por interpolação (o grep acima não pega)
grep -rn "_url[A-Za-z]*/" customer-app/lib/data/repositories/*.dart
```

Regra curta: **em `git diff`, toda linha alterada que contém `'...'` de contrato tem que
aparecer igual nos dois lados do diff.** Se um valor entre aspas mudou numa PR que era só
de renomeação, é bug.

### Higiene de PR (custou ruído no #117)
- A pipeline (`bitbucket-pipelines.yml`) roda **Flutter 3.41.7**; o Flutter local aqui é
  **3.35.4**. Qualquer `flutter pub get` local **reescreve o `pubspec.lock` para baixo**
  (dart `>=3.9`, some `dropdown_search`) e isso entra no diff.
  **Antes de fazer push: `git checkout origin/main -- pubspec.lock`.**
  Enquanto o lock estiver o da `main`, o `flutter analyze` local acusa erro nos arquivos
  que usam pacotes novos (ex.: `main_dropdown_search.dart`). É do ambiente, não do PR.
- Analisar antes de subir: `flutter analyze --no-pub <pastas tocadas>` (o full leva ~4 min).

## 10. Segunda rodada de review (PR da paridade do cliente, 18 comentários, mesmo revisor)

Branch `feature/services-cliente-paridade`. De novo: **zero comentário de arquitetura**,
tudo estilo/clean code. As regras abaixo entram no padrão desde o primeiro rascunho.

- **Ordem de declaração = ordem de uso.** Helper privado fica logo abaixo do método que o
  chama, e a sequência dos privados repete a sequência das chamadas. Reprovou 4 vezes:
  `_data` (devia vir logo abaixo de `getQuotes`), `_quoteFrom`, `_runAction` e
  `_fetchStoreServices` (devia vir depois de `_fetchSlots`, porque em `setStore` ela é
  chamada depois). Palavras dele: *"declarar os métodos sempre o mais próximo possível de
  onde são utilizados"*. O arquivo tem que se ler de cima para baixo na ordem de execução.
- **Identificador em inglês e camelCase, mesmo quando o valor é português.** Reprovou nas
  4 entities novas. O valor é contrato da nossa API e não muda; o nome da constante, sim:
  `_decisionApprove = 'aprovar'`, `_decisionRefuse = 'recusar'`, `_statusPending = 'pendente'`,
  `_statusScheduled = 'agendado'`, `_statusInProgress = 'em_andamento'`,
  `_statusDone = 'concluido'`, `_statusDoneAlt = 'concluida'`, `_statusSent = 'enviado'`,
  `_statusApproved = 'aprovado'`, `_typeServiceOrder = 'os'`.
- **Comentário continua reprovando**, inclusive `///` que explica regra de negócio (a
  faixa de próxima revisão e o catálogo da loja levaram comentário cada um). E tem o passo
  extra: ao tocar um arquivo que já tinha comentário antigo, **aproveitar e apagar**
  (pediu isso no `oficina_store_repository.dart`, num comentário que era deles).
- **Aparência de status é do model, não do card.** `_statusPill` montava label, background
  e foreground dentro do widget. O certo é a entity expor isso
  (`appointment.statusLabel(l10n)`, `statusBackground`, `statusForeground`), com o `l10n`
  entrando como parâmetro do método de label. O widget só pinta. É o mesmo princípio do
  `Store.isUnknown` do review anterior, agora valendo para cor e texto.
- **Layout repetido vira átomo.** O `_statusPill` estava quase idêntico em
  `service_appointment_card` e `service_quote_card`: extrair um componente átomo em
  `presentation/components/`. Vale para qualquer bloco de layout que apareça duas vezes.
- **Variável local que só embrulha um getter é ruído:** `final bool done = item.isDone;`
  reprovou, usar `item.isDone` direto.
- **`runBusyFuture` coordena o busy, não a mão.** Nada de `setBusy(true) ... setBusy(false)`
  em volta do usecase: chamar o usecase dentro de `runBusyFuture`, que o ViewModel já
  coordena o estado. Em `FutureViewModel`, o `futureToRun` também deve rodar a carga
  dentro de `runBusyFuture`.
- **Futures independentes rodam em paralelo.** Dois `await` em sequência na abertura da
  tela (`_fetchServiceTypes` e `_fetchNextRevision`) viraram comentário de latência.
  Se um não depende do outro, `Future.wait`.
- **Page não decide, só interage.** `_approve`/`_refuse` na page validavam itens do
  orçamento, checavam sessão e conduziam o fluxo. O certo: `viewModel.approve()` concentra
  validação, sessão e ordem das etapas; quando precisa da assinatura, o **ViewModel emite
  um evento** e a page apenas abre o `SignatureDialog` e devolve o `Uint8List` para um
  segundo método do VM (ex.: `confirmApproval(signature)`). Page = abrir diálogo, navegar,
  mostrar. Nada além disso.

### Merge com a `main` deles: o que o release 1.7.0 mudou (agosto/2026)

Eles mexem na estrutura sem avisar, então **merge da `main` deles é trabalho de leitura,
não de aceitar tudo**. O 1.7.0 trouxe quatro mudanças que quebram a nossa branch:

1. **`pages/schedule_service` virou subpastas:** `details/`, `calendar/`, `store/`,
   `summary/`. O `schedule_service_progress_divider.dart` ficou na raiz. Todo import nosso
   do módulo teve que ser reapontado, inclusive o `schedule_service_store_skeleton.dart`
   que as nossas listas novas usam como loading.
2. **Esses arquivos foram convertidos de 4 espaços para tab.** O `store_card` e o
   `store_page` eram os dois espaço-indentados do módulo; agora seguem o resto.
3. **Navegação do resumo virou objeto:** `pushScheduleServiceSummary(ScheduleServiceSummaryArgs(...))`
   em vez de 10 parâmetros nomeados. O model vive em `presentation/models/`.
4. **`ScheduleServiceSummaryContactOption.icon` passou de `IconData` para `Widget`**, e o
   `toast_extension.dart` virou `extensions/context_extensions.dart` mais
   `models/config/toast_config.dart`.

**⚠️ `git merge-tree` mente quando há rename.** Ele reportou zero conflito nas duas
branches e o merge real deu 14. Rename + modificação nos dois lados é o caso que ele não
enxerga. Só vale trial merge de verdade, e em worktree separado para não travar o que
estiver em andamento:

```bash
git worktree add /c/src/aride-merge feature/nossa-branch   # caminho CURTO
cd /c/src/aride-merge && git merge origin/main
```

**Método que funcionou** para arquivo que eles moveram e nós reescrevemos: comparar o
**ancestral no caminho antigo** com a **versão deles no caminho novo** para separar o que
foi só reformatação do que foi mudança real:

```bash
BASE=$(git merge-base HEAD origin/main)
diff <(git show $BASE:lib/.../antigo.dart) <(git show origin/main:lib/.../novo/antigo.dart)
```

Se só mudou formatação, `git checkout --ours` no arquivo e reapontar os imports. Se mudou
API (o caso do `Widget icon`), partir do nosso conteúdo e **reaplicar a mudança deles à
mão**. Nunca o contrário: aceitar a versão deles apaga o nosso trabalho silenciosamente.

Depois do merge, o `analyze` local acusa erro no módulo **tracking** deles: o release
adicionou `flutter_map` e `latlong2`, que não existem no `package_config.json` local. É
ambiente, não merge. Conferir agrupando erro por arquivo antes de sair consertando:

```bash
flutter analyze --no-pub lib/ | grep -E " error | warning "   | sed -E 's/.* - (lib[^ ]*\.dart):.*//' | sort | uniq -c | sort -rn
```

### Checklist antes de abrir PR (as duas rodadas juntas)
1. Nenhum comentário no diff, e os comentários antigos dos arquivos tocados foram apagados.
2. Todo identificador em inglês camelCase, mesmo com valor em português.
3. Métodos privados na ordem em que são chamados, helper colado no chamador.
4. Uma classe por arquivo.
5. Regra de negócio e apresentação de estado (label, cor, ícone, predicado) na entity, não no widget.
6. Layout repetido extraído como componente; `Column` grande quebrada em métodos privados.
7. ViewModel: sem valor mutável no construtor, sem `setBusy` manual, estado derivado em getter, futures independentes em `Future.wait`.
8. Page sem regra: só chama método do VM, abre diálogo e navega.
9. Sem variável intermediária inútil (nem em `fromJson`, nem antes de `return Left(...)`, nem embrulhando getter).
10. Design system: `AppColors`, `TextStyles`, `SpacerWidths/SpacerHeights`, `Main*` widgets. Formatador em `lib/utils/` (procurar antes de criar).
11. `flutter analyze --no-pub <pastas tocadas>` limpo e `git checkout origin/main -- pubspec.lock` antes do push.
