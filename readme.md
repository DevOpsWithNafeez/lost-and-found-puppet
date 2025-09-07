# 🏫 Lost & Found MERN App Deployment using Puppet

This repository contains Puppet scripts to deploy the Lost & Found MERN stack application on an Ubuntu server. Using Puppet, you can automate the installation of Node.js, MongoDB, clone the app from GitHub, install dependencies, and start the app using PM2. 🚀

---

## 📌 Project Overview and Use Case

The Lost & Found app allows students to post about lost or found items within a university. By using Puppet, we automate the deployment process, which ensures:

- ✅ Consistency across servers  
- ✅ Reduced manual errors  
- ✅ Quick deployment of updates  

---

## Why Puppet is Used

- ⚙️ Automates repetitive tasks (installing software, configuring servers).  
- 🔒 Ensures servers are configured correctly and consistently.  
- 📈 Enables scalable deployment across multiple servers.  
- ⏱ Makes deployment fast, repeatable, and professional.  



## 📁 Folder Structure

📁 Folder Structure
lost-and-found-puppet/
├── manifests/
│ ├── init.pp # Combines all Puppet classes
│ ├── node.pp # Install Node.js
│ ├── mongodb.pp # Install MongoDB
│ └── deploy.pp # Clone app, install dependencies, start app
└── site.pp # Apply module to all nodes



---

## 🛠️ Prerequisites

- Ubuntu 20.04 or later on both Master and Agent servers  
- Internet access on servers 🌐  
- GitHub repo: [Lost & Found App](https://github.com/J-S-Nafeez/lost-and-found)  

---

## 🔧 Step 1: Configure `/etc/hosts`

🔧 Step 1: Configure /etc/hosts

### On Master:
sudo nano /etc/hosts


Add:
127.0.0.1 localhost
<AGENT_IP> agent.local


### On Agent:
sudo nano /etc/hosts

Add:
127.0.0.1 localhost
<MASTER_IP> master.local


---

## 🏗️ Step 2: Install Puppet 8

🏗️ Step 2: Install Puppet 8


### On Master:
sudo apt update -y
sudo apt upgrade -y
wget https://apt.puppet.com/puppet8-release-focal.deb
sudo dpkg -i puppet8-release-focal.deb
sudo apt update
sudo apt install puppetserver -y
sudo systemctl enable puppetserver
sudo systemctl start puppetserver
sudo systemctl status puppetserver


### On Agent:
sudo apt update -y
sudo apt upgrade -y
wget https://apt.puppet.com/puppet8-release-focal.deb
sudo dpkg -i puppet8-release-focal.deb
sudo apt update
sudo apt install puppet-agent -y
sudo /opt/puppetlabs/bin/puppet resource service puppet ensure=running enable=true


---

## ⚙️ Step 3: Configure Puppet Agent

⚙️ Step 3: Configure Puppet Agent

sudo nano /etc/puppetlabs/puppet/puppet.conf


Add:
[main]
server = master.local

---

## 🔗 Step 4: Connect Agent to Master

🔗 Step 4: Connect Agent to Master

### On Agent:
sudo /opt/puppetlabs/bin/puppet agent --test

### On Master:
sudo /opt/puppetlabs/bin/puppetserver ca list
sudo /opt/puppetlabs/bin/puppetserver ca sign --certname agent.local

### On Agent again:
sudo /opt/puppetlabs/bin/puppet agent --test

---

## 🏗️ Step 5: Prepare Puppet Module for Lost & Found App

🏗️ Step 5: Prepare Puppet Module for Lost & Found App

/etc/puppetlabs/code/environments/production/modules/lostandfound/
├── manifests/
│ ├── init.pp # Combine all classes
│ ├── node.pp # Install Node.js
│ ├── mongodb.pp # Install MongoDB
│ └── deploy.pp # Clone app, install dependencies, start app
└── files/ # Optional configs


### `site.pp`
node default {
include lostandfound
}


---

## 📂 Step 6: Copy Puppet Module to Production Directory

📂 Step 6: Copy Puppet Module to Production Directory

sudo cp -r manifests /etc/puppetlabs/code/environments/production/modules/lostandfound
sudo cp site.pp /etc/puppetlabs/code/environments/production/manifests/site.pp


---

## 🚀 Step 7: Deploy App on Agent

🚀 Step 7: Deploy App on Agent

sudo /opt/puppetlabs/bin/puppet agent --test

### ✅ Automatic Actions:
- Node.js installed  
- MongoDB installed and running  
- App cloned from GitHub  
- Dependencies installed  
- App started with PM2  

---

## ✅ Step 8: Verify App

✅ Step 8: Verify App

Check PM2:
pm2 list

Open in browser:
http://<AGENT_IP>:5000

---

## 📝 Notes

📝 Notes

- Ensure ports **5000** (App) and **27017** (MongoDB) are open in your firewall.  
- PM2 keeps the app running after server restarts.  
- To update the app, pull changes from GitHub and rerun Puppet.  

---

## Author

Author


**Jammalamadugu Shaik Nafeez**  
[GitHub](https://github.com/DevOpsWithNafeez) | [LinkedIn](https:
//linked.in/jammalamadugu-shaik-nafeez)