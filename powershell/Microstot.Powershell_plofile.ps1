# 現在のユーザー、現在のホスト - $PROFILE
# 現在のユーザー、現在のホスト - $PROFILE.CurrentUserCurrentHost
# 現在のユーザー、すべてのホスト - $PROFILE.CurrentUserAllHosts
# すべてのユーザー、現在のホスト - $PROFILE.AllUsersCurrentHost
# すべてのユーザー、すべてのホスト - $PROFILE.AllUsersAllHosts

# Powershell のコンソール出力を UTF-8 に変換する
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new()

# git コマンドをラップし、git コマンド結果を標準出力に流す
function git {
    $gitExe = (Get-Command git.exe -ErrorAction Stop).Source 
    & $gitExe @args 2>&1 | Out-Default
}

# トランスクリプトの開始
$date = Get-Date -Format "yyyyMMdd" 
$time = Get-Date -Format "HHmmss"
$path = "${time}.log";
Start-Transcript -Path "C:/logs/${date}/${path}"

function prompt {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    # ログ出力
    "[${timestamp}] PS $($executionContext.SessionState.Path.CurrentLocation)>" | Out-Default -Transcript > $null

    # 画面出力
    $host.UI.Write("PS $($executionContext.SessionState.Path.CurrentLocation)>")
    return " "
}


# コマンド実行時の挙動を書き換える
Set-PSReadLineKeyHandler -Key Enter -ScriptBlock {
    # コマンドを実行
    [Microsoft.PowerShell.PSConsoleReadLine]::AcceptLine() > $null

    # prompt を実行
    [Microsoft.PowerShell.PSConsoleReadLine]::InvokePrompt()
}