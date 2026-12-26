#if !defined MAIN_INIT
	#error "Compiling from wrong script. (rp.pwn)"
#endif

#include <YSI_Coding\y_hooks>

new 
	bool: PlayerPlantingBomb[MAX_PLAYERS],
	bool: PlayerPlantedBomb[MAX_PLAYERS],
	BombPlantingTimer[MAX_PLAYERS],
	BombObject[MAX_PLAYERS],
	BombVehicle[MAX_PLAYERS];

/*----------: Hooks :----------*/
hook OnPlayerConnect(playerid)
{
	PlayerPlantingBomb[playerid] = false;
	PlayerPlantedBomb[playerid] = false;
	BombPlantingTimer[playerid] = -1;
	BombObject[playerid] = -1;
	BombVehicle[playerid] = INVALID_VEHICLE_ID;
	return 1;
}

hook OnPlayerUpdate(playerid)
{
	if(GetPVarInt(playerid, "HoldingBomb"))
	{
		SetPlayerArmedWeapon(playerid, 0);
	}
	else if(PlayerPlantedBomb[playerid])
	{
		SetPlayerArmedWeapon(playerid, 40);
	}
	return 1;
}

hook OnPlayerDisconnect(playerid)
{
	if(BombPlantingTimer[playerid] != -1)
	{
		KillTimer(BombPlantingTimer[playerid]);
	}
	if(PlayerPlantedBomb[playerid])
	{
		DestroyObject(BombObject[playerid]);
	}
	BombVehicle[playerid] = INVALID_VEHICLE_ID;
	return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys & KEY_FIRE)
	{
		if(PlayerPlantedBomb[playerid])
		{
			if(BombVehicle[playerid] == INVALID_VEHICLE_ID)
			{
				new Float: objectsPosition[3];
				GetObjectPos(BombObject[playerid], objectsPosition[0], objectsPosition[1], objectsPosition[2]);
				CreateExplosion(objectsPosition[0], objectsPosition[1], objectsPosition[2], 10, 10);
				foreach(new i: Player) {
				    if(IsPlayerInRangeOfPoint(i, 7.0, objectsPosition[0], objectsPosition[1], objectsPosition[2])) {
				        SetPlayerHealth(i, 0);
				    }
				}
			}
			else
			{
				new Float: vehiclesPosition[3];
				GetVehiclePos(BombVehicle[playerid], vehiclesPosition[0], vehiclesPosition[1], vehiclesPosition[2]);
				CreateExplosion(vehiclesPosition[0], vehiclesPosition[1], vehiclesPosition[2], 10, 10);
				SetVehicleHealth(BombVehicle[playerid], 25);
				foreach(new i: Player) {
				    if(IsPlayerInRangeOfPoint(i, 7.0, vehiclesPosition[0], vehiclesPosition[1], vehiclesPosition[2])) {
				        SetPlayerHealth(i, 0);
				    }
				}
				BombVehicle[playerid] = INVALID_VEHICLE_ID;
			}
			SetPlayerAmmo(playerid, 40, 0);
			DestroyObject(BombObject[playerid]);
			PlayerPlantedBomb[playerid] = false;
		}
		else if(GetPVarInt(playerid, "HoldingBomb"))
		{
		    if(PlayerPlantingBomb[playerid] == false) {
				PlayerPlantingBomb[playerid] = true;

				ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.0, 0, 0, 0, 0, 0);
				ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.0, 0, 0, 0, 0, 0);

				BombPlantingTimer[playerid] = SetTimerEx("FinishPlantingBomb", 2350, 0, "i", playerid);
				SendClientMessage(playerid, COLOR_YELLOW, "Continue to hold the key until the bomb is fully planted.");
			}
		}
	}
	else if(oldkeys & KEY_FIRE && PlayerPlantingBomb[playerid])
	{
		ClearAnimations(playerid);
		KillTimer(BombPlantingTimer[playerid]);

		PlayerPlantingBomb[playerid] = false;
		SendClientMessage(playerid, COLOR_RED, "You have stopped arming the bomb.");
	}
	return 1;
}

GetPlayerDistanceToVehicle(playerid, vehicleID)
{
	new Float: playersPosition[3], Float: vehiclesPosition[3];
	GetPlayerPos(playerid, playersPosition[0], playersPosition[1], playersPosition[2]);
	GetVehiclePos(vehicleID, vehiclesPosition[0], vehiclesPosition[1], vehiclesPosition[2]);
	return floatround(floatsqroot(floatpower(floatabs(floatsub(vehiclesPosition[0], playersPosition[0])), 2) + floatpower(floatabs(floatsub(vehiclesPosition[1], playersPosition[1])), 2) + floatpower(floatabs(floatsub(vehiclesPosition[2], playersPosition[2])), 2)));
}

