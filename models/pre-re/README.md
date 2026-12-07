# Pre-RE Model - Transitional Pre-Renewal (with Transcendent)

Bridge between classic and renewal: **Transcendent classes + Extended classes** but pre-renewal mechanics.

## 🎯 Target Era
**Transitional Period (Episode 11-13, ~2010-2012)** - After Transcendent added but before Renewal mechanics.

## ⚙️ Compile Flags
```cmake
-DPRERE=ON -DPACKETVER=20150000
```

## 📊 Key Settings

| Setting | Value |
|---------|-------|
| Max Base Level | 150 (Trans: 99/70) |
| Max Job Level | 70 (Transcendent) |
| Available Jobs | All Pre-RE + **Transcendent** + **Extended** |
| **Transcendent Classes** | **ENABLED** (High Priest, Champion, etc.) |
| 3rd Jobs | Available but pre-renewal mechanics |
| 4th Jobs | **DISABLED** |
| Extended Classes | **ENABLED** (Kagerou/Oboro, Rebellion) |
| Summoner | **DISABLED** |
| Renewal Formulas | **Disabled** (compile-time) |
| Max Stats | 99 (non-trans), 99 (trans), 130 (extended) |
| Natural Heal Weight | 60% |
| Open Box Weight | 80% |
| Max HP (Lv150) | 660,000 |

## ✅ Available Classes

| Tier | Classes |
|------|---------|
| **Novice** | Novice, Super Novice |
| **1st (6)** | Swordman, Mage, Archer, Acolyte, Merchant, Thief |
| **2nd (12)** | Knight, Crusader, Wizard, Sage, Hunter, Bard/Dancer, Priest, Monk, Blacksmith, Alchemist, Assassin, Rogue |
| **Transcendent (12)** | High Priest, Champion, Professor, Clown/Gypsy, Whitesmith, Creator, Paladin, Sniper, Stalker, Soul Linker, Star Gladiator, **NO Gunslinger/Ninja** |
| **Extended (2)** | **Kagerou/Oboro**, **Rebellion** |

## 🚫 Disabled Features
- 4th Jobs
- Summoner (Doram)
- Gunslinger/Ninja (transcendent only)
- Renewal Cast/Drop/EXP/ASPD/Stat formulas

## ✅ Enabled Features
- All Classic features plus:
- **Transcendent Classes** (12 classes, 99/70)
- **Extended Classes**: Kagerou/Oboro, Rebellion
- Buying Store, Search Stores
- Banking, Autotrade
- Battlegrounds Queue
- Equipment Switch, Pet Evolution
- Achievement, Attendance
- Item Link, Mes Item Link
- Stylist, Refine UI
- Instance Reconnect

## 🗄️ Database
- `db/exp.txt` - Extended EXP table (Lv 1-150)
- `db/exp2.txt` - Job EXP table (Lv 1-70)
- `db/job_params_db.txt` - Transcendent stat growth
- `db/skill_db.yml` - Pre-renewal + transcendent + extended skills
- `db/item_db.yml` - Extended items
- `db/mob_db.yml` - Extended monsters

## 🎮 Client Compatibility
- **PacketVer**: 20150000 (2015 era)
- **Max Hair Style**: 32
- **Max Hair Color**: 8
- **Status Timers**: Yes
- **Skill Scale**: Yes

## 📝 Configuration Files
```
conf/
├── battle/
│   ├── battle.conf      # Transitional battle settings
│   ├── client.conf      # Extended client limits
│   ├── exp.conf         # Extended EXP rates
│   ├── feature.conf     # Extended features
│   └── player.conf      # Transcendent + extended limits
├── char_athena.conf
├── map_athena.conf
└── inter_athena.conf
```

## 🔧 Key Differences from OldTimes
1. **Transcendent Classes**: 12 classes at 99/70
2. **Level Cap**: 150/70 vs 99/50
3. **Extended Classes**: Kagerou/Oboro, Rebellion available
4. **Weight Limits**: 60/80 vs 50/70
5. **Features**: Many modern QoL features enabled
6. **Client**: Supports 2015+ client features

## ⚠️ Notes
- Compiles with `PRERE` defined (no renewal formulas)
- 3rd job skills exist but use pre-renewal mechanics
- For true 3rd/4th job mechanics, use **RE** model
- For seasonal switching, use **Evolutivo** model
- Best for servers wanting transcendent + extended without renewal formulas