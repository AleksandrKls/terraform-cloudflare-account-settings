resource "cloudflare_account_member" "member" {
  for_each = var.account_members

  account_id = var.account_id
  email      = each.value.email
  roles      = each.value.roles
  status     = each.value.status
}