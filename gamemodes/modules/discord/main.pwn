#include <YSI_Coding\y_hooks>
#include <discord-connector>

// DCC_SendChannelMessage = WITH Markdown, formatting, etc
// DCC_SendChannelMessageEx = Sanitized (for user inputs etc)

new bool:g_DiscordBotEnabled = true;

#define DISCORD_GUILD_ID "1169839670453084200"

/* -- Channel IDs (DO NOT USE NAME FUNCTION AS ANY RENAME WILL BREAK THE SCRIPT!) -- */
#define DISCORD_CHANNEL_DISCORD_LOGS            "1420381022922604574"
#if defined BETA
#define DISCORD_CHANNEL_GENERAL_CHAT            "1495221160781287504"
#define DISCORD_CHANNEL_COMMANDS                "1495232855612063866"
#define DISCORD_CHANNEL_ADMIN_CHAT              "1514245486817579028"
#define DISCORD_CHANNEL_VIP_CHAT                "1521300118568177784"
#define DISCORD_CHANNEL_GENERAL_GAME_LOGS       "1499586193749311648"
#define DISCORD_CHANNEL_ADM_CMD                 "1500508556741447813"
#define DISCORD_CHANNEL_GROUP_LOGS              "1499622719598366861"
#else
#define DISCORD_CHANNEL_GENERAL_CHAT            "1521299425543061604"
#define DISCORD_CHANNEL_COMMANDS                "1521299169958953193"
#define DISCORD_CHANNEL_ADMIN_CHAT              "1521299123054182430"
#define DISCORD_CHANNEL_VIP_CHAT                "1378382037253230613"
#define DISCORD_CHANNEL_GENERAL_GAME_LOGS       "1521299319590752426"
#define DISCORD_CHANNEL_ADM_CMD                 "1521298054869815518"
#define DISCORD_CHANNEL_GROUP_LOGS              "1521299199029674034"
#endif

#define DISCORD_LEVEL_NONE                (0)
#define DISCORD_LEVEL_STANDARD_VIP        (1)
#define DISCORD_LEVEL_PREMIUM_VIP         (2)
#define DISCORD_LEVEL_ULTIMATE_VIP        (3)
#define DISCORD_LEVEL_JUNIOR_HELPER       (4)
#define DISCORD_LEVEL_SENIOR_HELPER       (5)
#define DISCORD_LEVEL_HEAD_HELPER         (6)
#define DISCORD_LEVEL_JUNIOR_ADMIN        (7)
#define DISCORD_LEVEL_GENERAL_ADMIN       (8)
#define DISCORD_LEVEL_SENIOR_ADMIN        (9)
#define DISCORD_LEVEL_HEAD_ADMIN          (10)
#define DISCORD_LEVEL_MANAGEMENT          (11)
#define DISCORD_LEVEL_FOUNDER             (12)

/* -- Role IDs -- */
// STAFF //
#define DISCORD_ROLE_MANAGEMENT "1229765505280245810"
#define DISCORD_ROLE_HEAD_ADMIN "1370002550279110766"
#define DISCORD_ROLE_SENIOR_ADMIN "1370002857163489312"
#define DISCORD_ROLE_GENERAL_ADMIN "1378378197376434367"
#define DISCORD_ROLE_JUNIOR_ADMIN "1378378402041696316"

// SECONDARY STAFF //
#define DISCORD_ROLE_RETIRED_MANAGEMENT "1407306285572952084"
#define DISCORD_ROLE_RETIRED_ADMIN "1398391101370667263"
#define DISCORD_ROLE_BETA_CHIEF "1381591267326169268"
#define DISCORD_ROLE_BETA_TESTER "1370858354464784405"
#define DISCORD_ROLE_HID_TEAM "1395068548509990996"

// HELPERS //
#define DISCORD_ROLE_HELPER_MANAGEMENT "1392214871281631402"
#define DISCORD_ROLE_HEAD_HELPER "1378378505615573092"
#define DISCORD_ROLE_SENIOR_HELPER "1378378613371703426"
#define DISCORD_ROLE_JUNIOR_HELPER "1378378904946096980"

