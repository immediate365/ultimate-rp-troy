// ============================================================================
//  BATTLEPASS MODULE
// ============================================================================
#include <YSI_Coding\y_hooks>
#define USE_BATTLEPASS
// ---------------------------------------------------------------------------
// SQL SCHEMA
// ---------------------------------------------------------------------------
/*

CREATE TABLE IF NOT EXISTS `battlepass_progress` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `uid` INT NOT NULL,
    `tier` TINYINT UNSIGNED NOT NULL,
    `cond_index` TINYINT UNSIGNED NOT NULL,
    `progress` INT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uid_tier_cond` (`uid`,`tier`,`cond_index`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `battlepass_claims` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `uid` INT NOT NULL,
    `tier` TINYINT UNSIGNED NOT NULL,
    `claimed` TINYINT UNSIGNED NOT NULL DEFAULT 0,
    `claimed_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uid_tier` (`uid`,`tier`)
) ENGINE=InnoDB;

*/

// ---------------------------------------------------------------------------
// VARIABLES
// ---------------------------------------------------------------------------
#define MAX_BP_TIERS        12
#define MAX_BP_CONDITIONS   3   // conditions per tier; pad unused slots with BPCOND_NONE

enum
{
    BPCOND_NONE,
    BPCOND_COURIER_DELIVERIES, // Attached to courier skill
    BPCOND_FISHING_CATCHES, // Attached to fishing skill
    BPCOND_MECHANIC_REPAIRS, // Attached to mechanic skill
    BPCOND_DRUG_SALES, // Attached to drug smuggling skill
    BPCOND_WEAPON_SALES, // Attached to arms dealer skill
    BPCOND_PLAYER_LEVEL,
    BPCOND_KILLS,
    BPCOND_MONEY_EARNED,
    BPCOND_PLAYTIME_MINUTES
}

enum e_BP_TIER_DATA
{
    bpRewardDesc[32],
    bpConditionType[MAX_BP_CONDITIONS],
    bpConditionTarget[MAX_BP_CONDITIONS]
};

new const BattlepassTiers[MAX_BP_TIERS][e_BP_TIER_DATA] = {
    /* Tier 1  */ {"TOY",                  {BPCOND_PLAYTIME_MINUTES, BPCOND_FISHING_CATCHES, BPCOND_NONE}, {10, 10, 0}},
    /* Tier 2  */ {"TOY",                  {BPCOND_FISHING_CATCHES, BPCOND_COURIER_DELIVERIES, BPCOND_NONE}, {25, 10, 0}},
    /* Tier 3  */ {"TOY",                  {BPCOND_MECHANIC_REPAIRS, BPCOND_MONEY_EARNED, BPCOND_NONE}, {30, 50000, 0}},
    /* Tier 4  */ {"1.5x JOB PAY",         {BPCOND_PLAYER_LEVEL, BPCOND_FISHING_CATCHES, BPCOND_NONE}, {3, 25, 0}},
    /* Tier 5  */ {"$1,000,000",           {BPCOND_MONEY_EARNED, BPCOND_NONE, BPCOND_NONE}, {250000, 0, 0}},
    /* Tier 6  */ {"TOY",                  {BPCOND_WEAPON_SALES, BPCOND_NONE, BPCOND_NONE}, {100, 0, 0}},
    /* Tier 7  */ {"1.5x JOB PAY",         {BPCOND_DRUG_SALES, BPCOND_COURIER_DELIVERIES, BPCOND_NONE}, {125, 20, 0}},
    /* Tier 8  */ {"FREE HOUSE",           {BPCOND_PLAYTIME_MINUTES, BPCOND_NONE, BPCOND_NONE}, {600, 0, 0}},
    /* Tier 9  */ {"x50 DRUGS",            {BPCOND_FISHING_CATCHES, BPCOND_PLAYER_LEVEL, BPCOND_NONE}, {300, 8, 0}},
    /* Tier 10 */ {"FREE BIZ",             {BPCOND_MONEY_EARNED, BPCOND_PLAYER_LEVEL, BPCOND_NONE}, {1000000, 10, 0}},
    /* Tier 11 */ {"DOUBLE PAYCHECKS",     {BPCOND_PLAYTIME_MINUTES, BPCOND_COURIER_DELIVERIES, BPCOND_NONE}, {50, 0, 0}},
    /* Tier 12 */ {"1 MONTH ULTIMATE VIP", {BPCOND_PLAYER_LEVEL, BPCOND_COURIER_DELIVERIES, BPCOND_FISHING_CATCHES}, {15, 100, 100}}
};

// ---------------------------------------------------------------------------
// RUNTIME STATE
// ---------------------------------------------------------------------------
new pBattlepassProgress[MAX_PLAYERS][MAX_BP_TIERS][MAX_BP_CONDITIONS];
new bool:pBattlepassClaimed[MAX_PLAYERS][MAX_BP_TIERS];
new bool:pBattlepassOpen[MAX_PLAYERS];
new pBattlepassTDCreated[MAX_PLAYERS];
new pBattlepassViewingTier[MAX_PLAYERS];
new bool:pBattlepassLoaded[MAX_PLAYERS];

// ---------------------------------------------------------------------------
// GLOBAL (SHARED) TEXTDRAWS
// ---------------------------------------------------------------------------
new Text: BP_Chrome[2];              
new Text: BP_TierNumTD[MAX_BP_TIERS];
new Text: BP_TierModelTD[MAX_BP_TIERS]; 
new Text: BP_TierRewardTD[MAX_BP_TIERS];

