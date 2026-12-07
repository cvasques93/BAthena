<img src="doc/logo.png" align="right" height="90" />

# BAthena

![clang](https://img.shields.io/github/actions/workflow/status/cvasques93/BAthena/build_servers_clang.yml?label=clang%20build&logo=llvm) 
![cmake](https://img.shields.io/github/actions/workflow/status/cvasques93/BAthena/build_servers_cmake.yml?label=cmake%20build&logo=cmake)
![gcc](https://img.shields.io/github/actions/workflow/status/cvasques93/BAthena/build_servers_gcc.yml?label=gcc%20build&logo=gnu) 
![ms](https://img.shields.io/github/actions/workflow/status/cvasques93/BAthena/build_servers_msbuild.yml?label=ms%20build&logo=visualstudio) 
![GitHub](https://img.shields.io/github/license/cvasques93/BAthena.svg) 
![commit activity](https://img.shields.io/github/commit-activity/w/cvasques93/BAthena) 
![GitHub repo size](https://img.shields.io/github/repo-size/cvasques93/BAthena.svg)

> **BAthena** is a Brazilian fork of rAthena featuring **four distinct game models** that can be compiled and run independently, plus an **Evolutivo** seasonal model that cycles through eras. Written in C++, the program is very versatile and provides NPCs, warps and modifications.

**Project renamed to BAthena** (was brAthena) - Brazilian Athena

[Forum](https://rathena.org/board)|[Discord](https://rathena.org/discord)|[Wiki](https://github.com/rathena/rathena/wiki)|[FluxCP](https://github.com/rathena/FluxCP)
--------|--------|--------|--------

### 🎮 The Four Models

| Model | Era | Max Level | Jobs | Key Features |
|-------|-----|-----------|------|--------------|
| **OldTimes** | TRUE Classic (pre-2010, Ep 1-10) | **99/50** | **1st, 2nd only (NO Trans)** | Pure classic, no trans, no renewal |
| **Pre-RE** | Transitional (Ep 11-13) | 150/70 | **+ Transcendent + Extended** | Transcendent but no renewal formulas |
| **RE** | Renewal (Modern) | 175/60/70 | All (3rd, 4th, Extended, Summoner) | Full renewal mechanics |
| **Evolutivo** | Seasonal/Evolutionary | Dynamic | All (runtime toggle) | Cycles through eras via seasons |

### 🏗️ Architecture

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

## 🇧🇷 100% Português do Brasil

- ✅ Mensagens do servidor (`map_msg.conf`, `char_msg.conf`, `login_msg.conf`, `web_msg.conf`)
- ✅ Configs principais importam `brazil.conf`
- ✅ Taxas Brasil (10x EXP/Drop sugerido)
- ✅ MOTD & CharHelp GM em PT-BR
- ✅ Dicionário NPC (1000+ termos)
- ✅ Ferramentas tradução automática

## 🔄 Evolutivo Seasonal System

The Evolutivo model features a **runtime seasonal system** that allows switching between game eras without recompiling.

### Season Types

1. **OldTimes** (0) - Classic pre-renewal formulas
2. **Pre-RE** (1) - Transitional with extended classes
3. **RE** (2) - Full renewal formulas
3. **Custom** (3) - Custom content with boosted rates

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

## 📚 Documentation

- [BAthena Documentation](README_BRATHENA.md) - Complete 4-model documentation
- [Brazil PT-BR Guide](BRASIL_PTBR.md) - Portuguese Brazil localization guide
- [Model READMEs](models/) - Each model has its own README
- [rAthena Wiki](https://github.com/rathena/rathena/wiki) - Base documentation

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Follow the existing code style
4. Test all four models compile
5. Submit a pull request

## 📝 License

Based on rAthena (GPL-3.0). BAthena modifications follow the same license.

---

**BAthena Team** - Brazilian Ragnarok Online Emulator Community