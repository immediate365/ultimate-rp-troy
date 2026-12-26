#if !defined MAIN_INIT
	#error "Compiling from wrong script. (rp.pwn)"
#endif
 
#include <YSI_Coding\y_hooks>
// =============================================================================
// Pizzaboy job meow slim shady for ultimate roleplay 2025
// =============================================================================
 
#define PIZZAS_PER_BIKE                 5
#define PIZZA_BOX_OBJECT                2814
#define PIZZA_INDEX                     9
 
#define MIN_DELIVERY_DISTANCE           200.0
#define MAX_DELIVERY_DISTANCE           1500.0
#define FIRST_DELIVERY_MAX_DISTANCE     600.0
 
new playerPizzaCount[MAX_PLAYERS];
new playerPizzaCheckpoint[MAX_PLAYERS];
new playerPizzaHouses[MAX_PLAYERS][PIZZAS_PER_BIKE];
new bool:playerOnPizzaRoute[MAX_PLAYERS];
new bool:playerCarryingPizza[MAX_PLAYERS];
new bool:playerEnteringVehicle[MAX_PLAYERS]; // Track if player is entering a vehicle so they can't pickup pizza while driving (can be buggy if they cancel the enter animation. :/)
new playerCurrentDeliveryHouse[MAX_PLAYERS];
new playerDeliveryStartTime[MAX_PLAYERS];
new playerDeliveryActor[MAX_PLAYERS];
new playerLastPizzaDelivery[MAX_PLAYERS]; // FOR THE AC
 
 
// Information Textdraw
new PlayerText:PizzaInfoTD[MAX_PLAYERS];
new PizzaInfoTimer[MAX_PLAYERS];
 
// Progress Textdraws
new PlayerText:PizzaProgressTD[MAX_PLAYERS][7];
new playerTotalEarnings[MAX_PLAYERS];
new playerTotalTips[MAX_PLAYERS];
new pizzaProgressUpdateTimer[MAX_PLAYERS];
 
// Manual respawn timers per pizza bike
new playerLastPizzaBikeIndex[MAX_PLAYERS];
 
// Pizza Bike Spawn Positions
new const Float:pizzaBikeSpawns[][4] = {
    {2097.6731, -1801.2670, 12.9815, 90.4707},
    {2097.6616, -1799.5685, 12.9848, 92.0872},
    {2097.6357, -1797.6417, 12.9888, 90.3903},
    {2097.6160, -1795.8434, 12.9879, 89.3647},
    {2097.6296, -1794.2328, 12.9877, 88.4808},
    {2097.6201, -1792.5829, 12.9876, 92.0972},
    {2094.5076, -1801.3954, 12.9824, 91.1990},
    {2094.3843, -1799.6290, 12.9828, 89.7863},
    {2094.4739, -1797.5016, 12.9795, 89.5225},
    {2094.4272, -1795.7026, 12.9835, 91.1763},
    {2094.5063, -1794.0986, 12.9848, 91.1687},
    {2094.5486, -1792.3732, 12.9880, 90.9803}       
};
 
#define MAX_PIZZA_BIKES sizeof(pizzaBikeSpawns)
new pizzaBikeRespawnTimer[MAX_PIZZA_BIKES];

forward bool:IsHouseOnLand(houseid);
 
// =============================================================================
// INIT ONNNN GAMEMODE HGJJHAGHJGA
// =============================================================================
 
