<# 
.SYNOPSIS
    Ferramenta para traduzir NPCs do BAthena para PT-BR
.DESCRIPTION
    Usa dicionário de termos comuns + API de tradução (opcional)
    para traduzir automaticamente arquivos .txt de NPCs
.NOTES
    Requer: PowerShell 5.1+
    Opcional: Chave Azure Translator / Google Translate / DeepL
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$SourcePath = ".\models\oldtimes\npc",
    
    [Parameter(Mandatory=$false)]
    [string]$DestPath = ".\models\oldtimes\npc_ptbr",
    
    [Parameter(Mandatory=$false)]
    [string]$DictionaryPath = ".\tools\npc_dictionary_ptbr.json",
    
    [Parameter(Mandatory=$false)]
    [string]$TranslatorAPI = "None",  # None, Azure, Google, DeepL
    
    [Parameter(Mandatory=$false)]
    [string]$APIKey = "",
    
    [Parameter(Mandatory=$false)]
    [switch]$Force,
    
    [Parameter(Mandatory=$false)]
    [switch]$DryRun,
    
    [Parameter(Mandatory=$false)]
    [int]$BatchSize = 50
)

$ErrorActionPreference = 'Stop'

# Carrega dicionário local
$Dictionary = @{}
if (Test-Path $DictionaryPath) {
    $Dictionary = Get-Content $DictionaryPath -Raw | ConvertFrom-Json
    Write-Host "Dicionário carregado: $($Dictionary.Count) entradas" -ForegroundColor Green
} else {
    Write-Warning "Dicionário não encontrado em $DictionaryPath"
    Write-Host "Criando dicionário básico..." -ForegroundColor Yellow
    $Dictionary = Create-BasicDictionary
    $Dictionary | ConvertTo-Json -Depth 5 | Set-Content $DictionaryPath -Encoding UTF8
}

# Encontra arquivos
$Files = Get-ChildItem $SourcePath -Recurse -Filter "*.txt" -File
Write-Host "Encontrados $($Files.Count) arquivos NPC" -ForegroundColor Cyan

if ($DryRun) {
    Write-Host "=== MODO DRY RUN - Nenhum arquivo será modificado ===" -ForegroundColor Yellow
}

$Translated = 0
$Skipped = 0
$Errors = 0

foreach ($File in $Files) {
    try {
        $RelativePath = $File.FullName.Substring($SourcePath.Length + 1)
        $DestFile = Join-Path $DestPath $RelativePath
        
        if (-not $Force -and (Test-Path $DestFile)) {
            $Skipped++
            continue
        }
        
        $Content = Get-Content $File.FullName -Raw -Encoding UTF8
        
        # Traduz
        $TranslatedContent = Translate-NPCContent -Content $Content -Dictionary $Dictionary -API $TranslatorAPI -Key $APIKey
        
        if (-not $DryRun) {
            $DestDir = Split-Path $DestFile -Parent
            if (-not (Test-Path $DestDir)) { New-Item -ItemType Directory -Path $DestDir | Out-Null }
            Set-Content -Path $DestFile -Value $TranslatedContent -Encoding UTF8
        }
        
        $Translated++
        
        if ($Translated % 100 -eq 0) {
            Write-Host "Progresso: $Translated / $($Files.Count)" -ForegroundColor Green
        }
        
    } catch {
        Write-Error "Erro em $($File.Name): $_"
        $Errors++
    }
}

Write-Host "`n=== RESUMO ===" -ForegroundColor Cyan
Write-Host "Traduzidos: $Translated" -ForegroundColor Green
Write-Host "Pulados (já existem): $Skipped" -ForegroundColor Yellow
Write-Host "Erros: $Errors" -ForegroundColor Red

if ($DryRun) {
    Write-Host "`nExecute sem -DryRun para aplicar as traduções." -ForegroundColor Yellow
}

