/*    
      Mapped by Justin Wrzosek for Ultimate Roleplay
      Modular mapping file for County General Exterior mapping
      Only spawns objects in virtual world & interior 0   
*/
#include <YSI_Coding\y_hooks>

new jCounty_Object[52], jCounty_Actor[3];

SetPlayerVirtualWorldEx(playerid, worldid) // dirty virtual world change callback for removing the items only in main VW/INT
{
	new oldworld = GetPlayerVirtualWorld(playerid);
	if(oldworld != worldid) {
		SetPlayerVirtualWorld(playerid, worldid);
		CallRemoteFunction("OnPlayerVirtualWorldChange", "iii", playerid, oldworld, worldid);
	}
}

#if defined _ALS_SetPlayerVirtualWorld
	#undef SetPlayerVirtualWorld
#else
	#define _ALS_SetPlayerVirtualWorld
#endif

#define SetPlayerVirtualWorld SetPlayerVirtualWorldEx

fpublic OnPlayerVirtualWorldChange(playerid, oldworld, newworld)
{
  if(newworld != 0)
  {
    CreatePlayerObject(playerid, 1283, 1986.2199, -1449.5000, 15.7187, 0.0, 0.0, 0.0);
    CreatePlayerObject(playerid, 1283, 1998.3399, -1460.2900, 15.5625, 0.0, 0.0, 0.0);
  }
  else
  {
    RemoveBuildingForPlayer(playerid, 1283, 1986.2199, -1449.5000, 15.7187, 0.10); // MTraffic1
    RemoveBuildingForPlayer(playerid, 1283, 1998.3399, -1460.2900, 15.5625, 0.10); // MTraffic1
  }
}

