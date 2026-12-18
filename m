Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5B2606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SllK2Ue+;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Dtcs1GQR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E6C5260FFE;
	Fri, 18 Dec 2026 11:46:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jD-xuYJbs-TQ; Fri, 18 Dec 2026 11:46:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 34D7160FF5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797594378;
	b=YnezFCQ+/JiD1P42sIDGvWUURcvFQ4YkUXAGfvvdcGAWoyHOxd0STXN7Lkrg06k/hft4
	 Jq3EYzdJcpBhspynskut4c0NhYtsQXA2+wngkz7dytgzvX/4j62NmlkHWqJj1dAl4j+6Q
	 4TaTY4VH8yfCBggqJnKL0XEnESP7RElBgvgeZpTXmuHVPeVHAkju2OMsOkW3BexrSjgCL
	 IYJYo7MfYsTUpN+ZnZNZBAOQ815vSwII7si211La/BiYBtnP41SUUelqaXqEP0g/gsOhh
	 6Nkq+0WBZf3PjIyPaq0Nl1NRDzJgS2PWzacQsEismdSWfJffB1hyDbYVJBZSCYJcSmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594378;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9B8RPUK1pUmrnW4fLv24OkKCajofWw8+5tCNUDecwR4=;
	b=ERWKzeaR3O4Boz/a02NP4bZ2ycunbfrWJ9eUTE/aX3pKhMGKd6gpWZVCr5LQJAeuhodn
	 H2q4gBR92JbQoZ0VQ1v36I1VnFZxAQtxhvLyahE5N9I62m9tOzqDk2I55IvYd4jiuB8Wb
	 4ByL57phpUIe8eXmK4zsPVwjVjP177nM4Vq4uEndXphbAnaqOLvOEtmwydF7aJTU30YUY
	 JmAT9CixedgUKZVElKMpz/cAUmQSKu9RTjYiJCzM34E5qWz/AqKjMTNLJzR/3JI473Hxy
	 xbHDbj7r05btJfw321Vn3XUVMkiUijZwHvOdwZvQNdBTI4NkkIPZqKcwC8c+2lFpShw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797594378;
	bh=9B8RPUK1pUmrnW4fLv24OkKCajofWw8+5tCNUDecwR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SllK2Ue+YnWURrV1oBnJuhoapq0tAP4/EnNeHygz4pD+2A98XdQOAkRUpNpx3EH3R
	 fP5F1yk+6yNnJcjjOQgdFzQJ2/2PNQyCp8qH5Pcgq2gyEEZ8nwfOPNR0t428aw4YqO
	 LCd7IkN0zoslPbNDzEE5Q6Ud1y9VgeVek5ldK3lvmlKJJFXXylLv9MFgj6rp+efIJ3
	 1HZ1JP3pPwpSKOzEtTjrk4yd29yEPkIIe9OWT8TWsizlQad2Kv59jHAD7+0hDDAWWA
	 jzCcMRoI3hOfHUBjMl1m2q+ytZoWQBmT4kTv74OQdy9G6myUbKwQ/qCO6d7GXzZoaD
	 7+23A0IjCYg3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34D7160FF5;
	Fri, 18 Dec 2026 11:46:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1CB412B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 01C6440C4E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dC5ekJz0dNqo for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:46:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DCC8240C4D
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Dtcs1GQR
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DCC8240C4D
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9B8RPUK1pUmrnW4fLv24OkKCajofWw8+5tCNUDecwR4=;
 b=Dtcs1GQRSwMSjla3k0pTZ00KEs5xQCgPM2ITGuAyNVndbsVrce+mz0RrGzZ6DqM9ev/9PsZQWatf6eH+P0Zp+ThqbAB3i3drb/i+OFojSL3DLLgQrkDUsjyGUi02qjzHKFsNzWVQwvJi4d0nZf/aEZjY2AIoI0bHFjP0L60QWegi076bI92wLD5ZwskNPPl++h9gqumB2ehV4IGF2Z22e6Z0yMyWWf2P326NDF0sgBB3CspPbjr/AWsZQ/8gXSTGwvKClG8BOo6v1YZIwXzfIEOsJBVDt0XvqpmE4eGYGFht10piFVTvk/Qlwpq6lxQQoVXuxzA9Jev2loeDQ0aLKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by BESPR04MB12587.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:46:11 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:46:11 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 2/7] spi: nxp_xspi: improve the sample setting for full speed
 in STR
Date: Fri, 18 Dec 2026 19:51:02 +0800
Message-Id: <20261218115107.3519034-2-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218115107.3519034-1-ye.li@oss.nxp.com>
References: <20261218115107.3519034-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0004.APCP153.PROD.OUTLOOK.COM (2603:1096::14) To
 AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|BESPR04MB12587:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6d48cb24-009d-475d-b648-663b1fffc985
