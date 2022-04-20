
#!/usr/bin/env bash

sudo docker-compose pull
sudo docker-compose up --detach --build --remove-orphans
sudo docker-compose ps --all

echo "Done ..."

