// Copyright (c) BAthena Dev Teams - Licensed under GNU GPL
// Seasonal/Evolutivo System for 4-model fork

#include "seasonal.hpp"
#include "../common/showmsg.hpp"
#include "../common/timer.hpp"
#include "../common/utils.hpp"
#include "../common/strlib.hpp"
#include "../common/conf.hpp"
#include "../map/pc.hpp"
#include "../map/map.hpp"
#include "../map/battle.hpp"
#include <fstream>
#include <sstream>

// Extern variables for IS_RENEWAL_* macros in renewal.hpp
bool seasonal_renewal_enabled = true;
bool seasonal_renewal_cast_enabled = true;
bool seasonal_renewal_drop_enabled = true;
bool seasonal_renewal_exp_enabled = true;
bool seasonal_renewal_lvmg_enabled = true;
bool seasonal_renewal_aspd_enabled = true;
bool seasonal_renewal_stat_enabled = true;

SeasonalSystem& SeasonalSystem::instance() {
    static SeasonalSystem instance;
    return instance;
}

bool SeasonalSystem::init() {
    if (initialized_) {
        ShowWarning("SeasonalSystem: Already initialized.\n");
        return true;
    }
    
    setup_default_seasons();
    state_.current_season = SEASON_RE; // Default to Renewal
    state_.season_number = 1;
    state_.auto_transition = true;
    state_.transition_warning_days = 7;
    state_.season_start = time(nullptr);
    state_.season_end = 0;
    
    // Load config if exists
    load_config("conf/seasonal.conf");
    
    // Apply current season config
    apply_season_config(state_.current_season);
    
    initialized_ = true;
    ShowStatus("SeasonalSystem: Initialized. Current season: %s\n", get_season_name(state_.current_season));
    return true;
}

void SeasonalSystem::finalize() {
    if (!initialized_) return;
    
    save_config("conf/seasonal.conf");
    initialized_ = false;
    ShowStatus("SeasonalSystem: Finalized.\n");
}

void SeasonalSystem::setup_default_seasons() {
    // SEASON_OLDTIMES - TRUE Classic Pre-Renewal (NO Transcendent)
    seasons_[SEASON_OLDTIMES] = {
        SEASON_OLDTIMES,
        "OldTimes",
        "TRUE Classic Pre-Renewal Era (pre-2010, NO Trans)",
        30,
        0, 0,
        false, false, false, false, false, false, false,
        99, 50,
        100, 100, 100, 100, 100,
        false, false, false, false, false,
        true, true, true, true
    };
    
    // SEASON_PRE_RE - Transitional Pre-Renewal
    seasons_[SEASON_PRE_RE] = {
        SEASON_PRE_RE,
        "Pre-RE",
        "Transitional Pre-Renewal with Extended Classes",
        30,
        0, 0,
        false, false, false, false, false, false, false,
        150, 70,
        100, 100, 100, 100, 100,
        true, false, true, false, true,
        true, true, true, true
    };
    
    // SEASON_RE - Renewal
    seasons_[SEASON_RE] = {
        SEASON_RE,
        "RE",
        "Renewal Era (Modern, 3rd/4th Jobs)",
        30,
        0, 0,
        true, true, true, true, true, true, true,
        175, 70,
        100, 100, 100, 100, 100,
        true, true, true, true, true,
        false, false, false, false
    };
    
    // SEASON_CUSTOM - Custom Content
    seasons_[SEASON_CUSTOM] = {
        SEASON_CUSTOM,
        "Custom",
        "Custom Content Season",
        30,
        0, 0,
        true, true, true, true, true, true, true,
        200, 100,
        150, 150, 150, 50, 50,
        true, true, true, true, true,
        false, false, false, false
    };
}

void SeasonalSystem::apply_season_config(e_season_type type) {
    if (type >= SEASON_MAX) return;
    
    const s_season_config& config = seasons_[type];
    state_.current_season = type;
    state_.season_start = time(nullptr);
    
    if (config.duration_days > 0) {
        state_.season_end = state_.season_start + (config.duration_days * 86400);
    } else {
        state_.season_end = 0;
    }
    
    update_formula_flags();
    
    ShowStatus("SeasonalSystem: Applied season '%s' (Type: %d)\n", config.name.c_str(), type);
}

