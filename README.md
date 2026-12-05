## impurities:
config is expected to be at `/home/${username}/nix-config`

equicord dev install is expected at `/home/${username}/misc/equicord` (for faster and more reliable updates)
```bash
mkdir ~/misc/
git clone https://github.com/equicord/equicord ~/misc/equicord --branch=dev
cd ~/misc/equicord
pnpm build
```

postquantum age keypair is expected at `/etc/age/pq`(`.pub`)
```bash
sudo mkdir -p /etc/age/
sudo age-keygen -pq -o /etc/age/pq
sudo chmod 600 /etc/age/pq
sudo age-keygen -y /etc/age/pq | sudo tee /etc/age/pq.pub
sudo chmod 644 /etc/age/pq.pub
```
edit secrets with `sudo agenix -e _.age -i /etc/age/pq`