stock Battlepass_CreateGlobalTD()
{
    BP_Chrome[0] = TextDrawCreate(316.000, 91.000, "Ultimate Access");
    TextDrawLetterSize(BP_Chrome[0], 0.368, 1.899);
    TextDrawTextSize(BP_Chrome[0], 0.000, 252.000);
    TextDrawAlignment(BP_Chrome[0], 2);
    TextDrawColor(BP_Chrome[0], 512819199);
    TextDrawUseBox(BP_Chrome[0], 1);
    TextDrawBoxColor(BP_Chrome[0], 150);
    TextDrawSetShadow(BP_Chrome[0], 1);
    TextDrawSetOutline(BP_Chrome[0], 1);
    TextDrawBackgroundColor(BP_Chrome[0], 150);
    TextDrawFont(BP_Chrome[0], 2);
    TextDrawSetProportional(BP_Chrome[0], 1);

    BP_Chrome[1] = TextDrawCreate(316.000, 116.000, "~~");
    TextDrawLetterSize(BP_Chrome[1], 0.368, 28.000);
    TextDrawTextSize(BP_Chrome[1], 8.000, 252.000);
    TextDrawAlignment(BP_Chrome[1], 2);
    TextDrawColor(BP_Chrome[1], -1);
    TextDrawUseBox(BP_Chrome[1], 1);
    TextDrawBoxColor(BP_Chrome[1], 127);
    TextDrawSetShadow(BP_Chrome[1], 1);
    TextDrawSetOutline(BP_Chrome[1], 1);
    TextDrawBackgroundColor(BP_Chrome[1], 237);
    TextDrawFont(BP_Chrome[1], 2);
    TextDrawSetProportional(BP_Chrome[1], 1);

    new Float:numPos[MAX_BP_TIERS][2] = {
        {217.0, 185.0}, {277.0, 185.0}, {338.0, 185.0}, {398.0, 185.0},
        {217.0, 265.0}, {277.0, 265.0}, {338.0, 265.0}, {398.0, 264.0},
        {217.0, 346.0}, {275.0, 346.0}, {337.0, 346.0}, {396.0, 346.0}
    };

    new numColor[MAX_BP_TIERS] = {
        512819199, 512819199, 512819199, 512819199,
        -846905345, -846905345, -846905345, -846905345,
        -1962898433, -1962898433, -1962898433, -1962898433
    };

    new numLabel[MAX_BP_TIERS][4] = {"T1","T2","T3","T4","T5","T6","T7","T8","T9","T10","T11","T12"};

    for(new i; i < MAX_BP_TIERS; i++)
    {
        BP_TierNumTD[i] = TextDrawCreate(numPos[i][0], numPos[i][1], numLabel[i]);
        TextDrawLetterSize(BP_TierNumTD[i], 0.300, 1.500);
        TextDrawAlignment(BP_TierNumTD[i], 1);
        TextDrawColor(BP_TierNumTD[i], numColor[i]);
        TextDrawSetShadow(BP_TierNumTD[i], 1);
        TextDrawSetOutline(BP_TierNumTD[i], 1);
        TextDrawBackgroundColor(BP_TierNumTD[i], 150);
        TextDrawFont(BP_TierNumTD[i], 2);
        TextDrawSetProportional(BP_TierNumTD[i], 1);
    }

    BP_TierModelTD[0] = TextDrawCreate(200.000, 127.000, "_");
    TextDrawTextSize(BP_TierModelTD[0], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[0], 1);
    TextDrawColor(BP_TierModelTD[0], -1);
    TextDrawSetShadow(BP_TierModelTD[0], 0);
    TextDrawSetOutline(BP_TierModelTD[0], 0);
    TextDrawBackgroundColor(BP_TierModelTD[0], 5177344);
    TextDrawFont(BP_TierModelTD[0], 5);
    TextDrawSetProportional(BP_TierModelTD[0], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[0], 19078);
    TextDrawSetPreviewRot(BP_TierModelTD[0], -58.000, -102.000, -51.000, 0.899);
    TextDrawSetPreviewVehCol(BP_TierModelTD[0], 0, 0);

    BP_TierModelTD[1] = TextDrawCreate(261.000, 121.000, "_");
    TextDrawTextSize(BP_TierModelTD[1], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[1], 1);
    TextDrawColor(BP_TierModelTD[1], -1);
    TextDrawSetShadow(BP_TierModelTD[1], 0);
    TextDrawSetOutline(BP_TierModelTD[1], 0);
    TextDrawBackgroundColor(BP_TierModelTD[1], 0);
    TextDrawFont(BP_TierModelTD[1], 5);
    TextDrawSetProportional(BP_TierModelTD[1], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[1], 18963);
    TextDrawSetPreviewRot(BP_TierModelTD[1], 0.000, 11.000, 106.000, 1.000);
    TextDrawSetPreviewVehCol(BP_TierModelTD[1], 0, 0);

    BP_TierModelTD[2] = TextDrawCreate(322.000, 121.000, "_");
    TextDrawTextSize(BP_TierModelTD[2], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[2], 1);
    TextDrawColor(BP_TierModelTD[2], -1);
    TextDrawSetShadow(BP_TierModelTD[2], 0);
    TextDrawSetOutline(BP_TierModelTD[2], 0);
    TextDrawBackgroundColor(BP_TierModelTD[2], 1157627904);
    TextDrawFont(BP_TierModelTD[2], 5);
    TextDrawSetProportional(BP_TierModelTD[2], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[2], 19609);
    TextDrawSetPreviewRot(BP_TierModelTD[2], -11.000, -369.000, 173.000, 1.200);
    TextDrawSetPreviewVehCol(BP_TierModelTD[2], 0, 0);

    BP_TierModelTD[3] = TextDrawCreate(382.000, 118.000, "_");
    TextDrawTextSize(BP_TierModelTD[3], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[3], 1);
    TextDrawColor(BP_TierModelTD[3], -1);
    TextDrawSetShadow(BP_TierModelTD[3], 0);
    TextDrawSetOutline(BP_TierModelTD[3], 0);
    TextDrawBackgroundColor(BP_TierModelTD[3], 0);
    TextDrawFont(BP_TierModelTD[3], 5);
    TextDrawSetProportional(BP_TierModelTD[3], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[3], 19558);
    TextDrawSetPreviewRot(BP_TierModelTD[3], 0.000, -72.000, 3.000, 0.600);
    TextDrawSetPreviewVehCol(BP_TierModelTD[3], 0, 0);

    BP_TierModelTD[4] = TextDrawCreate(200.000, 200.000, "_");
    TextDrawTextSize(BP_TierModelTD[4], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[4], 1);
    TextDrawColor(BP_TierModelTD[4], -1);
    TextDrawSetShadow(BP_TierModelTD[4], 0);
    TextDrawSetOutline(BP_TierModelTD[4], 0);
    TextDrawBackgroundColor(BP_TierModelTD[4], 0);
    TextDrawFont(BP_TierModelTD[4], 5);
    TextDrawSetProportional(BP_TierModelTD[4], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[4], 1212);
    TextDrawSetPreviewRot(BP_TierModelTD[4], -20.000, 11.000, -25.000, 0.898);
    TextDrawSetPreviewVehCol(BP_TierModelTD[4], 0, 0);

    BP_TierModelTD[5] = TextDrawCreate(261.000, 208.000, "_");
    TextDrawTextSize(BP_TierModelTD[5], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[5], 1);
    TextDrawColor(BP_TierModelTD[5], -1);
    TextDrawSetShadow(BP_TierModelTD[5], 0);
    TextDrawSetOutline(BP_TierModelTD[5], 0);
    TextDrawBackgroundColor(BP_TierModelTD[5], 1157627974);
    TextDrawFont(BP_TierModelTD[5], 5);
    TextDrawSetProportional(BP_TierModelTD[5], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[5], 19620);
    TextDrawSetPreviewRot(BP_TierModelTD[5], 10.000, -6.000, 32.000, 1.000);
    TextDrawSetPreviewVehCol(BP_TierModelTD[5], 0, 0);

    BP_TierModelTD[6] = TextDrawCreate(322.000, 199.000, "_");
    TextDrawTextSize(BP_TierModelTD[6], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[6], 1);
    TextDrawColor(BP_TierModelTD[6], -1);
    TextDrawSetShadow(BP_TierModelTD[6], 0);
    TextDrawSetOutline(BP_TierModelTD[6], 0);
    TextDrawBackgroundColor(BP_TierModelTD[6], 1157627904);
    TextDrawFont(BP_TierModelTD[6], 5);
    TextDrawSetProportional(BP_TierModelTD[6], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[6], 19630);
    TextDrawSetPreviewRot(BP_TierModelTD[6], -11.000, -369.000, 173.000, 1.000);
    TextDrawSetPreviewVehCol(BP_TierModelTD[6], 0, 0);

    BP_TierModelTD[7] = TextDrawCreate(382.000, 201.000, "_");
    TextDrawTextSize(BP_TierModelTD[7], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[7], 1);
    TextDrawColor(BP_TierModelTD[7], -1);
    TextDrawSetShadow(BP_TierModelTD[7], 0);
    TextDrawSetOutline(BP_TierModelTD[7], 0);
    TextDrawBackgroundColor(BP_TierModelTD[7], 1023410176);
    TextDrawFont(BP_TierModelTD[7], 5);
    TextDrawSetProportional(BP_TierModelTD[7], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[7], 1273);
    TextDrawSetPreviewRot(BP_TierModelTD[7], -11.000, -369.000, 173.000, 1.300);
    TextDrawSetPreviewVehCol(BP_TierModelTD[7], 0, 0);

    BP_TierModelTD[8] = TextDrawCreate(200.000, 281.000, "_");
    TextDrawTextSize(BP_TierModelTD[8], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[8], 1);
    TextDrawColor(BP_TierModelTD[8], -1);
    TextDrawSetShadow(BP_TierModelTD[8], 0);
    TextDrawSetOutline(BP_TierModelTD[8], 0);
    TextDrawBackgroundColor(BP_TierModelTD[8], 0);
    TextDrawFont(BP_TierModelTD[8], 5);
    TextDrawSetProportional(BP_TierModelTD[8], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[8], 19473);
    TextDrawSetPreviewRot(BP_TierModelTD[8], 0.000, 0.000, -51.000, 0.800);
    TextDrawSetPreviewVehCol(BP_TierModelTD[8], 0, 0);

    BP_TierModelTD[9] = TextDrawCreate(261.000, 282.000, "_");
    TextDrawTextSize(BP_TierModelTD[9], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[9], 1);
    TextDrawColor(BP_TierModelTD[9], -1);
    TextDrawSetShadow(BP_TierModelTD[9], 0);
    TextDrawSetOutline(BP_TierModelTD[9], 0);
    TextDrawBackgroundColor(BP_TierModelTD[9], 1157627904);
    TextDrawFont(BP_TierModelTD[9], 5);
    TextDrawSetProportional(BP_TierModelTD[9], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[9], 1272);
    TextDrawSetPreviewRot(BP_TierModelTD[9], 0.000, 7.000, 18.000, 1.200);
    TextDrawSetPreviewVehCol(BP_TierModelTD[9], 0, 0);

    BP_TierModelTD[10] = TextDrawCreate(322.000, 279.000, "_");
    TextDrawTextSize(BP_TierModelTD[10], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[10], 1);
    TextDrawColor(BP_TierModelTD[10], -1);
    TextDrawSetShadow(BP_TierModelTD[10], 0);
    TextDrawSetOutline(BP_TierModelTD[10], 0);
    TextDrawBackgroundColor(BP_TierModelTD[10], 0);
    TextDrawFont(BP_TierModelTD[10], 5);
    TextDrawSetProportional(BP_TierModelTD[10], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[10], 1274);
    TextDrawSetPreviewRot(BP_TierModelTD[10], -11.000, -369.000, 173.000, 1.600);
    TextDrawSetPreviewVehCol(BP_TierModelTD[10], 0, 0);

    BP_TierModelTD[11] = TextDrawCreate(379.000, 280.000, "_");
    TextDrawTextSize(BP_TierModelTD[11], 48.000, 48.000);
    TextDrawAlignment(BP_TierModelTD[11], 1);
    TextDrawColor(BP_TierModelTD[11], -1);
    TextDrawSetShadow(BP_TierModelTD[11], 0);
    TextDrawSetOutline(BP_TierModelTD[11], 0);
    TextDrawBackgroundColor(BP_TierModelTD[11], 1157627904);
    TextDrawFont(BP_TierModelTD[11], 5);
    TextDrawSetProportional(BP_TierModelTD[11], 0);
    TextDrawSetPreviewModel(BP_TierModelTD[11], 1276);
    TextDrawSetPreviewRot(BP_TierModelTD[11], -32.000, -5.000, -99.000, 1.600);
    TextDrawSetPreviewVehCol(BP_TierModelTD[11], 0, 0);

// REWARD LABELS //

    BP_TierRewardTD[0] = TextDrawCreate(218.000, 164.000, "TOY");
    TextDrawLetterSize(BP_TierRewardTD[0], 0.150, 0.899);
    TextDrawTextSize(BP_TierRewardTD[0], 0.000, 7.000);
    TextDrawAlignment(BP_TierRewardTD[0], 1);
    TextDrawColor(BP_TierRewardTD[0], -1329275137);
    TextDrawSetShadow(BP_TierRewardTD[0], 1);
    TextDrawSetOutline(BP_TierRewardTD[0], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[0], 150);
    TextDrawFont(BP_TierRewardTD[0], 1);
    TextDrawSetProportional(BP_TierRewardTD[0], 1);

    BP_TierRewardTD[1] = TextDrawCreate(280.000, 164.000, "TOY");
    TextDrawLetterSize(BP_TierRewardTD[1], 0.150, 0.899);
    TextDrawTextSize(BP_TierRewardTD[1], 0.000, 7.000);
    TextDrawAlignment(BP_TierRewardTD[1], 1);
    TextDrawColor(BP_TierRewardTD[1], -1329275137);
    TextDrawSetShadow(BP_TierRewardTD[1], 1);
    TextDrawSetOutline(BP_TierRewardTD[1], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[1], 150);
    TextDrawFont(BP_TierRewardTD[1], 1);
    TextDrawSetProportional(BP_TierRewardTD[1], 1);

    BP_TierRewardTD[2] = TextDrawCreate(340.000, 164.000, "TOY");
    TextDrawLetterSize(BP_TierRewardTD[2], 0.150, 0.899);
    TextDrawTextSize(BP_TierRewardTD[2], 0.000, 7.000);
    TextDrawAlignment(BP_TierRewardTD[2], 1);
    TextDrawColor(BP_TierRewardTD[2], -1329275137);
    TextDrawSetShadow(BP_TierRewardTD[2], 1);
    TextDrawSetOutline(BP_TierRewardTD[2], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[2], 150);
    TextDrawFont(BP_TierRewardTD[2], 1);
    TextDrawSetProportional(BP_TierRewardTD[2], 1);

    BP_TierRewardTD[3] = TextDrawCreate(406.000, 163.000, "1.5x JOB PAY");
    TextDrawLetterSize(BP_TierRewardTD[3], 0.150, 0.999);
    TextDrawTextSize(BP_TierRewardTD[3], 52.000, 38.000);
    TextDrawAlignment(BP_TierRewardTD[3], 2);
    TextDrawColor(BP_TierRewardTD[3], 12582911);
    TextDrawSetShadow(BP_TierRewardTD[3], 1);
    TextDrawSetOutline(BP_TierRewardTD[3], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[3], 150);
    TextDrawFont(BP_TierRewardTD[3], 1);
    TextDrawSetProportional(BP_TierRewardTD[3], 1);

    BP_TierRewardTD[4] = TextDrawCreate(208.000, 242.000, "$1,000,000");
    TextDrawLetterSize(BP_TierRewardTD[4], 0.150, 0.999);
    TextDrawTextSize(BP_TierRewardTD[4], 16.000, -10.000);
    TextDrawAlignment(BP_TierRewardTD[4], 1);
    TextDrawColor(BP_TierRewardTD[4], 8388863);
    TextDrawSetShadow(BP_TierRewardTD[4], 1);
    TextDrawSetOutline(BP_TierRewardTD[4], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[4], 150);
    TextDrawFont(BP_TierRewardTD[4], 1);
    TextDrawSetProportional(BP_TierRewardTD[4], 1);

    BP_TierRewardTD[5] = TextDrawCreate(280.000, 242.000, "TOY");
    TextDrawLetterSize(BP_TierRewardTD[5], 0.150, 0.899);
    TextDrawTextSize(BP_TierRewardTD[5], 0.000, 7.000);
    TextDrawAlignment(BP_TierRewardTD[5], 1);
    TextDrawColor(BP_TierRewardTD[5], -1329275137);
    TextDrawSetShadow(BP_TierRewardTD[5], 1);
    TextDrawSetOutline(BP_TierRewardTD[5], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[5], 150);
    TextDrawFont(BP_TierRewardTD[5], 1);
    TextDrawSetProportional(BP_TierRewardTD[5], 1);

    BP_TierRewardTD[6] = TextDrawCreate(346.000, 241.000, "1.5x JOB PAY");
    TextDrawLetterSize(BP_TierRewardTD[6], 0.150, 0.999);
    TextDrawTextSize(BP_TierRewardTD[6], 52.000, 38.000);
    TextDrawAlignment(BP_TierRewardTD[6], 2);
    TextDrawColor(BP_TierRewardTD[6], 12582911);
    TextDrawSetShadow(BP_TierRewardTD[6], 1);
    TextDrawSetOutline(BP_TierRewardTD[6], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[6], 150);
    TextDrawFont(BP_TierRewardTD[6], 1);
    TextDrawSetProportional(BP_TierRewardTD[6], 1);

    BP_TierRewardTD[7] = TextDrawCreate(406.000, 241.000, "FREE HOUSE");
    TextDrawLetterSize(BP_TierRewardTD[7], 0.150, 0.999);
    TextDrawTextSize(BP_TierRewardTD[7], 52.000, 38.000);
    TextDrawAlignment(BP_TierRewardTD[7], 2);
    TextDrawColor(BP_TierRewardTD[7], 852308735);
    TextDrawSetShadow(BP_TierRewardTD[7], 1);
    TextDrawSetOutline(BP_TierRewardTD[7], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[7], 150);
    TextDrawFont(BP_TierRewardTD[7], 1);
    TextDrawSetProportional(BP_TierRewardTD[7], 1);

    BP_TierRewardTD[8] = TextDrawCreate(224.000, 321.000, "x50 DRUGS");
    TextDrawLetterSize(BP_TierRewardTD[8], 0.149, 0.798);
    TextDrawTextSize(BP_TierRewardTD[8], 172.000, 20.000);
    TextDrawAlignment(BP_TierRewardTD[8], 2);
    TextDrawColor(BP_TierRewardTD[8], -16776961);
    TextDrawSetShadow(BP_TierRewardTD[8], 1);
    TextDrawSetOutline(BP_TierRewardTD[8], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[8], 150);
    TextDrawFont(BP_TierRewardTD[8], 1);
    TextDrawSetProportional(BP_TierRewardTD[8], 1);

    BP_TierRewardTD[9] = TextDrawCreate(285.000, 323.000, "FREE BIZ");
    TextDrawLetterSize(BP_TierRewardTD[9], 0.179, 1.098);
    TextDrawTextSize(BP_TierRewardTD[9], 175.000, 48.000);
    TextDrawAlignment(BP_TierRewardTD[9], 2);
    TextDrawColor(BP_TierRewardTD[9], -15428609);
    TextDrawSetShadow(BP_TierRewardTD[9], 1);
    TextDrawSetOutline(BP_TierRewardTD[9], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[9], 150);
    TextDrawFont(BP_TierRewardTD[9], 1);
    TextDrawSetProportional(BP_TierRewardTD[9], 1);

    BP_TierRewardTD[10] = TextDrawCreate(346.000, 315.000, "DOUBLE PAYCHECKS");
    TextDrawLetterSize(BP_TierRewardTD[10], 0.179, 1.098);
    TextDrawTextSize(BP_TierRewardTD[10], 175.000, 48.000);
    TextDrawAlignment(BP_TierRewardTD[10], 2);
    TextDrawColor(BP_TierRewardTD[10], -2686721);
    TextDrawSetShadow(BP_TierRewardTD[10], 1);
    TextDrawSetOutline(BP_TierRewardTD[10], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[10], 150);
    TextDrawFont(BP_TierRewardTD[10], 1);
    TextDrawSetProportional(BP_TierRewardTD[10], 1);

    BP_TierRewardTD[11] = TextDrawCreate(406.000, 315.000, "1 MONTH ULTIMATE VIP");
    TextDrawLetterSize(BP_TierRewardTD[11], 0.179, 1.098);
    TextDrawTextSize(BP_TierRewardTD[11], 175.000, 48.000);
    TextDrawAlignment(BP_TierRewardTD[11], 2);
    TextDrawColor(BP_TierRewardTD[11], 1018393087);
    TextDrawSetShadow(BP_TierRewardTD[11], 1);
    TextDrawSetOutline(BP_TierRewardTD[11], 1);
    TextDrawBackgroundColor(BP_TierRewardTD[11], 150);
    TextDrawFont(BP_TierRewardTD[11], 1);
    TextDrawSetProportional(BP_TierRewardTD[11], 1);

    return 1;
}

