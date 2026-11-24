# gd-child-lb: Azure Load Balancer Terraform Module

This child module creates and manages Azure Load Balancers (Standard SKU) with frontend IP configurations, backend pools, and health probes.

Part of the **Azure Parent–Child Infrastructure Architecture** under GitHub account `gauravdubey5`.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `load_balancers` | Mapping of load balancer configurations | `any` | `{}` | yes |

## Outputs

| Name | Description |
|------|-------------|
| `load_balancers` | The created Load Balancers |
| `backend_pools` | The created Backend Address Pools |
