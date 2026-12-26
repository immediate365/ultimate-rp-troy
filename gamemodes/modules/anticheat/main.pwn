#include <a_samp>
#include <YSI_Coding\y_hooks>

#define AC_VERSION "v1.0.3 - 30/10/2025 | by Armandd"
#define AC_NAME "F.A.H"

#if !defined IsNaN
    #define IsNaN(%0) ((%0) != (%0))
#endif

forward Float:GetPointDistanceToPoint(Float:x1, Float:y1, Float:z1, Float:x2, Float:y2, Float:z2);

const AIM_SYNC = 203;
const PLAYER_SYNC = 207;
const SPECTATING_SYNC = 212;
const VEHICLE_SYNC = 200;
const BULLET_SYNC = 206;
const UNOCCUPIED_SYNC = 209;

new AC_LastShootTime[MAX_PLAYERS][47];
new AC_WeaponFlags[MAX_PLAYERS][47];

new Float:AC_LastPos[MAX_PLAYERS][3];
new Float:AC_LastVelocity[MAX_PLAYERS][3];
new AC_TeleportFlags[MAX_PLAYERS];
new AC_InvisibilityFlags[MAX_PLAYERS];
new AC_IgnoreTeleport[MAX_PLAYERS];
new AC_LastUpdate[MAX_PLAYERS];
new AC_LastPlayerState[MAX_PLAYERS];
new AC_SurflyFlags[MAX_PLAYERS];
new AC_VehicleSurflyFlags[MAX_VEHICLES];
new AC_VehicleExitTime[MAX_PLAYERS];
new AC_CachedAmmo[MAX_PLAYERS];
new AC_CachedWeapon[MAX_PLAYERS];

new Float:AC_LastVehiclePos[MAX_VEHICLES][3];
new Float:AC_LastVehicleVel[MAX_VEHICLES][3];
new AC_VehicleTeleportFlags[MAX_VEHICLES];
new AC_IgnoreVehicleTeleport[MAX_VEHICLES];
new AC_LastVehicleUpdate[MAX_VEHICLES];
new AC_LastVehicleSpeed[MAX_VEHICLES];
new AC_LastVehiclePosDiff[MAX_VEHICLES];
new AC_WeaponLimits[47];
new AC_WeaponMaxFlags[47];
new AC_WeaponClipSize[47];

new AC_VehicleViolations[MAX_VEHICLES];
new AC_CachedVehicle[MAX_PLAYERS];
new AC_LastEnterVehicleTime[MAX_PLAYERS];
new AC_VehicleWarpWarnings[MAX_PLAYERS];
new AC_LastVehicleWarpTime[MAX_PLAYERS];

new bool:AC_GlobalEnabled = true;
new bool:AC_PlayerEnabled[MAX_PLAYERS];

#define MAX_BANNED_IPS 256
new AC_BannedIPs[MAX_BANNED_IPS][16];
new AC_BannedIPTime[MAX_BANNED_IPS];
new AC_BannedIPCount = 0;

AC_InitializeWeaponData()
{
    for (new i = 0; i < 47; i++) {
        AC_WeaponLimits[i] = -1;
        AC_WeaponMaxFlags[i] = 0;
        AC_WeaponClipSize[i] = -1;
    }
    // Rapidfire limits (milliseconds between shots)
    AC_WeaponLimits[WEAPON_COLT45] = 195;
    AC_WeaponLimits[WEAPON_SILENCED] = 225;
    AC_WeaponLimits[WEAPON_DEAGLE] = 513;
    AC_WeaponLimits[WEAPON_SAWEDOFF] = 187;
    AC_WeaponLimits[WEAPON_SHOTGSPA] = 217;
    AC_WeaponLimits[WEAPON_MP5] = 60;
    AC_WeaponLimits[WEAPON_AK47] = 37;
    AC_WeaponLimits[WEAPON_M4] = 52;
    AC_WeaponLimits[WEAPON_SNIPER] = 768;
    
    // Max flags before kick
    AC_WeaponMaxFlags[WEAPON_COLT45] = 10;
    AC_WeaponMaxFlags[WEAPON_SILENCED] = 10;
    AC_WeaponMaxFlags[WEAPON_DEAGLE] = 8;
    AC_WeaponMaxFlags[WEAPON_SAWEDOFF] = 10;
    AC_WeaponMaxFlags[WEAPON_SHOTGSPA] = 7;
    AC_WeaponMaxFlags[WEAPON_MP5] = 10;
    AC_WeaponMaxFlags[WEAPON_AK47] = 10;
    AC_WeaponMaxFlags[WEAPON_M4] = 10;
    AC_WeaponMaxFlags[WEAPON_SNIPER] = 5;
    
    // Bullets per clip for no-reload detection
    AC_WeaponClipSize[WEAPON_COLT45] = 32;
    AC_WeaponClipSize[WEAPON_SILENCED] = 17;
    AC_WeaponClipSize[WEAPON_DEAGLE] = 7;
    AC_WeaponClipSize[WEAPON_SAWEDOFF] = 2;
    AC_WeaponClipSize[WEAPON_SHOTGSPA] = 7;
    AC_WeaponClipSize[WEAPON_MP5] = 30;
    AC_WeaponClipSize[WEAPON_AK47] = 30;
    AC_WeaponClipSize[WEAPON_M4] = 50;
}

stock bool:AC_IsEnabled(playerid)
{
    if (!AC_GlobalEnabled) return false;
    if (!AC_PlayerEnabled[playerid]) return false;
    return true;
}

stock AC_SetPlayerState(playerid, bool:enabled)
{
    AC_PlayerEnabled[playerid] = enabled;
    return 1;
}

stock AC_SetGlobalState(bool:enabled)
{
    AC_GlobalEnabled = enabled;
    return 1;
}

stock AC_AddBannedIP(const ip[], timeMinutes = 0)
{
    if(AC_BannedIPCount >= MAX_BANNED_IPS) return 0;
    
    new timeMS = timeMinutes * 60000;
    
    for(new i = 0; i < AC_BannedIPCount; i++)
    {
        if(!strcmp(AC_BannedIPs[i], ip, true))
        {
            AC_BannedIPTime[i] = timeMinutes;
            BlockIpAddress(ip, timeMS);
            return 1;
        }
    }
    
    format(AC_BannedIPs[AC_BannedIPCount], 16, "%s", ip);
    AC_BannedIPTime[AC_BannedIPCount] = timeMinutes;
    AC_BannedIPCount++;
    
    BlockIpAddress(ip, timeMS);
    return 1;
}

stock AC_RemoveBannedIP(const ip[])
{
    for(new i = 0; i < AC_BannedIPCount; i++)
    {
        if(!strcmp(AC_BannedIPs[i], ip, true))
        {
            for(new j = i; j < AC_BannedIPCount - 1; j++)
            {
                format(AC_BannedIPs[j], 16, "%s", AC_BannedIPs[j + 1]);
                AC_BannedIPTime[j] = AC_BannedIPTime[j + 1];
            }
            AC_BannedIPCount--;
            UnBlockIpAddress(ip);
            return 1;
        }
    }
    return 0;
}

stock AC_IsIPBanned(const ip[])
{
    for(new i = 0; i < AC_BannedIPCount; i++)
    {
        if(!strcmp(AC_BannedIPs[i], ip, true))
        {
            return 1;
        }
    }
    return 0;
}

stock AC_ClearBannedIPs()
{
    for(new i = 0; i < AC_BannedIPCount; i++)
    {
        UnBlockIpAddress(AC_BannedIPs[i]);
    }
    AC_BannedIPCount = 0;
    return 1;
}

hook OnGameModeInit()
{
    AC_InitializeWeaponData();
    printf("[%s] loaded", AC_NAME);
    return 1;
}