// ---------------------------------------------------------------------------
// PER-PLAYER TEXTDRAWS
// ---------------------------------------------------------------------------
new PlayerText: BP_TierBox[MAX_PLAYERS][MAX_BP_TIERS];

stock Battlepass_CreatePlayerTD(playerid)
{
    BP_TierBox[playerid][0] = CreatePlayerTextDraw(playerid, 200.000, 128.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][0], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][0], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][0], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][0], 5177398);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][0], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][0], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][0], 19078);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][0], -58.000, -102.000, -51.000, 1.200);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][0], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][0], 1);

    BP_TierBox[playerid][1] = CreatePlayerTextDraw(playerid, 261.000, 128.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][1], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][1], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][1], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][1], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][1], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][1], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][1], 18963);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][1], 0.000, 11.000, 106.000, -2.000);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][1], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][1], 1);

    BP_TierBox[playerid][2] = CreatePlayerTextDraw(playerid, 322.000, 128.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][2], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][2], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][2], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][2], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][2], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][2], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][2], 19609);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][2], -11.000, -369.000, 173.000, -2.000);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][2], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][2], 1);

    BP_TierBox[playerid][3] = CreatePlayerTextDraw(playerid, 382.000, 128.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][3], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][3], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][3], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][3], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][3], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][3], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][3], 19558);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][3], 0.000, -72.000, 3.000, -2.000);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][3], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][3], 1);

    BP_TierBox[playerid][4] = CreatePlayerTextDraw(playerid, 200.000, 208.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][4], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][4], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][4], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][4], 1157627973);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][4], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][4], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][4], 4236);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][4], -20.000, 11.000, -25.000, 0.898);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][4], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][4], 1);

    BP_TierBox[playerid][5] = CreatePlayerTextDraw(playerid, 261.000, 208.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][5], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][5], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][5], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][5], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][5], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][5], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][5], 19620);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][5], 10.000, -6.000, 32.000, 1.000);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][5], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][5], 1);

    BP_TierBox[playerid][6] = CreatePlayerTextDraw(playerid, 322.000, 208.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][6], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][6], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][6], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][6], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][6], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][6], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][6], 1555);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][6], -11.000, -369.000, 173.000, -0.700);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][6], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][6], 1);

    BP_TierBox[playerid][7] = CreatePlayerTextDraw(playerid, 382.000, 208.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][7], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][7], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][7], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][7], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][7], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][7], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][7], 1273);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][7], -11.000, -369.000, 173.000, -2.000);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][7], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][7], 1);

    BP_TierBox[playerid][8] = CreatePlayerTextDraw(playerid, 200.000, 289.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][8], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][8], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][8], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][8], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][8], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][8], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][8], 4236);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][8], 0.000, 0.000, -51.000, 10.000);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][8], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][8], 1);

    BP_TierBox[playerid][9] = CreatePlayerTextDraw(playerid, 261.000, 289.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][9], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][9], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][9], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][9], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][9], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][9], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][9], 1272);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][9], 0.000, 7.000, 18.000, -2.000);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][9], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][9], 1);

    BP_TierBox[playerid][10] = CreatePlayerTextDraw(playerid, 322.000, 289.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][10], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][10], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][10], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][10], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][10], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][10], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][10], 1274);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][10], -11.000, -369.000, 173.000, -2.000);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][10], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][10], 1);

    BP_TierBox[playerid][11] = CreatePlayerTextDraw(playerid, 382.000, 289.000, "_");
    PlayerTextDrawTextSize(playerid, BP_TierBox[playerid][11], 48.000, 48.000);
    PlayerTextDrawAlignment(playerid, BP_TierBox[playerid][11], 1);
    PlayerTextDrawColor(playerid, BP_TierBox[playerid][11], -1);
    PlayerTextDrawSetShadow(playerid, BP_TierBox[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, BP_TierBox[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, BP_TierBox[playerid][11], 1157627974);
    PlayerTextDrawFont(playerid, BP_TierBox[playerid][11], 5);
    PlayerTextDrawSetProportional(playerid, BP_TierBox[playerid][11], 0);
    PlayerTextDrawSetPreviewModel(playerid, BP_TierBox[playerid][11], 1276);
    PlayerTextDrawSetPreviewRot(playerid, BP_TierBox[playerid][11], -32.000, -5.000, -99.000, -2.000);
    PlayerTextDrawSetPreviewVehCol(playerid, BP_TierBox[playerid][11], 0, 0);
    PlayerTextDrawSetSelectable(playerid, BP_TierBox[playerid][11], 1);

    return 1;
}

// ---------------------------------------------------------------------------
// SHOW / HIDE
// ---------------------------------------------------------------------------
stock Battlepass_Show(playerid)
{
    if(!PlayerInfo[playerid][pLogged]) return 0;

    if(!pBattlepassTDCreated[playerid])
    {
        Battlepass_CreatePlayerTD(playerid);
        pBattlepassTDCreated[playerid] = 1;
    }

    for(new i; i < 2; i++)
        TextDrawShowForPlayer(playerid, BP_Chrome[i]);

    for(new t; t < MAX_BP_TIERS; t++)
    {
        TextDrawShowForPlayer(playerid, BP_TierNumTD[t]);
        TextDrawShowForPlayer(playerid, BP_TierModelTD[t]);
        if(BP_TierRewardTD[t] != Text:INVALID_TEXT_DRAW)
            TextDrawShowForPlayer(playerid, BP_TierRewardTD[t]);
        PlayerTextDrawShow(playerid, BP_TierBox[playerid][t]);
    }

    SelectTextDraw(playerid, 0xFFFFFFAA);
    pBattlepassOpen[playerid] = true;
    return 1;
}

stock Battlepass_Hide(playerid)
{
    for(new i; i < 2; i++)
        TextDrawHideForPlayer(playerid, BP_Chrome[i]);

    for(new t; t < MAX_BP_TIERS; t++)
    {
        TextDrawHideForPlayer(playerid, BP_TierNumTD[t]);
        TextDrawHideForPlayer(playerid, BP_TierModelTD[t]);
        if(BP_TierRewardTD[t] != Text:INVALID_TEXT_DRAW)
            TextDrawHideForPlayer(playerid, BP_TierRewardTD[t]);
        if(pBattlepassTDCreated[playerid])
            PlayerTextDrawHide(playerid, BP_TierBox[playerid][t]);
    }

    if(pBattlepassOpen[playerid])
        CancelSelectTextDraw(playerid);

    pBattlepassOpen[playerid] = false;
    return 1;
}

// ---------------------------------------------------------------------------
// CLICK HANDLING
// ---------------------------------------------------------------------------
public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
    if(!pBattlepassOpen[playerid]) return 0;

    for(new t; t < MAX_BP_TIERS; t++)
    {
        if(playertextid == BP_TierBox[playerid][t])
        {
            Battlepass_OpenTierDialog(playerid, t);
            return 1;
        }
    }
    return 0;
}

