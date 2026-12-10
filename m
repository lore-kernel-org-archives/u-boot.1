Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34615606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wLwEzk7P;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=Z+WckF39
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A52B40D8A;
	Thu, 10 Dec 2026 22:23:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KAVwvICx8ou9; Thu, 10 Dec 2026 22:23:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E934D40B36
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796941397;
	b=cPuORR78jR2AhkhegPuO6QBo09/Cwfvkw7NVdFog3ae64hQmPN6WAoia2FSe1Wa0swA4
	 2g8wMnBMUlXC7N+ZXkmhb+bwRgLIUu0cFC5fHOncdwCNmKeVGN/1pmWZjQKvouimTpeSq
	 C9Vk8pc9vecSRgJZari3+Iot8PSf8U7aD0hmlq+BIjuAzaPsCfVo89Wqkl3mj7Jobhaox
	 5AqwOxqn00gldAZRo1dvBQS3CRRWkO41iLbXSODqBO4XCrn5gG+QBdB+XF6m4Kui6pquV
	 HRddAXdAymheZBfKN1vTaR5EflYlz6fbyEyTE4KhiQLTLNFrcCoaTykW2FXipmjCdQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796941397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
	b=O0vr96KhsJ4qeW2ulN2wpyymnVW1owFLJaB8actfMKhFKbGZBiN0/4NnIDxP0FYrerRD
	 c7q3iVS6HwhHp0Q+xGb13YjT4JWHiqpnHSQzXGR8Ey0wwP/Pi1auPypwGPyYhqntGxZd8
	 GGfY9ifHvNbU5iYswoy1gazmqZrAnvVI2s9fLWVN6lSwQA+bi/E5nwZLQeZzKZOJjZQHg
	 pF8w6EIXSRfo5RTaJvqOF1JKVPMYzonvUijZGcZ1NbzajtS4eVlLZXROuNbjbfDOE48ei
	 QefXsH21QwxZczEeCdU082BYlPLX21fOqsqIJdZIfT4mrLEEm3v7NiLdx8mM2O1J9yg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796941397;
	bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wLwEzk7PNB3gNlEZIY7kaL3B8yrTT9exZjMPLfsIvGL3dbjNpjtb8N+EgPsHGgAhd
	 ymG1Y06Vtu53IjUTst4AtR4QgAvW2zkUb+R4K1Oo+EdhyGgGgXdLsUWgQ0XBe52DmD
	 qJlmbYs9qfQn1kvwsPPNn4GWShrHJCtRIDQ+M0XjfRmgdYxOWYQvMYZPESOO68v6LA
	 JXVBESHxAZ3zddljoDVCWGO3FQ0doAdNXmLxhtsf+WgdrUPsYCP0fr+6KpPWs/tz7a
	 gtTJ7RENVDsJlQRMU3YFJAY6PyJMdiRcbwL/7CueZTp41VRUS3+Y0YY/W2knxfsosl
	 /pqvOog+3Jsaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E934D40B36;
	Thu, 10 Dec 2026 22:23:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B3BD426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F2AE820C1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oGbUU4GrGfD7 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:40:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DC788820BE
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=Z+WckF39
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DC788820BE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Mhft3L4rHW1d7qCcdPu+2taU3klkKWgSAeFmOQVmH8=;
 b=Z+WckF39IWnayYBnJZm874l+7yybWOVQFbmyX7hzCT5lFwlGBjwnMg3RYi20IfNpEb2e8aW/Qa+4kDcJXSEhrKJZ2ROHWGkkQqgH7BAUzfJllm445+UT9SYdgUVB/vw2vTE2hnDDkEEGej7V58TcsCuPdhyBdYPsKdA48Ow8VRUt+MNt58e3U8UfVTXUxRZi8kC3cDn3V4nJL4mQpKCNBG06ZUv8pWC85sW5+A8Q+PoGWrHPSwh4Oo7f/k4Pa/oyfDVo50RqPYotFMMPMIlFZewcQaHzoNeXFzzRtYYfopdyeLhZxC5UnLyiUlkNoIDQVOMGyQRjEp1mzcZTkhr7aA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by BR2PR08MB283693.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:40:15 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:40:15 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Yuho Choi <oss.patchbox@gmail.com>, Alexander Koch <akoch@initse.com>,
 Michal Simek <michal.simek@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Mark Brown <broonie@kernel.org>, Quentin Schulz <quentin.schulz@cherry.de>,
 Cole Munz <Munzzyy1@proton.me>, Boon Khai Ng <boon.khai.ng@altera.com>,
 u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH v5 5/8] spi: spi-mem: sync code and behavior with linux