IPacket:PLAYER_SYNC(playerid, BitStream:bs)
{
  if(PlayerInfo[playerid][pKicked]) return 0;
  if(!AC_IsEnabled(playerid)) return 1;

  new onFootData[PR_OnFootSync];

  BS_IgnoreBits(bs, 8);
  BS_ReadOnFootSync(bs, onFootData);

  new current_tick = GetTickCount();
  new Float:currentPos[3];
  new Float:currentVel[3];
  
  currentPos[0] = onFootData[PR_position][0];
  currentPos[1] = onFootData[PR_position][1];
  currentPos[2] = onFootData[PR_position][2];
  
  currentVel[0] = onFootData[PR_velocity][0];
  currentVel[1] = onFootData[PR_velocity][1];
  currentVel[2] = onFootData[PR_velocity][2];

  new currentState = GetPlayerState(playerid);
  
  if (AC_LastPlayerState[playerid] != currentState) {
      AC_IgnoreTeleport[playerid] = 20;
      AC_LastPlayerState[playerid] = currentState;
  }
  
  if (PlayerInfo[playerid][pAdmin] == 0) {
      if (onFootData[PR_position][2] == -5.5) {
          new string[256];
          format(string, sizeof(string), "[%s] %s (id: %d) detected for Bullet Crasher (Z: %.1f)", 
              AC_NAME, GetPlayerRoleplayName(playerid), playerid, onFootData[PR_position][2]);
          SendAdminMessage(COLOR_BRIGHTRED, string);
          //KickPlayer(playerid);
          return 0;
      }
      
      if (GetPlayerSpecialAction(playerid) == SPECIAL_ACTION_USEJETPACK && !PlayerInfo[playerid][pJetpack]) {
          new string[256];
          format(string, sizeof(string), "[%s] %s (id: %d) detected for Jetpack Hack", 
              AC_NAME, GetPlayerRoleplayName(playerid), playerid);
          SendAdminMessage(COLOR_BRIGHTRED, string);
          //KickPlayer(playerid);
          return 0;
      }
      
      if (onFootData[PR_quaternion][0] < -0.95) {
          new Float:totalVelocity = floatsqroot(
              onFootData[PR_velocity][0] * onFootData[PR_velocity][0] +
              onFootData[PR_velocity][1] * onFootData[PR_velocity][1] +
              onFootData[PR_velocity][2] * onFootData[PR_velocity][2]
          );
          
          if (totalVelocity > 0.1) {
              new string[256];
              format(string, sizeof(string), "[%s] %s (id: %d) detected for Invert Walking (w: %.2f) (Possibly Stealth Menu)", 
                  AC_NAME, GetPlayerRoleplayName(playerid), playerid, onFootData[PR_quaternion][0]);
              SendAdminMessage(COLOR_RED, string);
              //KickPlayer(playerid);
              return 0;
          }
      }
      
      if (floatabs(onFootData[PR_quaternion][1]) > 0.9) {
          new string[256];
          format(string, sizeof(string), "[%s] %s (id: %d) detected for Upside Down Walking (Possibly Stealth Menu)", 
              AC_NAME, GetPlayerRoleplayName(playerid), playerid);
          SendAdminMessage(COLOR_RED, string);
          //KickPlayer(playerid);
          return 0;
      }
      
      if (IsNaN(onFootData[PR_surfingOffsets][0]) || IsNaN(onFootData[PR_surfingOffsets][1]) || IsNaN(onFootData[PR_surfingOffsets][2])) {
          if (onFootData[PR_surfingVehicleId] > 0) {
              new string[256];
              format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Invisibility Hack (Invalid surfing offsets)", 
                  AC_NAME, GetPlayerRoleplayName(playerid), playerid);
              SendAdminMessage(COLOR_BRIGHTRED, string);
              //KickPlayer(playerid);
              return 0;
          }
      }
      
      if (onFootData[PR_surfingVehicleId] > 0 && PlayerInfo[playerid][pLogged]) {
          new surfingObjectId = GetPlayerSurfingObjectID(playerid);
          new bool:isLegitSurfing = false;
          
          if (surfingObjectId != INVALID_OBJECT_ID) {
              isLegitSurfing = true;
          }
          else if (PlayerInfo[playerid][pEditType] > 0) {
              isLegitSurfing = true;
          }
          else if (IsValidDynamicObject(onFootData[PR_surfingVehicleId])) {
              new objectType = Streamer_GetExtraInt(onFootData[PR_surfingVehicleId], E_OBJECT_TYPE);
              new objectExtraID = Streamer_GetExtraInt(onFootData[PR_surfingVehicleId], E_OBJECT_EXTRA_ID);
              
              if ((objectType == E_OBJECT_FURNITURE || objectType == E_OBJECT_LAND) && objectExtraID > 0) {
                  isLegitSurfing = true;
              }
          }
          
          if (isLegitSurfing) {
              if (AC_InvisibilityFlags[playerid] > 0) {
                  AC_InvisibilityFlags[playerid]--;
              }
          }
          else {
              new bool:invisibilityDetected = false;
              new string[256];
              
              if (onFootData[PR_surfingVehicleId] > 2000) {
                  invisibilityDetected = true;
                  format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Invisibility Hack (vehicle id: %d) (%d/5)", 
                      AC_NAME, GetPlayerRoleplayName(playerid), playerid, onFootData[PR_surfingVehicleId], AC_InvisibilityFlags[playerid] + 1);
              }
              else if (!IsValidVehicle(onFootData[PR_surfingVehicleId])) {
                  invisibilityDetected = true;
                  format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Invisibility Hack (unregistered vehicle surfing) (%d/5)", 
                      AC_NAME, GetPlayerRoleplayName(playerid), playerid, AC_InvisibilityFlags[playerid] + 1);
              }
              else {
                  new Float:playerZVel = floatabs(currentVel[2]);
                  
                  if (playerZVel < 0.1) {
                      new Float:vehPos[3], Float:vehVel[3];
                      GetVehiclePos(onFootData[PR_surfingVehicleId], vehPos[0], vehPos[1], vehPos[2]);
                      GetVehicleVelocity(onFootData[PR_surfingVehicleId], vehVel[0], vehVel[1], vehVel[2]);
                      
                      new Float:distanceToVehicle = GetPointDistanceToPoint(currentPos[0], currentPos[1], currentPos[2], vehPos[0], vehPos[1], vehPos[2]);
                      new Float:vehSpeed = floatsqroot((vehVel[0] * vehVel[0]) + (vehVel[1] * vehVel[1]) + (vehVel[2] * vehVel[2])) * 179.28625;
                      
                      new Float:maxDistance = 20.0;
                      if (vehSpeed > 30.0) {
                          maxDistance = 35.0;
                      }
                      
                      if (distanceToVehicle > maxDistance) {
                          invisibilityDetected = true;
                          format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Invisibility Hack (surfing from %.1f units away, speed: %.0f) (%d/5)", 
                              AC_NAME, GetPlayerRoleplayName(playerid), playerid, distanceToVehicle, vehSpeed, AC_InvisibilityFlags[playerid] + 1);
                      }
                  }
                  else if (AC_InvisibilityFlags[playerid] > 0) {
                      AC_InvisibilityFlags[playerid]--;
                  }
              }
              
              if (invisibilityDetected) {
                  AC_InvisibilityFlags[playerid]++;
                  
                  //if (AC_InvisibilityFlags[playerid] > 5) {
                  //    format(string, sizeof(string), "[%s] %s (id: %d) was kicked for Invisibility Hack (%d/5)", 
                  //        AC_NAME, GetPlayerRoleplayName(playerid), playerid, AC_InvisibilityFlags[playerid]);
                  //    SendAdminMessage(COLOR_RED, string);
                  //    KickPlayer(playerid);
                  //    return 0;
                  //}
                  
                  new color = (AC_InvisibilityFlags[playerid] > 3) ? COLOR_RED : COLOR_YELLOW;
                  SendAdminMessage(color, string);
              }
              else if (AC_InvisibilityFlags[playerid] > 0) {
                  AC_InvisibilityFlags[playerid]--;
              }
          }
      }
      else if (AC_InvisibilityFlags[playerid] > 0) {
          AC_InvisibilityFlags[playerid]--;
      }
  }

  new validSurfing = 0;
  
  if (onFootData[PR_surfingVehicleId] != INVALID_VEHICLE_ID && IsValidVehicle(onFootData[PR_surfingVehicleId])) {
      new Float:vehPos[3];
      GetVehiclePos(onFootData[PR_surfingVehicleId], vehPos[0], vehPos[1], vehPos[2]);
      new Float:distanceToVehicle = GetPointDistanceToPoint(currentPos[0], currentPos[1], currentPos[2], vehPos[0], vehPos[1], vehPos[2]);
      
      if (distanceToVehicle <= 15.0) {
          validSurfing = 1;
      }
  }
  
  if (PlayerInfo[playerid][pAdmin] == 0 && currentState == PLAYER_STATE_ONFOOT && PlayerInfo[playerid][pLogged]) {
      switch(GetPlayerAnimationIndex(playerid)) {
          case 958, 1538, 1539, 1543: {
              new Float:vx, Float:vy, Float:vz;
              GetPlayerVelocity(playerid, vx, vy, vz);
              
              if ((currentPos[2] > 30.0) && (0.9 <= floatsqroot((vx * vx) + (vy * vy) + (vz * vz)) <= 1.9)) {
                  new string[256];
                  format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Surfly (Animation-based) (Z: %.1f, Velocity: %.2f)", 
                      AC_NAME, GetPlayerRoleplayName(playerid), playerid, currentPos[2], floatsqroot((vx * vx) + (vy * vy) + (vz * vz)));
                  SendAdminMessage(COLOR_RED, string);
                  //KickPlayer(playerid);
                  return 0;
              }
          }
      }
  }
  
  if (PlayerInfo[playerid][pAdmin] == 0 && AC_LastUpdate[playerid] != 0 && AC_IgnoreTeleport[playerid] == 0 && currentState == PLAYER_STATE_ONFOOT && !validSurfing) {
      if (onFootData[PR_specialAction] == 3 || onFootData[PR_specialAction] == 4) {
          AC_IgnoreTeleport[playerid] = 20;
      } else {
          new Float:distance = GetPointDistanceToPoint(AC_LastPos[playerid][0], AC_LastPos[playerid][1], AC_LastPos[playerid][2], currentPos[0], currentPos[1], currentPos[2]);
          new Float:speed = VectorSize(currentVel[0], currentVel[1], currentVel[2]) * 3;
          new Float:expectedDistance = speed + VectorSize(AC_LastVelocity[playerid][0], AC_LastVelocity[playerid][1], AC_LastVelocity[playerid][2]) * 3;
          new Float:movementResult = distance - expectedDistance;
          new Float:mult = 1.0 + (0.2 * NetStats_PacketLossPercent(playerid));
          
          if (movementResult > (0.5 * mult)) {
              AC_TeleportFlags[playerid]++;
              
              new string[256];
              if (movementResult > (5.0 * mult)) {
                  //if (AC_TeleportFlags[playerid] > 8) {
                  //    format(string, sizeof(string), "[%s] %s (id: %d) was kicked for Teleport (%d/8)", 
                  //        AC_NAME, GetPlayerRoleplayName(playerid), playerid, AC_TeleportFlags[playerid]);
                  //    SendAdminMessage(COLOR_RED, string);
                  //    KickPlayer(playerid);
                  //    return 0;
                  //}

                  format(string, sizeof(string), "[%s] %s (id: %d) is possibly teleporting (Distance: %.2f units) (%d/8)", 
                      AC_NAME, GetPlayerRoleplayName(playerid), playerid, movementResult, AC_TeleportFlags[playerid]);
                  SendAdminMessage(COLOR_RED, string);
              } else if (AC_TeleportFlags[playerid] > 5) {
                  format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Airbreak (Distance: %.2f units) (%d/8)", 
                      AC_NAME, GetPlayerRoleplayName(playerid), playerid, movementResult, AC_TeleportFlags[playerid]);
                  SendAdminMessage(COLOR_YELLOW, string);
              }
          } else if (AC_TeleportFlags[playerid] > 0) {
              AC_TeleportFlags[playerid]--;
          }
      }
  }
  
  if (AC_IgnoreTeleport[playerid] > 0) {
      AC_IgnoreTeleport[playerid]--;
  }
  
  new weaponid = GetPlayerWeapon(playerid);
  new weaponState = GetPlayerWeaponState(playerid);
  
  if (weaponState == WEAPONSTATE_RELOADING || AC_CachedWeapon[playerid] != weaponid) {
      AC_CachedWeapon[playerid] = -1;
      AC_CachedAmmo[playerid] = 0;
  }
  
  AC_LastPos[playerid][0] = currentPos[0];
  AC_LastPos[playerid][1] = currentPos[1];
  AC_LastPos[playerid][2] = currentPos[2];
  
  AC_LastVelocity[playerid][0] = currentVel[0];
  AC_LastVelocity[playerid][1] = currentVel[1];
  AC_LastVelocity[playerid][2] = currentVel[2];
  
  AC_LastUpdate[playerid] = current_tick;

  return 1;
}


