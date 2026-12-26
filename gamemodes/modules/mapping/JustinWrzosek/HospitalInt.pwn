/*    
      Mapped by Justin Wrzosek for Ultimate Roleplay
      Modular mapping file for All Saints Exterior mapping
      Spawns objects in ALL virtual worlds with interior 12
*/
#include <YSI_Coding\y_hooks>

new hospitalInt_Object[154];
new hospitalInt_Actor[6];

hook OnGameModeInit()
{
    hospitalInt_Object[0] = CreateDynamicObject(4023, 1346.0693, -1112.2768, 1021.3726, 0.0000, 0.0000, 0.0000, -1, 12); //newdbbuild_lan04
    hospitalInt_Object[1] = CreateDynamicObject(4023, 1346.0693, -1112.2768, 1021.3726, 0.0000, 0.0000, 0.0000, -1, 12); //newdbbuild_lan04
    hospitalInt_Object[2] = CreateDynamicObject(19464, 1329.5095, -1123.9062, 1034.5008, 0.0000, 0.0000, 270.5999, -1, 12); //wall104
    hospitalInt_Object[3] = CreateDynamicObject(18070, 1334.8304, -1115.1737, 1032.5893, 0.0000, 0.0000, 269.7999, -1, 12); //GAP_COUNTER
    hospitalInt_Object[4] = CreateDynamicObject(19464, 1326.4282, -1121.0904, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[5] = CreateDynamicObject(19464, 1326.4177, -1115.1582, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[6] = CreateDynamicObject(19464, 1329.3253, -1106.3448, 1034.5008, 0.0000, 0.0000, 270.5999, -1, 12); //wall104
    hospitalInt_Object[7] = CreateDynamicObject(19464, 1326.4282, -1121.0904, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[8] = CreateDynamicObject(2948, 1326.4936, -1114.3170, 1032.0166, 0.0000, 0.0000, 0.0000, -1, 12); //cr_door_02
    hospitalInt_Object[9] = CreateDynamicObject(2948, 1326.5102, -1116.2386, 1032.0157, 0.0000, 0.0000, 180.9002, -1, 12); //cr_door_02
    hospitalInt_Object[10] = CreateDynamicObject(14412, 1330.1324, -1114.8985, 1041.4288, 0.0000, 0.0000, 0.0000, -1, 12); //Carter_drugfloor
    hospitalInt_Object[11] = CreateDynamicObject(19465, 1332.4331, -1120.7740, 1034.5024, 0.0000, 0.0000, 0.0999, -1, 12); //wall105
    hospitalInt_Object[12] = 0;//CreateDynamicObject(1500, 1338.2889, -1114.2308, 1031.9488, 0.0000, 0.0000, 270.0999, -1, 12); //Gen_doorEXT05 TODO: closed
    hospitalInt_Object[13] = CreateDynamicObject(2201, 1336.7170, -1113.2181, 1033.0532, 0.0000, 0.0000, 269.5000, -1, 12); //PRINTER_1
    hospitalInt_Object[14] = CreateDynamicObject(19464, 1335.2812, -1118.6949, 1034.5008, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[15] = CreateDynamicObject(19464, 1326.4282, -1121.0904, 1039.6130, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[16] = CreateDynamicObject(19464, 1335.5013, -1111.6307, 1034.5008, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[17] = CreateDynamicObject(2774, 1338.2893, -1112.3387, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[18] = CreateDynamicObject(19464, 1329.3253, -1106.3448, 1039.6136, 0.0000, 0.0000, 270.5999, -1, 12); //wall104
    hospitalInt_Object[19] = CreateDynamicObject(19464, 1329.5095, -1123.9062, 1039.5952, 0.0000, 0.0000, 270.5999, -1, 12); //wall104
    hospitalInt_Object[20] = CreateDynamicObject(19465, 1332.4331, -1109.3282, 1034.5024, 0.0000, 0.0000, 0.0000, -1, 12); //wall105
    hospitalInt_Object[21] = CreateDynamicObject(2774, 1338.2893, -1118.1097, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[22] = CreateDynamicObject(19464, 1335.2712, -1112.2113, 1039.6229, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[23] = CreateDynamicObject(19464, 1335.2915, -1112.2113, 1034.5008, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[24] = CreateDynamicObject(19464, 1335.2812, -1117.9244, 1034.5008, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[25] = CreateDynamicObject(19464, 1335.2812, -1117.9244, 1039.6048, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[26] = CreateDynamicObject(19464, 1326.4282, -1109.2541, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[27] = CreateDynamicObject(2606, 1334.8326, -1112.3623, 1034.6468, 18.7999, 0.0000, 0.0000, -1, 12); //CJ_POLICE_COUNTER2
    hospitalInt_Object[28] = CreateDynamicObject(638, 1329.5168, -1123.3070, 1032.8010, 0.0000, 0.0000, 270.2000, -1, 12); //kb_planter+bush
    hospitalInt_Object[29] = CreateDynamicObject(2008, 1333.1186, -1115.4929, 1032.3121, 0.0000, 0.0000, 90.3999, -1, 12); //officedesk1
    hospitalInt_Object[30] = CreateDynamicObject(2774, 1332.2186, -1123.6728, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[31] = CreateDynamicObject(3657, 1327.0583, -1109.6047, 1032.6317, 0.0000, 0.0000, 90.9000, -1, 12); //airseata_LAS
    hospitalInt_Object[32] = CreateDynamicObject(19464, 1332.4299, -1109.3089, 1039.6229, 0.0000, 0.0000, 180.0000, -1, 12); //wall104
    hospitalInt_Object[33] = CreateDynamicObject(19464, 1332.4299, -1120.7718, 1039.6025, 0.0000, 0.0000, 180.0000, -1, 12); //wall104
    hospitalInt_Object[34] = CreateDynamicObject(19464, 1326.4282, -1121.0904, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[35] = CreateDynamicObject(2948, 1326.4936, -1114.3170, 1032.0166, 0.0000, 0.0000, 0.0000, -1, 12); //cr_door_02
    hospitalInt_Object[36] = CreateDynamicObject(2948, 1326.5102, -1116.2386, 1032.0157, 0.0000, 0.0000, 180.9002, -1, 12); //cr_door_02
    hospitalInt_Object[37] = CreateDynamicObject(14412, 1330.1324, -1114.8985, 1041.4288, 0.0000, 0.0000, 0.0000, -1, 12); //Carter_drugfloor
    hospitalInt_Object[38] = CreateDynamicObject(2774, 1326.1971, -1118.1385, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[39] = CreateDynamicObject(2774, 1326.1872, -1112.5891, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[40] = CreateDynamicObject(2774, 1326.7778, -1123.9698, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[41] = CreateDynamicObject(2774, 1326.7778, -1106.5482, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[42] = CreateDynamicObject(11737, 1331.8332, -1115.1958, 1032.0802, 0.0000, 0.0000, 270.1997, -1, 12); //RockstarMat1
    hospitalInt_Object[43] = CreateDynamicObject(19464, 1326.4282, -1115.6007, 1039.6230, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[44] = CreateDynamicObject(19464, 1326.4282, -1109.3104, 1039.6024, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[45] = CreateDynamicObject(1808, 1337.8044, -1116.8707, 1032.1876, 0.0000, 0.0000, 236.0997, -1, 12); //CJ_WATERCOOLER2
    hospitalInt_Object[46] = CreateDynamicObject(2199, 1335.1025, -1117.9587, 1031.2718, 0.0000, 0.0000, 181.0001, -1, 12); //MED_OFFICE6_MC_1
    hospitalInt_Object[47] = CreateDynamicObject(19464, 1338.3044, -1115.9062, 1039.5826, 0.0000, 0.0000, 180.0000, -1, 12); //wall104
    hospitalInt_Object[48] = CreateDynamicObject(19465, 1338.3127, -1115.0062, 1034.5024, 0.0000, 0.0000, 0.0000, -1, 12); //wall105
    hospitalInt_Object[49] = 0;//CreateDynamicObject(1500, 1332.4143, -1108.5494, 1031.9488, 0.0000, 0.0000, 270.0999, -1, 12); //Gen_doorEXT05 TODO: closed
    hospitalInt_Object[50] = CreateDynamicObject(19464, 1335.2812, -1118.6949, 1039.6025, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[51] = CreateDynamicObject(19464, 1343.4327, -1120.9084, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[52] = CreateDynamicObject(1523, 1332.4326, -1121.5345, 1031.9527, 0.0000, 0.0000, 90.5998, -1, 12); //Gen_doorEXT10
    hospitalInt_Object[53] = CreateDynamicObject(1523, 1340.3745, -1112.2429, 1032.0527, 0.0000, 0.0000, 0.6000, -1, 12); //Gen_doorEXT10
    hospitalInt_Object[54] = CreateDynamicObject(2774, 1332.2186, -1106.8083, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[55] = CreateDynamicObject(2774, 1332.2186, -1123.6728, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[56] = CreateDynamicObject(19464, 1341.2032, -1117.9122, 1034.5008, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[57] = CreateDynamicObject(19464, 1343.4327, -1108.5769, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[58] = CreateDynamicObject(19464, 1343.4327, -1126.8319, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[59] = CreateDynamicObject(19464, 1332.7170, -1126.2580, 1034.5008, 0.0000, 0.0000, 181.5995, -1, 12); //wall104
    hospitalInt_Object[60] = CreateDynamicObject(19464, 1332.7170, -1126.2580, 1039.6025, 0.0000, 0.0000, 181.5995, -1, 12); //wall104
    hospitalInt_Object[61] = CreateDynamicObject(19464, 1343.4327, -1126.8319, 1039.6025, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[62] = CreateDynamicObject(19464, 1343.4327, -1120.9084, 1039.6025, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[63] = CreateDynamicObject(19464, 1341.2032, -1117.9122, 1039.6025, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[64] = CreateDynamicObject(1997, 1338.2469, -1126.7463, 1032.1140, 0.0000, 0.0000, 181.2998, -1, 12); //hos_trolley
    hospitalInt_Object[65] = CreateDynamicObject(1997, 1342.3126, -1127.1224, 1032.1140, 0.0000, 0.0000, 212.9001, -1, 12); //hos_trolley
    hospitalInt_Object[66] = CreateDynamicObject(1997, 1334.0528, -1127.1457, 1032.1140, 0.0000, 0.0000, 121.7994, -1, 12); //hos_trolley
    hospitalInt_Object[67] = CreateDynamicObject(19903, 1341.5041, -1128.2480, 1032.0732, 0.0000, 0.0000, 101.1001, -1, 12); //MechanicComputer1
    hospitalInt_Object[68] = CreateDynamicObject(3383, 1340.8254, -1120.9597, 1032.0074, 0.0000, 0.0000, 317.2000, -1, 12); //a51_labtable1_
    hospitalInt_Object[69] = CreateDynamicObject(19903, 1333.0782, -1125.6330, 1032.0732, 0.0000, 0.0000, 1.7001, -1, 12); //MechanicComputer1
    hospitalInt_Object[70] = CreateDynamicObject(19465, 1341.1313, -1112.2346, 1034.5924, 0.0000, 0.0000, 270.3999, -1, 12); //wall105
    hospitalInt_Object[71] = CreateDynamicObject(3467, 1331.6112, -1111.9665, 1032.8017, 0.0000, 0.0000, 307.6000, -1, 12); //vegstreetsign1
    hospitalInt_Object[72] = CreateDynamicObject(2687, 1332.2705, -1118.8636, 1033.3050, 0.0000, 0.0000, 271.4002, -1, 12); //CJ_food_post3
    hospitalInt_Object[73] = CreateDynamicObject(1893, 1333.3907, -1113.6490, 1042.1384, 0.0000, 0.0000, 0.0000, -1, 12); //shoplight1
    hospitalInt_Object[74] = CreateDynamicObject(1893, 1333.3907, -1116.6604, 1042.0782, 0.0000, 0.0000, 0.0000, -1, 12); //shoplight1
    hospitalInt_Object[75] = CreateDynamicObject(1893, 1329.1079, -1116.6604, 1042.0981, 0.0000, 0.0000, 0.0000, -1, 12); //shoplight1
    hospitalInt_Object[76] = CreateDynamicObject(1893, 1329.1079, -1113.6579, 1042.0283, 0.0000, 0.0000, 0.0000, -1, 12); //shoplight1
    hospitalInt_Object[77] = CreateDynamicObject(1893, 1329.1079, -1109.2351, 1042.0882, 0.0000, 0.0000, 0.0000, -1, 12); //shoplight1
    hospitalInt_Object[78] = CreateDynamicObject(1893, 1329.1079, -1120.6390, 1042.1284, 0.0000, 0.0000, 0.0000, -1, 12); //shoplight1
    hospitalInt_Object[79] = CreateDynamicObject(1546, 1336.5432, -1117.1118, 1033.1750, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_PINT_GLASS
    hospitalInt_Object[80] = CreateDynamicObject(19464, 1338.3044, -1115.9062, 1039.5826, 0.0000, 0.0000, 180.0000, -1, 12); //wall104
    hospitalInt_Object[81] = CreateDynamicObject(19464, 1341.2032, -1112.2113, 1039.5649, 0.0000, 0.0000, 270.0000, -1, 12); //wall104
    hospitalInt_Object[82] = CreateDynamicObject(19464, 1343.4327, -1115.0478, 1039.6014, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[83] = CreateDynamicObject(2774, 1343.7297, -1112.3387, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[84] = CreateDynamicObject(19464, 1329.1788, -1103.2683, 1034.5008, 0.0000, 0.0000, 359.2000, -1, 12); //wall104
    hospitalInt_Object[85] = CreateDynamicObject(19464, 1329.1788, -1103.2683, 1039.6236, 0.0000, 0.0000, 359.2000, -1, 12); //wall104
    hospitalInt_Object[86] = CreateDynamicObject(19464, 1343.4327, -1115.0478, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[87] = CreateDynamicObject(19464, 1343.4327, -1108.5769, 1039.5902, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[88] = CreateDynamicObject(19464, 1343.4327, -1102.6643, 1034.5008, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[89] = CreateDynamicObject(19464, 1343.4327, -1102.6643, 1039.5625, 0.0000, 0.0000, 0.0000, -1, 12); //wall104
    hospitalInt_Object[90] = CreateDynamicObject(2774, 1343.7297, -1105.4687, 1033.0804, 0.0000, 0.0000, 0.0000, -1, 12); //CJ_AIRP_PILLARS
    hospitalInt_Object[91] = CreateDynamicObject(19273, 1332.3679, -1110.3518, 1033.5754, 0.0000, 0.0000, 269.5999, -1, 12); //KeypadNonDynamic
    hospitalInt_Object[92] = CreateDynamicObject(11747, 1332.9830, -1116.9947, 1033.1650, 0.0000, 0.0000, 0.0000, -1, 12); //Bandage1
    hospitalInt_Object[93] = CreateDynamicObject(11747, 1332.9830, -1117.0849, 1033.1650, 0.0000, 0.0000, 0.0000, -1, 12); //Bandage1
    hospitalInt_Object[94] = CreateDynamicObject(11747, 1332.9830, -1117.0349, 1033.2452, 0.0000, 0.0000, 0.0000, -1, 12); //Bandage1
    hospitalInt_Object[95] = CreateDynamicObject(11736, 1332.8574, -1116.7287, 1033.1247, 0.0000, 0.0000, 299.7000, -1, 12); //MedicalSatchel1
    hospitalInt_Object[96] = CreateDynamicObject(11729, 1342.1523, -1117.5449, 1032.0577, 0.0000, 0.0000, 180.7996, -1, 12); //GymLockerClosed1
    hospitalInt_Object[97] = CreateDynamicObject(11729, 1341.4914, -1117.5531, 1032.0577, 0.0000, 0.0000, 180.7996, -1, 12); //GymLockerClosed1
    hospitalInt_Object[98] = CreateDynamicObject(11730, 1340.8354, -1117.5642, 1032.0577, 0.0000, 0.0000, 180.3000, -1, 12); //GymLockerOpen1
    hospitalInt_Object[99] = CreateDynamicObject(11729, 1340.2026, -1117.5720, 1032.0577, 0.0000, 0.0000, 180.7996, -1, 12); //GymLockerClosed1
    hospitalInt_Object[100] = CreateDynamicObject(19804, 1341.7573, -1117.2717, 1033.0935, 16.5998, 0.0000, 0.0000, -1, 12); //Padlock1
    hospitalInt_Object[101] = CreateDynamicObject(19825, 1341.2539, -1117.7596, 1036.0152, 0.0000, 0.0000, 179.7003, -1, 12); //SprunkClock1
    hospitalInt_Object[102] = CreateDynamicObject(2858, 1339.4497, -1113.4438, 1032.9149, 0.0000, 0.0000, 144.3002, -1, 12); //gb_kitchtakeway03
    hospitalInt_Object[103] = CreateDynamicObject(638, 1329.4599, -1106.9106, 1032.8010, 0.0000, 0.0000, 270.2000, -1, 12); //kb_planter+bush
    hospitalInt_Object[104] = CreateDynamicObject(11711, 1326.5284, -1115.2600, 1034.7750, 0.0000, 0.0000, 270.7000, -1, 12); //ExitSign1
    hospitalInt_Object[105] = CreateDynamicObject(19944, 1341.0948, -1120.5439, 1033.0672, 0.0000, 0.0000, 48.2000, -1, 12); //BodyBag1
    hospitalInt_Object[106] = CreateDynamicObject(19836, 1341.6821, -1121.7237, 1033.0749, 0.0000, 0.0000, 82.2998, -1, 12); //BloodPool1
    hospitalInt_Object[107] = CreateDynamicObject(2256, 1329.5439, -1106.4786, 1034.9060, 0.0000, 0.0000, 0.4000, -1, 12); //Frame_Clip_3
    hospitalInt_Object[108] = CreateDynamicObject(2258, 1329.5367, -1123.7700, 1034.6456, 0.0000, 0.0000, 180.6004, -1, 12); //Frame_Clip_5
    hospitalInt_Object[109] = CreateDynamicObject(11738, 1337.9610, -1126.1136, 1032.4686, 0.0000, 0.0000, 273.2000, -1, 12); //MedicCase1
    hospitalInt_Object[110] = CreateDynamicObject(10149, 1340.1362, -1100.9527, 1033.5968, 0.0000, 0.0000, 0.0000, -1, 12); //bombdoor02
    hospitalInt_Object[111] = CreateDynamicObject(2994, 1342.5625, -1125.2175, 1032.5832, 0.0000, 0.0000, 148.6997, -1, 12); //kmb_trolley
    hospitalInt_Object[112] = CreateDynamicObject(2994, 1339.6883, -1127.9339, 1032.5832, 0.0000, 0.0000, 88.0997, -1, 12); //kmb_trolley
    hospitalInt_Object[113] = CreateDynamicObject(2994, 1335.7705, -1127.8031, 1032.5832, 0.0000, 0.0000, 88.0997, -1, 12); //kmb_trolley
    hospitalInt_Object[114] = CreateDynamicObject(11711, 1332.5539, -1120.8216, 1034.6556, 0.0000, 0.0000, 89.6997, -1, 12); //ExitSign1
    hospitalInt_Object[115] = CreateDynamicObject(996, 1334.6534, -1125.0539, 1036.9709, 0.0000, 0.0000, 359.7998, -1, 12); //lhouse_barrier1
    hospitalInt_Object[116] = CreateDynamicObject(956, 1335.9549, -1111.0860, 1032.4681, 0.0000, 0.0000, 179.4001, -1, 12); //CJ_EXT_CANDY
    hospitalInt_Object[117] = CreateDynamicObject(997, 1333.9245, -1106.8266, 1032.0184, 0.0000, 0.0000, 359.5000, -1, 12); //lhouse_barrier3
    hospitalInt_Object[118] = CreateDynamicObject(997, 1338.2705, -1110.1772, 1032.0184, 0.0000, 0.0000, 88.4999, -1, 12); //lhouse_barrier3
    hospitalInt_Object[119] = CreateDynamicObject(11721, 1327.0959, -1112.6328, 1032.6706, 0.0000, 0.0000, 90.5000, -1, 12); //Radiator1
    hospitalInt_Object[120] = CreateDynamicObject(1775, 1334.5113, -1111.1937, 1033.1922, 0.0000, 0.0000, 181.8997, -1, 12); //CJ_SPRUNK1
    hospitalInt_Object[121] = CreateDynamicObject(11711, 1332.5437, -1109.3072, 1034.7163, 0.0000, 0.0000, 270.8999, -1, 12); //ExitSign1
    hospitalInt_Object[122] = CreateDynamicObject(19916, 1343.1219, -1113.7281, 1031.9758, 0.0000, 0.0000, 270.1997, -1, 12); //CutsceneFridge1
    hospitalInt_Object[123] = CreateDynamicObject(1969, 1339.4250, -1113.4509, 1032.6146, 0.0000, 0.0000, 46.8000, -1, 12); //dinerseat_3
    hospitalInt_Object[124] = CreateDynamicObject(19927, 1342.9244, -1115.1357, 1032.0655, 0.0000, 0.0000, 0.0000, -1, 12); //MKWorkTop3
    hospitalInt_Object[125] = CreateDynamicObject(11738, 1341.7353, -1117.5013, 1034.1501, 0.0000, 0.0000, 0.0000, -1, 12); //MedicCase1
    hospitalInt_Object[126] = CreateDynamicObject(1781, 1343.2867, -1113.6899, 1034.1855, 0.0000, 0.0000, 297.6997, -1, 12); //MED_TV_1
    hospitalInt_Object[127] = CreateDynamicObject(1782, 1333.9980, -1112.8435, 1033.1904, 0.0000, 0.0000, 33.3000, -1, 12); //MED_VIDEO_2
    hospitalInt_Object[128] = CreateDynamicObject(19903, 1334.9051, -1112.6993, 1031.9248, 0.0000, 358.6000, 269.7000, -1, 12); //MechanicComputer1
    hospitalInt_Object[129] = CreateDynamicObject(19273, 1338.2430, -1116.1158, 1033.5754, 0.0000, 0.0000, 269.5999, -1, 12); //KeypadNonDynamic
    hospitalInt_Object[130] = CreateDynamicObject(19273, 1338.3830, -1116.1196, 1033.5754, 0.0000, 0.0000, 89.0997, -1, 12); //KeypadNonDynamic
    hospitalInt_Object[131] = CreateDynamicObject(19273, 1332.5279, -1110.3736, 1033.5754, 0.0000, 0.0000, 92.9999, -1, 12); //KeypadNonDynamic
    hospitalInt_Object[132] = CreateDynamicObject(3785, 1343.2209, -1123.4144, 1034.8564, 0.0000, 0.0000, 184.8995, -1, 12); //bulkheadlight
    hospitalInt_Object[133] = CreateDynamicObject(3785, 1343.2091, -1126.9200, 1034.8564, 0.0000, 0.0000, 184.8995, -1, 12); //bulkheadlight
    hospitalInt_Object[134] = CreateDynamicObject(3785, 1340.0836, -1128.3321, 1034.8564, 0.0000, 0.0000, 93.5996, -1, 12); //bulkheadlight
    hospitalInt_Object[135] = CreateDynamicObject(3785, 1336.0251, -1128.3226, 1034.8564, 0.0000, 0.0000, 89.7997, -1, 12); //bulkheadlight
    hospitalInt_Object[136] = CreateDynamicObject(3785, 1333.0007, -1127.8172, 1034.8564, 0.0000, 0.0000, 358.1994, -1, 12); //bulkheadlight
    hospitalInt_Object[137] = CreateDynamicObject(3785, 1332.9127, -1125.5614, 1034.8564, 0.0000, 0.0000, 358.1994, -1, 12); //bulkheadlight
    hospitalInt_Object[138] = CreateDynamicObject(19157, 1335.1750, -1115.1778, 1032.7242, 0.0000, 0.0000, 0.0000, -1, 12); //MetalLightBars1
    hospitalInt_Object[139] = CreateDynamicObject(11743, 1342.9814, -1114.5649, 1032.9211, 0.0000, 0.0000, 274.5999, -1, 12); //MCoffeeMachine1
    hospitalInt_Object[140] = CreateDynamicObject(2991, 1339.5383, -1126.1971, 1036.5555, 0.0000, 0.0000, 0.0000, -1, 12); //imy_bbox
    hospitalInt_Object[141] = CreateDynamicObject(1421, 1335.6062, -1125.8098, 1036.8509, 0.0000, 0.0000, 0.0000, -1, 12); //DYN_BOXES
    hospitalInt_Object[142] = CreateDynamicObject(3785, 1333.7956, -1118.9184, 1034.8564, 0.0000, 0.0000, 266.9996, -1, 12); //bulkheadlight
    hospitalInt_Object[143] = CreateDynamicObject(3785, 1336.0898, -1118.8979, 1034.8564, 0.0000, 0.0000, 266.9996, -1, 12); //bulkheadlight
    hospitalInt_Object[144] = CreateDynamicObject(19813, 1326.5571, -1111.5637, 1032.4245, 0.0000, 0.0000, 89.7997, -1, 12); //ElectricalOutlet1
    hospitalInt_Object[145] = CreateDynamicObject(1428, 1342.8393, -1124.3923, 1033.5758, 0.9998, 0.0000, 247.0999, -1, 12); //DYN_LADDER
    hospitalInt_Object[146] = CreateDynamicObject(3657, 1327.1507, -1121.0517, 1032.5616, 0.0000, 0.0000, 89.5001, -1, 12); //airseata_LAS
    hospitalInt_Object[147] = CreateDynamicObject(11713, 1327.0808, -1118.1396, 1033.7218, 0.0000, 0.0000, 0.0000, -1, 12); //FireExtPanel1
    hospitalInt_Object[148] = CreateDynamicObject(2686, 1331.8785, -1107.6396, 1033.4354, 0.0000, 0.0000, 359.8999, -1, 12); //CJ_food_post2
    hospitalInt_Object[149] = CreateDynamicObject(3386, 1343.6196, -1122.3443, 1031.5849, 0.0000, 0.0000, 359.7999, -1, 12); //a51_srack2_
    hospitalInt_Object[150] = CreateDynamicObject(1500, 1338.2889, -1114.2308, 1031.9488, 0.0000, 0.0000, 172.1997, -1, 12); //opened
    hospitalInt_Object[151] = CreateDynamicObject(1500, 1332.4143, -1108.5494, 1031.9488, 0.0000, 0.0000, 185.8999, -1, 12); //opened
    hospitalInt_Object[152] = CreateDynamicObject(19464, 1340.8208, -1121.0334, 1034.8933, 271.7000, 129.1999, 180.0000, -1, 12); //wall104
    hospitalInt_Object[153] = CreateDynamicObject(19464, 1332.4299, -1115.0155, 1036.2739, 271.7000, 0.0000, 180.0000, -1, 12); //wall104
    SetTimer("HospitalTextures", 1000, 0);

    hospitalInt_Actor[0] = CreateDynamicActor(71, 1334.8631, -1113.8636, 1033.0849, 0.0000, true, 100, -1, 12); //Security Guard
    ApplyDynamicActorAnimation(hospitalInt_Actor[0], "WUZI", "WUZI_STAND_LOOP", 4.0998, 1, 0, 0, 0, 0);
    hospitalInt_Actor[1] = CreateDynamicActor(308, 1334.0179, -1115.2705, 1033.0849, 89.0000, true, 100, -1, 12); //San Fierro Paramedic
    ApplyDynamicActorAnimation(hospitalInt_Actor[1], "BAR", "BARMAN_IDLE", 4.0998, 1, 0, 0, 0, 0);
    hospitalInt_Actor[2] = CreateDynamicActor(70, 1341.5849, -1120.1086, 1033.0850, 128.8998, true, 100, -1, 12); //Scientist
    ApplyDynamicActorAnimation(hospitalInt_Actor[2], "BD_FIRE", "WASH_UP", 4.0999, 1, 0, 0, 0, 0);
    hospitalInt_Actor[3] = CreateDynamicActor(137, 1338.2889, -1126.8043, 1033.0849, 0.0000, true, 100, -1, 12); //Homeless
    ApplyDynamicActorAnimation(hospitalInt_Actor[3], "CRACK", "CRCKIDLE1", 4.0998, 1, 0, 0, 0, 0);
    hospitalInt_Actor[4] = CreateDynamicActor(275, 1337.8232, -1108.1413, 1033.0849, 106.0998, true, 100, -1, 12); //Paramedic (Emergency
    ApplyDynamicActorAnimation(hospitalInt_Actor[4], "MISC", "IDLE_CHAT_02", 4.0998, 1, 0, 0, 0, 0);
    hospitalInt_Actor[5] = CreateDynamicActor(276, 1336.9969, -1108.6174, 1033.0849, 294.2000, true, 100, -1, 12); //Paramedic (Emergency
    ApplyDynamicActorAnimation(hospitalInt_Actor[5], "COP_AMBIENT", "COPLOOK_THINK", 4.0998, 1, 0, 0, 0, 0);
}

fpublic HospitalTextures()
{
    SetDynamicObjectMaterial(hospitalInt_Object[71], 0, 8035, "vgsshospshop", "hosp_sign01b", 0x00000000);
    SetDynamicObjectMaterial(hospitalInt_Object[152], 0, 19297, "matlights", "invisible", 0x00000000);
    SetDynamicObjectMaterial(hospitalInt_Object[153], 0, 19297, "matlights", "invisible", 0x00000000);
}