function Create-BasicDictionary {
    return @{
        # Cumprimentos
        "Hello" = "Olá"
        "Hi there" = "Oi"
        "Welcome" = "Bem-vindo"
        "Goodbye" = "Tchau"
        "See you" = "Até mais"
        "Welcome to" = "Bem-vindo a"
        
        # Classes
        "Novice" = "Novato"
        "Swordsman" = "Espadachim"
        "Mage" = "Mago"
        "Archer" = "Arqueiro"
        "Acolyte" = "Acólito"
        "Merchant" = "Mercador"
        "Thief" = "Ladrão"
        "Knight" = "Cavaleiro"
        "Priest" = "Sacerdote"
        "Wizard" = "Feiticeiro"
        "Blacksmith" = "Ferreiro"
        "Hunter" = "Caçador"
        "Assassin" = "Assassino"
        "Crusader" = "Cruzado"
        "Monk" = "Monge"
        "Sage" = "Sábio"
        "Rogue" = "Renegado"
        "Alchemist" = "Alquimista"
        "Bard" = "Bardo"
        "Dancer" = "Dançarina"
        "Super Novice" = "Super Novato"
        
        # Transcendentes
        "High Novice" = "High Novice"
        "High Swordsman" = "Espadachim Alto"
        "High Mage" = "Mago Alto"
        "High Archer" = "Arqueiro Alto"
        "High Acolyte" = "Acólito Alto"
        "High Merchant" = "Mercador Alto"
        "High Thief" = "Ladrão Alto"
        "Lord Knight" = "Lorde Cavaleiro"
        "High Priest" = "Alto Sacerdote"
        "High Wizard" = "Alto Feiticeiro"
        "Whitesmith" = "Mestre Ferreiro"
        "Sniper" = "Atirador de Elite"
        "Assassin Cross" = "Assassino Cruzado"
        "Paladin" = "Paladino"
        "Champion" = "Campeão"
        "Professor" = "Professor"
        "Stalker" = "Espreitador"
        "Creator" = "Criador"
        "Clown" = "Palhaço"
        "Gypsy" = "Cigana"
        
        # Cidades/Mapas
        "Prontera" = "Prontera"
        "Geffen" = "Geffen"
        "Morroc" = "Morroc"
        "Payon" = "Payon"
        "Alberta" = "Alberta"
        "Izlude" = "Izlude"
        "Comodo" = "Comodo"
        "Yuno" = "Yuno" # Juno
        "Rachel" = "Rachel"
        "Veins" = "Veins"
        "Hugel" = "Hugel"
        
        # NPCs comuns
        "Kafra" = "Kafra"
        "Warper" = "Teleportador"
        "Healer" = "Curandeiro"
        "Refiner" = "Refinador"
        "Tool Dealer" = "Vendedor de Ferramentas"
        "Weapon Dealer" = "Vendedor de Armas"
        "Armor Dealer" = "Vendedor de Armaduras"
        "Item Shop" = "Loja de Itens"
        "Storage" = "Armazém"
        "Guild" = "Guilda"
        "Party" = "Party"
        
        # Ações
        "What do you need" = "O que você precisa"
        "How can I help" = "Como posso ajudar"
        "Come back" = "Volte sempre"
        "Thank you" = "Obrigado"
        "Please wait" = "Por favor, espere"
        "I can help you" = "Posso te ajudar"
        "Do you want" = "Você quer"
        "Are you sure" = "Tem certeza"
        "Yes" = "Sim"
        "No" = "Não"
        "OK" = "OK"
        "Cancel" = "Cancelar"
        "Next" = "Próximo"
        "Previous" = "Anterior"
        "Close" = "Fechar"
        
        # Mensagens de sistema
        "You don't have enough" = "Você não tem o suficiente"
        "You need" = "Você precisa"
        "Required" = "Necessário"
        "Level" = "Level"
        "Job Level" = "Level de Classe"
        "Base Level" = "Level Base"
        "Zeny" = "Zeny"
        "Item" = "Item"
        "Items" = "Itens"
        "Quest" = "Missão"
        "Quest completed" = "Missão completa"
        "Reward" = "Recompensa"
        "Experience" = "Experiência"
        "Skill" = "Habilidade"
        "Stat" = "Status"
        "Str" = "For"
        "Agi" = "Agi"
        "Vit" = "Vit"
        "Int" = "Int"
        "Dex" = "Des"
        "Luk" = "Sor"
        
        # Moedas/Valores
        "million" = "milhão"
        "billion" = "bilhão"
        "zeny" = "zeny"
        
        # Tempo
        "day" = "dia"
        "days" = "dias"
        "hour" = "hora"
        "hours" = "horas"
        "minute" = "minuto"
        "minutes" = "minutos"
        "second" = "segundo"
        "seconds" = "segundos"
        
        # Combate
        "Attack" = "Ataque"
        "Defense" = "Defesa"
        "Magic" = "Magia"
        "Physical" = "Físico"
        "Critical" = "Crítico"
        "Damage" = "Dano"
        "Heal" = "Cura"
        "Buff" = "Buff"
        "Debuff" = "Debuff"
        
        # Status
        "Poison" = "Veneno"
        "Stun" = "Atordoamento"
        "Sleep" = "Sono"
        "Stone" = "Petrificação"
        "Curse" = "Maldição"
        "Silence" = "Silêncio"
        "Blind" = "Cegueira"
        "Confusion" = "Confusão"
        
        # Locais
        "field" = "campo"
        "dungeon" = "masmorra"
        "tower" = "torre"
        "cave" = "caverna"
        "forest" = "floresta"
        "desert" = "deserto"
        "mountain" = "montanha"
        "island" = "ilha"
        "underwater" = "subaquático"
        
        # Qualidade
        "Normal" = "Normal"
        "Good" = "Bom"
        "Excellent" = "Excelente"
        "Perfect" = "Perfeito"
        "Rare" = "Raro"
        "Unique" = "Único"
        "Legendary" = "Lendário"
        "Epic" = "Épico"
        
        # Frases comuns de NPC
        "I'll give you" = "Vou te dar"
        "Here is your" = "Aqui está seu"
        "Take this" = "Pegue isso"
        "Good luck" = "Boa sorte"
        "Be careful" = "Cuidado"
        "Don't forget" = "Não esqueça"
        "Remember" = "Lembre-se"
        "If you" = "Se você"
        "When you" = "Quando você"
        "After you" = "Depois que você"
        "Before you" = "Antes que você"
    }
}