stock SetScriptPos(playerid, Float:x, Float:y, Float:z)
{
    new ping = GetPlayerPing(playerid);
    new ignoreTime = 20;
    
    if(ping > 150)
    {
        ignoreTime = 30 + (ping / 10);
    }
    
    AC_IgnoreTeleport[playerid] = ignoreTime;
    SetPlayerPos(playerid, x, y, z);
    return 1;
}

stock SetScriptPosFindZ(playerid, Float:x, Float:y, Float:estimatedZ) // Sloppy until I feel like adding ColAndreas for a better detection of the Z
{
    new ping = GetPlayerPing(playerid);
    new ignoreTime = 20;
    
    if(ping > 150)
    {
        ignoreTime = 30 + (ping / 10);
    }
    
    AC_IgnoreTeleport[playerid] = ignoreTime;
    SetPlayerPosFindZ(playerid, x, y, estimatedZ);
    return 1;
}

stock AC_ResetAmmoCounter(playerid)
{
    AC_CachedWeapon[playerid] = -1;
    AC_CachedAmmo[playerid] = 0;
    return 1;
}

hook WC_CbugPunishment(playerid, weapon)
{
    AC_ResetAmmoCounter(playerid);
    return 1;
}

stock SetScriptVehiclePos(vehicleid, Float:x, Float:y, Float:z)
{
    new driverid = INVALID_PLAYER_ID;
    foreach(new i : Player)
    {
        if(GetPlayerVehicleID(i) == vehicleid && GetPlayerState(i) == PLAYER_STATE_DRIVER)
        {
            driverid = i;
            break;
        }
    }
    
    new ignoreTime = 20;
    if(driverid != INVALID_PLAYER_ID)
    {
        new ping = GetPlayerPing(driverid);
        if(ping > 150)
        {
            ignoreTime = 20 + (ping / 15);
        }
    }
    
    AC_IgnoreVehicleTeleport[vehicleid] = ignoreTime;
    SetVehiclePos(vehicleid, x, y, z);
    return 1;
}