hook OnGameModeInit()
{
    jCounty_Object[0] = CreateDynamicObject(9241, 2069.9206, -1421.6395, 48.8298, 359.8999, 0.0000, 269.8999, 0, 0);
    jCounty_Object[1] = CreateDynamicObject(2948, 2049.1022, -1406.6003, 47.0670, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[2] = CreateDynamicObject(19121, 2007.2341, -1440.6334, 13.0459, 0.0000, 0.0000, 315.0000, 0, 0);
    jCounty_Object[3] = CreateDynamicObject(994, 1998.8017, -1439.4515, 12.6841, 0.0000, 0.0000, 359.8999, 0, 0);
    jCounty_Object[4] = CreateDynamicObject(1363, 2016.4199, -1431.8896, 13.3671, 0.0000, 0.0000, 311.0999, 0, 0);
    jCounty_Object[5] = 0;
    jCounty_Object[6] = CreateDynamicObject(994, 2008.3917, -1442.8878, 12.6541, 0.0000, 0.0000, 270.3001, 0, 0);
    jCounty_Object[7] = CreateDynamicObject(1256, 2012.5400, -1431.8853, 13.2166, 0.0000, 0.0000, 133.1994, 0, 0);
    jCounty_Object[8] = CreateDynamicObject(1256, 2016.1153, -1435.6989, 13.2166, 0.0000, 0.0000, 312.4996, 0, 0);
    jCounty_Object[9] = CreateDynamicObject(11505, 2012.8431, -1413.2357, 20.3104, 0.0000, 0.0000, 0.1998, 0, 0);
    jCounty_Object[10] = 0;
    jCounty_Object[11] = CreateDynamicObject(1997, 2009.4631, -1409.0941, 16.0016, 0.0000, 0.0000, 71.1000, 0, 0);
    jCounty_Object[12] = CreateDynamicObject(1892, 2033.5987, -1402.0771, 16.2031, 0.0000, 0.0000, 0.4999, 0, 0);
    jCounty_Object[13] = CreateDynamicObject(346, 2040.5981, -1422.5427, 17.1914, 82.4004, 17.8996, 163.0999, 0, 0);
    jCounty_Object[14] = CreateDynamicObject(11738, 2009.8803, -1409.2956, 16.9162, 0.0000, 0.0000, 32.5000, 0, 0);
    jCounty_Object[15] = CreateDynamicObject(5837, 2040.9449, -1424.3789, 17.8248, 0.0000, 0.0000, 270.2999, 0, 0);
    jCounty_Object[16] = CreateDynamicObject(2886, 2014.5583, -1407.9958, 17.7101, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[17] = CreateDynamicObject(1622, 2037.9316, -1407.7408, 21.7670, 359.5000, 347.8999, 359.6000, 0, 0);
    jCounty_Object[18] = CreateDynamicObject(1886, 2008.6850, -1410.8348, 21.0076, 14.8999, 360.0000, 71.0000, 0, 0);
    jCounty_Object[19] = CreateDynamicObject(19968, 2007.8773, -1450.8260, 12.0937, 0.0000, 0.0000, 286.7999, 0, 0);
    jCounty_Object[20] = CreateDynamicObject(2008, 2040.2763, -1423.8919, 16.3822, 0.0000, 0.0000, 88.7001, 0, 0);
    jCounty_Object[21] = CreateDynamicObject(1495, 2042.3526, -1422.5943, 16.4051, 0.0000, 0.0000, 270.3999, 0, 0);
    jCounty_Object[22] = CreateDynamicObject(1617, 2038.5256, -1440.0650, 22.8383, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[23] = CreateDynamicObject(1886, 2039.9200, -1428.5400, 19.5564, 14.8999, 0.0000, 221.7996, 0, 0);
    jCounty_Object[24] = CreateDynamicObject(19425, 2000.8521, -1405.8226, 16.2453, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[25] = CreateDynamicObject(19425, 2042.3463, -1448.1013, 16.6154, 0.0000, 4.7999, 270.9000, 0, 0);
    jCounty_Object[26] = CreateDynamicObject(19121, 2003.9365, -1408.3514, 16.5972, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[27] = CreateDynamicObject(19121, 2038.1439, -1444.9781, 16.8873, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[28] = CreateDynamicObject(1234, 2016.4488, -1431.8901, 14.0425, 0.0000, 0.0000, 43.3996, 0, 0);
    jCounty_Object[29] = CreateDynamicObject(19978, 2001.9010, -1439.4970, 10.4842, 0.0000, 0.0000, 359.7998, 0, 0);

    //SetDynamicObjectMaterial(jCounty_Object[29], 1, 19297, "matlights", "invisible", 0x00000000);
    SetDynamicObjectMaterial(jCounty_Object[29], 2, 3899, "hospital2", "AmbulanceParkinjCounty_64", 0x00000000);

    jCounty_Object[30] = CreateDynamicObject(1806, 2041.0621, -1423.0550, 16.4263, 0.0000, 0.0000, 91.8998, 0, 0);
    jCounty_Object[31] = CreateDynamicObject(1893, 2012.3304, -1409.4305, 20.8421, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[32] = CreateDynamicObject(11714, 2012.8210, -1408.0439, 17.2082, 0.0000, 0.0000, 89.8999, 0, 0);
    jCounty_Object[33] = CreateDynamicObject(19121, 2025.9711, -1424.0769, 16.4559, 0.0000, 0.0000, 315.0000, 0, 0);
    jCounty_Object[34] = CreateDynamicObject(19121, 2024.5131, -1422.6188, 16.4559, 0.0000, 0.0000, 315.0000, 0, 0);
    jCounty_Object[35] = CreateDynamicObject(19121, 2020.9763, -1407.5185, 16.4559, 0.0000, 0.0000, 315.0000, 0, 0);
    jCounty_Object[36] = CreateDynamicObject(19121, 2030.2690, -1407.5339, 16.4559, 0.0000, 0.0000, 1.3000, 0, 0);
    jCounty_Object[37] = CreateDynamicObject(19121, 2034.6284, -1409.1828, 16.4559, 0.0000, 0.0000, 342.2999, 0, 0);
    jCounty_Object[38] = CreateDynamicObject(19121, 2032.3148, -1408.1788, 16.4559, 0.0000, 0.0000, 342.2999, 0, 0);
    jCounty_Object[39] = CreateDynamicObject(19121, 2027.6606, -1441.4648, 16.4559, 0.0000, 0.0000, 330.8999, 0, 0);
    jCounty_Object[40] = CreateDynamicObject(19121, 2006.4130, -1420.9625, 16.4559, 0.0000, 0.0000, 330.8999, 0, 0);
    jCounty_Object[41] = CreateDynamicObject(994, 2028.6479, -1407.5946, 16.2441, 0.0000, 0.0000, 179.7003, 0, 0);
    jCounty_Object[42] = CreateDynamicObject(994, 2039.1464, -1414.6197, 16.2441, 0.0000, 0.0000, 125.2992, 0, 0);
    jCounty_Object[43] = CreateDynamicObject(19121, 2039.0898, -1416.3618, 16.4559, 0.0000, 0.0000, 342.2999, 0, 0);
    jCounty_Object[44] = CreateDynamicObject(19121, 2039.0651, -1418.7967, 16.4559, 0.0000, 0.0000, 342.2999, 0, 0);
    jCounty_Object[45] = CreateDynamicObject(2994, 2015.0430, -1409.7419, 16.4907, 0.0000, 0.0000, 230.7003, 0, 0);
    jCounty_Object[46] = CreateDynamicObject(19836, 2015.0281, -1409.7145, 16.8721, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[47] = CreateDynamicObject(335, 2014.9422, -1409.9382, 16.9110, 273.4002, 8.0000, 358.9999, 0, 0);
    jCounty_Object[48] = CreateDynamicObject(11747, 2015.2626, -1409.8552, 16.9021, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[49] = CreateDynamicObject(11748, 2014.8762, -1409.8828, 16.6521, 0.0000, 0.0000, 0.0000, 0, 0);
    jCounty_Object[50] = CreateDynamicObject(1886, 2021.4022, -1410.5957, 22.1481, 21.7000, 0.0000, 32.4996, 0, 0);
    jCounty_Object[51] = CreateDynamicObject(19978, 2008.3579, -1445.9727, 10.4842, 0.0000, 0.0000, 271.8997, 0, 0);

    //SetDynamicObjectMaterial(jCounty_Object[51], 1, 19297, "matlights", "invisible", 0x00000000); // TODO: need to add in a timer later, as it's too fast to work with two in one function.
    SetDynamicObjectMaterial(jCounty_Object[51], 2, 3899, "hospital2", "AmbulanceParkinjCounty_64", 0x00000000);

    jCounty_Actor[0] = CreateDynamicActor(71, 2037.6820, -1402.1372, 17.3178, 137.3995, 1, 0, 0);
    ApplyActorAnimation(jCounty_Actor[0], "DEALER", "DEALER_IDLE", 4.0998, 1, 0, 0, 0, 0);

    jCounty_Actor[1] = CreateDynamicActor(308, 2016.6899, -1410.3581, 16.9920, 161.1006, 1, 0, 0);
    ApplyActorAnimation(jCounty_Actor[1], "PED", "WOMAN_IDLESTANCE", 4.0998, 1, 0, 0, 0, 0);

    jCounty_Actor[2] = CreateDynamicActor(71, 2040.9171, -1424.9873, 17.4277, 90.5998, 1, 0, 0);
    ApplyActorAnimation(jCounty_Actor[2], "PED", "IDLE_HBHB", 4.0998, 1, 0, 0, 0, 0);

    return 1;
}

hook OnPlayerConnect(playerid)
{
  RemoveBuildingForPlayer(playerid, 1283, 1986.2199, -1449.5000, 15.7187, 0.10); // MTraffic1
  RemoveBuildingForPlayer(playerid, 1283, 1998.3399, -1460.2900, 15.5625, 0.10); // MTraffic1
}