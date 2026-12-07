# RE Model - Renewal (Modern)

Full modern Ragnarok Online experience with all renewal mechanics and jobs.

## 🎯 Target Era
**Renewal Era (2010+)** - Modern Ragnarok Online with renewal formulas, 3rd/4th jobs.

## ⚙️ Compile Flags
```cmake
-DPACKETVER=20230000
```
(No PRERE - renewal enabled by default)

## 📊 Key Settings

| Setting | Value |
|---------|-------|
| Max Base Level | 175 |
| Max Job Level | 60 (3rd), 70 (4th/Trans) |
| Available Jobs | **All** (1st, 2nd, Trans, 3rd, 4th, Extended, Summoner) |
| Renewal Formulas | **Enabled** (compile-time) |
| Max Stats | 99/99/130/130/80/117/130/130/130 |
| Natural Heal Weight | 70% |
| Open Box Weight | 90% |
| Max HP (Lv175) | 1,100,000 |

## ✅ All Features Enabled
- All Pre-RE features plus:
- **3rd Jobs** (18 classes)
- **4th Jobs** (18 classes)
- **Extended Classes**: Kagerou/Oboro, Rebellion
- **Summoner** (Doram)
- All Renewal Formulas:
  - Renewal Cast (VCT/FCT)
  - Renewal Drop (Level factor)
  - Renewal EXP (Level factor)
  - Renewal LvDMG (Base level modifier)
  - Renewal ASPD (New formula)
  - Renewal Stat (New stat growth)
- All modern QoL features

## 🗄️ Database
- `db/re/exp.txt` - Renewal EXP table (Lv 1-175)
- `db/re/exp2.txt` - Renewal Job EXP table (Lv 1-60/70)
- `db/re/job_params_db.txt` - Renewal stat growth
- `db/re/skill_db.yml` - Renewal skills
- `db/re/item_db.yml` - Renewal items
- `db/re/mob_db.yml` - Renewal monsters

## 🎮 Client Compatibility
- **PacketVer**: 20230000 (2023+ era)
- **Max Hair Style**: 42
- **Max Hair Color**: 8
- **Status Timers**: Yes
- **Skill Scale**: Yes
- **Max Level Display**: 175

## 📝 Configuration Files
```
conf/
├── battle/
│   ├── battle.conf      # Renewal battle settings
│   ├── client.conf      # Modern client limits
│   ├── exp.conf         # Renewal EXP rates
│   ├── feature.conf     # All features enabled
│   └── player.conf      # Renewal player limits
├── char_athena.conf
├── map_athena.conf
└── inter_athena.conf
```

## 🔧 Key Renewal Mechanics

### Renewal Cast Time
- Variable Cast Time (VCT): Reduced by DEX×2 + INT
- Fixed Cast Time (FCT): 20% of base, not reduced by stats
- Reduced by equipment/buffs only

### Renewal Drop/EXP
- Level difference modifier applied
- Based on iRO Wiki Drop System table
- Significant penalty for high-level players killing low-level monsters

### Renewal ASPD
- AGI has greater factor
- Shield penalty applied
- Skill/item ASPD changes don't stack

### Renewal Stat Growth
- New stat point allocation formulas
- Different for each job tier

## ⚠️ Notes
- Default rAthena configuration
- All renewal code paths active
- For classic experience, use **OldTimes** or **Pre-RE**
- For seasonal switching, use **Evolutivo** model
- Requires 2018+ compatible client