IPacket:VEHICLE_SYNC(playerid, BitStream:bs)
{
    if(PlayerInfo[playerid][pKicked]) return 0;
    if(!AC_IsEnabled(playerid)) return 1;

    new vehicleData[PR_InCarSync];
    
    BS_IgnoreBits(bs, 8);
    BS_ReadInCarSync(bs, vehicleData);
    
    new vehicleid = GetPlayerVehicleID(playerid);
    if(vehicleid == INVALID_VEHICLE_ID) return 1;
    
    if(PlayerInfo[playerid][pAdmin] == 0 && AC_CachedVehicle[playerid] != INVALID_VEHICLE_ID)
    {
        if(AC_CachedVehicle[playerid] != vehicleData[PR_vehicleId])
        {
            new current_tick = GetTickCount();
            new timeSinceLastWarp = current_tick - AC_LastVehicleWarpTime[playerid];
            
            if (timeSinceLastWarp > 30000) {
                if (AC_VehicleWarpWarnings[playerid] > 0) {
                    AC_VehicleWarpWarnings[playerid]--;
                }
            }
            
            new oldVehicleId = AC_CachedVehicle[playerid];
            
            AC_VehicleWarpWarnings[playerid]++;
            AC_LastVehicleWarpTime[playerid] = current_tick;
            AC_CachedVehicle[playerid] = vehicleData[PR_vehicleId];
            
            new string[256];
            //if (AC_VehicleWarpWarnings[playerid] >= 5) {
            //    format(string, sizeof(string), "[%s] %s (id: %d) was kicked for Vehicle Warping (%d/5)", 
            //        AC_NAME, GetPlayerRoleplayName(playerid), playerid, AC_VehicleWarpWarnings[playerid]);
            //    SendAdminMessage(COLOR_BRIGHTRED, string);
            //    KickPlayer(playerid);
            //    return 0;
            //}
            
            new color = (AC_VehicleWarpWarnings[playerid] >= 3) ? COLOR_RED : COLOR_YELLOW;
            format(string, sizeof(string), "[%s] %s (id: %d) is possibly warping vehicles (Expected: %d, Got: %d) (%d/5)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, oldVehicleId, vehicleData[PR_vehicleId], AC_VehicleWarpWarnings[playerid]);
            SendAdminMessage(color, string);
        }
    }
    
    new current_tick = GetTickCount();
    new Float:currentPos[3];
    new Float:currentVel[3];
    
    currentPos[0] = vehicleData[PR_position][0];
    currentPos[1] = vehicleData[PR_position][1];
    currentPos[2] = vehicleData[PR_position][2];
    
    currentVel[0] = vehicleData[PR_velocity][0];
    currentVel[1] = vehicleData[PR_velocity][1];
    currentVel[2] = vehicleData[PR_velocity][2];
    
    new currentState = GetPlayerState(playerid);
    
    if (AC_LastPlayerState[playerid] != currentState) {
        AC_IgnoreVehicleTeleport[vehicleid] = 15;
        AC_LastPlayerState[playerid] = currentState;
    }
    
    if (PlayerInfo[playerid][pAdmin] == 0 && AC_LastVehicleUpdate[vehicleid] != 0 && AC_IgnoreVehicleTeleport[vehicleid] == 0 && (currentState == PLAYER_STATE_DRIVER || currentState == PLAYER_STATE_PASSENGER)) {
        new Float:distance = GetPointDistanceToPoint(AC_LastVehiclePos[vehicleid][0], AC_LastVehiclePos[vehicleid][1], AC_LastVehiclePos[vehicleid][2], currentPos[0], currentPos[1], currentPos[2]);
        new currentSpeed = floatround(VectorSize(currentVel[0], currentVel[1], currentVel[2]) * 179.28625);
        new speedDiff = currentSpeed - AC_LastVehicleSpeed[vehicleid];
        
        if(speedDiff > 220 || currentSpeed > 620)
        {
            new string[256];
            format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Vehicle Speed Hack (Speed: %d, Diff: %d)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, currentSpeed, speedDiff);
            SendAdminMessage(COLOR_BRIGHTRED, string);
            //KickPlayer(playerid);
            return 0;
        }
        
        new Float:packetLoss = NetStats_PacketLossPercent(playerid);
        new Float:distanceThreshold = 40.0 + (packetLoss * 10.0);
        
        if(distance >= 80.0 && distance - AC_LastVehiclePosDiff[vehicleid] > (distance / 2.6) * 1.8)
        {
            AC_VehicleTeleportFlags[vehicleid]++;
            
            new string[256];
            if (AC_VehicleTeleportFlags[vehicleid] > 3) {
                //if (AC_VehicleTeleportFlags[vehicleid] > 6) {
                //    format(string, sizeof(string), "[%s] %s (id: %d) was kicked for Vehicle Teleport (%d/6)", 
                //        AC_NAME, GetPlayerRoleplayName(playerid), playerid, AC_VehicleTeleportFlags[vehicleid]);
                //    SendAdminMessage(COLOR_RED, string);
                //    KickPlayer(playerid);
                //    return 0;
                //}
                
                format(string, sizeof(string), "[%s] %s (id: %d) is possibly teleporting vehicle (Distance: %.1f) (%d/6) PL: %.1f%%", 
                    AC_NAME, GetPlayerRoleplayName(playerid), playerid, distance, AC_VehicleTeleportFlags[vehicleid], packetLoss);
                SendAdminMessage(COLOR_RED, string);
            }
        }
        else if(distance >= distanceThreshold && currentSpeed < 12)
        {
            AC_VehicleTeleportFlags[vehicleid]++;
            
            new flagThreshold = (packetLoss > 1.0) ? 5 : 3;
            
            if(AC_VehicleTeleportFlags[vehicleid] > flagThreshold) {
                new string[256];
                format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Vehicle Teleport (Low Speed) (Distance: %.1f, Speed: %d) (%d/6) PL: %.1f%%", 
                    AC_NAME, GetPlayerRoleplayName(playerid), playerid, distance, currentSpeed, AC_VehicleTeleportFlags[vehicleid], packetLoss);
                SendAdminMessage(COLOR_BRIGHTRED, string);
            }
        }
        else if (AC_VehicleTeleportFlags[vehicleid] > 0) {
            AC_VehicleTeleportFlags[vehicleid]--;
        }
        
        AC_LastVehiclePosDiff[vehicleid] = floatround(distance);
        AC_LastVehicleSpeed[vehicleid] = currentSpeed;
    }
    
    if (PlayerInfo[playerid][pAdmin] == 0 && AC_LastVehicleUpdate[vehicleid] != 0 && (currentState == PLAYER_STATE_DRIVER || currentState == PLAYER_STATE_PASSENGER)) {
        new vehicleModel = GetVehicleModel(vehicleid);
        new bool:isAircraft = false;
        
        if((417 <= vehicleModel <= 593)) {
            switch(vehicleModel) {
                case 417, 425, 447, 465, 469, 487, 488, 497, 501, 548, 563: isAircraft = true;
                case 460, 464, 476, 511, 512, 513, 519, 520, 553, 577, 592, 593: isAircraft = true;
            }
        }
        
        if(!isAircraft) {
            new Float:zDiff = currentPos[2] - AC_LastVehiclePos[vehicleid][2];
            new Float:xDiff = floatabs(AC_LastVehiclePos[vehicleid][0] - currentPos[0]);
            new Float:yDiff = floatabs(AC_LastVehiclePos[vehicleid][1] - currentPos[1]);
            
            if(currentVel[2] >= 0.1 && currentVel[2] > AC_LastVehicleVel[vehicleid][2] && 
               xDiff < zDiff / 2.0 && yDiff < zDiff / 2.0 ||
               currentVel[2] >= 0.0 && zDiff <= -1.0 || 
               currentVel[2] <= 0.0 && zDiff >= 1.0)
            {
                AC_VehicleSurflyFlags[vehicleid]++;
                
                new string[256];
                if (AC_VehicleSurflyFlags[vehicleid] > 8) {
                    
                    format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Vehicle Fly Hack (VelZ: %.2f, ZDiff: %.2f) (%d/20)", 
                        AC_NAME, GetPlayerRoleplayName(playerid), playerid, currentVel[2], zDiff, AC_VehicleSurflyFlags[vehicleid]);
                    SendAdminMessage(COLOR_RED, string);
                }
                else if (AC_VehicleSurflyFlags[vehicleid] > 4) {
                    format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Vehicle Fly Hack (VelZ: %.2f, ZDiff: %.2f) (%d/20)", 
                        AC_NAME, GetPlayerRoleplayName(playerid), playerid, currentVel[2], zDiff, AC_VehicleSurflyFlags[vehicleid]);
                    SendAdminMessage(COLOR_YELLOW, string);
                }
            }
            else if (AC_VehicleSurflyFlags[vehicleid] > 0) {
                AC_VehicleSurflyFlags[vehicleid]--;
            }
        }
        else if (AC_VehicleSurflyFlags[vehicleid] > 0) {
            AC_VehicleSurflyFlags[vehicleid]--;
        }
    }
    
    if (AC_IgnoreVehicleTeleport[vehicleid] > 0) {
        AC_IgnoreVehicleTeleport[vehicleid]--;
    }
    
    AC_LastVehiclePos[vehicleid][0] = currentPos[0];
    AC_LastVehiclePos[vehicleid][1] = currentPos[1];
    AC_LastVehiclePos[vehicleid][2] = currentPos[2];
    
    AC_LastVehicleVel[vehicleid][0] = currentVel[0];
    AC_LastVehicleVel[vehicleid][1] = currentVel[1];
    AC_LastVehicleVel[vehicleid][2] = currentVel[2];
    
    AC_LastVehicleUpdate[vehicleid] = current_tick;
    
    return 1;
}

public OnVehicleDeath(vehicleid, killerid)
{
    if(PlayerInfo[killerid][pKicked]) return 0;
    
	if(!PlayerInfo[killerid][pLogged])
	{
		SendAdminMessage(COLOR_BRIGHTRED, "[%s] %s [%i] attempted to destroy a vehicle but is not logged in.", AC_NAME, GetPlayerRoleplayName(killerid), killerid);
		return 0;
	}
	return 1;
}

