# BAthena Brasil - Localização Português do Brasil (PT-BR)

## ✅ Configuração Completa em Português Brasileiro

Este documento resume todas as alterações feitas para tornar o **BAthena** totalmente em Português do Brasil.

---

## 📁 Arquivos de Mensagens Traduzidos (msg_conf)

| Arquivo | Descrição | Status |
|---------|-----------|--------|
| `map_msg.conf` | Mensagens do Map Server (principal) | ✅ PT-BR (era `map_msg_por.conf`) |
| `char_msg.conf` | Mensagens do Char Server (nomes de classes, accountinfo) | ✅ PT-BR |
| `login_msg.conf` | Mensagens do Login Server (erros de login) | ✅ PT-BR |
| `web_msg.conf` | Mensagens do Web Server | ✅ PT-BR |

**Nota:** O arquivo `map_msg_por.conf` original do rAthena já continha tradução PT-BR. Foi copiado para `map_msg.conf` (fallback padrão) em todos os modelos do BAthena.

---

## ⚙️ Arquivos de Configuração Principais (PT-BR)

### Novos Arquivos Criados

| Arquivo | Descrição |
|---------|-----------|
| `brazil.conf` | Configuração central Brasil (importa rates + features) |
| `brazil_rates.conf` | Taxas ajustadas para servidor brasileiro |
| `brazil_features.conf` | Funcionalidades habilitadas/desabilitadas |
| `motd_br.txt` | Mensagem do Dia em PT-BR |
| `charhelp_br.txt` | Ajuda de comandos GM em PT-BR |

### Arquivos Atualizados para Importar Brasil

| Arquivo | Modelo | Importa |
|---------|--------|---------|
| `char_athena.conf` | Todos | `conf/brazil.conf` |
| `map_athena.conf` | Todos | `conf/brazil.conf` |
| `login_athena.conf` | Todos | `conf/brazil.conf` |
| `inter_athena.conf` | Todos | `conf/brazil.conf` |

---

## 🇧🇷 Configurações Específicas Brasil

### Taxas Sugeridas (`brazil_rates.conf`)
```ini
base_exp_rate: 1000      # 10x EXP Base
job_exp_rate: 1000       # 10x EXP Job
item_rate_common: 1000   # 10x Drop Comum
item_rate_equip: 500     # 5x Drop Equip
item_rate_card: 100      # 1x Cartas (1%)
item_rate_mvp: 50        # 0.5x Cartas MVP
```

### Funcionalidades (`brazil_features.conf`)
- **OldTimes:** Apenas funcionalidades clássicas (pre-2010)
- **Anti-AFK:** `idle_no_autoloot: 300` (5 min)
- **Chat:** Delay 1s entre mensagens
- **VIP:** Armazenamento +500, EXP +50%, Drop +50%
- **Pincode:** Obrigatório, troca a cada 30 dias

### Localização
- **Timezone:** Brasília (UTC-3)
- **Timestamp:** `[%d/%b %H:%M]` (DD/Mon HH:MM)
- **Codepage MySQL:** `latin1` ou `utf8mb4`

---

## 📝 Textos Traduzidos

### Classes (char_msg.conf)
| Inglês | PT-BR |
|--------|-------|
| Novice | Novato |
| Swordsman | Espadachim |
| Mage | Mago |
| Archer | Arqueiro |
| Acolyte | Acólito |
| Merchant | Mercador |
| Thief | Ladrão |
| Knight | Cavaleiro |
| Priest | Sacerdote |
| Wizard | Feiticeiro |
| Blacksmith | Ferreiro |
| Hunter | Caçador |
| Assassin | Assassino |
| Crusader | Cruzado |
| Monk | Monge |
| Sage | Sábio |
| Rogue | Renegado |
| Alchemist | Alquimista |
| Bard | Bardo |
| Dancer | Dançarina |
| Super Novice | Super Novato |
| Lord Knight | Lorde Cavaleiro |
| High Priest | Alto Sacerdote |
| High Wizard | Alto Feiticeiro |
| Whitesmith | Mestre Ferreiro |
| Sniper | Atirador de Elite |
| Assassin Cross | Assassino Cruzado |
| Paladin | Paladino |
| Champion | Campeão |
| Professor | Professor |
| Stalker | Espreitador |
| Creator | Criador |
| Clown | Palhaço |
| Gypsy | Cigana |

