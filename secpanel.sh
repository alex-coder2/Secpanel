#!/bin/bash

# ===== COLORS =====
NC="\e[0m"
GLOW="\e[38;5;46m"        # Neon yeşil
DIM="\e[38;5;40m"         # Koyu neon
BOLD="\e[1m"

banner() {
  clear
  echo -e "${GLOW}${BOLD}"
  figlet -f slant "SEC PANEL"
  echo -e "${NC}"
  echo -e "${DIM}══════════════════════════════════════════════════════${NC}"
  echo -e "${GLOW}      MATRIX GLOW EDITION – CYBER OPS INTERFACE${NC}"
  echo -e "${DIM}══════════════════════════════════════════════════════${NC}"
}

pause() {
  echo
  read -p "$(echo -e ${DIM}Devam etmek için Enter...${NC})" dummy
}

# ====================================================
# SYSTEM MODULE
# ====================================================

system_info() {
  banner
  echo -e "${GLOW}► SYSTEM INFORMATION${NC}"
  echo -e "${DIM}────────────────────────────────────────────${NC}"
  echo -e "${GLOW}• Manufacturer:${NC} $(getprop ro.product.manufacturer)"
  echo -e "${GLOW}• Model:${NC} $(getprop ro.product.model)"
  echo -e "${GLOW}• Android:${NC} $(getprop ro.build.version.release)"
  echo
  echo -e "${GLOW}► RAM:${NC}"
  free -m | awk 'NR==2{printf "  %sMB / %sMB\n",$3,$2}'
  echo
  echo -e "${GLOW}► Disk:${NC}"
  df -h . | awk 'NR==2{printf "  %s / %s\n",$3,$2}'
  echo
  echo -e "${GLOW}► IP Addresses:${NC}"
  ip addr show | grep "inet " | awk '{print "  "$2}'
  pause
}

security_logs() {
  banner
  echo -e "${GLOW}► SECURITY LOGS${NC}"
  echo -e "${DIM}────────────────────────────────────────────${NC}"
  logcat -d | grep -Ei "denied|permission|security|auth|fail" | tail -n 40
  pause
}

module_system_logs() {
  while true; do
    banner
    echo -e "${GLOW}► SYSTEM MODULE${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Sistem bilgisi"
    echo -e "${GLOW}2${NC}) Güvenlik logları"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1) system_info ;;
      2) security_logs ;;
      0) break ;;
      *) ;;
    esac
  done
}

# ====================================================
# NETWORK MODULE
# ====================================================

nmap_quick_scan() {
  while true; do
    banner
    echo -e "${GLOW}► QUICK SCAN${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Hedef gir ve tara"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Hedef (IP/domain): " t
        [ -z "$t" ] && continue
        banner
        echo -e "${GLOW}► QUICK SCAN → $t${NC}"
        nmap -T4 -F "$t"
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

nmap_full_scan() {
  while true; do
    banner
    echo -e "${GLOW}► FULL SCAN${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Hedef gir ve tara"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Hedef (IP/domain): " t
        [ -z "$t" ] && continue
        banner
        echo -e "${GLOW}► FULL SCAN → $t${NC}"
        nmap -sV -sC "$t"
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

nmap_discovery() {
  while true; do
    banner
    echo -e "${GLOW}► NETWORK DISCOVERY${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Ağ gir ve tara (ör: 192.168.1.0/24)"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Ağ: " n
        [ -z "$n" ] && continue
        banner
        echo -e "${GLOW}► DISCOVERY → $n${NC}"
        nmap -sn "$n"
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

show_interfaces() {
  banner
  echo -e "${GLOW}► NETWORK INTERFACES${NC}"
  echo -e "${DIM}────────────────────────────────────────────${NC}"
  ip addr show
  pause
}

show_ports() {
  banner
  echo -e "${GLOW}► LISTENING PORTS${NC}"
  echo -e "${DIM}────────────────────────────────────────────${NC}"
  netstat -tuln 2>/dev/null || ss -tuln
  pause
}

packet_size_analyzer() {
  while true; do
    banner
    echo -e "${GLOW}► PING PACKET SIZE ANALYZER${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Hedef gir ve test et"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Hedef (IP/domain): " h
        [ -z "$h" ] && continue
        banner
        echo -e "${GLOW}► ANALYZE → $h${NC}"
        for s in 64 128 256 512; do
          echo -e "${GLOW}>> $s byte${NC}"
          ping -c 2 -s $s "$h"
          echo
        done
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

http_status_checker() {
  while true; do
    banner
    echo -e "${GLOW}► HTTP STATUS CHECKER${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) URL gir ve kontrol et"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "URL: " u
        [ -z "$u" ] && continue
        banner
        echo -e "${GLOW}► HTTP STATUS → $u${NC}"
        curl -o /dev/null -s -w "Status: %{http_code}\nTime: %{time_total}s\n" "$u"
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

module_network_nmap() {
  while true; do
    banner
    echo -e "${GLOW}► NETWORK & NMAP${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Nmap hızlı tarama"
    echo -e "${GLOW}2${NC}) Nmap tam tarama"
    echo -e "${GLOW}3${NC}) Ağ keşfi (ping scan)"
    echo -e "${GLOW}4${NC}) Ağ arayüzleri"
    echo -e "${GLOW}5${NC}) Aktif portlar"
    echo -e "${GLOW}6${NC}) Ping paket boyutu analizi"
    echo -e "${GLOW}7${NC}) HTTP durum kodu + süre"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)nmap_quick_scan;;
      2)nmap_full_scan;;
      3)nmap_discovery;;
      4)show_interfaces;;
      5)show_ports;;
      6)packet_size_analyzer;;
      7)http_status_checker;;
      0)break;;
      *) ;;
    esac
  done
}

