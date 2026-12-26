/*    
      Mapped by Cristian Dodge for Ultimate Roleplay
      Modular mapping file for public works
      Only spawns objects in virtual world & interior 0   
      Developed by Grande, 2026

      TODO: ADD AS A JOB. FOR NOW ALL PLAYERS CAN CLEAR THE DEBRIS. MAY BECOME PERMANENT IF WE LIKE THE INTERACTION AS AN ACTIVITY
*/
#include <YSI_Coding\y_hooks>
#include <YSI_Data\y_iterate>

enum E_TRASH_OBJECTS
{
    TRASH_MODEL,
    Float:TRASH_X,
    Float:TRASH_Y,
    Float:TRASH_Z,
    Float:TRASH_RX,
    Float:TRASH_RY,
    Float:TRASH_RZ,
    Float:TRASH_STREAM
};

new publicWorksRoadTrash1[][E_TRASH_OBJECTS] =
{
    {1308, 2436.0739, -1575.9114, 23.2906, 40.5, -78.0999, -5.4, 250.0},
    {1345, 2423.8435, -1576.2692, 23.6578, 0.0, 4.8, 89.7, 200.0},
    {3594, 2426.9443, -1574.4702, 23.6241, -1.8, -1.3, -21.0, 200.0},
    {12957,2436.4350, -1579.2258, 24.0410, 4.8, 2.9, 165.9, 300.0},
    {18725,2436.7521, -1576.6700, 22.6599, 0.0, 0.0, 0.0, 300.0},

    {1282,2432.7192,-1592.3693,24.8266,0.0,0.0,89.9,220.0},
    {1282,2434.5107,-1592.3721,24.8266,0.0,0.0,91.9,220.0},
    {1282,2429.6440,-1592.5335,24.8266,0.0,0.0,89.3,220.0},
    {1282,2427.6323,-1592.5090,24.8266,0.0,0.0,90.8,220.0},
    {1282,2424.2705,-1592.5549,24.9466,0.0,0.0,90.8,220.0},
    {1282,2438.0122,-1592.3637,24.9466,0.0,0.0,88.0,220.0},
    {1282,2434.4943,-1560.4759,23.4566,0.0,0.0,91.9,220.0},
    {1282,2432.6437,-1560.5367,23.4566,0.0,0.0,89.1,220.0},
    {1282,2429.4538,-1560.4868,23.4566,0.0,0.0,90.7,220.0},
    {1282,2427.3525,-1560.5124,23.4566,0.0,0.0,91.5,220.0},
    {1282,2423.9426,-1560.6011,23.6066,0.0,0.0,90.8,220.0},
    {1282,2437.9147,-1560.4071,23.6066,0.0,0.0,89.0,220.0}
};

hook OnScriptInit()
{
    SetTimer("PublicWorks_CheckRoadTrash1", 600000, true);
    return 1;
}

stock PublicWorks_CheckRoadTrash1() 
{
    if (!publicWorksRoadTrash1_Active && random(100) + 1 <= 30) // 30% chance to spawn every 10 minutes
    {
        PublicWorks_SpawnRoadTrash1();
    }
    return 1;
}

new publicWorksRoadTrash1_Objects[sizeof(publicWorksRoadTrash1)];
new bool:publicWorksRoadTrash1_Cleared[sizeof(publicWorksRoadTrash1)];
new bool:publicWorksRoadTrash1_Active;

stock PublicWorks_SpawnRoadTrash1()
{
    if (publicWorksRoadTrash1_Active)
        return 0;

    publicWorksRoadTrash1_Active = true;

    for (new i = 0; i < sizeof(publicWorksRoadTrash1); i++)
    {
        publicWorksRoadTrash1_Cleared[i] = false;
        publicWorksRoadTrash1_Objects[i] = CreateDynamicObject(publicWorksRoadTrash1[i][TRASH_MODEL], publicWorksRoadTrash1[i][TRASH_X], publicWorksRoadTrash1[i][TRASH_Y], publicWorksRoadTrash1[i][TRASH_Z], publicWorksRoadTrash1[i][TRASH_RX], publicWorksRoadTrash1[i][TRASH_RY], publicWorksRoadTrash1[i][TRASH_RZ], -1, -1, -1, publicWorksRoadTrash1[i][TRASH_STREAM]);
    }

    new random1, random2, reporter[24], newsString[100];
    random1 = random(3) + 1;
    random2 = random(5) + 1;
    switch (random1)
    {
        case 1: format(reporter, sizeof(reporter), "Cliff Jonesy");
        case 2: format(reporter, sizeof(reporter), "Nathan Bui");
        case 3: format(reporter, sizeof(reporter), "Ying Wang Tzu");
    }

    switch(random2)
    {
        case 1: format(newsString, sizeof(newsString), "Steer clear of The Ganton Bridge area! There have been reports of debris on the bridge.");
        case 2: format(newsString, sizeof(newsString), "The Ganton Bridge is currently blocked by debris. Public works is on the way to clear it up!");
        case 3: format(newsString, sizeof(newsString), "The Ganton Bridge is currently unsafe for travel due to debris. Please avoid the area!");
        case 4: format(newsString, sizeof(newsString), "Public works has reported that the Ganton Bridge is currently blocked by debris!");
        case 5: format(newsString, sizeof(newsString), "The Ganton Bridge is currently blocked by debris. Public works is on the way to clear it up!");
    }

    foreach(new i : Player)
    {
        if(!PlayerInfo[i][pToggleNews])
        {
            SendClientMessageEx(i, COLOR_ORANGE, "News Reporter %s: %s", reporter, newsString);
        }
    }
    return 1;
}

