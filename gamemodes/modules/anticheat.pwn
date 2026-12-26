#include <YSI_Coding\y_hooks>
#include <requests>

#define IPHUB_API_KEY "REDACTED"          

new gACWarns[MAX_PLAYERS];
new gACWarnTimer[MAX_PLAYERS];

static const ac_CheatNames[][] =
{
	"Anti-AirBreak (onfoot)",			// 0
	"Anti-AirBreak (in vehicle)",		// 1
	"Anti-teleport hack (onfoot)",		// 2
	"Anti-teleport hack (in vehicle)",	// 3
	"Anti-teleport hack (into/between vehicles)",	// 4
	"Anti-teleport hack (vehicle to player)",	// 5
	"Anti-teleport hack (pickups)",		// 6
	"Anti-FlyHack (onfoot)",			// 7
	"Anti-FlyHack (in vehicle)",		// 8
	"Anti-SpeedHack (onfoot)",			// 9
	"Anti-SpeedHack (in vehicle)",		// 10
	"Anti-Health hack (in vehicle)",	// 11
	"Anti-Health hack (onfoot)",		// 12
	"Anti-Armour hack",					// 13
	"Anti-Money hack",					// 14
	"Anti-Weapon hack",					// 15
	"Anti-Ammo hack (add)",				// 16
	"Anti-Ammo hack (infinite)",		// 17
	"Anti-Special actions hack",		// 18
	"Anti-GodMode from bullets (onfoot)",	// 19
	"Anti-GodMode from bullets (in vehicle)",	// 20
	"Anti-Invisible hack",				// 21
	"Anti-lagcomp-spoof",				// 22
	"Anti-Tuning hack",					// 23
	"Anti-Parkour mod",					// 24
	"Anti-Quick turn",					// 25
	"Anti-Rapid fire",					// 26
	"Anti-FakeSpawn",					// 27
	"Anti-FakeKill",					// 28
	"Anti-Pro Aim",						// 29
	"Anti-CJ run",						// 30
	"Anti-CarShot",						// 31
	"Anti-CarJack",						// 32
	"Anti-UnFreeze",					// 33
	"Anti-AFK Ghost",					// 34
	"Anti-Full Aiming",					// 35
	"Anti-Fake NPC",					// 36
	"Anti-Reconnect",					// 37
	"Anti-High ping",					// 38
	"Anti-Dialog hack",					// 39
	"Protection from sandbox",			// 40
	"Protection from invalid version",	// 41
	"Anti-Rcon hack",					// 42
	"Anti-Tuning crasher",				// 43
	"Anti-Invalid seat crasher",		// 44
	"Anti-Dialog crasher",				// 45
	"Anti-Attached object crasher",		// 46
	"Anti-Weapon Crasher",				// 47
	"Protection from connection flood",	// 48
	"Anti-callback functions flood",	// 49
	"Anti-flood by seat changing",		// 50
	"Anti-DoS",							// 51
	"Anti-NOPs"							// 52
};

static RequestsClient:g_IPHubClient;

stock IPHubGuard_Init()
{
    g_IPHubClient = RequestsClient("http://v2.api.iphub.info", RequestHeaders(
        "X-Key", IPHUB_API_KEY
    ));
    return 1;
}

hook OnGameModeInit()
{
    IPHubGuard_Init();
    return 1;
}

