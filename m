Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF46606A329
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Fi5eMBfH;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=loV30vu0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7CEA40AB8;
	Mon, 14 Dec 2026 03:34:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VjfrMa7vr-f0; Mon, 14 Dec 2026 03:34:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EFABE40AAB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797219278;
	b=WgepJ0ualOSNiRHEKER6/towjOuYglfKKUVQABwcKgTLnme2b0hi9J46X9clUZGGcEIa
	 Z/McXSkKsWst2XWcGwH2nCR4DiNxuOLZnFSgy/h98Oxptj7moeZZ+loUx8c0x+C9BAD7C
	 PDcsT8Bdd7y0dXGJfyCq+2znxaZOC3wJ5kxTDZ+DNEtW/0z6Y5D9ngF4R//jWNpmi4kBz
	 jzkLLyxryzI7ExKOmnlHAVYJf0JzHY6Wa/SWlEwZF81mWDk3+pmBM6aFDzShVoO9K40Bm
	 +KSH49qeOt+GMuM5qT20mWxSJaDDhFKSNp8xWnYlOHojBm7I59Pp+QzFfKrOnU57hkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797219278;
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
	bh=yAKdt/f8avBlcT9qScdzHyKSCnRGNlgbrou1ikzqjAs=;
	b=Vz30+1xg4YCskPAQIyLYYXm7x7NteLwOTxHqmXsfeFoVFWZwCACRyyjJ4NJHPONdOUy9
	 gjsjMB+6xhV0y5JTBJWO5XEaVPax/EPA27xEZm5Dyx4kVfyLGC13xLyKCeHPK0XFBodUi
	 4RpkffuxMQCb9609deDeDTAnTVMjH3CeQ88mNpVxsv8aTZ1rhe3LhdSagRzm110cI7VUf
	 2G2BOC2r272hgSuwfvGQyqDCjlknpIH6WqRUMjeInqYY7J2F6KuxBlXyPN3yB4Cul6OZF
	 1APxIzM2IuImSZlgSgbwSa0oIU1rG47ylTpt1yjnyVeZeBjmmh31CBVApSaeeDDIlXg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797219278;
	bh=yAKdt/f8avBlcT9qScdzHyKSCnRGNlgbrou1ikzqjAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fi5eMBfHWnsMGFMGIdk7N/LiB7dj6We8gfSb6QGbxvBMCjzSasUFzfShqh2ui0sDR
	 IY9vzc4HBeNJatS7LYfu01dPyqveFSreTY2zvjR7QzeMTCWmNu+SXeescaqCZqtsh2
	 ihXSROwA0LBV10qcFz9zbLeWDTOUrZTPkVLGo/qTKxy1i1Vp4Vk8710MpjSjQpwujn
	 A17fIFYO4ovHt/wiJlZB636QelRfmvhmBda69yT5Jv9PCmxSG62YJZSgMZPQxRdvFB
	 DvqcRzxoWhllfSMopPK54KNFbdYWHbIbfe2lqS+GxvMuH1EV/amMdj74GjzFFj8Z7H
	 HYaVLyJlHNdmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EFABE40AAB;
	Mon, 14 Dec 2026 03:34:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 709E3372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 62ACB60604
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pBvJP9jPEFlS for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 03:34:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A98A4606C8
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=loV30vu0
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A98A4606C8
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yAKdt/f8avBlcT9qScdzHyKSCnRGNlgbrou1ikzqjAs=;
 b=loV30vu02sgadQ+Izf3mgO4Zy/PZg03XIje/Gs108bkbyL++JG2dfolmTevRneiWV54Uvg1cq5ciRynzWXfTODenDYqWVpVsBt6r97wN6yI/MNsb+3CsFvRQj5ZzOTAEjudlQCCAw8VJpHKW/QG7InLY2lZKJN2RZ9uxPFUO96X2dDq/d4V0/sCHLcL9fTWSCwDbCf9xNUOkTSvDs6bqR5rHatBsB36oMnqzu42h75Rak0MxfsnsamJb5+rxI+iWbFKoddsSCxEDkOVOE7mZEFdxgpRPEWoilGp3iWs/NTxurByNV3N8VL9UoeqoV6mL9J2HK25hBuFFjTzGi1Quog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by GV1PR04MB127854.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 03:34:31 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 03:34:30 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com, carlos.song@nxp.com
Subject: [PATCH v2 3/4] spi: fsl_lpspi: make spi_xfer_single() a static
 function