hook OnGameModeInit()
{
    new g_Object[38];
    new g_Actor[2];
    g_Object[0] = CreateDynamicObject(19362, 2099.6450, -1820.6942, 15.6976, 0.0000, 90.0000, 0.0000); //wall010
    g_Object[1] = CreateDynamicObject(19409, 2099.2653, -1820.6978, 14.0186, 0.0000, 0.0000, 0.0000); //wall057
    g_Object[2] = CreateDynamicObject(957, 2098.5620, -1820.7098, 15.5725, 0.0000, 0.0000, 0.0000); //CJ_LIGHT_FIT_EXT
    g_Object[3] = CreateDynamicObject(19363, 2100.7944, -1822.2114, 14.0186, 0.0000, 0.0000, 90.0000); //wall011
    g_Object[4] = CreateDynamicObject(19363, 2104.0024, -1822.2114, 14.0186, 0.0000, 0.0000, 90.0000); //wall011
    g_Object[5] = CreateDynamicObject(19363, 2100.7844, -1819.1702, 14.0186, 0.0000, 0.0000, 90.0000); //wall011
    g_Object[6] = CreateDynamicObject(19362, 2103.1362, -1820.6942, 15.6976, 0.0000, 90.0000, 0.0000); //wall010
    g_Object[7] = CreateDynamicObject(957, 2098.5620, -1821.7005, 15.5725, 0.0000, 0.0000, 0.0000); //CJ_LIGHT_FIT_EXT
    g_Object[8] = CreateDynamicObject(957, 2098.5620, -1819.7513, 15.5725, 0.0000, 0.0000, 0.0000); //CJ_LIGHT_FIT_EXT
    g_Object[9] = CreateDynamicObject(19363, 2105.4924, -1820.6699, 14.0186, 0.0000, 0.0000, 0.0000); //wall011
    g_Object[10] = CreateDynamicObject(19370, 2101.0419, -1820.6945, 12.4655, 0.0000, 90.0000, 0.0000); //wall018
    g_Object[11] = CreateDynamicObject(1523, 2105.3295, -1819.8625, 12.5205, 0.0000, 0.0000, 270.0000); //Gen_doorEXT10
    g_Object[12] = CreateDynamicObject(2646, 2099.1616, -1821.8591, 14.3233, 0.0000, 0.0000, 270.0000); //CJ_PIZZA_POSTER2
    g_Object[13] = CreateDynamicObject(1732, 2105.8256, -1820.4373, 14.3846, 0.0000, 0.0000, 0.0000); //CJ_Juke_Box
    g_Object[14] = CreateDynamicObject(2626, 2099.5678, -1820.6752, 12.9475, 0.0000, 0.0000, 270.0000); //CJ_URB_COUNTER
    g_Object[15] = CreateDynamicObject(19370, 2104.5336, -1820.6945, 12.4655, 0.0000, 90.0000, 0.0000); //wall018
    g_Object[16] = CreateDynamicObject(19363, 2103.9951, -1819.1702, 14.0186, 0.0000, 0.0000, 90.0000); //wall011
    g_Object[17] = CreateDynamicObject(19571, 2099.4538, -1820.9798, 13.5030, 90.0000, 0.0000, -176.5000); //PizzaBox1
    g_Object[18] = CreateDynamicObject(2426, 2101.8044, -1821.9223, 13.4869, 0.0000, 0.0000, 180.0000); //CJ_FF_PIZZA_OVEN
    g_Object[19] = CreateDynamicObject(19374, 2099.2824, -1820.6771, 13.9835, 0.0000, 0.0000, 0.0000); //wall022
    g_Object[20] = CreateDynamicObject(1732, 2105.8256, -1820.9178, 14.3846, 0.0000, 0.0000, 0.0000); //CJ_Juke_Box
    g_Object[21] = CreateDynamicObject(19571, 2099.4294, -1820.9803, 13.5530, 90.0000, 0.0000, -178.7000); //PizzaBox1
    g_Object[22] = CreateDynamicObject(19571, 2099.4428, -1820.9802, 13.6030, 90.0000, 0.0000, -177.2000); //PizzaBox1
    g_Object[23] = CreateDynamicObject(19362, 2106.6286, -1820.6942, 15.6976, 0.0000, 90.0000, 0.0000); //wall010
    g_Object[24] = CreateDynamicObject(2417, 2103.5520, -1821.7353, 12.5245, 0.0000, 0.0000, 180.0000); //CJ_FF_COOKER
    g_Object[25] = CreateDynamicObject(19580, 2101.8208, -1821.8669, 13.5145, 0.0000, 0.0000, 0.0000); //Pizza1
    g_Object[26] = CreateDynamicObject(2419, 2102.5722, -1821.6092, 12.5381, 0.0000, 0.0000, 180.0000); //CJ_FF_WORKTOP_2
    g_Object[27] = CreateDynamicObject(1432, 2103.8706, -1817.4475, 12.6529, 0.0000, 0.0000, 0.0000); //DYN_TABLE_2
    g_Object[28] = CreateDynamicObject(19580, 2101.7915, -1821.8540, 13.6445, 0.0000, 0.0000, 82.6999); //Pizza1
    g_Object[29] = CreateDynamicObject(19580, 2102.6169, -1821.3817, 13.4930, 0.0000, 0.0000, 37.1999); //Pizza1
    g_Object[30] = CreateDynamicObject(19571, 2102.0131, -1821.5781, 13.8851, 90.0000, 0.0000, 0.0000); //PizzaBox1
    g_Object[31] = CreateDynamicObject(19571, 2101.5927, -1821.5781, 13.8851, 90.0000, 0.0000, -1.6000); //PizzaBox1
    g_Object[32] = CreateDynamicObject(19571, 2102.0131, -1821.5781, 13.9351, 90.0000, 0.0000, 0.5999); //PizzaBox1
    g_Object[33] = CreateDynamicObject(19571, 2101.5927, -1821.5838, 13.9351, 90.0000, -4.2999, 1.1000); //PizzaBox1
    g_Object[34] = CreateDynamicObject(1408, 2099.8610, -1816.3007, 13.1060, 0.0000, 0.0000, 270.0000); //DYN_F_WOOD_2
    g_Object[35] = CreateDynamicObject(1432, 2101.3884, -1815.1960, 12.6529, 0.0000, 0.0000, -63.8999); //DYN_TABLE_2
    g_Object[36] = CreateDynamicObject(2740, 2103.6577, -1820.7038, 15.4551, 0.0000, 0.0000, 0.0000); //cj_bs_light
    g_Object[37] = CreateDynamicObject(2740, 2101.2453, -1820.7038, 15.4551, 0.0000, 0.0000, 0.0000); //cj_bs_light
    g_Actor[0] = CreateDynamicActor(155, 2102.6730, -1820.8458, 13.5546, 177.5997); //Well Stacked Pizza W
    ApplyDynamicActorAnimation(g_Actor[0], "BD_FIRE", "WASH_UP", 4.0999, 1, 0, 0, 0, 0);
    g_Actor[1] = CreateDynamicActor(155, 2100.4230, -1820.6529, 13.5546, 89.2000); //Well Stacked Pizza W
 
    for (new i = 0; i < MAX_PIZZA_BIKES; i++)
    {
        pizzaVehicles[i] = AddStaticVehicleEx(448, pizzaBikeSpawns[i][0], pizzaBikeSpawns[i][1], pizzaBikeSpawns[i][2], pizzaBikeSpawns[i][3], 6, 12, 300);
        pizzaBikeRespawnTimer[i] = 0;
    }
 
 	CreateDynamic3DTextLabel("Pizza Delivery\nUse `{FFFFFF}/getpizza{FFFF00}` to begin delivery\nIf you ran out of pizzas use `{FFFFFF}/restock{FFFF00}` to get yourself some more.", COLOR_YELLOW, 2098.6670, -1820.6797, 13.3828, 10.0, .testlos = 1);
	CreateDynamicPickup(1239, 1, 2098.6670, -1820.6797, 13.3828);
 
    for (new p = 0; p < MAX_PLAYERS; p++)
    {
        playerDeliveryActor[p] = INVALID_ACTOR_ID;
        playerOnPizzaRoute[p] = false;
        playerPizzaCount[p] = 0;
        playerPizzaCheckpoint[p] = 0;
        playerCarryingPizza[p] = false;
        playerLastPizzaBikeIndex[p] = -1;
        playerLastPizzaDelivery[p] = 0;
    }
 
    return 1;
}
 
// -----------------------------------------------------------------------------
// Helpers
// -----------------------------------------------------------------------------
 
stock GetPizzaBikeIndex(vehicleid)
{
    for (new i = 0; i < MAX_PIZZA_BIKES; i++)
    {
        if (pizzaVehicles[i] == vehicleid) return i;
    }
    return -1;
}
 
stock bool:IsPlayerInPizzaBike(playerid)
{
    if (!IsPlayerInAnyVehicle(playerid)) return false;
    return (GetPizzaBikeIndex(GetPlayerVehicleID(playerid)) != -1);
}
 
forward pizzaVehicleRespawn(bikeIndex);
public pizzaVehicleRespawn(bikeIndex)
{
    if (bikeIndex < 0 || bikeIndex >= MAX_PIZZA_BIKES) return 1;
 
    // Respawn the vehicle
    SetVehicleToRespawn(pizzaVehicles[bikeIndex]);
 
    // Cancel any player's route from the bike, if there's even one.. xd
    foreach (new p : Player)
    {
        if (!playerOnPizzaRoute[p]) continue;
        if (!IsPlayerInAnyVehicle(p)) continue;
        if (GetPizzaBikeIndex(GetPlayerVehicleID(p)) != bikeIndex) continue;
 
        DisablePlayerCheckpoint(p);
        PlayerInfo[p][pCP] = CHECKPOINT_NONE;
        DestroyDeliveryActor(p);
        MakePlayerDropPizza(p);
        DestroyPizzaInfoTextdraw(p);
 
        playerOnPizzaRoute[p] = false;
        playerPizzaCount[p] = 0;
        playerPizzaCheckpoint[p] = 0;
 
        SendClientMessage(p, COLOR_GREY, "Your pizza bike has respawned. The delivery route was canceled.");
    }
 
    pizzaBikeRespawnTimer[bikeIndex] = 0;
    return 1;
}
 
 
// -----------------------------------------------------------------------------
// Textdraw Functions ( meopw )
// -----------------------------------------------------------------------------
 
stock ShowPizzaInfoTextdraw(playerid, const text[])
{
    // why...
    new tmp[144];
    format(tmp, sizeof(tmp), "%s", text);
    PlayerTextDrawSetString(playerid, PizzaInfoTD[playerid], tmp);
    PlayerTextDrawShow(playerid, PizzaInfoTD[playerid]);
    // Set timer to hide after 5 seconds
    KillTimer(PizzaInfoTimer[playerid]);
    PizzaInfoTimer[playerid] = SetTimerEx("HidePizzaInfoTextdraw", 5000, false, "i", playerid);
}
 
forward HidePizzaInfoTextdraw(playerid);
public HidePizzaInfoTextdraw(playerid)
{
    if(PizzaInfoTD[playerid] != PlayerText:INVALID_TEXT_DRAW)
    {
        PlayerTextDrawHide(playerid, PizzaInfoTD[playerid]);
    }
}
 
