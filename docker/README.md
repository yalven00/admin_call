#dis-one-docker

Докер для web проекта

##Порядок установки 

1. Склонировать проекты dls-one-docker и dls-one-web
2. в проекте dls-one-web скопировать файл .env.example в файл .env
3. Перейти в проект dls-one-docker и выполнить команду ```make init```
4. Список всех доступных make команд:
```
> init
> up
> composer_install
> migrate
> seed
> recreate-php
> recreate-mysql
> gophp
> docker-down-clear 
```

