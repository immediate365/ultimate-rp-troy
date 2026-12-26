#if !defined MAIN_INIT
	#error "Compiling from wrong script. (rp.pwn)"
#endif

#include <YSI_Coding\y_hooks>

#define JOB_BUTCHER         (5)        // change to match your job ID
#define BUTCHER_PAY_RATE    (30)       // $ per spoiled piece
#define BUTCHER_COOLDOWN_MS (60000)    // cooldown in milliseconds (60000 = 60 seconds)

enum E_BUTCHER
{
    bool:OnWork,
    bool:InWork,
    bool:BadMeat,
    BadMeatDel,
    OldSkin
}
new Butcher[MAX_PLAYERS][E_BUTCHER];

new Butcher_Object[MAX_PLAYERS][2];
new Butcher_Area;
new Butcher_Pickup_Enter[2];
new Butcher_CooldownUntil[MAX_PLAYERS]; // stores GetTickCount() ms timestamp until which player must wait

enum
{
    DIALOG_BUTCHER_MAIN,
    DIALOG_BUTCHER_INFO
};

hook OnGameModeInit()
{
    new tmpobj = CreateDynamicObject(1439, 944.4368, 2127.6606, 1010.0212, 0.0, 0.0, -90.0);
    SetDynamicObjectMaterial(tmpobj, 0, 2803, "cj_meaty", "CJ_FLESH_2", 0x00000000);

    CreatePickup(1275, 23, 960.7062, 2099.4375, 1011.0248, 0); // work start
    Butcher_Area = CreateDynamicSphere(960.7062, 2099.4375, 1011.0248, 2.0);

    Butcher_Pickup_Enter[0] = CreatePickup(1318, 23, 1374.1469, 405.0240, 19.9555, 0);
    Butcher_Pickup_Enter[1] = CreatePickup(1318, 23, 965.3796, 2107.9758, 1011.0303, 0);

    CreateDynamic3DTextLabel("Start Work: {F7AE11}H", -1, 940.8611, 2122.4094, 1011.0303, 5.0, .testlos = 1);

    // clear cooldowns
    for (new i = 0; i < MAX_PLAYERS; i++) Butcher_CooldownUntil[i] = 0;
    return 1;
}

hook OnPlayerPickUpPickup(playerid, pickupid)
{
    if (pickupid == Butcher_Pickup_Enter[0])
    {
        SetPlayerPos(playerid, 962.1105, 2107.3452, 1011.0303);
        SetPlayerFacingAngle(playerid, 91.9221);
        SetPlayerInterior(playerid, 1);
    }
    else if (pickupid == Butcher_Pickup_Enter[1])
    {
        SetPlayerPos(playerid, 1371.3191, 406.1893, 19.7578);
        SetPlayerFacingAngle(playerid, 69.9652);
        SetPlayerInterior(playerid, 0);

        if (Butcher[playerid][OnWork])
            Butcher_EndWork(playerid, true);
    }
    return 1;
}

hook OnPlayerEnterDynamicArea(playerid, areaid)
{
    if (areaid != Butcher_Area) return 1;

    if (!PlayerHasJob(playerid, JOB_BUTCHER))
        return SendClientMessage(playerid, -1, "You are not employed as a Butcher.");

    if (!Butcher[playerid][OnWork])
        ShowPlayerDialog(playerid, DIALOG_BUTCHER_MAIN, DIALOG_STYLE_MSGBOX,
            "Butcher Job", "{FFFFFF}Do you want to start working on the Assembly line?", "Yes", "No");
    else
        ShowPlayerDialog(playerid, DIALOG_BUTCHER_MAIN, DIALOG_STYLE_MSGBOX,
            "Butcher Job", "{FFFFFF}Do you want to finish working on the Assembly line?", "Yes", "No");

    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    Butcher_Cleanup(playerid);
    return 1;
}

hook OnPlayerSpawn(playerid)
{
    Butcher_Cleanup(playerid);
    return 1;
}

stock Butcher_Cleanup(playerid)
{
    if (IsValidDynamicObject(Butcher_Object[playerid][0])) DestroyDynamicObject(Butcher_Object[playerid][0]);
    if (IsValidDynamicObject(Butcher_Object[playerid][1])) DestroyDynamicObject(Butcher_Object[playerid][1]);
    Butcher[playerid][InWork] = false;
    return 1;
}

stock Butcher_EndWork(playerid, bool:pay)
{
    Butcher_Cleanup(playerid);
    SetPlayerSkin(playerid, Butcher[playerid][OldSkin]);

    if (pay)
    {
        new str[96];
        format(str, sizeof(str), "You threw out %d spoiled pieces. Salary: $%d",
            Butcher[playerid][BadMeatDel], Butcher[playerid][BadMeatDel] * BUTCHER_PAY_RATE);
        SendClientMessage(playerid, -1, str);
        GivePlayerMoney(playerid, Butcher[playerid][BadMeatDel] * BUTCHER_PAY_RATE);
    }

    // set cooldown timestamp
    Butcher_CooldownUntil[playerid] = GetTickCount() + BUTCHER_COOLDOWN_MS;

    Butcher[playerid][OnWork] = false;
    Butcher[playerid][InWork] = false;
    Butcher[playerid][BadMeat] = false;
    Butcher[playerid][BadMeatDel] = 0;
    return 1;
}