public OnPlayerClickTextDraw(playerid, Text:clickedid)
{
    if(pBattlepassOpen[playerid] && clickedid == Text:INVALID_TEXT_DRAW)
    {
        Battlepass_Hide(playerid);
        return 1;
    }
    return 0;
}

hook OnGameModeInit()
{
    Battlepass_CreateGlobalTD();
    return 1;
}

hook OnPlayerSpawn(playerid)
{
    if(PlayerInfo[playerid][pLogged] && !pBattlepassLoaded[playerid])
    {
        Battlepass_LoadProgress(playerid);
        pBattlepassLoaded[playerid] = true;
    }
    return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
    if(pBattlepassTDCreated[playerid])
    {
        Battlepass_Hide(playerid);
        for(new t; t < MAX_BP_TIERS; t++)
        {
            PlayerTextDrawDestroy(playerid, BP_TierBox[playerid][t]);
        }
        pBattlepassTDCreated[playerid] = 0;
    }

    pBattlepassOpen[playerid] = false;
    pBattlepassLoaded[playerid] = false;
    return 1;
}


// ---------------------------------------------------------------------------
// CONDITION PROCESSING - the framework
// ---------------------------------------------------------------------------
stock Battlepass_GetConditionName(condtype, out[], len)
{
    switch(condtype)
    {
        case BPCOND_COURIER_DELIVERIES: format(out, len, "Courier deliveries");
        case BPCOND_FISHING_CATCHES:    format(out, len, "Fish caught");
        case BPCOND_MECHANIC_REPAIRS:   format(out, len, "Vehicles repaired");
        case BPCOND_DRUG_SALES:         format(out, len, "Drug smuggling runs");
        case BPCOND_WEAPON_SALES:       format(out, len, "Weapon sales");
        case BPCOND_PLAYER_LEVEL:       format(out, len, "Character level");
        case BPCOND_KILLS:              format(out, len, "Kills");
        case BPCOND_MONEY_EARNED:       format(out, len, "Money earned");
        case BPCOND_PLAYTIME_MINUTES:   format(out, len, "Minutes played");
        default:                        format(out, len, "Unknown");
    }
    return 1;
}