// VIP ROLES //
#define DISCORD_ROLE_ULTIMATE_VIP "1378381622415593542"
#define DISCORD_ROLE_PREMIUM_VIP "1378381757778362378"
#define DISCORD_ROLE_STANDARD_VIP "1378381840242704394"

new 
    DCC_Guild:g_DiscordGuild,
    DCC_Channel:g_DiscordChannelGeneralChat,
    DCC_Channel:g_DiscordChannelDiscordLogs,
    //DCC_Channel:g_DiscordChannelCommands,
    DCC_Channel:g_DiscordChannelAdminChat,
    DCC_Channel:g_DiscordChannelVIPChat,
    DCC_Channel:g_DiscordChannelGeneralGameLogs,
    DCC_Channel:g_DiscordChannelAdmCmd,
    DCC_Channel:g_DiscordChannelGroupLogs,
    DCC_Role:g_DiscordRoleManagement,
    DCC_Role:g_DiscordRoleHeadAdmin,
    DCC_Role:g_DiscordRoleSeniorAdmin,
    DCC_Role:g_DiscordRoleGeneralAdmin,
    DCC_Role:g_DiscordRoleJuniorAdmin,
    DCC_Role:g_DiscordRoleRetiredManagement,
    DCC_Role:g_DiscordRoleRetiredAdmin,
    DCC_Role:g_DiscordRoleBetaChief,
    DCC_Role:g_DiscordRoleBetaTester,
    DCC_Role:g_DiscordRoleHidTeam,
    DCC_Role:g_DiscordRoleHelperManagement,
    DCC_Role:g_DiscordRoleHeadHelper,
    DCC_Role:g_DiscordRoleSeniorHelper,
    DCC_Role:g_DiscordRoleJuniorHelper,
    DCC_Role:g_DiscordRoleUltimateVip,
    DCC_Role:g_DiscordRolePremiumVip,
    DCC_Role:g_DiscordRoleStandardVip
;