void SeasonalSystem::update_formula_flags() {
    const s_season_config& config = seasons_[state_.current_season];
    
    state_.renewal_enabled = config.use_renewal_formulas;
    state_.renewal_cast_enabled = config.use_renewal_cast;
    state_.renewal_drop_enabled = config.use_renewal_drop;
    state_.renewal_exp_enabled = config.use_renewal_exp;
    state_.renewal_lvmg_enabled = config.use_renewal_lvmg;
    state_.renewal_aspd_enabled = config.use_renewal_aspd;
    state_.renewal_stat_enabled = config.use_renewal_stat;
    
    // Update extern variables for macros
    seasonal_renewal_enabled = state_.renewal_enabled;
    seasonal_renewal_cast_enabled = state_.renewal_cast_enabled;
    seasonal_renewal_drop_enabled = state_.renewal_drop_enabled;
    seasonal_renewal_exp_enabled = state_.renewal_exp_enabled;
    seasonal_renewal_lvmg_enabled = state_.renewal_lvmg_enabled;
    seasonal_renewal_aspd_enabled = state_.renewal_aspd_enabled;
    seasonal_renewal_stat_enabled = state_.renewal_stat_enabled;
}

bool SeasonalSystem::set_season(e_season_type type, int duration_days) {
    if (type >= SEASON_MAX) {
        ShowError("SeasonalSystem: Invalid season type %d\n", type);
        return false;
    }
    
    if (state_.current_season == type) {
        ShowInfo("SeasonalSystem: Already in season %s\n", get_season_name(type));
        return true;
    }
    
    e_season_type old_season = state_.current_season;
    
    // Override duration if provided
    if (duration_days > 0) {
        seasons_[type].duration_days = duration_days;
    }
    
    on_season_end(old_season);
    apply_season_config(type);
    state_.season_number++;
    on_season_start(type);
    on_season_transition(old_season, type);
    broadcast_season_change(type);
    
    return true;
}

bool SeasonalSystem::next_season(int duration_days) {
    e_season_type next = static_cast<e_season_type>((state_.current_season + 1) % SEASON_MAX);
    return set_season(next, duration_days);
}

bool SeasonalSystem::previous_season(int duration_days) {
    e_season_type prev = static_cast<e_season_type>((state_.current_season + SEASON_MAX - 1) % SEASON_MAX);
    return set_season(prev, duration_days);
}

e_season_type SeasonalSystem::get_current_season() const {
    return state_.current_season;
}

const s_season_config* SeasonalSystem::get_season_config(e_season_type type) const {
    if (type >= SEASON_MAX) return nullptr;
    return &seasons_[type];
}

const s_season_state& SeasonalSystem::get_state() const {
    return state_;
}

bool SeasonalSystem::is_renewal_enabled() const {
    return state_.renewal_enabled;
}

bool SeasonalSystem::is_renewal_cast_enabled() const {
    return state_.renewal_cast_enabled;
}

bool SeasonalSystem::is_renewal_drop_enabled() const {
    return state_.renewal_drop_enabled;
}

bool SeasonalSystem::is_renewal_exp_enabled() const {
    return state_.renewal_exp_enabled;
}

bool SeasonalSystem::is_renewal_lvmg_enabled() const {
    return state_.renewal_lvmg_enabled;
}

bool SeasonalSystem::is_renewal_aspd_enabled() const {
    return state_.renewal_aspd_enabled;
}

bool SeasonalSystem::is_renewal_stat_enabled() const {
    return state_.renewal_stat_enabled;
}

void SeasonalSystem::on_season_start(e_season_type type) {
    const s_season_config& config = seasons_[type];
    ShowStatus("SeasonalSystem: Season '%s' started (Season #%d)\n", config.name.c_str(), state_.season_number);
    
    // Log to server log
    char buf[256];
    snprintf(buf, sizeof(buf), "Season %d (%s) started", state_.season_number, config.name.c_str());
    log_message(LOG_INFO, buf);
}

void SeasonalSystem::on_season_end(e_season_type type) {
    const s_season_config& config = seasons_[type];
    ShowStatus("SeasonalSystem: Season '%s' ended (Season #%d)\n", config.name.c_str(), state_.season_number);
    
    // Log to server log
    char buf[256];
    snprintf(buf, sizeof(buf), "Season %d (%s) ended", state_.season_number, config.name.c_str());
    log_message(LOG_INFO, buf);
}