stock bool:Battlepass_ProcessTier(playerid, tier)
{
    if(tier < 0 || tier >= MAX_BP_TIERS) return false;

    for(new c; c < MAX_BP_CONDITIONS; c++)
    {
        new condtype = BattlepassTiers[tier][bpConditionType][c];
        if(condtype == BPCOND_NONE) continue;

        if(condtype == BPCOND_PLAYER_LEVEL)
        {
            if(PlayerInfo[playerid][pLevel] < BattlepassTiers[tier][bpConditionTarget][c])
                return false;
            continue;
        }

        if(pBattlepassProgress[playerid][tier][c] < BattlepassTiers[tier][bpConditionTarget][c])
            return false;
    }
    return true;
}

stock Battlepass_UpdateProgress(playerid, condtype, amount = 1)
{
    if(!PlayerInfo[playerid][pLogged] || amount <= 0) return 0;

    // Player level is a snapshot value from PlayerInfo - do not accumulate it here.
    if(condtype == BPCOND_PLAYER_LEVEL) return 0;

    for(new t; t < MAX_BP_TIERS; t++)
    {
        if(Battlepass_ProcessTier(playerid, t)) continue;

        // Skip tiers that are still locked. A tier is locked if any previous
        // tier has not yet been claimed by the player; progress shouldn't be
        // accumulated for locked tiers.
        new bool:unlocked = true;
        for(new prev = 0; prev < t; prev++)
        {
            if(!pBattlepassClaimed[playerid][prev])
            {
                unlocked = false;
                break;
            }
        }
        if(!unlocked) continue;

        new bool:touched = false;

        for(new c; c < MAX_BP_CONDITIONS; c++)
        {
            if(BattlepassTiers[t][bpConditionType][c] != condtype) continue;
            if(pBattlepassProgress[playerid][t][c] >= BattlepassTiers[t][bpConditionTarget][c]) continue;

            pBattlepassProgress[playerid][t][c] += amount;
            if(pBattlepassProgress[playerid][t][c] > BattlepassTiers[t][bpConditionTarget][c])
                pBattlepassProgress[playerid][t][c] = BattlepassTiers[t][bpConditionTarget][c];

            touched = true;

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer),
                "INSERT INTO battlepass_progress (uid, tier, cond_index, progress) VALUES (%i, %i, %i, %i) ON DUPLICATE KEY UPDATE progress = %i",
                PlayerInfo[playerid][pID], t, c, pBattlepassProgress[playerid][t][c], pBattlepassProgress[playerid][t][c]);
            mysql_tquery(connectionID, queryBuffer);
        }

        if(touched && Battlepass_ProcessTier(playerid, t))
        {
            SendClientMessageEx(playerid, COLOR_GREEN, "* Battlepass: Tier %i is complete! Open /battlepass to claim your reward.", t + 1);
        }
    }
    return 1;
}

