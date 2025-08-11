#!/bin/bash

# ===============================
# Full Recon Script
# ===============================
# Usage: ./recon.sh <target_domain> <dir_wordlist>
# Example: ./recon.sh example.com /usr/share/wordlists/dirb/common.txt

TARGET=$1
DIR_WORDLIST=$2

if [ -z "$TARGET" ] || [ -z "$DIR_WORDLIST" ]; then
    echo "Usage: $0 <target_domain> <dir_wordlist>"
    exit 1
fi

OUTPUT_DIR="recon_results_${TARGET}"
mkdir -p "$OUTPUT_DIR"
cd "$OUTPUT_DIR" || exit

# ==================================
# Step 1: Subdomain Discovery
# ==================================
echo "[+] Running Sublist3r..."
sublist3r -d "$TARGET" -v -o subdomains_s1.txt

echo "[+] Running Assetfinder..."
~/go/bin/assetfinder --subs-only "$TARGET" | tee -a subdomains_s2.txt

echo "[+] Combining and removing duplicates..."
cat subdomains_s1.txt subdomains_s2.txt | sort -u > subdomains_all.txt

# ==================================
# Step 2: Alive Subdomain Check (HTTP/HTTPS)
# ==================================
echo "[+] Checking alive subdomains..."
cat subdomains_all.txt | ~/go/bin/httprobe | sort -u | tee alive.txt

# ==================================
# Step 3: Nmap Scan (on main target only)
# ==================================
echo "[+] Running Nmap scan on target..."
nmap -sV -p- -T4 "$TARGET" -oN nmap_scan.txt

# ==================================
# Step 4: Directory Fuzzing (on alive HTTP/HTTPS URLs)
# ==================================
echo "[+] Starting directory fuzzing on alive subdomains..."
mkdir -p dir_fuzz_results
while read -r sub; do
    DOMAIN=$(echo "$sub" | sed 's~http[s]*://~~')
    echo "    -> Fuzzing $sub..."
    ffuf -w "$DIR_WORDLIST" -u "$sub/FUZZ" -mc 200 \
         -o "dir_fuzz_results/${DOMAIN}_dirs.json" -of json
done < alive.txt

echo "[+] Recon completed! Results saved in '$OUTPUT_DIR/'"
