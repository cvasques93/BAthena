# BAthena - 4-Model Ragnarok Online Emulator Fork

A Brazilian fork of rAthena featuring **four distinct game models** that can be compiled and run independently, plus an **Evolutivo** seasonal model that cycles through eras.

**Project renamed to BAthena** (was brAthena) - Brazilian Athena

## 🎮 The Four Models

| Model | Era | Max Level | Jobs | Key Features |
|-------|-----|-----------|------|--------------|
| **OldTimes** | **TRUE Classic** (pre-2010, Ep 1-10) | **99/50** | **1st, 2nd only (NO Trans)** | Pure classic, no trans, no renewal |
| **Pre-RE** | Transitional (Ep 11-13) | 150/70 | **+ Transcendent + Extended** | Transcendent but no renewal formulas |
| **RE** | Renewal (Modern) | 175/60/70 | All (3rd, 4th, Extended, Summoner) | Full renewal mechanics |
| **Evolutivo** | Seasonal/Evolutionary | Dynamic | All (runtime toggle) | Cycles through eras via seasons |

## 🏗️ Architecture

```
BAthena/
├── src/                    # Shared source code
│   ├── config/
│   │   └── renewal.hpp     # Renewal feature toggles (compile-time + runtime)
│   └── map/
│       ├── seasonal.hpp    # Seasonal system interface
│       ├── seasonal.cpp    # Seasonal system implementation
│       └── seasonal_atcommand.cpp  # @season commands
├── models/
│   ├── oldtimes/           # OldTimes model configs
│   │   ├── conf/           # Battle, client, player, exp, feature configs
│   │   ├── db/             # Pre-renewal databases (exp.txt, job_params, etc.)
│   │   ├── npc/            # Classic NPCs and scripts
│   │   └── sql/            # Database schema
│   ├── pre-re/             # Pre-RE model configs
│   ├── re/                 # RE model configs
│   └── evolutivo/          # Evolutivo model configs + seasonal.conf
├── build_models.ps1        # PowerShell build script
└── CMakeLists.txt          # Modified with ENABLE_PRERE and ENABLE_SEASONAL options
```

## ⚙️ Build System

### CMake Options

| Option | Description | Default |
|--------|-------------|---------|
| `ENABLE_PRERE` | Enable Pre-Renewal mode (defines PRERE) | OFF |
| `ENABLE_SEASONAL` | Enable seasonal/evolutivo runtime switching | OFF |
| `PACKETVER` | Client packet version | 20230000 |

### Building Each Model

```powershell
# Build all models
.\build_models.ps1 -Model All

# Build specific model
.\build_models.ps1 -Model OldTimes
.\build_models.ps1 -Model Pre-RE
.\build_models.ps1 -Model RE
.\build_models.ps1 -Model Evolutivo

# With custom build type
.\build_models.ps1 -Model RE -BuildType RelWithDebInfo

# Clean build
.\build_models.ps1 -Model All -Clean

# Install to directory
.\build_models.ps1 -Model RE -Install -InstallPath ..\install\re
```

### Manual CMake Builds

```bash
# OldTimes (Pre-Renewal)
mkdir build_oldtimes && cd build_oldtimes
cmake -DPRERE=ON -DPACKETVER=20130000 ..
cmake --build . --config Release

# Pre-RE (Transitional)
mkdir build_pre-re && cd build_pre-re
cmake -DPRERE=ON -DPACKETVER=20150000 ..
cmake --build . --config Release

# RE (Renewal)
mkdir build_re && cd build_re
cmake -DPACKETVER=20230000 ..
cmake --build . --config Release

# Evolutivo (Seasonal)
mkdir build_evolutivo && cd build_evolutivo
cmake -DPACKETVER=20230000 -DENABLE_SEASONAL=ON ..
cmake --build . --config Release
```

## 🔄 Evolutivo Seasonal System

The Evolutivo model features a **runtime seasonal system** that allows switching between game eras without recompiling.

### Season Types

1. **OldTimes** (0) - Classic pre-renewal formulas
2. **Pre-RE** (1) - Transitional with extended classes
3. **RE** (2) - Full renewal formulas
4. **Custom** (3) - Custom content with boosted rates

### In-Game Commands

