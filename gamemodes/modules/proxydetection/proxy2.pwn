#if !defined MAIN_INIT
	#error "Compiling from wrong script. (main.pwn)"
#endif

#include <YSI_Coding\y_hooks>


/*----------: Hooks :----------*/
hook OnPlayerConnect(playerid)
{
    new 
		plrIP[16],
		link[128];
    GetPlayerIp(playerid, plrIP, sizeof(plrIP));
    format(link, sizeof(link), "check.getipintel.net/check.php?ip=%s&contact=redacted@example.com", plrIP);
    HTTP(playerid, HTTP_GET, link, "", "OnProxyResponse");
	return 1;
}


/*----------: HTTP Returns :----------*/
fpublic OnProxyResponse(playerid, response_code, data[])
{
    if(response_code == 200 && IsPlayerConnected(playerid))
    {
        new Float:proxyscore = floatstr(data);

        if(proxyscore > 1.01)
        {
            SendAdminMessage(COLOR_YELLOW, "AdmWarning: %s was kicked for proxy detection. [proxyscore = %.1f]", GetPlayerRoleplayName(playerid),proxyscore);
            Log_Write("log_cheat", "%s (uid: %i) was kicked for proxy detection. [proxyscore=%.1f]", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID], proxyscore);
            KickPlayer(playerid);
		}
    }
	return 1;
}