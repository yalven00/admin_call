# dls

## Environment

- git
- docker + docker-compose

##Порядок установки 

1. Склонировать проект dls-one-web ```git clone https://gitlab.shvetsov.tech/dls-one/dls-one-web.git```
2. В проекте dls-one-web скопировать файл .env.example в файл .env, поменять значение DOMAIN
3. Скопировать ключи ssl в папку docker/keys
4. В папке docker скопировать файл .env.example в файл .env
5. Перейти в папку docker и выполнить команду ```make init```
6. Список всех доступных make команд:
```
> init
> up
> composer_install
> migrate
> seed
> recreate-php
> recreate-mysql
> recreate-js
> gophp
> docker-down-clear 
```

## Авторизация админа
https://localhost:1443
Login: admin@test.ts  
Password: gfhjkm2022

В админке есть импорт пользователей и пример файла для заполнения и/или тестового импорта.
