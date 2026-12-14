#!/bin/bash
# One schema per system. Runs once, when the MySQL volume is first created.
set -euo pipefail
mysql -uroot -p"${MYSQL_ROOT_PASSWORD}" <<SQL
CREATE DATABASE IF NOT EXISTS vnp_map        CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS vnp_moderation CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS vnp_appeal     CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS vnp_report     CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
GRANT ALL PRIVILEGES ON vnp_map.*        TO '${MYSQL_USER}'@'%';
GRANT ALL PRIVILEGES ON vnp_moderation.* TO '${MYSQL_USER}'@'%';
GRANT ALL PRIVILEGES ON vnp_appeal.*     TO '${MYSQL_USER}'@'%';
GRANT ALL PRIVILEGES ON vnp_report.*     TO '${MYSQL_USER}'@'%';
FLUSH PRIVILEGES;
SQL