// ---------------------------------------------------------------------------
// LOADING
// ---------------------------------------------------------------------------
fpublic Battlepass_LoadProgress(playerid)
{
    for(new t; t < MAX_BP_TIERS; t++)
    {
        for(new c; c < MAX_BP_CONDITIONS; c++)
            pBattlepassProgress[playerid][t][c] = 0;
        pBattlepassClaimed[playerid][t] = false;
    }

    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT tier, cond_index, progress FROM battlepass_progress WHERE uid = %i", PlayerInfo[playerid][pID]);
    mysql_tquery(connectionID, queryBuffer, "OnBattlepassProgressLoaded", "i", playerid);

    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT tier, claimed FROM battlepass_claims WHERE uid = %i", PlayerInfo[playerid][pID]);
    mysql_tquery(connectionID, queryBuffer, "OnBattlepassClaimsLoaded", "i", playerid);
    return 1;
}

fpublic OnBattlepassProgressLoaded(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;

    new rows = cache_num_rows();
    for(new i; i < rows; i++)
    {
        new t = cache_get_field_content_int(i, "tier");
        new c = cache_get_field_content_int(i, "cond_index");
        new p = cache_get_field_content_int(i, "progress");

        if(t >= 0 && t < MAX_BP_TIERS && c >= 0 && c < MAX_BP_CONDITIONS)
        {
            if(BattlepassTiers[t][bpConditionType][c] == BPCOND_PLAYER_LEVEL)
                pBattlepassProgress[playerid][t][c] = 0;
            else
                pBattlepassProgress[playerid][t][c] = p;
        }
    }
    return 1;
}

