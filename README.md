# 🏆 PiramidGame IFPR-Pgua — Ranking de Popularidade dos Alunos

Aplicativo Flutter desenvolvido para a disciplina de **Dispositivos Móveis** do
**IFPR – Campus Paranaguá**. Permite cadastrar alunos e avaliá-los em 15
critérios descontraídos de popularidade e convivência, gerando um ranking
geral do campus com base na pontuação **Nível Lenda**.

> Todos os dados são armazenados **localmente no dispositivo** (SharedPreferences).
> Não há backend, servidor ou internet envolvidos.

---

## 📱 Sobre o app

Cada aluno cadastrado recebe uma nota de **1 a 5 estrelas** em 15 critérios
(Resenha, Aura, Carisma, Drip Escolar, Caos Controlado, entre outros). A soma
das 15 notas forma o **Nível Lenda** do aluno — uma pontuação de **15 a 75
pontos** — usada para ordenar o ranking geral, do mais popular ao menos
popular.

## ✨ Funcionalidades

- ✅ Cadastrar aluno (nome, apelido, curso, turma/ano, data de nascimento e
  notas dos 15 critérios de popularidade)
- ✅ Listar alunos cadastrados
- ✅ Visualizar detalhes completos de um aluno (todas as notas + Nível Lenda)
- ✅ Editar aluno existente
- ✅ Remover aluno (com confirmação antes da exclusão)
- ✅ Exibir ranking geral, ordenado automaticamente por Nível Lenda
  (com destaque visual — pódio — para os 3 primeiros colocados)
- ✅ Alternar entre tema claro e tema escuro em tempo de execução
- ✅ Persistência local dos dados (sobrevive ao fechar o app)
- ✅ Seed automático de alunos de exemplo na primeira execução, para
  facilitar a demonstração

## 💬 Feedback de cadastro/edição

Ao salvar o formulário, a tela aguarda o `Result` retornado pelo comando
(`SaveStudentCommand`/`UpdateStudentCommand`, via a facade) e reage de forma
diferente para sucesso e erro:

- ✅ **Sucesso** → uma `SnackBar` verde ("Aluno cadastrado/atualizado com
  sucesso!") é exibida e a tela do formulário é fechada, voltando para a
  lista.
- ❌ **Erro** → uma `SnackBar` vermelha exibe a mensagem do `Failure`
  retornado pela camada de domínio, e a tela **permanece aberta** para o
  usuário corrigir os dados.

```dart
final result = _isEditing
    ? await widget.viewModel.commands.editStudent(student)
    : await widget.viewModel.commands.addStudent(student);

result.fold(
  onSuccess: (_) { /* snackbar verde + fecha a tela */ },
  onFailure: (err) { /* snackbar vermelha + mantém a tela aberta */ },
);
```

Isso segue o mesmo padrão **Result** usado no resto do projeto: a UI nunca
recebe uma exception "solta" — ela sempre recebe um `Success` ou um `Error`
explícito e decide o que mostrar com base nisso.

## 🧩 Critérios de popularidade

| # | Critério | O que avalia |
|---|---|---|
| 1 | Resenha | O quanto o aluno anima a turma e puxa conversa |
| 2 | Presença VIP | O quanto o aluno é lembrado/reconhecido pelos colegas |
| 3 | Aura | Energia geral, presença e impacto no ambiente |
| 4 | Modo Parceiro | Ajuda os colegas e colabora nas atividades |
| 5 | Carisma | Facilidade para socializar e criar boas relações |
| 6 | Humor | Bom humor, brincadeiras e momentos divertidos |
| 7 | Energia de Grupo | Participação em trabalhos, jogos e dinâmicas |
| 8 | Criatividade | Ideias diferentes e soluções inesperadas |
| 9 | Modo Atleta | Aptidão esportiva e espírito competitivo saudável |
| 10 | Talentos de Palco | Música, canto, dança ou apresentações |
| 11 | Drip Escolar | Estilo pessoal: roupas, cabelo, acessórios |
| 12 | Coração de Dorama | Carisma afetivo e gentileza |
| 13 | Queridinho dos Professores | Boa relação com os professores |
| 14 | Cérebro Turbo | Desempenho e facilidade nos estudos |
| 15 | Caos Controlado | Zoeira dentro dos limites do respeito |

**Pontuação:** 15 critérios × 1 a 5 estrelas → **Nível Lenda entre 15 e 75 pontos**.

### 🔒 Trava do critério mínimo/máximo de estrelas

O enunciado exige que **"cada critério deve possuir nota entre 1 e 5
estrelas"**. Essa regra é garantida em **duas camadas diferentes**, de
propósito — uma trava só na UI pode ser burlada se algum dia outra tela ou
integração futura criar um `Student` sem passar pelo formulário; por isso a
regra também é reforçada na entidade de domínio.

**1) Trava na UI (`StarRatingWidget`)**

