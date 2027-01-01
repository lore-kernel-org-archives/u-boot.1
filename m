Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6557606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 02:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PJGct71O;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ufrl7wKo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B033340600;
	Fri,  1 Jan 2027 02:01:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2zOnzRNlZm4V; Fri,  1 Jan 2027 02:01:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CD25040568
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798768888;
	b=CotyDmlXFyhT1Oldx6vmw4Fy6FkA0ypS+sdNKjWV/pFKf3/JkgPIZao4KC9v4GZoMxGQ
	 K5lmNYqnZx43gHma0xi2hYi9dkrcLgw4YrvNxDTZst0x6/x9TKnxAavabWTwSE0dzO6nV
	 KAY4uboGt3KH7BZZhlHUgeVLujh2ojsuiFMx1E5jm6Dja9Jozz82ws3iOwiHbgsdUrM8F
	 2Eyc0r4zHev7bYAXShIRiBF37kV2CtzyOywOamU+PoVNQD1qrvjnQQNe4RKK+5Tyhf3jB
	 0xuImKy5mZhOm3iL8rjn3RwdebFLGKR0UIa5JX7hkxfZW0DF/4n4hoU7Ek42C9WQWOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798768888;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=VbjRDAiSw/dE7aiVmZC6iZoyX9tHjHSv9u1BBiuqqnI=;
	b=e7F1XtnHncYwMd0MavckGrpbZYajdFd370xTJNnZG6ujW5y2vDBurqk9Ud/923SqVXKP
	 reXme/xHDNUPwBFt7QRpdztBPTv7uSUi/+r6LtVV9H3dIiig/21/TZzsRgCWmAAlL3Bxh
	 y7aNxUOQSpajQP5uTthxPnlxDP1s0WJ0n8RMzXCAhBfqWZHzXU5ds8tbs0rNXSaRvASR8
	 hog8+u0sFT8MLMfYiEDm8ITkKtNqFv5ks+kPieMd5iAZUv61qkwza3zZ33q3GYSFnxTp/
	 Np4lSphhb6L8c31ewfye+f92SORUyzS5futWnRGJSKdXUJNlQ6u6ywStx++x+oqkUgQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798768887;
	bh=VbjRDAiSw/dE7aiVmZC6iZoyX9tHjHSv9u1BBiuqqnI=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PJGct71OdJM7u4vJDHbi8bz9s6qvFutla8zcnLsuU4rcnov6ZEoSKNnQ8EdIdvpMJ
	 b4en80KLLlzVGfTeLBc5L9Hu554+M+EgoAvVcdp9VvjNaOSoDrVsF6S7nPYlFfQy1E
	 R0REnBAMneTXWG4PEDLspH3gkYi4qTSI+1l2kTKg2HRey193QqmXfQh4GZT477IDAs
	 Hp2Kyz7evNg3oVE4Mc/0iFez3L0BFgUE1DzGpTtia+NLx2VFndqiuVDl8GxB5ocqfv
	 6l2Gvho0Fkv8cg9pgnXYPSkp889zKHhAWnn4Vi6a9MEogK2PV/AOcAvkGfNXq9mtxF
	 H/Y+aZU2Hnh2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD25040568;
	Fri,  1 Jan 2027 02:01:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 20685DC7
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 11C2080B7F
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0mr7vfL7rBRK for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 02:01:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 659C680B3D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ufrl7wKo
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 659C680B3D
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VbjRDAiSw/dE7aiVmZC6iZoyX9tHjHSv9u1BBiuqqnI=;
 b=Ufrl7wKogZcYf3hHycS+tK1e0fIKv626VsNEQeiTKouKpOhxEKSdGkQMf3ak+CHftKItch/7h87TlxP4io7As6hdwU+aSur7B1EaAMyIEFfR7QooTkT1s+mcVbxumCmEHDuI2YyyuxWnGAel6rnCZrws8Mv7nQaDC9jC0FjwIL5Y2lHFlBB9kOG383qrT2eUew15K3UCScXrdn7VxIG26XLyMONJ+FLSSIJZMvgyw6ldeeC5OymsiCorusjd+P7dUx493WqN8oJYtS2lLOcsJvFXK+MPTplP4p2g1Q2TxWCCAzppLlOWg0ZUiZbtveua5ClQXIeTxaAmZr9DoKkeuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU4PR04MB12347.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 1 Jan 2027 02:01:17 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 02:01:17 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Subject: [PATCH 0/4] arm64: add frame-pointer stack traces to U-Boot and
 SPL
