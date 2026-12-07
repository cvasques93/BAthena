#!/usr/bin/env python3
"""
Traduz TODOS os arquivos de configuração do BAthena para PT-BR
Versão Python - muito mais rápida que PowerShell
"""

import os
import re
import shutil
import sys
from datetime import datetime
from pathlib import Path
from typing import Dict, List, Set

# ============================================
# DICIONÁRIO TÉCNICO PT-BR
# ============================================
TECH_DICT: Dict[str, str] = {
    # Servidor
    "Server": "Servidor", "Client": "Cliente", "Database": "Banco de Dados",
    "Configuration": "Configuração", "Settings": "Configurações", "Options": "Opções",
    "Parameters": "Parâmetros", "Variables": "Variáveis", "Constants": "Constantes",
    
    # Rede
    "IP Address": "Endereço IP", "Port": "Porta", "Host": "Host", "Localhost": "Localhost",
    "Connection": "Conexão", "Socket": "Socket", "Protocol": "Protocolo",
    "Packet": "Pacote", "Packet Version": "Versão do Pacote", "PACKETVER": "PACKETVER",
    
    # Autenticação
    "Login": "Login", "Password": "Senha", "Username": "Usuário", "Account": "Conta",
    "Authentication": "Autenticação", "Session": "Sessão", "Cookie": "Cookie",
    "Token": "Token", "Encryption": "Criptografia", "Hash": "Hash", "Salt": "Salt",
    
    # Banco
    "MySQL": "MySQL", "SQL": "SQL", "Table": "Tabela", "Column": "Coluna", "Row": "Linha",
    "Primary Key": "Chave Primária", "Foreign Key": "Chave Estrangeira", "Index": "Índice",
    "Query": "Consulta", "Transaction": "Transação", "Commit": "Commit", "Rollback": "Rollback",
    
    # Personagem
    "Character": "Personagem", "Job": "Classe", "Class": "Classe", "Level": "Level",
    "Base Level": "Level Base", "Job Level": "Level de Classe", "Experience": "Experiência",
    "Exp": "Exp", "Stat": "Status", "Stats": "Status", "Str": "For", "Agi": "Agi",
    "Vit": "Vit", "Int": "Int", "Dex": "Des", "Luk": "Sor",
    "Status Point": "Ponto de Status", "Skill Point": "Ponto de Habilidade",
    "HP": "HP", "SP": "SP", "Max HP": "HP Máximo", "Max SP": "SP Máximo",
    
    # Itens
    "Item": "Item", "Items": "Itens", "Inventory": "Inventário", "Cart": "Carrinho",
    "Storage": "Armazém", "Guild Storage": "Armazém da Guilda", "Equipment": "Equipamento",
    "Weapon": "Arma", "Armor": "Armadura", "Shield": "Escudo", "Helmet": "Elmo",
    "Boots": "Botas", "Gloves": "Luvas", "Ring": "Anel", "Pendant": "Pingente",
    "Card": "Carta", "Enchant": "Encantamento", "Refine": "Refino", "Upgrade": "Melhoria",
    "Slot": "Slot", "Weight": "Peso", "Max Weight": "Peso Máximo",
    
    # Habilidades
    "Skill": "Habilidade", "Skills": "Habilidades", "Cast Time": "Tempo de Conjuração",
    "Cooldown": "Recarga", "Range": "Alcance", "Area of Effect": "Área de Efeito",
    "Target": "Alvo", "Buff": "Buff", "Debuff": "Debuff", "Passive": "Passiva",
    "Active": "Ativa", "Trigger": "Gatilho",
    
    # Combate
    "Attack": "Ataque", "Defense": "Defesa", "Damage": "Dano", "Critical": "Crítico",
    "Hit": "Acerto", "Miss": "Erro", "Flee": "Fuga", "Perfect Dodge": "Esquiva Perfeita",
    "Critical Rate": "Taxa de Crítico", "Aspd": "Velocidade de Ataque",
    "Walk Speed": "Velocidade de Caminhada",
    
    # Monstros
    "Monster": "Monstro", "Mob": "Mob", "MVP": "MVP", "Spawn": "Spawn", "Respawn": "Respawn",
    "Drop": "Drop", "Drop Rate": "Taxa de Drop", "Loot": "Saque", "Aggressive": "Agressivo",
    "Passive": "Passivo", "Element": "Elemento", "Race": "Raça", "Size": "Tamanho",
    "Boss": "Chefe", "Minion": "Lacaio",
    
    # Mapas
    "Map": "Mapa", "Maps": "Mapas", "Warp": "Teleporte", "Portal": "Portal",
    "Coordinates": "Coordenadas", "Dungeon": "Masmorra", "Field": "Campo",
    "Town": "Cidade", "City": "Cidade", "Guild Dungeon": "Masmorra da Guilda",
    "Instance": "Instância",
    
    # Guild/Party
    "Guild": "Guilda", "Party": "Party", "Guild Master": "Mestre da Guilda",
    "Guild Leader": "Líder da Guilda", "Member": "Membro", "Ally": "Aliado",
    "Enemy": "Inimigo", "WoE": "GvG", "War of Emperium": "Guerra do Emperium",
    "Castle": "Castelo", "Economy": "Economia", "Tax": "Imposto",
    
    # Taxas
    "Rate": "Taxa", "Rates": "Taxas", "Base Exp Rate": "Taxa de Exp Base",
    "Job Exp Rate": "Taxa de Exp de Classe", "Item Rate": "Taxa de Item",
    "Card Rate": "Taxa de Carta", "Mvp Rate": "Taxa de MVP", "Zeny Rate": "Taxa de Zeny",
    
    # Penalidades
    "Penalty": "Penalidade", "Death Penalty": "Penalidade de Morte",
    "Experience Penalty": "Penalidade de Experiência", "Item Penalty": "Penalidade de Item",
    
    # Logs
    "Log": "Log", "Log File": "Arquivo de Log", "Debug": "Depuração",
    "Warning": "Aviso", "Error": "Erro", "Info": "Informação", "Notice": "Notícia",
    "Console": "Console", "Timestamp": "Timestamp", "Format": "Formato",
    
    # Performance
    "Memory": "Memória", "CPU": "CPU", "Thread": "Thread", "Process": "Processo",
    "Cache": "Cache", "Buffer": "Buffer", "Queue": "Fila", "Timeout": "Tempo Limite",
    "Interval": "Intervalo", "Delay": "Atraso", "Optimization": "Otimização",
    
    # Segurança
    "Security": "Segurança", "Ban": "Banir", "Unban": "Desbanir", "Kick": "Expulsar",
    "Jail": "Prender", "Mute": "Silenciar", "Block": "Bloquear",
    "Whitelist": "Lista Branca", "Blacklist": "Lista Negra",
    "GM": "GM", "Admin": "Admin", "Permission": "Permissão", "Group": "Grupo",
    
    # Eventos
    "Event": "Evento", "Events": "Eventos", "Schedule": "Agenda", "Timer": "Timer",
    "Trigger": "Gatilho", "Condition": "Condição", "Action": "Ação",
    
    # NPCs/Scripts
    "NPC": "NPC", "Script": "Script", "Command": "Comando", "Atcommand": "Atcommand",
    "Variable": "Variável", "Array": "Array", "Function": "Função", "Label": "Label",
    "Goto": "Goto", "If": "Se", "Else": "Senão", "Endif": "FimSe",
    "While": "Enquanto", "Do": "Faça", "Return": "Retorne", "Call": "Chame",
    "Set": "Defina", "Get": "Obtenha",
    
    # Arquivos
    "File": "Arquivo", "Directory": "Diretório", "Folder": "Pasta", "Path": "Caminho",
    "Import": "Importar", "Include": "Incluir", "Export": "Exportar",
    "Backup": "Backup", "Restore": "Restaurar",
    
    # Estados
    "Enable": "Ativar", "Disable": "Desativar", "Enabled": "Ativado", "Disabled": "Desativado",
    "On": "Ligado", "Off": "Desligado", "Yes": "Sim", "No": "Não",
    "True": "Verdadeiro", "False": "Falso", "Default": "Padrão", "Custom": "Personalizado",
    "Auto": "Automático", "Manual": "Manual",
    
    # Valores
    "Value": "Valor", "Minimum": "Mínimo", "Maximum": "Máximo", "Limit": "Limite",
    "Count": "Contagem", "Amount": "Quantidade", "Percentage": "Porcentagem",
    "Ratio": "Proporção", "Multiplier": "Multiplicador", "Divisor": "Divisor",
    
    # Tempo
    "Time": "Tempo", "Duration": "Duração", "Second": "Segundo", "Minute": "Minuto",
    "Hour": "Hora", "Day": "Dia", "Week": "Semana", "Month": "Mês", "Year": "Ano",
    "Millisecond": "Milissegundo", "Microsecond": "Microssegundo",
    
    # Diversos
    "Version": "Versão", "Build": "Build", "Release": "Lançamento", "Update": "Atualização",
    "Patch": "Patch", "Fix": "Correção", "Bug": "Bug", "Feature": "Funcionalidade",
    "Option": "Opção", "Choice": "Escolha", "Select": "Selecionar", "List": "Lista",
    "Menu": "Menu", "Window": "Janela", "Dialog": "Diálogo", "Message": "Mensagem",
    "Text": "Texto", "String": "String", "Integer": "Inteiro", "Float": "Decimal",
    "Boolean": "Booleano", "Null": "Nulo", "Empty": "Vazio", "Full": "Cheio",
    "Available": "Disponível", "Unavailable": "Indisponível", "Required": "Obrigatório",
    "Optional": "Opcional",
}

