Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F08D606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 09:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Sj8V63Yn;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Zp8DWiol
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB69760E10;
	Tue,  1 Dec 2026 09:28:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rWhjUqBtm55F; Tue,  1 Dec 2026 09:28:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 161C660E0E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796117334;
	b=XHutVi9Hd9MTs0ecCincAB8ufVqbBPo679MtzYIrBzwnbLBkuN/kVIS1Rw35YTDG6iao
	 Qv2K6jZghurK+f2AWH5lIOtknJ0zNO/jVNB0b55W+2ob9U8E2A74q5q76jEdu1iXXwKv9
	 oUHWG/TyAeIo3Hf/Jev0NdQ9+jnmOYKPPkmHDc77cCkRipFuIBg/ziOOzafXz2FvWvuS6
	 YAYW4YRDQWtV83x8Y9kfpcfhNI0J0wi2NXhIo5Mw0F1vGYy83fzfwca7gW9JoVOMkSlQ/
	 xQw7PfC4gvw+SJV31jBFw9GHP10vkKr1Lpb1R6luzg4VbAA4LdvCgIPOp4r2hxIfo0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796117334;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=2Xr4ej5pVVu/L8+yE/6xQYwpFRZfPxV5aiPOLtephn0=;
	b=tFcCByzHXUBS1PYmsHGuisiq66jWFONLt+rs1WWGUSmCJFX1KerP2sVSR6hT8OVgQ7RU
	 NlxeeKG2twngb5cy7L68K/zrRn5FYELJI8rsvaFiQVwO8km/GygcumbfKdnks/Q0SxA7A
	 T7SZbM8er9dFigTjQ9QWhXWNTvZ6N2CGdWEeut0yyfJBwKyUFikYcoPImEhAVjp75Qlte
	 4CD5GenY+fss77LZRpM0S0KUL61sCf63ji/FnxIEXDuc5KQ7vSVxt+G6b3A/fA7iLw8s0
	 MJJYPeM9fZXjYeWKoLnDOj4ALM8Ke0beJ8YFSYHV3HwZekbk7lKdalDfy8YmdvWWO1A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796117334;
	bh=2Xr4ej5pVVu/L8+yE/6xQYwpFRZfPxV5aiPOLtephn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sj8V63YnPtVp3Uhn5WN7gtK5rZ1np92rMLCdLA77RVy2gr+Uveock0AJPJ/J3uD46
	 bIGJ57Hfle+yS4C1E10ultrIzAvz9R1kd4OVHdGR4Z1zQL08e0o5w7wiY6yrXVDBWe
	 5ym/Qn3Oh/pXJQFJD5qJf3yDNBK72SZD7s/8SEoJnUHybgFURP8RX3ZEAFT8yzELcC
	 17hhILEP8Q83beP1z6Nss8VrG6GNZ7UzG47tTEOIJnrkkQO7rU/y27ikJ6XqXB0Zgo
	 598tbTY+Q0eVyG1QN4/G9E34Uaiw06KrVTv35c5NhfduKD/dCfLGZixUjHUf0T4s1o
	 yAMNGGeb/+77A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 161C660E0E;
	Tue,  1 Dec 2026 09:28:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 32019A0F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 17144407AD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G74tDAl_P1ea for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 09:28:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 62EC240728
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Zp8DWiol
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 62EC240728
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2Xr4ej5pVVu/L8+yE/6xQYwpFRZfPxV5aiPOLtephn0=;
 b=Zp8DWiolJKsQfPtsHovelUznU1zT0x1cAsaw/IWFL3IFZ8qvW9H119bUoCkKmhRNVlX69h02+F94+xGuxEZltX6iooIjr/7EjbhdTbmrhf1Z4qckx1Nh+4DrN4toK10WK5t4zAhhW7Bw7noiO1+pGjmHa3gRcjB4Hn3D/GlAqtIc5UgGanW/0GLoyKKJCXFsrNHt4+I88ECu2mxUGkzD+DfppsovXagH5WzhMOMYpUJW6KMi+Ycgn8eAJT6PDWw8EvwBUgWu01cfOVGbYtua8DgbcMlxkguV1Ae6xnMbhyai3I48lMb8B1cVCEwLwt7LT8iEsBpt4rt7YYp61XBtOQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by GVXPR04MB10327.eurprd04.prod.outlook.com (2603:10a6:150:1e2::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:28:44 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 09:28:44 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 3/4] test: dm: add basic SCMI sensor and thermal coverage
