: "${SANDBOX_PORT_FQDN:?Run the migrated FQDN step first}"

nslookup "${SANDBOX_PORT_FQDN}"
curl -i --max-time 40 "https://${SANDBOX_PORT_FQDN}" | sed -n '1,20p'