O widget desenha **exatamente 5 ícones de estrela**, e cada um tem um valor
fixo de `index + 1`:

```dart
children: List.generate(5, (index) {
  final starValue = index + 1; // 1, 2, 3, 4, 5 — nunca 0
  return GestureDetector(
    onTap: onChanged != null ? () => onChanged!(starValue) : null,
    ...
  );
}),
```

Como só existem 5 ícones tocáveis e o primeiro deles já vale `1`, **não
existe nenhum "tap target" que produza `0`**. Ou seja: a trava aqui não é
uma validação que barra um valor errado — é o próprio desenho da tela que
torna fisicamente impossível escolher menos de 1 estrela. Some-se a isso o
valor inicial de cada critério no formulário (`int _resenha = 1;`, etc.), e
o usuário nunca consegue, pela interface, deixar um critério em branco ou
zerado.

**2) Trava no domínio (`Student`, camada de entidade)**

A trava de UI protege a tela de cadastro, mas não protege o app inteiro —
qualquer código futuro (um outro formulário, uma importação de dados, um
teste) poderia tentar criar um `Student` fora da faixa permitida. Por isso a
regra de negócio também foi movida para dentro da própria entidade, usando
`assert` no construtor:

```dart
const Student({
  required this.id,
  // ...
  required this.resenha,
  // ... os outros 14 critérios
}) : assert(resenha >= 1 && resenha <= 5,
          'Resenha deve estar entre 1 e 5 estrelas'),
     assert(presencaVip >= 1 && presencaVip <= 5,
          'Presença VIP deve estar entre 1 e 5 estrelas'),
     // ... um assert igual para cada um dos 15 critérios
     assert(caosControlado >= 1 && caosControlado <= 5,
          'Caos Controlado deve estar entre 1 e 5 estrelas');
```

Assim, **qualquer tentativa** de instanciar um `Student` com um critério
fora de `1..5` — venha ela da UI, de um teste ou de qualquer outra camada —
quebra imediatamente em tempo de desenvolvimento/teste, com uma mensagem
clara indicando qual critério violou a regra. Como o `copyWith()` também
delega para esse mesmo construtor, a trava vale tanto para cadastro quanto
para edição.

> **Nota:** `assert` do Dart só é avaliado em modo debug/profile (é removido
> do build de release por performance). Ele funciona perfeitamente como
> uma "trava" durante o desenvolvimento e os testes — que é justamente
> quando um erro desse tipo (um `Student` inválido sendo montado em algum
> canto do código) precisa ser pego. Como a trava de UI já impede o usuário
> final de chegar nesse estado em produção, as duas camadas juntas cobrem
> tanto quem usa o app quanto quem desenvolve/mantém o código.

## 🏫 Cursos disponíveis

`INFO` · `MEC` · `MAMB` · `PROD` · `TADS` · `TGA`

A turma/ano é selecionada em uma lista de **1998 a 2026**.

---

## 🏗️ Arquitetura

O projeto segue **Arquitetura Limpa (Clean Architecture)** com o padrão
**MVVM**, organizada em camadas, cada uma dependendo apenas da camada
imediatamente abaixo:

```
services → repositories → use cases → facade de use cases → viewmodel → UI
```

```
lib/
├── core/                       # Infraestrutura e padrões transversais
│   ├── di/                     # Injeção de dependência (auto_injector)
│   ├── failure/                 # Modelagem de erros
│   ├── messages/                 # Mensagens de UI (snackbars, validação etc.)
│   ├── mock/                     # Dados de exemplo (seed)
│   ├── patterns/                  # Result, Command, IUseCase
│   ├── routes/                    # Rotas (go_router)
│   ├── theme/                     # Tema visual + ThemeController (viewmodel)
│   └── typedefs/                  # Aliases de tipos (Result<Student, Failure> etc.)
│
├── data/
│   ├── services/                   # Acesso direto ao SharedPreferences
│   └── repositories/                # Intermedeiam services ↔ use cases
│
├── domain/
│   ├── models/                       # Entidade Student + mapper
│   ├── usecases/                      # Regras de negócio (uma por operação)
│   └── facades/                       # Agrupam os use cases para a ViewModel
│
├── presentation/
│   ├── controllers/                    # ViewModels (estado reativo com Signals)
│   ├── commands/                        # Comandos disparados pela UI
│   ├── views/                            # Telas (Splash, Home, Form, Detail, Ranking, About)
│   └── widgets/                          # Componentes reutilizáveis (ex: Star Rating)
│
└── main.dart
```

### Por que cada camada existe

- **Services** — só sabem ler/escrever no `SharedPreferences`. Não conhecem
  regra de negócio nenhuma.
- **Repositories** — escondem o service da camada de domínio. Se um dia o
  armazenamento mudar (ex: para um banco local), só o repository muda.
