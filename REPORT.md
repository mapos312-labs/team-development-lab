# Управление Git-репозиторием и командная разработка

**Отчёт по заданиям 1–6** · GitHub — [mapos312](https://github.com/mapos312)

Цель работы — настроить совместную работу над программой на C и проверить, как защита основной ветки и ревью помогают находить ошибки до слияния.

| Моя роль | Проект | Что сделал |
|---|---|---|
| Владелец [mapos312-labs](https://github.com/mapos312-labs) и администратор | [Мой репозиторий](https://github.com/mapos312-labs/team-development-lab) | Настроил доступ и защиту, поставил задачу на `--help`, проверил и принял решение напарника |
| Разработчик с правом Write | [Репозиторий напарника](https://github.com/Ynchq-s-startup/team-development-lab) | Реализовал `--version`, добавил тест и исправил замечание |

## 1. Организация и проект

В организации на тарифе GitHub Free создал публичный репозиторий `team-development-lab`. Ветка по умолчанию — `main`. В [первом коммите](https://github.com/mapos312-labs/team-development-lab/commit/f415b5999bc35f56637a819e0866873021792efb) разместил Mission Control. Программа проверяет готовность миссии к запуску по уровню кислорода и температуре реактора.

В [README](README.md) описал назначение, сборку и тесты. В [.gitignore](.gitignore) исключил каталог сборки, объектные и временные файлы. После клонирования проверил проект из его корневого каталога.

```sh
make
make test
./build/mission-control 22 42
```

Шесть тестов телеметрии прошли с результатом `Result: 0 failure(s)`. Пример запуска вывел `oxygen=22% reactor=42C mission=GO`. При значениях `120 42` программа запретила старт и вернула код 1.

## 2. Доступ участников

Владелец организации управляет её участниками и командами. Администратор репозитория отвечает за настройки конкретного проекта. В своей организации я выполнял обе функции.

Установил базовый доступ **No permission**. Напарник `zxc-gule` принял приглашение с ролью **Member**. Выдал [команде developers](https://github.com/orgs/mapos312-labs/teams/developers/repositories) доступ **Write**. Проверил через GitHub API, что у разработчика нет дополнительных прав через другие команды или прямое назначение.

| Что проверил | Результат |
|---|---|
| Базовые права и членство напарника | `none`, `member`, `active` |
| Команды с доступом к проекту | `developers` с правом `push` |
| Прямые назначения | `[]` |
| Итоговая роль напарника | `write` |

Публичный проект может прочитать любой. Чтобы проверить запись, каждый из нас отправил временную ветку в проект другого участника. На GitHub сохранились [ветка напарника](https://github.com/mapos312-labs/team-development-lab/tree/test/access-check) и [моя ветка](https://github.com/Ynchq-s-startup/team-development-lab/tree/test/mapos312-access). В Ubuntu я получил такой результат.

```text
git push -u origin test/mapos312-access
 * [new branch]      test/mapos312-access -> test/mapos312-access
```

## 3. Защита основной ветки

В [настройках проекта](https://github.com/mapos312-labs/team-development-lab/settings/branches) включил классическую защиту `main`. Повторно проверил параметры через GitHub API.

| Правило | Значение |
|---|---|
| Обязательный PR и одобрение другого участника | `required_approving_review_count = 1` |
| Сброс одобрений при изменении кода | `dismiss_stale_reviews = true` |
| Все обсуждения должны быть завершены | `required_conversation_resolution = true` |
| Правила действуют на администратора | `enforce_admins = true` |
| Принудительная запись и удаление ветки | `allow_force_pushes = false`, `allow_deletions = false` |
| Линейная история | `required_linear_history = true` |
| Способ слияния | Squash включён, merge commit и rebase отключены |

Создал отдельный тестовый коммит в каждой роли. Ниже фрагменты вывода Git. В своём проекте я проверял права администратора с коммитом `2c52c2f`.

```text
git push origin test/admin-protection:main
remote: error: GH006: Protected branch update failed for refs/heads/main.
remote: - Changes must be made through a pull request.
 ! [remote rejected] test/admin-protection -> main (protected branch hook declined)
```

В проекте напарника проверял права разработчика с новым коммитом `e6c0547` в Ubuntu.

```text
git push origin test/mapos312-main-protection:main
remote: error: GH006: Protected branch update failed for refs/heads/main.
remote: - Changes must be made through a pull request.
 ! [remote rejected] test/mapos312-main-protection -> main (protected branch hook declined)
```

В обоих случаях сервер потребовал PR. Удалённая `main` осталась без изменений. Сохранил проверочные коммиты в отдельных локальных ветках и синхронизировал `main` с `origin/main`. [Напарник зафиксировал свои отказы](https://github.com/Ynchq-s-startup/team-development-lab/blob/59957cf4511a87e730b4ae67adba3c289dd205b1/REPORT.md) для коммитов `71a0eb4` в моём проекте и `768fe35` в своём.

## 4. Правила разработки и шаблон PR

Через [PR №1](https://github.com/mapos312-labs/team-development-lab/pull/1) добавил [CONTRIBUTING.md](CONTRIBUTING.md) и [шаблон PR](.github/pull_request_template.md). В правилах описал имена веток, разделение изменений на коммиты, тестирование, ревью и исправления. Шаблон содержит описание, связь с Issue, способ проверки и чек-лист. В [PR напарника](https://github.com/mapos312-labs/team-development-lab/pull/3) заполнены все четыре раздела.

Даже с правами администратора я должен был дождаться [одобрения напарника](https://github.com/mapos312-labs/team-development-lab/pull/1#pullrequestreview-6514830679). После него объединил документацию [одним коммитом](https://github.com/mapos312-labs/team-development-lab/commit/f4c40aabcf51666a849a2353d1df72ddd1ca39aa).

## 5. От задачи до Pull Request

В обоих проектах задачи получили метку `enhancement`, исполнителя и критерии приёмки.

| Проект | Задача и исполнитель | Ветка и результат |
|---|---|---|
| Мой | [Справка о программе](https://github.com/mapos312-labs/team-development-lab/issues/2) · zxc-gule | [feature/help](https://github.com/mapos312-labs/team-development-lab/pull/3/commits) · команда `--help` в `fbb317b`, тест в `8645368` |
| Напарника | [Вывод версии](https://github.com/Ynchq-s-startup/team-development-lab/issues/2) · mapos312 | [feature/version](https://github.com/Ynchq-s-startup/team-development-lab/pull/3/commits) · команда `--version` в `8ee2943`, тест в `193a5dc` |

В роли разработчика обновил `main` и создал от неё ветку `feature/version`. Команда `./build/mission-control --version` вывела `mission-control 1.0` и вернула 0. Отправил ветку и заполнил шаблон [PR №3](https://github.com/Ynchq-s-startup/team-development-lab/pull/3). Строка `Closes #2` связала PR с задачей в том же проекте.

До одобрения GitHub показывал следующие значения для моего PR. Слияние было заблокировано.

```text
reviewDecision = REVIEW_REQUIRED
mergeStateStatus = BLOCKED
```

## 6. Ревью, исправления и слияние

### В роли администратора

В Ubuntu проверил [реализацию справки](https://github.com/mapos312-labs/team-development-lab/pull/3/files). Программа показывала единицы измерения, но тест проверял только формат запуска и пример. Через [Request changes](https://github.com/mapos312-labs/team-development-lab/pull/3#pullrequestreview-6515215324) попросил добавить проверки процентов и градусов Цельсия.

Напарник [дополнил тест](https://github.com/mapos312-labs/team-development-lab/commit/2f3daff3d3a038d06bcb837d7c2cbcfe328c9cd2) в той же ветке, ответил и запросил повторное ревью. Повторно проверил изменения.

| Проверка | Результат |
|---|---|
| `make test` | Прошли 6 тестов телеметрии и 4 проверки справки |
| `--help` | Описание, аргументы, единицы измерения и пример, код 0 |
| `22 42` и `120 42` | GO с кодом 0 и NO-GO с кодом 1 |
| Один аргумент `22` | Подсказка по запуску и код 2 |

[Ответил](https://github.com/mapos312-labs/team-development-lab/pull/3#discussion_r5061294328), закрыл обсуждение, [одобрил изменения](https://github.com/mapos312-labs/team-development-lab/pull/3#pullrequestreview-6515367341) и выполнил Squash and merge. В `main` появился [коммит e29980c](https://github.com/mapos312-labs/team-development-lab/commit/e29980cf143e43d4846192a59483535b35c60720), задача закрылась.

### В роли разработчика

После [замечания напарника](https://github.com/Ynchq-s-startup/team-development-lab/pull/3#pullrequestreview-6515175629) добавил [проверку неверного аргумента](https://github.com/Ynchq-s-startup/team-development-lab/commit/03e197fb22b80c11b8a169ae70e36f657adbc23f) в ту же ветку. Команда `--vers` вернула ожидаемый код 2. Запустил `make test`, [ответил в обсуждении](https://github.com/Ynchq-s-startup/team-development-lab/pull/3#discussion_r5061159814) и запросил повторную проверку. Напарник одобрил PR и объединил его [одним коммитом](https://github.com/Ynchq-s-startup/team-development-lab/commit/7a6977b82f998eab28b164ca53ed71fcff191f7b). Задача закрылась.

## Выводы

Я убедился, что право Write позволяет отправить рабочую ветку, а защиту `main` GitHub проверяет отдельно. После отказа прямого push я продолжил работу через PR. Тот же порядок действовал и для администратора.

При ревью мы нашли два пробела в тестах. Справка могла потерять единицы измерения, а сокращённый аргумент мог ошибочно сработать как команда вывода версии. Мы добавили проверки в те же ветки, поэтому каждое замечание можно сопоставить с исправлением.

При обычном слиянии с merge-коммитом в истории видны коммиты ветки и отдельный коммит слияния. При Squash and merge три коммита каждой доработки превратились в один в соответствующей `main`. Подробности разработки сохранились в PR.
