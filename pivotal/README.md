## 1. Clone git@github.com:ThitsaX/pivotal.git

## 2. Copy docker-compose.yml into pivotal/docker of cloned repo to overwrite

## 3. Copy all .Dockerfile from dockerfiles into pivotal/docker to overwrite

## 4. Create database "pivotal" in mysql

## 5. Images to build manually

### Backend Services
    - web-outbound
    - web-inbound
    - trust-manager
    - app-auditor
    - report-worker
    - web-pivotal
    - wallet1-connector
    - wallet2-connector
    
### Frontend
    - portal

### Command to build and run    
docker compose -f docker/docker-compose.yml up -d --build

### Normal run after building the images
docker compose -f docker/docker-compose.yml up -d --no-build

## 6. Onboarding DFSPs

- Onboard wallet 1 and 2 using the portal
- Copy the public keys from mojaloop-pivotal-local-custom/demowallet/rs256keypair
- Set inbound URL endpoint
- Turn off JWT check in web-outbound