Date: Mon, 14 Dec 2026 11:39:33 +0800
Message-Id: <20261214033934.1632243-3-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214033934.1632243-1-ye.li@oss.nxp.com>
References: <20261214033934.1632243-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0014.APCP153.PROD.OUTLOOK.COM (2603:1096::24) To
 AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|GV1PR04MB127854:EE_
X-MS-PublicTrafficType: Email
client-request-id: 031404dd-b246-4914-8b30-767adbb86be6
request-id: 47f1228d-34e3-4ade-39e9-08df599329c7
X-MS-Office365-Filtering-Correlation-Id: 47f1228d-34e3-4ade-39e9-08df599329c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|19092799006|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: GD+HhRFUc3TK2k/ihjwHuH7sJ4XibTDznpmHNQvD3Lq2+YdgdUIdwJkbmp8aDxsM1aMlaPID7KSDLMW2bDNSCt/8krkPntgTLfmyC9gXZMZEHP4MN+LJom2ok5SjvQgGc5TcZ0hlub9Ge/2Gnt5rMbrsQZzeUwijT6bL59yxp2gJR+I5CPX0VK9L3WNDT+2vfZhqN54g3Mxa/iiaPGnaNA+ySp54CRvGWg1y7L8hCkLb1+h/iEoc5/j9D/PzZhNb6N7J8eGEh9tJwr43kLiKrDnTySmU7O09y+WU4uKDolwlB+OkfL1nALqCw/FAXKdjyb93B+QxD0J2tInGfxlYi60mJT38veQ66kKR0A4Yu8a4kKLrNmFlVeEJYPc+uAUMjOC3XoLkkVfIW3iCQAmGIdLdBj2OctwhuVs26eVLKVzylRt7RVm3lcmcjRTDTsFzo2UcBy2E/S/Xy/JcinxxPhXW60nvT/4keglXmSH2+qioOP6u9KMRRTvN1lU4sphglrGCW24PcLKJ/s2dEPg5xB1USDiUfhR0Ai10PX9AlCskWjsJPWZKk/D1xIhbg4VnUFaE+TnEQ46GC9x0ar/0tgiQMUic1Dmn7anLHu+79k+QJeHpmJ0qM2M6TqNyze4ng8pjSH3Wd3CX6QZ3oj1/0ZFKE+RUSvBBGKOKdG77WKc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DQ0HpuJFlRSzB6nzKcsa7ad/zvjbhzCROEwR01el08Q0CKjZc4YlvhVSHIUP?=
 =?us-ascii?Q?N67uhwArmajcs9jGAGMrL7NonRyUfgD0QgcUEFgGYKYlw3w+qgTz0P75xzFV?=
 =?us-ascii?Q?j2Xngvg3OvjSgQoyb4DLVo+zEo7dOr2nRhgKGlR2K28itOOAgry78R5B5X+d?=
 =?us-ascii?Q?PYeRERC0oQtKskSyHI78vQKl1T3xvcQzwtBc8USfuYgbLeBzos4jJisyulqv?=
 =?us-ascii?Q?QOzywMJh3HANeWmsD8rDpWdhvyfWebHwNZoyU+MMIWaGc2w3vJAZJJaSVl8w?=
 =?us-ascii?Q?UnE27Z5BTk6g11pXlhm5dO0n0R2btDzjsmZThQn+VHqIEVrlr2KsDTEXn3ki?=
 =?us-ascii?Q?PhPqxGGDWzbtuFHXFUnSSwEBHWshM+SLCcPYOHClI106F4aICAiTu5eDx4uX?=
 =?us-ascii?Q?jZ/4DjsDz9Lkv+jKt4ZDBh98qDRBWw4Z0mbAUCZgWzrh7uItTjM5n2o1FFjk?=
 =?us-ascii?Q?9XhmQg0QWm5LPj8dABZvDLdM+zfA55VgAIoNIk+TbJHwTdTIz4IRQNMZhJgm?=
 =?us-ascii?Q?lErGCX+xmr+i2+mrEVJpyUDDF89GjH1jFeHclAI6Ddk1F967lX0kQZkR1Hz1?=
 =?us-ascii?Q?k7g2FPYDflOdlDwwKveKuaCt209dpHpNJe1QRAx08JhemWGYIvNfbZ3GU0SB?=
 =?us-ascii?Q?r2he8JTWTmKmg0V6DxhxNA5WKovKOU1UDa9LSN6fjmKzIxqYWcvgmkBRg7eG?=
 =?us-ascii?Q?lfOqAL/hPVdyGbmFkjvLJbpvPGmCSOI6tiVcOmcAVK5b+ivdfz+VWzlwWu0C?=
 =?us-ascii?Q?gtkcY4bA2BnXGPLRS6zWY11LFsX2q/RLG6VSMwPX0Lpce9q9f4i7WopnM7qU?=
 =?us-ascii?Q?jBv5kvkRJdtIwQx1vMpYzG1l4F/OZeemqT+4hobKvDU3gBjezgDRZNkHTe9r?=
 =?us-ascii?Q?EwTAXvy/5hUuszel+AvpS04W1/sL66CU/dmgtMVXgnO3ivZLWhIfmHUWb/Ue?=
 =?us-ascii?Q?ehubJv0MOIkz3hNPu7TvBn5++2L6SfmGQx9+V65eXcsrQTi4Bg6rCarBDLyu?=
 =?us-ascii?Q?ZoilXFPRGwdDcEyA4DhuzHtBVsD5QEfHm65KOoB8GW3rAAuYcqIIYMLGemm8?=
 =?us-ascii?Q?zcNwcjLznnNtNMgxwyU+jReKioUbq11ht/AX0awR5EERH4/KVQwYrW1PweND?=
 =?us-ascii?Q?NSOFHFQSC041rIBIDLBCMy2gAi4PeeiNyripWpEnIzEVoypAX6R8nAbt1UhT?=
 =?us-ascii?Q?eDgdSIeS4Mt+cLxEjvAtWjCgWEgBMOPO/ge6FQmZlfFqwDBDwKXmKIl4nsF7?=
 =?us-ascii?Q?vetPhqaVzRiHtZbGIgsb89+f7CXCsXgZFZTo4myHcyVFhlkhCEnWKSJ2R/jF?=
 =?us-ascii?Q?wmMlJLgisunbog4zGP3Muovb1H2QbV/yCS6g9H5nbOWmChONm/c+LK6f8URD?=
 =?us-ascii?Q?8v1AfELyniz42CGVpmsosXaQTTAgmyR+QbxvAGnuQUHMerGeMiOuBiL2t3Qg?=
 =?us-ascii?Q?ROzCpcCIO7RPh3tVGGANumdsrFGTILRVu0lzLVSpy5hm4yIxMojsk1HkJGEV?=
 =?us-ascii?Q?CtoD/q0mxsZBsSa8j1MVFS66IR2Zaflw44UbUU2+9ni1Z0yOAYomNYUAaGbM?=
 =?us-ascii?Q?pv6PlqINv9tOHJ2NE7zfmuJo7yW1sEk5LAABPvMgMX8CTXo5gD9dQA+riQ75?=
 =?us-ascii?Q?/7EwQ01tUc36cY2UKJl5IpYZ8Xr1OJvSTwltomIW3hbQpGn4yMQNZvGY1qCm?=
 =?us-ascii?Q?MoLcPQfeALtoOm3ejxJMLVWXvSQfErg05nZ2MBnAoSMdptRepDr5MxZ9uajl?=
 =?us-ascii?Q?dubT9ThpruHj3aaXcIAsf8qeZeewOLk=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47f1228d-34e3-4ade-39e9-08df599329c7
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 03:34:30.8662 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zCBIBKe6+llWw/WDoOrCHtvba42lDNIt8XI0UOCObp5yqGgjVX46H5ept+gVn4LM6jvOW7rZFj1SIHZXVfEZVJFTrrm3geTmebOmbez/CH8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB127854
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
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tycho Kirchner <tkirchner@emlix.com>

