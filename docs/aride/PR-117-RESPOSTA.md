# Resposta ao review do PR #117

## Comentário geral (colar como comentário do PR)

Obrigado pelo review, João. Foi cirúrgico. Os 42 pontos estão endereçados em 3 commits
(`e62dfe8`, `d009e8e`, `ac554fc`), já na branch.

**Comentários removidos.** Todos os `///` de classe e `//` de trecho saíram: models de
histórico e OS, interface do repositório, `StoreBanner`, `StoreMonogram`, `DashedDivider`,
`MarketplaceStyles` e a extension de ícone.

**Uma classe por arquivo.** `ServiceOrderItem` e `ServiceOrderChecklistItem` saíram do
`service_order_details.dart`; `StoreMonogram` saiu do `store_banner.dart`. Apliquei a mesma
régua em dois pontos que você não marcou, para ficar coerente: `GetServiceOrderDetailsParams`
foi para `get_service_order_details_params.dart` (padrão dos outros usecases) e
`MarketplaceStripes` virou `presentation/components/marketplace_stripes.dart`.

**Lógica fora do layout**
- `store.type != StoreType.unknown` virou `Store.isUnknown`.
- Ícone do tipo de serviço virou `ServiceType.getIcon()`. A extension em
  `presentation/extensions` foi deletada.
- `_isChecklistOk` da tela de OS virou `ServiceOrderChecklistItem.isOk`. Com isso a variável
  `ok` que você pediu para renomear deixou de existir.
- `canBook` virou getter do `ScheduleServiceCalendarViewModel`.
- `_bookingBar` agora recebe `(l10n, storeLabel, scheduleLabel, onBook)`: rótulos prontos e
  `VoidCallback?` onde `null` já significa desabilitado. Não toca mais no ViewModel.
- Monograma duplicado virou `String.toMonogram()` no `string_extension.dart`, com o `'?'` em
  `StringConstants`.

**Models.** Constantes de tipo privadas, strings agrupadas numa declaração, e `fromJson` sem
variável intermediária: a complexidade foi para `static` privados (`_items`, `_checklist`,
`_vehicleLabel`).

**Usecases.** `return Left(ErrorHandler.handle(error));`, sem a variável `failure`.

**ViewModel de detalhe da OS.** `serviceOrderId` saiu do construtor. Virou `BaseViewModel`
com `Future<void> getOrderDetails(String serviceOrderId)`, chamado no
`onViewModelReady: (model) => model.getOrderDetails(widget.serviceOrderId)`.

**Formatação.** Aqui seu comentário rendeu mais do que pedia: o `CurrencyUtils.toCurrency`
já existia no projeto, então as duas telas passaram a usá-lo em vez de `NumberFormat`. Para
data criei `DateFormatUtils.toDateBr` em `lib/utils/` (não usei o nome `DateUtils` porque
colide com o do Material), consumindo `StringConstants.dateFormatBr`.

**Design system.** Cores (`ink`, `graphite`, `yellowTint`, `greenTint` e a cor da sombra)
foram para `AppColors`; a tipografia foi para `TextStyles`. `MarketplaceStyles` ficou só com
raio, gradiente e sombra, com os `double` agrupados. Espaçamento: varri os arquivos do PR e
troquei 20 `SizedBox` por `SpacerWidths`/`SpacerHeights` (`h2` entrou no catálogo). Também
tirei o último `SizedBox` nosso, no `DashedDivider`, que agora desenha via
`CustomPaint(size: Size(double.infinity, 1))`.

**Tela de resumo.** A `Column` grande foi quebrada em `_summaryContent`, `_receiptCard`,
`_phoneField`, `_contactOptions` e `_cancelButton`.

### Quatro decisões que tomei e valem seu OK

1. **Getter em vez de método** onde você escreveu `store.isUnknown()` e "função" para o
   `canBook`: usei `bool get isUnknown` e `bool get canBook`, seguindo o padrão do projeto
   (`Store.searchableText`, `ServiceType.isOther`, `StoreTypeX.value`). Se preferir método,
   é um rename.
2. **Constantes sem uso eu removi em vez de privar** (`typeAppointment`, `typePart`):
   privadas e não referenciadas viram `unused_element` no analyzer. As que alimentam getter
   de negócio (`_typeServiceOrder`, `_typeService`) ficaram privadas como você pediu.