function Translate-NPCContent {
    param(
        [string]$Content,
        [hashtable]$Dictionary,
        [string]$API,
        [string]$Key
    )
    
    # Protege blocos de código e variáveis
    $ProtectedPatterns = @(
        '(?s)//.*?$',                    # Comentários //
        '(?s)/\*.*?\*/',                 # Comentários /* */
        '(?s)#.*?$',                     # Comentários #
        '\b(?:mes|next|close|set|get|if|else|endif|while|do|callfunc|callsub|return|mesn|mesq|mesc|menu|select|input|announce|broadcast|mapannounce|areaannounce|specialeffect|emotion|percentheal|heal|item|getitem|delitem|countitem|checkweight|additem|rentitem|getequipid|getequipname|getequipisenableref|getequiprefinerycnt|getequipweaponlv|getequipcardid|getitembound|getitemname|getiteminfo|getitemslots|getequiploc|getbrokenid|repair|repairall|successrefitem|failedrefitem|downgradeitem|getrefine|setrefine|getoption|setoption|getcard|setcard|getenchantgrade|setenchantgrade|getmaker|getexpiretime|setexpiretime|getbound|setbound|getstr|getagi|getvit|getint|getdex|getluk|getstatuspoint|getskillpoint|getzeny|getexp|getjobexp|getbaseexp|getjob|getclass|getupper|getpartnerid|getfatherid|getmotherid|getchildid|getcharid|getaccountid|getpartyname|getguildname|getmapname|getmapxy|getnpcname|getnpctimer|getnpctimerid|stopnpctimer|initnpctimer|setnpctimer|attachnpctimer|detachnpctimer|getnpctimer|getnpctimerid)\b',
        '\$[A-Za-z_][A-Za-z0-9_]*',      # Variáveis $
        '@[A-Za-z_][A-Za-z0-9_]*',       # Variáveis temporárias @
        '\.[A-Za-z_][A-Za-z0-9_]*',      # Variáveis globais .
        '#[A-Za-z_][A-Za-z0-9_]*',       # Variáveis de conta #
        '\b\d+\b',                       # Números
        '"[^"]*"',                       # Strings entre aspas (protegidas para não traduzir código)
        "'[^']*'"                        # Strings entre aspas simples
    )
    
    # Extrai partes protegidas
    $Protected = @()
    $Placeholder = "###PROTECTED_{0}###"
    $Index = 0
    
    foreach ($Pattern in $ProtectedPatterns) {
        $Content = [System.Text.RegularExpressions.Regex]::Replace($Content, $Pattern, {
            param($match)
            $PlaceholderText = $Placeholder -f $Index++
            $Protected += @{ Key = $PlaceholderText; Value = $match.Value }
            return $PlaceholderText
        })
    }
    
    # Traduz o que sobrou (texto solto)
    $Lines = $Content -split "`n"
    $TranslatedLines = @()
    
    foreach ($Line in $Lines) {
        $TranslatedLine = $Line
        
        # Procura por mensagens em mes, mesn, mesq, mesc, menu, next, close
        if ($Line -match '^\s*(mes|mesn|mesq|mesc|menu|next|close|announce|broadcast|mapannounce|areaannounce)\s+["\'](.+)["\']') {
            $Prefix = $matches[1]
            $Text = $matches[2]
            $TranslatedText = Translate-Text -Text $Text -Dictionary $Dictionary
            $TranslatedLine = $Line -replace [regex]::Escape($Text), $TranslatedText
        }
        # Linhas soltas com texto (não código)
        elseif ($Line -match '^[\s]*[A-Za-z].*[a-z][.!?]\s*$' -and $Line -notmatch '^\s*(//|#|/\*|\*/|mes|next|close|set|if|else|endif|while|callfunc|return)') {
            $TranslatedLine = Translate-Text -Text $Line.Trim() -Dictionary $Dictionary
            # Mantém indentação
            if ($Line -match '^(\s+)') {
                $TranslatedLine = $matches[1] + $TranslatedLine
            }
        }
        
        $TranslatedLines += $TranslatedLine
    }
    
    $Result = $TranslatedLines -join "`n"
    
    # Restaura partes protegidas
    foreach ($Item in $Protected) {
        $Result = $Result -replace [regex]::Escape($Item.Key), $Item.Value
    }
    
    return $Result
}

function Translate-Text {
    param(
        [string]$Text,
        [hashtable]$Dictionary
    )
    
    # Aplica dicionário local (case-insensitive)
    foreach ($Entry in $Dictionary.GetEnumerator()) {
        $Pattern = '\b' + [regex]::Escape($Entry.Key) + '\b'
        $Text = [System.Text.RegularExpressions.Regex]::Replace($Text, $Pattern, $Entry.Value, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
    }
    
    return $Text
}

# Se tem API Key, pode chamar API externa aqui
# function Translate-API { ... }