# Evolutivo Model - Seasonal/Evolutionary

Dynamic model that cycles through game eras via a seasonal system. All features available at compile-time, toggled at runtime.

## 🎯 Concept
**Evolutionary Server** - A single server that progresses through "seasons", each representing a different era of Ragnarok Online.

## ⚙️ Compile Flags
```cmake
-DPACKETVER=20230000 -DENABLE_SEASONAL=ON
```

## 📊 Base Settings (Renewal Defaults)
| Setting | Value |
|---------|-------|
| Max Base Level | 175 (runtime override) |
| Max Job Level | 70 (runtime override) |
| Available Jobs | All (runtime toggle) |
| Renewal Formulas | Runtime toggle |
| Base Config | RE model defaults |

## 🔄 Seasonal System

### Season Cycle (Default)
```
OldTimes (30d) → Pre-RE (30d) → RE (30d) → Custom (30d) → repeat
```

### Season Types

| Season | Type | Formulas | Max Level | Jobs |
|--------|------|----------|-----------|------|
| **OldTimes** | 0 | Classic | 99/70 | Trans only |
| **Pre-RE** | 1 | Classic | 150/70 | + Extended |
| **RE** | 2 | Renewal | 175/60/70 | All |
| **Custom** | 3 | Renewal+ | 200/100 | All + Custom |

### Runtime Toggles (Per Season)
- Formula flags: Renewal, Cast, Drop, EXP, LvDMG, ASPD, Stat
- Level caps: Base/Job max
- Rate multipliers: EXP, Drop, Death penalty
- Feature flags: 3rd/4th jobs, Extended, Summoner, Transcendent
- Content locks: Maps, Items, Skills, Monsters

## 🎮 In-Game Commands

```
@season                    # Current season info
@season oldtimes [days]    # Switch to OldTimes
@season pre-re [days]      # Switch to Pre-RE
@season re [days]          # Switch to RE
@season custom [days]      # Switch to Custom
@season next [days]        # Next season in cycle
@season prev [days]        # Previous season
@season auto               # Enable auto-transition
@season manual             # Disable auto-transition
@seasoninfo                # Detailed configuration
```

## 📝 Configuration Files
```
conf/
├── battle/
│   ├── battle.conf      # Base renewal settings
│   ├── client.conf      # Modern client limits
│   ├── exp.conf         # Base EXP rates
│   ├── feature.conf     # All features enabled
│   └── player.conf      # Base player limits
├── seasonal.conf        # Seasonal system state (auto-generated)
├── char_athena.conf
├── map_athena.conf
└── inter_athena.conf
```

## ⚙️ Seasonal Configuration

### seasonal.conf (Auto-generated)
```ini
current_season: 2
season_number: 1
auto_transition: true
transition_warning_days: 7
```

### Season Definitions (in seasonal.cpp)
Each season has:
```cpp
{
    SEASON_OLDTIMES,
    "OldTimes", "Classic Pre-Renewal Era",
    30,  // duration days
    false, false, false, false, false, false, false,  // formulas
    99, 70,  // max levels
    100, 100, 100, 100, 100,  // rate multipliers
    false, false, false, false, true,  // features
    true, true, true, true  // content locks
}
```

## 🔧 Customization

### Adding Custom Seasons
1. Edit `src/map/seasonal.cpp` → `setup_default_seasons()`
2. Add new `e_season_type` in `seasonal.hpp`
3. Define season config
4. Recompile Evolutivo model

### Modifying Season Behavior
- **Duration**: Change `duration_days` in season config
- **Auto-transition**: Set `auto_transition: false` in seasonal.conf
- **Warnings**: Adjust `transition_warning_days`
- **Rates**: Modify per-season multipliers

### Script Integration
```lua
-- Check current season
getseason()  -- Returns 0-3

-- Season change event
OnSeasonChange:
    announce "Season changed to " + getseasonname(), bc_all;
end;
```

## 🔄 How It Works

### Compile-Time
- Built with `ENABLE_SEASONAL=ON`
- All renewal features compiled in
- `IS_RENEWAL_*()` macros use runtime variables

### Runtime
1. Server starts → loads `conf/seasonal.conf`
2. Applies current season config → updates formula flags
3. Season timer runs → warns at `transition_warning_days`
4. On transition → broadcasts change → applies new config
5. State saved to `conf/seasonal.conf` on shutdown

### Formula Override
Source code uses:
```cpp
// Instead of #ifdef RENEWAL
if (IS_RENEWAL_ENABLED()) { /* renewal formula */ }
else { /* classic formula */ }

// Or via SeasonalSystem
if (SEASONAL_SYSTEM.is_renewal_enabled()) { ... }
```

## 🎯 Use Cases

### Progressive Server
- Season 1: OldTimes (classic launch)
- Season 2: Pre-RE (extended classes unlock)
- Season 3: RE (full renewal)
- Season 4: Custom (exclusive content)

### Event Server
- Weekly season rotations
- Each season = different gameplay
- Players adapt to changing mechanics

### Testing/Development
- Quickly test all eras
- Compare mechanics side-by-side
- No recompilation needed

## ⚠️ Notes
- Requires `ENABLE_SEASONAL=ON` at compile time
- All four eras' content must be in NPC/database folders
- Content locks prevent access to wrong-era content
- Player data persists across seasons
- Some features require client support for highest era
- Best with 2023+ compatible client