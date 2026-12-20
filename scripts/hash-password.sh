#!/bin/sh
# Tạo bcrypt hash cho N8N_INSTANCE_OWNER_PASSWORD_HASH
# Dùng: ./scripts/hash-password.sh 'MatKhauMoi123'
set -eu
[ $# -eq 1 ] || { echo "Dùng: $0 '<password>'" >&2; exit 1; }
docker run --rm -e P="$1" -w /usr/local/lib/node_modules/n8n --entrypoint node \
  docker.n8n.io/n8nio/n8n:latest -e \
  "const b=require(require.resolve('bcryptjs',{paths:[process.cwd()+'/node_modules/.pnpm/node_modules']}));console.log(b.hashSync(process.env.P,10))"
