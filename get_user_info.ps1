# PowerShell脚本：获取当前用户信息
# 获取当前用户信息
$currentUserInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()

# 输出用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $($currentUserInfo.Name)"
Write-Host "用户类型: $($currentUserInfo.UserType)"
Write-Host "身份验证类型: $($currentUserInfo.AuthenticationType)"
Write-Host "是否为管理员: $(if ([System.Security.Principal.WindowsPrincipal]::new($currentUserInfo).IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)) { '是' } else { '否' })"

# 也可以使用其他方法获取用户信息
Write-Host "`n使用环境变量获取的信息："
Write-Host "用户名: $env:USERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户配置文件路径: $env:USERPROFILE"
Write-Host "计算机名: $env:COMPUTERNAME"