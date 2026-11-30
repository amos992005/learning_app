/**
 * Complete, verified 11-character YouTube videoId lookup tables for all 8 official
 * Technion YouTube playlists used in the Semester 1 EE learning platform (391 videos total).
 *
 * Used by `videoResolver.ts` to produce direct, clean single-video embed URLs:
 *   https://www.youtube.com/embed/${videoId}?playsinline=1&rel=0
 * completely eliminating YouTube Error 153 caused by playlist-series embeds.
 *
 * Regenerate/verify via: `python3 scripts/fetch_playlist_video_ids.py`
 */

export const YOUTUBE_PLAYLIST_VIDEO_IDS: Record<string, readonly string[]> = {
  // אלגברה 1מ' — פרופ' דוד צ'ילג (53 videos, 0-based index 0..52 = Lectures 01..53)
  PL3FE95A15AFC19789: [
    'kTSZuTX0zng', // 01
    '3nTrfk5Lqgs', // 02
    'TcQlWuXw-iE', // 03
    'AruwNkNbMzU', // 04
    'ofJxSvJfg40', // 05
    '_bRviQLeKrI', // 06
    'hlG2hbKa72E', // 07
    'UBMS357KQt8', // 08
    '3bKjgt8NAqw', // 09
    '2UQKIDW8uik', // 10
    '0ikjyF9hrUc', // 11
    '-ckv1-1Wn-0', // 12
    'HCJYsBYarCE', // 13
    '5XLGVK-KN6A', // 14
    'o1FyYq5Pz30', // 15
    '4PU-8gjM6-I', // 16
    'WKiOxONwr_I', // 17
    'kCpEgCq57iY', // 18
    'cK_yC_xZkbM', // 19
    '-CEh_LUZOEo', // 20
    'h1AFw8gr3Ms', // 21
    'cquilSmTsow', // 22
    'A1hIpR1o1gk', // 23
    'Mp6RhJKvtGk', // 24
    'F1r298E43_0', // 25
    'YSto-FaZ7vY', // 26
    'H5hIgSDwCPE', // 27
    '4vNiv9CHlHo', // 28
    'cxJFxLAsXyg', // 29
    'Y9ontsfOLj4', // 30
    '8AdFfMg2r4E', // 31
    'dXXeVbXocFI', // 32
    '6-HN9Xk1v7k', // 33
    'uoDRPREfgkg', // 34
    'AZEcQSq4FNU', // 35
    'qggxyrasUP8', // 36
    'PnupvfZFGG0', // 37
    '-BaAqCdjw70', // 38
    'Q7zqNzuYJzo', // 39
    '5t7SWmLrNP4', // 40
    'q9yIOQR-CSg', // 41
    'nASBnK_B3Ps', // 42
    'IfQu6P2JBUE', // 43
    'wV8iA-7uHA0', // 44
    'FmZ1fbNm65Y', // 45
    'qg9I7zmMcMM', // 46
    'XoMEi0l9VKY', // 47
    '2XBefTV3_5M', // 48
    'RyGGUJskZ0A', // 49
    'aY5l8p8KM0o', // 50
    'ZWwr9VmFXu8', // 51
    'jQCWB2QjvgQ', // 52
    'ZPUeztKjyLE', // 53
  ],

  // אלגברה 1מ' תרגולים — ד"ר עליזה מלק (33 videos, 0-based index 0..32 = Tutorials 01..33)
  PLC29CB5253267E4F0: [
    'XSU8B2J15BQ', // 01
    'zYw1o7xCA0k', // 02
    'qrJd_wzOqJc', // 03
    '4hRKUqBk7D8', // 04
    'xueNPfMJck0', // 05
    'QkwhbicP0FM', // 06
    'Sn4qupsx9ns', // 07
    'PaiC70vUxjc', // 08
    'EmgsdIZsTFw', // 09
    'NCVzDP1ompE', // 10
    'cfKwPOV5oUY', // 11
    'uLz792YUCXk', // 12
    'pU8-oGfiRvc', // 13
    'GcTVlN47OlE', // 14
    'xjaekqAA870', // 15
    'JTgxW0gVOrQ', // 16
    'gsflZhG8Kjo', // 17
    'JBeAXUIMUoo', // 18
    'FJfHhoLnKoY', // 19
    'nZtOje6z_FI', // 20
    'aK7MB4OIuYc', // 21
    '6M7Ra7LSIko', // 22
    'XjhkYSspfQY', // 23
    'szaIWjk878k', // 24
    '2tIv17zO1gY', // 25
    '2VoqzbEm_YI', // 26
    'YBKhR9f6ipQ', // 27
    'YhKAwpnv3Gg', // 28
    'qSoDVfbFmh4', // 29
    '_G6fUt8JMfw', // 30
    'ui13GNYovuo', // 31
    'CnWcXAuP7m4', // 32
    '9ashQS_n9eE', // 33
  ],

  // חדו"א 1ת' — פרופ' אביב צנזור (58 videos, 0-based index 0..57 = Lectures 01..58)
  PLF11B3F0849F4A503: [
    'kFlHwC7epHM', // 01
    'kh_1eSwXKjc', // 02
    'G8Iix4YDqqc', // 03
    'gBM42bNcSmQ', // 04
    'h4HZuUGDd6o', // 05
    'Hu6MOVUwUGE', // 06
    'tQRtHDYSV3w', // 07
    'euTW5bOp1yU', // 08
    'xhZoA1lcB20', // 09
    'cM_Iz8QrEPY', // 10
    'JcyOyBNqHM8', // 11
    'VH6j1ZOxFI4', // 12
    'JpyLkWkUJow', // 13
    '0prjWHc72h0', // 14
    'wYJK7zjJUlY', // 15
    '6hizDUyJdSg', // 16
    'WkbOav7ldsE', // 17
    'vT5VFFTac4U', // 18
    '6ZrH0S7V3gk', // 19
    'GCwY3oypV6Y', // 20
    'g4igEF6RmMU', // 21
    'w05ejujCaRc', // 22
    'cMlxXtLqEiE', // 23
    'vXLD3bnHw-A', // 24
    'YV-b1ISGySo', // 25
    'T6o7rgpWgMk', // 26
    'pjJOZbyVgoo', // 27
    '6edc2fBObIg', // 28
    'EQOnLU9lcCY', // 29
    '6zuP1Vym02k', // 30
    '5pygyNfvtYI', // 31
    'tHgOtwJbaBs', // 32
    'eUVRjl243E4', // 33
    'rT-54F6ut0I', // 34
    'SMxRRyK-wfs', // 35
    'Tm8RhqR7i8M', // 36
    'IrROSJesTFU', // 37
    'w0F0d-C66dM', // 38
    'W2LM_lMWbdM', // 39
    'ysIhRpbZSjg', // 40
    'uMqYtRxIn5k', // 41
    'jEopGAn4J1o', // 42
    'TzTRml1HH4U', // 43
    '28r9MinEg5E', // 44
    'p7W3f_k64j4', // 45
    'obzNL68KFNk', // 46
    'vswPAr9M4HY', // 47
    'yONrpJJczQM', // 48
    'UmFafHvAWOM', // 49
    'gM8Kzoqgr_A', // 50
    'oKoekBt2Rrg', // 51
    'qxJmFL2msj4', // 52
    'Cqzk7XRPAoc', // 53
    'HeIlgFSXTeY', // 54
    '0zEtS8lMuPU', // 55
    'LRp965APW2Y', // 56
    'jXRRyZ72WL4', // 57
    'McUXlEgnDFo', // 58
  ],

  // חדו"א 1ת' תרגולים — עופר מרמור (44 videos, 0-based index 0..43 = Tutorials 01..44)
  'PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl': [
    'WiGZ6yrovvw', // 01
    '9kaMITn0Jik', // 02
    'g5OTCpEQggo', // 03
    'FIs9lEHUCJE', // 04
    'FtNMb3D5A7g', // 05
    '-weSQEW9qp8', // 06
    'D_LRIE_3asQ', // 07
    'V86perrgqpc', // 08
    'Tw3WNIscqfU', // 09
    'cRpTBrJsvKM', // 10
    'X3_KJPIxUKo', // 11
    'HdEgC8AGZTI', // 12
    'W85hpbYOQNY', // 13
    'T2DBAfKqnR0', // 14
    'L69VfSVwqC4', // 15
    'seRn951Y1hQ', // 16
    'vsDiPQSWePc', // 17
    'STF0ofkX_b8', // 18
    'Y4P4ueYTDXk', // 19
    'HkAO4XpiEVU', // 20
    'rgIGy7pAv_0', // 21
    '2YfZRfq9Cpk', // 22
    'QeOAiiBwpDw', // 23
    '4cimxGfsoWw', // 24
    '8Y50MRMgZl0', // 25
    'omAcQ4PZsSg', // 26
    'ASrWP-qs1qA', // 27
    'yUdO7sF8Rus', // 28
    'I2pAGsDV9vg', // 29
    '8iyCDqH8jDc', // 30
    'jybpY5DcMhU', // 31
    'sQvJLphmjsE', // 32
    'MLNLnqP0pyk', // 33
    'D6ziZ-5nFqs', // 34
    'xReGr0j_pL4', // 35
    'VLCMfV4YgOw', // 36
    'oi1Wz32Mf0o', // 37
    'QXcj7fFf3yQ', // 38
    'u3tLd9YuSNs', // 39
    'rBY863D6xSk', // 40
    'Joq36Iompgw', // 41
    '8wIchom6CWg', // 42
    '_ZiSDDPreNQ', // 43
    'XYJy6tO2Ric', // 44
  ],

  // מבוא למדמ"ח ב-C — פרופ' ראובן בר-יהודה (87 videos, 0-based index 0..86 = Units 1.1..11.6)
  PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf: [
    'Yhj_9p6bmn4', // 1.1
    'GMYgwbSV2Fc', // 1.2
    '0FiN4V7GWck', // 1.3
    'tvnFJ-AZaXQ', // 1.4
    '4XgtEk2GNoQ', // 1.5
    'NmEZ3AWcfuA', // 1.6
    'b2bTK0N_c3A', // 1.7
    '73zpOx2b0DU', // 1.8
    'h_CzuZLGfrE', // 2.1
    'iqAd84kHSr0', // 2.2
    'fqIKpMwOWfs', // 2.3
    'LusqxYONDAc', // 2.4
    'NRA72H-CoEc', // 3.1
    '-AS5vVTyPu0', // 3.2
    'QZMpLd5GpmA', // 3.3
    'sVshL6rbuRs', // 3.4
    '9zu5PjqS_IE', // 3.5
    'mc-SBgKkeWQ', // 3.6
    '8Oi3Lua_WvU', // 3.7
    'v2aw3Vy29yw', // 3.8
    'T491dB6D4MM', // 3.9
    'ooBNiA3RGBI', // 3.10
    'yiBZGdh6CEY', // 3.11
    '_XydgSByR08', // 3.12
    'lYKw9CCaMhk', // 4.1
    'X9rB3Yem_eY', // 4.2
    'BY0rFDiptUU', // 4.3
    'cpfU5EcZ28w', // 4.4
    '3LhIcjXYCW8', // 4.5
    'djkv6vMMWvU', // 4.6
    'ewyPiCmlaVk', // 4.7
    'iAO9CqeA784', // 4.8
    'V75zPcISAxY', // 4.9
    'YkinUDwqq00', // 4.10
    'yDby9tL_NgU', // 4.11
    'yUNLbUSNhKA', // 4.12
    'lxHhjiwrVCk', // 5.1
    'FYdYqjuPiaM', // 5.2
    'fuYUTaUGSNc', // 5.3
    'F_OTmkm9pgM', // 5.4
    '6SZzde_ES-I', // 6.1
    'SJQjArcBmR8', // 6.2
    'MVU8VY0D01A', // 6.3
    'GHtmBigdXCY', // 6.4
    '1oPDHPMNltQ', // 6.5
    'UkGC2as4VlU', // 6.6
    'RFmmbYUtHO4', // 6.7
    '5TnNgafwp8k', // 6.8
    'YC4oJ7ju1C0', // 7.1
    'Tq5VzXTfDQo', // 7.2
    'wCeQkZXB65I', // 7.3
    'TxQRK8Q4LlY', // 7.4
    'BQp6C57gziQ', // 7.5
    'UIBwkQqMvr0', // 7.6
    'yPJPB8oBBGA', // 7.7
    'veNk9xs2gVU', // 7.8
    'l30TDefxSB0', // 7.9
    '-egAFHgNgUY', // 7.10
    'fesEA8KbT2s', // 8.1
    'Ji0g021P7aw', // 8.2
    'm9S7kiECyxE', // 8.3
    '6Vw2C2Fbx04', // 8.4
    '0yNvcBfcPeY', // 8.5
    'MovJ6uLvkew', // 8.6
    'diKTf96keJ8', // 8.7
    'szqpRK4fnas', // 9.1
    'tRwDNWq7yTg', // 9.2
    'iquWrpKcQ_U', // 9.3
    'CY95OEATHMo', // 9.4
    'hlxDF8iYe18', // 9.5
    'VzO4Jbw3m1M', // 9.6
    'jWqu9Ot9j-Q', // 9.7
    'x2QZhyd3Xu4', // 10.1
    'Nzym94FexaI', // 10.2
    '6BDzG2886mc', // 10.3
    'B9CqNc_HVs0', // 10.4
    'LjZ6ICHU8SE', // 10.5
    'VZHfrSPcc08', // 10.6
    'djXOhxL3y7o', // 10.7
    'oZ82h4x4Ul0', // 10.8
    'v4uapdhmw4M', // 10.9
    'YDerw5rjL48', // 11.1
    'TFwKpm_KNe4', // 11.2
    'omP36qnlhCc', // 11.3
    'kxWwI010BYY', // 11.4
    'CnEHbWivaYE', // 11.5
    'crFSm3aNIR8', // 11.6
  ],

  // מבוא למדמ"ח תרגולים — נג'יב נבוואני (30 videos, index 0 = Intro & Admin, 1..29 = Tutorials 01..29)
  'PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE': [
    '6udYRWHOvUU', // Intro & Admin (index 0)
    'DC2XIOG1YfA', // 01
    'PjTWvi0_SAk', // 02
    'L3pBP1MmED0', // 03
    '3p5W9AsbeG0', // 04
    'qZQ2qW_0gII', // 05
    'e6RnJCHrlDg', // 06
    'PrDu-n8cL4w', // 07
    'Y3J2vlzWWB0', // 08
    '7_WvQb3Zgj0', // 09
    'PbuKMncgwvk', // 10
    'Ud1jUVDb3vo', // 11
    'nwLow234c2U', // 12
    'vhW99f6sUUA', // 13
    'cPQwYQdWVP4', // 14
    'boLqxOezntw', // 15
    'Cu0gkZPPQ88', // 16
    'oCsq7R5ZlwY', // 17
    'jPUwpljEcW4', // 18
    'Yp9Dcs3oN0U', // 19
    'ONrabCN9f8I', // 20
    'paE9c_HzGPo', // 21
    '9NRUwzVWXN8', // 22
    'lSJMDngkBfg', // 23
    'tDj5FD2wIBc', // 24
    'HTykUjFmj7c', // 25
    'lleZA5ePQfc', // 26
    'v8VNqjj-Bb8', // 27
    'iqNyh5rDNOE', // 28
    '4LUuq_8E4JE', // 29
  ],

  // פיזיקה 1מ' — פרופ' שלמה דדו (42 videos, 0-based index 0..41 = Lectures 01..42)
  PLF24AB788F5E9C493: [
    'FES2TjptkcQ', // 01
    'xk2gehg7k8I', // 02
    'Tiur3OjR0fM', // 03
    'B9LiWVQ3hjc', // 04
    'HWZBe4mb9Jc', // 05
    'pGdi-BF_4Sc', // 06
    'FE90G1Wui0w', // 07
    'YISYX8CbzOo', // 08
    'jloqW6oFMMo', // 09
    '-M5zUIF5gLI', // 10
    '2eck850OolY', // 11
    '7w-zWF1BW2w', // 12
    'ytwW11PnvoM', // 13
    'oFK8RV21EgY', // 14
    'NoAnQ46gpLs', // 15
    '0nWlSauEpkI', // 16
    'cyYsk1osUmw', // 17
    'k2gLinYyoRc', // 18
    'jqUQPTSiZQc', // 19
    'zoLSSK7PISY', // 20
    'xgva-H83g4o', // 21
    '_caIUz6_K7c', // 22
    'WeXbqfAnVLI', // 23
    'N3NeXaQ-k2Y', // 24
    'Y7Mf21xf0bU', // 25
    'SM887B3JsIg', // 26
    'UGKvYNR4LqY', // 27
    'kVNJT-DiP78', // 28
    'SbuRfflQ9io', // 29
    '11Plq8ziys0', // 30
    '4AED1tvI7jQ', // 31
    '8nAwANViAxM', // 32
    '-L3Ry002_10', // 33
    'Tk7HOIjiIfc', // 34
    'SNDafsnIlsQ', // 35
    'elGatRzMny4', // 36
    'xaSWC3fJy6c', // 37
    'Eg52kU9dLcw', // 38
    'l8cO5InWIuo', // 39
    'GhJhPJj_P1o', // 40
    'YrjKY0vOZXk', // 41
    '1pRdsCqPlDk', // 42
  ],

  // פיזיקה 1 — פרופ' מריו ליביו (44 videos, 0-based index 0..43 = Lectures 01..44)
  PLC5F5D57E843B310B: [
    '2_gDjycpbWQ', // 01
    'MAk0p70JQXk', // 02
    'YVXzwDa4FSk', // 03
    'y5lI8siiDGo', // 04
    'Ey4xGjYcwAI', // 05
    'D_3yNc5BTIM', // 06
    '2I0XcIAhSRA', // 07
    'XgG5UYFlYRg', // 08
    'ICD_a2B5-WU', // 09
    'YqIT3lZa10E', // 10
    '2nVwIp10yKI', // 11
    'AvmpAnScbLA', // 12
    'fOXLlCSwp1w', // 13
    'yGT5_QjxeGQ', // 14
    'o8FNvmrjD5E', // 15
    'CnHG5cX2py4', // 16
    'ev65rUemVUA', // 17
    'plyNqnmMvKY', // 18
    'EszWt7gZY1w', // 19
    '7vK8pA8UvCQ', // 20
    'D7GdUFVQzso', // 21
    '2keqTc-UGR0', // 22
    'qRIebbhWut8', // 23
    'bMLLUeo7_RQ', // 24
    '1dHWrvUFI9A', // 25
    'mfLCb8Mt55Q', // 26
    '5lDiDF90t18', // 27
    'J12SaDUoP30', // 28
    'DhmdbkZPkPQ', // 29
    'g0UsI7gyhsg', // 30
    'KE5H00W0rMA', // 31
    'zqUBoE5dqzg', // 32
    'TRz1kqZskQ4', // 33
    'V5a22--HDNw', // 34
    'nGh8GxuFenM', // 35
    '7ODPZEqVmhg', // 36
    'oLog3jpKQI0', // 37
    'zccyrX1cvi8', // 38
    'jlfNHQngaVU', // 39
    'rJolM9ssueM', // 40
    'KbJbg_FPFT4', // 41
    'U8zg9JFoVl4', // 42
    'cfQIbNNfct4', // 43
    'kjvssaTtNz8', // 44
  ],
};