forward UpdatePizzaProgressTimer(playerid);
public UpdatePizzaProgressTimer(playerid)
{
    if(playerOnPizzaRoute[playerid])
    {
        UpdatePizzaProgressTextdraws(playerid);
    }
    else
    {
        KillTimer(pizzaProgressUpdateTimer[playerid]);
        pizzaProgressUpdateTimer[playerid] = 0;
    }
}
 
stock DestroyPizzaInfoTextdraw(playerid)
{
    KillTimer(PizzaInfoTimer[playerid]);
    if(PizzaInfoTD[playerid] != PlayerText:INVALID_TEXT_DRAW)
    {
        PlayerTextDrawDestroy(playerid, PizzaInfoTD[playerid]);
        PizzaInfoTD[playerid] = PlayerText:INVALID_TEXT_DRAW;
    }
}
 
stock CreatePizzaProgressTextdraws(playerid)
{
    // Background box
    PizzaProgressTD[playerid][0] = CreatePlayerTextDraw(playerid, 552.000000, 212.000000, "_");
    PlayerTextDrawFont(playerid, PizzaProgressTD[playerid][0], 1);
    PlayerTextDrawLetterSize(playerid, PizzaProgressTD[playerid][0], 0.766666, 6.950001);
    PlayerTextDrawTextSize(playerid, PizzaProgressTD[playerid][0], 272.000000, 90.000000);
    PlayerTextDrawSetOutline(playerid, PizzaProgressTD[playerid][0], 1);
    PlayerTextDrawSetShadow(playerid, PizzaProgressTD[playerid][0], 0);
    PlayerTextDrawAlignment(playerid, PizzaProgressTD[playerid][0], 2);
    PlayerTextDrawColor(playerid, PizzaProgressTD[playerid][0], -1);
    PlayerTextDrawBackgroundColor(playerid, PizzaProgressTD[playerid][0], 255);
    PlayerTextDrawBoxColor(playerid, PizzaProgressTD[playerid][0], 135);
    PlayerTextDrawUseBox(playerid, PizzaProgressTD[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, PizzaProgressTD[playerid][0], 1);
    PlayerTextDrawSetSelectable(playerid, PizzaProgressTD[playerid][0], 0);
 
    // Title
    PizzaProgressTD[playerid][1] = CreatePlayerTextDraw(playerid, 503.000000, 201.000000, "Pizza Boy");
    PlayerTextDrawFont(playerid, PizzaProgressTD[playerid][1], 0);
    PlayerTextDrawLetterSize(playerid, PizzaProgressTD[playerid][1], 0.600000, 2.000000);
    PlayerTextDrawTextSize(playerid, PizzaProgressTD[playerid][1], 635.000000, 17.000000);
    PlayerTextDrawSetOutline(playerid, PizzaProgressTD[playerid][1], 1);
    PlayerTextDrawSetShadow(playerid, PizzaProgressTD[playerid][1], 0);
    PlayerTextDrawAlignment(playerid, PizzaProgressTD[playerid][1], 1);
    PlayerTextDrawColor(playerid, PizzaProgressTD[playerid][1], -2016478465);
    PlayerTextDrawBackgroundColor(playerid, PizzaProgressTD[playerid][1], 255);
    PlayerTextDrawBoxColor(playerid, PizzaProgressTD[playerid][1], 50);
    PlayerTextDrawUseBox(playerid, PizzaProgressTD[playerid][1], 0);
    PlayerTextDrawSetProportional(playerid, PizzaProgressTD[playerid][1], 1);
    PlayerTextDrawSetSelectable(playerid, PizzaProgressTD[playerid][1], 0);
 
    // Total Pizzas
    PizzaProgressTD[playerid][2] = CreatePlayerTextDraw(playerid, 507.000000, 221.000000, "Total Pizzas: ~r~5~w~/~y~5~w~");
    PlayerTextDrawFont(playerid, PizzaProgressTD[playerid][2], 1);
    PlayerTextDrawLetterSize(playerid, PizzaProgressTD[playerid][2], 0.225000, 0.900000);
    PlayerTextDrawTextSize(playerid, PizzaProgressTD[playerid][2], 630.000000, -178.000000);
    PlayerTextDrawSetOutline(playerid, PizzaProgressTD[playerid][2], 1);
    PlayerTextDrawSetShadow(playerid, PizzaProgressTD[playerid][2], 0);
    PlayerTextDrawAlignment(playerid, PizzaProgressTD[playerid][2], 1);
    PlayerTextDrawColor(playerid, PizzaProgressTD[playerid][2], -1);
    PlayerTextDrawBackgroundColor(playerid, PizzaProgressTD[playerid][2], 255);
    PlayerTextDrawBoxColor(playerid, PizzaProgressTD[playerid][2], 50);
    PlayerTextDrawUseBox(playerid, PizzaProgressTD[playerid][2], 0);
    PlayerTextDrawSetProportional(playerid, PizzaProgressTD[playerid][2], 1);
    PlayerTextDrawSetSelectable(playerid, PizzaProgressTD[playerid][2], 0);
 
    // Earnings
    PizzaProgressTD[playerid][3] = CreatePlayerTextDraw(playerid, 507.000000, 232.000000, "Earnings: ~g~$0~w~");
    PlayerTextDrawFont(playerid, PizzaProgressTD[playerid][3], 1);
    PlayerTextDrawLetterSize(playerid, PizzaProgressTD[playerid][3], 0.225000, 0.900000);
    PlayerTextDrawTextSize(playerid, PizzaProgressTD[playerid][3], 630.000000, -178.000000);
    PlayerTextDrawSetOutline(playerid, PizzaProgressTD[playerid][3], 1);
    PlayerTextDrawSetShadow(playerid, PizzaProgressTD[playerid][3], 0);
    PlayerTextDrawAlignment(playerid, PizzaProgressTD[playerid][3], 1);
    PlayerTextDrawColor(playerid, PizzaProgressTD[playerid][3], -1);
    PlayerTextDrawBackgroundColor(playerid, PizzaProgressTD[playerid][3], 255);
    PlayerTextDrawBoxColor(playerid, PizzaProgressTD[playerid][3], 50);
    PlayerTextDrawUseBox(playerid, PizzaProgressTD[playerid][3], 0);
    PlayerTextDrawSetProportional(playerid, PizzaProgressTD[playerid][3], 1);
    PlayerTextDrawSetSelectable(playerid, PizzaProgressTD[playerid][3], 0);
 
    // Tips
    PizzaProgressTD[playerid][4] = CreatePlayerTextDraw(playerid, 507.000000, 244.000000, "Tips: ~g~$0");
    PlayerTextDrawFont(playerid, PizzaProgressTD[playerid][4], 1);
    PlayerTextDrawLetterSize(playerid, PizzaProgressTD[playerid][4], 0.225000, 0.900000);
    PlayerTextDrawTextSize(playerid, PizzaProgressTD[playerid][4], 630.000000, -178.000000);
    PlayerTextDrawSetOutline(playerid, PizzaProgressTD[playerid][4], 1);
    PlayerTextDrawSetShadow(playerid, PizzaProgressTD[playerid][4], 0);
    PlayerTextDrawAlignment(playerid, PizzaProgressTD[playerid][4], 1);
    PlayerTextDrawColor(playerid, PizzaProgressTD[playerid][4], -1);
    PlayerTextDrawBackgroundColor(playerid, PizzaProgressTD[playerid][4], 255);
    PlayerTextDrawBoxColor(playerid, PizzaProgressTD[playerid][4], 50);
    PlayerTextDrawUseBox(playerid, PizzaProgressTD[playerid][4], 0);
    PlayerTextDrawSetProportional(playerid, PizzaProgressTD[playerid][4], 1);
    PlayerTextDrawSetSelectable(playerid, PizzaProgressTD[playerid][4], 0);
 
    // Total Earnings
    PizzaProgressTD[playerid][5] = CreatePlayerTextDraw(playerid, 507.000000, 255.000000, "Total Earnings: ~g~$0~w~");
    PlayerTextDrawFont(playerid, PizzaProgressTD[playerid][5], 1);
    PlayerTextDrawLetterSize(playerid, PizzaProgressTD[playerid][5], 0.225000, 0.900000);
    PlayerTextDrawTextSize(playerid, PizzaProgressTD[playerid][5], 630.000000, -178.000000);
    PlayerTextDrawSetOutline(playerid, PizzaProgressTD[playerid][5], 1);
    PlayerTextDrawSetShadow(playerid, PizzaProgressTD[playerid][5], 0);
    PlayerTextDrawAlignment(playerid, PizzaProgressTD[playerid][5], 1);
    PlayerTextDrawColor(playerid, PizzaProgressTD[playerid][5], -1);
    PlayerTextDrawBackgroundColor(playerid, PizzaProgressTD[playerid][5], 255);
    PlayerTextDrawBoxColor(playerid, PizzaProgressTD[playerid][5], 50);
    PlayerTextDrawUseBox(playerid, PizzaProgressTD[playerid][5], 0);
    PlayerTextDrawSetProportional(playerid, PizzaProgressTD[playerid][5], 1);
    PlayerTextDrawSetSelectable(playerid, PizzaProgressTD[playerid][5], 0);
 
    // Tip Time
    PizzaProgressTD[playerid][6] = CreatePlayerTextDraw(playerid, 507.000000, 265.000000, "Tip Time: ~g~00:00~w~");
    PlayerTextDrawFont(playerid, PizzaProgressTD[playerid][6], 1);
    PlayerTextDrawLetterSize(playerid, PizzaProgressTD[playerid][6], 0.225000, 0.900000);
    PlayerTextDrawTextSize(playerid, PizzaProgressTD[playerid][6], 630.000000, -178.000000);
    PlayerTextDrawSetOutline(playerid, PizzaProgressTD[playerid][6], 1);
    PlayerTextDrawSetShadow(playerid, PizzaProgressTD[playerid][6], 0);
    PlayerTextDrawAlignment(playerid, PizzaProgressTD[playerid][6], 1);
    PlayerTextDrawColor(playerid, PizzaProgressTD[playerid][6], -1);
    PlayerTextDrawBackgroundColor(playerid, PizzaProgressTD[playerid][6], 255);
    PlayerTextDrawBoxColor(playerid, PizzaProgressTD[playerid][6], 50);
    PlayerTextDrawUseBox(playerid, PizzaProgressTD[playerid][6], 0);
    PlayerTextDrawSetProportional(playerid, PizzaProgressTD[playerid][6], 1);
    PlayerTextDrawSetSelectable(playerid, PizzaProgressTD[playerid][6], 0);
}
 
stock ShowPizzaProgressTextdraws(playerid)
{
    for(new i = 0; i < 7; i++)
    {
        PlayerTextDrawShow(playerid, PizzaProgressTD[playerid][i]);
    }
}
 
stock HidePizzaProgressTextdraws(playerid)
{
    for(new i = 0; i < 7; i++)
    {
        PlayerTextDrawHide(playerid, PizzaProgressTD[playerid][i]);
    }
}
 
stock DestroyPizzaProgressTextdraws(playerid)
{
    for(new i = 0; i < 7; i++)
    {
        if(PizzaProgressTD[playerid][i] != PlayerText:INVALID_TEXT_DRAW)
        {
            PlayerTextDrawDestroy(playerid, PizzaProgressTD[playerid][i]);
            PizzaProgressTD[playerid][i] = PlayerText:INVALID_TEXT_DRAW;
        }
    }
}
 
stock UpdatePizzaProgressTextdraws(playerid)
{
    new str[64];
 
    // Update Total Pizzas (remaining/total)
    new delivered = playerPizzaCheckpoint[playerid];
    new remaining = PIZZAS_PER_BIKE - delivered;
    format(str, sizeof(str), "Total Pizzas: ~r~%d~w~/~y~%d~w~", remaining, PIZZAS_PER_BIKE);
    PlayerTextDrawSetString(playerid, PizzaProgressTD[playerid][2], str);
 
    // Update Earnings
    format(str, sizeof(str), "Earnings: ~g~$%d~w~", playerTotalEarnings[playerid]);
    PlayerTextDrawSetString(playerid, PizzaProgressTD[playerid][3], str);
 
    // Update Tips
    format(str, sizeof(str), "Tips: ~g~$%d", playerTotalTips[playerid]);
    PlayerTextDrawSetString(playerid, PizzaProgressTD[playerid][4], str);
 
    // Update Total Earnings
    new total = playerTotalEarnings[playerid] + playerTotalTips[playerid];
    format(str, sizeof(str), "Total Earnings: ~g~$%d~w~", total);
    PlayerTextDrawSetString(playerid, PizzaProgressTD[playerid][5], str);
 
    // Update Tip Time
    new elapsed = gettime() - playerDeliveryStartTime[playerid];
    new minutes = elapsed / 60;
    new seconds = elapsed % 60;
 
    new hid = playerCurrentDeliveryHouse[playerid];
    new Float:px, Float:py, Float:pz;
    GetPlayerPos(playerid, px, py, pz);
    new Float:distance = GetDistanceBetweenPoints(px, py, pz, HouseInfo[hid][hPosX], HouseInfo[hid][hPosY], HouseInfo[hid][hPosZ]);
    new baseTime = 25 + floatround(distance / 100.0 * 4.0);
 
    new color[16];
    if(elapsed <= baseTime) format(color, sizeof(color), "~g~");
    else if(elapsed <= baseTime + 30) format(color, sizeof(color), "~y~");
    else format(color, sizeof(color), "~r~");
 
    format(str, sizeof(str), "Tip Time: %s%02d:%02d~w~", color, minutes, seconds);
    PlayerTextDrawSetString(playerid, PizzaProgressTD[playerid][6], str);
}
 
// -----------------------------------------------------------------------------
// Animations / Carry pizza meow
// -----------------------------------------------------------------------------
 
bool:IsPlayerCarryingPizza(playerid)
{
    return playerCarryingPizza[playerid];
}
 
MakePlayerCarryPizza(playerid)
{
    if (playerCarryingPizza[playerid]) return 0;
    playerCarryingPizza[playerid] = true;
    ApplyAnimation(playerid, "CARRY", "liftup", 4.1, false, true, true, false, 0, true);
    SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
    SetPlayerAttachedObject(playerid, PIZZA_INDEX, PIZZA_BOX_OBJECT, 1, 0.002953, 0.469660, -0.009797, 269.851104, 88.443557, 0.0, 0.804894, 1.0, 0.822361);
    SendClientMessage(playerid, COLOR_LIGHTBLUE, "You picked up a pizza box. Deliver it to the house!");
    return 1;
}
 
MakePlayerDropPizza(playerid)
{
    if (!playerCarryingPizza[playerid]) return 0;
    playerCarryingPizza[playerid] = false;
    SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
    ApplyAnimation(playerid, "CARRY", "putdwn", 4.1, false, true, true, false, 0, true);
    if (IsPlayerAttachedObjectSlotUsed(playerid, PIZZA_INDEX))
    {
        RemovePlayerAttachedObject(playerid, PIZZA_INDEX);
    }
    return 1;
}
 
// -----------------------------------------------------------------------------
// House functions
// -----------------------------------------------------------------------------
 
GetAvailablePizzaHousesCount()
{
    new count = 0;
    for (new i = 0; i < MAX_HOUSES; i++)
    {
        if (!HouseInfo[i][hExists]) continue;
        // Idlewood/Ganton loose bounds (LS south-east) — widen so we don't fail route generation
        if (HouseInfo[i][hOutsideInt] == 0 && HouseInfo[i][hOutsideVW] == 0 && HouseInfo[i][hPosZ] > 0.0
            && HouseInfo[i][hPosX] > 400.0 && HouseInfo[i][hPosX] < 3000.0
            && HouseInfo[i][hPosY] > -3000.0 && HouseInfo[i][hPosY] < 400.0
            && !IsHouseOnLand(i))
        {
            count++;
        }
    }
    return count;
}
 
GetFirstPizzaHouse()
{
    new availableHouses[MAX_HOUSES], houseCount = 0;
    new Float:px = 2104.25, Float:py = -1806.37, Float:pz = 13.55; // WSP base location to avoid dependency on jobLocations
 
    for (new i = 0; i < MAX_HOUSES; i++)
    {
        if (!HouseInfo[i][hExists]) continue;
        if (!(HouseInfo[i][hOutsideInt] == 0 && HouseInfo[i][hOutsideVW] == 0 && HouseInfo[i][hPosZ] > 0.0
              && HouseInfo[i][hPosX] > 400.0 && HouseInfo[i][hPosX] < 3000.0
              && HouseInfo[i][hPosY] > -3000.0 && HouseInfo[i][hPosY] < 400.0 && !IsHouseOnLand(i))) continue;
        new Float:distance = GetDistanceBetweenPoints(px, py, pz, HouseInfo[i][hPosX], HouseInfo[i][hPosY], HouseInfo[i][hPosZ]);
        if (distance <= FIRST_DELIVERY_MAX_DISTANCE)
        {
            availableHouses[houseCount++] = i;
        }
    }
    return (houseCount > 0) ? availableHouses[random(houseCount)] : -1;
}
 
GetNextPizzaHouse(previousHouseIndex)
{
    if (previousHouseIndex < 0 || previousHouseIndex >= MAX_HOUSES || !HouseInfo[previousHouseIndex][hExists]) return -1;
    new availableHouses[MAX_HOUSES], houseCount = 0;
    for (new i = 0; i < MAX_HOUSES; i++)
    {
        if (i == previousHouseIndex || !HouseInfo[i][hExists]) continue;
        if (!(HouseInfo[i][hOutsideInt] == 0 && HouseInfo[i][hOutsideVW] == 0 && HouseInfo[i][hPosZ] > 0.0
              && HouseInfo[i][hPosX] > 400.0 && HouseInfo[i][hPosX] < 3000.0
              && HouseInfo[i][hPosY] > -3000.0 && HouseInfo[i][hPosY] < 400.0 && !IsHouseOnLand(i))) continue;
        new Float:distance = GetDistanceBetweenPoints(HouseInfo[previousHouseIndex][hPosX], HouseInfo[previousHouseIndex][hPosY], HouseInfo[previousHouseIndex][hPosZ], HouseInfo[i][hPosX], HouseInfo[i][hPosY], HouseInfo[i][hPosZ]);
        if (distance >= MIN_DELIVERY_DISTANCE && distance <= MAX_DELIVERY_DISTANCE)
        {
            availableHouses[houseCount++] = i;
        }
    }
    return (houseCount > 0) ? availableHouses[random(houseCount)] : -1;
}
 
// -----------------------------------------------------------------------------
// Actor funcs
// -----------------------------------------------------------------------------
 
CreateDeliveryActor(playerid, houseIndex)
{
    if (houseIndex < 0 || houseIndex >= MAX_HOUSES || !HouseInfo[houseIndex][hExists]) return 0;
    new Float:houseX = HouseInfo[houseIndex][hPosX];
    new Float:houseY = HouseInfo[houseIndex][hPosY];
    new Float:houseZ = HouseInfo[houseIndex][hPosZ];
    new Float:houseA = HouseInfo[houseIndex][hPosA];
 
    new Float:actorX = houseX + (0.5 * floatsin(-houseA, degrees));
    new Float:actorY = houseY + (0.5 * floatcos(-houseA, degrees));
    new Float:actorZ = houseZ;
 
    new skinID = random(311) + 1;
    if (skinID == 0) skinID = 1;
 
    if (playerDeliveryActor[playerid] != INVALID_ACTOR_ID)
    {
        DestroyActor(playerDeliveryActor[playerid]);
    }
    playerDeliveryActor[playerid] = CreateActor(skinID, actorX, actorY, actorZ, houseA);
    return 1;
}
 
DestroyDeliveryActor(playerid)
{
    if (playerDeliveryActor[playerid] != INVALID_ACTOR_ID)
    {
        DestroyActor(playerDeliveryActor[playerid]);
        playerDeliveryActor[playerid] = INVALID_ACTOR_ID;
    }
}
 
// -----------------------------------------------------------------------------
// Tip calculation
// -----------------------------------------------------------------------------
 
CalculateTip(deliveryTime, Float:distance)
{
    // The way I wanted to handle it is like this:
    // You have a 25 seconds basetimne, and every 100 distance you get 4 more seconds
    // so you're actually able to get an tip for houses which are way further..
    // You may wanna look over this though, maybe you don't want it that way but hell yeah we fire
    // There's two different types of tip, if you're fast enough 186 - 201 (as said u can just change it meow)
    // and if not enough then just around 66 - 88
    // UPDATE: Adjusted to 20% original values
    new baseTime = 25 + floatround(distance / 100.0 * 4.0);
    if (deliveryTime <= baseTime) return 38 + random(12);
    else if (deliveryTime <= baseTime + 30) return 15 + random(5);
    return 0;
}
 
// -----------------------------------------------------------------------------
// Routesss / Delivery
// -----------------------------------------------------------------------------
 
StartPizzaDelivery(playerid)
{
    if (!PlayerHasJob(playerid, JOB_PIZZAMAN))
        return SendClientMessage(playerid, COLOR_GREY, "You are not a Pizzaman."), 0;
 
    if (!IsPlayerInPizzaBike(playerid))
        return SendClientMessage(playerid, COLOR_GREY, "You must be in a pizza bike."), 0;
 
    if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
        return SendClientMessage(playerid, COLOR_GREY, "You must be the driver of the pizza bike."), 0;
 
    if (!IsPlayerInRangeOfPoint(playerid, 6.0, 2098.6670, -1820.6797, 13.3828))
        return SendClientMessage(playerid, COLOR_GREY, "You must be at the pizza stacks stand to start delivery."), 0;
 
    if (playerOnPizzaRoute[playerid])
        return SendClientMessage(playerid, COLOR_GREY, "You are already on a pizza delivery route."), 0;
 
    if (GetAvailablePizzaHousesCount() < PIZZAS_PER_BIKE)
        return SendClientMessage(playerid, COLOR_GREY, "Not enough houses available for delivery. Please try again later."), 0;
 
    playerPizzaCount[playerid] = PIZZAS_PER_BIKE;
    playerPizzaCheckpoint[playerid] = 0;
    playerOnPizzaRoute[playerid] = true;
    playerDeliveryStartTime[playerid] = gettime();
 
    // Reset trackings cause routre is over
    playerTotalEarnings[playerid] = 0;
    playerTotalTips[playerid] = 0;
 
    playerPizzaHouses[playerid][0] = GetFirstPizzaHouse();
    if (playerPizzaHouses[playerid][0] == -1)
        return SendClientMessage(playerid, COLOR_GREY, "No suitable first house found. Try again later."), 0;
 
    for (new i = 1; i < PIZZAS_PER_BIKE; i++)
    {
        playerPizzaHouses[playerid][i] = GetNextPizzaHouse(playerPizzaHouses[playerid][i - 1]);
        if (playerPizzaHouses[playerid][i] == -1)
            return SendClientMessage(playerid, COLOR_GREY, "Could not generate the full route. Try again later."), 0;
    }
 
    // Create delivery actor and set first checkpoint
    playerCurrentDeliveryHouse[playerid] = playerPizzaHouses[playerid][0];
    CreateDeliveryActor(playerid, playerCurrentDeliveryHouse[playerid]);
 
    new Float:ax, Float:ay, Float:az;
    GetActorPos(playerDeliveryActor[playerid], ax, ay, az);
 
    PlayerInfo[playerid][pCP] = CHECKPOINT_PIZZA;
    SetPlayerCheckpoint(playerid, ax, ay, az, 2.0);
 
    ShowPizzaProgressTextdraws(playerid);
    UpdatePizzaProgressTextdraws(playerid);
 
    KillTimer(pizzaProgressUpdateTimer[playerid]);
    pizzaProgressUpdateTimer[playerid] = SetTimerEx("UpdatePizzaProgressTimer", 1000, true, "i", playerid);
 
    SendClientMessage(playerid, COLOR_LIGHTBLUE, "Pizza delivery started! Deliver 5 pizzas to the marked locations. Press N near your bike to carry a pizza.");
    return 1;
}
 
HandlePizzaDelivery(playerid)
{
    if(!playerOnPizzaRoute[playerid])
    {
        return 0;
    }
 
    if(!IsPlayerCarryingPizza(playerid) || !IsPlayerAttachedObjectSlotUsed(playerid, PIZZA_INDEX))
    {
        SendClientMessage(playerid, COLOR_GREY, "Pick up a pizza box from your bike first (press N).");
        return 0;
    }
 
    // AC: Check if delivery is too fast (possible teleport) (stolen from the rp.pwn cause I think u still want this to be in the j*b)
    new currentTime = gettime();
    new timeSinceLastDelivery = currentTime - playerLastPizzaDelivery[playerid];
 
    if (timeSinceLastDelivery < 15 && PlayerInfo[playerid][pAdmin] < 2 && !PlayerInfo[playerid][pKicked])
    {
        PlayerInfo[playerid][pACWarns]++;
 
        if (PlayerInfo[playerid][pACWarns] < MAX_ANTICHEAT_WARNINGS)
        {
            SendAdminMessage(COLOR_YELLOW, "AdmWarning: %s[%i] is possibly teleport pizza delivering (time: %i seconds).", GetPlayerRoleplayName(playerid), playerid, timeSinceLastDelivery);
        }
        else
        {
            SendClientMessageToAllEx(COLOR_LIGHTRED, "AdmCmd: %s was autobanned by %s, reason: Teleport pizza runs", GetPlayerRoleplayName(playerid), SERVER_ANTICHEAT);
            SendAdmCmdLog("AdmCmd: %s (uid: %i) was autobanned by %s, reason: Teleport pizza runs", GetPlayerRoleplayName(playerid), PlayerInfo[playerid][pID], SERVER_ANTICHEAT);
            BanPlayer(playerid, SERVER_ANTICHEAT, "Teleport pizza runs");
            return 1;
        }
    }
 
 	if(gDoubleXP)
	{
		GivePlayerExperience(playerid, 2, "delivering pizzas");
	} 
	else 
	{
		GivePlayerExperience(playerid, 1, "delivering pizzas");
	}

    playerLastPizzaDelivery[playerid] = currentTime;
 
    DestroyDeliveryActor(playerid);
    MakePlayerDropPizza(playerid);
 
    new deliveryTime = gettime() - playerDeliveryStartTime[playerid];
    new Float:px, Float:py, Float:pz;
    GetPlayerPos(playerid, px, py, pz);
 
    new hid = playerCurrentDeliveryHouse[playerid];
    new Float:distance = GetDistanceBetweenPoints(px, py, pz, HouseInfo[hid][hPosX], HouseInfo[hid][hPosY], HouseInfo[hid][hPosZ]);
    new tip = CalculateTip(deliveryTime, distance);
    new baseMoney = 160 + random(50);
 
    AddToPaycheck(playerid, baseMoney);
    if (tip > 0) GivePlayerCash(playerid, tip);
    IncreaseJobSkill(playerid, JOB_PIZZAMAN);
 
 	for(new i = 0; i < MAX_TURFS; i++)
	{
		if(TurfInfo[i][tExists] && TurfInfo[i][tCapturedGang] == PlayerInfo[playerid][pGang] && TurfInfo[i][tType] == 15)
		{
			baseMoney += percent(baseMoney, 20);
			SendClientMessageEx(playerid, COLOR_YELLOW, "SERVER: You received +20%% on your payout for owning the White Collar Crime turf perk.");
			break;
		}
	}

    // Track earnings for textdraw
    playerTotalEarnings[playerid] += baseMoney;
    playerTotalTips[playerid] += tip;
 
    new msg[144];
    if (tip > 0)
        format(msg, sizeof(msg), "Delivery complete! You earned ~g~%s~w~ + ~g~%s~w~ cash tip! Get back on your bike for the next stop.", FormatNumber(baseMoney), FormatNumber(tip));
    else
        format(msg, sizeof(msg), "Delivery complete! You earned ~g~%s~w~. Get back on your bike for the next stop!", FormatNumber(baseMoney));
 
    ShowPizzaInfoTextdraw(playerid, msg);
 
    playerDeliveryStartTime[playerid] = gettime();
 
    if(playerPizzaCheckpoint[playerid] + 1 < PIZZAS_PER_BIKE)
    {
        playerPizzaCheckpoint[playerid]++;
 
        new nextHouseID = playerPizzaHouses[playerid][playerPizzaCheckpoint[playerid]];
        playerCurrentDeliveryHouse[playerid] = nextHouseID;
 
        CreateDeliveryActor(playerid, nextHouseID);
 
        new Float:ax, Float:ay, Float:az;
        GetActorPos(playerDeliveryActor[playerid], ax, ay, az);
 
        PlayerInfo[playerid][pCP] = CHECKPOINT_PIZZA;
        SetPlayerCheckpoint(playerid, ax, ay, az, 2.0);
 
        // Update textdraws for next delivery
        UpdatePizzaProgressTextdraws(playerid);
 
        SendClientMessage(playerid, COLOR_LIGHTBLUE, "Next delivery set! Grab a pizza (N) and head to the checkpoint.");
    }
    else
    {
        // All pizzas delivered -> set checkpoint back to restock point
        PlayerInfo[playerid][pCP] = CHECKPOINT_PIZZA;
        SetPlayerCheckpoint(playerid, 2098.6670, -1820.6797, 13.3828, 3.0);
 
        playerOnPizzaRoute[playerid] = false;
        playerPizzaCheckpoint[playerid] = 0;
 
        // Hide progress textdraws when route is complete cause we will reshow 
        HidePizzaProgressTextdraws(playerid);
        KillTimer(pizzaProgressUpdateTimer[playerid]);
        pizzaProgressUpdateTimer[playerid] = 0;
 
        ShowPizzaInfoTextdraw(playerid, "All pizzas delivered! Return to the checkpoint to ~y~/restock~w~ and get more pizzas.");
    }
    return 1;
}
 
RestockPizzaBike(playerid)
{
    if (!PlayerHasJob(playerid, JOB_PIZZAMAN))
        return SendClientMessage(playerid, COLOR_GREY, "You are not a Pizzaman."), 0;
 
    if (!IsPlayerInPizzaBike(playerid))
        return SendClientMessage(playerid, COLOR_GREY, "You must be in a pizza bike."), 0;
 
    if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
        return SendClientMessage(playerid, COLOR_GREY, "You must be the driver of the pizza bike."), 0;
 
    if (!IsPlayerInRangeOfPoint(playerid, 6.0, 2098.6670, -1820.6797, 13.3828))
        return SendClientMessage(playerid, COLOR_GREY, "You must be at the pizza stacks stand in order to refill your pizza."), 0;
 
    if (playerPizzaCount[playerid] > 0 || playerOnPizzaRoute[playerid])
        return SendClientMessage(playerid, COLOR_GREY, "Finish your current deliveries first before restocking.."), 0;
 
    if (GetAvailablePizzaHousesCount() < PIZZAS_PER_BIKE)
        return SendClientMessage(playerid, COLOR_GREY, "Not enough houses available for delivery. Please try again later."), 0;
 
    // Generate new route
    playerPizzaCount[playerid] = PIZZAS_PER_BIKE;
    playerPizzaCheckpoint[playerid] = 0;
    playerOnPizzaRoute[playerid] = true;
    playerDeliveryStartTime[playerid] = gettime();
 
    // Reset earnings tracking for this route
    playerTotalEarnings[playerid] = 0;
    playerTotalTips[playerid] = 0;
 
    playerPizzaHouses[playerid][0] = GetFirstPizzaHouse();
    if (playerPizzaHouses[playerid][0] == -1)
        return SendClientMessage(playerid, COLOR_GREY, "No houses found nearby the pickup point. Try again later."), 0;
 
    for (new i = 1; i < PIZZAS_PER_BIKE; i++)
    {
        playerPizzaHouses[playerid][i] = GetNextPizzaHouse(playerPizzaHouses[playerid][i - 1]);
        if (playerPizzaHouses[playerid][i] == -1)
            return SendClientMessage(playerid, COLOR_GREY, "Could not find enough houses for the route. Try again later."), 0;
    }
 
    playerCurrentDeliveryHouse[playerid] = playerPizzaHouses[playerid][0];
    CreateDeliveryActor(playerid, playerCurrentDeliveryHouse[playerid]);
    new Float:ax, Float:ay, Float:az;
    GetActorPos(playerDeliveryActor[playerid], ax, ay, az);
 
    PlayerInfo[playerid][pCP] = CHECKPOINT_PIZZA;
    SetPlayerCheckpoint(playerid, ax, ay, az, 2.0);
 
    // Show progress textdraws and update them
    ShowPizzaProgressTextdraws(playerid);
    UpdatePizzaProgressTextdraws(playerid);
 
    // Start repeating timer to update textdraws every second
    KillTimer(pizzaProgressUpdateTimer[playerid]);
    pizzaProgressUpdateTimer[playerid] = SetTimerEx("UpdatePizzaProgressTimer", 1000, true, "i", playerid);
 
    SendClientMessage(playerid, COLOR_LIGHTBLUE, "Pizza bike restocked! Route generated. Grab a pizza (N) and head to the checkpoint.");
    return 1;
}
 
// =============================================================================
// COMMANDS
// =============================================================================
 
CMD:getpizza(playerid, params[])
{
    StartPizzaDelivery(playerid);
    return 1;
}
 
CMD:restock(playerid, params[])
{
    RestockPizzaBike(playerid);
    return 1;
}
 
// =============================================================================
// HOOKS
// =============================================================================
 
hook OnPlayerConnect(playerid)
{
    RemoveBuildingForPlayer(playerid, 1408, 2099.8500, -1813.9100, 13.1015, 0.10); // DYN_F_WOOD_2
    RemoveBuildingForPlayer(playerid, 1408, 2099.8601, -1819.3599, 13.1015, 0.10); // DYN_F_WOOD_2
    RemoveBuildingForPlayer(playerid, 1408, 2102.6000, -1822.0799, 13.1171, 0.10); // DYN_F_WOOD_2
    RemoveBuildingForPlayer(playerid, 1432, 2104.0200, -1812.4200, 12.6718, 0.10); // DYN_TABLE_2
    RemoveBuildingForPlayer(playerid, 1432, 2101.9899, -1814.7099, 12.5703, 0.10); // DYN_TABLE_2
    RemoveBuildingForPlayer(playerid, 1432, 2103.4099, -1817.3000, 12.6718, 0.10); // DYN_TABLE_2
    RemoveBuildingForPlayer(playerid, 1432, 2102.1298, -1819.9499, 12.6718, 0.10); // DYN_TABLE_2 
 
    PreloadPlayerAnims(playerid);
 
    PizzaInfoTD[playerid] = CreatePlayerTextDraw(playerid, 191.000000, 414.000000, "Delivery complete! You earned ~g~$500~w~ + tip ~g~$69~w~. Get back on your bike for the next stop!");
    PlayerTextDrawFont(playerid, PizzaInfoTD[playerid], 1);
    PlayerTextDrawLetterSize(playerid, PizzaInfoTD[playerid], 0.191666, 0.900000);
    PlayerTextDrawTextSize(playerid, PizzaInfoTD[playerid], 560.000000, -168.000000);
    PlayerTextDrawSetOutline(playerid, PizzaInfoTD[playerid], 1);
    PlayerTextDrawSetShadow(playerid, PizzaInfoTD[playerid], 0);
    PlayerTextDrawAlignment(playerid, PizzaInfoTD[playerid], 1);
    PlayerTextDrawColor(playerid, PizzaInfoTD[playerid], -1);
    PlayerTextDrawBackgroundColor(playerid, PizzaInfoTD[playerid], 255);
    PlayerTextDrawBoxColor(playerid, PizzaInfoTD[playerid], 50);
    PlayerTextDrawUseBox(playerid, PizzaInfoTD[playerid], 0);
    PlayerTextDrawSetProportional(playerid, PizzaInfoTD[playerid], 1);
    PlayerTextDrawSetSelectable(playerid, PizzaInfoTD[playerid], 0);
 
    CreatePizzaProgressTextdraws(playerid);
 
    playerEnteringVehicle[playerid] = false;
 
    return 1;
}
 

fpublic RemovePizzaVars(playerid)
{
    if (playerOnPizzaRoute[playerid])
    {
        // Clean up pizza stuf
        DisablePlayerCheckpoint(playerid);
        PlayerInfo[playerid][pCP] = CHECKPOINT_NONE;
        DestroyDeliveryActor(playerid);
        MakePlayerDropPizza(playerid);
        DestroyPizzaInfoTextdraw(playerid);
        DestroyPizzaProgressTextdraws(playerid);
        playerOnPizzaRoute[playerid] = false;
        playerPizzaCount[playerid] = 0;
        playerPizzaCheckpoint[playerid] = 0;
        playerTotalEarnings[playerid] = 0;
        playerTotalTips[playerid] = 0;
    }
}

hook OnPlayerDisconnect(playerid, reason)
{
    RemovePizzaVars(playerid);
    return 1;
}
 
hook OnVehicleDeath(vehicleid, killerid)
{
    new bikeIndex = GetPizzaBikeIndex(vehicleid);
    if (bikeIndex != -1)
    {
        // Reset any player using this bike
        for (new i = 0; i < MAX_PLAYERS; i++)
        {
            if (IsPlayerConnected(i) && IsPlayerInAnyVehicle(i) && GetPlayerVehicleID(i) == vehicleid && playerOnPizzaRoute[i])
            {
                DisablePlayerCheckpoint(i);
                PlayerInfo[i][pCP] = CHECKPOINT_NONE;
                DestroyDeliveryActor(i);
                MakePlayerDropPizza(i);
                DestroyPizzaInfoTextdraw(i);
                playerOnPizzaRoute[i] = false;
                playerPizzaCount[i] = 0;
                playerPizzaCheckpoint[i] = 0;
                SendClientMessage(i, COLOR_LIGHTBLUE, "Your pizza bike was destroyed! Your delivery route has been cancelled.");
            }
        }
    }
    return 1;
}
 
hook OnPlayerStateChange(playerid, newstate, oldstate)
{
    if(oldstate == PLAYER_STATE_ONFOOT && (newstate == PLAYER_STATE_DRIVER || newstate == PLAYER_STATE_PASSENGER))
    {
        if(playerCarryingPizza[playerid])
        {
            MakePlayerDropPizza(playerid);
            SendClientMessage(playerid, COLOR_LIGHTRED, "You dropped the pizza box while entering the vehicle!");
        }
        
        if(newstate == PLAYER_STATE_DRIVER)
        {
            new vehid = GetPlayerVehicleID(playerid);
            new idx = GetPizzaBikeIndex(vehid);
            if(idx != -1 && playerOnPizzaRoute[playerid])
            {
                ShowPizzaInfoTextdraw(playerid, "We got a ~y~customer~w~! Drive to the ~r~checkpoint~w~ for a warm delivery!");
            }

            if(idx != -1 && pizzaBikeRespawnTimer[idx])
            {
                KillTimer(pizzaBikeRespawnTimer[idx]);
                pizzaBikeRespawnTimer[idx] = 0;
            }
            playerLastPizzaBikeIndex[playerid] = idx;
        }
    }
    else if(newstate == PLAYER_STATE_ONFOOT && oldstate == PLAYER_STATE_DRIVER)
    {
        if (playerOnPizzaRoute[playerid])
        {
            ShowPizzaInfoTextdraw(playerid, "You're at the ~r~delivery~w~! Grab a pizza from your bike with '~y~N~w~'.");
        }

        new idx = playerLastPizzaBikeIndex[playerid];
        if(idx != -1 && pizzaBikeRespawnTimer[idx] == 0)
        {
            pizzaBikeRespawnTimer[idx] = SetTimerEx("pizzaVehicleRespawn", 300000, false, "i", idx); // 300s
        }
        else if(idx != -1)
        {
            new msg[96];
            format(msg, sizeof(msg), "[PizzaDebug] Respawn timer already running for bike #%d.", idx);
            SendClientMessage(playerid, COLOR_LIGHTBLUE, msg);
        }
    }
    return 1;
}
 
 
hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if ((newkeys & KEY_NO) && !(oldkeys & KEY_NO))
    {
        if (!playerOnPizzaRoute[playerid]) return 1;

        if (playerCarryingPizza[playerid])
        {
            // Try to put it back on a nearby pizza bike
            new Float:px, Float:py, Float:pz;
            GetPlayerPos(playerid, px, py, pz);
            for (new i = 0; i < MAX_PIZZA_BIKES; i++)
            {
                new Float:vx, Float:vy, Float:vz;
                GetVehiclePos(pizzaVehicles[i], vx, vy, vz);
                if (GetDistanceBetweenPoints(px, py, pz, vx, vy, vz) <= 3.0)
                {
                    playerPizzaCount[playerid]++;
                    MakePlayerDropPizza(playerid);
                    SendClientMessage(playerid, COLOR_LIGHTBLUE, "You put the pizza back on the bike.");
                    return 1;
                }
            }
            SendClientMessage(playerid, COLOR_GREY, "Be near a pizza bike to put the pizza back.");
            return 1;
        }
        else if (playerPizzaCount[playerid] > 0)
        {
            // Try to pick up from a nearby pizza bike
            if (IsPlayerInPizzaBike(playerid))
            return SendClientMessage(playerid, COLOR_GREY, "Exit your bike to pick up a pizza box."), 1;
 
            new Float:px, Float:py, Float:pz;
            GetPlayerPos(playerid, px, py, pz);
            for (new i = 0; i < MAX_PIZZA_BIKES; i++)
            {
                new Float:vx, Float:vy, Float:vz;
                GetVehiclePos(pizzaVehicles[i], vx, vy, vz);
                if (GetDistanceBetweenPoints(px, py, pz, vx, vy, vz) <= 3.0)
                {
                    playerPizzaCount[playerid]--;
                    MakePlayerCarryPizza(playerid);
                    return 1;
                }
            }
            SendClientMessage(playerid, COLOR_GREY, "Be near a pizza bike to pick one up.");
        }
    }
    return 1;
}
 
