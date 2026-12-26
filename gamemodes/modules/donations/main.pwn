#include <a_http>
#include <requests>
#include <YSI_Server\y_colors>
#include <YSI_Coding\y_hooks>

#define DONATION_API_BASE_URL    "http://127.0.0.1:8800"
#define DONATION_API_KEY         "REDACTED"

new RequestsClient:gDonoCheck;
new gReqPlayer[1024];

hook OnGameModeInit()
{
    gDonoCheck = RequestsClient(DONATION_API_BASE_URL);
}

stock CheckDonation(playerid, serial[])
{
	new url[256], Request:id;
	format(url, sizeof(url), "api/serial/check?apikey=%s&serial=%s", DONATION_API_KEY, serial);

	id = RequestJSON(gDonoCheck, url, HTTP_METHOD_GET, "OnDonationCheck");
	gReqPlayer[_:id] = playerid;
	return 1;
}

stock RedeemDonation(playerid, const serial[])
{
    new url[256];

    format(url, sizeof(url), "api/serial/redeem?apikey=%s&serial=%s&redeemedBy=%s&redeemedByUID=%d", DONATION_API_KEY, serial, GetPlayerRoleplayName(playerid), PlayerInfo[playerid][pID], uid);
    RequestJSON(gDonoCheck, url, HTTP_METHOD_GET, "OnDonationRedeem");
}

fpublic OnDonationCheck(Request:id, E_HTTP_STATUS:status, Node:node)
{
	new playerid = gReqPlayer[_:id]; gReqPlayer[_:id] = INVALID_PLAYER_ID;

	if(playerid == INVALID_PLAYER_ID) return 1;
	if(status != HTTP_STATUS_OK) return SendClientMessage(playerid, -1, "API error");

	new bool:found, bool:redeemed;
	JsonGetBool(node, "found", found);
	JsonGetBool(node, "redeemed", redeemed);

	if(!found) 
    {
        return Dialog_Open(playerid, Dialog:DIALOG_NONE, DIALOG_STYLE_MSGBOX, "Ultimate Roleplay - Redeem Serial", ""GRAY"That serial number is invalid. Please try again with a valid serial number.", "Okay", "");
    }
	if(redeemed) 
    {
        return Dialog_Open(playerid, Dialog:DIALOG_NONE, DIALOG_STYLE_MSGBOX, "Ultimate Roleplay - Redeem Serial", ""GRAY"That serial number has already been redeemed.\n\nIf this is a mistake, please contact Management.", "Okay", "");
    }
	return Dialog_Open(playerid, Dialog:DIALOG_NONE, DIALOG_STYLE_MSGBOX, "Ultimate Roleplay - Redeem Serial", ""GRAY"Donation confirmed. Enjoy your rewards!", "Okay", "");
}

fpublic OnDonationRedeem(Request:id, E_HTTP_STATUS:status, Node:node)
{
	new playerid = gReqPlayer[_:id]; gReqPlayer[_:id] = INVALID_PLAYER_ID;

	if(playerid == INVALID_PLAYER_ID) return 1;
	if(status != HTTP_STATUS_OK) return SendClientMessage(playerid, -1, "Redeem API error, contact Grande.");
	
    new bool:success;
	JsonGetBool(node, "success", success);
	
    if(!success)
	{
		new err[128];
		JsonGetString(node, "error", err);
		return SendClientMessage(playerid, -1, err);
	}
	return SendClientMessage(playerid, -1, "Redeemed successfully");
}

hook OnPlayerDisconnect(playerid, reason)
{
    gReqPlayer[_:playerid] = INVALID_PLAYER_ID;
}

#if defined BETA
CMD:testredeem(playerid, params[])
{
    Dialog_Open(playerid, Dialog:DIALOG_REDEEM_DONATION_1, DIALOG_STYLE_INPUT, "Ultimate Roleplay | Redeem Serial", ""GRAY"To redeem your donation, please enter your serial below:", "Redeem", "Cancel");
	return 1;
}
#endif

DialogResponse:DIALOG_REDEEM_DONATION_1(playerid, response, listitem, inputtext[])
{
	if(response)
    {
        CheckDonation(playerid, inputtext);
    }
    return 1;
}