request-id: ebd5542d-8126-4e36-6603-08df5cfc835b
X-MS-Office365-Filtering-Correlation-Id: ebd5542d-8126-4e36-6603-08df5cfc835b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|19092799006|376014|366016|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: fXh8PVymco5HmQPxdkOUDdIgVzM+R9IfngK5HXUFRoCg/RKSgItS8DZz1kFLKXnQ/k2gZTz95ABXJ45DrDuxH4oZqjy4n+WOCVLyfuOTBqDbKjDVOgPCz77aB+gsLcFXPjgvK+xkZBeXg2ntsZH05TBrOeH7BxSjnpQQhYICBND/KwcXlcUSSN+FdAhvUhGcPvfclxGiaDKTiqRJlZ7Ag/FVgkU8vtUkyC/sV7a+i1XrkAOjnV+zEKM9wplCWvSQ5ikf4yJszdV60YpCFDIQ7+K/Hf11rUFHSO2SpvgZdFSxRA7vvmSs5WTgbdaqIkXWr5WXnt+0aKaU+mlzl28YWvdFO5XyvmlZDopNlMw5FUIvhNXbCJ3pnrIyg8C2gGVEfmbTE5Lvzbnk1nEe/347+/pniIxGx+nC6gOIMt64mIUGH82d1BnYcq/Shs8JUqe6q2kscqYpOmikZDIsSKdtztPEH3BE+yYPJ9KP+NP713L2mGt8eM3reo6w8996jROUjstIlOJt/2t99nO/JmH/W8kuwnKmm/XfeKrJT/oBNBwaGdFROhH+i/8qUsQyOdjq7+9DignYg8zBwZw30rCi2qrOHwIuWS4YTvI1X4XYn1ApunMiST5/hgI2AvsCzgjQRNkjXW2Y8onKt1tRVjzmvoclnebBvC+7cATJzsNQ9ZY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(19092799006)(376014)(366016)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bJRL7IhzcYDbzl7EBEB0EzgiKOQu5okhJco8ybgRZKLlzKCI+VNQ70PbvAks?=
 =?us-ascii?Q?1mjUibdQ713Zy/0YDAjF7M32H3ySQWBC2kwMzSHbb8Ozorp/FO7zqHf2zN/3?=
 =?us-ascii?Q?t0eeaK/jmTW4ANnhuRy5TuQXlzE3zgqjxNdgP+ZSzg/tlFkXpgiHHwmRP/Nc?=
 =?us-ascii?Q?I5IfSMHfl4YU+gGyXtlqBchyCKNT1RCN+0Pzw8C0Rvahv6Y06bVH3Weu/uLv?=
 =?us-ascii?Q?jK7Z0LnpzVxJLJUrHgztnO7Qoy6prjahjWkN22KQ6G/8mI+J6s1sDpgFYaZ6?=
 =?us-ascii?Q?7du3XeSx33/fqRyESqC8Q0s/KQgU92YtpJOBzQJWS1hffZyjv5Li9mlZESa9?=
 =?us-ascii?Q?ugFaDbwxlRaOx6WUe+CbeAeze9r7M3KR3HirZbbNQs/kDoSOblRa+s5ZvG+K?=
 =?us-ascii?Q?uTBF6p2DDJ3f6dPStxGfaNntRBwtOzvsKCrCZy0VRDlxEQVED4pdwSbX1Z3p?=
 =?us-ascii?Q?G5dyOIFJryWl3bllhxzMru9b8IqPIjAujofA/eDcpXSwL5ZD5V+FapCvrYOh?=
 =?us-ascii?Q?PbjmsJ6ZyRFE4lAJpW1awb21d6aeN84jj3QcgW5jkfzL0NZEupMonu4R19G/?=
 =?us-ascii?Q?xscI0knZ3u1DMnLyDNj+ioUoKz7N45u6+uMSqbGq3lXGXP4SmBiEKVnwlmmg?=
 =?us-ascii?Q?3OV8vgxHv3WdeXCGZ2c90NgMPLZ0HWHqLH+kq471qsUmsFLmx1UtDfwMToGl?=
 =?us-ascii?Q?ozuoSTvlSL4KwbULrOZyggTk2L56yCDTSF6rg4kC1H/huL11G1BCKZ/61zPA?=
 =?us-ascii?Q?usx/e+Da22mNwsbbqZ4o17yt9lOTwEnon8wjCOkdSooJ4e7GVQtl9Djzx4Ch?=
 =?us-ascii?Q?DgXlYkh5Pv6v5VKfwCXgQEaDGS01qG/sF1nfcMpor+PNXO586lc+RaSTS6WD?=
 =?us-ascii?Q?IcYJZ0SixPWX1OktK0F6b/hCUE+rA/tjKbXaCGY2Mnr1Sq84yg1hIrAiTvMM?=
 =?us-ascii?Q?kzVz9DNEggBjPy/LHSyw9oPJ5NZykUHIpz0TkJnOiHeLnndevwqXwhFadTi9?=
 =?us-ascii?Q?rFD54ochgLqghtWkAgyg/XwfqNu/bRK6tLchFg/fVlT5PHyQRFx1bJ3RzBQE?=
 =?us-ascii?Q?TwodQ7yL9A3jJiN3jxa1FyMAdFkZZgw138bKD48YEZGEvCYNoCJH/L0fIbjB?=
 =?us-ascii?Q?BP8MN1CKFI1jzA2/NF/6MiWj+jBlm01LDFkbJnkmdlYHMIWdbD59MOIZqmrt?=
 =?us-ascii?Q?ovFha9nEepnUXQQDSYnfsIxIoyVpZLIVjLqz366dVxLk35LR7KlqwyeViGvj?=
 =?us-ascii?Q?4/4N3D0Da+j89myXex+t5g9ANHCl3fFX145JYMzE3agW6MeOGIV3hgR1MqxB?=
 =?us-ascii?Q?oNhXJv4ZeFByf6t7RwlBaFRo6KKrqb1g/r5axxfSY262hdC9UVK0rcOtHt0H?=
 =?us-ascii?Q?PxrTGjyF6T9IlVrpzyvaT0DvNTArDavGSl639pFjIh5+2BlJR2iU/iMzotZj?=
 =?us-ascii?Q?siQPi1XcXr6tFYHCxcsK3kTw0wtLk0ldLwPefpXwhoKV9QjOjelohIHs4ZnQ?=
 =?us-ascii?Q?1YAco/t8k49Wq/aPMnyyYiCDrmpJUjc2WNM5t31MQt5YCMzyLZ8lqIU/SOQG?=
 =?us-ascii?Q?05xZNT/DnBjO3sQyYEpCB45f16n0reLeWCEckf3Fkk94oO58hrgF/3Fzpr5B?=
 =?us-ascii?Q?c81oiDMd4eGAkJVPbbojDRGlkTcJbWIueRLyFakLt4hwXKG9K+UhQoiml4DN?=
 =?us-ascii?Q?Z+Eu8b5taa5BdzM73yflPnxisezS3bHVMZfmQN369bLXpYg6sCYoQNJcVbO7?=
 =?us-ascii?Q?xgBxHLTwIyrASbScfyDwFj1XAIz3hk4=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ebd5542d-8126-4e36-6603-08df5cfc835b
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:46:11.8061 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TV2Yzpbx8/WONd6rRqigLKLdCQn7hiRP2bPYmGJ8WVlUgJWMTyQkqmnDRTaEDF1VvA5GQWntHtABZJJGfxDwp4ceSUE9zAwjRRvWh+tnrI4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB12587
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

