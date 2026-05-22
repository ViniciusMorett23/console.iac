#!/bin/bash

echo "criando diretorio..."

mkdir /ps5
mkdir /xbox
mkdir /switch

echo "criando grupos ..."

groupadd GRP-PS5
groupadd GRP-XBOX
groupadd GRP-SWITCH

echo "criando usuarios..."

useradd kratos -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-PS5
useradd joel -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-PS5
useradd nathan -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-PS5

useradd master-chief -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-XBOX
useradd halo -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-XBOX
useradd forza -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-XBOX

useradd mario -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-SWITCH
useradd luigi -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-SWITCH
useradd ash -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-SWITCH

echo "dando permissão para diretorios..."

chown root:GRP-PS5 /ps5
chown root:GRP-XBOX /xbox
chown root:GRP-SWITCH /switch

chmod 777 /ps5
chmod 777 /xbox
chmod 777 /switch 

echo "fim..."

