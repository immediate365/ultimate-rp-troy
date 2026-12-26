#if !defined MAIN_INIT
	#error "Compiling from wrong script. (main.pwn)"
#endif

#include <YSI_Coding\y_hooks>


/*----------: Hooks :----------*/
hook OnPlayerConnect(playerid)
{
	new ip[128], string[256];
	GetPlayerIp(playerid, ip, sizeof ip);
	
	if(strcmp(ip, "127.0.0.1", true))
	{
		// format(string, sizeof string, "proxy.mind-media.com/block/proxycheck.php?ip=%s", ip);
		// format(string, sizeof string, "www.shroomery.org/ythan/proxycheck.php?ip=%s", ip);
		format(string, sizeof string, "blackbox.ipinfo.app/lookup/%s", ip);
		HTTP(playerid, HTTP_GET, string, "", "proxyCheck");
	}
	return 1;
}


/*----------: http.inc :----------*/
fpublic proxyCheck(index, response_code, data[])
{
	if(response_code == 200)
	{
		if(data[0] == 'Y')
		{
			SendAdminMessage(0xFFFF00FF, "AdmWarning: %s was kicked for proxy detection. [code 2]", GetPlayerRoleplayName(index));
	        Log_Write("log_cheat", "%s (uid: %i) was kicked for proxy detection. [code 2]", GetPlayerNameEx(index), PlayerInfo[index][pID]);
         	KickPlayer(index);
		}
	}
	return 1;
}