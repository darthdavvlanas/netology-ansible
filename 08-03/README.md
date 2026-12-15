# Задача 1
playbook дописан. Добавлен 3йи play для установки lighthouse. Не стал тратить грант на это в яндекс клауде, т.к у меня есть свой сервер PVE дома и развернуть на нем с помощью TF 3 ВМки для тестов - дело 2х минут.

# Задача 2
При создании playbook не использзовал только **apt** или **yum**, т.к решил воспользоваться более универсальным **package**.

# Задача 3
play качает из github архив с репозиторием, распаковывает его и устанавливает nginx. Генерация конфига для ngin происходит через j2 (для указания пути к index.htm берется переменная **lighthouse_inst_dir**).

# Задача 4 
Файл инвентори подготовлен.

# Задача 5
Очень извиняюсь, но на скриншот тупо не влезло.

```
╭─ fedorabook  davlanas  ~/git/education/ansible/netology-ansible/08-03/playbook                                                                                  1 ↵   main ?  79% 🔋  10:34:32 
╰─ ansible-playbook site.yml

PLAY [Install Clickhouse] ********************************************************************************************************************************************************************************

TASK [Gathering Facts] ***********************************************************************************************************************************************************************************
ok: [clickhouse-01]

TASK [Get clickhouse distrib] ****************************************************************************************************************************************************************************
changed: [clickhouse-01] => (item=clickhouse-client)
changed: [clickhouse-01] => (item=clickhouse-server)
[ERROR]: Task failed: Module failed: Request failed
Origin: /home/davlanas/git/education/ansible/netology-ansible/08-03/playbook/site.yml:15:11

13     - name: Download and Install clickhouse
14       block:
15         - name: Get clickhouse distrib
             ^ column 11

failed: [clickhouse-01] (item=clickhouse-common-static) => {"ansible_loop_var": "item", "changed": false, "dest": "./clickhouse-common-static-22.3.3.44.rpm", "elapsed": 0, "item": "clickhouse-common-static", "msg": "Request failed", "response": "HTTP Error 404: Not Found", "status_code": 404, "url": "https://packages.clickhouse.com/rpm/stable/clickhouse-common-static-22.3.3.44.noarch.rpm"}

TASK [Get clickhouse distrib] ****************************************************************************************************************************************************************************
changed: [clickhouse-01]

TASK [Install clickhouse packages] ***********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [clickhouse-01]

TASK [Flush handlers] ************************************************************************************************************************************************************************************

RUNNING HANDLER [Start clickhouse service] ***************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [clickhouse-01]

TASK [Create database] ***********************************************************************************************************************************************************************************
changed: [clickhouse-01]

TASK [Allow ClickHouse to listen on all interfaces] ******************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [clickhouse-01]

RUNNING HANDLER [Start clickhouse service] ***************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [clickhouse-01]

PLAY [Install Vector] ************************************************************************************************************************************************************************************

TASK [Gathering Facts] ***********************************************************************************************************************************************************************************
ok: [vector-01]

TASK [Download Vector archive] ***************************************************************************************************************************************************************************
changed: [vector-01]

TASK [Create vector user] ********************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [vector-01]

TASK [Ensure /var/lib/vector directory exists] ***********************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [vector-01]

TASK [Extract Vector archive] ****************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
[WARNING]: Module invocation had junk after the JSON data: 
changed: [vector-01]

TASK [Copy Vector binary to /usr/bin] ********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [vector-01]

TASK [Ensure /etc/vector directory exists] ***************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [vector-01]

TASK [Deploy vector config] ******************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
[WARNING]: Module invocation had junk after the JSON data: 
changed: [vector-01]

TASK [Copy Vector systemd service file] ******************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [vector-01]

RUNNING HANDLER [Start vector service] *******************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [vector-01]

PLAY [Install Lighthiuse] ********************************************************************************************************************************************************************************

TASK [Gathering Facts] ***********************************************************************************************************************************************************************************
ok: [lighthouse-01]

TASK [Download Lighthouse archive] ***********************************************************************************************************************************************************************
changed: [lighthouse-01]

TASK [Create Lighthouse directory] ***********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [lighthouse-01]

TASK [Extract Lighthouse] ********************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
[WARNING]: Module invocation had junk after the JSON data: 
changed: [lighthouse-01]

TASK [Install Nginx] *************************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [lighthouse-01]

TASK [Set ownership and SELinux context for Lighthouse] **************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [lighthouse-01]

TASK [Config nginx] **************************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
[WARNING]: Module invocation had junk after the JSON data: 
changed: [lighthouse-01]

RUNNING HANDLER [Start nginx service] ********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
changed: [lighthouse-01]

PLAY RECAP ***********************************************************************************************************************************************************************************************
clickhouse-01              : ok=7    changed=6    unreachable=0    failed=0    skipped=0    rescued=1    ignored=0   
lighthouse-01              : ok=8    changed=7    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
vector-01                  : ok=10   changed=9    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0
```

