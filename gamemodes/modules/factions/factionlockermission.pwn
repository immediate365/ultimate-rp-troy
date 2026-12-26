/*
    Ultimate Roleplay 2026 - Faction Locker Crate Delivery
                        Troy THANE
*/

#if !defined MAIN_INIT
    #error "Compiling from wrong script. (rp.pwn)"
#endif

#include <YSI_Coding\y_hooks>

new 
    bool:TransportMissionActive,
    TransportMissionDriver = INVALID_PLAYER_ID,
    TransportVehicleID = INVALID_VEHICLE_ID,
    TransportBoxesRemaining,
    TransportBoxesDelivered,
    TransportBoxesLost,
    TransportCooldown,
    Text3D:TransportNPCLabel,
    Text3D:TransportTruckLabel,
    TransportMapIcon,
    PlayerHasCrate[MAX_PLAYERS];

#define NPC_X               -994.7017
#define NPC_Y               -721.0607
#define NPC_Z               35.9375
#define NPC_A               268.8256

#define TRUCK_X             -983.9448
#define TRUCK_Y             -686.9109
#define TRUCK_Z             32.4467
#define TRUCK_ANGLE         87.7395

/*
stock GiveFactionMaterials(factionid, amount)
{
    // to be coded
}*/

hook OnGameModeInit()
{
    TransportNPCLabel = CreateDynamic3DTextLabel("Law Enforcement Weaponry\nPress {33AAFF}N{FFFFFF} to start the mission", 0xFFFFFFFF, NPC_X, NPC_Y, NPC_Z + 1.0, 15.0, .testlos = 1);

    new actor = CreateActor(179, NPC_X, NPC_Y, NPC_Z, NPC_A);
    ApplyActorAnimation(actor, "COP_AMBIENT", "Coplook_loop", 4.1, 1, 0, 0, 0, 0);

    SetTimer("UpdateNPCLabel", 1000, true);
    SetTimer("UpdateTruckLabel", 1000, true);
    SetTimer("CheckTransportVehicleHP", 1000, true);
    return 1;
}

forward UpdateNPCLabel();
public UpdateNPCLabel()
{
    new string[128];

    if(TransportMissionActive)
    {
        format(string, sizeof(string), "Law Enforcement Weaponry\n{FF0000}Mission in progress\nNPC unavailable");
    }
    else if(gettime() < TransportCooldown)
    {
        new t = TransportCooldown - gettime();

        new h = t / 3600;
        new m = (t % 3600) / 60;
        new s = t % 60;

        if(h > 0)
            format(string, sizeof(string), "Law Enforcement Weaponry\n{FFFF00}Cooldown: {FF0000}%d:%02d:%02d", h, m, s);
        else
            format(string, sizeof(string), "Law Enforcement Weaponry\n{FFFF00}Cooldown: {FF0000}%d:%02d", m, s);
    }
    else
    {
        format(string, sizeof(string), "Law Enforcement Weaponry\nPress '{33AAFF}N{FFFFFF}' to start the mission");
    }

    UpdateDynamic3DTextLabelText(TransportNPCLabel, 0xFFFFFFFF, string);
}

forward UpdateTruckLabel();
public UpdateTruckLabel()
{
    if(!TransportMissionActive || TransportVehicleID == INVALID_VEHICLE_ID)
        return 1;

    new Float:x, Float:y, Float:z;
    GetVehiclePos(TransportVehicleID, x, y, z);

    new string[64];
    format(string, sizeof(string), "Transport Truck\nBoxes: %d/4", TransportBoxesRemaining);

    if(TransportTruckLabel)
    {
        UpdateDynamic3DTextLabelText(TransportTruckLabel, 0xFFFFFFFF, string);
        Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, TransportTruckLabel, E_STREAMER_X, x);
        Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, TransportTruckLabel, E_STREAMER_Y, y);
        Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, TransportTruckLabel, E_STREAMER_Z, z + 2.0);
    }
    else
    {
        TransportTruckLabel = CreateDynamic3DTextLabel(string, 0xFFFFFFFF, x, y, z + 2.0, 20.0, .testlos = 1);
    }
    if(TransportMapIcon)
    {
        Streamer_SetFloatData(STREAMER_TYPE_MAP_ICON, TransportMapIcon, E_STREAMER_X, x);
        Streamer_SetFloatData(STREAMER_TYPE_MAP_ICON, TransportMapIcon, E_STREAMER_Y, y);
        Streamer_SetFloatData(STREAMER_TYPE_MAP_ICON, TransportMapIcon, E_STREAMER_Z, z);
    }
    return 1;
}

