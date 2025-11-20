set -e

echo "=== 1. Set DNS cepat ==="
cat <<EOF > /etc/resolv.conf
nameserver 1.1.1.1
nameserver 8.8.8.8
EOF
echo "DNS telah diubah menjadi 1.1.1.1 dan 8.8.8.8"

echo "=== 2. Nonaktifkan IPv6 ==="
cat <<EOF >> /etc/sysctl.conf
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
EOF
sysctl -p
echo "IPv6 dinonaktifkan"

echo "=== 3. Optimasi apt ==="
cat <<EOF > /etc/apt/apt.conf.d/99fix
Acquire::http::Pipeline-Depth "0";
Acquire::http::Timeout "10";
EOF
echo "APT pipeline dan timeout dioptimasi"

echo "=== 4. Nonaktifkan download Translation-en ==="
echo 'Acquire::Languages "none";' | tee /etc/apt/apt.conf.d/99no-translations
echo "Translation-en dinonaktifkan"

echo "=== 5. Update package list ==="
apt update

echo "=== VPS NAT dioptimasi. Selesai! ==="