# ====================================================
# OSINT MODULE
# ====================================================

whois_info() {
  while true; do
    banner
    echo -e "${GLOW}► WHOIS LOOKUP${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Domain/IP gir ve sorgula"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Domain/IP: " t
        [ -z "$t" ] && continue
        banner
        echo -e "${GLOW}► WHOIS → $t${NC}"
        whois "$t" 2>/dev/null || echo "whois bulunamadı."
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

dns_lookup() {
  while true; do
    banner
    echo -e "${GLOW}► DNS LOOKUP${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Domain gir ve sorgula"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Domain: " d
        [ -z "$d" ] && continue
        banner
        echo -e "${GLOW}► DNS → $d${NC}"
        nslookup "$d" 2>/dev/null || dig "$d" ANY 2>/dev/null || echo "dnsutils eksik olabilir."
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

reverse_dns() {
  while true; do
    banner
    echo -e "${GLOW}► REVERSE DNS${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) IP gir ve sorgula"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "IP: " i
        [ -z "$i" ] && continue
        banner
        echo -e "${GLOW}► REVERSE DNS → $i${NC}"
        dig -x "$i" +short 2>/dev/null || echo "Sonuç yok."
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

traceroute_tool() {
  while true; do
    banner
    echo -e "${GLOW}► TRACEROUTE${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Hedef gir ve başlat"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Hedef (IP/domain): " h
        [ -z "$h" ] && continue
        banner
        echo -e "${GLOW}► TRACEROUTE → $h${NC}"
        traceroute "$h" 2>/dev/null || echo "traceroute kurulu değil."
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

http_headers() {
  while true; do
    banner
    echo -e "${GLOW}► HTTP HEADERS${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) URL gir ve header al"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "URL: " u
        [ -z "$u" ] && continue
        banner
        echo -e "${GLOW}► HEADERS → $u${NC}"
        curl -I "$u" 2>/dev/null || echo "curl isteği başarısız."
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

web_security_headers() {
  while true; do
    banner
    echo -e "${GLOW}► WEB SECURITY HEADERS${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) URL gir ve analiz et"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "URL: " u
        [ -z "$u" ] && continue
        banner
        echo -e "${GLOW}► SECURITY HEADERS → $u${NC}"
        h=$(curl -sI "$u")
        echo "$h"
        echo
        echo -e "${GLOW}Analiz:${NC}"
        echo "$h"|grep -qi "Strict-Transport-Security"&&echo "[+] HSTS"||echo "[-] HSTS yok"
        echo "$h"|grep -qi "Content-Security-Policy"&&echo "[+] CSP"||echo "[-] CSP yok"
        echo "$h"|grep -qi "X-Frame-Options"&&echo "[+] XFO"||echo "[-] XFO yok"
        echo "$h"|grep -qi "X-Content-Type-Options"&&echo "[+] MIME"||echo "[-] MIME yok"
        echo "$h"|grep -qi "Referrer-Policy"&&echo "[+] Referrer"||echo "[-] Referrer yok"
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

ssl_info() {
  while true; do
    banner
    echo -e "${GLOW}► SSL CERTIFICATE INFO${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Host gir ve sertifikayı al"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Host (ör: site.com): " h
        [ -z "$h" ] && continue
        banner
        echo -e "${GLOW}► SSL → $h${NC}"
        echo | openssl s_client -servername "$h" -connect "$h:443" 2>/dev/null | openssl x509 -noout -text 2>/dev/null || echo "SSL bilgisi alınamadı."
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

simple_subdomains() {
  while true; do
    banner
    echo -e "${GLOW}► SIMPLE SUBDOMAIN SCAN${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Domain gir ve tara"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Domain (ör: example.com): " d
        [ -z "$d" ] && continue
        banner
        echo -e "${GLOW}► SUBDOMAIN SCAN → $d${NC}"
        subs=(www mail ftp api dev test panel admin blog shop)
        for s in "${subs[@]}"; do
          host="$s.$d"
          ip=$(nslookup "$host" 2>/dev/null | awk '/Address:/{print $2}' | head -n1)
          [ "$ip" ] && echo "[+] $host -> $ip"
        done
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

module_osint_recon() {
  while true; do
    banner
    echo -e "${GLOW}► OSINT & RECON${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Whois"
    echo -e "${GLOW}2${NC}) DNS"
    echo -e "${GLOW}3${NC}) Reverse DNS"
    echo -e "${GLOW}4${NC}) Traceroute"
    echo -e "${GLOW}5${NC}) HTTP headers"
    echo -e "${GLOW}6${NC}) Web güvenlik headers"
    echo -e "${GLOW}7${NC}) SSL info"
    echo -e "${GLOW}8${NC}) Basit subdomain tarama"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)whois_info;;
      2)dns_lookup;;
      3)reverse_dns;;
      4)traceroute_tool;;
      5)http_headers;;
      6)web_security_headers;;
      7)ssl_info;;
      8)simple_subdomains;;
      0)break;;
      *) ;;
    esac
  done
}