hook OnPlayerEnterCheckpoint(playerid)
{ 
    if(!playerOnPizzaRoute[playerid])
    {
        if (IsPlayerInRangeOfPoint(playerid, 6.0, 2098.6670, -1820.6797, 13.3828))
        {
            DisablePlayerCheckpoint(playerid);
            PlayerInfo[playerid][pCP] = CHECKPOINT_NONE;
            SendClientMessage(playerid, COLOR_LIGHTBLUE, "You're back at the restock point. Use '/restock' to start a new route!");
            return 1;
        }
        return 1;
    }
    return 1;
}
 
hook OnVehicleSpawn(vehicleid)
{
    new bikeIndex = GetPizzaBikeIndex(vehicleid);
    if (bikeIndex != -1)
    {
        // To be sure no one is on a route meow
        foreach (new p : Player)
        {
            if (!playerOnPizzaRoute[p]) continue;
            if (!IsPlayerInAnyVehicle(p)) continue;
            if (GetPizzaBikeIndex(GetPlayerVehicleID(p)) != bikeIndex) continue;
 
            // Clean UP stuff
            DisablePlayerCheckpoint(p);
            PlayerInfo[p][pCP] = CHECKPOINT_NONE;
            DestroyDeliveryActor(p);
            MakePlayerDropPizza(p);
            DestroyPizzaInfoTextdraw(p);
 
            // Reset state
            playerOnPizzaRoute[p] = false;
            playerPizzaCount[p] = 0;
            playerPizzaCheckpoint[p] = 0;
 
            SendClientMessage(p, COLOR_GREY, "Your pizza bike has respawned. The delivery route was canceled.");
        }
    }
    return 1;
}

stock bool:IsHouseOnLand(houseid)
{
    for (new i = 0; i < MAX_LANDS; i++)
    {
        if (!LandInfo[i][lExists]) continue;
        if (IsPointInLand(i, HouseInfo[houseid][hPosX], HouseInfo[houseid][hPosY]))
            return true;
    }
    return false;
}

