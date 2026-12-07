# OldTimes Model - TRUE Classic Pre-Renewal (pre-2010)

Pure classic Ragnarok Online experience **WITHOUT Transcendent classes**.

## 🎯 Target Era
**Pre-2010 Classic** - The original Ragnarok Online before Renewal AND before Transcendent classes.

## ⚙️ Compile Flags
```cmake
-DPRERE=ON -DPACKETVER=20130000
```

## 📊 Key Settings

| Setting | Value |
|---------|-------|
| Max Base Level | 99 |
| Max Job Level | **50** (NO Transcendent) |
| Available Jobs | Novice, 1st Class (6), 2nd Class (12) |
| **Transcendent** | **DISABLED** |
| 3rd/4th Jobs | **DISABLED** |
| Extended Classes | **DISABLED** |
| Summoner | **DISABLED** |
| Renewal Formulas | **Disabled** (compile-time) |
| Max Stats | 99 |
| Natural Heal Weight | 50% |
| Open Box Weight | 70% |
| Max HP (Lv99) | 330,000 |

## 🚫 Disabled Features (True Classic)
- **Transcendent Classes** (High Priest, Champion, etc.)
- 3rd Jobs
- 4th Jobs
- Extended Classes (Kagerou/Oboro, Rebellion)
- Summoner (Doram)
- Renewal Cast/Drop/EXP/ASPD/Stat formulas
- Baby Classes
- Adoption System

## ✅ Available Classes (19 Total)

| Novice | 1st Classes (6) | 2nd Classes (12) |
|--------|-----------------|------------------|
| Novice | Swordman | Knight, Crusader |
| | Mage | Wizard, Sage |
| | Archer | Hunter, Bard/Dancer |
| | Acolyte | Priest, Monk |
| | Merchant | Blacksmith, Alchemist |
| | Thief | Assassin, Rogue |

## 🗄️ Database
- `db/exp.txt` - Base EXP table (Lv 1-99)
- `db/exp2.txt` - Job EXP table (Lv 1-50) **NOT 70**
- `db/job_params_db.txt` - Classic stat growth (max 99)
- `db/skill_db.yml` - Classic skills only
- `db/item_db.yml` - Classic items
- `db/mob_db.yml` - Classic monsters

## 🎮 Client Compatibility
- **PacketVer**: 20130000 (2013 era - compatible with 2005-2010 clients)
- **Max Hair Style**: 22
- **Max Hair Color**: 8
- **Status Timers**: Yes
- **Skill Scale**: No

## 📝 Configuration Files
```
conf/
├── battle/
│   ├── battle.conf      # Classic battle settings
│   ├── client.conf      # Classic client limits
│   ├── exp.conf         # Classic EXP (job 50)
│   ├── feature.conf     # Minimal features
│   └── player.conf      # No trans classes
├── char_athena.conf
├── map_athena.conf
└── inter_athena.conf
```

## 🔧 Source Code Notes
The `PRERE` compile flag disables:
- All transcendent class code paths
- Transcendent skill trees
- Transcendent quest NPCs
- Adoption/baby system
- 3rd/4th job systems

## ⚠️ For Transcendent Classes
Use **Pre-RE** model which includes:
- Transcendent classes (99/70)
- Extended classes
- But still NO renewal formulas

## 📌 Historical Accuracy
- **Episode 1-10**: Classic (this model)
- **Episode 11+**: Transcendent added (use Pre-RE model)
- **Renewal**: Full mechanics change (use RE model)