GetClosestVehicle(playerid, Float: inRange = 3.0, excludeVehicle = INVALID_VEHICLE_ID)
{
	new closestVehicle = INVALID_VEHICLE_ID, Float: closestRange;

	for(new vehicleIndex, Float: vehicleIndexRange; vehicleIndex < MAX_VEHICLES; vehicleIndex++)
	{
		if(vehicleIndex != excludeVehicle)
		{
			vehicleIndexRange = GetPlayerDistanceToVehicle(playerid, vehicleIndex);

			if((vehicleIndexRange < closestRange || !closestRange) && (vehicleIndexRange <= inRange || !inRange))
			{
				closestVehicle = vehicleIndex;
				closestRange = vehicleIndexRange;
			}
		}
	}

	return closestVehicle;
}

forward FinishPlantingBomb(playerid);
public FinishPlantingBomb(playerid)
{
	new closestVehicle = GetClosestVehicle(playerid, 2);

	if(closestVehicle == INVALID_VEHICLE_ID)
	{
		new Float: playersPosition[4];
		GetPlayerPos(playerid, playersPosition[0], playersPosition[1], playersPosition[2]);
		GetPlayerFacingAngle(playerid, playersPosition[3]);

		playersPosition[0] += (1 * floatsin(-playersPosition[3], degrees));
		playersPosition[1] += (1 * floatcos(-playersPosition[3], degrees));
		playersPosition[2] -= 0.9;

		BombObject[playerid] = CreateObject(1654, playersPosition[0], playersPosition[1], playersPosition[2], 0, 90, 0);

		SetTimerEx("BombArm", 100, 0, "d", playerid);
	}
	else
	{
		BombVehicle[playerid] = closestVehicle;
		BombObject[playerid] = CreateObject(1654, 0, 0, 0, 0, 0, 0);
		AttachObjectToVehicle(BombObject[playerid], closestVehicle, 0, 0, -0.35, 0, 90, 0);

		SetTimerEx("BombArm", 100, 0, "d", playerid);
	}

	PlayerInfo[playerid][pCraftedBomb]--;
	PlayerPlantingBomb[playerid] = false;
	DeletePVar(playerid, "HoldingBomb");

	ClearAnimations(playerid);
	GivePlayerWeapon(playerid, 40, 1);
	RemovePlayerAttachedObject(playerid, 9);
	return 1;
}

forward BombArm(playerid);
public BombArm(playerid) {
    PlayerPlantedBomb[playerid] = true;
    SendClientMessage(playerid, COLOR_GREEN, "* The bomb is now armed, use the detonator to blow up the bomb.");
}

CMD:armbomb(playerid) 
{
 	if(PlayerInfo[playerid][pInjured])
	    return SendClientMessage(playerid, COLOR_GREY, "You can't arm a bomb you're dead!");
	
	if(PlayerInfo[playerid][pTied])
	    return SendClientMessage(playerid, COLOR_GREY, "You can't arm a bomb while tied.");
	
	if(PlayerInfo[playerid][pCuffed])
		return SendClientMessage(playerid, COLOR_GREY, "You cannot use this command while cuffed.");
	
	if(PlayerPlantingBomb[playerid])
		return SendClientMessage(playerid,COLOR_GREY, "You are already planting a bomb!");

	if(!PlayerInfo[playerid][pCraftedBomb])
	    return SendClientMessage(playerid, COLOR_GREY, "You don't have a bomb!");

	if(PlayerPlantedBomb[playerid])
		return SendClientMessage(playerid, COLOR_WHITE, "You already have a bomb planted.");

	if(GetPVarInt(playerid, "HoldingBomb")) {
		DeletePVar(playerid, "HoldingBomb");
		RemovePlayerAttachedObject(playerid, 9);
		SendClientMessage(playerid, -1, "You have put the bomb away.");
	}
	else {
		SetPVarInt(playerid, "HoldingBomb", 1);
		SetPlayerAttachedObject(playerid, 9, 1654, 6);
		SendClientMessage(playerid, COLOR_LIGHTBLUE,"* You are now holding the bomb. Hold {AA3333}~k~~PED_FIREWEAPON~{33CCFF} to begin planting it.");
		SendClientMessage(playerid, COLOR_LIGHTBLUE,"* If you wish to store it back to your inventory, type {AA3333}/armbomb{33CCFF} again.");
	}
	return 1;
}
