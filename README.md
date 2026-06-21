# Planeja aí

> Organize suas tarefas por data, com login seguro e sincronização na nuvem.

Aplicativo Flutter para quem quer planejar o dia a dia de forma simples: escolha uma data no calendário, veja o que precisa fazer e marque as tarefas como concluídas.

---

## Funcionalidades

- **Autenticação** — login e cadastro com e-mail e senha
- **Calendário** — navegue pelos meses e selecione o dia desejado
- **Tarefas do dia** — visualize, crie, edite e conclua tarefas por data
- **Sincronização** — dados salvos no Firebase e disponíveis em tempo real
- **Tema escuro** — interface com gradientes roxos e tipografia Google Fonts

---

## Tecnologias

| Camada | Stack |
|--------|-------|
| App | Flutter · Dart 3.12+ |
| Backend | Firebase Auth · Cloud Firestore |
| UI | Material Design · Google Fonts |

---

## Estrutura do projeto

```
lib/
├── main.dart              # Entrada do app
├── models/                # Modelos de dados (Task)
├── screens/               # Telas (login, calendário, tarefas)
├── services/              # Auth, Firebase e gerenciamento de tarefas
├── theme/                 # Cores e tema visual
├── utils/                 # Utilitários e mensagens de erro
└── widgets/               # Componentes reutilizáveis
```

---

## Pré-requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.12 ou superior
- Conta no [Firebase](https://firebase.google.com/) com Auth e Firestore habilitados
- [FlutterFire CLI](https://firebase.flutter.dev/docs/cli/) configurado no projeto

---

## Como rodar

```bash
# 1. Clone o repositório
git clone <url-do-repositorio>
cd planeja_ai

# 2. Gere as pastas de plataforma (não versionadas no Git)
flutter create .

# 3. Instale as dependências
flutter pub get

# 4. Configure o Firebase (se ainda não estiver configurado)
flutterfire configure

# 5. Execute o app
flutter run
```

---
