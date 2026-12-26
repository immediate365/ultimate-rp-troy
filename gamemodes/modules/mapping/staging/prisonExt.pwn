/*    
      Mapped by Justin Wrzosek for Ultimate Roleplay
      Modular mapping file for Los Santos Correctional Facility mapping
      Only spawns objects in virtual world & interior 0   
*/
#include <YSI_Coding\y_hooks>

hook OnGameModeInit()
{
    new g_Object[230];
    new g_Actor[11];
    g_Object[0] = CreateDynamicObject(19794, 1787.1368, -1565.6800, 11.9687, 0.0000, 0.0000, 0.0000, 0, 0); //no comment
    g_Object[1] = CreateDynamicObject(10832, 1808.1280, -1548.1335, 36.3666, 0.0000, 0.0000, 355.1784, 0, 0); //no comment
    g_Object[2] = CreateDynamicObject(10832, 1783.6870, -1546.1018, 36.3666, 0.0000, 0.0000, 355.8999, 0, 0); //no comment
    g_Object[3] = CreateDynamicObject(3934, 1808.0600, -1547.9803, 37.9780, 0.0000, 0.0000, 85.5951, 0, 0); //no comment
    g_Object[4] = CreateDynamicObject(3934, 1783.6070, -1546.1457, 37.9780, 0.0000, 0.0000, 85.9004, 0, 0); //no comment
    g_Object[5] = CreateDynamicObject(16337, 1796.1468, -1548.4947, 37.8977, 0.0000, 0.0000, 355.5242, 0, 0); //no comment
    g_Object[6] = CreateDynamicObject(2949, 1797.0489, -1547.1217, 37.9560, 0.0000, 0.0000, 264.9765, 0, 0); //no comment
    g_Object[7] = CreateDynamicObject(2921, 1796.5627, -1548.5594, 43.8516, 0.0000, 0.0000, 15.5535, 0, 0); //no comment
    g_Object[8] = CreateDynamicObject(18880, 1796.5826, -1548.5367, 43.9533, 0.0000, 180.0000, 0.0000, 0, 0); //no comment
    g_Object[9] = CreateDynamicObject(2921, 1796.5229, -1548.5594, 43.8316, 0.0000, 0.0000, 217.9028, 0, 0); //no comment
    g_Object[10] = CreateDynamicObject(4106, 1779.7386, -1543.7884, 12.5319, 0.0000, 0.0000, 90.0000, 0, 0); //no comment
    g_Object[11] = CreateDynamicObject(2949, 1771.4726, -1544.3686, 14.0600, 0.0000, 0.0000, 312.5454, 0, 0); //no comment
    g_Object[12] = CreateDynamicObject(1635, 1773.6052, -1541.8962, 15.7700, 0.0000, 0.0000, 310.8999, 0, 0); //nt_aircon1dbl
    g_Object[13] = CreateDynamicObject(2921, 1765.0627, -1550.0489, 17.2304, 0.0000, 0.0000, 336.0498, 0, 0); //no comment
    g_Object[14] = CreateDynamicObject(2921, 1779.6964, -1537.5272, 17.2304, 0.0000, 0.0000, 11.9434, 0, 0); //no comment
    g_Object[15] = CreateDynamicObject(1216, 1766.5799, -1530.3518, 9.6187, 0.0000, 0.0000, 1.3997, 0, 0); //phonebooth1
    g_Object[16] = CreateDynamicObject(19868, 1780.7999, -1530.4753, 16.1417, 0.0000, 0.0000, 356.6000, 0, 0); //MeshFence1
    g_Object[17] = CreateDynamicObject(19868, 1775.6241, -1530.1650, 16.1417, 0.0000, 0.0000, 356.6000, 0, 0); //MeshFence1
    g_Object[18] = CreateDynamicObject(19868, 1765.2983, -1529.8420, 16.1417, 0.0000, 0.0000, 0.5001, 0, 0); //MeshFence1
    g_Object[19] = CreateDynamicObject(19868, 1761.7844, -1529.8674, 16.1417, 0.0000, 0.0000, 0.5001, 0, 0); //MeshFence1
    g_Object[20] = CreateDynamicObject(19868, 1770.4571, -1529.9365, 16.1417, 0.0000, 0.0000, 358.7000, 0, 0); //MeshFence1
    g_Object[21] = CreateDynamicObject(19868, 1756.6477, -1530.3166, 16.1417, 0.0000, 0.0000, 9.4000, 0, 0); //MeshFence1
    g_Object[22] = CreateDynamicObject(19868, 1752.2480, -1530.9183, 18.5618, 0.0000, 0.0000, 6.6999, 0, 0); //MeshFence1
    g_Object[23] = CreateDynamicObject(19868, 1749.6904, -1533.8061, 18.5818, 0.0000, 0.1996, 90.0000, 0, 0); //MeshFence1
    g_Object[24] = CreateDynamicObject(19868, 1749.6904, -1538.9704, 16.1599, 0.0000, 0.1996, 90.0000, 0, 0); //MeshFence1
    g_Object[25] = CreateDynamicObject(19868, 1811.8143, -1532.7015, 16.1417, 0.0000, 0.0000, 357.1000, 0, 0); //MeshFence1
    g_Object[26] = CreateDynamicObject(4690, 1767.9825, -1555.0096, -138.7794, 0.0000, 0.0000, 270.0000, 0, 0); //no comment
    g_Object[27] = CreateDynamicObject(9093, 1790.9945, -1542.0190, 10.3620, 0.0000, 0.0000, 245.6894, 0, 0); //no comment
    g_Object[28] = CreateDynamicObject(2674, 1763.7563, -1536.8304, 9.0530, 0.0000, 0.0000, 0.0000, 0, 0); //PROC_RUBBISH_2
    g_Object[29] = CreateDynamicObject(17897, 1764.1617, -1573.9250, 9.0256, 0.0000, 0.0000, 0.0000, 0, 0); //no comment
    g_Object[30] = CreateDynamicObject(2960, 1780.8719, -1536.5007, 9.8984, 0.0000, 90.0000, 180.0000, 0, 0); //no comment
    g_Object[31] = CreateDynamicObject(2960, 1781.0521, -1531.4007, 9.8781, 0.0000, 90.0000, 180.0000, 0, 0); //no comment
    g_Object[32] = CreateDynamicObject(1624, 1824.4952, -1534.0786, 13.0475, 89.7026, 187.7001, 166.3999, 0, 0); //nt_cablebox1_01
    g_Object[33] = CreateDynamicObject(2948, 1772.5612, -1550.4497, 21.6736, 0.0000, 0.0000, 266.4000, 0, 0); //cr_door_02
    g_Object[34] = CreateDynamicObject(19305, 1781.4350, -1539.7462, 10.3247, 0.0000, 0.0000, 103.4997, 0, 0); //no comment
    g_Object[35] = CreateDynamicObject(19868, 1749.6904, -1544.1550, 16.1779, 0.0000, 0.1996, 90.0000, 0, 0); //MeshFence1
    g_Object[36] = CreateDynamicObject(19868, 1749.6904, -1549.2574, 16.1958, 0.0000, 0.1996, 90.0000, 0, 0); //MeshFence1
    g_Object[37] = CreateDynamicObject(19868, 1749.6904, -1554.4116, 16.2138, 0.0000, 0.1996, 90.0000, 0, 0); //MeshFence1
    g_Object[38] = CreateDynamicObject(19868, 1749.6904, -1559.6059, 16.2320, 0.0000, 0.1996, 90.0000, 0, 0); //MeshFence1
    g_Object[39] = CreateDynamicObject(19868, 1749.6904, -1564.7904, 16.2500, 0.0000, 0.1996, 90.0000, 0, 0); //MeshFence1
    g_Object[40] = CreateDynamicObject(19868, 1749.6302, -1569.9537, 16.2681, 0.0000, 0.1999, 89.3002, 0, 0); //MeshFence1
    g_Object[41] = CreateDynamicObject(19868, 1749.5672, -1575.1269, 16.2861, 0.0000, 0.1999, 89.3002, 0, 0); //MeshFence1
    g_Object[42] = CreateDynamicObject(1499, 1760.0937, -1561.6805, 8.7846, 0.0000, 0.0000, 359.3999, 0, 0); //Gen_doorINT05
    g_Object[43] = CreateDynamicObject(19868, 1749.5732, -1580.3802, 16.3045, 0.0000, 0.1996, 91.0999, 0, 0); //MeshFence1
    g_Object[44] = CreateDynamicObject(19868, 1806.6512, -1532.4039, 16.1417, 0.0000, 0.0000, 356.2001, 0, 0); //MeshFence1
    g_Object[45] = CreateDynamicObject(19868, 1801.4864, -1532.0637, 16.1417, 0.0000, 0.0000, 356.2001, 0, 0); //MeshFence1
    g_Object[46] = CreateDynamicObject(19868, 1796.3208, -1531.7148, 16.1417, 0.0000, 0.0000, 355.4002, 0, 0); //MeshFence1
    g_Object[47] = CreateDynamicObject(19868, 1791.1667, -1531.2840, 16.1417, 0.0000, 0.0000, 355.1000, 0, 0); //MeshFence1
    g_Object[48] = CreateDynamicObject(970, 1803.0881, -1587.6739, 13.5418, 0.0000, 0.0000, 39.9999, 0, 0); //fencesmallb
    g_Object[49] = CreateDynamicObject(19868, 1786.0039, -1530.8414, 16.1417, 0.0000, 0.0000, 355.1000, 0, 0); //MeshFence1
    g_Object[50] = CreateDynamicObject(19868, 1749.5997, -1585.5904, 16.3227, 360.0000, 0.1997, 90.0999, 0, 0); //MeshFence1
    g_Object[51] = CreateDynamicObject(2629, 1757.8839, -1559.4969, 9.0235, 0.0000, 0.0000, 208.6997, 0, 0); //no comment
    g_Object[52] = CreateDynamicObject(2629, 1754.6412, -1560.3653, 9.0235, 0.0000, 0.0000, 180.0000, 0, 0); //no comment
    g_Object[53] = CreateDynamicObject(2628, 1754.0517, -1555.5705, 9.0235, 0.0000, 0.0000, 0.0000, 0, 0); //no comment
    g_Object[54] = CreateDynamicObject(2629, 1756.6700, -1555.4636, 9.0235, 0.0000, 0.0000, 0.0000, 0, 0); //no comment
    g_Object[55] = CreateDynamicObject(2627, 1750.9608, -1560.0224, 9.0008, 0.0000, 0.0000, 138.9994, 0, 0); //gym_treadmill
    g_Object[56] = CreateDynamicObject(1886, 1798.7591, -1576.3507, 16.3467, 13.8999, 0.0000, 109.9999, 0, 0); //shop_sec_cam
    g_Object[57] = CreateDynamicObject(2915, 1750.2801, -1556.0351, 9.1435, 0.0000, 0.0000, 255.5000, 0, 0); //no comment
    g_Object[58] = CreateDynamicObject(2915, 1759.2043, -1555.9626, 9.1435, 0.0000, 0.0000, 90.0000, 0, 0); //no comment
    g_Object[59] = CreateDynamicObject(2916, 1757.1871, -1556.4958, 9.1435, 0.0000, 0.0000, 46.1890, 0, 0); //no comment
    g_Object[60] = CreateDynamicObject(2916, 1756.1134, -1556.4272, 9.1435, 0.0000, 0.0000, 305.0740, 0, 0); //no comment
    g_Object[61] = CreateDynamicObject(970, 1799.9477, -1590.3059, 13.5418, 0.0000, 0.0000, 39.9999, 0, 0); //fencesmallb
    g_Object[62] = CreateDynamicObject(970, 1805.2027, -1584.1688, 13.5621, 0.0000, 0.0000, 77.0997, 0, 0); //fencesmallb
    g_Object[63] = CreateDynamicObject(970, 1806.1201, -1580.1667, 13.5621, 0.0000, 0.0000, 77.0997, 0, 0); //fencesmallb
    g_Object[64] = CreateDynamicObject(19868, 1749.6002, -1587.9730, 16.3309, 360.0000, 0.1997, 90.0999, 0, 0); //MeshFence1
    g_Object[65] = CreateDynamicObject(14437, 1781.2938, -1558.1500, 11.0136, 0.0000, 0.0000, 42.6343, 0, 0); //no comment
    g_Object[66] = CreateDynamicObject(1886, 1760.6881, -1563.4135, 12.5409, 10.0997, 0.0000, 340.3998, 0, 0); //shop_sec_cam
    g_Object[67] = CreateDynamicObject(1886, 1756.1490, -1583.2749, 15.2636, 5.0998, 359.5000, 343.7998, 0, 0); //shop_sec_cam
    g_Object[68] = CreateDynamicObject(2886, 1824.7076, -1533.9787, 14.0447, 0.0000, 0.0000, 71.9002, 0, 0); //prison break entry p
    g_Object[69] = CreateDynamicObject(11474, 1765.9575, -1536.0731, 21.4851, 89.7992, 3.2998, 3.4000, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[69], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[70] = CreateDynamicObject(2949, 1780.0461, -1539.0858, 8.9940, 0.0000, 0.0000, 134.1021, 0, 0); //opened
    g_Object[71] = CreateDynamicObject(1886, 1759.4696, -1554.8387, 12.5355, 10.0998, 0.0000, 304.9996, 0, 0); //shop_sec_cam
    g_Object[72] = 0; //CreateDynamicObject(1775, 1814.5085, -1559.7551, 13.5586, 0.0000, 0.0000, 76.4000, 0, 0); //CJ_SPRUNK1
    g_Object[73] = CreateDynamicObject(19868, 1822.0047, -1542.7618, 16.1417, 0.0000, 0.0000, 253.7001, 0, 0); //MeshFence1
    g_Object[74] = CreateDynamicObject(2673, 1752.6759, -1549.1966, 9.1128, 0.0000, 0.0000, 0.0000, 0, 0); //PROC_RUBBISH_5
    g_Object[75] = CreateDynamicObject(18880, 1768.8946, -1547.4422, 12.2377, 0.0000, 180.0000, 132.8699, 0, 0); //no comment
    g_Object[76] = CreateDynamicObject(18880, 1771.7884, -1545.0343, 12.2377, 0.0000, 180.0000, 132.4658, 0, 0); //no comment
    g_Object[77] = CreateDynamicObject(18880, 1771.6687, -1544.9143, 12.2377, 0.0000, 180.0000, 132.8699, 0, 0); //no comment
    g_Object[78] = CreateDynamicObject(18880, 1769.0146, -1547.5622, 12.2377, 0.0000, 180.0000, 132.8699, 0, 0); //no comment
    g_Object[79] = CreateDynamicObject(8674, 1772.3000, -1551.3044, 10.4940, 0.0000, 180.0000, 132.5803, 0, 0); //no comment
    g_Object[80] = CreateDynamicObject(8674, 1772.3000, -1551.3044, 10.7475, 0.0000, 0.0000, 312.5804, 0, 0); //no comment
    g_Object[81] = CreateDynamicObject(2913, 1754.1938, -1560.9853, 9.9379, 90.0000, 45.0000, 45.0000, 0, 0); //no comment
    g_Object[82] = CreateDynamicObject(2913, 1757.7423, -1560.2369, 9.9280, 90.0000, 59.1375, 59.1375, 0, 0); //no comment
    g_Object[83] = CreateDynamicObject(997, 1750.0714, -1566.8581, 9.3268, 0.0000, 0.0000, 0.0000, 0, 0); //lhouse_barrier3
    g_Object[84] = CreateDynamicObject(3864, 1750.1434, -1536.6678, 14.1272, 0.0000, 0.0000, 180.0000, 0, 0); //no comment
    g_Object[85] = CreateDynamicObject(3864, 1767.9459, -1530.3031, 14.1272, 0.0000, 0.0000, 90.0000, 0, 0); //no comment
    g_Object[86] = CreateDynamicObject(3872, 1756.8208, -1536.6612, 14.9062, 0.0000, 0.0000, 180.0000, 0, 0); //no comment
    g_Object[87] = CreateDynamicObject(3872, 1767.9643, -1536.9753, 14.9062, 0.0000, 0.0000, 90.0000, 0, 0); //no comment
    g_Object[88] = CreateDynamicObject(11474, 1762.4716, -1536.4829, 21.4859, 89.7963, 3.2997, 3.3999, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[88], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[89] = CreateDynamicObject(1370, 1753.5690, -1520.7200, 13.8514, 0.0000, 0.0000, 0.0000, 0, 0); //CJ_FLAME_Drum_(F)
    SetDynamicObjectMaterial(g_Object[89], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[90] = CreateDynamicObject(4141, 1787.7840, -1561.3575, -12.4898, 0.0000, 0.0000, 347.5711, 0, 0); //no comment
    g_Object[91] = CreateDynamicObject(4141, 1787.1804, -1561.6650, -12.1899, 0.0000, 0.0000, 347.5711, 0, 0); //no comment
    g_Object[92] = CreateDynamicObject(4141, 1786.9045, -1561.9873, -12.4898, 0.0000, 0.0000, 347.5711, 0, 0); //no comment
    g_Object[93] = CreateDynamicObject(647, 1777.8343, -1595.1987, 14.2109, 356.8583, 360.0000, 359.1271, 0, 0); //no comment
    g_Object[94] = CreateDynamicObject(647, 1774.8625, -1594.4184, 14.2109, 356.8583, 360.0000, 359.1271, 0, 0); //no comment
    g_Object[95] = CreateDynamicObject(647, 1771.5152, -1593.8182, 14.2109, 356.8583, 360.0000, 359.1271, 0, 0); //no comment
    g_Object[96] = CreateDynamicObject(1257, 1837.5106, -1508.6285, 13.8266, 0.0000, 0.0000, 165.6101, 0, 0); //no comment
    g_Object[97] = CreateDynamicObject(19868, 1758.7115, -1592.8144, 16.3766, 0.0000, 0.1996, 166.1999, 0, 0); //MeshFence1
    g_Object[98] = CreateDynamicObject(970, 1806.5874, -1578.1416, 13.5621, 0.0000, 0.0000, 77.0997, 0, 0); //fencesmallb
    g_Object[99] = CreateDynamicObject(1216, 1812.1396, -1564.4094, 13.1568, 0.0000, 0.0000, 36.9841, 0, 0); //no comment
    g_Object[100] = CreateDynamicObject(1216, 1811.4598, -1564.9294, 13.1568, 0.0000, 0.0000, 36.9841, 0, 0); //no comment
    g_Object[101] = CreateDynamicObject(1280, 1809.9420, -1566.9010, 12.8718, 0.0000, 0.0000, 129.5245, 0, 0); //no comment
    g_Object[102] = CreateDynamicObject(970, 1807.0565, -1576.1156, 13.5621, 0.0000, 0.0000, 77.0997, 0, 0); //fencesmallb
    g_Object[103] = CreateDynamicObject(970, 1804.3767, -1571.5107, 13.5621, 0.0000, 0.0000, 168.0997, 0, 0); //fencesmallb
    g_Object[104] = CreateDynamicObject(18880, 1804.4150, -1571.4669, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[105] = CreateDynamicObject(19868, 1824.0290, -1535.8216, 16.1417, 0.0000, 0.0000, 253.7001, 0, 0); //MeshFence1
    g_Object[106] = CreateDynamicObject(19868, 1823.0493, -1539.1745, 16.1417, 0.0000, 0.0000, 253.7001, 0, 0); //MeshFence1
    g_Object[107] = CreateDynamicObject(19121, 1807.5666, -1572.6352, 13.7038, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    g_Object[108] = CreateDynamicObject(1886, 1800.8447, -1580.5061, 16.3052, 10.0999, 0.0000, 42.5998, 0, 0); //shop_sec_cam
    g_Object[109] = CreateDynamicObject(17969, 1749.8730, -1544.5594, 11.6531, 0.0000, 0.0000, 179.8997, 0, 0); //hub_graffitti
    g_Object[110] = CreateDynamicObject(717, 1817.7927, -1555.0566, 12.6794, 0.0000, 0.0000, 345.2687, 0, 0); //no comment
    g_Object[111] = CreateDynamicObject(1280, 1807.5699, -1568.8437, 12.8718, 0.0000, 0.0000, 129.5245, 0, 0); //no comment
    g_Object[112] = CreateDynamicObject(19626, 1755.0428, -1531.4681, 10.2131, 0.0000, 0.0000, 0.0000, 0, 0); //Spade1
    g_Object[113] = CreateDynamicObject(1892, 1798.2237, -1578.1899, 13.0804, 0.0000, 0.0000, 281.8999, 0, 0); //security_gatsh
    g_Object[114] = CreateDynamicObject(18880, 1806.3747, -1572.0095, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[115] = CreateDynamicObject(18880, 1807.4184, -1574.1252, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[116] = CreateDynamicObject(18880, 1806.9593, -1576.1684, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[117] = CreateDynamicObject(18880, 1806.5415, -1578.1787, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[118] = CreateDynamicObject(18880, 1806.1068, -1580.2041, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[119] = CreateDynamicObject(18880, 1805.6274, -1582.2412, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[120] = CreateDynamicObject(18880, 1805.2076, -1584.2412, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[121] = CreateDynamicObject(18880, 1804.7475, -1586.2412, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[122] = CreateDynamicObject(18880, 1798.2779, -1591.5992, 14.4076, 0.0000, 180.0000, 310.7041, 0, 0); //no comment
    g_Object[123] = CreateDynamicObject(18880, 1796.3050, -1591.1097, 14.3977, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[124] = CreateDynamicObject(18880, 1794.2810, -1590.6485, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[125] = CreateDynamicObject(18880, 1792.1501, -1590.2624, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[126] = CreateDynamicObject(18880, 1790.1833, -1589.8597, 14.4076, 0.0000, 180.0000, 348.8041, 0, 0); //no comment
    g_Object[127] = CreateDynamicObject(19868, 1822.1706, -1533.2237, 16.1417, 0.0000, 0.0000, 357.1000, 0, 0); //MeshFence1
    g_Object[128] = CreateDynamicObject(19868, 1816.9768, -1532.9637, 16.1417, 0.0000, 0.0000, 357.1000, 0, 0); //MeshFence1
    g_Object[129] = CreateDynamicObject(19868, 1818.6866, -1545.1103, 16.1417, 0.0000, 0.0000, 176.8000, 0, 0); //MeshFence1
    g_Object[130] = CreateDynamicObject(19868, 1752.1644, -1591.2043, 16.3532, 0.0000, 0.1996, 166.1999, 0, 0); //MeshFence1
    g_Object[131] = CreateDynamicObject(19868, 1757.0041, -1592.3962, 16.3705, 0.0000, 0.1996, 166.1999, 0, 0); //MeshFence1
    g_Object[132] = CreateDynamicObject(1886, 1813.8548, -1562.0954, 16.3477, 4.9998, 360.0000, 145.1997, 0, 0); //shop_sec_cam
    g_Object[133] = CreateDynamicObject(1886, 1779.9140, -1537.5139, 12.4840, 16.4999, 0.0000, 291.9998, 0, 0); //shop_sec_cam
    g_Object[134] = CreateDynamicObject(970, 1796.2679, -1591.1529, 13.5418, 0.0000, 0.0000, 348.0000, 0, 0); //fencesmallb
    g_Object[135] = CreateDynamicObject(970, 1792.1993, -1590.2895, 13.5418, 0.0000, 0.0000, 348.0000, 0, 0); //fencesmallb
    g_Object[136] = CreateDynamicObject(970, 1788.1396, -1589.4282, 13.5418, 0.0000, 0.0000, 348.0000, 0, 0); //fencesmallb
    g_Object[137] = CreateDynamicObject(640, 1798.0134, -1600.7397, 13.7335, 0.0000, 0.0000, 267.3002, 0, 0); //kb_planter+bush2
    g_Object[138] = CreateDynamicObject(640, 1810.7331, -1587.4110, 13.7335, 0.0000, 0.0000, 359.9002, 0, 0); //kb_planter+bush2
    g_Object[139] = CreateDynamicObject(3279, 1787.0633, -1566.2889, 21.8076, 0.0000, 0.0000, 11.6000, 0, 0); //a51_spottower
    g_Object[140] = CreateDynamicObject(358, 1788.4403, -1568.2413, 39.1189, 356.3999, 12.7999, 21.2000, 0, 0); //sniper
    g_Object[141] = CreateDynamicObject(19836, 1750.8227, -1557.3513, 9.0530, 0.0000, 0.0000, 0.0000, 0, 0); //BloodPool1
    g_Object[142] = CreateDynamicObject(19121, 1808.9077, -1591.7862, 13.4638, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    g_Object[143] = CreateDynamicObject(19121, 1800.7607, -1598.7591, 13.5738, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    g_Object[144] = CreateDynamicObject(19425, 1822.6418, -1537.3197, 12.5193, 0.0000, 0.4000, 79.1000, 0, 0); //speed_bump01
    g_Object[145] = CreateDynamicObject(2745, 1806.0865, -1596.1289, 14.1925, 0.0000, 0.0000, 0.0000, 0, 0); //CJ_STAT_3
    g_Object[146] = CreateDynamicObject(19868, 1777.2309, -1588.1538, 21.1266, 0.0000, 0.1997, 191.0997, 0, 0); //MeshFence1
    g_Object[147] = CreateDynamicObject(19868, 1781.0709, -1587.4040, 21.1403, 0.0000, 0.1997, 191.0997, 0, 0); //MeshFence1
    g_Object[148] = CreateDynamicObject(19868, 1785.5898, -1585.2397, 21.1573, 0.0000, 0.1996, 220.3011, 0, 0); //MeshFence1
    g_Object[149] = CreateDynamicObject(19868, 1789.4825, -1581.8022, 21.1755, 360.0000, 0.1996, 222.6012, 0, 0); //MeshFence1
    g_Object[150] = CreateDynamicObject(19868, 1793.3779, -1578.4270, 21.1935, 0.0000, 0.1996, 220.3011, 0, 0); //MeshFence1
    g_Object[151] = CreateDynamicObject(19868, 1797.3325, -1575.0692, 21.2117, 0.0000, 0.1996, 220.3011, 0, 0); //MeshFence1
    g_Object[152] = CreateDynamicObject(19868, 1804.5959, -1568.7900, 21.2451, 0.0000, 0.1996, 221.2011, 0, 0); //MeshFence1
    g_Object[153] = CreateDynamicObject(19868, 1801.3187, -1571.6573, 21.2299, 0.0000, 0.1996, 221.2011, 0, 0); //MeshFence1
    g_Object[154] = CreateDynamicObject(19868, 1807.6413, -1564.7152, 21.2632, 0.0000, 0.1996, 244.8016, 0, 0); //MeshFence1
    g_Object[155] = CreateDynamicObject(19868, 1809.8331, -1560.0677, 21.2810, 0.0000, 0.1996, 244.8016, 0, 0); //MeshFence1
    g_Object[156] = CreateDynamicObject(335, 1754.6456, -1561.1035, 8.9926, 90.0000, 42.5246, 42.5246, 0, 0); //knifecur
    g_Object[157] = CreateDynamicObject(982, 1762.5544, -1545.7547, 14.7417, 0.0000, 0.0000, 270.0999, 0, 0); //fenceshit
    g_Object[158] = CreateDynamicObject(2886, 1770.1732, -1545.6417, 15.5473, 0.0000, 0.0000, 226.5997, 0, 0); //sec_keypad
    g_Object[159] = CreateDynamicObject(1214, 1753.2174, -1545.6844, 12.8696, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[160] = CreateDynamicObject(1214, 1753.2174, -1545.6844, 11.7095, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[161] = CreateDynamicObject(1214, 1753.2174, -1545.6844, 10.5495, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[162] = CreateDynamicObject(1214, 1753.2174, -1545.6844, 9.4495, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[163] = CreateDynamicObject(1214, 1753.2174, -1545.6844, 8.2895, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[164] = CreateDynamicObject(1214, 1764.7900, -1545.6844, 12.8696, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[165] = CreateDynamicObject(1214, 1764.7900, -1545.6844, 11.7292, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[166] = CreateDynamicObject(1214, 1764.7900, -1545.6844, 10.5795, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[167] = CreateDynamicObject(1214, 1764.7900, -1545.6844, 9.4195, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[168] = CreateDynamicObject(1214, 1764.7900, -1545.6844, 8.4792, 0.0000, 0.0000, 0.0000, 0, 0); //bollard
    g_Object[169] = CreateDynamicObject(19942, 1750.4880, -1544.7585, 15.7412, 316.7998, 0.0000, 186.4994, 0, 0); //PoliceRadio1
    g_Object[170] = CreateDynamicObject(3819, 1773.3791, -1532.6494, 9.7229, 0.0000, 0.0000, 87.5000, 0, 0); //bleacher_SFSx
    g_Object[171] = CreateDynamicObject(988, 1781.0566, -1533.8581, 9.1814, 0.0000, 0.0000, 88.8000, 0, 0); //ws_apgate
    SetDynamicObjectMaterial(g_Object[171], 0, 10806, "airfence_sfse", "ws_leccyfncesign", 0x00000000);
    g_Object[172] = CreateDynamicObject(1216, 1765.3287, -1530.3823, 9.6187, 0.0000, 0.0000, 1.3997, 0, 0); //phonebooth1
    g_Object[173] = CreateDynamicObject(1216, 1764.2065, -1530.4095, 9.6187, 0.0000, 0.0000, 1.3997, 0, 0); //phonebooth1
    g_Object[174] = CreateDynamicObject(2949, 1781.3928, -1539.5205, 8.9940, 0.0000, 0.0000, 187.9022, 0, 0); //no comment
    g_Object[175] = CreateDynamicObject(2237, 1750.9034, -1535.0631, 10.8990, 358.3999, 0.0000, 139.6000, 0, 0); //CJ_SHOVEL2
    g_Object[176] = CreateDynamicObject(901, 1751.7298, -1532.2917, 5.9453, 0.0000, 0.4000, 63.5995, 0, 0); //searock05
    g_Object[177] = CreateDynamicObject(947, 1754.2667, -1545.6584, 11.2054, 0.0000, 0.0000, 269.5000, 0, 0); //bskballhub_lax01
    g_Object[178] = CreateDynamicObject(1892, 1772.1556, -1548.9525, 9.0240, 0.0000, 0.0000, 42.4999, 0, 0); //security_gatsh
    g_Object[179] = CreateDynamicObject(947, 1763.8269, -1545.7513, 11.2054, 0.0000, 0.0000, 92.0000, 0, 0); //bskballhub_lax01
    g_Object[180] = CreateDynamicObject(2008, 1802.3022, -1586.3879, 13.3121, 0.0000, 0.0000, 221.8999, 0, 0); //officedesk1
    g_Object[181] = CreateDynamicObject(1886, 1813.9361, -1538.9869, 16.2961, 17.3999, 0.0000, 100.3998, 0, 0); //shop_sec_cam
    g_Object[182] = CreateDynamicObject(19124, 1801.7889, -1547.2873, 38.2070, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight4
    g_Object[183] = CreateDynamicObject(19124, 1790.4492, -1547.2873, 38.2070, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight4
    g_Object[184] = CreateDynamicObject(1886, 1785.7961, -1538.0759, 12.4055, 17.3999, 0.0000, 100.6996, 0, 0); //shop_sec_cam
    g_Object[185] = 0; //CreateDynamicObject(2942, 1815.1124, -1557.7275, 13.1478, 0.0000, 0.0000, 73.5998, 0, 0); //kmb_atm1
    g_Object[186] = CreateDynamicObject(1688, 1781.2949, -1585.1374, 22.9333, 0.0000, 0.0000, 206.5000, 0, 0); //gen_roofbit2
    g_Object[187] = CreateDynamicObject(1688, 1806.4830, -1559.8841, 22.9333, 0.0000, 0.0000, 246.0000, 0, 0); //gen_roofbit2
    g_Object[188] = CreateDynamicObject(1687, 1796.4427, -1572.6357, 22.7416, 0.0000, 0.0000, 224.5000, 0, 0); //gen_roofbit1
    g_Object[189] = CreateDynamicObject(1500, 1799.0687, -1586.2629, 13.2966, 0.0000, 0.0000, 222.5000, 0, 0); //Gen_doorEXT05
    g_Object[190] = CreateDynamicObject(5837, 1800.2197, -1587.1883, 14.7346, 0.0000, 0.0000, 41.0000, 0, 0); //ci_guardhouse1
    g_Object[191] = CreateDynamicObject(976, 1824.6148, -1533.9426, 12.7104, 0.0000, 0.0000, 254.2996, 0, 0); //phils_compnd_gate
    g_Object[192] = CreateDynamicObject(2356, 1801.2137, -1586.1894, 13.3093, 0.0000, 0.0000, 184.1997, 0, 0); //police_OFF_CHAIR
    g_Object[193] = CreateDynamicObject(1886, 1784.8995, -1594.1610, 16.4368, 10.0999, 0.0000, 42.5998, 0, 0); //shop_sec_cam
    g_Object[194] = CreateDynamicObject(19868, 1781.0842, -1533.6025, 16.1417, 0.0000, 0.0000, 267.5002, 0, 0); //MeshFence1
    g_Object[195] = CreateDynamicObject(997, 1754.3446, -1566.8581, 9.3268, 0.0000, 0.0000, 0.0000, 0, 0); //lhouse_barrier3
    g_Object[196] = CreateDynamicObject(997, 1758.8343, -1566.8581, 9.3268, 0.0000, 0.0000, 0.0000, 0, 0); //lhouse_barrier3
    g_Object[197] = CreateDynamicObject(19868, 1752.2562, -1561.4968, 16.2353, 0.0000, 0.1996, 178.2998, 0, 0); //MeshFence1
    g_Object[198] = CreateDynamicObject(19868, 1757.4133, -1561.6505, 16.2532, 0.0000, 0.1996, 178.2998, 0, 0); //MeshFence1
    g_Object[199] = CreateDynamicObject(19868, 1756.7342, -1589.5080, 15.9883, 0.0000, 0.1997, 94.9998, 0, 0); //MeshFence1
    g_Object[200] = CreateDynamicObject(19868, 1752.2535, -1582.2768, 16.0209, 360.0000, 0.1996, 167.5001, 0, 0); //MeshFence1
    g_Object[201] = CreateDynamicObject(19868, 1757.2827, -1583.3900, 16.0387, 360.0000, 0.1996, 167.5001, 0, 0); //MeshFence1
    g_Object[202] = CreateDynamicObject(19868, 1813.8581, -1535.8502, 16.1919, 0.0000, 0.0000, 268.5000, 0, 0); //MeshFence1
    g_Object[203] = CreateDynamicObject(3864, 1797.3160, -1531.9863, 14.1272, 0.0000, 0.0000, 83.5998, 0, 0); //no comment
    g_Object[204] = CreateDynamicObject(3864, 1749.9759, -1561.8297, 14.1272, 0.0000, 0.0000, 126.5997, 0, 0); //no comment
    g_Object[205] = CreateDynamicObject(19868, 1749.6904, -1533.8159, 16.2219, 0.0000, 0.1996, 90.0000, 0, 0); //MeshFence1
    g_Object[206] = CreateDynamicObject(19868, 1752.2480, -1530.9183, 16.2518, 0.0000, 0.0000, 6.6999, 0, 0); //MeshFence1
    g_Object[207] = CreateDynamicObject(19868, 1767.2724, -1548.1330, 21.9004, 0.0000, 0.1996, 40.9001, 0, 0); //MeshFence1
    g_Object[208] = CreateDynamicObject(19868, 1772.8983, -1543.2612, 21.8745, 0.0000, 0.1996, 40.9001, 0, 0); //MeshFence1
    g_Object[209] = CreateDynamicObject(19868, 1770.0858, -1545.6955, 21.8875, 0.0000, 0.1996, 40.9001, 0, 0); //MeshFence1
    g_Object[210] = CreateDynamicObject(19121, 1818.1436, -1552.4267, 13.2636, 0.0000, 0.0000, 0.0000, 0, 0); //BollardLight1
    g_Object[211] = CreateDynamicObject(19173, 1760.8457, -1561.8504, 11.4961, 359.5000, 0.1998, 359.5000, 0, 0); //SAMPPicture2
    SetDynamicObjectMaterialText(g_Object[211], 0, "VISITOR ACCESS", OBJECT_MATERIAL_SIZE_256x128, "Franklin Gothic Medium", 26, 1, 0xFFA9A9A9, 0x00000000, 1);
    g_Object[212] = CreateDynamicObject(3350, 1824.2847, -1533.7934, 12.4405, 0.0000, 0.0000, 272.3000, 0, 0); //torino_mic
    g_Object[213] = CreateDynamicObject(1892, 1760.3261, -1562.1694, 9.0243, 0.0000, 0.0000, 0.0000, 0, 0); //security_gatsh
    g_Object[214] = CreateDynamicObject(18244, 1754.5555, -1561.4157, 13.6305, 89.0002, 179.5998, 180.0000, 0, 0); //cuntw_stwnmotsign1
    SetDynamicObjectMaterial(g_Object[214], 0, 4020, "fighot", "Parking2_LAe2", 0x00000000);
    g_Object[215] = CreateDynamicObject(1886, 1768.5422, -1549.4068, 12.3938, 13.4999, 0.0000, 312.0997, 0, 0); //shop_sec_cam
    g_Object[216] = CreateDynamicObject(976, 1822.5534, -1541.2808, 12.7104, 0.0000, 0.0000, 252.4996, 0, 0); //opened
    g_Object[217] = CreateDynamicObject(10252, 1820.9822, -1549.1108, 14.2189, 0.0000, 0.0000, 254.6000, 0, 0); //china_town_gateb
    g_Object[218] = CreateDynamicObject(11474, 1758.7393, -1536.9248, 21.4866, 89.7972, 3.2998, 3.3997, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[218], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[219] = CreateDynamicObject(11474, 1754.9271, -1537.3731, 21.4873, 89.7963, 3.2998, 3.3997, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[219], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[220] = CreateDynamicObject(11474, 1756.2075, -1548.2354, 21.5262, 89.7963, 3.2998, 3.3998, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[220], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[221] = CreateDynamicObject(11474, 1762.1060, -1547.5405, 21.5250, 89.7953, 3.2996, 3.3997, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[221], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[222] = CreateDynamicObject(11474, 1761.4068, -1541.6239, 21.5037, 89.7953, 3.2997, 3.3998, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[222], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[223] = CreateDynamicObject(11474, 1756.1038, -1542.2476, 21.5048, 89.7972, 3.2998, 3.3999, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[223], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[224] = CreateDynamicObject(11474, 1768.6477, -1540.7727, 21.5022, 89.7963, 3.2997, 3.3997, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[224], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[225] = CreateDynamicObject(11474, 1771.9075, -1534.2495, 21.4798, 89.8002, 3.3000, 3.4000, 0, 0); //des_swtfence2
    SetDynamicObjectMaterial(g_Object[225], 0, 19297, "matlights", "invisible", 0x00000000);
    g_Object[226] = CreateDynamicObject(1624, 1824.4952, -1534.0786, 13.0475, 89.7026, 187.7000, 166.4001, 0, 0); //nt_cablebox1_01
    g_Object[227] = CreateObject(18661, 1749.8078, -1553.0969, 11.0630, 0.0000, 359.7999, 180.2003); //SprayTag3
    g_Object[228] = CreateObject(18663, 1759.1888, -1530.1357, 11.4931, 0.0000, 0.0000, 96.1000); //SprayTag5
    g_Object[229] = CreateObject(1525, 1774.1129, -1530.3531, 12.1424, 0.0000, 0.0000, 87.9000); //tag_kilo
    
    g_Actor[0] = CreateActor(71, 1750.4416, -1544.6446, 15.0477, 267.9999); //Security Guard
    ApplyActorAnimation(g_Actor[0], "PED", "PHONE_TALK", 4.0998, 1, 0, 0, 0, 0);
    g_Actor[1] = CreateActor(71, 1798.2829, -1576.7008, 14.0902, 291.5999); //Security Guard
    ApplyActorAnimation(g_Actor[1], "DEALER", "DEALER_IDLE", 4.0998, 1, 0, 0, 0, 0);
    g_Actor[2] = CreateActor(71, 1788.4310, -1568.0500, 38.8857, 228.0000); //Security Guard
    ApplyActorAnimation(g_Actor[2], "SHOP", "SHP_GUN_AIM", 4.0998, 1, 0, 0, 0, 0);
    g_Actor[3] = CreateActor(108, 1761.5666, -1530.7408, 9.8429, 168.8000); //Los Santos Vagos
    ApplyActorAnimation(g_Actor[3], "GANGS", "LEANIDLE", 4.0998, 1, 0, 0, 0, 0);
    g_Actor[4] = CreateActor(71, 1758.2447, -1566.1961, 10.1629, 172.1999); //Security Guard
    ApplyActorAnimation(g_Actor[4], "PED", "IDLE_HBHB", 4.0998, 1, 0, 0, 0, 0);
    g_Actor[5] = CreateActor(102, 1756.5943, -1560.5926, 10.0326, 17.8999); //Balla
    ApplyActorAnimation(g_Actor[5], "PLAYIDLES", "STRETCH", 4.0998, 1, 0, 0, 0, 0);
    g_Actor[6] = CreateActor(105, 1772.5190, -1543.4394, 10.0326, 83.4999); //Grove Street Familie
    ApplyActorAnimation(g_Actor[6], "PED", "IDLE_HBHB", 4.0998, 1, 0, 0, 0, 0);
    g_Actor[7] = CreateActor(114, 1766.6467, -1530.7237, 9.8730, 4.5998); //Varios Los Aztecas
    ApplyActorAnimation(g_Actor[7], "PED", "PHONE_TALK", 4.0998, 1, 0, 0, 0, 0);
    g_Actor[8] = CreateActor(71, 1768.6447, -1549.5816, 10.0330, 128.5999); //Security Guard
    ApplyActorAnimation(g_Actor[8], "DEALER", "DEALER_IDLE", 4.0999, 1, 0, 0, 0, 0);
    g_Actor[9] = CreateActor(293, 1750.1555, -1557.8833, 10.0327, 288.7000); //Jeffery "OG Loc" Mar
    ApplyActorAnimation(g_Actor[9], "CRACK", "CRCKIDLE1", 4.0998, 1, 0, 0, 0, 0);
    g_Actor[10] = CreateActor(71, 1802.3292, -1584.9061, 14.3049, 336.6997); //Security Guard
    ApplyActorAnimation(g_Actor[10], "BAR", "BARMAN_IDLE", 4.0998, 1, 0, 0, 0, 0);
}

hook OnPlayerConnect(playerid)
{
    RemoveBuildingForPlayer(playerid, 1308, 1811.9799, -1582.2500, 12.8671, 0.10); // telgrphpole02
    RemoveBuildingForPlayer(playerid, 1308, 1822.1600, -1543.7900, 12.6328, 0.10); // telgrphpole02
    RemoveBuildingForPlayer(playerid, 647, 1781.3800, -1596.3399, 14.2109, 0.10); // new_bushsm
    RemoveBuildingForPlayer(playerid, 700, 1799.1600, -1596.5400, 13.4453, 0.10); // sm_veg_tree6
    RemoveBuildingForPlayer(playerid, 647, 1799.4799, -1594.4100, 14.5468, 0.10); // new_bushsm
    RemoveBuildingForPlayer(playerid, 647, 1800.2900, -1598.2900, 14.6250, 0.10); // new_bushsm
    RemoveBuildingForPlayer(playerid, 647, 1801.8800, -1592.4499, 14.4140, 0.10); // new_bushsm
    RemoveBuildingForPlayer(playerid, 1216, 1805.4100, -1600.4599, 13.2265, 0.10); // phonebooth1
    RemoveBuildingForPlayer(playerid, 1216, 1806.3900, -1599.6199, 13.2265, 0.10); // phonebooth1
    RemoveBuildingForPlayer(playerid, 647, 1805.6300, -1589.9699, 14.5468, 0.10); // new_bushsm
    RemoveBuildingForPlayer(playerid, 1216, 1807.3800, -1598.7800, 13.2265, 0.10); // phonebooth1
    RemoveBuildingForPlayer(playerid, 700, 1807.4699, -1590.4799, 13.4453, 0.10); // sm_veg_tree6
    RemoveBuildingForPlayer(playerid, 1216, 1808.3800, -1597.9200, 13.2265, 0.10); // phonebooth1
    RemoveBuildingForPlayer(playerid, 1216, 1809.3399, -1597.0899, 13.2265, 0.10); // phonebooth1
    RemoveBuildingForPlayer(playerid, 647, 1808.8699, -1591.0500, 14.4609, 0.10); // new_bushsm
    RemoveBuildingForPlayer(playerid, 4000, 1787.1300, -1565.6800, 11.9687, 0.10); // twintjail2_LAn
    RemoveBuildingForPlayer(playerid, 4080, 1787.1300, -1565.6800, 11.9687, 0.10); // LOD Model of twintjail2_LAn
    RemoveBuildingForPlayer(playerid, 647, 1818.9499, -1547.4499, 14.1640, 0.10); // new_bushsm
}