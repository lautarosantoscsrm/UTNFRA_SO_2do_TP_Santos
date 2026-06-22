git clone https://github.com/upszot/UTN-FRA_SO_Examenes.git
sudo fdisk -l
sudo fdisk /dev/sdb << EOF
n
p
1

+1600M
n
p
2

+10M
t
1
8e
t
2
8e
w

sudo fdisk /dev/sdb << EOF
n
p
1
+1600M
n
p
2
+10M
t
1
8e
t
2
8e
w
EOF

sudo fdisk /dev/sdb << EOF
n
p
1

+1600M
n
p
2

+10M
t
1
8e
t
2
8e
w
EOF

sudo fdisk /dev/sdc << EOF
n
p
1

+512M
t
1
8e
w
EOF

git clone https://github.com/upszot/UTN-FRA_SO_Examenes.git
./UTN-FRA_SO_Examenes/202406/script_Precondicion.sh
source  ~/.bashrc  && history -a
sudo fdisk -l
lsblk
sudo fdisk /dev/sdb << EOF
n
p
1

+1600M
n
p
2

+10M
t
1
8e
t
2
8e
w
EOF

lsblk
sudo fdisk -l
lsblk
sudo fdisk /dev/sdb << EOF
n
p
1

+1600M
n
p
2

+10M
t
1
8e
t
2
8e
w
EOF

sudo fdisk /dev/sdc << EOF
n
p
1

+512M
t
1
8e
w
EOF

sudo fdisk -l
lsblk
sudo fdisk /dev/sdb << EOF
n
p
1
+1600M
n
p
2

+10M
t
1
8e
t
2
8e
w
EOF

fdisk --wipe
fdisk --help
sudo wipefs -a /dev/sdb
sudo fdisk /dev/sdb << EOF
n
p
1
+1600M
n
p
2
+10M
t
1
8e
t
2
8e
w
EOF

docker --version
sudo pvcreate /dev/sdb /dev/sdc
pvs
sudo systemctl status docker
lsblk
sudo wipefs -a /dev/sdd
sudo wipefs -a /dev/sde
sudo wipefs -a /dev/sdf
sudo fdisk /dev/sdd << EOF
n
p
1

t
8e
w
EOF

