# scripts for install debian and update repository (not mirror)

![https://www.gnu.org/licenses/gpl-3.0.txt](https://www.gnu.org/graphics/gplv3-127x51.png) 
> Warning! : should be careful for client and server debian version. The repository and client should start with the same version and packages, so that no incompatibility problems arise. If you are going to run apt clean on the server, do this after the .deb files are moved to the repo_path.

# What is this?
If you want to create a repository for packages installed on a Debian system, you can use this. Only packages you've installed and updated will be in the repository.

---

![](pictures/install-package.png)
![](pictures/repo-apache.png)


## Files:
 - config : config variables for scripts
   - apache_path : should not change, if don't change apache path
   - repo_path   : using apache sub folder and repo address
   - server_ip   : your server ip, just using make client repository path
 - after-run-install-upgrade.sh : should be run after install and update, moving new .deb package and update repo index
 - install-repo-server.sh       : should be run with root, install repository