fpublic OnCheatDetected(playerid, const ip_address[], type, code)
{
	new logMsg[256];
	new clientName[MAX_PLAYER_NAME];
	GetPlayerName(playerid, clientName, sizeof(clientName));
	
	if(type)
	{
		// type 1 = IP only
		BlockIpAddress(ip_address, 0);
		format(logMsg, sizeof logMsg, "AdmWarn: IP BAN TRIGGERED - Player: %s (%d) | IP: %s", clientName, playerid, ip_address);
		SendAdminMessage(COLOR_YELLOW, logMsg);
		DCC_SendChannelMessage(g_DiscordChannelAdmCmd, logMsg);
	}
	else
	{
		// type 0 = playerid only
		new cheatName[128];
		if(code < sizeof ac_CheatNames)
		{
			strmid(cheatName, ac_CheatNames[code], 0, sizeof cheatName);
		}
		else
		{
			format(cheatName, sizeof cheatName, "Unknown Cheat Code (%d)", code);
		}
		if(PlayerInfo[playerid][pAdmin] >= 1 && PlayerInfo[playerid][pAdminDuty]) return 1; // Ignore admins on duty.
		if(PlayerInfo[playerid][pAdmin] >= 6) return 1;
		format(logMsg, sizeof logMsg, "CheatWarn: %s (%d) | Type: %s", clientName, playerid, cheatName);
		print(logMsg);
		SendAdminMessage(COLOR_YELLOW, logMsg);
		DCC_SendChannelMessage(g_DiscordChannelAdmCmd, logMsg);
		gACWarns[playerid]++;
		gACWarnTimer[playerid] = 60;
		switch(code)
		{
			case 39, 52, 47, 48: 
			{
				
				return 1; // Ones to only warn, not action upon.
			}
			case 4, 5, 7, 10, 11, 21, 44:
			{
				if(gACWarns[playerid] >= 3)
				{
					format(logMsg, sizeof logMsg, "AdmCmd: **%s (uid: %i)** was autobanned by **%s**. (%s)", GetPlayerRoleplayName(playerid), PlayerInfo[playerid][pID], SERVER_ANTICHEAT, cheatName);
					print(logMsg);
					SendAdminMessage(COLOR_YELLOW, logMsg);
					DCC_SendChannelMessage(g_DiscordChannelAdmCmd, logMsg);
					BanPlayer(playerid, SERVER_ANTICHEAT, logMsg);
				}
				else
				{
					format(logMsg, sizeof logMsg, "AdmWarn: %s (%d) may be using %s. Keep an eye on them.", clientName, playerid, cheatName);
					print(logMsg);
					SendAdminMessage(COLOR_YELLOW, logMsg);
					DCC_SendChannelMessage(g_DiscordChannelAdmCmd, logMsg);
				}
			}
			case 14, 32:
			{
				format(logMsg, sizeof logMsg, "AdmWarn: %s (%d) may be using %s. Keep an eye on them.", clientName, playerid, cheatName);
				print(logMsg);
				SendAdminMessage(COLOR_YELLOW, logMsg);
				DCC_SendChannelMessage(g_DiscordChannelAdmCmd, logMsg);
				return 1;
			}
			default:
			{
				new strtmp[sizeof KICK_MSG];
				format(strtmp, sizeof strtmp, KICK_MSG, code);
				SendClientMessage(playerid, -1, strtmp);
				format(logMsg, sizeof logMsg, "AdmWarn: %s (%d) has been kicked by %s for using %s.", clientName, playerid, SERVER_ANTICHEAT, cheatName);
				print(logMsg);
				SendAdminMessage(COLOR_YELLOW, logMsg);
				DCC_SendChannelMessage(g_DiscordChannelAdmCmd, logMsg);
				AntiCheatKickWithDesync(playerid, code);
			}
		}
		
	}
	return 1;
}

new g_IPHubRequest[MAX_PLAYERS];
new bool:g_VPNCheckEnabled = true;

CMD:togglevpns(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 6) return 0;
	if(g_VPNCheckEnabled)
	{
		g_VPNCheckEnabled = false;
		SendClientMessage(playerid, COLOR_LIGHTBLUE, "VPN detection has been disabled.");
		SendAdminMessage(COLOR_YELLOW, "%s has disabled VPN detection.", GetPlayerRoleplayName(playerid));
	}
	else
	{
		g_VPNCheckEnabled = true;
		SendClientMessage(playerid, COLOR_LIGHTBLUE, "VPN detection has been enabled.");
		SendAdminMessage(COLOR_YELLOW, "%s has enabled VPN detection.", GetPlayerRoleplayName(playerid));
	}
	return 1;
}

hook OnPlayerConnect(playerid)
{
    gACWarns[playerid] = 0;

	if(g_VPNCheckEnabled)
	{
		new ip[16], url[64];
		GetPlayerIp(playerid, ip, sizeof(ip));
		format(url, sizeof(url), "/ip/%s", ip);

		new Request:req = RequestJSON(g_IPHubClient, url, HTTP_METHOD_GET, "IPHubGuard_OnResponse");
		g_IPHubRequest[playerid] = _:req;
    }
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
	g_IPHubRequest[playerid] = INVALID_PLAYER_ID;
	gACWarns[playerid] = 0;
	return 1;
}

fpublic IPHubGuard_OnResponse(Request:id, E_HTTP_STATUS:status, Node:node)
{
    new playerid = -1;
    for (new i; i < MAX_PLAYERS; i++)
    {
        if (IsPlayerConnected(i) && g_IPHubRequest[i] == _:id)
        {
            playerid = i;
            break;
        }
    }

    if (playerid == -1)
        return 1;

    if (_:status != 200)
    {
        CallLocalFunction("OnIPHubResult", "dd", playerid, -1);
        return 1;
    }

    new blockValue = -1;
    JsonGetInt(node, "block", blockValue);

    CallLocalFunction("OnIPHubResult", "dd", playerid, blockValue);
    return 1;
}

fpublic OnRequestFailure(Request:id, errorCode, errorMessage[], len)
{
    #pragma unused id, errorCode, errorMessage, len
    return 1;
}

fpublic OnIPHubResult(playerid, blockValue)
{
    if (blockValue > 0)
    {
        SendClientMessage(playerid, 0xFF0000FF, "VPNs, proxies and datacenter IPs are not allowed on this server.");
        Kick(playerid);
    }
    return 1;
}
