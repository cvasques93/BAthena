<# 
.SYNOPSIS
    Traduz TODOS os arquivos de configuração do BAthena para PT-BR
.DESCRIPTION
    Processa .conf, .yml, .txt, .md mantendo estrutura mas traduzindo textos
    Cria backup antes de modificar
.NOTES
    Use com cuidado - modifica arquivos em massa
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$RootPath = ".\models",
    
    [Parameter(Mandatory=$false)]
    [string]$BackupPath = ".\models_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')",
    
    [Parameter(Mandatory=$false)]
    [switch]$Force,
    
    [Parameter(Mandatory=$false)]
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

# Dicionário técnico PT-BR
$TechDictionary = @{
    "Server" = "Servidor"
    "Client" = "Cliente"
    "Database" = "Banco de Dados"
    "Configuration" = "Configuração"
    "Settings" = "Configurações"
    "Options" = "Opções"
    "Parameters" = "Parâmetros"
    "Variables" = "Variáveis"
    "Constants" = "Constantes"
    "IP Address" = "Endereço IP"
    "Port" = "Porta"
    "Host" = "Host"
    "Localhost" = "Localhost"
    "Connection" = "Conexão"
    "Socket" = "Socket"
    "Protocol" = "Protocolo"
    "Packet" = "Pacote"
    "Packet Version" = "Versão do Pacote"
    "Login" = "Login"
    "Password" = "Senha"
    "Username" = "Usuário"
    "Account" = "Conta"
    "Authentication" = "Autenticação"
    "Session" = "Sessão"
    "Cookie" = "Cookie"
    "Token" = "Token"
    "Encryption" = "Criptografia"
    "Hash" = "Hash"
    "Salt" = "Salt"
    "MySQL" = "MySQL"
    "SQL" = "SQL"
    "Table" = "Tabela"
    "Column" = "Coluna"
    "Row" = "Linha"
    "Primary Key" = "Chave Primária"
    "Foreign Key" = "Chave Estrangeira"
    "Index" = "Índice"
    "Query" = "Consulta"
    "Transaction" = "Transação"
    "Character" = "Personagem"
    "Job" = "Classe"
    "Class" = "Classe"
    "Level" = "Level"
    "Base Level" = "Level Base"
    "Job Level" = "Level de Classe"
    "Experience" = "Experiência"
    "Exp" = "Exp"
    "Stat" = "Status"
    "Stats" = "Status"
    "Str" = "For"
    "Agi" = "Agi"
    "Vit" = "Vit"
    "Int" = "Int"
    "Dex" = "Des"
    "Luk" = "Sor"
    "Status Point" = "Ponto de Status"
    "Skill Point" = "Ponto de Habilidade"
    "HP" = "HP"
    "SP" = "SP"
    "Max HP" = "HP Máximo"
    "Max SP" = "SP Máximo"
    "Item" = "Item"
    "Items" = "Itens"
    "Inventory" = "Inventário"
    "Cart" = "Carrinho"
    "Storage" = "Armazém"
    "Guild Storage" = "Armazém da Guilda"
    "Equipment" = "Equipamento"
    "Weapon" = "Arma"
    "Armor" = "Armadura"
    "Shield" = "Escudo"
    "Helmet" = "Elmo"
    "Boots" = "Botas"
    "Gloves" = "Luvas"
    "Ring" = "Anel"
    "Pendant" = "Pingente"
    "Card" = "Carta"
    "Enchant" = "Encantamento"
    "Refine" = "Refino"
    "Upgrade" = "Melhoria"
    "Slot" = "Slot"
    "Weight" = "Peso"
    "Max Weight" = "Peso Máximo"
    "Skill" = "Habilidade"
    "Skills" = "Habilidades"
    "Cast Time" = "Tempo de Conjuração"
    "Cooldown" = "Recarga"
    "Range" = "Alcance"
    "Area of Effect" = "Área de Efeito"
    "Target" = "Alvo"
    "Buff" = "Buff"
    "Debuff" = "Debuff"
    "Passive" = "Passiva"
    "Active" = "Ativa"
    "Trigger" = "Gatilho"
    "Attack" = "Ataque"
    "Defense" = "Defesa"
    "Damage" = "Dano"
    "Critical" = "Crítico"
    "Hit" = "Acerto"
    "Miss" = "Erro"
    "Flee" = "Fuga"
    "Perfect Dodge" = "Esquiva Perfeita"
    "Critical Rate" = "Taxa de Crítico"
    "Aspd" = "Velocidade de Ataque"
    "Walk Speed" = "Velocidade de Caminhada"
    "Monster" = "Monstro"
    "Mob" = "Mob"
    "MVP" = "MVP"
    "Spawn" = "Spawn"
    "Respawn" = "Respawn"
    "Drop" = "Drop"
    "Drop Rate" = "Taxa de Drop"
    "Loot" = "Saque"
    "Aggressive" = "Agressivo"
    "Element" = "Elemento"
    "Race" = "Raça"
    "Size" = "Tamanho"
    "Boss" = "Chefe"
    "Minion" = "Lacaio"
    "Map" = "Mapa"
    "Maps" = "Mapas"
    "Warp" = "Teleporte"
    "Portal" = "Portal"
    "Coordinates" = "Coordenadas"
    "Dungeon" = "Masmorra"
    "Field" = "Campo"
    "Town" = "Cidade"
    "City" = "Cidade"
    "Guild Dungeon" = "Masmorra da Guilda"
    "Instance" = "Instância"
    "Guild" = "Guilda"
    "Party" = "Party"
    "Guild Master" = "Mestre da Guilda"
    "Guild Leader" = "Líder da Guilda"
    "Member" = "Membro"
    "Ally" = "Aliado"
    "Enemy" = "Inimigo"
    "WoE" = "GvG"
    "War of Emperium" = "Guerra do Emperium"
    "Castle" = "Castelo"
    "Economy" = "Economia"
    "Tax" = "Imposto"
    "Rate" = "Taxa"
    "Rates" = "Taxas"
    "Base Exp Rate" = "Taxa de Exp Base"
    "Job Exp Rate" = "Taxa de Exp de Classe"
    "Item Rate" = "Taxa de Item"
    "Card Rate" = "Taxa de Carta"
    "Mvp Rate" = "Taxa de MVP"
    "Zeny Rate" = "Taxa de Zeny"
    "Penalty" = "Penalidade"
    "Death Penalty" = "Penalidade de Morte"
    "Experience Penalty" = "Penalidade de Experiência"
    "Item Penalty" = "Penalidade de Item"
    "Log" = "Log"
    "Log File" = "Arquivo de Log"
    "Debug" = "Depuração"
    "Warning" = "Aviso"
    "Error" = "Erro"
    "Info" = "Informação"
    "Notice" = "Notícia"
    "Console" = "Console"
    "Timestamp" = "Timestamp"
    "Format" = "Formato"
    "Memory" = "Memória"
    "CPU" = "CPU"
    "Thread" = "Thread"
    "Process" = "Processo"
    "Cache" = "Cache"
    "Buffer" = "Buffer"
    "Queue" = "Fila"
    "Timeout" = "Tempo Limite"
    "Interval" = "Intervalo"
    "Delay" = "Atraso"
    "Optimization" = "Otimização"
    "Security" = "Segurança"
    "Ban" = "Banir"
    "Unban" = "Desbanir"
    "Kick" = "Expulsar"
    "Jail" = "Prender"
    "Mute" = "Silenciar"
    "Block" = "Bloquear"
    "Whitelist" = "Lista Branca"
    "Blacklist" = "Lista Negra"
    "GM" = "GM"
    "Admin" = "Admin"
    "Permission" = "Permissão"
    "Group" = "Grupo"
    "Event" = "Evento"
    "Events" = "Eventos"
    "Schedule" = "Agenda"
    "Timer" = "Timer"
    "Condition" = "Condição"
    "Action" = "Ação"
    "NPC" = "NPC"
    "Script" = "Script"
    "Command" = "Comando"
    "Atcommand" = "Atcommand"
    "Variable" = "Variável"
    "Array" = "Array"
    "Function" = "Função"
    "Label" = "Label"
    "Goto" = "Goto"
    "If" = "Se"
    "Else" = "Senão"
    "Endif" = "FimSe"
    "While" = "Enquanto"
    "Do" = "Faça"
    "Return" = "Retorne"
    "Call" = "Chame"
    "Set" = "Defina"
    "Get" = "Obtenha"
    "File" = "Arquivo"
    "Directory" = "Diretório"
    "Folder" = "Pasta"
    "Path" = "Caminho"
    "Import" = "Importar"
    "Include" = "Incluir"
    "Export" = "Exportar"
    "Backup" = "Backup"
    "Restore" = "Restaurar"
    "Enable" = "Ativar"
    "Disable" = "Desativar"
    "Enabled" = "Ativado"
    "Disabled" = "Desativado"
    "On" = "Ligado"
    "Off" = "Desligado"
    "Yes" = "Sim"
    "No" = "Não"
    "True" = "Verdadeiro"
    "False" = "Falso"
    "Default" = "Padrão"
    "Custom" = "Personalizado"
    "Auto" = "Automático"
    "Manual" = "Manual"
    "Value" = "Valor"
    "Minimum" = "Mínimo"
    "Maximum" = "Máximo"
    "Limit" = "Limite"
    "Count" = "Contagem"
    "Amount" = "Quantidade"
    "Percentage" = "Porcentagem"
    "Ratio" = "Proporção"
    "Multiplier" = "Multiplicador"
    "Divisor" = "Divisor"
    "Time" = "Tempo"
    "Duration" = "Duração"
    "Second" = "Segundo"
    "Minute" = "Minuto"
    "Hour" = "Hora"
    "Day" = "Dia"
    "Week" = "Semana"
    "Month" = "Mês"
    "Year" = "Ano"
    "Millisecond" = "Milissegundo"
    "Microsecond" = "Microssegundo"
    "Version" = "Versão"
    "Build" = "Build"
    "Release" = "Lançamento"
    "Update" = "Atualização"
    "Patch" = "Patch"
    "Fix" = "Correção"
    "Bug" = "Bug"
    "Feature" = "Funcionalidade"
    "Option" = "Opção"
    "Choice" = "Escolha"
    "Select" = "Selecionar"
    "List" = "Lista"
    "Menu" = "Menu"
    "Window" = "Janela"
    "Dialog" = "Diálogo"
    "Message" = "Mensagem"
    "Text" = "Texto"
    "String" = "String"
    "Integer" = "Inteiro"
    "Float" = "Decimal"
    "Boolean" = "Booleano"
    "Null" = "Nulo"
    "Empty" = "Vazio"
    "Full" = "Cheio"
    "Available" = "Disponível"
    "Unavailable" = "Indisponível"
    "Required" = "Obrigatório"
    "Optional" = "Opcional"
}