Date: Tue,  1 Dec 2026 17:33:36 +0800
Message-Id: <20261201093337.2218928-3-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201093337.2218928-1-ye.li@oss.nxp.com>
References: <20261201093337.2218928-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0050.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::12) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|GVXPR04MB10327:EE_
X-MS-Office365-Filtering-Correlation-Id: 09e4178c-0826-4b0d-26e5-08df4f8d7e86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|1800799024|376014|366016|6133799003|22082099003|18002099003|3023799007|261021135927099003|56012099006|261022113327099003|11063799006|261022105027099003|261026135527099003|261022115727099003|261022075727099003|261026130827099003|261026121527099003|261026140227099003|261028144727099003|261021133027099003|261102123227099003|261009223027099003|261021130227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: /ZBhCyzXzRz5NfMLnamdy8g63CpbKr/9kkLSx1ZprjnGGgDaDWatZXMhLW5WdIl5LTGDWzpDYgNffILa0Buep8EJwVz5fEhEVuZAvANrQsM0gUp5/UR9kIb6j7UBx6EqBfX5ldi92kOhLdpCju+t5EKE8DYBfcsYNZnrQK6VLuVf0oVkcnHd1lso8Z1tfXyPeXxSgf6q3lRo4WguNodEaLYMJJVsQMwuyIiev6ko7fB/WMCy9DPpEksaYQzcdT82IDbiBrNY74Lv8idIOevkBkVkBdAMWINfVG/NKn4eRDPhaWFrw4NKRCyaMVwaBgWxROeUZfcMSE8eMzzDHOGGce8LjfRYvuwrWbBoBkohImzrG9CYpl+zPvWll4H8Dn4MVQKgdpVLLPFX/7tnX7ooxIVRomnTsZ6oPOvAVgoueN9K0uh6rxuS39FW5fird92eshY/nXitvtKN5e4bbIUf4gxf6fsn2fQccC2E7XW4ZNstyKgzCBEm1HF0yPOzRCgtnF69Z+Ys8izoiyCokBqzcwsPYWDbA5dkVC5FnSHVGYcBtgQ8Vg7NHWt374y4aA9kS0jyGsEcXKxxbrGdcAxtET7PdRVvn+zI+CH59qtZ1R+075HJteoN9UAY9b/uZUrUyMeFQsYQRIH2/V/eHEpesvJh5xnA7JaMMYNK7d5PqwE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM0PR04MB5121.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(1800799024)(376014)(366016)(6133799003)(22082099003)(18002099003)(3023799007)(261021135927099003)(56012099006)(261022113327099003)(11063799006)(261022105027099003)(261026135527099003)(261022115727099003)(261022075727099003)(261026130827099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021133027099003)(261102123227099003)(261009223027099003)(261021130227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XjfYDlNtW+nbOVWlQtRecqIJSLf0c7uCk51gArJgCzWzMhchpS/bfQSmwbMt?=
 =?us-ascii?Q?XrC+NgXo7rz1IiXET00mdlsI9CPbiv669jUGpggm4LxbiKO+ZEceAh3t3C0i?=
 =?us-ascii?Q?LcztwDZbdv6JU0/+qEbFRaaP6WTU2ySa0hEz56xsYdikFGe1rbihqz26V6ec?=
 =?us-ascii?Q?0jCmSRWecC2Wc/Be5tvbNGKCIP6r2hiaQqPXyQ8UWJE9+2I24QPfbny5rEi6?=
 =?us-ascii?Q?Tq1ZMiu2FriyYoWI83vnFTbS7N3PbxKW1u9xH84agr6SmHjZDjzSFBaCskHG?=
 =?us-ascii?Q?a990J9rvzTO6L5BA9Ote9e4svy9chXTsxc2x1aURedPKLBsGZ6A1nJulKNnH?=
 =?us-ascii?Q?YPr7ec14znpWOKNNaJ0JjQykjkZk2YFIAez7OhRoZ37DlDjTsHoGL9lB3H3F?=
 =?us-ascii?Q?v2iOcHpdJG94ODClsmdQk3kNTHEvjAjaeJQOc2G2Sj9OCl+2DDG5sasgiE8R?=
 =?us-ascii?Q?jb3LaBafFTaIdKr2x444AG6SQzSDOgMQ+nDQTk8/NX2owU0r0ZA5hHX27OmV?=
 =?us-ascii?Q?IXspmdLmo+gw9h3mDMNKaeKwQD6QvwixGtFKxqPsGrxDrqCYSB4BVDFvFcTF?=
 =?us-ascii?Q?W98W3+6SIpWaNZifS7Iv81IEPQiNjYih/uEI/jh8c5UKRKAGK6so5hv1m9sm?=
 =?us-ascii?Q?YGaQD3shpq2CbITs0XKSPXrd4HA1d1AGdxgSwWL7OJQIjf0hr34JLb6nB27w?=
 =?us-ascii?Q?lLWpaTPO6lF6fr9sslVoDiBxjBqpZgc6HcWZVSpJU9Y6mcepu30ZPoy2Y8Nh?=
 =?us-ascii?Q?/I0ah5GeE7PZ0O5u2ZMOA3LuNEYtoCL7HWQIdl7WYVqT9egBQH7qbAQL7kID?=
 =?us-ascii?Q?rkKsbmA4rFxRe1iBaNEfX9EIm2erfwt6TWEfJRaYjUuXHSTNomNSDjjfcn2K?=
 =?us-ascii?Q?WJ+h+OpSJDgWZKfBGRBNmKF4qVuZXYLd2Po4tFZdjBSL+CmTeYop5CDgDBn8?=
 =?us-ascii?Q?Cb1TGQS3sXctTkBrP2WrtyWvjs7ajg/bTsX/g+erwOXNLaRu27CtWGZtSsgQ?=
 =?us-ascii?Q?ue+jS8D7XcVyvn2pDLnf4B0x9CR4RqrlEIXKwR1FSoY4vPWGxuTgf1l1zU13?=
 =?us-ascii?Q?Q8Zz/4eNJIGVoOV7JliY7w1s05ZgG1N9N3voz5/qBLfKTpdXsL4OH2UZ8Qsv?=
 =?us-ascii?Q?hc/sphAIK3hugAi+18aYUTWBkH4+0hLBLMgCaQO+oASHnMhn078hLF6BdOyx?=
 =?us-ascii?Q?8L7eZiWRlrUljjyUvaZiZC+4czCl2Ds04XU3/APkIqxnwvXSuMI7u4eNpJQU?=
 =?us-ascii?Q?FUzXK9g34oRsxMIkj95W2J5RdZnodX1LuVyU2URgfpwJU1jqxsc3mEFByeL9?=
 =?us-ascii?Q?aH9lqOmnIyoc6fPdOcnYfQ7+bBnILWHtbQFQCzPBNYUgAzCRTZjGDVUI6Kij?=
 =?us-ascii?Q?PwLWI0+5Cju7XnSPWKdvxqgabY1Fk1DX80VoMLqZTejawFiP5FVE0ZKuZzM0?=
 =?us-ascii?Q?y+YdGHKOijHJtLGEffCIYsi/Mws2fOV39eAK8Nl+vBxexoh/2ZpoGPiWainP?=
 =?us-ascii?Q?MfFgWxDtPIU1ZF9hGbOACENIW52VojgSWxv6/HJQf0hlLah3iolWRk/SfLtd?=
 =?us-ascii?Q?8XBqjiR0Yf6J8K3M1G13OaVFqfZBsvtz/lM6YoL5YD2rPeqphnKrV64q28jD?=
 =?us-ascii?Q?tucG8GEqaFoV8ozgISSQQdstOJssJaifcApPzIj77ge6HtNcULzhfJkVD1bJ?=
 =?us-ascii?Q?bgwphKsecgbeyK1+pOz1ZXbCnuXFVMJVTzXeut/PzH/ltWyfzMjlE2UH9iBn?=
 =?us-ascii?Q?/1aZUElnIn2UYOF0EjopS3zFX8IWVHY=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09e4178c-0826-4b0d-26e5-08df4f8d7e86
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:28:44.3899 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KFErNjTXAMjVZWKJfVOA2EDk9s/HTJZdRFa+FkrnRb7JVCmvG58HoVS2XqD/8FStcVuLGGcacLEFXYsZBVQttTymKzvTKMOLk9sTVHBbPd0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10327
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

Extend the sandbox SCMI agent to emulate sensor discovery, readings
and configuration. Add sensor and thermal-zone DT fixtures and
enable SCMI thermal support in the sandbox configuration.

Add one functional test for sensor metadata, scalar readings and
enablement. When thermal support is enabled, also check the
DT-selected zone's temperature in millidegrees Celsius.

Assisted-by: Github-Copilot:gpt-6.1-sol
Signed-off-by: Ye Li <ye.li@nxp.com>
---
 arch/sandbox/dts/test.dts                  |  34 ++++
 arch/sandbox/include/asm/scmi_test.h       |  31 ++++
 configs/sandbox_defconfig                  |   1 +
 drivers/firmware/scmi/sandbox-scmi_agent.c | 186 ++++++++++++++++++++-
 test/dm/scmi.c                             |  66 +++++++-
 5 files changed, 316 insertions(+), 2 deletions(-)

diff --git a/arch/sandbox/dts/test.dts b/arch/sandbox/dts/test.dts
index 02a9ca29b79..2ab9e0f42ed 100644
--- a/arch/sandbox/dts/test.dts
+++ b/arch/sandbox/dts/test.dts
@@ -853,6 +853,11 @@
 				linaro,sandbox-channel-id = <0x14>;
 			};
 
