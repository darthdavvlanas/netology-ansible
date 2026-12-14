# Ansible Playbook для установки ClickHouse и Vector

Этот репозиторий содержит Ansible playbook, предназначенный для автоматической установки и настройки **ClickHouse** (в качестве сервера баз данных) и **Vector** (в качестве агента для сбора и отправки логов).

Playbook состоит из двух отдельных "плеев" (plays):
1.  **Install Clickhouse**: Устанавливает ClickHouse Server и Client, создает базу данных `logs` и настраивает сервер на прослушивание всех интерфейсов.
2.  **Install Vector**: Скачивает, распаковывает и настраивает Vector из бинарного архива, создает systemd-сервис и запускает его. Vector настраивается на отправку системных логов в базу данных `logs` на сервере ClickHouse.

## Требования

*   **Ansible** версии 2.9 или выше.
*   Целевые хосты должны работать на ОС семейства **RHEL/CentOS/Fedora** (используется пакетный менеджер `dnf`).
*   Наличие SSH-доступа к целевым хостам с правами `sudo` (используется `become: true`).

## Структура проекта
```
.
├── ansible.cfg # Конфигурация Ansible (инвентарь, отключение проверки ключей)
├── group_vars/
│ ├── clickhouse/
│ │ └── vars.yml # Переменные для ClickHouse (версия, список пакетов)
│ └── vector/
│ └── vars.yml # Переменные для Vector (версия, имена директорий)
├── inventory/
│ └── prod.yml # Инвентарь с хостами clickhouse-01 и vector-01
├── template/
│ └── vector.j2 # Шаблон конфигурации Vector (vector.yaml)
├── site.yml # Основной playbook
└── README.md
```

## Настройка

Перед запуском убедитесь, что в файле `inventory/prod.yml` указаны правильные IP-адреса или DNS-имена ваших хостов:

```yaml
clickhouse:
  hosts:
    clickhouse-01:
      ansible_host: 10.65.6.201  # <-- Замените на ваш IP
vector:
  hosts:
    vector-01:
      ansible_host: 10.65.6.202  # <-- Замените на ваш IP
```

## Параметры (Переменные)

Playbook использует переменные, определенные в директориях `group_vars`. Вы можете переопределить их при запуске с помощью `--extra-vars` или отредактировав файлы.

### Переменные ClickHouse (`group_vars/clickhouse/vars.yml`)

| Переменная | Значение по умолчанию | Описание |
| :--- | :--- | :--- |
| `clickhouse_version` | `"22.3.3.44"` | Версия устанавливаемых пакетов ClickHouse. |
| `clickhouse_packages` | `["clickhouse-client", "clickhouse-server", "clickhouse-common-static"]` | Список пакетов для загрузки и установки. |

### Переменные Vector (`group_vars/vector/vars.yml`)

| Переменная | Значение по умолчанию | Описание |
| :--- | :--- | :--- |
| `vector_version` | `"0.63.0"` | Версия Vector для скачивания. |
| `vector_archive_name` | `"vector-{{ vector_version }}-x86_64-unknown-linux-gnu"` | Имя скачиваемого архива (без расширения `.tar.gz`). |
| `vector_extract_dir` | `"/opt"` | Директория, в которую распаковывается архив. |
| `vector_install_dir` | `"{{ vector_extract_dir }}/vector-x86_64-unknown-linux-gnu"` | Путь к распакованной директории Vector (используется для поиска бинарника). |

## Теги

На данный момент playbook не использует теги для выборочного запуска задач. Все задачи выполняются последовательно.

## Запуск Playbook

Для запуска playbook на всех хостах из инвентаря выполните:

```
ansible-playbook site.yml
```
Для запуска на конкретном узле:
```
ansible-playbook site.yml -l
```

## Проверка результата

После успешного выполнения playbook:

1.  **ClickHouse**: Сервер будет слушать порт `8123` на всех интерфейсах (`0.0.0.0:8123`). База данных `logs` будет создана.
2.  **Vector**: Сервис `vector` будет запущен и активен. Он будет собирать логи из `/var/log/messages` и `/var/log/syslog` и отправлять их в ClickHouse.

### Проверка ClickHouse (на хосте `clickhouse-01`)

Убедитесь, что сервис ClickHouse запущен и слушает порт `8123` на всех интерфейсах:

```
systemctl status clickhouse-server
ss -tlnp | grep 8123
```


### Проверка Vector (на хосте `vector-01`)

Вы можете проверить статус сервиса Vector на хосте `vector-01`:

```
systemctl status vector
```