Date: Thu, 10 Dec 2026 23:39:48 +0300
Message-ID: <20261210203951.1476332-6-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210203951.1476332-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261210203951.1476332-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0271.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::20) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|BR2PR08MB283693:EE_
X-MS-PublicTrafficType: Email
client-request-id: 45709fa3-95fa-4823-b44c-a84bbbea8a98
request-id: 79b55f5e-2c64-4f7e-3c89-08df56fdcb89
X-MS-Office365-Filtering-Correlation-Id: 79b55f5e-2c64-4f7e-3c89-08df56fdcb89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|52116014|7416014|5023799004|56012099006|11063799006|18002099003|22082099003|921020|261021121427099003|261028144727099003|261022075727099003|261021123027099003|10067099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261102130727099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: 3mjSB3PdUetqfR/CKpQwTQNYA+7JwGYEmz5X9WKJHBJ5a09yYc5/GNCTuFmfFOeyWRWGrpKMvZ5k/zJ6KXCL7bP4FgNT1WU4tMQU32Qv+pJ5H9arznkebEVte1vn4JM60Pl5YIprVGbDLpyzFU1EQYaDpjW1Fzl7zeBKTjg2QSSB60NUeucCJU//jR9lgmQKKy9NB3Itq4dRdKdRLxGwAY/8zeX4ZobAx0VM/qNuuN5Pm+/Wc5vf7mCk8a2cc2/WnLQG29yWdh3Q3sPXejgyZAOSTW1aZEgCnOGV+vQ62yY8c5W5IIH5+g6G2wxTBcvrNUU8C18167em0qdL2ur/duIbRrzdZI57RK7PKddlWW2N9JMFpCx98gJnbvuyJer7uvzmA+cDMvbFRAHr93CtSoK5IIOcB3/3Wbr1Rv5xKs+N5GZ8jXn7M5PhKGpMYTAxn4Vty7P1OHek+swwB0YypC7RtBLQwb/NfE7Wl/fywEt8Kbeg0/uGRUpb1P9DI1dGV0XV77v8/0bzSZak5c7qLF/g11r1x/2JrQhr4707ywu9erE670oRKyT5meEtre6lIl/C1soeEM15V2oDBvDKfNaJiBvQmqCWAsH9cXvjn73RPCne5J1FE/bcYnfsh1Cd66RlSTTr4WGKT/EK+b+tScclXbKxvRuaqtvJ2vGMhU/BrwuxA4Mma8BZ/NW+W69Ym/3k2WrT+K1Tb+cwisKjVPy38067q4UA1T7EQ4gekakST6sZENH5S6J71ihbHCkg
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(52116014)(7416014)(5023799004)(56012099006)(11063799006)(18002099003)(22082099003)(921020)(261021121427099003)(261028144727099003)(261022075727099003)(261021123027099003)(10067099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261102130727099003)(261009223027099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2SgHJgf1ndnRcNaRYnTqVniW3KuZ1wJaVNu3h0SqtWVZ3aOWPrIKb2Nhw9JN?=
 =?us-ascii?Q?yf4BQsW2OexuWgpiyOwmoTER25lV8W+Hzae/SDVfPFcGc7gyzHfhcXxqrCqK?=
 =?us-ascii?Q?hnXIyOMODUPKxnI6k29bsryrGvZ+awh4eLEXav0nLzu5TGDzehT6P3GT+yUg?=
 =?us-ascii?Q?gWS60m3tNDqeriHsyO8u28E9rEeDbNm9JyljMo/fubAO9leoAKzBSTdOlNGP?=
 =?us-ascii?Q?Y1MzlM4LEiJ0A3yVn7OOv4pVWzV+6zz8qeI62iYx+FLazaTLYHzgntZ339NO?=
 =?us-ascii?Q?AQAlmP5BYoOy12qjRUQNTOYQOY7DwRPQT5WB5PC/DYJEcm3CeTnpcm5r7/F6?=
 =?us-ascii?Q?gbQnO8FBC1dfU9KYpGNspsaVsqfKEaSpv7ru7SqLefTOi7JbjzKMfY6Ay237?=
 =?us-ascii?Q?5CPBbzUHvpAZ9JqXmnIiH8RpID/HDj3xyfy3qBju9iIm9hXts6LTXPb4W4PA?=
 =?us-ascii?Q?ehTPmGECJNr+zw/EBLszAErKXJm3C4NdSLglI+qT5B5UWGQwY2CP/wfmxglG?=
 =?us-ascii?Q?jxCdHD6uX79hJeHJaMtlYfhvPO9ooGgcqS2q5f33ej92e7CtZndqOxwzhFI+?=
 =?us-ascii?Q?w+8+I7n6RA1sP9Qhz/BUfy3JscvyCMiHIgAqhi/ryzyLWLY0yzpxUb2519Nj?=
 =?us-ascii?Q?4/GYhxkClZp+4mp+3iEJR86HhlFGjcdNIi1ylcLt/F3Qhsn22E89uhET1lXi?=
 =?us-ascii?Q?oDmrobVWlFcLRIbRo+a9efnVxFd8k71IWnxf1Psx/oucp4nulcJN6R7ANiV2?=
 =?us-ascii?Q?NgxghkELghfB3RjoFHQTTk0pJfuxurFhqrEuEHSF2YWgO+PfxcMzlu5dDnDy?=
 =?us-ascii?Q?M6NwyrLzfnp/5Bvkrtl2WbW1SeFnQvYh6vt9O/2LgD5XSftTZktzPXAPbBiA?=
 =?us-ascii?Q?Rp/neQB6I8+dk4CIIrQLyJrCtAWnXcvURJ/o+AChXmfIe9oTYh5gi7FH3sTf?=
 =?us-ascii?Q?s2V37SePlsaLLmoTMeh28Z4mQTbtHZf6vgbzlsAhpYJILKdazULUEorCmMjj?=
 =?us-ascii?Q?JU8hDSq/XuBcTw4jPNmhLGwRx676o0YrRMs42mFKlv0fqL0kv2DcRSKlVkmq?=
 =?us-ascii?Q?fWqurfgzTzlOCkQ4O6rJTKakIeCq7CiFU8PaIK4uqXdhb/9ciDPsqRLxwEnW?=
 =?us-ascii?Q?cvrdjsbYszTvAyN0wYAymZ9kHkB/FcxgV/hur2de3ZLOQqquIOfA2SexWCRU?=
 =?us-ascii?Q?YVMUrwskXn32QWkvHvLqrmpfG0mcPrbWsm2Ahw8oAzn/HIwv0RkGzKdLymSC?=
 =?us-ascii?Q?x7pYUcIGHAtGkGWE9E2trGziXC7FOmR1pKR0Y333mrYa1zymvQSnXE8hbgl/?=
 =?us-ascii?Q?oKySnuKpFRbjslrBRUyTGJaMtTTITCwZdhddmNvkOQcGSC1Zfve3t9PmldED?=
 =?us-ascii?Q?Vz6mLwROjStkjzqE6bdJEoAUsVvMnph0/tOLzKPelRPY+EJa8ftOxsYJU3bS?=
 =?us-ascii?Q?23r35Xlx01u3OHCBozXPHEL75fQ4KLEFBJuEZiSghnChnkNXJunCdRJsH4Pv?=
 =?us-ascii?Q?0znodw8s8APss8h+a4eQPTGk9vYYdj8hpEs+5jWGvhJg+2gWMU9WHHYWXGo2?=
 =?us-ascii?Q?xXEMn0PZHGQ0bZ/rSDh9udcGoPuiSoVff8RZb9QECr11dprtyVQ33xMNNmhF?=
 =?us-ascii?Q?fSoUFtk3LwugURZhzB65ghOMX4o7rih54py62URsCiFnoNvBFuO+Ig24h1tF?=
 =?us-ascii?Q?PZlyARQnx5Aaa6sSxCzONmHRHJ2K056FgD6jyXqOVEZa5p2SmlRMgYYfZV4+?=
 =?us-ascii?Q?vyp+xHMeWlFnI6jmMgs8F1eCu0skPKI=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 79b55f5e-2c64-4f7e-3c89-08df56fdcb89
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:40:15.3317 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +KzeAN03RxYKAQ+WTorVUxIMiQWEAXn4jWBs9ftjw7QHt6gtW7hq53oGyHA7hpEONMpIoNmMm5qDnc+kY3KANGU48bS93bvd9XOn3hi9q3c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR08MB283693
X-Mailman-Approved-At: Thu, 10 Dec 2026 22:23:01 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align code and behavior with linux-7.4-rc6 release.

Changes:
 * add comments
 * use the same error codes as used in linux
 * add more checks for spi_mem_op
 * add macros necessary for spinand dtr support
 * remove unused macros

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/spi-mem.c | 65 +++++++++++++++++++++++++++++++++++--------
 include/spi-mem.h     | 26 +++++++++++++++--
 2 files changed, 77 insertions(+), 14 deletions(-)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 527d5e67aa7..b43753bf36b 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -22,8 +22,11 @@
 #include <dm/device_compat.h>
 #include <dm/devres.h>
 #include <linux/bug.h>
+#include <linux/bitops.h>
 #endif
 
+#define SPI_MEM_MAX_BUSWIDTH		8
+
 #ifndef __UBOOT__
 /**
  * spi_controller_dma_map_mem_op_data() - DMA-map the buffer attached to a
@@ -214,6 +217,45 @@ bool spi_mem_default_supports_op(struct spi_slave *slave,
 }
 EXPORT_SYMBOL_GPL(spi_mem_default_supports_op);
 
+static bool spi_mem_buswidth_is_valid(u8 buswidth)
+{
+	if (hweight8(buswidth) > 1 || buswidth > SPI_MEM_MAX_BUSWIDTH)
+		return false;
+
+	return true;
+}
+
+static int spi_mem_check_op(const struct spi_mem_op *op)
+{
+	if (!op->cmd.buswidth || !op->cmd.nbytes)
+		return -EINVAL;
+
+	if ((op->addr.nbytes && !op->addr.buswidth) ||
+	    (op->dummy.nbytes && !op->dummy.buswidth) ||
+	    (op->data.nbytes && !op->data.buswidth))
+		return -EINVAL;
+
+	if (!spi_mem_buswidth_is_valid(op->cmd.buswidth) ||
+	    !spi_mem_buswidth_is_valid(op->addr.buswidth) ||
+	    !spi_mem_buswidth_is_valid(op->dummy.buswidth) ||
+	    !spi_mem_buswidth_is_valid(op->data.buswidth))
+		return -EINVAL;
+
+	return 0;
+}
+
+static bool spi_mem_internal_supports_op(struct spi_slave *slave,
+					 const struct spi_mem_op *op)
+{
+	struct udevice *bus = slave->dev->parent;
+	struct dm_spi_ops *ops = spi_get_ops(bus);
+
+	if (ops->mem_ops && ops->mem_ops->supports_op)
+		return ops->mem_ops->supports_op(slave, op);
+
+	return spi_mem_default_supports_op(slave, op);
+}
+
 /**
  * spi_mem_supports_op() - Check if a memory device and the controller it is
  *			   connected to support a specific memory operation
@@ -232,13 +274,10 @@ EXPORT_SYMBOL_GPL(spi_mem_default_supports_op);
 bool spi_mem_supports_op(struct spi_slave *slave,
 			 const struct spi_mem_op *op)
 {
-	struct udevice *bus = slave->dev->parent;
-	struct dm_spi_ops *ops = spi_get_ops(bus);
-
-	if (ops->mem_ops && ops->mem_ops->supports_op)
-		return ops->mem_ops->supports_op(slave, op);
+	if (spi_mem_check_op(op))
+		return false;
 
-	return spi_mem_default_supports_op(slave, op);
+	return spi_mem_internal_supports_op(slave, op);
 }
 EXPORT_SYMBOL_GPL(spi_mem_supports_op);
 
@@ -266,8 +305,12 @@ int spi_mem_exec_op(struct spi_slave *slave, const struct spi_mem_op *op)
 	int ret;
 	int i;
 
-	if (!spi_mem_supports_op(slave, op))
-		return -ENOTSUPP;
+	ret = spi_mem_check_op(op);
+	if (ret)
+		return ret;
+
+	if (!spi_mem_internal_supports_op(slave, op))
+		return -EOPNOTSUPP;
 
 	ret = spi_claim_bus(slave);
 	if (ret < 0)
@@ -630,7 +673,7 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 	struct udevice *bus = slave->dev->parent;
 	struct dm_spi_ops *ops = spi_get_ops(bus);
 	struct spi_mem_dirmap_desc *desc;
-	int ret = -EOPNOTSUPP;
+	int ret = -ENOTSUPP;
 
 	/* Make sure the number of address cycles is between 1 and 8 bytes. */
 	if (!info->primary_op_tmpl.addr.nbytes || info->primary_op_tmpl.addr.nbytes > 8)
@@ -808,7 +851,7 @@ ssize_t spi_mem_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	else if (ops->mem_ops && ops->mem_ops->dirmap_read)
 		ret = ops->mem_ops->dirmap_read(desc, offs, len, buf);
 	else
-		ret = -EOPNOTSUPP;
+		ret = -ENOTSUPP;
 
 	return ret;
 }