According to validation suggestion, need to sample at the inverted
clock for full speed command. Also set 0 for SMPR_DLLFSMPFA and
DLLCRA_SLV_DLY_COARSE.

This change only adjust the STR mode sample timing.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 drivers/spi/nxp_xspi.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/nxp_xspi.c b/drivers/spi/nxp_xspi.c
index 77862300d88..51547b099a8 100644
--- a/drivers/spi/nxp_xspi.c
+++ b/drivers/spi/nxp_xspi.c
@@ -110,7 +110,7 @@ static void nxp_xspi_dll_bypass(struct nxp_xspi *x)
 	xspi_writel_offset(x, 0, reg, DLLCRA);
 
 	reg = XSPI_DLLCRA_FREQEN_MASK | XSPI_DLLCRA_SLV_EN_MASK |
-		XSPI_DLLCRA_SLV_DLL_BYPASS_MASK | XSPI_DLLCRA_SLV_DLY_COARSE(7);
+		XSPI_DLLCRA_SLV_DLL_BYPASS_MASK | XSPI_DLLCRA_SLV_DLY_COARSE(0);
 	xspi_writel_offset(x, 0, reg, DLLCRA);
 
 	reg |= XSPI_DLLCRA_SLV_UPD_MASK;
@@ -175,7 +175,8 @@ static void nxp_xspi_disable_ddr(struct nxp_xspi *x)
 	reg &= ~XSPI_FLSHCR_TDH_MASK;
 	xspi_writel_offset(x, 0, reg, FLSHCR);
 
-	xspi_writel_offset(x, 0, XSPI_SMPR_DLLFSMPFA(7), SMPR);
+	/* Select sampling at inverted clock */
+	xspi_writel_offset(x, 0, XSPI_SMPR_DLLFSMPFA(0) | XSPI_SMPR_FSPHS_MASK, SMPR);
 
 	reg = xspi_readl_offset(x, 0, MCR);
 	reg &= ~XSPI_MCR_MDIS_MASK;
-- 
2.34.1