+			sensor_scmi: protocol@15 {
+				reg = <0x15>;
+				#thermal-sensor-cells = <1>;
+			};
+
 			reset_scmi: protocol@16 {
 				reg = <0x16>;
 				#reset-cells = <1>;
@@ -2216,6 +2221,35 @@
 		compatible = "sandbox,thermal";
 	};
 
+	/* Inert provider: leave the original sandbox thermal fixture untouched. */
+	scmi_test_foreign_thermal: scmi-test-foreign-thermal {
+		#thermal-sensor-cells = <1>;
+	};
+
+	thermal-zones {
+		scmi-test-high-bit {
+			polling-delay = <0>;
+			polling-delay-passive = <0>;
+			thermal-sensors = <&sensor_scmi 0x80000002>;
+		};
+
+		scmi-test-second {
+			polling-delay = <0>;
+			polling-delay-passive = <0>;
+			thermal-sensors = <&sensor_scmi 7>;
+		};
+
+		scmi-test-disabled {
+			/* A matching provider must not bind a disabled zone. */
+			status = "disabled";
+			thermal-sensors = <&sensor_scmi 0x80000002>;
+		};
+
+		scmi-test-foreign {
+			thermal-sensors = <&scmi_test_foreign_thermal 7>;
+		};
+	};
+
 	fwu-mdata {
 		compatible = "u-boot,fwu-mdata-gpt";
 		fwu-mdata-store = <&mmc0>;
diff --git a/arch/sandbox/include/asm/scmi_test.h b/arch/sandbox/include/asm/scmi_test.h
index c9717118bcb..7a4c19434e2 100644
--- a/arch/sandbox/include/asm/scmi_test.h
+++ b/arch/sandbox/include/asm/scmi_test.h
@@ -57,6 +57,25 @@ struct sandbox_scmi_voltd {
 	int voltage_uv;
 };
 
+/* Sensor wire attributes are kept raw to test the protocol bit layout. */
+struct sandbox_scmi_sensor {
+	u32 id;
+	u32 attr_low;
+	u32 attr_high;
+	char name[16];
+	s64 value;
+	u32 config;
+};
+
+#define SANDBOX_SCMI_SENSOR_COUNT 4
+
+enum sandbox_scmi_sensor_page {
+	SANDBOX_SCMI_SENSOR_PAGE_OK,
+	SANDBOX_SCMI_SENSOR_PAGE_ZERO,
+	SANDBOX_SCMI_SENSOR_PAGE_TRUNCATED,
+	SANDBOX_SCMI_SENSOR_PAGE_REMAINING,
+};
+
 /**
  * struct sandbox_scmi_agent - Simulated SCMI service seen by SCMI agent
  * @pwdom_version: Implemented power domain protocol version
@@ -78,6 +97,18 @@ struct sandbox_scmi_agent {
 	size_t reset_count;
 	struct sandbox_scmi_voltd *voltd;
 	size_t voltd_count;
+	/* Per-agent sensor fixtures and targeted faults. */
+	u32 sensor_version;
+	struct sandbox_scmi_sensor sensor[SANDBOX_SCMI_SENSOR_COUNT];
+	enum sandbox_scmi_sensor_page sensor_page;
+	u32 sensor_fault_command;
+	s32 sensor_status;
+	int sensor_transport_error;
+	bool sensor_short_reply;
+	u32 sensor_page_max_desc;
+	u32 sensor_config_get_calls;
+	u32 sensor_config_set_calls;
+	u32 sensor_config_wire;
 };
 
 /**
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 9bc64d898fa..eb2f64daf52 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -355,6 +355,7 @@ CONFIG_SYSINFO_SANDBOX=y
 CONFIG_SYSINFO_GPIO=y
 CONFIG_DM_THERMAL=y
 CONFIG_PMBUS_THERMAL=y
+CONFIG_SCMI_THERMAL=y
 CONFIG_TIMER_EARLY=y
 CONFIG_SANDBOX_TIMER=y
 CONFIG_USB=y
diff --git a/drivers/firmware/scmi/sandbox-scmi_agent.c b/drivers/firmware/scmi/sandbox-scmi_agent.c
index 832bfb55711..1a1a3543132 100644
--- a/drivers/firmware/scmi/sandbox-scmi_agent.c
+++ b/drivers/firmware/scmi/sandbox-scmi_agent.c
@@ -12,6 +12,7 @@
 #include <scmi_protocols.h>
 #include <asm/io.h>
 #include <asm/scmi_test.h>
+#include <asm/unaligned.h>
 #include <dm/device_compat.h>
 #include <linux/bitfield.h>
 #include <linux/kernel.h>
@@ -67,6 +68,9 @@ struct scmi_channel {
 static u8 protocols[] = {
 	CONFIG_IS_ENABLED(SCMI_POWER_DOMAIN, (SCMI_PROTOCOL_ID_POWER_DOMAIN,))
 	CONFIG_IS_ENABLED(CLK_SCMI, (SCMI_PROTOCOL_ID_CLOCK,))
+#if CONFIG_IS_ENABLED(SCMI_SENSOR)
+	SCMI_PROTOCOL_ID_SENSOR,
+#endif
 	CONFIG_IS_ENABLED(RESET_SCMI, (SCMI_PROTOCOL_ID_RESET_DOMAIN,))
 	CONFIG_IS_ENABLED(DM_REGULATOR_SCMI, (SCMI_PROTOCOL_ID_VOLTAGE_DOMAIN,))
 };
@@ -1102,6 +1106,168 @@ static int sandbox_scmi_voltd_level_get(struct udevice *dev,
 	return 0;
 }
 
+/* Sensor protocol. Use wire offsets, not host structure sizes/alignment. */
+#define SANDBOX_SCMI_SENSOR_PAYLOAD_SIZE 100
+
+static size_t sandbox_scmi_sensor_desc_size(struct sandbox_scmi_sensor *sensor,
+					    bool legacy)
+{
+	if (legacy || !(sensor->attr_low & BIT(8)))
+		return 28;
+
+	return sensor->attr_high & BIT(8) ? 32 : 52;
+}
+
+static int sandbox_scmi_sensor_reply(struct scmi_msg *msg, s32 status,
+				     size_t size)
+{
+	if (!msg->out_msg || msg->out_msg_sz < size)
+		return -EINVAL;
+	put_unaligned_le32(status, msg->out_msg);
+	msg->out_msg_sz = size;
+
+	return 0;
+}
+
+static int sandbox_scmi_sensor_process(struct udevice *dev, struct scmi_msg *msg)
+{
+	struct sandbox_scmi_agent *agent = dev_get_priv(dev);
+	struct sandbox_scmi_sensor *sensor = NULL;
+	u8 *out = msg->out_msg;
+	size_t size, offset;
+	u32 id = 0, count, i, index;
+	bool legacy = agent->sensor_version == 0x10000;
+
+	if (!out || msg->out_msg_sz < 4)
+		return -EINVAL;
+	if (msg->message_id == SCMI_SENSOR_DESCRIPTION_GET ||
+	    msg->message_id == SCMI_SENSOR_READING_GET ||
+	    msg->message_id == SCMI_SENSOR_CONFIG_GET ||
+	    msg->message_id == SCMI_SENSOR_CONFIG_SET) {
+		if (!msg->in_msg || msg->in_msg_sz < 4)
+			return -EINVAL;
+		id = get_unaligned_le32(msg->in_msg);
+	}
+	/* Count configuration attempts to check skipped and failed requests. */
+	if (msg->message_id == SCMI_SENSOR_CONFIG_GET)
+		agent->sensor_config_get_calls++;
+	else if (msg->message_id == SCMI_SENSOR_CONFIG_SET)
+		agent->sensor_config_set_calls++;
+	/* Model the original SMT transmit check for a 128-byte channel. */
+	if (msg->out_msg_sz > SANDBOX_SCMI_SENSOR_PAYLOAD_SIZE)
+		return -ETOOSMALL;
+	if (msg->message_id == agent->sensor_fault_command) {
+		if (agent->sensor_transport_error)
+			return agent->sensor_transport_error;
+		if (agent->sensor_status || agent->sensor_short_reply)
+			return sandbox_scmi_sensor_reply(msg, agent->sensor_status, 4);
+	}
+	for (i = 0; i < SANDBOX_SCMI_SENSOR_COUNT; i++) {
+		if (agent->sensor[i].id == id)
+			sensor = &agent->sensor[i];
+	}
+	switch (msg->message_id) {
+	case SCMI_PROTOCOL_VERSION:
+		if (msg->out_msg_sz < 8)
+			return -EINVAL;
+		put_unaligned_le32(agent->sensor_version, out + 4);
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, 8);
+	case SCMI_PROTOCOL_ATTRIBUTES:
+		size = 20;
+		if (msg->out_msg_sz < size)
+			return -EINVAL;
+		memset(out, 0, size);
+		put_unaligned_le16(SANDBOX_SCMI_SENSOR_COUNT, out + 4);
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, size);
+	case SCMI_SENSOR_DESCRIPTION_GET:
+		index = id;
+		if (index >= SANDBOX_SCMI_SENSOR_COUNT)
+			return sandbox_scmi_sensor_reply(msg, SCMI_INVALID_PARAMETERS, 4);
+		/* Firmware selects the page, independently of client capacity. */
+		size = 8;
+		count = 0;
+		for (i = index; i < SANDBOX_SCMI_SENSOR_COUNT &&
+		     count < agent->sensor_page_max_desc; i++) {
+			offset = sandbox_scmi_sensor_desc_size(&agent->sensor[i], legacy);
+			if (offset > SANDBOX_SCMI_SENSOR_PAYLOAD_SIZE - size)
+				break;
+			size += offset;
+			count++;
+		}
+		if (msg->out_msg_sz < size)
+			return -ETOOSMALL;
+		memset(out, 0, size);
+		if (agent->sensor_page == SANDBOX_SCMI_SENSOR_PAGE_ZERO) {
+			put_unaligned_le32((SANDBOX_SCMI_SENSOR_COUNT - index) << 16,
+					   out + 4);
+			return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, 8);
+		}
+		put_unaligned_le32(count |
+			((SANDBOX_SCMI_SENSOR_COUNT - index - count) << 16), out + 4);
+		offset = 8;
+		for (i = index; i < index + count; i++) {
+			sensor = &agent->sensor[i];
+			put_unaligned_le32(sensor->id, out + offset);
+			put_unaligned_le32(sensor->attr_low, out + offset + 4);
+			put_unaligned_le32(sensor->attr_high, out + offset + 8);
+			memcpy(out + offset + 12, sensor->name, 16);
+			offset += 28;
+			/* LOW[8] extended; HIGH[8] axes, HIGH[21:16] axis count. */
+			if (!legacy && (sensor->attr_low & BIT(8))) {
+				put_unaligned_le32(123, out + offset);
+				offset += 4;
+				if (!(sensor->attr_high & BIT(8))) {
+					put_unaligned_le32(456, out + offset);
+					put_unaligned_le64(-40000LL, out + offset + 4);
+					put_unaligned_le64(125000, out + offset + 12);
+					offset += 20;
+				}
+			}
+		}
+		if (agent->sensor_page == SANDBOX_SCMI_SENSOR_PAGE_TRUNCATED)
+			offset--;
+		if (agent->sensor_page == SANDBOX_SCMI_SENSOR_PAGE_REMAINING)
+			put_unaligned_le32(count | (7 << 16), out + 4);
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, offset);
+	case SCMI_SENSOR_READING_GET:
+		if (msg->in_msg_sz != 8 || get_unaligned_le32(msg->in_msg + 4))
+			return sandbox_scmi_sensor_reply(msg, SCMI_INVALID_PARAMETERS, 4);
+		if (!sensor)
+			return sandbox_scmi_sensor_reply(msg, SCMI_NOT_FOUND, 4);
+		size = legacy ? 12 : 20;
+		if (msg->out_msg_sz < size)
+			return -EINVAL;
+		put_unaligned_le64(sensor->value, out + 4);
+		if (!legacy)
+			put_unaligned_le64(0x123456789abcdef0ULL, out + 12);
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, size);
+	case SCMI_SENSOR_CONFIG_GET:
+	case SCMI_SENSOR_CONFIG_SET:
+		if (legacy)
+			return sandbox_scmi_sensor_reply(msg, SCMI_NOT_SUPPORTED, 4);
+		if (!sensor)
+			return sandbox_scmi_sensor_reply(msg, SCMI_NOT_FOUND, 4);
+		if (msg->message_id == SCMI_SENSOR_CONFIG_GET) {
+			if (msg->out_msg_sz < 8)
+				return -EINVAL;
+			put_unaligned_le32(sensor->config, out + 4);
+			return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, 8);
+		}
+		if (msg->in_msg_sz != 8)
+			return -EINVAL;
+		agent->sensor_config_wire = get_unaligned_le32(msg->in_msg + 4);
+		/* A zero interval requests no change to the effective interval. */
+		if (agent->sensor_config_wire & GENMASK(31, 11))
+			sensor->config = agent->sensor_config_wire;
+		else
+			sensor->config = (sensor->config & GENMASK(31, 11)) |
+					 (agent->sensor_config_wire & GENMASK(1, 0));
+		return sandbox_scmi_sensor_reply(msg, SCMI_SUCCESS, 4);
+	default:
+		return sandbox_scmi_sensor_reply(msg, SCMI_NOT_SUPPORTED, 4);
+	}
+}
+
 /**
  * sandbox_scmi_of_get_channel - assigne a channel
  * @dev:	SCMI agent device
@@ -1289,9 +1455,12 @@ static int sandbox_scmi_test_process_msg(struct udevice *dev,
 			break;
 		}
 		break;
+	case SCMI_PROTOCOL_ID_SENSOR:
+		if (!CONFIG_IS_ENABLED(SCMI_SENSOR))
+			return sandbox_scmi_sensor_reply(msg, SCMI_NOT_SUPPORTED, 4);
+		return sandbox_scmi_sensor_process(dev, msg);
 	case SCMI_PROTOCOL_ID_SYSTEM:
 	case SCMI_PROTOCOL_ID_PERF:
-	case SCMI_PROTOCOL_ID_SENSOR:
 		return sandbox_proto_not_supported(msg);
 	default:
 		break;
@@ -1329,6 +1498,21 @@ static int sandbox_scmi_test_probe(struct udevice *dev)
 		.reset_count = ARRAY_SIZE(scmi_reset),
 		.voltd = scmi_voltd,
 		.voltd_count = ARRAY_SIZE(scmi_voltd),
+		.sensor_version = 0x30000,
+		.sensor_page_max_desc = 2,
+		.sensor = {
+			{ .id = 0x80000001, .attr_high = 5 | (29 << 11),
+			  .name = "voltage", .value = 3300 },
+			{ .id = 0xffffffff, .attr_low = BIT(8),
+			  .attr_high = 2 | BIT(8) | (3 << 16),
+			  .name = "axis-temperature" },
+			{ .id = 0x80000002, .attr_low = BIT(8),
+			  .attr_high = 2 | (28 << 11),
+			  .name = "temperature", .value = -123456,
+			  .config = BIT(1) | (9 << 16) },
+			{ .id = 7, .attr_high = 2, .name = "second-temp",
+			  .value = 99 },
+		},
 	};
 
 	debug_print_agent_state(dev, "probed");
diff --git a/test/dm/scmi.c b/test/dm/scmi.c
index 3655594c26d..669f93de748 100644
--- a/test/dm/scmi.c
+++ b/test/dm/scmi.c
@@ -18,6 +18,8 @@
 #include <scmi_agent.h>
 #include <scmi_agent-uclass.h>
 #include <scmi_protocols.h>
+#include <scmi_sensor.h>
+#include <thermal.h>
 #include <stdio.h>
 #include <asm/scmi_test.h>
 #include <dm/device-internal.h>
@@ -223,10 +225,12 @@ static int dm_test_scmi_cmd(struct unit_test_state *uts)
 	 * This estimation is correct as far as a corresponding
 	 * protocol support is added to sandbox fake serer.
 	 */