stock Butcher_SpawnMeat(playerid)
{
    Butcher_Object[playerid][0] = CreateDynamicObject(2806, 942.3492, 2131.8152, 1011.2265, 0.0, 0.0, 0.0, playerid + 1);

    if (random(2))
    {
        Butcher[playerid][BadMeat] = true;
        SetDynamicObjectMaterial(Butcher_Object[playerid][0], 0, 5421, "laesmokecnthus", "greenwall4", 0x00000000);
    }
    else Butcher[playerid][BadMeat] = false;

    MoveDynamicObject(Butcher_Object[playerid][0], 942.3492, 2123.8904, 1011.2265, 2.0);
    Streamer_SetIntData(STREAMER_TYPE_OBJECT, Butcher_Object[playerid][0], E_STREAMER_EXTRA_ID, playerid);
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    switch (dialogid)
    {
        case DIALOG_BUTCHER_MAIN:
        {
            if (!response) return 1;

            if (!Butcher[playerid][OnWork])
            {
                // check job
                if (!PlayerHasJob(playerid, JOB_BUTCHER))
                    return SendClientMessage(playerid, -1, "You are not employed as a Butcher.");

                // check cooldown
                new cur = GetTickCount();
                if (Butcher_CooldownUntil[playerid] > cur)
                {
                    new remain_ms = Butcher_CooldownUntil[playerid] - cur;
                    new remain_s = remain_ms / 1000;
                    new msg[64];
                    format(msg, sizeof(msg), "You must wait %d second(s) before starting again.", remain_s);
                    return SendClientMessage(playerid, -1, msg);
                }

                Butcher[playerid][OnWork] = true;
                Butcher[playerid][OldSkin] = GetPlayerSkin(playerid);
                SetPlayerCheckpoint(playerid, 940.8611, 2122.4094, 1011.0303, 1.0);
                SetPlayerSkin(playerid, 168);
                SendClientMessage(playerid, -1, "You started working on the assembly line!");
            }
            else Butcher_EndWork(playerid, true);
        }
        case DIALOG_BUTCHER_INFO:
        {
            Butcher[playerid][InWork] = true;
            SetPlayerInterior(playerid, 1);
            SetPlayerVirtualWorld(playerid, playerid + 1);
            SetPlayerPos(playerid, 940.8642, 2122.3950, 1011.0303);
            SetPlayerCameraPos(playerid, 942.328796, 2125.278076, 1015.023559);
            SetPlayerCameraLookAt(playerid, 942.355163, 2125.811279, 1014.177917);
            Butcher_SpawnMeat(playerid);

            Butcher_Object[playerid][1] = CreateDynamicObject(1271, 942.249206, 2127.549072, 1010.819091, 0.0, 0.0, 0.0, playerid + 1);
            SetDynamicObjectMaterial(Butcher_Object[playerid][1], 0, 2702, "pick_up", "CJ_red_FELT", 0x00000000);

            TogglePlayerControllable(playerid, 0);
        }
    }
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if ((newkeys & KEY_CTRL_BACK) && !Butcher[playerid][InWork] && Butcher[playerid][OnWork])
    {
        if (IsPlayerInRangeOfPoint(playerid, 2.0, 940.8611, 2122.4094, 1011.0303))
        {
            ShowPlayerDialog(playerid, DIALOG_BUTCHER_INFO, DIALOG_STYLE_MSGBOX,
                "Butcher Work Instructions",
                "{FFFFFF}Now you have to select the meat.\n"
                "Green meat is spoiled.\n"
                "When it’s a red square press {F7AE11}Y{FFFFFF}.\n"
                "To stop the job, press {F7AE11}N.",
                "Start", "");
        }
    }

    if ((newkeys & KEY_NO) && Butcher[playerid][InWork])
    {
        Butcher_Cleanup(playerid);
        SetPlayerVirtualWorld(playerid, 0);
        TogglePlayerControllable(playerid, 1);
        SetCameraBehindPlayer(playerid);
        Butcher[playerid][InWork] = false;
    }

    if ((newkeys & KEY_YES) && Butcher[playerid][InWork])
    {
        if (Butcher[playerid][BadMeat])
        {
            new Float:x, Float:y, Float:z;
            GetDynamicObjectPos(Butcher_Object[playerid][0], x, y, z);
            if (floatround(y) == 2127)
            {
                StopDynamicObject(Butcher_Object[playerid][0]);
                MoveDynamicObject(Butcher_Object[playerid][0], 944.2043, y, z, 2.0);
                GameTextForPlayer(playerid, "~g~GOOD JOB", 500, 5);
                Butcher[playerid][BadMeatDel]++;
            }
            else
            {
                DestroyDynamicObject(Butcher_Object[playerid][0]);
                Butcher_SpawnMeat(playerid);
                GameTextForPlayer(playerid, "~r~BAD JOB", 500, 5);
            }
        }
        else GameTextForPlayer(playerid, "~r~BAD JOB", 500, 5);
    }
    return 1;
}

hook OnDynamicObjectMoved(objectid)
{
    new playerid = Streamer_GetIntData(STREAMER_TYPE_OBJECT, objectid, E_STREAMER_EXTRA_ID);
    if (playerid == INVALID_PLAYER_ID) return 1;

    new Float:x, Float:y, Float:z;
    GetDynamicObjectPos(objectid, x, y, z);

    if (Butcher[playerid][BadMeat])
    {
        if (floatround(x) == 944)
        {
            DestroyDynamicObject(objectid);
            Butcher_SpawnMeat(playerid);
            GameTextForPlayer(playerid, "~g~GOOD JOB", 500, 5);
            Butcher[playerid][BadMeatDel]++;
            Butcher[playerid][BadMeat] = false;
        }
    }
    else
    {
        if (floatround(y) == 2124)
        {
            GameTextForPlayer(playerid, "~g~GOOD JOB", 500, 5);
            DestroyDynamicObject(objectid);
            Butcher_SpawnMeat(playerid);
        }
    }
    return 1;
}