# PowerShell脚本：生成随机命名的.ps1文件并保存用户信息脚本

# 生成随机文件名
$randomFileName = "user_info_" + (Get-Random -Maximum 99999) + ".ps1"
$fullPath = Join-Path $PWD $randomFileName

# 用户信息脚本内容
$userInfoScript = @'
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
'@

# 将脚本内容写入随机命名的文件
Set-Content -Path $fullPath -Value $userInfoScript

Write-Host "用户信息脚本已保存到: $fullPath"