COMMON_TRANSLATIONS = {
    'Configuration File': 'Arquivo de Configuração', 'Default Value': 'Valor Padrão',
    'Example': 'Exemplo', 'Note': 'Nota', 'Warning': 'Aviso', 'Important': 'Importante',
    'See also': 'Veja também', 'Reference': 'Referência', 'Documentation': 'Documentação',
    'Portuguese': 'Português', 'Brazil': 'Brasil', 'Brazilian': 'Brasileiro',
    'English': 'Inglês', 'Language': 'Idioma', 'Locale': 'Localidade',
    'Timezone': 'Fuso Horário', 'UTC': 'UTC', 'GMT': 'GMT', 'Local': 'Local',
    'Remote': 'Remoto', 'Internal': 'Interno', 'External': 'Externo',
    'Public': 'Público', 'Private': 'Privado', 'Protected': 'Protegido',
    'Static': 'Estático', 'Dynamic': 'Dinâmico', 'Constant': 'Constante',
    'Input': 'Entrada', 'Output': 'Saída', 'Read': 'Leitura', 'Write': 'Escrita',
    'Execute': 'Executar', 'Run': 'Rodar', 'Start': 'Iniciar', 'Stop': 'Parar',
    'Restart': 'Reiniciar', 'Reload': 'Recarregar', 'Refresh': 'Atualizar',
    'Install': 'Instalar', 'Uninstall': 'Desinstalar', 'Clean': 'Limpar',
    'Build': 'Compilar', 'Compile': 'Compilar', 'Library': 'Biblioteca',
    'Module': 'Módulo', 'Extension': 'Extensão', 'Hotfix': 'Hotfix',
}