IPacket:AIM_SYNC(playerid, BitStream:bs)
{
    if(PlayerInfo[playerid][pKicked]) return 0;
    if(!AC_IsEnabled(playerid)) return 1;
    
    new aimData[PR_AimSync];

    BS_IgnoreBits(bs, 8);
    BS_ReadAimSync(bs, aimData);
    new camMode = aimData[PR_camMode];
    new weapState = aimData[PR_weaponState];

    if(PlayerInfo[playerid][pAdmin] == 0)
    {
        if(camMode == 34 || camMode == 45 && weapState == 2)
        {
            SendAdminMessage(COLOR_BRIGHTRED, "[%s] %s (id: %d) is possibly using invalid camera mode while aiming (Shake Mode) (%d) (Possibly Stealth Menu)", AC_NAME, GetPlayerRoleplayName(playerid), playerid, camMode);
            //KickPlayer(playerid);
            return 0;
        }
        if (IsNaN(aimData[PR_aimZ])) {
            SendAdminMessage(COLOR_BRIGHTRED, "[%s] %s (id: %d) is possibly using invalid AimZ", AC_NAME, GetPlayerRoleplayName(playerid), playerid);
            //KickPlayer(playerid);
            return 0;
        }
        if(camMode == 49){
            SendAdminMessage(COLOR_BRIGHTRED, "[%s] %s (id: %d) is possibly using invalid camera mode (49)", AC_NAME, GetPlayerRoleplayName(playerid), playerid);
            //KickPlayer(playerid);
            return 0;
        }
    }
    return 1;
}

GetTickDiff(newtick, oldtick)
{
    if (oldtick > newtick) {
        return (cellmax - oldtick + 1) - (cellmin - newtick);
    }
    return newtick - oldtick;
}

Float:GetPointDistanceToPoint(Float:x1, Float:y1, Float:z1, Float:x2, Float:y2, Float:z2) 
{
    return floatsqroot(((x1 - x2) * (x1 - x2)) + ((y1 - y2) * (y1 - y2)) + ((z1 - z2) * (z1 - z2)));
}

IPacket:BULLET_SYNC(playerid, BitStream:bs)
{
    if(PlayerInfo[playerid][pKicked]) return 0;
    if(!AC_IsEnabled(playerid)) return 1;
    
    new bulletData[PR_BulletSync];
    
    BS_IgnoreBits(bs, 8);
    BS_ReadBulletSync(bs, bulletData);
    
    new weaponid = bulletData[PR_weaponId];
    new current_tick = GetTickCount();
    new interval = GetTickDiff(current_tick, AC_LastShootTime[playerid][weaponid]);
    new weaponname[32];
    GetWeaponName(weaponid, weaponname, sizeof(weaponname));
    
    new limit = AC_WeaponLimits[weaponid];
    new maxFlags = AC_WeaponMaxFlags[weaponid];

    if(PlayerInfo[playerid][pAdmin] > 0) {
        AC_LastShootTime[playerid][weaponid] = current_tick;
        return 1;
    }


    if (limit != -1) {
        new Float:mult = 1.0 - (0.1 * NetStats_PacketLossPercent(playerid));
        limit = floatround(limit * mult);
        
        if (interval < limit) {
            AC_WeaponFlags[playerid][weaponid]++;
            
            new string[256];
            new kickLimit = maxFlags + 5;
            
            //if (AC_WeaponFlags[playerid][weaponid] > kickLimit) {
            //    format(string, sizeof(string), "[%s] %s (id: %d) was kicked for Rapidfire with %s (%d/%d)", 
            //        AC_NAME, GetPlayerRoleplayName(playerid), playerid, weaponname, AC_WeaponFlags[playerid][weaponid], kickLimit);
            //    SendAdminMessage(COLOR_BRIGHTRED, string);
            //    KickPlayer(playerid);
            //    return 0;
            //}
            
            new color = (AC_WeaponFlags[playerid][weaponid] > maxFlags) ? COLOR_RED : COLOR_YELLOW;
            format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Rapidfire with %s (Rate: %dms < %dms) (%d/%d)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, weaponname, interval, limit, 
                AC_WeaponFlags[playerid][weaponid], kickLimit);
            SendAdminMessage(color, string);
        } else {
            if (AC_WeaponFlags[playerid][weaponid] > 0) {
                AC_WeaponFlags[playerid][weaponid]--;
            }
        }
    }
    
    AC_LastShootTime[playerid][weaponid] = current_tick;
    return 1;
}

IPacket:UNOCCUPIED_SYNC(playerid, BitStream:bs)
{
    if(PlayerInfo[playerid][pKicked]) return 0;
    if(!AC_IsEnabled(playerid)) return 1;
    
    new unoccupiedData[PR_UnoccupiedSync];
    
    BS_IgnoreBits(bs, 8);
    BS_ReadUnoccupiedSync(bs, unoccupiedData);
    
    if(PlayerInfo[playerid][pAdmin] == 0)
    {
        new Float:pos_x = unoccupiedData[PR_position][0];
        new Float:pos_y = unoccupiedData[PR_position][1];
        new Float:pos_z = unoccupiedData[PR_position][2];
        new Float:vel_x = unoccupiedData[PR_velocity][0];
        new Float:vel_y = unoccupiedData[PR_velocity][1];
        new Float:vel_z = unoccupiedData[PR_velocity][2];
        
        if(pos_x != pos_x || pos_y != pos_y || pos_z != pos_z || vel_x != vel_x || vel_y != vel_y || vel_z != vel_z ||
           floatabs(pos_x) >= 25000.0 || floatabs(pos_y) >= 25000.0 || floatabs(pos_z) >= 25000.0 ||
           floatabs(vel_x) >= 100.0 || floatabs(vel_y) >= 100.0 || floatabs(vel_z) >= 100.0)
        {
            /*new string[256];
            new bool:isNaN = (pos_x != pos_x || pos_y != pos_y || pos_z != pos_z || vel_x != vel_x || vel_y != vel_y || vel_z != vel_z);
            new vehicleId = unoccupiedData[PR_vehicleId];
            GRANDEWARN204 */ 
            //if(isNaN)
            //{
            //    format(string, sizeof(string), "[%s] %s (id: %d) sent invalid vehicle update data for vehicle id: %d (NaN detected - Pos: %.1f, %.1f, %.1f | Vel: %.1f, %.1f, %.1f)", 
            //        AC_NAME, GetPlayerRoleplayName(playerid), playerid, vehicleId, pos_x, pos_y, pos_z, vel_x, vel_y, vel_z);
            //}
            //else
            //{
            //    format(string, sizeof(string), "[%s] %s (id: %d) sent invalid vehicle update data for vehicle id: %d (Out of bounds - Pos: %.1f, %.1f, %.1f | Vel: %.1f, %.1f, %.1f)", 
            //        AC_NAME, GetPlayerRoleplayName(playerid), playerid, vehicleId, pos_x, pos_y, pos_z, vel_x, vel_y, vel_z);
            //}
            
            //SendAdminMessage(COLOR_RED, string);
            return 0;
        }
        
        if((unoccupiedData[PR_roll][0] == unoccupiedData[PR_direction][0]) && 
           (unoccupiedData[PR_roll][1] == unoccupiedData[PR_direction][1]) && 
           (unoccupiedData[PR_roll][2] == unoccupiedData[PR_direction][2]))
        {
            new string[256];
            new vehicleId = unoccupiedData[PR_vehicleId];
            format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Vehicle Enter Crasher (Vehicle ID: %d)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, vehicleId);
            SendAdminMessage(COLOR_BRIGHTRED, string);
            return 0;
        }
    }
    return 1;
}