stock PublicWorks_ClearNearestTrash(playerid)
{
    if (!IsPlayerInRangeOfPoint(playerid, 20.0, 2431.0703, -1578.1440, 24.1152)) // central point of the trash cluster
        return 0;
    
    for (new i = 0; i < sizeof(publicWorksRoadTrash1); i++)
    {
        if (publicWorksRoadTrash1_Cleared[i])
            continue;

        if (IsPlayerInRangeOfPoint(playerid, 3.0, publicWorksRoadTrash1[i][TRASH_X], publicWorksRoadTrash1[i][TRASH_Y], publicWorksRoadTrash1[i][TRASH_Z]))
        {   
            new animRandom = random(2) + 1;
            if(animRandom == 1) 
            {
                ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 0); 
                SetTimerEx("PublicWorks_StartClearing", 3100, 0, "ii", playerid, i); // 3s anim
            } 
            else 
            {
                ApplyAnimationEx(playerid, "BOMBER", "BOM_Plant", 4.1, 0, 0, 0, 0, 0);
                SetTimerEx("PublicWorks_StartClearing", 2770, 0, "ii", playerid, i); // 2.67s anim
            }
            return 1;
        }
    }

    return SendClientMessage(playerid, COLOR_GREY, "You are not near any debris to clear.");
}

fpublic PublicWorks_StartClearing(playerid, index)
{
    if(!IsPlayerConnected(playerid)) return 0;

    if(publicWorksRoadTrash1[index][TRASH_MODEL] == 18725) {
        DestroyDynamicObject(publicWorksRoadTrash1_Objects[index]);
        DestroyDynamicObject(publicWorksRoadTrash1_Objects[index - 1]);
        publicWorksRoadTrash1_Cleared[index - 1] = true;
    } 
    else if(publicWorksRoadTrash1[index][TRASH_MODEL] == 3594) {
        DestroyDynamicObject(publicWorksRoadTrash1_Objects[index]);
        DestroyDynamicObject(publicWorksRoadTrash1_Objects[index + 1]);
        publicWorksRoadTrash1_Cleared[index + 1] = true;
    } else DestroyDynamicObject(publicWorksRoadTrash1_Objects[index]);

    publicWorksRoadTrash1_Cleared[index] = true;

    GivePlayerCash(playerid, 250);
    GivePlayerNotoriety(playerid, -25, "a public servant");
    GivePlayerExperience(playerid, 2, "clearing debris");
    SendClientMessageEx(playerid, COLOR_GREY, "You cleared some debris.");

    new Float:tmpX, Float:tmpY, Float:tmpZ;
    GetPlayerPos(playerid, tmpX, tmpY, tmpZ);
    SetPlayerPos(playerid, tmpX, tmpY, tmpZ + 0.1); // small nudge to ensure refreshed objects
    

    if (PublicWorks_IsRoadTrash1Cleared())
    {
        new random1, random2, reporter[24], newsString[100];
        random1 = random(3) + 1;
        random2 = random(5) + 1;
        switch (random1)
        {
            case 1: format(reporter, sizeof(reporter), "Cliff Jonesy");
            case 2: format(reporter, sizeof(reporter), "Nathan Bui");
            case 3: format(reporter, sizeof(reporter), "Ying Wang Tzu");
        }

        switch(random2)
        {
            case 1: format(newsString, sizeof(newsString), "The public works department has cleared The Ganton Bridge of debris!");
            case 2: format(newsString, sizeof(newsString), "Thanks to our diligent public servants, the roads are now clear near The Ganton Bridge!");
            case 3: format(newsString, sizeof(newsString), "The Ganton Bridge is looking cleaner than ever thanks to our public works team!");
            case 4: format(newsString, sizeof(newsString), "The public works department has done it again, clearing The Ganton Bridge for safe travel!");
            case 5: format(newsString, sizeof(newsString), "The Ganton Bridge is now safe and clean thanks to our dedicated public works team!");
        }

        foreach(new i : Player)
        {
            if(!PlayerInfo[i][pToggleNews])
            {
                SendClientMessageEx(i, COLOR_ORANGE, "News Reporter %s: %s", reporter, newsString);
            }
        }

        PublicWorks_ResetRoadTrash1();        
        SendClientMessage(playerid, COLOR_GREEN, "All debris cleared! The Ganton Bridge is now safe for travel.");
    }
    return 1;
}