Date: Fri, 01 Jan 2027 09:56:51 +0800
Message-Id: <20270101-dump_stack-v1-0-4995fb517cfb@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOMHN2sC/yXMyw5AMBBA0V+RWWuijVf8iojQThnikQ4iEf+uW
 J7FvRcwOkKGIrjA4UFMy+whwwB038wdCjLeoCKVSqUyYfZprXlr9Chy2RodJXFuUws+WB1aOr9
 ZWf3mvR1Qb+8B7vsBaUm7w24AAAA=
X-Change-ID: 20261227-dump_stack-81bdc0548f6f
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Casey Connolly <casey.connolly@linaro.org>
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Greg Malysa <malysagreg@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Thomas Perrot <thomas.perrot@bootlin.com>, 
 Josef Schlehofer <pepe.schlehofer@gmail.com>, Peng Fan <peng.fan@nxp.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2P153CA0051.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::20)
 To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU4PR04MB12347:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0f48866f-c875-4b68-87ca-f600144a101b
request-id: 86485042-5d0f-4ed3-fd77-08df67ab1f4b
X-MS-Office365-Filtering-Correlation-Id: 86485042-5d0f-4ed3-fd77-08df67ab1f4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|19092799006|366016|23010399003|261223233116899003|18002099003|10067099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: J0LKiaCIsbKdanuY3XtxkRRzkGM2QM9gULY88URRuSe1U7SbR9vM8u7z5E4vjotBfJaGZ+Gj4UhfqV1WRnLB4pDgrnnYz0coBwLMV4qvJPMahCLfSrLOav9xJfCQQk4U+O9e/AzARme+Sl6Tsa0RYhYdgbLkxzagjsxSqOELJoF2QoYbGSra+k3DCyNBaggv8JiSX/Qj6dBAf1bEH0BE6GbNb9n9Y4R3Wdwkdx1nH2/nF/CtebDd0P5qVLifeAgLTmW4V0ZbIqQ5W2hhHJd74eZO5H7sdsBIJYNLWYjy3nE5f4qxx2GraXoNiAdaFzhYoPiLJcCvSy8LbvJP5IWD6evgMejIVXd5GoQmPvBB7jr8Zs9rmCxRvemexin6OPrmD5SxFqJQwN1h0igJIMn70BRrNegnjLCO0Q+zATZo7flCnj4OLUevAjelD9QjXU/BmEpJkk6KUSVq9znpzsUl5I9uSb9onTso1be7Cz+DpUY86/y8qR1J02nJGABsWRLiXgWkoBB01ouWJAdVvIQkA/jdiCchceILSNrofY/pDxUjXuztvdchD+beCXIOxbKbxLshrpYmWbkhEtqn7dFdnzCz2VK9fXevdp3epDoQDw+j9bJLbTDGpXteR52J7dMF
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(19092799006)(366016)(23010399003)(261223233116899003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RWtDT01HV3NHT0pSSFNoa3NzbCtoaUNNSEZaSXZmdlZtZ0tmMWxlSTRlNEI0?=
 =?utf-8?B?OVNMaVl1ZDhraFVTM29SR3VHMU9oQU1ZemZMRmJNWExIZUFWYm4vYU9QZlg0?=
 =?utf-8?B?OEs2ZHYycVFHVVpHRThqVXl5akptRlkvU3J5dWwwZmhjL0tHUWdrUlFKODhG?=
 =?utf-8?B?S0tVTkxOSlY3NTl4VG9jOTBTbGs4bDhnelcrSGNrcVBkdzRKakloV3loWHhR?=
 =?utf-8?B?K3dRRTZ3eGNMMEVGUENlWEQ5OXp0N2FhbzFsaFRkK1lHV2l3RUM1ejNmcHhK?=
 =?utf-8?B?UklhdER5UTZBbWVEMFgySmlNYm5EOFQ0bVRVcHZtTzNZVkk5bDRqcHJoT2xj?=
 =?utf-8?B?NXM4bzZJbE82RzJVMGlHenVISEt3MzFVY0xsV2IzbUxmR2xURzJ1Nmk4NHNJ?=
 =?utf-8?B?aDh5ZkFBaU9mTTdMVStWZDc5dml1Q1pMQUZuTFlUak45SmlMVkVlMVd6dlo4?=
 =?utf-8?B?bnFVTjJ4NUQvSXJGZUZHaVlpZHR3TUJoeTNlWnFObHdmcUZubm5YV1VnNGNO?=
 =?utf-8?B?eUVRVElvMlAybXpYNXBocTVSMGRGMXYyN09TQXhwc2M3cnl6WUtHZ3ZOWGZl?=
 =?utf-8?B?SUZwZXFpcG1uY0ZBQ0VqdFgvWk43ZktBRVpsMEloVWt2eTY5akVkblVrNUVs?=
 =?utf-8?B?YlFZdFJxZ1dLRkpjUlgrSTQweWc3bWh1WVVzaUlXZXorK1VXNGZ4K1pnaVZ6?=
 =?utf-8?B?cDRMWWwxM3BDeDhGbC9sdFJKYnd3ODdZSEJrWTc3R0dRK0NOalJiVmZ3ck5I?=
 =?utf-8?B?eEhFV3FpcTMyUGUyRlR2VG0rTjBKNUpmd0NqbDcvYXpzaDZPMGp5YjhvWm4w?=
 =?utf-8?B?MHR2WG9sQlRyekZNcFE1ZnpRb1lPaW5hVVFneFEyVitSaGFTbjl4ZDh1bnVw?=
 =?utf-8?B?WWRkcW4wWG05UWdDcXhvNzFjeENQUUtrSVdZYXZ5cGVxb1h3a2hzeks4VmpL?=
 =?utf-8?B?cUdKcnpjNGlHaGFSY3pZZXAzWC9FMkRPY3F0bDBFRGtTZzUwTktGblZVSWo0?=
 =?utf-8?B?Z28rZWZuTlp2SExlMDRaM3JGaDVBN0IwSnJNSmtzVzc0ZzJFQWxzR0tOc0FH?=
 =?utf-8?B?LzBDdkZ1anRnUXh4VFkxYjlYWWtVblhoOFJGVjZoNUxJTXhOdnJlN1Jvb1JO?=
 =?utf-8?B?MUFZME9nUElHblBwY29RblZ3bkMzajRRUDNEcnlKckZaL0ZJWVVoalRrYWlU?=
 =?utf-8?B?NTlrSTRYZ2pjOEFtVFNCUFRxK0NKYWo2U3FUNmxmQnc0eXdwWFF3YWM3UXk0?=
 =?utf-8?B?eEJMLzArSitWWkgxelRnR1FzU3BPWHNFcW5LeFNaRVN6N3JDN3Z4VjU0Vy9v?=
 =?utf-8?B?djRUWXl1RC9DNG1VNkVyWUt1MVhQSnNRL2J1UmM4cjFtZ3RNL3Y4UEwvenNj?=
 =?utf-8?B?QXo3eGVpa29LVkpsQ0x3Qko2dytCaWd3a3JCaThyZDk3dktnckR5NTlVOGVv?=
 =?utf-8?B?TERRYnpvaGs2N0Y3ZnkwajNOejVDSUUvbU1Ud05HK3M5OERiWjR5QThkMUhK?=
 =?utf-8?B?cE8vWGRwVmZpYkxhL044eFJSazlTWXlWWVdLbS9lMEVmZ0FzcU4wblVhWHR6?=
 =?utf-8?B?cG11cFJrMHNTazA2TjlDZVk5ek9McGlwd0h5UnlhdGx2cDhaeU9uRDZleTVy?=
 =?utf-8?B?QnpkNENYdzRLdUxwNTRDbm9meGtoL0Q2a2JGdXU5U1gydEVhSzJHZW80d211?=
 =?utf-8?B?VFhsNlNXczdaa2F5ak9tSHdpQ05qT25vdEVXVXhTa3BxY0xybTk0d1dEaVZq?=
 =?utf-8?B?alJWNG1Tc2t4K2FKQ0tjMk9FTEJOdXlGRGtrd3VQT3VKN0Qwb2cweTlzMFhT?=
 =?utf-8?B?bW9BTGo5ZEJrRGYrbUdBbDFDd2ZyZHV4cExZVnBlSWtsYnczcEtMU0ZJc3FS?=
 =?utf-8?B?bnl6OVE4Tkt3TFUxSHFIZU9TdExTV3hYYjNNMHVsU2VJSXR4RHk5YTBXejV5?=
 =?utf-8?B?aWJmVmlUanZTVHA3cW53dFJKZmtIOGczZGhPb0R4dnNyZnRjbHdUODk5RTFx?=
 =?utf-8?B?dUtlUHZsZXdMcmpnOE5OcWphSzQ4WkJlZGZOaC9SeWZmWE4zalJrdmcvM2gz?=
 =?utf-8?B?SEdpazJ6bXZ3YkgrclIzU2hFMFRnaTZyaVMzSE80YWxrTnpPSTNMa294KzNW?=
 =?utf-8?B?NGFMa1FvL1IxQnNXKzRVWFoxVldGODJ5UGFScDVjKzEzQmY2MEk1dk5sVzFi?=
 =?utf-8?B?bnJqZitUVStTWG5peFdBcmNOOTZlTWRJdkN0bWlDR3ptOGt6bnI1eGFTSndu?=
 =?utf-8?B?MUUrakJlYm96cHU0QmFibml6WVVYQUh5bHBHbU9SU2MySDhpbWJNMlJWellN?=
 =?utf-8?B?ODdKSjFzektDMG0zQ0toM3RWVlNSVHphOFdnWGtZZWJvbnpWL1VlTUQ0TG1E?=
 =?utf-8?Q?dwRHzYM6T/h/Rl473vhSSm+ql0cejf3PGW6+w?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86485042-5d0f-4ed3-fd77-08df67ab1f4b
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 02:01:17.6693 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P4IM/e6PWEXXsIpoPbwpqB5HBUO37qJnptFbnXRqPfLbPdfmrH+OArSorcNS8/NAlTsxrvm05haZtNyRdb/9ofaw2ieNrh68rYfwMzIlAlth0faqZdbEZDiuFc4SWAfe
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB12347
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A register dump identifies the faulting instruction but does not show
how execution reached it. Add opt-in frame-pointer stack traces to
AArch64 U-Boot proper and SPL. U-Boot proper provides a stacktrace
command, and both stages support dump_stack() and exception traces.

Reuse the existing RISC-V FRAMEPOINTER and SPL_FRAMEPOINTER Kconfig
options without changing RISC-V behavior. The unwinder checks frame
records against the active stack bounds and stops on invalid records.

In SPL, it handles both the initial stack and the stack used after the
optional move to DRAM.

Exception traces start at the saved ELR. Subsequent frames print call
sites rather than return addresses. All addresses are printed as linked,
so they can be passed directly to addr2line with the matching u-boot or
spl/u-boot-spl ELF. This series does not embed a symbol table.

The first two patches are from Heinrich Schuchardt in the earlier ARM64
backtrace series [1]. The remaining patches add bounded unwinding and
wire it up for U-Boot proper and SPL.

[1] https://lore.kernel.org/u-boot/20250729-b4-arm64-backtrace-symbols-v5-0-0009c4620a46@linaro.org/

CI: https://github.com/u-boot/u-boot/pull/1114

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Heinrich Schuchardt (2):
      arm64: initialize the frame pointer register
      Kconfig: make CONFIG_FRAMEPOINTER available on arm64

Peng Fan (2):
      arm: armv8: add frame-pointer stack traces
      arm: armv8: support frame-pointer stack traces in SPL

 Kconfig                           | 26 ++++++++++++
 arch/arm/config.mk                |  5 +++
 arch/arm/cpu/armv8/u-boot-spl.lds |  1 +
 arch/arm/include/asm/ptrace.h     |  1 +
 arch/arm/lib/Makefile             |  1 +
 arch/arm/lib/crt0_64.S            |  9 +++-
 arch/arm/lib/interrupts_64.c      |  2 +
 arch/arm/lib/stacktrace.c         | 89 +++++++++++++++++++++++++++++++++++++++
 arch/riscv/Kconfig                | 21 ---------
 cmd/arm/Makefile                  |  1 +
 cmd/arm/stacktrace.c              | 14 ++++++
 doc/usage/cmd/stacktrace.rst      | 45 ++++++++++++++++++++
 include/dump_stack.h              | 18 ++++++++
 include/linux/compat.h            |  2 +-
 test/py/tests/test_stacktrace.py  | 33 +++++++++++++++
 15 files changed, 244 insertions(+), 24 deletions(-)
---
base-commit: 4e1287c78c94482dd492405e7cce71df8aeeafde
change-id: 20261227-dump_stack-81bdc0548f6f

Best regards,
--  
Peng Fan <peng.fan@nxp.com>