# ====================================================
# HACKER LAB
# ====================================================

make_hash() {
  while true; do
    banner
    echo -e "${GLOW}► HASH GENERATOR${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) MD5"
    echo -e "${GLOW}2${NC}) SHA1"
    echo -e "${GLOW}3${NC}) SHA256"
    echo -e "${GLOW}4${NC}) SHA512"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " t
    case $t in
      1|2|3|4)
        read -p "Metin: " x
        case $t in
          1) echo -n "$x" | md5sum ;;
          2) echo -n "$x" | sha1sum ;;
          3) echo -n "$x" | sha256sum ;;
          4) echo -n "$x" | sha512sum ;;
        esac
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

base64_tool() {
  while true; do
    banner
    echo -e "${GLOW}► BASE64 TOOL${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Encode"
    echo -e "${GLOW}2${NC}) Decode"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " t
    case $t in
      1)
        read -p "Metin: " x
        echo -n "$x" | base64
        pause
        ;;
      2)
        read -p "Base64: " x
        echo -n "$x" | base64 -d 2>/dev/null || echo "Geçersiz base64."
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

url_tool() {
  while true; do
    banner
    echo -e "${GLOW}► URL ENCODE/DECODE${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Encode"
    echo -e "${GLOW}2${NC}) Decode"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " t
    case $t in
      1)
        read -p "Metin: " x
        python - <<EOF
import urllib.parse
print(urllib.parse.quote("$x"))
EOF
        pause
        ;;
      2)
        read -p "URL encoded: " x
        python - <<EOF
import urllib.parse
print(urllib.parse.unquote("$x"))
EOF
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

