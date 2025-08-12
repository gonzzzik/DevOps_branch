## DevOps-2 NetChill

##### Предисловие

Данное деяние было сделано с особой ~~духотой~~ любовью от наших ~~черствых~~ сердец

## Part 1. IPmath

#### 1.1 Сети и Маски~~шоу~~

1. Адрес сети `192.167.38.54/13` - **`192.160.0.0/13`**
2. Перевод маски:
    - ``255.255.255.0`` - **`/24`** и **`11111111.11111111.11111111.00000000`**
    - `/15` - **`255.254.0.0`** и **`11111111.11111110.00000000.00000000`**
    - `11111111.11111111.11111111.11110000` - **`255.255.255.240`** и **`/28`**
3. Мин/макс хосты сети
    - `12.167.38.4/8` - **MIN `12.0.0.1`** / **MAX `12.255.255.254`**
    - `12.167.38.4/11111111.11111111.00000000.00000000` - **MIN `12.167.0.1`** / **MAX `12.167.255.254`**
    - `12.167.38.4/255.255.254.0` - **MIN `12.167.38.1`** / **MAX `12.167.39.254`**
    - `12.167.38.4/4` - **MIN `0.0.0.1`** / **MAX `15.255.255.254`**

#### 1.2 localhost 

Можно обратиться к приложению на *localhost* только с IP-адресов, относящихся к диапазону *loopback* (*`127.0.0.0/8`*):\
    **`127.0.0.2`** & **`127.1.0.1`**

Нельзя:\
 **`194.34.23.100`** & **`128.0.0.1`**

#### 1.3 Диапазоны и сегменты сетей
1. Какие можно использовать в качестве публичного
    |IP-адрес|Тип IP-адреса|
    |:-:|:-|
    |10.0.0.45|Частный (частный класс A)|
    |134.43.0.2|Публичный |
    |192.168.4.2|Частный (частный класс C)|
    |172.20.250.4|Частный (частный класс B)|
    |172.0.2.1|Публичный|
    |192.172.0.1|Публичный|
    |172.68.0.2|Публичный|
    |172.16.255.255|Частный (частный класс B)|
    |10.10.10.10|Частный (частный класс A)|
    |192.169.168.1|Публичный|
2. В качестве шлюза в сети *`10.10.0.0/18`* возможны IP-адреса **`10.10.0.2`**, **`10.10.10.10`**, **`10.10.1.255`**.

## Part 2. Static route
1.  Настройка:
    1. `ip a`\
    ![linux](images/1.png)
    2. Настройка netplan\
    ***ws1***:\
    ![linux](images/2.png)\
    ***ws2***:\
    ![linux](images/3.png)
    3. `sudo netplan apply`\
    ***ws1***:\
    ![linux](images/4.png)\
    ***ws2***:\
    ![linux](images/5.png)

###### Маленькая помарочка: Для успешной работы необходимо поставить сетевой мост в настройка адаптера

2.  Добавление статических маршрутов вручную
    - ***ws1***:\
    ![linux](images/6.png)
    - ***ws2***:\
    ![linux](images/7.png)

3. ***netplan***
    - `netplan` ***ws1***:\
    ![linux](images/8.png)
    - `netplan` ***ws2***:\
    ![linux](images/9.png)
    - `ping` from ***ws1***:\
    ![linux](images/10.png)
    - `ping` from ***ws2***:\
    ![linux](images/11.png)

## Part 3. Ping y'all self

1. Перевод:
    |1-e|2-e|
    |:-:|:-:|
    |8 Mbps|1 MB/s|
    |100 MB/s|800000 Kbps|
    |1 Gbps|1000 Mbps|

2. Speedtest:
    - ***wh1*** as server:\
    ![linux](images/12.png)
    - ***wh2*** as client:\
    ![linux](images/13.png)

## Part 4. Fu**n'wall
1. Создание *firewall*
    - `firewall.sh` in ***ws1***:\
    ![linux](images/14.png)\
    Запрещаем всё, разрешая потом необходимое, но в данном слчае *ACCEPT* не работает, ибо ниже по приоритету
    - `firewall.sh` in ***ws2***:\
    ![linux](images/15.png)\
    Создаём "белый лист" необходимого, запрещая потом всё остальное

2. `Ping`
    - `ping` from ***ws1***:\
    ![linux](images/16.png)
    - `ping` from ***ws2***:\
    ![linux](images/17.png)

3. `nmap`
    - `ping` & `nmap` from ***ws1***:\
    ![linux](images/19.png)
    - `ping` & `nmap` from ***ws2***:\
    ![linux](images/18.png)

## Part 5. Our Static PortNet
#### Cоздаём сеть
1. Даём адреса:
    - ***ws11***:\
    ![linux](images/20.png)
    - ***r1***:\
    ![linux](images/21.png)
    - ***ws21***:\
    ![linux](images/22.png)
    - ***ws22***:\
    ![linux](images/23.png)
    - ***r2***:\
    ![linux](images/24.png)

2. Проверяем:
    - ***ws11***:\
    ![linux](images/25.png)
    - ***r1***:\
    ![linux](images/26.png)
    - ***ws21***:\
    ![linux](images/27.png)
    - ***ws22***:\
    ![linux](images/28.png)
    - ***r2***:\
    ![linux](images/29.png)

3. `Ping`уем:
    - ***ws11*** - ***r1***\
    ![linux](images/30.png)
    - ***ws21*** - ***ws22***\
    ![linux](images/31.png)

#### Включаем переадресацию
1. Способ *"До перезагрузки"*:\
![linux](images/32.png)\
![linux](images/33.png)

