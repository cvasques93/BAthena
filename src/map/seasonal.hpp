// Copyright (c) BAthena Dev Teams - Licensed under GNU GPL
// Seasonal/Evolutivo System for 4-model fork

#ifndef MAP_SEASONAL_HPP
#define MAP_SEASONAL_HPP

#include "../common/cbasetypes.hpp"
#include <string>

/// Season types for the evolutivo model
enum e_season_type {
    SEASON_OLDTIMES = 0,    ///< TRUE Classic Pre-Renewal (pre-2010, NO Transcendent)
    SEASON_PRE_RE = 1,      ///< Transitional Pre-Renewal (with Transcendent + Extended)
    SEASON_RE = 2,          ///< Renewal (modern, 3rd/4th jobs)
    SEASON_CUSTOM = 3,      ///< Custom content season
    SEASON_MAX
};

/// Seasonal configuration structure
struct s_season_config {
    e_season_type type;
    std::string name;
    std::string description;
    int duration_days;           ///< Season duration in days (0 = infinite)
    time_t start_time;           ///< Unix timestamp of season start
    time_t end_time;             ///< Unix timestamp of season end (0 = not set)
    
    // Formula overrides
    bool use_renewal_formulas;
    bool use_renewal_cast;
    bool use_renewal_drop;
    bool use_renewal_exp;
    bool use_renewal_lvmg;
    bool use_renewal_aspd;
    bool use_renewal_stat;
    
    // Level caps
    int max_base_level;
    int max_job_level;
    
    // Rate multipliers (percentage)
    int base_exp_multiplier;
    int job_exp_multiplier;
    int drop_multiplier;
    int death_penalty_base;
    int death_penalty_job;
    
    // Feature flags
    bool enable_3rd_jobs;
    bool enable_4th_jobs;
    bool enable_extended_jobs;
    bool enable_summoner;
    bool enable_transcendent;
    
    // Content locks
    bool lock_renewal_maps;
    bool lock_renewal_items;
    bool lock_renewal_skills;
    bool lock_renewal_monsters;
};

/// Global seasonal state
struct s_season_state {
    e_season_type current_season;
    int season_number;           ///< Sequential season number (1, 2, 3...)
    time_t season_start;
    time_t season_end;
    bool auto_transition;        ///< Automatically transition to next season
    int transition_warning_days; ///< Days before transition to warn players
    
    // Runtime formula flags (used by IS_RENEWAL_* macros)
    bool renewal_enabled;
    bool renewal_cast_enabled;
    bool renewal_drop_enabled;
    bool renewal_exp_enabled;
    bool renewal_lvmg_enabled;
    bool renewal_aspd_enabled;
    bool renewal_stat_enabled;
};

/// Seasonal system interface
class SeasonalSystem {
public:
    static SeasonalSystem& instance();
    
    // Initialization
    bool init();
    void finalize();
    
    // Season control
    bool set_season(e_season_type type, int duration_days = 0);
    bool next_season(int duration_days = 0);
    bool previous_season(int duration_days = 0);
    e_season_type get_current_season() const;
    const s_season_config* get_season_config(e_season_type type) const;
    const s_season_state& get_state() const;
    
    // Runtime formula checks (used by IS_RENEWAL_* macros)
    bool is_renewal_enabled() const;
    bool is_renewal_cast_enabled() const;
    bool is_renewal_drop_enabled() const;
    bool is_renewal_exp_enabled() const;
    bool is_renewal_lvmg_enabled() const;
    bool is_renewal_aspd_enabled() const;
    bool is_renewal_stat_enabled() const;
    
    // Season events
    void on_season_start(e_season_type type);
    void on_season_end(e_season_type type);
    void on_season_transition(e_season_type from, e_season_type to);
    
    // Configuration
    bool load_config(const char* config_file);
    bool save_config(const char* config_file) const;
    
    // Player notifications
    void broadcast_season_change(e_season_type new_season);
    void broadcast_season_warning(int days_remaining);
    
    // Script commands
    static const char* get_season_name(e_season_type type);
    static int get_days_until_transition();

private:
    SeasonalSystem() = default;
    ~SeasonalSystem() = default;
    SeasonalSystem(const SeasonalSystem&) = delete;
    SeasonalSystem& operator=(const SeasonalSystem&) = delete;
    
    s_season_state state_;
    s_season_config seasons_[SEASON_MAX];
    bool initialized_;
    
    void apply_season_config(e_season_type type);
    void setup_default_seasons();
    void update_formula_flags();
};

// Convenience macros for use in source code
#define SEASONAL_SYSTEM SeasonalSystem::instance()

// Extern variables for IS_RENEWAL_* macros in renewal.hpp
extern bool seasonal_renewal_enabled;
extern bool seasonal_renewal_cast_enabled;
extern bool seasonal_renewal_drop_enabled;
extern bool seasonal_renewal_exp_enabled;
extern bool seasonal_renewal_lvmg_enabled;
extern bool seasonal_renewal_aspd_enabled;
extern bool seasonal_renewal_stat_enabled;

// Atcommand initialization
void seasonal_atcommand_init(void);

#endif // MAP_SEASONAL_HPP