stock PublicWorks_IsRoadTrash1Cleared()
{
    for (new i = 0; i < sizeof(publicWorksRoadTrash1); i++)
    {
        if (!publicWorksRoadTrash1_Cleared[i])
            return 0;
    }
    return 1;
}

stock PublicWorks_ResetRoadTrash1()
{
    if (!publicWorksRoadTrash1_Active)
        return 0;

    for (new i = 0; i < sizeof(publicWorksRoadTrash1); i++)
    {
        if (!publicWorksRoadTrash1_Cleared[i])
        {
            DestroyDynamicObject(publicWorksRoadTrash1_Objects[i]);
        }
    }

    publicWorksRoadTrash1_Active = false;
    return 1;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if ((newkeys & KEY_CROUCH) && !(oldkeys & KEY_CROUCH))
    {
        if((gettime() - PlayerInfo[playerid][pLastPubService]) < 5) return 0; // 5 second cooldown to prevent spam
        PublicWorks_ClearNearestTrash(playerid);
        PlayerInfo[playerid][pLastPubService] = gettime();
    }
    return 1;
}

// ================= TEST COMMANDS ================= //
CMD:spawntrash1(playerid, params[])
{
    PublicWorks_SpawnRoadTrash1();
    return 1;
}

CMD:cleartrash1(playerid, params[]) // temp
{
    PublicWorks_ClearNearestTrash(playerid);
    return 1;
}

/* UNUSED, WAS FOR TESTING THE OBJECTS 
hook OnGameModeInit()
{
    new g_Object[5], g_Barriers[12];

    g_Object[0] = CreateDynamicObject(1308, 2436.0739, -1575.9114, 23.2906, 40.5000, -78.0999, -5.4000, -1, -1, -1, 250.0); //telgrphpole02
    g_Object[1] = CreateDynamicObject(12957, 2436.4350, -1579.2258, 24.0410, 4.7999, 2.9000, 165.9000, -1, -1, -1, 300.0); //sw_pickupwreck01
    g_Object[2] = CreateDynamicObject(1345, 2423.8435, -1576.2692, 23.6578, 0.0000, 4.7999, 89.6999, -1, -1, -1, 200.0); //CJ_Dumpster
    g_Object[3] = CreateDynamicObject(3594, 2426.9443, -1574.4702, 23.6241, -1.7999, -1.2999, -21.0000, -1, -1, -1, 200.0); //la_fuckcar1
    g_Object[4] = CreateDynamicObject(18725, 2436.7521, -1576.6700, 22.6599, 0.0000, 0.0000, 0.0000, -1, -1, -1, 300.0); //smoke30lit

    g_Barriers[0] = CreateDynamicObject(1282, 2432.7192, -1592.3693, 24.8266, 0.0000, 0.0000, 89.8999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[1] = CreateDynamicObject(1282, 2434.5107, -1592.3721, 24.8266, 0.0000, 0.0000, 91.8999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[2] = CreateDynamicObject(1282, 2429.6440, -1592.5335, 24.8266, 0.0000, 0.0000, 89.2999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[3] = CreateDynamicObject(1282, 2427.6323, -1592.5090, 24.8266, 0.0000, 0.0000, 90.7999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[4] = CreateDynamicObject(1282, 2424.2705, -1592.5549, 24.9466, 0.0000, 0.0000, 90.7999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[5] = CreateDynamicObject(1282, 2438.0122, -1592.3637, 24.9466, 0.0000, 0.0000, 87.9999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[6] = CreateDynamicObject(1282, 2434.4943, -1560.4759, 23.4566, 0.0000, 0.0000, 91.8999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[7] = CreateDynamicObject(1282, 2432.6437, -1560.5367, 23.4566, 0.0000, 0.0000, 89.0999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[8] = CreateDynamicObject(1282, 2429.4538, -1560.4868, 23.4566, 0.0000, 0.0000, 90.6999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[9] = CreateDynamicObject(1282, 2427.3525, -1560.5124, 23.4566, 0.0000, 0.0000, 91.4999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[10] = CreateDynamicObject(1282, 2423.9426, -1560.6011, 23.6066, 0.0000, 0.0000, 90.7999, -1, -1, -1, 220.0); //Barrierm
    g_Barriers[11] = CreateDynamicObject(1282, 2437.9147, -1560.4071, 23.6066, 0.0000, 0.0000, 89.0000, -1, -1, -1, 220.0); //Barrierm
} */