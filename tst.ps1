# Get cluster name
$cluster = Get-Cluster
Write-Host "Cluster Name: $($cluster.Name)"
Write-Host "Cluster State: $($cluster.State)"
Write-Host "Quorum Type: $($cluster.QuorumType)"
Write-Host "Cluster Version: $($cluster.Version)"
Write-Host "`n"

# Get node status
Write-Host "Cluster Nodes:"
Get-ClusterNode | Format-Table Name, State, NodeWeight

Write-Host "`nCluster Groups:"
Get-ClusterGroup | Format-Table Name, State, OwnerNode
