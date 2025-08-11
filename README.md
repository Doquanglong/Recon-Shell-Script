# Recon Automation Script

## 📌 Overview
This script automates the **reconnaissance process** for a given domain.
It performs **subdomain enumeration**, **alive checking**, **port scanning**, and **directory fuzzing** on discovered targets.
The results are stored in a structured folder for easy access.

---

## 🛠 Features
1. **Subdomain Discovery**
   - Uses `Sublist3r` and `Assetfinder` to find as many subdomains as possible.
   - Merges and removes duplicates.

2. **Alive Subdomain Check**
   - Uses `httprobe` to check which subdomains are responding to HTTP/HTTPS.

3. **Port Scanning**
   - Runs `nmap` to scan all ports and detect services on the target domain.

4. **Directory Fuzzing**
   - Uses `ffuf` to find hidden directories and files on alive subdomains.

---

## 📋 Requirements
Before running the script, make sure the following tools are installed:

- [Sublist3r](https://github.com/aboul3la/Sublist3r)
- [Assetfinder](https://github.com/tomnomnom/assetfinder)
- [httprobe](https://github.com/tomnomnom/httprobe)
- [nmap](https://nmap.org/)
- [ffuf](https://github.com/ffuf/ffuf)

Also, ensure `go` is installed for Assetfinder and httprobe.

---

## ⚡ Usage (Remember to give executable permission for the script)
```bash
./recon.sh <target_domain> <dir_wordlist>
```

### Example:
```bash
./recon.sh example.com /usr/share/wordlists/dirb/common.txt
```

---

## 📂 Output Structure
When run, the script creates a folder named:
```
recon_results_<target_domain>/
```
Inside, you’ll find:

```
subdomains_s1.txt       # Subdomains from Sublist3r
subdomains_s2.txt       # Subdomains from Assetfinder
subdomains_all.txt      # Combined, unique subdomains
alive.txt               # Alive subdomains from httprobe
nmap_scan.txt           # Full nmap scan results
dir_fuzz_results/       # JSON results of directory fuzzing
```

---

## ⚠️ Notes
- An "alive" subdomain means it responds to HTTP/HTTPS, but it could still return **403 Forbidden**, **404 Not Found**, or other error codes.
- Be mindful of legal restrictions — **only scan domains you own or have permission to test**.
