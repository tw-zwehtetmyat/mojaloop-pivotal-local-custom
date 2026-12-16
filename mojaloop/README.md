## 1. Clone git@github.com:mojaloop/ml-core-test-harness.git

## 2. Copy customized docker-compose.yml into the cloned repo to overwrite the existing one

## 3. Copy provision.sh into docker/kafka/scripts to overwrite the existing one

## 4. Copy default-env.json into docker/ml-testing-toolkit/test-cases/environments to overwrite the existing one

## 5. No images to manually build

## 6. Run "docker compose --profile custom --profile ttk-provisioning up -d". Profile ttk-provisioning is only needed for the first time to setup database

## 7. In subsequent runs you only need profile custom. Run with "docker compose --profile custom up -d"

## 8. After mysql is up, run seed_subscenario.sql to seed the sub-scenarios