/*    
      Mapped by Justin Wrzosek for Ultimate Roleplay
      Modular mapping file for All Saints Exterior mapping
      Only spawns objects in virtual world & interior 0   
*/
#include <YSI_Coding\y_hooks>

new saintsExt_Object[64];
new saintsExt_Actor[6];

hook OnGameModeInit()
{
    saintsExt_Object[0] = CreateDynamicObject(994, 1185.7735, -1342.0439, 12.7242, 0.0000, 0.0000, 91.2001, 0, 0, 0, 0); //lhouse_barrier2
    saintsExt_Object[1] = CreateDynamicObject(8623, 1179.6789, -1361.1074, 13.3584, 0.0000, 0.0000, 1.2999, 0, 0, 0, 0); //bush03_lvs
    saintsExt_Object[2] = CreateDynamicObject(11714, 1145.3883, -1330.7004, 13.6829, 0.0000, 359.6000, 0.0000, 0, 0); //MaintenanceDoors1
    saintsExt_Object[3] = CreateDynamicObject(2948, 1164.4339, -1330.5445, 30.4775, 0.0000, 0.0000, 270.2998, 0, 0); //cr_door_02
    saintsExt_Object[4] = CreateDynamicObject(2886, 1145.4593, -1332.5268, 14.1983, 0.0000, 0.0000, 269.3999, 0, 0); //sec_keypad
    saintsExt_Object[5] = CreateDynamicObject(3934, 1161.7054, -1299.5417, 30.4878, 0.0000, 359.8999, 359.2998, 0, 0); //helipad01
    saintsExt_Object[6] = CreateDynamicObject(1688, 1161.4798, -1332.4117, 34.7686, 0.0000, 0.0000, 0.0000, 0, 0); //gen_roofbit2
    saintsExt_Object[7] = CreateDynamicObject(3934, 1161.4914, -1317.0948, 30.4878, 0.0000, 359.8999, 359.2998, 0, 0); //helipad01
    saintsExt_Object[8] = CreateDynamicObject(19121, 1172.5144, -1291.0738, 31.0701, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    saintsExt_Object[9] = CreateDynamicObject(19121, 1150.1955, -1291.0738, 31.0701, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    saintsExt_Object[10] = CreateDynamicObject(19121, 1150.1955, -1342.1280, 31.0701, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    saintsExt_Object[11] = CreateDynamicObject(19121, 1172.5781, -1342.2580, 31.0701, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    saintsExt_Object[12] = CreateDynamicObject(1635, 1144.7645, -1322.8508, 17.7672, 0.0000, 0.0000, 0.0000, 0, 0); //nt_aircon1dbl
    saintsExt_Object[13] = CreateDynamicObject(1688, 1161.4798, -1334.8542, 34.7686, 0.0000, 0.0000, 0.0000, 0, 0); //gen_roofbit2
    saintsExt_Object[14] = CreateDynamicObject(2948, 1150.0555, -1316.1214, 12.6175, 0.0000, 0.0000, 0.0000, 0, 0); //cr_door_02
    saintsExt_Object[15] = CreateDynamicObject(18284, 1142.4438, -1298.5555, 15.4166, 0.0000, 0.0000, 269.7999, 0, 0); //cw_tscanopy
    saintsExt_Object[16] = CreateDynamicObject(994, 1185.6927, -1334.8022, 12.7242, 0.0000, 0.0000, 90.2001, 0, 0); //lhouse_barrier2
    saintsExt_Object[17] = CreateDynamicObject(19425, 1142.3497, -1298.4040, 12.6028, 360.0000, 358.9996, 0.6998, 0, 0); //speed_bump01
    saintsExt_Object[18] = CreateDynamicObject(19425, 1136.9144, -1298.4704, 12.5481, 0.0000, 359.5997, 0.6998, 0, 0); //speed_bump01
    saintsExt_Object[19] = CreateDynamicObject(19425, 1148.0614, -1298.3343, 12.6962, 0.0000, 359.5997, 0.6998, 0, 0); //speed_bump01
    saintsExt_Object[20] = CreateDynamicObject(994, 1185.6090, -1311.6649, 12.7242, 0.0000, 0.0000, 90.2001, 0, 0); //lhouse_barrier2
    saintsExt_Object[21] = CreateDynamicObject(994, 1185.6341, -1319.3780, 12.7242, 0.0000, 0.0000, 90.2001, 0, 0); //lhouse_barrier2
    saintsExt_Object[22] = CreateDynamicObject(994, 1185.6611, -1327.2031, 12.7242, 0.0000, 0.0000, 90.2001, 0, 0); //lhouse_barrier2
    saintsExt_Object[23] = CreateDynamicObject(1892, 1172.8155, -1324.7800, 14.3892, 0.0000, 0.0000, 270.5002, 0, 0); //security_gatsh
    saintsExt_Object[24] = CreateDynamicObject(1886, 1172.5853, -1319.0959, 18.0179, 22.0000, 360.0000, 56.6996, 0, 0); //shop_sec_cam
    saintsExt_Object[25] = CreateDynamicObject(9833, 1179.7357, -1361.1732, 15.0073, 0.0000, 0.0000, 354.2998, 0, 0); //fountain_SFW
    saintsExt_Object[26] = CreateDynamicObject(19121, 1185.6251, -1367.2590, 13.2250, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    saintsExt_Object[27] = CreateDynamicObject(792, 1182.0771, -1365.4693, 13.2798, 0.0000, 0.0000, 0.6994, 0, 0); //aw_streettree1
    saintsExt_Object[28] = CreateDynamicObject(1216, 1173.1756, -1339.8419, 13.5481, 0.0000, 0.0000, 89.9000, 0, 0); //phonebooth1
    saintsExt_Object[29] = CreateDynamicObject(19121, 1185.6251, -1342.3459, 13.1350, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    saintsExt_Object[30] = CreateDynamicObject(19121, 1185.4648, -1305.0869, 13.1850, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    saintsExt_Object[31] = CreateDynamicObject(19121, 1185.5550, -1291.0566, 13.1850, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    saintsExt_Object[32] = CreateDynamicObject(1234, 1173.0343, -1338.9305, 14.4799, 0.0000, 0.0000, 359.7998, 0, 0); //phonesign
    saintsExt_Object[33] = CreateDynamicObject(1216, 1173.1743, -1338.1269, 13.5481, 0.0000, 0.0000, 89.9000, 0, 0); //phonebooth1
    saintsExt_Object[34] = CreateDynamicObject(1216, 1173.1722, -1341.2500, 13.5481, 0.0000, 0.0000, 89.9000, 0, 0); //phonebooth1
    saintsExt_Object[35] = CreateDynamicObject(1216, 1173.1794, -1336.5793, 13.5481, 0.0000, 0.0000, 89.9000, 0, 0); //phonebooth1
    saintsExt_Object[36] = CreateDynamicObject(5837, 1178.6048, -1308.8758, 14.3500, 0.0000, 2.0999, 0.0000, 0, 0); //ci_guardhouse1
    saintsExt_Object[37] = CreateDynamicObject(2146, 1144.5295, -1327.5765, 13.0115, 0.0000, 0.0000, 13.0000, 0, 0); //CJ_TROLLY1
    saintsExt_Object[38] = CreateDynamicObject(8674, 1084.1517, -1348.0350, 14.1658, 0.0000, 0.0000, 1.1000, 0, 0); //csrsfence02_lvs
    saintsExt_Object[39] = CreateDynamicObject(955, 1177.0561, -1342.2872, 13.3023, 0.0000, 0.0000, 182.8005, 0, 0); //CJ_EXT_SPRUNK
    saintsExt_Object[40] = CreateDynamicObject(19124, 1161.6047, -1308.0312, 30.9888, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight4
    saintsExt_Object[41] = CreateDynamicObject(1999, 1181.2214, -1308.3697, 12.8627, 0.0000, 0.0000, 268.1997, 0, 0); //officedesk2
    saintsExt_Object[42] = CreateDynamicObject(19999, 1179.6656, -1309.3758, 12.8577, 0.0000, 0.0000, 90.1998, 0, 0); //CutsceneChair2
    saintsExt_Object[43] = CreateDynamicObject(1500, 1178.3487, -1307.3940, 12.9594, 359.3999, 358.2998, 181.2998, 0, 0); //Gen_doorEXT05
    saintsExt_Object[44] = CreateDynamicObject(638, 1179.6418, -1316.7436, 13.7847, 0.0000, 0.0000, 0.0000, 0, 0); //kb_planter+bush
    saintsExt_Object[45] = CreateDynamicObject(638, 1179.6418, -1313.2204, 13.7847, 0.0000, 0.0000, 0.0000, 0, 0); //kb_planter+bush
    saintsExt_Object[46] = CreateDynamicObject(638, 1179.6418, -1330.8762, 13.7847, 0.0000, 0.0000, 0.0000, 0, 0); //kb_planter+bush
    saintsExt_Object[47] = CreateDynamicObject(638, 1179.6418, -1334.0992, 13.7847, 0.0000, 0.0000, 0.0000, 0, 0); //kb_planter+bush
    saintsExt_Object[48] = CreateDynamicObject(1267, 1164.5550, -1368.1706, 33.9449, 0.0000, 0.0000, 353.2984, 0, 0); //BillBd2
    saintsExt_Object[49] = CreateDynamicObject(2942, 1175.0760, -1341.7545, 13.5993, 0.0000, 0.0000, 180.0995, 0, 0); //kmb_atm1
    saintsExt_Object[50] = CreateDynamicObject(9185, 1167.8863, -1369.1590, 40.1318, 0.0000, 0.0000, 98.7998, 0, 0); //vgEastbillbrd07
    saintsExt_Object[51] = CreateDynamicObject(1886, 1182.2679, -1307.2380, 15.8725, 1.7998, 0.0000, 37.4999, 0, 0); //shop_sec_cam
    saintsExt_Object[52] = CreateDynamicObject(19121, 1132.6595, -1334.0472, 13.5783, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    saintsExt_Object[53] = CreateDynamicObject(932, 1144.3900, -1334.2854, 12.6295, 0.0000, 0.0000, 244.1998, 0, 0); //H_WHEELCHAIR
    saintsExt_Object[54] = CreateDynamicObject(3334, 1182.1417, -1348.4123, 13.9623, 0.0000, 0.0000, 0.0000, 0, 0); //BIG_COCK_SIGN
    saintsExt_Object[55] = CreateDynamicObject(1886, 1175.4062, -1341.6656, 18.0289, 22.0000, 360.0000, 136.4002, 0, 0); //shop_sec_cam
    saintsExt_Object[56] = CreateDynamicObject(11738, 1144.3380, -1326.7502, 13.4603, 0.0000, 0.0000, 337.4999, 0, 0); //MedicCase1
    saintsExt_Object[57] = CreateDynamicObject(2886, 1150.0849, -1315.8951, 14.1983, 0.0000, 0.0000, 269.3999, 0, 0); //sec_keypad
    saintsExt_Object[58] = CreateDynamicObject(1886, 1134.5854, -1300.9808, 17.3633, 9.9996, 0.0000, 148.8995, 0, 0); //shop_sec_cam
    saintsExt_Object[59] = CreateDynamicObject(1886, 1149.4510, -1301.8548, 17.3756, 9.9997, 0.0000, 331.5992, 0, 0); //shop_sec_cam
    saintsExt_Object[60] = CreateDynamicObject(3262, 1145.2110, -1295.9554, 11.8908, 0.0000, 0.0000, 176.9006, 0, 0); //privatesign1
    saintsExt_Object[61] = CreateDynamicObject(3035, 1135.1175, -1346.1551, 13.6763, 0.0000, 0.0000, 180.3997, 0, 0); //tmp_bin
    SetTimer("SaintsTextures", 1000, 0);

    saintsExt_Actor[0] = CreateDynamicActor(276, 1144.7080, -1317.9536, 13.5860, 35.5000, true, 100, 0, 0); //Paramedic (Emergency
    ApplyDynamicActorAnimation(saintsExt_Actor[0], "MISC", "IDLE_CHAT_02", 4.0998, 1, 0, 0, 0, 0);
    saintsExt_Actor[1] = CreateDynamicActor(275, 1143.9538, -1316.9332, 13.5923, 207.6000, true, 100, 0, 0); //Paramedic (Emergency
    ApplyDynamicActorAnimation(saintsExt_Actor[1], "PED", "IDLE_GANG1", 4.0998, 1, 0, 0, 0, 0);
    saintsExt_Actor[2] = CreateDynamicActor(71, 1132.7678, -1294.4593, 13.5541, 312.3999, true, 100, 0, 0); //Security Guard
    ApplyDynamicActorAnimation(saintsExt_Actor[2], "PED", "IDLE_HBHB", 4.0998, 1, 0, 0, 0, 0);
    saintsExt_Actor[3] = CreateDynamicActor(71, 1178.4520, -1308.2767, 13.8514, 272.0000, true, 100, 0, 0); //Security Guard
    ApplyDynamicActorAnimation(saintsExt_Actor[3], "DEALER", "DEALER_IDLE", 4.0998, 1, 0, 0, 0, 0);
    saintsExt_Actor[4] = CreateDynamicActor(71, 1172.8570, -1322.2065, 14.9919, 262.7998, true, 100, 0, 0); //Security Guard
    //ApplyDynamicActorAnimation(saintsExt_Actor[4], "DEALER", "DEALER_IDLE", 4.0998, 1, 0, 0, 0, 0);
    //saintsExt_Actor[5] = CreateDynamicActor(308, 1144.5583, -1332.8382, 13.6419, 76.4999, true, 100, 0, 0); //San Fierro Paramedic (dumb whore)
}

fpublic SaintsTextures()
{
    SetDynamicObjectMaterial(saintsExt_Object[54], 0, 5708, "hospital_lawn", "allsaints_law", 0x00000000);
}

hook OnPlayerConnect(playerid)
{
    RemoveBuildingForPlayer(playerid, 1440, 1141.9799, -1346.1099, 13.2656, 0.10); // DYN_BOX_PILE_3
    RemoveBuildingForPlayer(playerid, 1440, 1148.6800, -1385.1899, 13.2656, 0.10); // DYN_BOX_PILE_3
    RemoveBuildingForPlayer(playerid, 617, 1178.5999, -1332.0699, 12.8906, 0.10); // veg_treeb1
    RemoveBuildingForPlayer(playerid, 618, 1177.7299, -1315.6600, 13.2968, 0.10); // veg_treea3
}