fpublic CheckTransportVehicleHP()
{
    if(!TransportMissionActive || TransportVehicleID == INVALID_VEHICLE_ID)
        return 1;

    new Float:hp;
    GetVehicleHealth(TransportVehicleID, hp);

    if(hp <= 300.0)
    {
        EndTransportMission(0);
    }
    return 1;
}

stock IsPlayerNearVehicle(playerid, vehicleid, Float:range)
{
    new Float:px, Float:py, Float:pz;
    new Float:vx, Float:vy, Float:vz;

    GetPlayerPos(playerid, px, py, pz);
    GetVehiclePos(vehicleid, vx, vy, vz);

    return (floatsqroot((vx - px)*(vx - px) + (vy - py)*(vy - py) + (vz - pz)*(vz - pz)) <= range);
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if((newkeys & KEY_NO) && !(oldkeys & KEY_NO))
    {
        if(IsPlayerInRangeOfPoint(playerid, 3.0, NPC_X, NPC_Y, NPC_Z))
        {
            if(!IsLawEnforcement(playerid) || !PlayerInfo[playerid][pFactionLeader])
                return SendClientMessage(playerid, COLOR_GREY, "* You must be in a LEO faction with leaderflag in order to continue the mission.");

            if(TransportMissionActive)
                return SendClientMessage(playerid, COLOR_GREY, "* The mission is already active, do follow up with the team on the status of it.");

            if(gettime() < TransportCooldown)
                return SendClientMessage(playerid, COLOR_GREY, "* The mission is currently on cooldown.");

            StartTransportMission(playerid);
            return 1;
        }

        if(IsPlayerInRangeOfLocker(playerid, PlayerInfo[playerid][pFaction]))
        {
            if(PlayerHasCrate[playerid])
            {
                DeliverCrate(playerid);
            }
            return 1;
        }
    }
    if((newkeys & KEY_YES) && !(oldkeys & KEY_YES))
    {
        if(TransportMissionActive && IsPlayerNearVehicle(playerid, TransportVehicleID, 3.0))
        {
            if(!IsLawEnforcement(playerid))
                return SendClientMessage(playerid, COLOR_GREY, "Only law enforcement can handle this.");

            if(IsPlayerInAnyVehicle(playerid))
                return SendClientMessage(playerid, COLOR_GREY, "Exit the vehicle first.");

            if(PlayerHasCrate[playerid])
            {
                PlayerHasCrate[playerid] = 0;

                RemovePlayerAttachedObject(playerid, 9);
                SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

                TransportBoxesRemaining++;

                SendClientMessage(playerid, COLOR_LIGHTBLUE, "** You placed the crate back into the truck.");
                return 1;
            }

            if(TransportBoxesRemaining <= 0)
                return SendClientMessage(playerid, COLOR_GREY, "No crates left.");

            ApplyAnimation(playerid, "CARRY", "liftup", 4.1, 0, 1, 1, 0, 0, 1);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
            SetPlayerAttachedObject(playerid, 9, 2358, 5, 0, 0, 0.15, 270, 0, 15);

            PlayerHasCrate[playerid] = 1;
            TransportBoxesRemaining--;

            SendClientMessage(playerid, COLOR_LIGHTBLUE, "** You picked up a crate.");
            return 1;
        }
    }

    return 1;
}

StartTransportMission(playerid)
{
    TransportMissionActive = true;
    TransportMissionDriver = playerid;

    TransportBoxesRemaining = 4;
    TransportBoxesDelivered = 0;
    TransportBoxesLost = 0;

    TransportVehicleID = CreateVehicle(427, TRUCK_X, TRUCK_Y, TRUCK_Z, TRUCK_ANGLE, -1, -1, 0);
    SetVehicleHealth(TransportVehicleID, 2500.0);

    new Float:x, Float:y, Float:z;
    GetVehiclePos(TransportVehicleID, x, y, z);
    TransportMapIcon = CreateDynamicMapIcon(x, y, z, 51, 0);

    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(playerid != i && PlayerInfo[playerid][pFaction] == PlayerInfo[i][pFaction])
        {
            SendClientMessageEx(i, COLOR_FACTIONCHAT, "** The delivery mission for materials to your weapon lockers has just started, head out to help!");
        }
    }

    SendClientMessageEx(playerid, COLOR_LIGHTBLUE, "* You have just started the delivery mission for your faction, good luck!");
    return 1;
}

