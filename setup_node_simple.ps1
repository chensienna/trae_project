# 简化的Node.js环境配置脚本
Write-Host "Node.js环境配置开始..."

# Node.js安装路径
$nodePath = "C:\Program Files\nodejs"

# 检查Node.js是否存在
if (Test-Path "$nodePath\node.exe") {
    Write-Host "找到Node.js: $nodePath"
    
    # 检查PATH环境变量
    $currentPath = [Environment]::GetEnvironmentVariable("PATH", "Machine")
    
    if ($currentPath -like "*$nodePath*") {
        Write-Host "Node.js路径已在PATH中"
    } else {
        Write-Host "添加Node.js路径到PATH..."
        $newPath = "$currentPath;$nodePath"
        [Environment]::SetEnvironmentVariable("PATH", $newPath, "Machine")
        Write-Host "添加成功!"
    }
    
    # 刷新PATH并测试
    $env:PATH = [Environment]::GetEnvironmentVariable("PATH", "Machine")
    Write-Host "测试node命令..."
    try {
        $result = & "$nodePath\node.exe" -v
        Write-Host "成功! Node版本: $result"
    } catch {
        Write-Host "测试失败: $_"
    }
} else {
    Write-Host "未找到Node.js安装"
}

Write-Host "配置完成!"