hook OnScriptInit()
{
    g_DiscordGuild = DCC_FindGuildById(DISCORD_GUILD_ID);

    g_DiscordChannelGeneralChat = DCC_FindChannelById(DISCORD_CHANNEL_GENERAL_CHAT);
    g_DiscordChannelDiscordLogs = DCC_FindChannelById(DISCORD_CHANNEL_DISCORD_LOGS);
    //g_DiscordChannelCommands = DCC_FindChannelById(DISCORD_CHANNEL_COMMANDS);
    g_DiscordChannelAdminChat = DCC_FindChannelById(DISCORD_CHANNEL_ADMIN_CHAT);
    g_DiscordChannelVIPChat = DCC_FindChannelById(DISCORD_CHANNEL_VIP_CHAT);
    g_DiscordChannelGeneralGameLogs = DCC_FindChannelById(DISCORD_CHANNEL_GENERAL_GAME_LOGS);
    g_DiscordChannelAdmCmd = DCC_FindChannelById(DISCORD_CHANNEL_ADM_CMD);
    g_DiscordChannelGroupLogs = DCC_FindChannelById(DISCORD_CHANNEL_GROUP_LOGS);
    
    g_DiscordRoleManagement = DCC_FindRoleById(DISCORD_ROLE_MANAGEMENT);
    g_DiscordRoleHeadAdmin = DCC_FindRoleById(DISCORD_ROLE_HEAD_ADMIN);
    g_DiscordRoleSeniorAdmin = DCC_FindRoleById(DISCORD_ROLE_SENIOR_ADMIN);
    g_DiscordRoleGeneralAdmin = DCC_FindRoleById(DISCORD_ROLE_GENERAL_ADMIN);
    g_DiscordRoleJuniorAdmin = DCC_FindRoleById(DISCORD_ROLE_JUNIOR_ADMIN);
    g_DiscordRoleRetiredManagement = DCC_FindRoleById(DISCORD_ROLE_RETIRED_MANAGEMENT);
    g_DiscordRoleRetiredAdmin = DCC_FindRoleById(DISCORD_ROLE_RETIRED_ADMIN);
    g_DiscordRoleBetaChief = DCC_FindRoleById(DISCORD_ROLE_BETA_CHIEF);
    g_DiscordRoleBetaTester = DCC_FindRoleById(DISCORD_ROLE_BETA_TESTER);
    g_DiscordRoleHidTeam = DCC_FindRoleById(DISCORD_ROLE_HID_TEAM);
    g_DiscordRoleHelperManagement = DCC_FindRoleById(DISCORD_ROLE_HELPER_MANAGEMENT);
    g_DiscordRoleHeadHelper = DCC_FindRoleById(DISCORD_ROLE_HEAD_HELPER);
    g_DiscordRoleSeniorHelper = DCC_FindRoleById(DISCORD_ROLE_SENIOR_HELPER);
    g_DiscordRoleJuniorHelper = DCC_FindRoleById(DISCORD_ROLE_JUNIOR_HELPER);
    g_DiscordRoleUltimateVip = DCC_FindRoleById(DISCORD_ROLE_ULTIMATE_VIP);
    g_DiscordRolePremiumVip = DCC_FindRoleById(DISCORD_ROLE_PREMIUM_VIP);
    g_DiscordRoleStandardVip = DCC_FindRoleById(DISCORD_ROLE_STANDARD_VIP);

    if(g_DiscordGuild == DCC_INVALID_GUILD && g_DiscordChannelGeneralChat != DCC_INVALID_CHANNEL)
    {
        DCC_GetChannelGuild(g_DiscordChannelGeneralChat, g_DiscordGuild);
    }

    if(g_DiscordBotEnabled)
    {
        DCC_SendChannelMessage(g_DiscordChannelGeneralGameLogs, "Ultimate Roleplay has started successfully.");
        DiscordBot_ApplyPresence();
    }
    
    if(g_DiscordChannelGeneralGameLogs == DCC_INVALID_CHANNEL)
    {
        print("[URP Discord Bot] Discord game logs channel not found!");
    }
    return 1;
}

stock GetDiscordUserRoleName(DCC_User:user)
{
    static
		szRank[ 20 ],
		bool: hasManagement, bool: hasHA, bool: hasSA, bool: hasGA, bool: hasJA, bool: hasRetiredManagement, bool: hasRetiredAdmin, bool: hasBetaChief, bool: hasBetaTester, bool: hasHidTeam, bool: hasHelperManagement, bool: hasHeadHelper, bool: hasSeniorHelper, bool: hasJuniorHelper, bool: hasUltimateVip, bool: hasPremiumVip, bool: hasStandardVip;

	DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleManagement, hasManagement );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleHeadAdmin, hasHA );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleSeniorAdmin, hasSA );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleGeneralAdmin, hasGA );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleJuniorAdmin, hasJA );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleRetiredManagement, hasRetiredManagement );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleRetiredAdmin, hasRetiredAdmin );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleBetaChief, hasBetaChief );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleBetaTester, hasBetaTester );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleHidTeam, hasHidTeam );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleHelperManagement, hasHelperManagement );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleHeadHelper, hasHeadHelper );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleSeniorHelper, hasSeniorHelper );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleJuniorHelper, hasJuniorHelper );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleUltimateVip, hasUltimateVip );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRolePremiumVip, hasPremiumVip );
    DCC_HasGuildMemberRole( g_DiscordGuild, user, g_DiscordRoleStandardVip, hasStandardVip );

    if ( hasManagement ) szRank = "Management";
    else if ( hasHA ) szRank = "Head Admin";
    else if ( hasSA ) szRank = "Senior Admin";
    else if ( hasGA ) szRank = "General Admin";
    else if ( hasJA ) szRank = "Junior Admin";
    else if ( hasRetiredManagement ) szRank = "Retired Management";
    else if ( hasRetiredAdmin ) szRank = "Retired Admin";
    else if ( hasBetaChief ) szRank = "Beta Chief";
    else if ( hasBetaTester ) szRank = "Beta Tester";
    else if ( hasHidTeam ) szRank = "HID Team";
    else if ( hasHelperManagement ) szRank = "Helper Management";
    else if ( hasHeadHelper ) szRank = "Head Helper";
    else if ( hasSeniorHelper ) szRank = "Senior Helper";
    else if ( hasJuniorHelper ) szRank = "Junior Helper";
    else if ( hasUltimateVip ) szRank = "Ultimate VIP";
    else if ( hasPremiumVip ) szRank = "Premium VIP";
    else if ( hasStandardVip ) szRank = "Standard VIP";
    else szRank = "Player";

    return szRank;
}

