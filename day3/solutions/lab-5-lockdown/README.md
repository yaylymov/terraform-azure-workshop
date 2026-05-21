# Lab 5 solution notes

This lab isn't really new code — it's a set of property flips applied to the
resources you already deployed in Lab 3. The reference patches are in
`main.tf` (commented out) so you can lift them into Lab 3's solution.

## Verification

```powershell
# From your laptop — should fail (DNS may still resolve, but TCP is blocked)
curl https://<your-kv>.vault.azure.net/

# From a VM inside the VNet — should resolve to a 10.x address
nslookup <your-kv>.vault.azure.net
```

## Common pitfalls

- Forgetting `bypass = "AzureServices"` blocks Defender for Cloud and audit pipelines.
- Disabling public access **before** you've configured a private endpoint locks
  Terraform itself out of the resource. Always do PE first, then lockdown.