hook OnPlayerWeaponShot(playerid, weaponid, hittype, hitid, Float:fX, Float:fY, Float:fZ)
{
    if(PlayerInfo[playerid][pKicked]) return 0;
    if(!AC_IsEnabled(playerid)) return 1;
    
    if (AC_WeaponClipSize[weaponid] != -1 && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT) {
        if (AC_CachedWeapon[playerid] != weaponid) {
            AC_CachedWeapon[playerid] = weaponid;
            AC_CachedAmmo[playerid] = 0;
        }
        
        AC_CachedAmmo[playerid]++;
        
        if (AC_CachedAmmo[playerid] > AC_WeaponClipSize[weaponid]) {
            new string[256];
            format(string, sizeof(string), "[%s] %s (id: %d) is possibly using No Reload (Shot %d/%d bullets without reloading)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, AC_CachedAmmo[playerid], AC_WeaponClipSize[weaponid]);
            SendAdminMessage(COLOR_RED, string);
            //KickPlayer(playerid);
            return 0;
        }
    }
    
    return 1;
}

hook OnPlayerConnect(playerid)
{
    for(new weaponid = 0; weaponid < 47; weaponid++)
    {
        AC_LastShootTime[playerid][weaponid] = 0;
        AC_WeaponFlags[playerid][weaponid] = 0;
    }
    
    AC_LastPos[playerid][0] = 0.0;
    AC_LastPos[playerid][1] = 0.0;
    AC_LastPos[playerid][2] = 0.0;
    AC_LastVelocity[playerid][0] = 0.0;
    AC_LastVelocity[playerid][1] = 0.0;
    AC_LastVelocity[playerid][2] = 0.0;
    AC_TeleportFlags[playerid] = 0;
    AC_IgnoreTeleport[playerid] = 0;
    AC_LastUpdate[playerid] = 0;
    AC_LastPlayerState[playerid] = PLAYER_STATE_NONE;
    AC_SurflyFlags[playerid] = 0;
    AC_VehicleExitTime[playerid] = 0;
    AC_CachedAmmo[playerid] = 0;
    AC_CachedWeapon[playerid] = -1;
    AC_CachedVehicle[playerid] = INVALID_VEHICLE_ID;
    AC_LastEnterVehicleTime[playerid] = 0;
    AC_VehicleWarpWarnings[playerid] = 0;
    AC_LastVehicleWarpTime[playerid] = 0;
    AC_PlayerEnabled[playerid] = true;
    
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    for(new weaponid = 0; weaponid < 47; weaponid++)
    {
        AC_LastShootTime[playerid][weaponid] = 0;
        AC_WeaponFlags[playerid][weaponid] = 0;
    }
    
    AC_LastPos[playerid][0] = 0.0;
    AC_LastPos[playerid][1] = 0.0;
    AC_LastPos[playerid][2] = 0.0;
    AC_LastVelocity[playerid][0] = 0.0;
    AC_LastVelocity[playerid][1] = 0.0;
    AC_LastVelocity[playerid][2] = 0.0;
    AC_TeleportFlags[playerid] = 0;
    AC_IgnoreTeleport[playerid] = 0;
    AC_LastUpdate[playerid] = 0;
    AC_LastPlayerState[playerid] = PLAYER_STATE_NONE;
    AC_SurflyFlags[playerid] = 0;
    AC_VehicleExitTime[playerid] = 0;
    AC_CachedAmmo[playerid] = 0;
    AC_CachedWeapon[playerid] = -1;
    AC_CachedVehicle[playerid] = INVALID_VEHICLE_ID;
    AC_LastEnterVehicleTime[playerid] = 0;
    AC_VehicleWarpWarnings[playerid] = 0;
    AC_LastVehicleWarpTime[playerid] = 0;
    return 1;
}

hook OnVehicleSpawn(vehicleid)
{
    AC_LastVehiclePos[vehicleid][0] = 0.0;
    AC_LastVehiclePos[vehicleid][1] = 0.0;
    AC_LastVehiclePos[vehicleid][2] = 0.0;
    AC_LastVehicleVel[vehicleid][0] = 0.0;
    AC_LastVehicleVel[vehicleid][1] = 0.0;
    AC_LastVehicleVel[vehicleid][2] = 0.0;
    AC_VehicleTeleportFlags[vehicleid] = 0;
    AC_IgnoreVehicleTeleport[vehicleid] = 0;
    AC_LastVehicleUpdate[vehicleid] = 0;
    AC_VehicleSurflyFlags[vehicleid] = 0;
    AC_VehicleViolations[vehicleid] = 0;
    AC_LastVehicleSpeed[vehicleid] = 0;
    AC_LastVehiclePosDiff[vehicleid] = 0;
    
    return 1;
}

hook OnPlayerStateChange(playerid, newstate, oldstate)
{
    if(PlayerInfo[playerid][pKicked]) return 0;
    if(!AC_IsEnabled(playerid)) return 1;

    if(!PlayerInfo[playerid][pLogged]) return 0;
    
    new current_tick = GetTickCount();
    
    if (PlayerInfo[playerid][pLogged] && PlayerInfo[playerid][pAdmin] == 0) {
        
        if (oldstate == PLAYER_STATE_PASSENGER && newstate == PLAYER_STATE_DRIVER) {
            new string[256];
            format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Vehicle Jack (Passenger to Driver)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid);
            SendAdminMessage(COLOR_RED, string);
            //KickPlayer(playerid);
            return 0;
        }
        
        new cachedVehicle = AC_CachedVehicle[playerid];
        new currentVehicle = GetPlayerVehicleID(playerid);
        
        if (cachedVehicle != currentVehicle) {
            if (newstate == PLAYER_STATE_DRIVER || newstate == PLAYER_STATE_PASSENGER) {
                new timeSinceLastWarp = GetTickCount() - AC_LastVehicleWarpTime[playerid];
                
                if (timeSinceLastWarp > 30000) {
                    if (AC_VehicleWarpWarnings[playerid] > 0) {
                        AC_VehicleWarpWarnings[playerid]--;
                    }
                }
                
                AC_VehicleWarpWarnings[playerid]++;
                AC_LastVehicleWarpTime[playerid] = GetTickCount();
                
                new string[256];
                //if (AC_VehicleWarpWarnings[playerid] >= 5) {
                //    format(string, sizeof(string), "[%s] %s (id: %d) was kicked for Vehicle Warping (Warnings: %d/5)", 
                //        AC_NAME, GetPlayerRoleplayName(playerid), playerid, AC_VehicleWarpWarnings[playerid]);
                //    SendAdminMessage(COLOR_BRIGHTRED, string);
                //    KickPlayer(playerid);
                //    return 0;
                //}
                
                new color = (AC_VehicleWarpWarnings[playerid] >= 3) ? COLOR_RED : COLOR_YELLOW;
                format(string, sizeof(string), "[%s] %s (id: %d) is possibly warping vehicles (Expected: %d, Got: %d) (%d/5)", 
                    AC_NAME, GetPlayerRoleplayName(playerid), playerid, cachedVehicle, currentVehicle, AC_VehicleWarpWarnings[playerid]);
                SendAdminMessage(color, string);
            }
        }
    }
    
    
    if ((oldstate == PLAYER_STATE_DRIVER || oldstate == PLAYER_STATE_PASSENGER) && newstate == PLAYER_STATE_ONFOOT) {
        AC_VehicleExitTime[playerid] = current_tick;
        AC_CachedVehicle[playerid] = INVALID_VEHICLE_ID;
    }
    
    if (newstate == PLAYER_STATE_DRIVER || newstate == PLAYER_STATE_PASSENGER) {
        AC_CachedVehicle[playerid] = GetPlayerVehicleID(playerid);
    }
    
    return 1;
}