fpublic OnBattlepassClaimsLoaded(playerid)
{
    if(!IsPlayerConnected(playerid)) return 0;

    new rows = cache_num_rows();
    for(new i; i < rows; i++)
    {
        new t = cache_get_field_content_int(i, "tier");
        new claimed = cache_get_field_content_int(i, "claimed");

        if(t >= 0 && t < MAX_BP_TIERS)
            pBattlepassClaimed[playerid][t] = claimed ? true : false;
    }
    return 1;
}

// ---------------------------------------------------------------------------
// CLAIMING
// ---------------------------------------------------------------------------
fpublic Battlepass_ClaimTier(playerid, tier)
{
    if(tier < 0 || tier >= MAX_BP_TIERS) return 0;

    if(pBattlepassClaimed[playerid][tier])
    {
        SendClientMessage(playerid, COLOR_RED, "* You have already claimed this tier's reward.");
        return 0;
    }
    if(!Battlepass_ProcessTier(playerid, tier))
    {
        SendClientMessage(playerid, COLOR_RED, "* You haven't completed all the conditions for this tier yet.");
        return 0;
    }

    // Attempt to give the reward first. If that succeeds, persist the claim.
    if(!Battlepass_GiveReward(playerid, tier))
    {
        SendClientMessage(playerid, COLOR_RED, "* Failed to grant reward. Try again later.");
        return 0;
    }

    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer),
        "INSERT INTO battlepass_claims (uid, tier, claimed, claimed_at) VALUES (%i, %i, 1, NOW()) ON DUPLICATE KEY UPDATE claimed = 1, claimed_at = NOW()",
        PlayerInfo[playerid][pID], tier);
    mysql_tquery(connectionID, queryBuffer);

    pBattlepassClaimed[playerid][tier] = true;

    SendClientMessageEx(playerid, COLOR_GREEN, "* You claimed the Tier %i reward: %s", tier + 1, BattlepassTiers[tier][bpRewardDesc]);
    return 1;
}