udo wipefs -a /dev/sdd
sudo wipefs -a /dev/sde
sudo wipefs -a /dev/sdf
(echo n; echo p; echo 1; echo ""; echo ""; echo t; echo 8e; echo w) | sudo fdisk /dev/sdd
(echo n; echo p; echo 1; echo ""; echo ""; echo t; echo 8e; echo w) | sudo fdisk /dev/sde
(echo n; echo p; echo 1; echo ""; echo ""; echo t; echo 8e; echo w) | sudo fdisk /dev/sdf
lsblk
sudo pvcreate /dev/sdd1 /dev/sde1
sudo pvcreate /dev/sdf1
sudo vgcreate vg_datos /dev/sdd1 /dev/sde1
sudo vgcreate vg_temp /dev/sdf1
sudo lvcreate -L 5M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_workareas vg_datos
sudo lvcreate -L 512M -n lv_swap vg_temp
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_workareas
sudo mkswap /dev/vg_temp/lv_swap
sudo mkdir -p /var/lib/docker
sudo mkdir -p /work
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_workareas /work
lauta@DESKTOP-0D1K0VF MINGW64 ~/Documents/UTN-FRA_SO_Vagrant/VagrantFiles/1_equipo_con_mas_discos (master)
$ vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Checking if box 'ubuntu/jammy64' version '20241002.0.0' is up to da
te...
==> default: Machine already provisioned. Run `vagrant provision` or use the `--
provision`
==> default: flag to force provisioning. Provisioners marked to run always will
still run.
lauta@DESKTOP-0D1K0VF MINGW64 ~/Documents/UTN-FRA_SO_Vagrant/VagrantFiles/1_equipo_con_mas_discos (master)
$ vagrant ssh
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-173-generic x86_64)
Expanded Security Maintenance for Applications is not enabled.
81 updates can be applied immediately.
68 of these updates are standard security updates.
To see these additional updates run: apt list --upgradable
2 additional security updates can be applied with ESM Apps.
Learn more about enabling ESM Apps service at https://ubuntu.com/esm
New release '24.04.4 LTS' available.
Run 'do-release-upgrade' to upgrade to it.
>
> t
> 8e
> w
> EOF
Welcome to fdisk (util-linux 2.37.2).
Changes will remain in memory only, until you decide to write them.
Be careful before using the write command.
Device does not contain a recognized partition table.
Created a new DOS disklabel with disk identifier 0xfe7d846c.
Command (m for help): Partition type
Select (default p): Partition number (1-4, default 1): First sector (2048-419430
3, default 2048): Last sector, +/-sectors or +/-size{K,M,G,T,P} (2048-4194303, d
efault 4194303): Last sector, +/-sectors or +/-size{K,M,G,T,P} (2048-4194303, de
fault 4194303): Value out of range.
Last sector, +/-sectors or +/-size{K,M,G,T,P} (2048-4194303, default 4194303): L
ast sector, +/-sectors or +/-size{K,M,G,T,P} (2048-4194303, default 4194303):
Command (m for help):
santos_lautaro@VMDiscos:~$ udo wipefs -a /dev/sdd
Command 'udo' not found, but can be installed with:
sudo apt install udo
sudo vgs
sudo vgcreate vg_temp /dev/sdf1
sudo lvcreate -L 5M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_workareas vg_datos
sudo lvcreate -L 512M -n lv_swap vg_temp
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_workareas
sudo mkswap /dev/vg_temp/lv_swap
sudo mkdir -p /var/lib/docker
sudo mkdir -p /work
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_workareas /work
sudo swapon /dev/vg_temp/lv_swap
echo '/dev/vg_datos/lv_docker /var/lib/docker ext4 defaults 0 2' | sudo tee -a /etc/fstab
echo '/dev/vg_datos/lv_workareas /work ext4 defaults 0 2' | sudo tee -a /etc/fstab
echo '/dev/vg_temp/lv_swap none swap sw 0 0' | sudo tee -a /etc/fstab
df -h
swapon --show
un
mkdir -p ~/RTA_Examen_$(date +%Y%m%d)
cat > ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh << 'EOF'
#!/bin/bash
sudo wipefs -a /dev/sdd
sudo wipefs -a /dev/sde
sudo wipefs -a /dev/sdf
(echo n; echo p; echo 1; echo ""; echo ""; echo t; echo 8e; echo w) | sudo fdisk /dev/sdd
(echo n; echo p; echo 1; echo ""; echo ""; echo t; echo 8e; echo w) | sudo fdisk /dev/sde
(echo n; echo p; echo 1; echo ""; echo ""; echo t; echo 8e; echo w) | sudo fdisk /dev/sdf
sudo pvcreate /dev/sdd1 /dev/sde1
sudo pvcreate /dev/sdf1
sudo vgcreate vg_datos /dev/sdd1 /dev/sde1
sudo vgcreate vg_temp /dev/sdf1
sudo lvcreate -L 5M -n lv_docker vg_datos
sudo lvcreate -L 1.5G -n lv_workareas vg_datos
sudo lvcreate -L 512M -n lv_swap vg_temp
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_workareas
sudo mkswap /dev/vg_temp/lv_swap
sudo mkdir -p /var/lib/docker /work
sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_workareas /work
sudo swapon /dev/vg_temp/lv_swap
echo '/dev/vg_datos/lv_docker /var/lib/docker ext4 defaults 0 2' | sudo tee -a /etc/fstab
echo '/dev/vg_datos/lv_workareas /work ext4 defaults 0 2' | sudo tee -a /etc/fstab
echo '/dev/vg_temp/lv_swap none swap sw 0 0' | sudo tee -a /etc/fstab
EOF

