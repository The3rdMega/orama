output "orama_azure_put_url" {
  value = "https://${azurerm_linux_function_app.funcdeploy-linux.default_hostname}/api/align"
}