// Only the cash case (tier 5) is fully wired up as a working example.
// Everything else is a stub - plug in your house/business/VIP/item systems.
fpublic Battlepass_GiveReward(playerid, tier)
{
    switch(tier)
    {
        case 4: // Tier 5 - $1,000,000
        {
            GivePlayerCash(playerid, 1000000);
        }
        case 6: // Tier 7 - 1.5x job pay
        {
            // TODO: e.g. PlayerInfo[playerid][pJobPayBoostExpiry] = gettime() + (7 * 86400);
        }
        case 7: // Tier 8 - free house
        {
            // TODO: call your house-granting function here
        }
        case 8: // Tier 9 - x50 drugs
        {
            // TODO: PlayerInfo[playerid][pDrugs] += 50; + matching SQL update
        }
        case 9: // Tier 10 - free business
        {
            // TODO: call your business-granting function here
        }
        case 10: // Tier 11 - double paychecks
        {
            // TODO: temporary paycheck multiplier flag
        }
        case 11: // Tier 12 - 1 month Ultimate VIP
        {
            // TODO: call your VIP/donator rank function here
        }
        default:
        {
            // Tiers 1, 2, 3, 6 - reward not decided yet in your draft UI
        }
    }
    return 1;
}

// ---------------------------------------------------------------------------
// DIALOG
// ---------------------------------------------------------------------------
fpublic Battlepass_OpenTierDialog(playerid, tier)
{
    if(tier < 0 || tier >= MAX_BP_TIERS) return 0;

    pBattlepassViewingTier[playerid] = tier;

    new listString[512], line[128], condName[32];
    new bool:complete = Battlepass_ProcessTier(playerid, tier);

    format(listString, sizeof(listString), "Tier %i - %s\n", tier + 1, BattlepassTiers[tier][bpRewardDesc]);

    for(new c; c < MAX_BP_CONDITIONS; c++)
    {
        if(BattlepassTiers[tier][bpConditionType][c] == BPCOND_NONE) continue;

        Battlepass_GetConditionName(BattlepassTiers[tier][bpConditionType][c], condName, sizeof(condName));

        new cur;
        new condtype = BattlepassTiers[tier][bpConditionType][c];
        if(condtype == BPCOND_PLAYER_LEVEL)
            cur = PlayerInfo[playerid][pLevel];
        else
            cur = pBattlepassProgress[playerid][tier][c];
        new target = BattlepassTiers[tier][bpConditionTarget][c];
        if(cur > target) cur = target;

        format(line, sizeof(line), "%s: %i/%i%s\n", condName, cur, target, (cur >= target) ? (" {00FF00}(done){FFFFFF}") : (""));
        strcat(listString, line);
    }

    if(complete)
    {
        strcat(listString, pBattlepassClaimed[playerid][tier] ? "\n{888888}Reward already claimed." : "\n{FFFF00}Select Claim to collect your reward!");
    }
    else
    {
        strcat(listString, "\n{888888}Complete every condition above to unlock this reward.");
    }

    Dialog_Open(playerid, Dialog:DIALOG_BATTLEPASS_TIER, DIALOG_STYLE_MSGBOX, "Battlepass",
        listString,
        (complete && !pBattlepassClaimed[playerid][tier]) ? ("Claim") : ("Close"),
        "Cancel");
    return 1;
}

DialogResponse:DIALOG_BATTLEPASS_TIER(playerid, response, listitem, inputtext[])
{
    if(!response) return 1;

    new tier = pBattlepassViewingTier[playerid];

    if(Battlepass_ProcessTier(playerid, tier) && !pBattlepassClaimed[playerid][tier])
        Battlepass_ClaimTier(playerid, tier);

    return 1;
}

// ---------------------------------------------------------------------------
// COMMANDS
// ---------------------------------------------------------------------------
CMD:battlepass(playerid, params[])
{
    if(!PlayerInfo[playerid][pLogged]) return 1;

    if(pBattlepassOpen[playerid])
        Battlepass_Hide(playerid);
    else
        Battlepass_Show(playerid);

    return 1;
}

CMD:bp(playerid, params[])
{
    return callcmd::battlepass(playerid, params);
}