hook OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
    if(PlayerInfo[playerid][pKicked]) return 0;
    if(!AC_IsEnabled(playerid)) return 1;
    
    if(!PlayerInfo[playerid][pLogged]) return 0;
    
    //new current_tick = GetTickCount(); GRANDEWARN204
    
    if (PlayerInfo[playerid][pAdmin] == 0) {
        new Float:playerPos[3];
        GetPlayerPos(playerid, playerPos[0], playerPos[1], playerPos[2]);
        new Float:vehicleDistance = GetVehicleDistanceFromPoint(vehicleid, playerPos[0], playerPos[1], playerPos[2]);
        
        new Float:packetLoss = NetStats_PacketLossPercent(playerid);
        new Float:distanceThreshold = 50.0;
        
        if(packetLoss > 1.0) {
            distanceThreshold += (packetLoss * 5.0);
        }
        
        if (vehicleDistance > distanceThreshold && AC_CachedVehicle[playerid] != vehicleid) {
            new string[256];
            format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Vehicle Teleport (Distance: %.1f units, PL: %.1f%%)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, vehicleDistance, packetLoss);
            SendAdminMessage(COLOR_RED, string);
            //KickPlayer(playerid);
            return 0;
        }
        
        //if (AC_CachedVehicle[playerid] != vehicleid) {
        //    if ((current_tick - AC_LastEnterVehicleTime[playerid]) < 3000) {
        //        new string[256];
        //        format(string, sizeof(string), "[%s] %s (id: %d) is possibly using SLAG (Entering vehicles too fast: %dms)", 
        //            AC_NAME, GetPlayerRoleplayName(playerid), playerid, current_tick - AC_LastEnterVehicleTime[playerid]);
        //        SendAdminMessage(COLOR_RED, string);
        //        //KickPlayer(playerid);
        //        return 0;
        //    }
        //    AC_LastEnterVehicleTime[playerid] = current_tick;
        //}
        
        new playerState = GetPlayerState(playerid);
        if (playerState != PLAYER_STATE_ONFOOT) {
            new string[256];
            format(string, sizeof(string), "[%s] %s (id: %d) is possibly using Vehicle Hijack (Entered from state %d, should be %d)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, playerState, PLAYER_STATE_ONFOOT);
            SendAdminMessage(COLOR_RED, string);
            //KickPlayer(playerid);
            return 0;
        }
    }
    
    AC_CachedVehicle[playerid] = vehicleid;
    AC_IgnoreVehicleTeleport[vehicleid] = 15;
    
    return 1;
}

hook OnPlayerExitVehicle(playerid, vehicleid)
{
    if(PlayerInfo[playerid][pKicked]) return 0;
    if(!AC_IsEnabled(playerid)) return 1;
    
    if(!PlayerInfo[playerid][pLogged]) return 0;
    
    AC_CachedVehicle[playerid] = INVALID_VEHICLE_ID;
    
    new ping = GetPlayerPing(playerid);
    new ignoreTime = 20;
    
    if(ping > 150)
    {
        ignoreTime = 30 + (ping / 10);
    }
    
    AC_IgnoreTeleport[playerid] = ignoreTime;
    SetPlayerVelocity(playerid, 0.0, 0.0, 0.0);
    
    return 1;
}