json_pretty() {
  while true; do
    banner
    echo -e "${GLOW}► JSON PRETTY PRINT (jq)${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) JSON gir ve güzelleştir"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        banner
        echo -e "${GLOW}JSON veriyi yapıştır, CTRL+D ile bitir:${NC}"
        jq . 2>/dev/null || echo "Geçersiz JSON veya jq eksik."
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

wordlist_generator() {
  while true; do
    banner
    echo -e "${GLOW}► WORDLIST GENERATOR${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Wordlist oluştur"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "Önek (opsiyonel): " p
        read -p "Sonek (opsiyonel): " s
        read -p "Kelime kökü (zorunlu): " r
        [ -z "$r" ] && { echo "Kök boş olamaz."; pause; continue; }
        read -p "Sayı aralığı (örn: 1-100): " a
        st=$(echo "$a" | cut -d'-' -f1)
        en=$(echo "$a" | cut -d'-' -f2)
        [ -z "$st" ] && st=1
        [ -z "$en" ] && en=10
        out="wordlist_${r}.txt"
        > "$out"
        for i in $(seq "$st" "$en"); do
          echo "${p}${r}${i}${s}" >> "$out"
        done
        echo "Wordlist oluşturuldu: $out"
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

jwt_decode() {
  while true; do
    banner
    echo -e "${GLOW}► JWT DECODE${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) JWT gir ve çöz"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        read -p "JWT: " t
        [ -z "$t" ] && continue
        IFS='.' read -r h p s <<< "$t"
        echo -e "${GLOW}Header:${NC}"
        echo "$h" | base64 -d 2>/dev/null | jq . 2>/dev/null || echo "Header çözülemedi."
        echo
        echo -e "${GLOW}Payload:${NC}"
        echo "$p" | base64 -d 2>/dev/null | jq . 2>/dev/null || echo "Payload çözülemedi."
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

html_tool() {
  while true; do
    banner
    echo -e "${GLOW}► HTML ENCODE/DECODE${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Encode"
    echo -e "${GLOW}2${NC}) Decode"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " t
    case $t in
      1)
        read -p "Metin: " x
        python - <<EOF
import html
print(html.escape("$x"))
EOF
        pause
        ;;
      2)
        read -p "HTML encoded: " x
        python - <<EOF
import html
print(html.unescape("$x"))
EOF
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

uuid_gen() {
  while true; do
    banner
    echo -e "${GLOW}► UUID GENERATOR${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) 5 adet UUID üret"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)
        banner
        python - <<EOF
import uuid
for _ in range(5):
    print(uuid.uuid4())
EOF
        pause
        ;;
      0) break ;;
      *) ;;
    esac
  done
}

module_hacker_lab() {
  while true; do
    banner
    echo -e "${GLOW}► HACKER LAB${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Hash üret"
    echo -e "${GLOW}2${NC}) Base64 encode/decode"
    echo -e "${GLOW}3${NC}) URL encode/decode"
    echo -e "${GLOW}4${NC}) JSON güzelleştir"
    echo -e "${GLOW}5${NC}) Wordlist oluştur"
    echo -e "${GLOW}6${NC}) JWT decode"
    echo -e "${GLOW}7${NC}) HTML encode/decode"
    echo -e "${GLOW}8${NC}) UUID üretici"
    echo -e "${GLOW}0${NC}) Geri dön"
    read -p "> " c
    case $c in
      1)make_hash;;
      2)base64_tool;;
      3)url_tool;;
      4)json_pretty;;
      5)wordlist_generator;;
      6)jwt_decode;;
      7)html_tool;;
      8)uuid_gen;;
      0)break;;
      *) ;;
    esac
  done
}

# ====================================================
# MAIN MENU
# ====================================================

main_menu() {
  while true; do
    banner
    echo -e "${GLOW}► MAIN MENU${NC}"
    echo -e "${DIM}────────────────────────────────────────────${NC}"
    echo -e "${GLOW}1${NC}) Sistem & Log Modülü"
    echo -e "${GLOW}2${NC}) Ağ & Nmap Modülü"
    echo -e "${GLOW}3${NC}) OSINT & Recon Modülü"
    echo -e "${GLOW}4${NC}) Hacker Lab"
    echo -e "${GLOW}0${NC}) Çıkış"
    read -p "> " c
    case $c in
      1)module_system_logs;;
      2)module_network_nmap;;
      3)module_osint_recon;;
      4)module_hacker_lab;;
      0)exit 0;;
      *) ;;
    esac
  done
}

main_menu
