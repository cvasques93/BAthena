// Copyright (c) BAthena Dev Teams - Licensed under GNU GPL
// Seasonal atcommands for 4-model fork

#include "seasonal.hpp"
#include "../common/showmsg.hpp"
#include "../common/utils.hpp"
#include "../common/strlib.hpp"
#include "../map/pc.hpp"
#include "../map/map.hpp"
#include "../map/clif.hpp"
#include "../map/atcommand.hpp"
#include <cstring>

#define ACMD_FUNC(name) bool name(int fd, struct map_session_data* sd, const char* command, const char* message)

ACMD_FUNC(atcommand_season) {
    if (!message || !*message) {
        // Show current season info
        const auto& state = SEASONAL_SYSTEM.get_state();
        const auto* config = SEASONAL_SYSTEM.get_season_config(state.current_season);
        
        char buf[512];
        snprintf(buf, sizeof(buf), 
            "Current Season: %s (Season #%d)\n"
            "Duration: %s\n"
            "Renewal Formulas: %s\n"
            "Max Level: %d/%d\n"
            "EXP Rate: %d%%/%d%%\n"
            "Drop Rate: %d%%",
            config ? config->name.c_str() : "Unknown",
            state.season_number,
            state.season_end > 0 ? "Limited" : "Infinite",
            state.renewal_enabled ? "Enabled" : "Disabled",
            config ? config->max_base_level : 0,
            config ? config->max_job_level : 0,
            config ? config->base_exp_multiplier : 100,
            config ? config->job_exp_multiplier : 100,
            config ? config->drop_multiplier : 100
        );
        clif_disp_onlyself(sd, buf, strlen(buf));
        return true;
    }
    
    // Parse season command
    char season_name[32];
    int duration = 0;
    sscanf(message, "%31s %d", season_name, &duration);
    
    e_season_type type = SEASON_MAX;
    if (strcmp(season_name, "oldtimes") == 0 || strcmp(season_name, "0") == 0) {
        type = SEASON_OLDTIMES;
    } else if (strcmp(season_name, "pre-re") == 0 || strcmp(season_name, "prere") == 0 || strcmp(season_name, "1") == 0) {
        type = SEASON_PRE_RE;
    } else if (strcmp(season_name, "re") == 0 || strcmp(season_name, "renewal") == 0 || strcmp(season_name, "2") == 0) {
        type = SEASON_RE;
    } else if (strcmp(season_name, "custom") == 0 || strcmp(season_name, "3") == 0) {
        type = SEASON_CUSTOM;
    } else if (strcmp(season_name, "next") == 0) {
        SEASONAL_SYSTEM.next_season(duration);
        return true;
    } else if (strcmp(season_name, "prev") == 0 || strcmp(season_name, "previous") == 0) {
        SEASONAL_SYSTEM.previous_season(duration);
        return true;
    } else if (strcmp(season_name, "auto") == 0) {
        SEASONAL_SYSTEM.get_state().auto_transition = true;
        clif_disp_onlyself(sd, "Auto season transition enabled.", 30);
        return true;
    } else if (strcmp(season_name, "manual") == 0) {
        SEASONAL_SYSTEM.get_state().auto_transition = false;
        clif_disp_onlyself(sd, "Auto season transition disabled.", 31);
        return true;
    } else {
        clif_disp_onlyself(sd, "Usage: @season [oldtimes|pre-re|re|custom|next|prev|auto|manual] [duration_days]", 80);
        return false;
    }
    
    if (SEASONAL_SYSTEM.set_season(type, duration)) {
        clif_disp_onlyself(sd, "Season changed successfully.", 26);
    } else {
        clif_disp_onlyself(sd, "Failed to change season.", 22);
    }
    return true;
}

ACMD_FUNC(atcommand_seasoninfo) {
    const auto& state = SEASONAL_SYSTEM.get_state();
    const auto* config = SEASONAL_SYSTEM.get_season_config(state.current_season);
    
    char buf[1024];
    snprintf(buf, sizeof(buf),
        "=== Seasonal System Info ===\n"
        "Current Season: %s (Season #%d)\n"
        "Season Type: %d\n"
        "Auto Transition: %s\n"
        "Days Until Transition: %d\n\n"
        "Formula Settings:\n"
        "  Renewal: %s\n"
        "  Renewal Cast: %s\n"
        "  Renewal Drop: %s\n"
        "  Renewal EXP: %s\n"
        "  Renewal LvDMG: %s\n"
        "  Renewal ASPD: %s\n"
        "  Renewal Stat: %s\n\n"
        "Level Caps:\n"
        "  Max Base: %d\n"
        "  Max Job: %d\n\n"
        "Rate Multipliers:\n"
        "  Base EXP: %d%%\n"
        "  Job EXP: %d%%\n"
        "  Drop: %d%%\n"
        "  Death Penalty Base: %d%%\n"
        "  Death Penalty Job: %d%%\n\n"
        "Features:\n"
        "  3rd Jobs: %s\n"
        "  4th Jobs: %s\n"
        "  Extended Jobs: %s\n"
        "  Summoner: %s\n"
        "  Transcendent: %s",
        config ? config->name.c_str() : "Unknown",
        state.season_number,
        state.current_season,
        state.auto_transition ? "Enabled" : "Disabled",
        SEASONAL_SYSTEM.get_days_until_transition(),
        state.renewal_enabled ? "Yes" : "No",
        state.renewal_cast_enabled ? "Yes" : "No",
        state.renewal_drop_enabled ? "Yes" : "No",
        state.renewal_exp_enabled ? "Yes" : "No",
        state.renewal_lvmg_enabled ? "Yes" : "No",
        state.renewal_aspd_enabled ? "Yes" : "No",
        state.renewal_stat_enabled ? "Yes" : "No",
        config ? config->max_base_level : 0,
        config ? config->max_job_level : 0,
        config ? config->base_exp_multiplier : 100,
        config ? config->job_exp_multiplier : 100,
        config ? config->drop_multiplier : 100,
        config ? config->death_penalty_base : 100,
        config ? config->death_penalty_job : 100,
        config && config->enable_3rd_jobs ? "Yes" : "No",
        config && config->enable_4th_jobs ? "Yes" : "No",
        config && config->enable_extended_jobs ? "Yes" : "No",
        config && config->enable_summoner ? "Yes" : "No",
        config && config->enable_transcendent ? "Yes" : "No"
    );
    clif_disp_onlyself(sd, buf, strlen(buf));
    return true;
}

// Register atcommands
void seasonal_atcommand_init() {
    AtCommandInfo info[] = {
        { "season", atcommand_season, 99, 0, 0 },
        { "seasoninfo", atcommand_seasoninfo, 99, 0, 0 },
    };
    
    for (size_t i = 0; i < sizeof(info)/sizeof(info[0]); i++) {
        atcommand_add(info[i].command, info[i].func, info[i].level, info[i].type, info[i].char_type);
    }
}