# Ansible Playbook: ClickHouse + Vector + LightHouse

Playbook для автоматической установки и настройки стека мониторинга и анализа логов:
- **ClickHouse** — сервер базы данных для хранения логов.
- **Vector** — агент сбора и отправки логов в ClickHouse.
- **LightHouse** — веб-интерфейс для работы с ClickHouse.

Playbook состоит из трёх отдельных плеев (plays), каждый из которых настраивает один компонент на своей группе хостов.

## Требования

- **Ansible** 2.9+
- Целевые хосты на ОС семейства **RHEL/CentOS/Fedora** (используется `dnf`).
- Наличие SSH-доступа и прав `sudo` (используется `become: true`).
- Доступ в интернет с целевых хостов (для скачивания пакетов и архивов) либо наличие локальных зеркал.

## Структура проекта

```
.
├── ansible.cfg
├── group_vars/
│ ├── clickhouse/
│ │ └── vars.yml
│ ├── lighthouse/
│ │ └── vars.yml
│ └── vector/
│ └── vars.yml
├── inventory/
│ └── prod.yml
├── site.yml
├── template/
│ ├── nginx.j2
│ └── vector.j2
└── README.md
```


## Настройка инвентаря

Файл `inventory/prod.yml`:

```yaml
clickhouse:
  hosts:
    clickhouse-01:
      ansible_connection: ssh
      ansible_host: 10.65.6.201
vector:
  hosts:
    vector-01:
      ansible_connection: ssh
      ansible_host: 10.65.6.202
lighthouse:
  hosts:
    lighthouse-01:
      ansible_connection: ssh
      ansible_host: 10.65.6.203
```

## Параметры (Переменные)

Playbook использует переменные, определённые в директориях `group_vars`. Вы можете переопределить их при запуске с помощью `--extra-vars` или отредактировав файлы.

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
| `vector_install_dir` | `"{{ vector_extract_dir }}/vector-x86_64-unknown-linux-gnu"` | Путь к распакованной директории Vector. |

### Переменные LightHouse (`group_vars/lighthouse/vars.yml`)

| Переменная | Значение по умолчанию | Описание |
| :--- | :--- | :--- |
| `lighthouse_inst_dir` | `"/var/www/lighthouse"` | Директория, в которую распаковывается LightHouse. |

## Теги

На данный момент playbook не использует теги для выборочного запуска задач. Все задачи выполняются последовательно.

Запуск Playbook
Для запуска playbook на всех хостах из инвентаря выполните:

```
ansible-playbook site.yml
```
Если вы хотите запустить playbook только для конкретной группы хостов, используйте флаг --limit:

```
ansible-playbook site.yml --limit clickhouse
ansible-playbook site.yml --limit vector
ansible-playbook site.yml --limit lighthouse
```
Для запуска с повышением привилегий (если вы подключаетесь не под root):

```
ansible-playbook site.yml --become
```
## Проверка результата
После успешного выполнения playbook:

**ClickHouse:** Сервер будет слушать порт 8123 на всех интерфейсах (0.0.0.0:8123). База данных logs будет создана.

**Vector:** Сервис vector будет запущен и активен. Он будет собирать логи из /var/log/messages и /var/log/syslog и отправлять их в ClickHouse.

**LightHouse:** Веб-интерфейс будет доступен по адресу http://<IP-lighthouse-01>/index.html (порт 80).

### Проверка ClickHouse (на хосте clickhouse-01)
Убедитесь, что сервис ClickHouse запущен и слушает порт 8123 на всех интерфейсах:

```
systemctl status clickhouse-server
ss -tlnp | grep 8123
```
(Ожидаемый результат: LISTEN 0 4096 0.0.0.0:8123 или *:8123)

#### Проверьте, что база данных logs создана:

```
clickhouse-client -q "SHOW DATABASES;"
```
#### Проверьте, что данные от Vector начали поступать в таблицу system_logs:

```
clickhouse-client -q "SELECT * FROM logs.system_logs LIMIT 10;"
```
### Проверка Vector (на хосте vector-01)
Убедитесь, что сервис Vector запущен и активен:

```
systemctl status vector
```
#### Посмотрите логи самого Vector на предмет ошибок (если данные не доходят до ClickHouse):

```
journalctl -u vector -xe --no-pager -n 50
```
### Проверка LightHouse (на хосте lighthouse-01)
Убедитесь, что сервис Nginx запущен:

```
systemctl status nginx
```
Проверьте, что файлы LightHouse лежат по нужному пути и доступны:
```
ls -la /var/www/lighthouse/lighthouse-master/index.html
```
Откройте в браузере:

text
http://<IP-lighthouse-01>/index.html (порт 80)
Вы должны увидеть интерфейс LightHouse. Для подключения к ClickHouse укажите в адресной строке браузера:

text
http://10.65.6.203/?host=10.65.6.201&port=8123