public OnUnoccupiedVehicleUpdate(vehicleid, playerid, passenger_seat, Float:new_x, Float:new_y, Float:new_z, Float:vel_x, Float:vel_y, Float:vel_z)
{
    if(PlayerInfo[playerid][pKicked]) return 0;
    if(!AC_IsEnabled(playerid)) return 1;
    if(!PlayerInfo[playerid][pLogged]) return 0;
    if(PlayerInfo[playerid][pAdmin] > 0) return 1;
    
    if(new_x != new_x || new_y != new_y || new_z != new_z || vel_x != vel_x || vel_y != vel_y || vel_z != vel_z ||
       floatabs(new_x) >= 25000.0 || floatabs(new_y) >= 25000.0 || floatabs(new_z) >= 25000.0 ||
       floatabs(vel_x) >= 100.0 || floatabs(vel_y) >= 100.0 || floatabs(vel_z) >= 100.0)
    {
        new string[256];
        new bool:isNaN = (new_x != new_x || new_y != new_y || new_z != new_z || vel_x != vel_x || vel_y != vel_y || vel_z != vel_z);
        
        if(isNaN)
        {
            format(string, sizeof(string), "[%s] %s (id: %d) sent invalid vehicle update data for vehicle id: %d (NaN detected - Pos: %.1f, %.1f, %.1f | Vel: %.1f, %.1f, %.1f)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, vehicleid, new_x, new_y, new_z, vel_x, vel_y, vel_z);
        }
        else
        {
            format(string, sizeof(string), "[%s] %s (id: %d) sent invalid vehicle update data for vehicle id: %d (Out of bounds - Pos: %.1f, %.1f, %.1f | Vel: %.1f, %.1f, %.1f)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, vehicleid, new_x, new_y, new_z, vel_x, vel_y, vel_z);
        }
        
        SendAdminMessage(COLOR_RED, string);
        return 0;
    }
    
    new Float:playerDist = GetPlayerDistanceFromPoint(playerid, new_x, new_y, new_z);
    if(playerDist >= 120.0)
    {
        new Float:oldPos[3];
        GetVehiclePos(vehicleid, oldPos[0], oldPos[1], oldPos[2]);
        SetVehiclePos(vehicleid, oldPos[0], oldPos[1], oldPos[2]);
        return 0;
    }
    
    new Float:oldPos[3], Float:oldVel[3];
    GetVehiclePos(vehicleid, oldPos[0], oldPos[1], oldPos[2]);
    GetVehicleVelocity(vehicleid, oldVel[0], oldVel[1], oldVel[2]);
    
    new Float:distanceDiff = GetVehicleDistanceFromPoint(vehicleid, new_x, new_y, new_z);
    
    new Float:velChangeX = floatabs(vel_x - oldVel[0]);
    new Float:velChangeY = floatabs(vel_y - oldVel[1]);
    new Float:velChangeZ = floatabs(vel_z - oldVel[2]);
    
    if((distanceDiff >= 25.0 || velChangeX >= 2.6 && floatabs(vel_x) >= floatabs(oldVel[0]) ||
       velChangeY >= 2.6 && floatabs(vel_y) >= floatabs(oldVel[1]) ||
       velChangeZ >= 2.6 && floatabs(vel_z) >= floatabs(oldVel[2])))
    {
        SetVehiclePos(vehicleid, oldPos[0], oldPos[1], oldPos[2]);
        SetVehicleVelocity(vehicleid, oldVel[0], oldVel[1], oldVel[2]);
        
        AC_VehicleViolations[vehicleid]++;
        
        if(AC_VehicleViolations[vehicleid] > 10)
        {
            new string[256];
            format(string, sizeof(string), "[%s] %s (id: %d) detected for Vehicle Exploit (Distance: %.1f, VelChange: %.1f, %.1f, %.1f)", 
                AC_NAME, GetPlayerRoleplayName(playerid), playerid, distanceDiff, velChangeX, velChangeY, velChangeZ);
            SendAdminMessage(COLOR_RED, string);
            
            if(AC_VehicleViolations[vehicleid] > 20)
            {
                AC_VehicleViolations[vehicleid] = 0;
                SetVehicleToRespawn(vehicleid);
                format(string, sizeof(string), "[%s] Vehicle %d respawned due to excessive violations", 
                    AC_NAME, vehicleid);
                SendAdminMessage(COLOR_RED, string);
            }
        }
        
        return 0;
    }
    
    if(AC_VehicleViolations[vehicleid] > 0) AC_VehicleViolations[vehicleid]--;
    
    return 1;
}

public OnIncomingConnection(playerid, ip_address[], port)
{
    printf("[%s] Incoming connection for player ID %i [IP/port: %s:%i]", AC_NAME, playerid, ip_address, port);
    
    if(AC_IsIPBanned(ip_address))
    {
        new string[256];
        format(string, sizeof(string), "[%s] Blocked connection from banned IP: %s (Player ID: %d)", AC_NAME, ip_address, playerid);
        SendAdminMessage(COLOR_BRIGHTRED, string);
        printf("[%s] Blocked banned IP: %s", AC_NAME, ip_address);
        return 0;
    }
    return 1;
}

CMD:fahac(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] < 5) return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
    
    new option[16], targetid;
    if(sscanf(params, "s[16]D(-1)", option, targetid)) 
    {
        SendClientMessage(playerid, COLOR_WHITE, "Usage: /fahac [on/off/status/list/clear/banip/unbanip/listbans/clearbans] [parameter]");
        SendClientMessage(playerid, COLOR_GREY, "Examples:");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac on - Enable AC globally");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac off - Disable AC globally");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac on 5 - Enable AC for player ID 5");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac status - Check AC status");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac list - List all players with AC disabled");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac clear - Re-enable AC for all online players");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac banip [IP] [time] - Ban IP/range (time in minutes, 0 = permanent)");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac unbanip [IP] - Unban an IP or range");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac listbans - List all banned IPs");
        SendClientMessage(playerid, COLOR_GREY, "  /fahac clearbans - Clear all banned IPs");
        SendClientMessage(playerid, COLOR_GREY, "  Note: Wildcards supported (e.g., 6.9.*.* blocks all 6.9.x.x IPs)");
        return 1;
    }
    
    new string[256];
    
    if(!strcmp(option, "on", true))
    {
        if(targetid == -1)
        {
            AC_SetGlobalState(true);
            format(string, sizeof(string), "[%s] %s has enabled the anticheat globally.", AC_NAME, GetPlayerRoleplayName(playerid));
            SendAdminMessage(COLOR_YELLOW, string);
        }
        else
        {
            if(!IsPlayerConnected(targetid)) return SendClientMessage(playerid, COLOR_GREY, "Invalid player ID.");
            AC_SetPlayerState(targetid, true);
            format(string, sizeof(string), "[%s] %s has enabled the anticheat for %s (ID: %d).", 
                AC_NAME, GetPlayerRoleplayName(playerid), GetPlayerRoleplayName(targetid), targetid);
            SendAdminMessage(COLOR_YELLOW, string);
        }
    }
    else if(!strcmp(option, "off", true))
    {
        if(targetid == -1)
        {
            AC_SetGlobalState(false);
            format(string, sizeof(string), "[%s] %s has disabled the anticheat globally.", AC_NAME, GetPlayerRoleplayName(playerid));
            SendAdminMessage(COLOR_RED, string);
        }
        else
        {
            if(!IsPlayerConnected(targetid)) return SendClientMessage(playerid, COLOR_GREY, "Invalid player ID.");
            AC_SetPlayerState(targetid, false);
            format(string, sizeof(string), "[%s] %s has disabled the anticheat for %s (ID: %d).", 
                AC_NAME, GetPlayerRoleplayName(playerid), GetPlayerRoleplayName(targetid), targetid);
            SendAdminMessage(COLOR_RED, string);
        }
    }
    else if(!strcmp(option, "status", true))
    {
        format(string, sizeof(string), "[%s] Anticheat Status:", AC_NAME);
        SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
        
        format(string, sizeof(string), "Global: %s | Version: %s", AC_GlobalEnabled ? ("{00FF00}Enabled") : ("{FF0000}Disabled"), AC_VERSION);
        SendClientMessage(playerid, COLOR_WHITE, string);
        
        if(targetid != -1)
        {
            if(!IsPlayerConnected(targetid)) return SendClientMessage(playerid, COLOR_GREY, "Invalid player ID.");
            format(string, sizeof(string), "%s (ID: %d): %s", GetPlayerRoleplayName(targetid), targetid, 
                AC_PlayerEnabled[targetid] ? ("{00FF00}Enabled") : ("{FF0000}Disabled"));
            SendClientMessage(playerid, COLOR_WHITE, string);
        }
    }
    else if(!strcmp(option, "list", true))
    {
        new count = 0;
        format(string, sizeof(string), "[%s] Players with AC disabled:", AC_NAME);
        SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
        
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(IsPlayerConnected(i) && !AC_PlayerEnabled[i])
            {
                format(string, sizeof(string), "-> %s (ID: %d)", GetPlayerRoleplayName(i), i);
                SendClientMessage(playerid, COLOR_WHITE, string);
                count++;
            }
        }
        
        if(count == 0)
        {
            SendClientMessage(playerid, COLOR_GREY, "  No players have AC disabled.");
        }
        else
        {
            format(string, sizeof(string), "Total: %d player(s)", count);
            SendClientMessage(playerid, COLOR_GREY, string);
        }
    }
    else if(!strcmp(option, "clear", true))
    {
        new count = 0;
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(IsPlayerConnected(i) && !AC_PlayerEnabled[i])
            {
                AC_SetPlayerState(i, true);
                count++;
            }
        }
        
        format(string, sizeof(string), "[%s] %s has re-enabled AC for %d player(s).", 
            AC_NAME, GetPlayerRoleplayName(playerid), count);
        SendAdminMessage(COLOR_YELLOW, string);
    }
    else if(!strcmp(option, "banip", true))
    {
        new ip[16], bantime;
        if(sscanf(params, "s[16]s[16]D(0)", option, ip, bantime))
        {
            SendClientMessage(playerid, COLOR_GREY, "Usage: /fahac banip [IP/Range] [time in minutes (0 = permanent)]");
            SendClientMessage(playerid, COLOR_GREY, "Examples:");
            SendClientMessage(playerid, COLOR_GREY, "  /fahac banip 127.0.0.1 60 - Ban single IP for 1 hour");
            SendClientMessage(playerid, COLOR_GREY, "  /fahac banip 192.168.*.* 0 - Ban entire 192.168.x.x range permanently");
            SendClientMessage(playerid, COLOR_GREY, "  /fahac banip 6.9.*.* 1440 - Ban 6.9.x.x range for 1 day");
            return 1;
        }
        
        if(AC_AddBannedIP(ip, bantime))
        {
            new timeText[64];
            if(bantime == 0)
            {
                format(timeText, sizeof(timeText), "Permanent");
            }
            else
            {
                format(timeText, sizeof(timeText), "%d minute%s", bantime, bantime == 1 ? "" : "s");
            }
            
            format(string, sizeof(string), "[%s] %s has banned IP/Range: %s (Time: %s)", 
                AC_NAME, GetPlayerRoleplayName(playerid), ip, timeText);
            SendAdminMessage(COLOR_RED, string);
            
            foreach(new i : Player)
            {
                new playerip[16];
                GetPlayerIp(i, playerip, sizeof(playerip));
                if(!strcmp(playerip, ip, true))
                {
                    format(string, sizeof(string), "[%s] %s (ID: %d) kicked due to IP ban", 
                        AC_NAME, GetPlayerRoleplayName(i), i);
                    SendAdminMessage(COLOR_RED, string);
                    KickPlayer(i);
                }
            }
        }
        else
        {
            SendClientMessage(playerid, COLOR_GREY, "Failed to ban IP. Ban list might be full.");
        }
    }
    else if(!strcmp(option, "unbanip", true))
    {
        new ip[16];
        if(sscanf(params, "s[16]s[16]", option, ip))
        {
            SendClientMessage(playerid, COLOR_GREY, "Usage: /fahac unbanip [IP/Range]");
            SendClientMessage(playerid, COLOR_GREY, "Examples:");
            SendClientMessage(playerid, COLOR_GREY, "  /fahac unbanip 127.0.0.1 - Unban single IP");
            SendClientMessage(playerid, COLOR_GREY, "  /fahac unbanip 192.168.*.* - Unban IP range");
            return 1;
        }
        
        if(AC_RemoveBannedIP(ip))
        {
            format(string, sizeof(string), "[%s] %s has unbanned IP/Range: %s", 
                AC_NAME, GetPlayerRoleplayName(playerid), ip);
            SendAdminMessage(COLOR_YELLOW, string);
        }
        else
        {
            SendClientMessage(playerid, COLOR_GREY, "IP/Range not found in ban list.");
        }
    }
    else if(!strcmp(option, "listbans", true))
    {
        if(AC_BannedIPCount == 0)
        {
            SendClientMessage(playerid, COLOR_GREY, "No banned IPs/Ranges.");
            return 1;
        }
        
        format(string, sizeof(string), "[%s] Banned IPs/Ranges (%d):", AC_NAME, AC_BannedIPCount);
        SendClientMessage(playerid, COLOR_LIGHTBLUE, string);
        
        for(new i = 0; i < AC_BannedIPCount; i++)
        {
            new timeText[64];
            if(AC_BannedIPTime[i] == 0)
            {
                format(timeText, sizeof(timeText), "Permanent");
            }
            else
            {
                format(timeText, sizeof(timeText), "%d minute%s", AC_BannedIPTime[i], AC_BannedIPTime[i] == 1 ? "" : "s");
            }
            
            format(string, sizeof(string), "  %d. %s (Time: %s)", 
                i + 1, AC_BannedIPs[i], timeText);
            SendClientMessage(playerid, COLOR_WHITE, string);
        }
    }
    else if(!strcmp(option, "clearbans", true))
    {
        new count = AC_BannedIPCount;
        AC_ClearBannedIPs();
        
        format(string, sizeof(string), "[%s] %s has cleared all IP bans (%d IPs unbanned).", 
            AC_NAME, GetPlayerRoleplayName(playerid), count);
        SendAdminMessage(COLOR_YELLOW, string);
    }
    else
    {
        SendClientMessage(playerid, COLOR_GREY, "Invalid option. Use: on, off, status, list, clear, banip, unbanip, listbans, or clearbans");
    }
    
    return 1;
}