cat ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
sudo bash -c 'cat > /usr/local/bin/SantosAltaUser-Groups.sh' << 'EOF'
#!/bin/bash
USUARIO_ORIGEN=$1
LISTA=$2
HASH=$(sudo grep "^$USUARIO_ORIGEN:" /etc/shadow | awk -F ":" "{print \$2}")
for LINEA in $(cat $LISTA | grep -v ^#); do
    USUARIO=$(echo $LINEA | awk -F "," "{print \$1}")
    GRUPO=$(echo $LINEA | awk -F "," "{print \$2}")
    HOME=$(echo $LINEA | awk -F "," "{print \$3}")
    sudo groupadd $GRUPO 2>/dev/null
    sudo useradd -m -d $HOME -g $GRUPO -s /bin/bash -p "$HASH" $USUARIO 2>/dev/null
done
EOF

sudo chmod +x /usr/local/bin/SantosAltaUser-Groups.sh
sudo /usr/local/bin/SantosAltaUser-Groups.sh santos_lautaro ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
cat /etc/passwd | grep 2P_202406
cp /usr/local/bin/SantosAltaUser-Groups.sh ~/RTA_Examen_$(date +%Y%m%d)/
cp /usr/local/bin/SantosAltaUser-Groups.sh ~/RTA_Examen_$(date +%Y%m%d)/Punto_B.sh
cat > ~/UTN-FRA_SO_Examenes/202406/docker/index.html << 'EOF'
<html>
<body>
<h1>Lautaro Gael Santos</h1>
<h2>Division: 115</h2>
<h2>UTN FRA - Arquitectura y Sistemas Operativos</h2>
</body>
</html>
EOF

cat > ~/UTN-FRA_SO_Examenes/202406/docker/Dockerfile << 'EOF'
FROM nginx
COPY index.html /usr/share/nginx/html/index.html
EOF

sudo usermod -aG docker santos_lautaro
sudo systemctl restart docker
cd ~/UTN-FRA_SO_Examenes/202406/docker/
docker build -t web1-santos .
cd ~/UTN-FRA_SO_Examenes/202406/docker/
docker build -t web1-santos .
docker tag web1-santos lautarosantoscsrm/web1-santos
docker login -u lautarosantoscsrm
docker push lautarosantoscsrm/web1-santos
cat > ~/UTN-FRA_SO_Examenes/202406/docker/run.sh << 'EOF'
#!/bin/bash
docker run -d -p 8080:80 lautarosantoscsrm/web1-santos
EOF

chmod +x ~/UTN-FRA_SO_Examenes/202406/docker/run.sh
~/UTN-FRA_SO_Examenes/202406/docker/run.sh
curl http://localhost:8080
cat > ~/RTA_Examen_$(date +%Y%m%d)/Punto_C.sh << 'EOF'
#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202406/docker/
docker build -t web1-santos .
docker tag web1-santos lautarosantoscsrm/web1-santos
docker login -u lautarosantoscsrm
docker push lautarosantoscsrm/web1-santos
docker run -d -p 8080:80 lautarosantoscsrm/web1-santos
EOF

docker login -u lautarosantoscsrm
docker push lautarosantoscsrm/web1-santos
mkdir -p ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/templates
cat > ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/templates/datos_alumno.j2 << 'EOF'
Nombre: Lautaro Gael Apellido: Santos
Division: 115
EOF

cat > ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/templates/datos_equipo.j2 << 'EOF'
IP: {{ ansible_default_ipv4.address }}
Distribución: {{ ansible_distribution }}
Cantidad de Cores: {{ ansible_processor_vcpus }}
EOF

cat > ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/tasks/main.yml << 'EOF'
---
- name: "Crear estructura de directorios"
  file:
    path: "{{ item }}"
    state: directory
  loop:
    - /tmp/2do_parcial/alumno
    - /tmp/2do_parcial/equipo

- name: "Generar datos_alumno.txt"
  template:
    src: datos_alumno.j2
    dest: /tmp/2do_parcial/alumno/datos_alumno.txt

- name: "Generar datos_equipo.txt"
  template:
    src: datos_equipo.j2
    dest: /tmp/2do_parcial/equipo/datos_equipo.txt

- name: "Configurar sudoers para grupo 2PSupervisores"
  lineinfile:
    path: /etc/sudoers
    line: "%2PSupervisores ALL=(ALL) NOPASSWD:ALL"
    validate: "visudo -cf %s"
  become: yes
EOF

ls ~/UTN-FRA_SO_Examenes/202406/ansible/
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ansible-playbook -i inventory/ playbook.yml --ask-become-pass
cat > ~/RTA_Examen_$(date +%Y%m%d)/Punto_D.sh << 'EOF'
#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ansible-playbook -i inventory/ playbook.yml --ask-become-pass
EOF

history -a
mkdir -p ~/UTNFRA_SO_2do_TP_Santos
cp -r ~/UTN-FRA_SO_Examenes/202406/ ~/UTNFRA_SO_2do_TP_Santos/
cp -r ~/RTA_Examen_$(date +%Y%m%d)/ ~/UTNFRA_SO_2do_TP_Santos/
