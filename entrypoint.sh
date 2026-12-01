[Cancer666]
#!/bin/bash
# entrypoint.sh

# Cek apakah ROOT_PASSWORD di-set dari Railway
if [ -z "$ROOT_PASSWORD" ]; then
    echo "❌ ERROR: Variabel ROOT_PASSWORD belum di-set di Railway!"
    exit 1
fi

# Set password root
echo "root:$ROOT_PASSWORD" | chpasswd

# Jalanin SSH server
echo "✅ Sajo666 VPS Ready. SSH server jalan."
/usr/sbin/sshd -D