DeliverCrate(playerid)
{
    if(!PlayerHasCrate[playerid]) return 0;

    PlayerHasCrate[playerid] = 0;

    RemovePlayerAttachedObject(playerid, 9);
    SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);

    TransportBoxesDelivered++;

    SendClientMessage(playerid, COLOR_LIGHTBLUE, "** You have delivered a crate and added 250 materials to your faction.");

    if(TransportBoxesDelivered >= 4)
    {
        EndTransportMission(1);
    }
    return 1;
}

EndTransportMission(success)
{
    TransportMissionActive = false;

    new factionid = -1;

    if(!success)
    {
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(IsLawEnforcement(i))
            {
                SendClientMessage(i, COLOR_RED, "** MAYDAY! We have just lost a box containing 250 materials! Careful with the other!");
            }
        }
    }

    if(success)
    {
        TransportCooldown = gettime() + (4 * 3600);
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(PlayerInfo[i][pFaction] == factionid)
            {
                SendClientMessageEx(i, COLOR_FACTIONCHAT, "** Mission passed! Enjoy your new materials, spend them wisely! See you in 4 hours for another delivery.");
            }
        }
    }
    else
    {
        TransportCooldown = gettime() + (3600);
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(PlayerInfo[i][pFaction] == factionid)
            {
                SendClientMessageEx(i, COLOR_FACTIONCHAT, "** The delivery mission has failed, what a disgrace! Come back again in an hour for another shipment");
            }
        }        
    }

    if(TransportVehicleID != INVALID_VEHICLE_ID)
        DestroyVehicle(TransportVehicleID);

    if(TransportTruckLabel)
        DestroyDynamic3DTextLabel(TransportTruckLabel);

    if(TransportMapIcon)
        DestroyDynamicMapIcon(TransportMapIcon);

    TransportVehicleID = INVALID_VEHICLE_ID;
}

CMD:takeovertruck(playerid, params[])
{
    if(!TransportMissionActive)
        return SendClientMessage(playerid, COLOR_GREY, "The mission is not currently active - please do check again later.");

    if(!IsLawEnforcement(playerid))
        return SendClientMessage(playerid, COLOR_GREY, "You are not authorized.");

    if(TransportMissionDriver != INVALID_PLAYER_ID)
        return SendClientMessage(playerid, COLOR_GREY, "There is already a driver assigned.");

    if(!IsPlayerNearVehicle(playerid, TransportVehicleID, 10.0))
        return SendClientMessage(playerid, COLOR_GREY, "You are not near the truck.");

    TransportMissionDriver = playerid;

    SendClientMessageToAll(COLOR_LIGHTBLUE, "** A law enforcement officer has taken over the transport truck.");

    return 1;
}

hook OnPlayerStateChange(playerid, newstate, oldstate)
{
    if(newstate == PLAYER_STATE_DRIVER && GetPlayerVehicleID(playerid) == TransportVehicleID)
    {
        if(!IsLawEnforcement(playerid))
        {
            RemovePlayerFromVehicle(playerid);
            SendClientMessage(playerid, COLOR_GREY, "This vehicle is only restricted to personnel.");
        }
    }
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if(playerid == TransportMissionDriver && TransportMissionActive)
    {
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(playerid != i && PlayerInfo[playerid][pFaction] == PlayerInfo[i][pFaction])
            {
                SendClientMessageEx(i, COLOR_FACTIONCHAT, "** The driver of the vehicle for the mission has disconnected, use /takeovertruck to take responsibility.");
            }
        }
        TransportMissionDriver = INVALID_PLAYER_ID;
    }

    if(PlayerHasCrate[playerid])
    {
        PlayerHasCrate[playerid] = 0;
        RemovePlayerAttachedObject(playerid, 9);
    }
    return 1;
}