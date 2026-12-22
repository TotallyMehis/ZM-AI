public void E_ConVarChange( ConVar convar, const char[] oldValue, const char[] newValue )
{
    if ( convar == g_ConVar_BotName ) 
    {
        SetBotName();
    }
    else if ( convar == g_ConVar_MaxPlayersDisable && g_bBackupEnabled ) 
    {
        if ( g_bEnabled && CheckMaxPlayers() && IsValidAI() && GetClientTeam( g_iBot ) != TEAM_ZM ) DisableAndRemoveAI();
        else if ( !g_bEnabled && !CheckMaxPlayers() )
        {
            g_bEnabled = true;
            if ( g_hThinkTimer == null ) g_hThinkTimer = CreateTimer( THINK_FREQ, T_BotThink, _, TIMER_REPEAT | TIMER_FLAG_NO_MAPCHANGE );
        }
    }
}
