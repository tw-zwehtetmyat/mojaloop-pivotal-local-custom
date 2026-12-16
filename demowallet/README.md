## 1. Clone git@github.com:ThitsaX/Mojaloop-DemoWallet.git

## 2. Copy and overwrite
    - Copy JpaConfiguration.java into Mojaloop-DemoWallet/implementation/mod_demowallet/src/main/java/com/thitsaworks/demowallet/JpaConfiguration.java

## 2. Images to build manually
    - demowallet
    
## 3. Copy docker-compose.local.yml into root path of cloned repo to overwrite
    
## 4. Run init-multi.sql to create wallet1 and wallet2 databases

## 5. Run docker compose -f docker-compose.local.yml up -d

## 6. Add new users using POST /create_user API from demowallet postman collection or use the already created ones
