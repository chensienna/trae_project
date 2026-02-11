# 完整的Node.js环境配置脚本
# 以管理员身份运行此脚本以确保权限足够

Write-Host "========================================"
Write-Host "Node.js环境配置脚本"
Write-Host "========================================"
Write-Host ""

# Node.js安装路径
$nodePath = "C:\Program Files\nodejs"

# 检查Node.js是否存在
Write-Host "检查Node.js安装..."
if (!(Test-Path "$nodePath\node.exe")) {
    Write-Host "错误: 找不到Node.js安装文件，请检查安装路径是否正确。"
    Write-Host "默认安装路径: $nodePath"
    exit 1
}

Write-Host "找到Node.js安装: $nodePath"
Write-Host ""

# 检查PATH环境变量
Write-Host "检查PATH环境变量..."
$currentPath = [Environment]::GetEnvironmentVariable("PATH", "Machine")

# 检查Node.js路径是否已经在PATH中
if ($currentPath -like "*$nodePath*") {
    Write-Host "Node.js路径已经存在于PATH环境变量中。"
} else {
    Write-Host "Node.js路径不在PATH环境变量中，正在添加..."
    
    try {
        # 添加Node.js路径到PATH环境变量
        $newPath = "$currentPath;$nodePath"
        [Environment]::SetEnvironmentVariable("PATH", $newPath, "Machine")
        Write-Host "成功添加Node.js路径到PATH环境变量!"
    } catch {
        Write-Host "错误: 无法修改环境变量，请以管理员身份运行此脚本。"
        Write-Host "错误详情: $_"
        exit 1
    }
}

Write-Host ""

# 刷新环境变量并验证配置
Write-Host "刷新环境变量并验证配置..."
try {
    # 刷新当前会话的PATH
    $env:PATH = [Environment]::GetEnvironmentVariable("PATH", "Machine") + ";" + [Environment]::GetEnvironmentVariable("PATH", "User")
    
    # 测试node命令
    Write-Host "正在测试node -v命令..."
    $nodeVersion = node -v
    Write-Host "✓ 成功! Node.js版本: $nodeVersion"
    Write-Host ""
    Write-Host "配置完成! 现在您可以在任何位置使用node命令了。"
} catch {
    Write-Host "错误: 无法在当前会话中运行node命令。"
    Write-Host "错误详情: $_"
    Write-Host ""
    Write-Host "尝试使用完整路径运行..."
    
    try {
        $nodeVersion = & "$nodePath\node.exe" -v
        Write-Host "✓ 使用完整路径成功! Node.js版本: $nodeVersion"
        Write-Host ""
        Write-Host "配置已完成，但需要重新打开PowerShell窗口才能使用node命令。"
    } catch {
        Write-Host "错误: 即使使用完整路径也无法运行Node.js。"
        Write-Host "错误详情: $_"
        exit 1
    }
}

Write-Host ""
Write-Host "========================================"
Write-Host "配置完成!"
Write-Host "========================================"
Write-Host "提示: 如果配置后仍然无法使用node命令，请重新启动计算机以确保环境变量更改生效。"