function Translate-Text {
    param([string]$Text)
    
    if ([string]::IsNullOrWhiteSpace($Text)) { return $Text }
    
    $Result = $Text
    
    foreach ($Entry in $TechDictionary.GetEnumerator()) {
        $Pattern = '\b' + [regex]::Escape($Entry.Key) + '\b'
        $Result = [System.Text.RegularExpressions.Regex]::Replace($Result, $Pattern, $Entry.Value, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
    }
    
    $CommonTranslations = @{
        'Configuration File' = 'Arquivo de Configuração'
        'Default Value' = 'Valor Padrão'
        'Example' = 'Exemplo'
        'Note' = 'Nota'
        'Warning' = 'Aviso'
        'Important' = 'Importante'
        'See also' = 'Veja também'
        'Reference' = 'Referência'
        'Documentation' = 'Documentação'
        'Portuguese' = 'Português'
        'Brazil' = 'Brasil'
        'Brazilian' = 'Brasileiro'
        'English' = 'Inglês'
        'Language' = 'Idioma'
        'Locale' = 'Localidade'
        'Timezone' = 'Fuso Horário'
        'UTC' = 'UTC'
        'GMT' = 'GMT'
        'Local' = 'Local'
        'Remote' = 'Remoto'
        'Internal' = 'Interno'
        'External' = 'Externo'
        'Public' = 'Público'
        'Private' = 'Privado'
        'Static' = 'Estático'
        'Dynamic' = 'Dinâmico'
        'Constant' = 'Constante'
        'Input' = 'Entrada'
        'Output' = 'Saída'
        'Read' = 'Leitura'
        'Write' = 'Escrita'
        'Execute' = 'Executar'
        'Run' = 'Rodar'
        'Start' = 'Iniciar'
        'Stop' = 'Parar'
        'Restart' = 'Reiniciar'
        'Reload' = 'Recarregar'
        'Refresh' = 'Atualizar'
        'Install' = 'Instalar'
        'Uninstall' = 'Desinstalar'
        'Clean' = 'Limpar'
        'Build' = 'Compilar'
        'Compile' = 'Compilar'
        'Library' = 'Biblioteca'
        'Module' = 'Módulo'
        'Extension' = 'Extensão'
        'Hotfix' = 'Hotfix'
    }
    
    foreach ($Entry in $CommonTranslations.GetEnumerator()) {
        $Pattern = '\b' + [regex]::Escape($Entry.Key) + '\b'
        $Result = [System.Text.RegularExpressions.Regex]::Replace($Result, $Pattern, $Entry.Value, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
    }
    
    return $Result
}

function Translate-ConfigContent {
    param(
        [string]$Content,
        [string]$FileName
    )
    
    $Lines = $Content -split "`n"
    $TranslatedLines = @()
    
    foreach ($Line in $Lines) {
        $TranslatedLine = $Line
        
        # Preserva linhas vazias
        if ([string]::IsNullOrWhiteSpace($Line)) {
            $TranslatedLines += $Line
            continue
        }
        
        # Shebang
        if ($Line -match '^#!') {
            $TranslatedLines += $Line
            continue
        }
        
        # Import/Include - mantém caminho
        if ($Line -match '^\s*(import|include|import-tmpl)\s*:') {
            $TranslatedLines += $Line
            continue
        }
        
        # Caminhos e credenciais - mantém
        if ($Line -match '^\s*(db_path|log_filepath|console_log_filepath|inter_log_filename|motd_txt|charhelp_txt|channel_conf|inter_server_conf|userid|passwd|login_server_id|login_server_pw|char_server_id|char_server_pw|map_server_id|map_server_pw|web_server_id|web_server_pw|log_db_id|log_db_pw|ipban_db_id|ipban_db_pw|login_server_ip|char_server_ip|map_server_ip|web_server_ip|log_db_ip|ipban_db_ip|login_ip|char_ip|map_ip|bind_ip|login_port|char_port|map_port|login_server_port|char_server_port|map_server_port|web_server_port|log_db_port|ipban_db_port|server_name|wisp_server_name|unknown_char_name|default_map|timestamp_format)\s*:') {
            $TranslatedLines += $Line
            continue
        }
        
        # Comentários #
        if ($Line -match '^(\s*#\s*)(.*)$') {
            $Prefix = $matches[1]
            $Content = $matches[2]
            $TranslatedContent = Translate-Text -Text $Content
            $TranslatedLines += $Prefix + $TranslatedContent
            continue
        }
        
        # Comentários //
        if ($Line -match '^(\s*//\s*)(.*)$') {
            $Prefix = $matches[1]
            $Content = $matches[2]
            $TranslatedContent = Translate-Text -Text $Content
            $TranslatedLines += $Prefix + $TranslatedContent
            continue
        }
        
        # Linhas key: value
        if ($Line -match '^(\s*)(\S+)\s*:\s*(.+)$') {
            $Indent = $matches[1]
            $Key = $matches[2]
            $Value = $matches[3].Trim()
            
            # Traduz chave
            $TranslatedKey = $Key
            if ($TechDictionary.ContainsKey($Key)) {
                $TranslatedKey = $TechDictionary[$Key]
            }
            
            # Traduz valor
            $TranslatedValue = $Value
            
            # String entre aspas
            if ($Value -match '^"(.+)"$') {
                $Inner = $matches[1]
                $TranslatedInner = Translate-Text -Text $Inner
                $TranslatedValue = '"' + $TranslatedInner + '"'
            }
            elseif ($Value -match "^'(.+)'$") {
                $Inner = $matches[1]
                $TranslatedInner = Translate-Text -Text $Inner
                $TranslatedValue = "'" + $TranslatedInner + "'"
            }
            # Booleanos
            elseif ($Value -match '^(on|off|yes|no|true|false|enabled|disabled)$') {
                switch ($Value.ToLower()) {
                    'on' { $TranslatedValue = 'ligado' }
                    'off' { $TranslatedValue = 'desligado' }
                    'yes' { $TranslatedValue = 'sim' }
                    'no' { $TranslatedValue = 'não' }
                    'true' { $TranslatedValue = 'verdadeiro' }
                    'false' { $TranslatedValue = 'falso' }
                    'enabled' { $TranslatedValue = 'ativado' }
                    'disabled' { $TranslatedValue = 'desativado' }
                }
            }
            # Números e hex - mantém
            elseif ($Value -match '^\d+$') { }
            elseif ($Value -match '^(0x[0-9A-Fa-f]+|\d+\.\d+)$') { }
            else {
                $TranslatedValue = Translate-Text -Text $Value
            }
            
            $TranslatedLine = $Indent + $TranslatedKey + ': ' + $TranslatedValue
            $TranslatedLines += $TranslatedLine
            continue
        }
        
        # Linha não reconhecida - traduz texto solto
        $TranslatedLine = Translate-Text -Text $Line
        $TranslatedLines += $TranslatedLine
    }
    
    return $TranslatedLines -join "`n"
}

# ============================================
# EXECUÇÃO PRINCIPAL
# ============================================

Write-Host "=== Tradutor Total PT-BR para BAthena ===" -ForegroundColor Cyan
Write-Host "Diretório: $RootPath" -ForegroundColor Green

if (-not (Test-Path $RootPath)) {
    Write-Error "Diretório não encontrado: $RootPath"
    exit 1
}

# Cria backup
if (-not $DryRun) {
    Write-Host "Criando backup em: $BackupPath" -ForegroundColor Yellow
    Copy-Item -Path $RootPath -Destination $BackupPath -Recurse -Force
    Write-Host "Backup concluído!" -ForegroundColor Green
}

# Extensões a processar
$Extensions = @('*.conf', '*.yml', '*.yaml', '*.txt', '*.md', '*.cfg', '*.ini')
$Files = @()

foreach ($Ext in $Extensions) {
    $Files += Get-ChildItem -Path $RootPath -Recurse -Filter $Ext -File
}

Write-Host "Encontrados $($Files.Count) arquivos para processar" -ForegroundColor Cyan

$Processed = 0
$Errors = 0

foreach ($File in $Files) {
    try {
        $Content = Get-Content -Path $File.FullName -Raw -Encoding UTF8
        
        # Pula arquivos muito grandes (>1MB)
        if ($File.Length -gt 1048576) {
            Write-Host "Pulando arquivo grande: $($File.FullName) ($($File.Length) bytes)" -ForegroundColor Gray
            continue
        }
        
        $TranslatedContent = Translate-ConfigContent -Content $Content -FileName $File.Name
        
        if ($TranslatedContent -ne $Content) {
            if (-not $DryRun) {
                Set-Content -Path $File.FullName -Value $TranslatedContent -Encoding UTF8
            }
            $Processed++
            
            if ($Processed % 50 -eq 0) {
                Write-Host "Processados: $Processed / $($Files.Count)" -ForegroundColor Green
            }
        }
        
    } catch {
        Write-Error "Erro em $($File.FullName): $_"
        $Errors++
    }
}

Write-Host "`n=== RESUMO ===" -ForegroundColor Cyan
Write-Host "Arquivos modificados: $Processed" -ForegroundColor Green
Write-Host "Erros: $Errors" -ForegroundColor Red

if ($DryRun) {
    Write-Host "`nExecute sem -DryRun para aplicar." -ForegroundColor Yellow
} else {
    Write-Host "`nBackup salvo em: $BackupPath" -ForegroundColor Yellow
    Write-Host "Para restaurar: Copy-Item $BackupPath\* $RootPath -Recurse -Force" -ForegroundColor Gray
}