```
@season                    # Show current season info
@season oldtimes [days]    # Switch to OldTimes season
@season pre-re [days]      # Switch to Pre-RE season
@season re [days]          # Switch to RE season
@season custom [days]      # Switch to Custom season
@season next [days]        # Advance to next season
@season prev [days]        # Go to previous season
@season auto               # Enable auto transition
@season manual             # Disable auto transition
@seasoninfo                # Detailed season information
```

### Season Configuration

Each season has configurable:
- **Formula toggles**: Renewal, Cast, Drop, EXP, LvDMG, ASPD, Stat
- **Level caps**: Max base/job level
- **Rate multipliers**: EXP, Drop, Death penalty
- **Feature flags**: 3rd/4th jobs, Extended, Summoner, Transcendent
- **Content locks**: Renewal maps, items, skills, monsters

### Automatic Transitions

- Seasons can have duration (days)
- Warning broadcasts before transition (default 7 days)
- Auto-transition to next season in cycle
- Persistent state saved to `conf/seasonal.conf`

## 📊 Configuration Differences

### OldTimes (TRUE Classic Pre-Renewal)
- `max_parameter: 99`, `max_trans_parameter: 99` (unused, no trans)
- `natural_heal_weight_rate: 50`, `open_box_weight_rate: 70`
- `max_hp_lv99: 330000`
- **Max Job Level: 50 (NO Transcendent)**
- All renewal formulas **disabled** at compile time
- **Transcendent classes DISABLED at compile time (PRERE)**
- Max hair style: 22, No skill scale display
- Only Novice, 1st (6), 2nd (12) classes available

### Pre-RE (Transitional)
- `max_parameter: 99`, `max_trans_parameter: 99`
- `natural_heal_weight_rate: 60`, `open_box_weight_rate: 80`
- Extended classes available (Kagerou/Oboro, Rebellion)
- 3rd jobs available but with pre-renewal mechanics
- Renewal formulas **disabled** at compile time

### RE (Renewal)
- `max_parameter: 99`, `max_trans_parameter: 99`, `max_third_parameter: 130`
- `natural_heal_weight_rate: 70`, `open_box_weight_rate: 90`
- All jobs available (3rd, 4th, Extended, Summoner)
- All renewal formulas **enabled** at compile time
- Max hair style: 42, Skill scale display

### Evolutivo (Seasonal)
- Base: Renewal values (compile-time)
- Runtime overrides via seasonal system
- All features available, toggled per season
- Max hair style: 42, Skill scale display

## 🗄️ Database Structure

Each model has its own database files:

```
models/<model>/db/
├── exp.txt              # Base experience table
├── exp2.txt             # Job experience table
├── job_params_db.txt    # Job stat parameters
├── skill_db.yml         # Skill definitions
├── item_db.yml          # Item definitions
├── mob_db.yml           # Monster definitions
└── ...                  # Other DB files
```

## 🛠️ Development

### Adding a New Model

1. Create `models/<newmodel>/` with conf, db, npc, sql directories
2. Copy and customize configs from an existing model
3. Add build config to `build_models.ps1`
4. Document in this README

### Modifying Seasonal Formulas

The seasonal system uses extern variables in `renewal.hpp`:

```cpp
// In renewal.hpp (when ENABLE_SEASONAL defined)
extern bool seasonal_renewal_enabled;
extern bool seasonal_renewal_cast_enabled;
// ... etc.

#define IS_RENEWAL_ENABLED() (seasonal_renewal_enabled)
// ... etc.
```

Source code should use `IS_RENEWAL_ENABLED()` instead of `#ifdef RENEWAL`.

### Adding Seasonal Hooks

1. Include `seasonal.hpp`
2. Use `SEASONAL_SYSTEM.is_renewal_enabled()` checks
3. Listen for season events via `on_season_transition()`

## 📝 License

Based on rAthena (GPL-3.0). BAthena modifications follow the same license.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Follow the existing code style
4. Test all four models compile
5. Submit a pull request

## 📚 References

- [rAthena Wiki](https://github.com/rathena/rathena/wiki)
- [rAthena GitHub](https://github.com/rathena/rathena)
- [BAthena Repository](https://github.com/BAthena/BAthena)

---

**BAthena Team** - Brazilian Ragnarok Online Emulator Community