# Задача 6

Сообщение о повторном скачивании архива lighthouse связано с механизмом формирования архива в github. Тут ничего не попишешь. 
```
╭─ fedorabook  davlanas  ~/git/education/ansible/netology-ansible/08-03/playbook                                                                                    ✔   main ?  79% 🔋  10:48:22 
╰─ ansible-playbook site.yml --check

PLAY [Install Clickhouse] ********************************************************************************************************************************************************************************

TASK [Gathering Facts] ***********************************************************************************************************************************************************************************
ok: [clickhouse-01]

TASK [Get clickhouse distrib] ****************************************************************************************************************************************************************************
ok: [clickhouse-01] => (item=clickhouse-client)
ok: [clickhouse-01] => (item=clickhouse-server)
[ERROR]: Task failed: Module failed: Request failed
Origin: /home/davlanas/git/education/ansible/netology-ansible/08-03/playbook/site.yml:15:11

13     - name: Download and Install clickhouse
14       block:
15         - name: Get clickhouse distrib
             ^ column 11

failed: [clickhouse-01] (item=clickhouse-common-static) => {"ansible_loop_var": "item", "changed": false, "dest": "./clickhouse-common-static-22.3.3.44.rpm", "elapsed": 0, "gid": 1000, "group": "davlanas", "item": "clickhouse-common-static", "mode": "0644", "msg": "Request failed", "owner": "davlanas", "response": "HTTP Error 404: Not Found", "secontext": "unconfined_u:object_r:user_home_t:s0", "size": 246310036, "state": "file", "status_code": 404, "uid": 1000, "url": "https://packages.clickhouse.com/rpm/stable/clickhouse-common-static-22.3.3.44.noarch.rpm"}

TASK [Get clickhouse distrib] ****************************************************************************************************************************************************************************
ok: [clickhouse-01]

TASK [Install clickhouse packages] ***********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [clickhouse-01]

TASK [Flush handlers] ************************************************************************************************************************************************************************************

TASK [Create database] ***********************************************************************************************************************************************************************************
skipping: [clickhouse-01]

TASK [Allow ClickHouse to listen on all interfaces] ******************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [clickhouse-01]

PLAY [Install Vector] ************************************************************************************************************************************************************************************

TASK [Gathering Facts] ***********************************************************************************************************************************************************************************
ok: [vector-01]

TASK [Download Vector archive] ***************************************************************************************************************************************************************************
ok: [vector-01]

TASK [Create vector user] ********************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Ensure /var/lib/vector directory exists] ***********************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Extract Vector archive] ****************************************************************************************************************************************************************************
skipping: [vector-01]

TASK [Copy Vector binary to /usr/bin] ********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Ensure /etc/vector directory exists] ***************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Deploy vector config] ******************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Copy Vector systemd service file] ******************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

PLAY [Install Lighthiuse] ********************************************************************************************************************************************************************************

TASK [Gathering Facts] ***********************************************************************************************************************************************************************************
ok: [lighthouse-01]

TASK [Download Lighthouse archive] ***********************************************************************************************************************************************************************
changed: [lighthouse-01]

TASK [Create Lighthouse directory] ***********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [lighthouse-01]

TASK [Extract Lighthouse] ********************************************************************************************************************************************************************************
skipping: [lighthouse-01]

TASK [Install Nginx] *************************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [lighthouse-01]

TASK [Set ownership and SELinux context for Lighthouse] **************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [lighthouse-01]

TASK [Config nginx] **************************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
[WARNING]: Module invocation had junk after the JSON data: 
ok: [lighthouse-01]

PLAY RECAP ***********************************************************************************************************************************************************************************************
clickhouse-01              : ok=4    changed=0    unreachable=0    failed=0    skipped=1    rescued=1    ignored=0   
lighthouse-01              : ok=6    changed=1    unreachable=0    failed=0    skipped=1    rescued=0    ignored=0   
vector-01                  : ok=8    changed=0    unreachable=0    failed=0    skipped=1    rescued=0    ignored=0
```
# Задача 7-8
```
╭─ fedorabook  davlanas  ~/git/education/ansible/netology-ansible/08-03/playbook                                                                                    ✔   main ?  79% 🔋  10:49:10 
╰─ ansible-playbook site.yml --diff

PLAY [Install Clickhouse] ********************************************************************************************************************************************************************************

TASK [Gathering Facts] ***********************************************************************************************************************************************************************************
ok: [clickhouse-01]

TASK [Get clickhouse distrib] ****************************************************************************************************************************************************************************
ok: [clickhouse-01] => (item=clickhouse-client)
ok: [clickhouse-01] => (item=clickhouse-server)
[ERROR]: Task failed: Module failed: Request failed
Origin: /home/davlanas/git/education/ansible/netology-ansible/08-03/playbook/site.yml:15:11

13     - name: Download and Install clickhouse
14       block:
15         - name: Get clickhouse distrib
             ^ column 11

failed: [clickhouse-01] (item=clickhouse-common-static) => {"ansible_loop_var": "item", "changed": false, "dest": "./clickhouse-common-static-22.3.3.44.rpm", "elapsed": 0, "gid": 1000, "group": "davlanas", "item": "clickhouse-common-static", "mode": "0644", "msg": "Request failed", "owner": "davlanas", "response": "HTTP Error 404: Not Found", "secontext": "unconfined_u:object_r:user_home_t:s0", "size": 246310036, "state": "file", "status_code": 404, "uid": 1000, "url": "https://packages.clickhouse.com/rpm/stable/clickhouse-common-static-22.3.3.44.noarch.rpm"}

TASK [Get clickhouse distrib] ****************************************************************************************************************************************************************************
ok: [clickhouse-01]

TASK [Install clickhouse packages] ***********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [clickhouse-01]

TASK [Flush handlers] ************************************************************************************************************************************************************************************

TASK [Create database] ***********************************************************************************************************************************************************************************
ok: [clickhouse-01]

TASK [Allow ClickHouse to listen on all interfaces] ******************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [clickhouse-01]

PLAY [Install Vector] ************************************************************************************************************************************************************************************

TASK [Gathering Facts] ***********************************************************************************************************************************************************************************
ok: [vector-01]

TASK [Download Vector archive] ***************************************************************************************************************************************************************************
ok: [vector-01]

TASK [Create vector user] ********************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Ensure /var/lib/vector directory exists] ***********************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Extract Vector archive] ****************************************************************************************************************************************************************************
skipping: [vector-01]

TASK [Copy Vector binary to /usr/bin] ********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Ensure /etc/vector directory exists] ***************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Deploy vector config] ******************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

TASK [Copy Vector systemd service file] ******************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [vector-01]

PLAY [Install Lighthiuse] ********************************************************************************************************************************************************************************

TASK [Gathering Facts] ***********************************************************************************************************************************************************************************
ok: [lighthouse-01]

TASK [Download Lighthouse archive] ***********************************************************************************************************************************************************************
ok: [lighthouse-01]

TASK [Create Lighthouse directory] ***********************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [lighthouse-01]

TASK [Extract Lighthouse] ********************************************************************************************************************************************************************************
skipping: [lighthouse-01]

TASK [Install Nginx] *************************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [lighthouse-01]

TASK [Set ownership and SELinux context for Lighthouse] **************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
ok: [lighthouse-01]

TASK [Config nginx] **************************************************************************************************************************************************************************************
[WARNING]: Module invocation had junk after the JSON data: 
[WARNING]: Module invocation had junk after the JSON data: 
ok: [lighthouse-01]

PLAY RECAP ***********************************************************************************************************************************************************************************************
clickhouse-01              : ok=5    changed=0    unreachable=0    failed=0    skipped=0    rescued=1    ignored=0   
lighthouse-01              : ok=6    changed=0    unreachable=0    failed=0    skipped=1    rescued=0    ignored=0   
vector-01                  : ok=8    changed=0    unreachable=0    failed=0    skipped=1    rescued=0    ignored=0
```
Не особо понимаю, что может измениться при повторном запуске. Изменений не было и ничего не меняется.

# Задача 9
README.md для playbook лежит в папке playbook

Скрин, что lighthouse подключен

![lighthouse](./screenshots/screen-1.png)