spi_xfer_single() is a private method of the fsl_lpspi driver so it
should be static. While at it, add the fsl_lpspi-prefix to
spi_xfer_single() and spi_cfg_lpspi() for consistency with the rest of
the methods.

Signed-off-by: Tycho Kirchner <tkirchner@emlix.com>
Signed-off-by: Carlos Song <carlos.song@nxp.com>
Signed-off-by: Ye Li <ye.li@nxp.com>
---
Changes in v2:
 - None

 drivers/spi/fsl_lpspi.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/fsl_lpspi.c b/drivers/spi/fsl_lpspi.c
index 6834eb9355c..220fc6854ca 100644
--- a/drivers/spi/fsl_lpspi.c
+++ b/drivers/spi/fsl_lpspi.c
@@ -246,12 +246,9 @@ static void fsl_lpspi_read_word(struct fsl_lpspi_priv *priv, void *buf)
 	}
 }
 
-int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
-			 const u8 **tx, u8 **rx);
-
 /* Transfer at most one FIFO of data, draining RX even for TX-only transfers. */
-int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
-			 const u8 **tx, u8 **rx)
+static int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
+				const u8 **tx, u8 **rx)
 {
 	unsigned int bytes = priv->wordlen / 8;
 	unsigned int i;
-- 
2.50.1