stock BuildDiscordAuthorLabel(DCC_User:user)
{
    new label[32];
    new nickname[DCC_NICKNAME_SIZE];
    new username[DCC_USERNAME_SIZE];

    new roleName[32];
    roleName = GetDiscordUserRoleName(user);

    if (DCC_GetGuildMemberNickname(g_DiscordGuild, user, nickname, sizeof(nickname)) && nickname[0] != '\0')
    {
        format(label, sizeof(label), "%s %s", roleName, nickname);
        return label;
    }

    DCC_GetUserName(user, username, sizeof(username));
    format(label, sizeof(label), "%s %s", roleName, username);

    return label;
}

stock GetPlayerCount()
{
    new playerCount = 0;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i))
        {
            playerCount++;
        }
    }
    return playerCount;
}

stock DiscordBot_UpdateActivity()
{
    new activity[64];
    format(activity, sizeof(activity), "Watching %d players on U:RP", GetPlayerCount());
    DCC_SetBotActivity(activity);
}

stock DiscordBot_ApplyPresence()
{
    if(!g_DiscordBotEnabled)
    {
        DCC_SetBotPresenceStatus(INVISIBLE);
        DCC_ClearBotActivity();
        return;
    }

    DCC_SetBotPresenceStatus(ONLINE);
    DiscordBot_UpdateActivity();
}

stock bool:DiscordBot_SetEnabled(bool:enabled)
{
    if(g_DiscordBotEnabled == enabled) return true;

    if(!enabled)
    {
        DCC_SendChannelMessage(g_DiscordChannelDiscordLogs, "[URP Discord Bot] Discord bot module has been disabled.");
    }

    g_DiscordBotEnabled = enabled;
    DiscordBot_ApplyPresence();

    if(g_DiscordBotEnabled)
    {
        DCC_SendChannelMessage(g_DiscordChannelDiscordLogs, "[URP Discord Bot] Discord bot module has been enabled.");
    } 

    return true;
}

hook SecondTimer()
{
    if(!g_DiscordBotEnabled) return 1;
    #if defined BETA
    return 1;
    #else
    static counter = 0;

    if(counter++ >= 15)
    {
        counter = 0;
        DiscordBot_ApplyPresence();
    }

    return 1;
    #endif
}

stock SafeDiscordMessage(const input[], output[], size)
{
    new i = 0, j = 0, c;

    while ((c = input[i]) != '\0' && j < size - 1)
    {
        // =========================
        // STRIP SA-MP COLOR CODES
        // =========================
        if (c == '{')
        {
            new k = i + 1;
            while (input[k] != '\0' && input[k] != '}') k++;
            if (input[k] == '}')
            {
                i = k + 1;
                continue;
            }
        }

        // =========================
        // BLOCK @everyone / @here
        // =========================
        if (c == '@')
        {
            if (strfind(input[i], "@everyone", true) == 0)
            {
                i += 9;
                output[j++] = '@';
                output[j++] = ' ';
                continue;
            }
            if (strfind(input[i], "@here", true) == 0)
            {
                i += 5;
                output[j++] = '@';
                output[j++] = ' ';
                continue;
            }
        }

        // =========================
        // BLOCK DISCORD MENTIONS <@...>
        // =========================
        if (c == '<' && input[i + 1] == '@')
        {
            new k = i + 2;
            while (input[k] != '\0' && input[k] != '>') k++;
            if (input[k] == '>')
            {
                i = k + 1;
                continue;
            }
        }

        // =========================
        // STRIP DISCORD FORMATTING
        // =========================
        if (c == '`' || c == '*' || c == '_' || c == '~')
        {
            i++;
            continue;
        }

        output[j++] = c;
        i++;
    }

    output[j] = '\0';
    return j;
}

