# Ubuntu 26.10 (Stonking Stingray)

Provides a bash script for configuring a Ubuntu 26.10 (Stonking Stingray) distribution.


## Software

 * ZSH (shell)
 * Git (version control)
 * GitLab and GitHub CLI (version control)
 * Subversion (version control)
 * xclip (clipboard utility tool)
 * curl (command line HTTP request tool)
 * Meld (diff tool)
 * Maven (Java Project Management)
 * File Roller (archive manager)
 * Remmina (Remote desktop)
 * Azure CLI (cloud control)
 * Google Cloud CLI (cloud control)
 * Flameshot (snipping/screenshot tool)


## Add certificate authorities

Copy certificates and install them.

```
cp my-certificates/* /usr/local/share/ca-certificates/extra/
update-ca-certificates
```


## Install manually with Ubuntu App Center

 * Slack
 * Docker
 * kubectl
 * helm
 * Visual Studio Code (MSSQL plugin)
 * Go (Golang)
 * Google Cloud CLI


## Install Code Claude

```shell
curl -fsSL https://claude.ai/install.sh | bash
```


## Install t3-code

```shell
sudo ./update-t3-code.sh
```


## Download Java and install alternatives

Download Java installations from organization and then add them as alternatives:

```
sudo update-alternatives --install /usr/bin/java java <path-to-java>/bin/java 1
```


## Download MongoDB Compass

https://www.mongodb.com/try/download/compass

Download the latest version and install using:

```shell
sudo dpkg -i mongodb-compass_1.54.1_amd64.deb
```