2. *Вечный* способ в `/etc/sysctl.conf `:\
![linux](images/34.png)

#### Default
1. Настроены `default` маршруты были изначально, отчего их `etc/netplan/00-installer-config.yaml` файлы см. в начале ***Part 5***\
    Для примера вот:\
    ![linux](images/20.png)
    
2. Команды `ip r`:
    - ws11:\
    ![linux](images/35.png)
    - ws21:\
    ![linux](images/36.png)
    - ws22:\
    ![linux](images/37.png)

3. `Ping`уем:
    - ws11:\
    ![linux](images/38.png)    
    - r2 with `tcpdump -tn -i enp0s9`:\
    ![linux](images/39.png) 
    ###### `enp0s9` использовался вместо `eth0` по причине разных названий интерфейсов

#### Статик маршруты роутеров
1. Маршруты были прокинуты изначально, отчего их `etc/netplan/00-installer-config.yaml` файлы см. в начале ***Part 5***\
Для примера вот:\
    ![linux](images/21.png)
2. `ip r`:
    - ***r1***:
    ![linux](images/40.png)
    - ***r2***:
    ![linux](images/41.png)
3. `ip r list`:
    - `10.10.0.0/18`:\
    Обращение к ближайшему члену сети (то есть к самим себе)\
    ![linux](images/42.png)
    - `0.0.0.0/0`:\
    Обращение ко всем default членам сети (кроме самих себя)\
    ![linux](images/43.png)
    ###### `10.0.2.2` - *Default* адрес NAT-интерфейса выхода в инетернет

#### Пункты маршрута
1. С ***ws11*** до ***ws21***
    - `traceroute -n 10.20.0.10`:\
    ![linux](images/44.png)
    - `tcpdump -tnv -i enp0s9` on ***r1***:\
    ![linux](images/45.png)
    ###### Traceroute строит маршрут постепенно увеличивая TTL, заставляя каждый маршрутизатор "отвечать", что он существует

#### Использование протокола ICMP при маршрутизации
- `tcpdump -tn -i enp0s9 icmp` on ***r1***:\
    ![linux](images/47.png)
- `ping -c 1 10.30.0.111` on ***ws11***:\
    ![linux](images/46.png)

## Part 6. DHCP~~i door~~
1. Настройка ***DHCP r1***
    - Настраиваем `/etc/dhcp/dhcpd.conf` на ***r2***:\
    ![linux](images/48.png)
    - `resolv.conf`:\
    ![linux](images/49.png)
    - `systemctl restart isc-dhcp-server`\
    ![linux](images/50.png)
    - `reboot` & `ip a`:\
    ![linux](images/51.png)
    - `Ping` from ws21 to ws22:\
    ![linux](images/52.png)
2. Настройка ***DHCP*** ***r1*** 
    - Настраиваем `netplan` на ws11:\
    ![linux](images/53.png)
    ###### На VM не забываем поменять MAC-адрес сетевого адаптера
    - Настройка *DHCP* на ***r1***:\
    ![linux](images/54.png)\
    ![linux](images/55.png)
    - `systemctl restart isc-dhcp-server`\
    ![linux](images/57.png)
    - `reboot` & `ip a`:\
    ![linux](images/56.png)
    - `Ping` from ***ws11*** to ***ws22***:\
    ![linux](images/58.png)

3. Обновление адреса у ws21
    - Смотрим старый адрес `ip a`:\
    ![linux](images/51.png)
    - Освобождение адреса `dhclient -r enp0s8` и получение адреса `dhclient -v enp0s8`:\
    ![linux](images/59.png)
    - Смотрим новый адрес `ip a`:\
    ![linux](images/60.png)

## Part 7. NAT~~аскался я с ним~~
1. Запускаем сервера ***apache2*** на ***r1 & ws22***:
    - Изменяем `/etc/apache2/ports.conf`:\
    ![linux](images/61.png)
    - Запускаем ***apache2***:\
    ![linux](images/62.png)
2. Создаём правила ***iptables*** на ***r2***:
    - Изменяем `/etc/firewall.sh`:\
    ![linux](images/64.png)
    - Пробуем `ping`ануть ***r1*** с ***ws22***:\
    ![linux](images/65.png)\
    И наоборот:\
    ![linux](images/66.png)
    ###### ...не получилось
    - Разрешаем ***ICMP*** пакеты:\
    ![linux](images/67.png)
    - Снова пробуем. В этот раз успешно:\
    ![linux](images/68.png)
3. Настройка NAT:
    - Допишем правила ***iptables*** добавив разрешение *tcp*, *SNAT* и *DNAT* для 80 порта:\
    ![linux](images/69.png)
    - Пробуем подключиться посредством ***SNAT*** с ws22 на r1:\
    ![linux](images/70.png)    
    - Пробуем подключиться посредством ***DNAT*** с r1 на ws22:\
    ![linux](images/71.png)

## SSH~~нимся~~
1. Перенастраиваем ***apache2***:\
    ![linux](images/72.png)
2. Подключение с ***ws21*** до ***ws22***:
    - `ssh -L localport:remoteaddress:destport user@remoteaddres`:\
    ![linux](images/73.png)
    - Проверяем утилитой `telnet localhost ...` открытость порта:\
    ![linux](images/75.png)
3. Подключение с ***ws11*** до ***ws22***:
    - `ssh -R localport:remoteaddress:destport user@remoteaddres`:\
    ![linux](images/77.png)
    - Проверяем утилитой `telnet localhost ...` открытость порта:\
    ![linux](images/76.png)