void SeasonalSystem::on_season_transition(e_season_type from, e_season_type to) {
    const char* from_name = get_season_name(from);
    const char* to_name = get_season_name(to);
    ShowStatus("SeasonalSystem: Transition from '%s' to '%s'\n", from_name, to_name);
    
    // Log to server log
    char buf[256];
    snprintf(buf, sizeof(buf), "Season transition: %s -> %s", from_name, to_name);
    log_message(LOG_INFO, buf);
}

bool SeasonalSystem::load_config(const char* config_file) {
    std::ifstream file(config_file);
    if (!file.is_open()) {
        ShowInfo("SeasonalSystem: Config file '%s' not found, using defaults.\n", config_file);
        return false;
    }
    
    std::string line;
    while (std::getline(file, line)) {
        // Skip comments and empty lines
        if (line.empty() || line[0] == '#' || line[0] == '/') continue;
        
        // Parse key: value
        size_t pos = line.find(':');
        if (pos == std::string::npos) continue;
        
        std::string key = line.substr(0, pos);
        std::string value = line.substr(pos + 1);
        trim(key);
        trim(value);
        
        if (key == "current_season") {
            int season = atoi(value.c_str());
            if (season >= 0 && season < SEASON_MAX) {
                state_.current_season = static_cast<e_season_type>(season);
            }
        } else if (key == "season_number") {
            state_.season_number = atoi(value.c_str());
        } else if (key == "auto_transition") {
            state_.auto_transition = (value == "true" || value == "yes" || value == "1");
        } else if (key == "transition_warning_days") {
            state_.transition_warning_days = atoi(value.c_str());
        }
    }
    
    file.close();
    apply_season_config(state_.current_season);
    ShowStatus("SeasonalSystem: Loaded config from '%s'\n", config_file);
    return true;
}

bool SeasonalSystem::save_config(const char* config_file) const {
    std::ofstream file(config_file);
    if (!file.is_open()) {
        ShowError("SeasonalSystem: Failed to open config file '%s' for writing.\n", config_file);
        return false;
    }
    
    file << "# BAthena Seasonal System Configuration\n";
    file << "# Generated automatically - do not edit manually\n\n";
    
    file << "current_season: " << static_cast<int>(state_.current_season) << "\n";
    file << "season_number: " << state_.season_number << "\n";
    file << "auto_transition: " << (state_.auto_transition ? "true" : "false") << "\n";
    file << "transition_warning_days: " << state_.transition_warning_days << "\n";
    
    file.close();
    ShowStatus("SeasonalSystem: Saved config to '%s'\n", config_file);
    return true;
}

void SeasonalSystem::broadcast_season_change(e_season_type new_season) {
    const s_season_config& config = seasons_[new_season];
    char message[512];
    snprintf(message, sizeof(message), 
        "The world has entered a new era: %s (Season #%d)!", 
        config.name.c_str(), state_.season_number);
    
    // Broadcast to all online players
    intif_broadcast(message, strlen(message), BC_DEFAULT);
    
    // Also send a notice to each player
    struct s_mapiterator* iter = mapit_getallusers();
    for (TBL_PC* sd = (TBL_PC*)mapit_first(iter); mapit_exists(iter); sd = (TBL_PC*)mapit_next(iter)) {
        clif_disp_onlyself(sd, message, strlen(message));
    }
    mapit_free(iter);
}

void SeasonalSystem::broadcast_season_warning(int days_remaining) {
    char message[512];
    snprintf(message, sizeof(message), 
        "Warning: Current season ends in %d day(s). Prepare for the transition!", 
        days_remaining);
    
    intif_broadcast(message, strlen(message), BC_DEFAULT);
}

const char* SeasonalSystem::get_season_name(e_season_type type) {
    static const char* names[] = {
        "OldTimes",
        "Pre-RE",
        "RE",
        "Custom",
        "Unknown"
    };
    
    if (type >= SEASON_MAX) return names[SEASON_MAX];
    return names[type];
}

int SeasonalSystem::get_days_until_transition() {
    if (state_.season_end == 0) return -1; // No end date set
    
    time_t now = time(nullptr);
    if (now >= state_.season_end) return 0;
    
    return static_cast<int>((state_.season_end - now) / 86400) + 1;
}