/**
 * Direct chapter-key lookup ("1.1" .. "11.6") for Prof. Reuven Bar-Yehuda's C playlist
 * (`PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf`).
 */
export const BAR_YEHUDA_CHAPTER_VIDEO_IDS: Record<string, string> = {
  '1.1': 'Yhj_9p6bmn4',
  '1.2': 'GMYgwbSV2Fc',
  '1.3': '0FiN4V7GWck',
  '1.4': 'tvnFJ-AZaXQ',
  '1.5': '4XgtEk2GNoQ',
  '1.6': 'NmEZ3AWcfuA',
  '1.7': 'b2bTK0N_c3A',
  '1.8': '73zpOx2b0DU',
  '2.1': 'h_CzuZLGfrE',
  '2.2': 'iqAd84kHSr0',
  '2.3': 'fqIKpMwOWfs',
  '2.4': 'LusqxYONDAc',
  '3.1': 'NRA72H-CoEc',
  '3.2': '-AS5vVTyPu0',
  '3.3': 'QZMpLd5GpmA',
  '3.4': 'sVshL6rbuRs',
  '3.5': '9zu5PjqS_IE',
  '3.6': 'mc-SBgKkeWQ',
  '3.7': '8Oi3Lua_WvU',
  '3.8': 'v2aw3Vy29yw',
  '3.9': 'T491dB6D4MM',
  '3.10': 'ooBNiA3RGBI',
  '3.11': 'yiBZGdh6CEY',
  '3.12': '_XydgSByR08',
  '4.1': 'lYKw9CCaMhk',
  '4.2': 'X9rB3Yem_eY',
  '4.3': 'BY0rFDiptUU',
  '4.4': 'cpfU5EcZ28w',
  '4.5': '3LhIcjXYCW8',
  '4.6': 'djkv6vMMWvU',
  '4.7': 'ewyPiCmlaVk',
  '4.8': 'iAO9CqeA784',
  '4.9': 'V75zPcISAxY',
  '4.10': 'YkinUDwqq00',
  '4.11': 'yDby9tL_NgU',
  '4.12': 'yUNLbUSNhKA',
  '5.1': 'lxHhjiwrVCk',
  '5.2': 'FYdYqjuPiaM',
  '5.3': 'fuYUTaUGSNc',
  '5.4': 'F_OTmkm9pgM',
  '6.1': '6SZzde_ES-I',
  '6.2': 'SJQjArcBmR8',
  '6.3': 'MVU8VY0D01A',
  '6.4': 'GHtmBigdXCY',
  '6.5': '1oPDHPMNltQ',
  '6.6': 'UkGC2as4VlU',
  '6.7': 'RFmmbYUtHO4',
  '6.8': '5TnNgafwp8k',
  '7.1': 'YC4oJ7ju1C0',
  '7.2': 'Tq5VzXTfDQo',
  '7.3': 'wCeQkZXB65I',
  '7.4': 'TxQRK8Q4LlY',
  '7.5': 'BQp6C57gziQ',
  '7.6': 'UIBwkQqMvr0',
  '7.7': 'yPJPB8oBBGA',
  '7.8': 'veNk9xs2gVU',
  '7.9': 'l30TDefxSB0',
  '7.10': '-egAFHgNgUY',
  '8.1': 'fesEA8KbT2s',
  '8.2': 'Ji0g021P7aw',
  '8.3': 'm9S7kiECyxE',
  '8.4': '6Vw2C2Fbx04',
  '8.5': '0yNvcBfcPeY',
  '8.6': 'MovJ6uLvkew',
  '8.7': 'diKTf96keJ8',
  '9.1': 'szqpRK4fnas',
  '9.2': 'tRwDNWq7yTg',
  '9.3': 'iquWrpKcQ_U',
  '9.4': 'CY95OEATHMo',
  '9.5': 'hlxDF8iYe18',
  '9.6': 'VzO4Jbw3m1M',
  '9.7': 'jWqu9Ot9j-Q',
  '10.1': 'x2QZhyd3Xu4',
  '10.2': 'Nzym94FexaI',
  '10.3': '6BDzG2886mc',
  '10.4': 'B9CqNc_HVs0',
  '10.5': 'LjZ6ICHU8SE',
  '10.6': 'VZHfrSPcc08',
  '10.7': 'djXOhxL3y7o',
  '10.8': 'oZ82h4x4Ul0',
  '10.9': 'v4uapdhmw4M',
  '11.1': 'YDerw5rjL48',
  '11.2': 'TFwKpm_KNe4',
  '11.3': 'omP36qnlhCc',
  '11.4': 'kxWwI010BYY',
  '11.5': 'CnEHbWivaYE',
  '11.6': 'crFSm3aNIR8',
};

/**
 * Look up the direct 11-char YouTube videoId by playlistId and 0-based playlist index.
 * Clamps safely to valid bounds if an index exceeds the playlist length.
 */
export function getDirectVideoId(playlistId: string, zeroBasedIndex: number): string | undefined {
  const list = YOUTUBE_PLAYLIST_VIDEO_IDS[playlistId];
  if (!list || list.length === 0) return undefined;
  const clamped = Math.max(0, Math.min(list.length - 1, Math.floor(zeroBasedIndex)));
  return list[clamped];
}

/**
 * Look up Bar-Yehuda's direct 11-char YouTube videoId by chapter key (e.g. "3.12").
 */
export function getBarYehudaVideoId(chapterKey: string): string | undefined {
  return BAR_YEHUDA_CHAPTER_VIDEO_IDS[chapterKey.trim()];
}