# Palavras que NÃO devem ser traduzidas (caminhos, variáveis, etc.)
PROTECTED_PATTERNS = [
    r'^\s*(import|include|import-tmpl)\s*:',
    r'^\s*(db_path|log_filepath|console_log_filepath|inter_log_filename|motd_txt|charhelp_txt|channel_conf|inter_server_conf|userid|passwd|login_server_id|login_server_pw|char_server_id|char_server_pw|map_server_id|map_server_pw|web_server_id|web_server_pw|log_db_id|log_db_pw|ipban_db_id|ipban_db_pw|login_server_ip|char_server_ip|map_server_ip|web_server_ip|log_db_ip|ipban_db_ip|login_ip|char_ip|map_ip|bind_ip|login_port|char_port|map_port|login_server_port|char_server_port|map_server_port|web_server_port|log_db_port|ipban_db_port|server_name|wisp_server_name|unknown_char_name|default_map|timestamp_format)\s*:',
    r'^#!',
    r'^\s*$',
]

BOOL_MAP = {
    'on': 'ligado', 'off': 'desligado', 'yes': 'sim', 'no': 'não',
    'true': 'verdadeiro', 'false': 'falso', 'enabled': 'ativado', 'disabled': 'desativado',
}

# Compila regex para proteção
PROTECTED_REGEX = [re.compile(p, re.IGNORECASE) for p in PROTECTED_PATTERNS]

def is_protected(line: str) -> bool:
    """Verifica se a linha deve ser mantida como está"""
    for regex in PROTECTED_REGEX:
        if regex.match(line):
            return True
    return False

def translate_text(text: str) -> str:
    """Traduz um texto aplicando dicionários"""
    if not text or not text.strip():
        return text
    
    result = text
    
    # Aplica dicionário técnico
    for en, pt in TECH_DICT.items():
        pattern = r'\b' + re.escape(en) + r'\b'
        result = re.sub(pattern, pt, result, flags=re.IGNORECASE)
    
    # Aplica traduções comuns
    for en, pt in COMMON_TRANSLATIONS.items():
        pattern = r'\b' + re.escape(en) + r'\b'
        result = re.sub(pattern, pt, result, flags=re.IGNORECASE)
    
    return result