@@ -848,7 +891,7 @@ ssize_t spi_mem_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	else if (ops->mem_ops && ops->mem_ops->dirmap_write)
 		ret = ops->mem_ops->dirmap_write(desc, offs, len, buf);
 	else
-		ret = -EOPNOTSUPP;
+		ret = -ENOTSUPP;
 
 	return ret;
 }
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 7e85327ca48..f4c332fde25 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -22,10 +22,18 @@ struct udevice;
 		.opcode = __opcode,				\
 	}
 
-#define SPI_MEM_DTR_OP_CMD(__opcode, __buswidth)		\
+#define SPI_MEM_DTR_OP_RPT_CMD(__opcode, __buswidth)		\
 	{							\
-		.nbytes = 1,					\
-		.opcode = __opcode,				\
+		.nbytes = 2,					\
+		.opcode = __opcode | __opcode << 8,		\
+		.buswidth = __buswidth,				\
+		.dtr = true,					\
+	}
+
+#define SPI_MEM_DTR_OP_PACKED_CMD(__opcode, __addr, __buswidth)	\
+	{							\
+		.nbytes = 2,					\
+		.opcode = __opcode << 8 | __addr,		\
 		.buswidth = __buswidth,				\
 		.dtr = true,					\
 	}
@@ -45,6 +53,14 @@ struct udevice;
 		.dtr = true,					\
 	}
 
