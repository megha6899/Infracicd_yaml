module "rg" {
  source = "../../module/rg"
  rg     = var.rg
}


module "vnet" {
  source     = "../../module/vnet"
  depends_on = [module.rg]
  vnet       = var.vnet
}

module "kv" {
  source     = "../../module/kv"
  depends_on = [module.rg]
  key_vault  = var.key_vault
  secrets    = var.secrets
}

# ------------------------------------------------
# PUBLIC IPs (ONLY 3 WILL BE CREATED)
# pub1, pub2, lb_pip
# ------------------------------------------------
module "pip" {
  source     = "../../module/pip"
  depends_on = [module.rg]
  public_ip  = var.public_ip
}

module "nsg" {
  source     = "../../module/nsg"
  depends_on = [module.rg]
  nsg        = var.nsg
}

module "nic" {
  source     = "../../module/nic"
  depends_on = [module.vnet, module.pip]
  nics       = var.nics

  # ONLY attach from already-created PIPs
  pip_ids = module.pip.pip_ids
}

module "nic_nsg_assoc" {
  source      = "../../module/nic_nsg_assoc"
  depends_on  = [module.nsg, module.nic]
  nic_nsg_ids = var.nic_nsg_ids
}

module "vm" {
  source     = "../../module/vm"
  depends_on = [module.rg, module.kv, module.pip, module.nic, module.nsg]

  vm         = var.vm
  kv_name    = module.kv.kv_name["kv1"]
  kv_rg_name = module.kv.kv_rg_name["kv1"]
}

module "sql" {
  source     = "../../module/sql"
  depends_on = [module.rg, module.kv]

  server     = var.server
  kv_name    = module.kv.kv_name["kv1"]
  kv_rg_name = module.kv.kv_rg_name["kv1"]
}

module "db" {
  source     = "../../module/db"
  depends_on = [module.sql]

  db         = var.db
  server_ids = module.sql.server_ids
}

# =================================================
# LOAD BALANCER (USES EXISTING lb_pip ONLY)
# =================================================
module "loadbalancer" {
  source     = "../../module/loadBalancer/lb"
  depends_on = [module.rg, module.pip]

  lb      = var.lb
  // pip_ids = module.pip.pip_ids
}

module "backendaddresspool" {
  source       = "../../module/loadBalancer/backend_address_pool"
  depends_on   = [module.loadbalancer]
  backend_pool = var.backend_pool
}

module "nic_bp_association" {
  source             = "../../module/loadBalancer/nic_bp_association"
  depends_on         = [module.backendaddresspool, module.nic]
  nic_bp_association = var.nic_bp_association
}

module "lb_health_probe" {
  source     = "../../module/loadBalancer/lb_probe"
  depends_on = [module.loadbalancer]
  lb_probe   = var.lb_probe
}

module "lb_rule" {
  source       = "../../module/loadBalancer/lb_rule"
  depends_on   = [module.lb_health_probe]
  lb_rule      = var.lb_rule
  lb_probe_ids = module.lb_health_probe.lb_probe_ids
}