-	if (CONFIG_IS_ENABLED(POWER_DOMAIN))
+	if (CONFIG_IS_ENABLED(SCMI_POWER_DOMAIN))
 		num_proto++;
 	if (CONFIG_IS_ENABLED(CLK_SCMI))
 		num_proto++;
+	if (CONFIG_IS_ENABLED(SCMI_SENSOR))
+		num_proto++;
 	if (CONFIG_IS_ENABLED(RESET_SCMI))
 		num_proto++;
 	if (CONFIG_IS_ENABLED(DM_REGULATOR_SCMI))
@@ -248,6 +252,8 @@ static int dm_test_scmi_cmd(struct unit_test_state *uts)
 		ut_assert_nextline("      Power domain management");
 	if (CONFIG_IS_ENABLED(CLK_SCMI))
 		ut_assert_nextline("      Clock management");
+	if (CONFIG_IS_ENABLED(SCMI_SENSOR))
+		ut_assert_nextline("      Sensor management");
 	if (CONFIG_IS_ENABLED(RESET_SCMI))
 		ut_assert_nextline("      Reset domain management");
 	if (CONFIG_IS_ENABLED(DM_REGULATOR_SCMI))
@@ -457,6 +463,64 @@ static int dm_test_scmi_clocks(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_scmi_clocks, UTF_SCAN_FDT);
 
