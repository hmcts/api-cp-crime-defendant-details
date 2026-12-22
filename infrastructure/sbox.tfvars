api_mgmt_rg   = "rg-sps-platform-sbox"
api_mgmt_name = "sps-api-mgmt-sbox"

# Where consumer subscription keys are stored (subscriptions.tf).
subscription_key_vault_name = "kvspsplatformsbox"

apim_product = {
  name                          = "cp-crime-defendant-details"
  subscription_required         = true
  subscriptions_limit           = 20
  approval_required             = false
  published                     = true
  product_access_control_groups = ["developers", "administrators", "guests"]
}

entra_tenant_id = "d44f885c-4fac-47bf-afde-d7d861ec4d7b"
entra_client_id = "b7429f5c-9600-46be-abd1-62c646941b5e"

apis = {
  defendantdetails = {
    openapi_spec_path = "../src/main/resources/openapi/openapi-spec.yml"
    display_name      = "Crime Defendant Details API (dl)"
    path              = "amp/dl"
    service_host      = "ccp-marketplace.dev.nl.cjscp"
    service_path      = "/dl"
    revision          = "1"
    # One API-scoped subscription per consumer, key stored in kvspsplatformsbox.
    consumers = ["amp-hmpps-client"]
  }
}

# APIM swaps the consumer's token for a CP token (shared token-exchange fragment), so the backend
# behind the CP oauth gateway accepts it.
token_exchange = {
  tenant_id = "e2995d11-9947-4e78-9de6-d44e0603518e" # CP nonlive (mdv)
  audience  = "b8818878-8917-46aa-8506-c85fad13891d" # spn_amp_api_dl_publisher (mdv)
  # "<external consumer client ID>" = "<backend-access app client ID>"
  client_map = {
    "378a2954-c99b-4f8d-a35b-e0e70ecd3ea5" = "6e2b811a-29f0-40a3-9af8-2ad42c62d0cd" # amp-test-external-client => amp-cpaccess-consumer-poc-sbox
    "e00d965d-b6f6-4e9a-8310-a45d3afd35ff" = "8907e6a8-bde5-471b-bbf4-5116e51e503e" # amp-hmpps-client => amp-cpaccess-hmpps-sbox
  }
}