+#define SPI_MEM_DTR_OP_RPT_ADDR(__val, __buswidth)		\
+	{							\
+		.nbytes = 2,					\
+		.val = __val | __val << 8,			\
+		.buswidth = __buswidth,				\
+		.dtr = true,					\
+	}
+
 #define SPI_MEM_OP_NO_ADDR	{ }
 
 #define SPI_MEM_OP_DUMMY(__nbytes, __buswidth)			\
@@ -116,11 +132,13 @@ enum spi_mem_data_dir {
 
 /**
  * struct spi_mem_op - describes a SPI memory operation
+ * @cmd: the complete command
  * @cmd.nbytes: number of opcode bytes (only 1 or 2 are valid). The opcode is
  *		sent MSB-first.
  * @cmd.buswidth: number of IO lines used to transmit the command
  * @cmd.opcode: operation opcode
  * @cmd.dtr: whether the command opcode should be sent in DTR mode or not
+ * @addr: the address attributes
  * @addr.nbytes: number of address bytes to send. Can be zero if the operation
  *		 does not need to send an address
  * @addr.buswidth: number of IO lines used to transmit the address cycles
@@ -129,10 +147,12 @@ enum spi_mem_data_dir {
  *	      Note that only @addr.nbytes are taken into account in this
  *	      address value, so users should make sure the value fits in the
  *	      assigned number of bytes.
+ * @dummy: data for dummy operation
  * @dummy.nbytes: number of dummy bytes to send after an opcode or address. Can
  *		  be zero if the operation does not require dummy bytes
  * @dummy.buswidth: number of IO lanes used to transmit the dummy bytes
  * @dummy.dtr: whether the dummy bytes should be sent in DTR mode or not
+ * @data: the data attributes
  * @data.buswidth: number of IO lanes used to send/receive the data
  * @data.dtr: whether the data should be sent in DTR mode or not
  * @data.ecc: whether error correction is required or not
-- 
2.53.0

