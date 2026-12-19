# What other apps on the Umbrel use to reach this node
export APP_CHEETAHCOIN_NODE_HOST="cheetahcoin-core_node_1"
export APP_CHEETAHCOIN_DATA_DIR="${EXPORTS_APP_DATA_DIR}/cheetahcoin"
export APP_CHEETAHCOIN_NETWORK="main"

# Cheetahcoin's own default ports, so the usual port-forwarding advice applies. RPC stays on
# the Umbrel network.
export APP_CHEETAHCOIN_P2P_PORT="8537"
export APP_CHEETAHCOIN_RPC_PORT="8536"
# ZeroMQ block and transaction notifications (hashblock, hashtx, rawblock, rawtx), on the
# Umbrel network only
export APP_CHEETAHCOIN_ZMQ_PORT="28536"

export APP_CHEETAHCOIN_RPC_USER="umbrel"
# From this app's own id, not ${app_entropy_identifier}: umbreld sources this file for each app
# that depends on this one, and there app_entropy_identifier names that app.
export APP_CHEETAHCOIN_RPC_PASS="$(derive_entropy "app-${EXPORTS_APP_ID}-seed-rpc-password")"