### Mensagens de Login (login_msg.conf)
| Código | PT-BR |
|--------|-------|
| 0 | ID não registrado. |
| 1 | Senha incorreta. |
| 2 | Conta expirada. |
| 3 | Rejeitado pelo servidor. |
| 4 | Bloqueado por GM. |
| 5 | Cliente desatualizado. |
| 6 | Banido. |
| 7 | Servidor cheio. |

### MOTD (motd_br.txt)
Mensagem de boas-vindas personalizada com:
- Informações do servidor
- Comandos úteis (@go, @warp, @storage, etc.)
- Regras do servidor
- Contatos de suporte

### Char Help (charhelp_br.txt)
Lista completa de comandos GM em PT-BR organizados por categoria:
- Movimentação (@warp, @go, @jump, @recall)
- Itens (@item, @item2, @itemlist, @delitem)
- Personagem (@lvup, @stat, @reset, @skill, @job)
- Monstros (@spawn, @killmonster, @mobinfo)
- Mapa (@mapinfo, @cleanmap, @mapflag)
- Jogadores (@who, @kick, @ban, @jail, @mute)
- Broadcast (@broadcast, @announce, @mapannounce)
- Administração (@reload*, @saveall, @shutdown)
- Eventos, Guild, WoE, Diversos

---

## 🎮 Modelos Configurados

Todos os 4 modelos incluem a localização PT-BR:

| Modelo | Era | Arquivos PT-BR |
|--------|-----|----------------|
| **OldTimes** | Clássico (Ep 1-10) | ✅ Todos |
| **Pre-RE** | Transicional (Ep 11-13) | ✅ Todos |
| **RE** | Renewal (Moderno) | ✅ Todos |
| **Evolutivo** | Sazonal | ✅ Todos |

---

## 🔧 Como Usar

### 1. Build Normal
```powershell
.\build_models.ps1 -Model OldTimes
```
O servidor compila com todas as configs PT-BR.

### 2. Ajustar Taxas
Edite `conf/brazil_rates.conf`:
```ini
base_exp_rate: 5000   # 50x para servidor high-rate
job_exp_rate: 5000
item_rate_card: 500   # 5% cartas
```

### 3. Personalizar MOTD
Edite `conf/motd_br.txt` com suas informações.

### 4. Idioma do Cliente
O servidor usa `map_msg.conf` (PT-BR) como fallback padrão.
Clientes com `langtype` brasileiro receberão mensagens nativas.

---

## 📂 Estrutura Final

```
BAthena/
├── models/
│   ├── oldtimes/
│   │   ├── conf/
│   │   │   ├── brazil.conf           # NOVO
│   │   │   ├── brazil_rates.conf     # NOVO
│   │   │   ├── brazil_features.conf  # NOVO
│   │   │   ├── motd_br.txt           # NOVO
│   │   │   ├── charhelp_br.txt       # NOVO
│   │   │   ├── char_athena.conf      # ATUALIZADO (import brazil)
│   │   │   ├── map_athena.conf       # ATUALIZADO (import brazil)
│   │   │   ├── login_athena.conf     # ATUALIZADO (import brazil)
│   │   │   ├── inter_athena.conf     # ATUALIZADO (import brazil)
│   │   │   └── msg_conf/
│   │   │       ├── map_msg.conf      # PT-BR (era map_msg_por.conf)
│   │   │       ├── char_msg.conf     # PT-BR (traduzido)
│   │   │       ├── login_msg.conf    # PT-BR (traduzido)
│   │   │       └── web_msg.conf      # PT-BR (traduzido)
│   │   └── ... (pre-re, re, evolutivo - idênticos)
```

---

## ⚠️ Próximos Passos Opcionais

1. **Traduzir NPCs Scripts** - Scripts em `npc/` ainda estão em inglês
2. **Traduzir Database** - Nomes de itens/mobs em `db/` (item_db.yml, mob_db.yml)
3. **Atcommands Help** - Textos de ajuda dos comandos no código-fonte (`src/map/atcommand.cpp`)
4. **Cliente** - Tradução do lado do cliente (GRF/DATA) separada

---

## 📜 Licença

Baseado em rAthena (GPL-3.0). Traduções PT-BR seguem a mesma licença.

---

**BAthena Team Brasil** - Servidor 100% Português Brasileiro 🇧🇷