- **Use Cases** — uma classe por regra de negócio (cadastrar, editar,
  remover, listar, calcular ranking, alternar tema...). Cada um depende só
  do repository, nunca do service diretamente.
- **Facade** — agrupa os use cases relacionados (`IStudentFacadeUseCases`,
  `IThemeFacadeUseCases`) para que a ViewModel não precise conhecer cada
  use case individualmente.
- **ViewModel** — mantém o estado da tela em `Signal`s reativos e expõe
  `Command`s para a UI disparar ações (cadastrar, salvar, remover...).
- **UI** — só conversa com a ViewModel. Nunca acessa
  SharedPreferences/repository/service diretamente.

Essa cadeia é aplicada **tanto para os alunos quanto para o tema** —
inclusive o tema tem seu próprio repository (`ThemeRepositoryImpl`) e
facade (`ThemeFacadeUseCasesImpl`), garantindo que nenhuma camada seja
pulada.

### Padrões utilizados

| Padrão | Onde | Por quê |
|---|---|---|
| **MVVM** | `presentation/controllers` | Separa estado/lógica de tela da UI |
| **Command** | `core/patterns/command.dart` | Encapsula ações disparadas pela tela, com estado reativo (`isExecuting`, `hasError`) |
| **Result** | `core/patterns/result.dart` | Encapsula sucesso (`Success`) ou erro (`Error`) entre as camadas, sem exceptions "soltas" |
| **Facade** | `domain/facades` | Simplifica o acesso da ViewModel aos use cases |
| **Repository** | `data/repositories` | Isola a origem dos dados do restante do app |
| **Injeção de Dependência** | `core/di` (`auto_injector`) | Monta o grafo de dependências uma única vez, em `setupInjection()` |

---

## 🛠️ Tecnologias e pacotes

| Pacote | Uso |
|---|---|
| [`go_router`](https://pub.dev/packages/go_router) | Navegação entre telas |
| [`signals_flutter`](https://pub.dev/packages/signals_flutter) | Estado reativo (ViewModels e Commands) |
| [`shared_preferences`](https://pub.dev/packages/shared_preferences) | Persistência local (dados em JSON) |
| [`auto_injector`](https://pub.dev/packages/auto_injector) | Injeção de dependência |
| [`equatable`](https://pub.dev/packages/equatable) | Comparação de valor para as entidades |
| [`google_fonts`](https://pub.dev/packages/google_fonts) | Tipografia customizada |
| [`intl`](https://pub.dev/packages/intl) | Formatação de datas |
| [`uuid`](https://pub.dev/packages/uuid) | Geração de IDs únicos para os alunos |

## 🗺️ Telas do app

| Rota | Tela | Descrição |
|---|---|---|
| `/` | Splash | Tela inicial, exibida ao abrir o app |
| `/home` | Home | Lista de alunos cadastrados + acesso ao ranking |
| `/student/form` | Cadastro/Edição | Formulário com dados básicos e os 15 critérios |
| `/student/detail` | Detalhes | Notas completas e Nível Lenda do aluno |
| `/ranking` | Ranking | Pódio + lista ordenada por Nível Lenda |
| `/about` | Sobre o App | Objetivo do app, explicação dos critérios e do cálculo |

## 💾 Armazenamento dos dados

Os dados são convertidos para **JSON** e salvos no `SharedPreferences`:

```
Lista de alunos  →  JSON  →  SharedPreferences
SharedPreferences  →  JSON  →  Lista de alunos   (ao abrir o app)
```

Na primeira execução, caso não haja nenhum dado salvo, o app insere
automaticamente alguns alunos de exemplo (`core/mock/mock_students.dart`)
para facilitar testes e demonstrações.

---

## ▶️ Como rodar o projeto

Pré-requisitos: [Flutter SDK](https://docs.flutter.dev/get-started/install)
instalado (Dart `>=3.0.0 <4.0.0`).

```bash
# 1. Instalar as dependências
flutter pub get

# 2. Rodar o app (emulador, dispositivo físico ou Chrome)
flutter run
```

Para gerar um build de release:

```bash
flutter build apk        # Android
flutter build ios        # iOS (necessário macOS + Xcode)
flutter build web        # Web
```

## 🧪 Testes

```bash
flutter test
```

---

## 🎭 Contexto

Este projeto nasceu de uma proposta descontraída da turma de TADS do IFPR –
Campus Paranaguá: transformar a "fofoca institucional" do campus em um
aplicativo Flutter simples, divertido e didático — um jeito bem-humorado de
praticar Arquitetura Limpa, MVVM, Result, Command e injeção de dependência
na prática.

## 📄 Licença

Projeto acadêmico desenvolvido para fins didáticos na disciplina de
Dispositivos Móveis — IFPR Campus Paranaguá.
