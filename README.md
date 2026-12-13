# Mão Amiga

Aplicativo Flutter para aproximar voluntários e organizações. A versão de IHC inclui um feed de publicações, descoberta de organizações, eventos, notificações e perfis de usuário e ONG.

## Executar a interface

Use Flutter com Dart 3.11.4 ou superior. Na raiz do repositório, execute

```bash
cd frontend
flutter pub get
flutter run -d chrome
```

Escolha uma das duas contas de demonstração em `frontend/assets/data/credentials.json`. A interface usa dados locais, inclusive no login. As mudanças feitas durante a demonstração ficam na memória do aplicativo.

## Estrutura

| Caminho | Conteúdo |
| --- | --- |
| frontend/lib/features | Telas e controladores de cada funcionalidade |
| frontend/lib/core | Tema e componentes de interface |
| frontend/lib/shared | Modelos, serviços e ações de publicações |
| frontend/lib/signals | Estado compartilhado entre telas |
| backend | Implementação anterior da etapa de Engenharia de Software |

## Verificação

Execute `flutter analyze`, `flutter test` e `flutter build web` dentro de `frontend`. Os testes cobrem a tela de entrada e a autenticação de demonstração dos dois perfis.

A interface deriva do código do trabalho de IHC de [MarcoHenryz/ihc-trabalho](https://github.com/MarcoHenryz/ihc-trabalho/tree/main/mao-amiga).