+static int dm_test_scmi_sensor(struct unit_test_state *uts)
+{
+	struct sandbox_scmi_agent *agent;
+	struct scmi_sensor_info info;
+	struct udevice *agent_dev, *sensor, *dev;
+	s64 value;
+	u32 config;
+	u16 count;
+	int ret;
+
+	if (!CONFIG_IS_ENABLED(SCMI_SENSOR))
+		return -EAGAIN;
+
+	ret = load_sandbox_scmi_test_devices(uts, &agent, &dev);
+	if (ret)
+		return ret;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_SCMI_AGENT, "scmi",
+					    &agent_dev));
+	sensor = scmi_get_protocol(agent_dev, SCMI_PROTOCOL_ID_SENSOR);
+	ut_assertnonnull(sensor);
+	ut_assertok(device_probe(sensor));
+
+	/* Test sensor discovery and a scalar reading */
+	ut_assertok(scmi_sensor_get_count(sensor, &count));
+	ut_asserteq(SANDBOX_SCMI_SENSOR_COUNT, count);
+	ut_assertok(scmi_sensor_get_info(sensor, 2, &info));
+	ut_asserteq(agent->sensor[2].id, info.id);
+	ut_asserteq_str("temperature", info.name);
+	ut_asserteq(SCMI_SENSOR_TYPE_CELSIUS, info.type);
+	ut_assertok(scmi_sensor_read(sensor, &info, &value));
+	ut_assert(value == agent->sensor[2].value);
+
+	/* Test sensor enablement */
+	ut_assertok(scmi_sensor_config_get(sensor, info.id, &config));
+	ut_assert(!(agent->sensor[2].config & BIT(0)));
+	ut_assertok(scmi_sensor_enable(sensor, info.id));
+	ut_assert(agent->sensor[2].config & BIT(0));
+
+	if (CONFIG_IS_ENABLED(SCMI_THERMAL)) {
+		struct udevice *thermal;
+		int temp;
+
+		/* Test the DT-selected thermal zone and millidegree conversion */
+		ut_assertok(uclass_get_device_by_name(UCLASS_THERMAL,
+						    "scmi-test-high-bit", &thermal));
+		ut_assertok(thermal_get_temp(thermal, &temp));
+		ut_asserteq(-12345, temp);
+	}
+
+	/* Restore the original configuration for further tests */
+	ut_assertok(scmi_sensor_config_set(sensor, info.id, config));
+	ut_asserteq(config, agent->sensor[2].config);
+
+	return release_sandbox_scmi_test_devices(uts, dev);
+}
+DM_TEST(dm_test_scmi_sensor, UTF_SCAN_FDT);
+
 static int dm_test_scmi_resets(struct unit_test_state *uts)
 {
 	struct sandbox_scmi_agent *agent;
-- 
2.50.1