3. **`MarketplaceStyles.cardTitle` virou `TextStyles.cardHeading`**: `TextStyles.cardTitle`
   já existe (deprecated, com parâmetro posicional), então não dava para reaproveitar o nome.
   E o nosso `meta()` era idêntico ao `bodySmall()`. Em vez de duplicar a fonte, ele delega:
   `bodySmall(color: color ?? AppColors.textSecondary)`.
4. **O checklist foi para o model, não para uma extension de `String`.** Você sugeriu
   "extension/utils", e eu segui o mesmo direcionamento que você deu no `store.isUnknown`:
   predicado de negócio no model. Se quiser extension, mudo.

### Uma mudança fora dos comentários

O `pubspec.lock` estava com 18 linhas de downgrade (`dart >=3.10` para `>=3.9`,
`flutter >=3.38` para `>=3.35`, e o `dropdown_search` do #116 saindo do lock). Foi o Flutter
local (3.35.4) contra o 3.41.7 da pipeline. Revertido para o da `main`. O `pubspec.yaml` não
muda neste PR, então o lock também não deveria.

Por fim: fui ler o `analysis_options.yaml` depois do seu comentário sobre o lint. O
`use-design-system-item` e as métricas do `dart_code_linter` pegariam boa parte desses 42
apontamentos, então passei a tratá-lo como parte do checklist antes de abrir PR. Obrigado
pelo tempo no review.

---

## Respostas curtas por thread (opcional, para ir resolvendo)

| Thread | Resposta |
|---|---|
| Remover comentário (todos) | Removido. |
| Constantes privadas | Privadas. As que ninguém usava (`typeAppointment`, `typePart`) removi, porque privada e sem uso viraria `unused_element`. |
| Variável `vehicle` desnecessária | `json['veiculo']` passa direto para o `_vehicleLabel`. |
| Agrupar strings / `Color` e `double` | Agrupados numa declaração. |
| Método privado para `items`/`checklist` | `_items` e `_checklist` como `static` privados; o construtor ficou plano. |
| Classe em arquivo próprio | `service_order_item.dart`, `service_order_checklist_item.dart`, `store_monogram.dart`, `marketplace_stripes.dart`. |
| Remover quebra de linha | Removida. |
| `ErrorHandler` direto no `Left` | `return Left(ErrorHandler.handle(error));`. |
| `store.isUnknown()` | Feito como `bool get isUnknown` (padrão de getter do projeto). Troco por método se preferir. |
| Nome `n` | `normalizedName` / `normalizedStatus`. |
| `serviceType.getIcon()` | Movido para `ServiceType.getIcon()`; extension deletada. |
| Extension de `String` para o monograma | `String.toMonogram()` no `string_extension.dart`. |
| `SizedBox` para `Spacer*` | 20 ocorrências trocadas nos arquivos do PR; `h2` adicionado ao catálogo. |
| Cores no `AppColors` | `ink`, `graphite`, `yellowTint`, `greenTint`, `shadowSoft` movidas. |
| Fontes no `TextStyles` | Movidas. `cardTitle` virou `cardHeading` (nome já ocupado por um deprecated) e `meta` delega em `bodySmall`. |
| `StatelessWidget` fora de `theme/` | `MarketplaceStripes` foi para `presentation/components/`. |
| `Column` muito grande | Quebrada em 5 métodos privados. |
| `DateFormat`/`NumberFormat` em utils | Moeda usa o `CurrencyUtils` que já existia; data virou `DateFormatUtils.toDateBr`. |
| `stripeHeight` desnecessária | Removida. |
| Extension/utils para `_isChecklistOk` | Virou `ServiceOrderChecklistItem.isOk`; a variável `ok` sumiu junto. |
| Melhorar nome da variável `ok` | Deixou de existir (`item.isOk` inline). |
| `serviceOrderId` no construtor do ViewModel | `BaseViewModel` + `getOrderDetails(id)` no `onViewModelReady`. |
| `canBook` no ViewModel | `bool get canBook` no `ScheduleServiceCalendarViewModel`. |
| `store`/`slot`/`date` prontos no widget | `_bookingBar(l10n, storeLabel, scheduleLabel, onBook)`, sem ViewModel dentro. |