def translate_line(line: str) -> str:
    """Traduz uma linha de configuração"""
    # Linhas protegidas
    if is_protected(line):
        return line
    
    # Comentários #
    if line.lstrip().startswith('#'):
        parts = line.split('#', 1)
        if len(parts) == 2:
            return parts[0] + '#' + translate_text(parts[1])
        return line
    
    # Comentários //
    if '//' in line and not line.lstrip().startswith('//'):
        parts = line.split('//', 1)
        if len(parts) == 2:
            return parts[0] + '//' + translate_text(parts[1])
    
    # Linhas key: value
    match = re.match(r'^(\s*)(\S+)\s*:\s*(.+)$', line)
    if match:
        indent, key, value = match.groups()
        value = value.strip()
        
        # Traduz chave
        translated_key = TECH_DICT.get(key, key)
        
        # Traduz valor
        translated_value = value
        
        # String entre aspas duplas
        if re.match(r'^"(.+)"$', value):
            inner = value[1:-1]
            translated_value = '"' + translate_text(inner) + '"'
        # String entre aspas simples
        elif re.match(r"^'(.+)'$", value):
            inner = value[1:-1]
            translated_value = "'" + translate_text(inner) + "'"
        # Booleanos
        elif value.lower() in BOOL_MAP:
            translated_value = BOOL_MAP[value.lower()]
        # Números, hex, paths - mantém
        elif re.match(r'^\d+$', value) or re.match(r'^0x[0-9A-Fa-f]+$', value) or re.match(r'^\d+\.\d+$', value):
            pass
        # Paths com / ou \ - mantém
        elif '/' in value or '\\' in value:
            pass
        else:
            translated_value = translate_text(value)
        
        return f"{indent}{translated_key}: {translated_value}"
    
    # Linha solta - traduz
    return translate_text(line)

def translate_file(content: str) -> str:
    """Traduz conteúdo completo de um arquivo"""
    lines = content.split('\n')
    translated = [translate_line(line) for line in lines]
    return '\n'.join(translated)

def should_process(filepath: Path) -> bool:
    """Verifica se arquivo deve ser processado"""
    # Extensões
    exts = {'.conf', '.yml', '.yaml', '.txt', '.md', '.cfg', '.ini'}
    if filepath.suffix.lower() not in exts:
        return False
    
    # Tamanho (pula > 1MB)
    try:
        if filepath.stat().st_size > 1048576:
            return False
    except:
        return False
    
    return True

def main():
    import argparse
    
    parser = argparse.ArgumentParser(description='Traduz configs BAthena para PT-BR')
    parser.add_argument('root', nargs='?', default='./models', help='Diretório raiz')
    parser.add_argument('--dry-run', action='store_true', help='Apenas simula')
    parser.add_argument('--backup', action='store_true', help='Cria backup')
    args = parser.parse_args()
    
    root = Path(args.root).resolve()
    if not root.exists():
        print(f"❌ Diretório não encontrado: {root}")
        sys.exit(1)
    
    print(f"🔍 Escaneando: {root}")
    
    # Encontra arquivos
    files = [f for f in root.rglob('*') if f.is_file() and should_process(f)]
    print(f"📁 Encontrados {len(files)} arquivos para processar")
    
    # Backup
    backup_dir = None
    if args.backup and not args.dry_run:
        backup_dir = root.parent / f"{root.name}_backup_{datetime.now().strftime('%Y%m%d_%H%M%S')}"
        print(f"💾 Criando backup em: {backup_dir}")
        shutil.copytree(root, backup_dir)
    
    # Processa
    processed = 0
    errors = 0
    
    for i, filepath in enumerate(files):
        try:
            content = filepath.read_text(encoding='utf-8')
            translated = translate_file(content)
            
            if translated != content:
                if not args.dry_run:
                    filepath.write_text(translated, encoding='utf-8')
                processed += 1
            
            # Progresso
            if (i + 1) % 100 == 0:
                print(f"  Progresso: {i+1}/{len(files)} - Modificados: {processed}")
                
        except Exception as e:
            print(f"  ❌ Erro em {filepath}: {e}")
            errors += 1
    
    print(f"\n✅ Concluído!")
    print(f"   Arquivos modificados: {processed}")
    print(f"   Erros: {errors}")
    
    if args.dry_run:
        print(f"\n⚠️  Modo simulação - use --backup para aplicar")
    elif backup_dir:
        print(f"\n💾 Backup em: {backup_dir}")

if __name__ == '__main__':
    main()