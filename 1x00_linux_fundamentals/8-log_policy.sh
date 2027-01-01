#!/bin/bash

chown root:$2 $1
chmod g+s $1
chmod o-rwx $1

cat > /etc/logrotate.d/app << EOF
$1/*.log {
    daily
    rotate 7
    missingok
    notifempty
    create 0640 root $2
}
EOF

chmod 644 /etc/logrotate.d/app