stock StripColorCodes(const input[], output[], maxlen)
{
    new i = 0, j = 0, c;

    while ((c = input[i]) != '\0' && j < maxlen - 1)
    {
        if (c == '{')
        {
            new k = i + 1;
            while (input[k] != '\0' && input[k] != '}') k++;
            if (input[k] == '}')
            {
                i = k + 1;
                continue;
            }
        }

        output[j++] = c;
        i++;
    }

    output[j] = '\0';
    return j;
}

fpublic SendAdmCmdLog(const fmt[], ...)
{
    if (!g_DiscordBotEnabled) return 1;

    new formatted[192];

    va_format(formatted, sizeof(formatted), fmt, va_start<1>);

    return DCC_SendChannelMessage(g_DiscordChannelAdmCmd, formatted);
}

fpublic DCC_SendChannelMessageEx(DCC_Channel:channel, const message[])
{
    if(!g_DiscordBotEnabled) return 1;

    new clean[256];

    SafeDiscordMessage(message, clean, sizeof(clean));
    StripColorCodes(clean, clean, sizeof(clean));

    return DCC_SendChannelMessage(channel, clean);
}

fpublic DCC_OnMessageCreate(DCC_Message:message)
{
    if(!g_DiscordBotEnabled) return 1;
    
	new realMsg[144];
	DCC_GetMessageContent(message, realMsg, sizeof(realMsg));
	
    new bool:flagged = false;
    if (strfind(realMsg, "http://", true) != -1 || strfind(realMsg, "https://", true) != -1 || strfind(realMsg, "www.", true) != -1 ||strfind(realMsg, ".com", true) != -1 || strfind(realMsg, ".net", true) != -1 || strfind(realMsg, ".org", true) != -1)
    {
        flagged = true;
    }
    else
    {
        for (new i = 0; realMsg[i] != '\0'; i++)
        {
            if (realMsg[i] == ':'
                && realMsg[i+1] >= '0' && realMsg[i+1] <= '9'
                && realMsg[i+2] >= '0' && realMsg[i+2] <= '9'
                && realMsg[i+3] >= '0' && realMsg[i+3] <= '9'
                && realMsg[i+4] >= '0' && realMsg[i+4] <= '9')
            {
                flagged = true;
                break;
            }
        }
    }

	new bool:IsBot;
	new DCC_Channel:channel;
	DCC_GetMessageChannel(message, channel);

	new DCC_User:author;
	DCC_GetMessageAuthor(message, author);
	DCC_IsUserBot(author, IsBot);

    if(IsBot) return 1;

	new user_name[33];
	DCC_GetGuildMemberNickname(g_DiscordGuild, author, user_name, sizeof(user_name));
	
    if(user_name[0] == '\0') 
    {
    	DCC_GetUserName(author, user_name, sizeof(user_name));
	}
	
    if(flagged && channel == g_DiscordChannelGeneralChat)
    {
		DCC_DeleteMessage(message);
		DCC_SendChannelMessage(g_DiscordChannelDiscordLogs, "GLOBAL FROM %s REMOVED FOR ANTI-AD. (%s)", user_name, realMsg);
        return 1;
    }
    
	if(channel == g_DiscordChannelGeneralChat && !IsBot) 
    {
		if(realMsg[0] == '!') return 1;

        new sender[96];
        sender = BuildDiscordAuthorLabel(author);

        new cleanMsg[144];
        DCC_EscapeMarkdown(realMsg, cleanMsg, sizeof(cleanMsg));
        StripColorCodes(cleanMsg, cleanMsg, sizeof(cleanMsg));

        foreach(new i : Player)
        {
            if(PlayerInfo[i][pToggleGlobal]) continue;
            SendClientMessageEx(i, 0x75D663FF, "(( ["COL_LIMITLESSBLUE"DISCORD{75D663}] %s: %s ))", sender, cleanMsg);
        }
        return 1;
	} 
    else if(channel == g_DiscordChannelVIPChat && !IsBot) 
    {
        if(realMsg[0] == '!') return 1;

        new sender[96];
        sender = BuildDiscordAuthorLabel(author);

        new cleanMsg[144];
        DCC_EscapeMarkdown(realMsg, cleanMsg, sizeof(cleanMsg));
        StripColorCodes(cleanMsg, cleanMsg, sizeof(cleanMsg));
        
        foreach(new i : Player)
        {
            if(PlayerInfo[i][pVIPPackage] > 0 && !PlayerInfo[i][pToggleVIP])
            {
                SendClientMessageEx(i, COLOR_VIP, "** ["COL_LIMITLESSBLUE"DISCORD{D909D9}] %s: %s **", sender, cleanMsg);
            }
        }
        return 1;
	} 
    else if(channel == g_DiscordChannelAdminChat && !IsBot)
    {
        if(realMsg[0] == '!') return 1;

        new sender[96];
        sender = BuildDiscordAuthorLabel(author);

        new cleanMsg[144];
        DCC_EscapeMarkdown(realMsg, cleanMsg, sizeof(cleanMsg));
        StripColorCodes(cleanMsg, cleanMsg, sizeof(cleanMsg));

        foreach(new i : Player)
        {
            if((PlayerInfo[i][pAdmin] > 0) && !PlayerInfo[i][pToggleAdmin])
            {
                        
                    if(strlen(realMsg) > MAX_SPLIT_LENGTH)
                    {
                        SendClientMessageEx(i, 0xffff00AA, "** ["COL_LIMITLESSBLUE"DISCORD{ffff00}] %s: %.*s... **", sender, MAX_SPLIT_LENGTH, cleanMsg);
                        SendClientMessageEx(i, 0xffff00AA, "** ["COL_LIMITLESSBLUE"DISCORD{ffff00}] %s: ...%s **", sender, cleanMsg[MAX_SPLIT_LENGTH], sizeof(cleanMsg) - MAX_SPLIT_LENGTH);
                    }
                    else
                    {
                        SendClientMessageEx(i, 0xffff00AA, "** ["COL_LIMITLESSBLUE"DISCORD{ffff00}] %s: %s **",  sender, cleanMsg);
                    }
            }
        }
    }
    return 1;
}

CMD:discord(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] != 6)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
    }

    new action[64];
    if(sscanf(params, "s[64]", action))
    {
        return SendClientMessage(playerid, COLOR_GREY, "Usage: /discord [toggle|status]");
    }

    if(strcmp(action, "toggle", true) == 0)
    {
        DiscordBot_SetEnabled(!g_DiscordBotEnabled);
        format(action, sizeof(action), "Discord bot module is now %s.", g_DiscordBotEnabled ? "enabled" : "disabled");
        return SendClientMessage(playerid, COLOR_LIMITLESSBLUE, action);
    }
    else if(strcmp(action, "status", true) == 0)
    {
        format(action, sizeof(action), "Discord bot module is currently %s.", g_DiscordBotEnabled ? "enabled" : "disabled");
        return SendClientMessage(playerid, COLOR_LIMITLESSBLUE, action);
    }

    return SendClientMessage(playerid, COLOR_GREY, "Usage: /discord [toggle|status]");
}
