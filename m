Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C47606A689
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 21:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jlx0DWyP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9762860B6E;
	Wed, 16 Dec 2026 21:42:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vbAXFI86FUSg; Wed, 16 Dec 2026 21:42:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD30160B42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797457378;
	b=AKyj62P4kM8kz9Cp/zbfLcVjQeN9dXqlL/2ZWw94eBEP3VLIj4bh2coQ07GChmTZtw18
	 ljrrtCNd2DIMLO/Hi1E4PKDCQQ5xy5r0UARRCJA5wH0Wk+72OA8LhjZQR6ZWgZhaj3Sne
	 4raZU5jII6zKvYJknBWjpsUUJv70p9if9Y3QK0Z5d9u0mIccg98/N/sVMqsTrqQkuHIpz
	 q4yw1X+HMLPFI4VFfxI1BiXH/wr7fy0CSBZ2OC91P0CnuBvfRu26jUS1vkuEx6NAgHtwv
	 4UaHie2GMpzWQdbJfLhn3+E8ANamsbweirCi9O5UegDhlvT20ge7LvRjRyob04JuxJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797457378;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-AtpMessageProperties:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hvO9lciJ6f1IS7LGZH8X1UaqElR4xjgdKxBRgQCZW6E=;
	b=JPMWDsjuJP/WJcHf3wrn2m5x/+xzFBqPqouZHuZnFrRUKdAwzkV8aoEUqIekvKhs2DAi
	 u2C8p7nv+q3Ij0MYnM4LlBJpHmnpKyhbQ8Ab7JHQRKXSoGuSCKFmDgQi/7xNuYD8xvrnZ
	 J6LTOs7oxPVmr4/CcurmNv7ar5S0GNWhTCiA2MIMa7inn7Chc+qbKw1mzMm8/Tb2vtbZi
	 yEPU38g7KrUp1rw68q4SHE9pcqIH02I3QNf/knbEU+o5lQ529GnhqGXIeNQZ/4avQYNZ9
	 EQao5+mU/AbYD1D/Cr9GAECh8Q/XBp6N0A+OobzWw/r1oFKXgKroWkzg7seTgYJEv/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797457378;
	bh=hvO9lciJ6f1IS7LGZH8X1UaqElR4xjgdKxBRgQCZW6E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jlx0DWyPQRKLppGIGyrj3ss+yayxFLREMvoTHZbowsFJOgE1zSu09FDCbc58iU2y5
	 yWCGj5JiuLbrPf+QVuh75VoZAW7eTxdFE+b2riinED7V+a99pfCXp+W6DqBmALUJVm
	 hKwjzINv8zx0teEdzncKoq3/yOE8sI2Yc1GlkhKAsA3Sst/lFleb6EnU2/TxXtjGcJ
	 OMKRTIt/qBHWbCEHurZEIOcy/4vv05ATY17VrrrYYUlvlbPFA0/i0GuqGfxrcyjUso
	 YRiDLdEVDKS8XZbtCyC+g0QocDhzUZP5qWqFnf3nyytEMq5bd5yLIliLZtJi6ptmjO
	 fR8Bt/An453eQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD30160B42;
	Wed, 16 Dec 2026 21:42:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BFABCF3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:42:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A3E39406C5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:42:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dSjk37jSkXZw for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 21:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CC76C4042B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC76C4042B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:42:51 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11023134.outbound.protection.outlook.com
 [52.101.72.134]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-67-lQPZAgyMPdOjD5bs0uRPCA-2; Wed, 16 Dec 2026 21:42:48 +0000
X-MC-Unique: lQPZAgyMPdOjD5bs0uRPCA-2
X-Mimecast-MFC-AGG-ID: lQPZAgyMPdOjD5bs0uRPCA_1797457368
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by PR3PR01MB6796.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 21:42:46 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Wed, 16 Dec 2026 21:42:45 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Wed, 16 Dec 2026 22:41:46 +0100
Subject: [PATCH 1/4] imx: imx8m: select SPL_CRYPTO for the SPL CAAM probe
Message-Id: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-1-7e05b30f6bc4@data-modul.com>
References: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-0-7e05b30f6bc4@data-modul.com>
In-Reply-To: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-0-7e05b30f6bc4@data-modul.com>
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Gaurav Jain <gaurav.jain@nxp.com>, Marek Vasut <marex@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 =?utf-8?q?B=C3=B6rge_Str=C3=BCmpfel?= <boerge.struempfel@gmail.com>, 
 Boerge Struempfel <bstruempfel@data-modul.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ZR1PEPF000077A2.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:918::43c) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|PR3PR01MB6796:EE_
X-MS-PublicTrafficType: Email
client-request-id: e8df62fb-340c-4808-825d-1b46fe9fb7ec
request-id: 9ff592cb-d301-4cce-2c4a-08df5bbd859a
X-MS-Office365-Filtering-Correlation-Id: 9ff592cb-d301-4cce-2c4a-08df5bbd859a
X-LD-Processed: d72fb47f-f4be-4915-91c7-ebd53299157b,ExtAddr
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|10070799003|366016|376014|1800799024|7416014|56012099006|261009223027099003|55112099003|18002099003|22082099003|261021121427099003|261102123227099003|261022075727099003|10067099003
X-Microsoft-Antispam-Message-Info: wCRRc7HA49pZtZ4nnvB2mGHWV7gDPtk5dR9M4QE4FGKaXjH9UHSUlEt0lqDimCbRNz4Lg5I3YcCH0fyrUhiwqb8VfsLUrXH9uEv/yDEb35F067Py8Gy+kOs1Aig/dySoM8YdqLD1m/skjtpxt1UHoz15Thimx99h9iS4BBlQ6C0lm9FFaJpY7EhlLMZpqSSI5rlzM9zxJspAOdbHKPsot7CF8F+QAZA7ekfRvXb2OxWPR6cdBPzpkkbPXlsqb2Pd/vfr19+K3evfq0WnUD1xYw8ID8zhwBCFcDYIUYFOgLQxXe+z7tMBxouJKXiwXggm843aJfH5cNseKCBFBPjBmCjmR786bDrneBZdYlAXYF72CoTmYKQJWzMvLYxys0+ejEPMSYh7GcEzavx9xoqxrwuQHymHnw3BLAeN+ksvGgxesgbpkriCxMNXoqaI52MP+C7FOG+3Y5NGEPZqxKSGEqyif8oWVtIi6EcmYhN2QNkLjj9M6aplhavgg3w4pfAP8HfwZEQ80NtLQ17X0AL7iPeyVshXCX8VUj51fdyEBLOgGOTAyRFUNt3pUNQYp66KceGIwUbYcuyg7jXC6S3zxyJKi0uk4NeobIiHiLorvYFohVJBbaJSvWIdn+e+se5GxEugdZSmIMNGOyakGkRa60msNUXYhk7RWKxmVUEe5k0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(10070799003)(366016)(376014)(1800799024)(7416014)(56012099006)(261009223027099003)(55112099003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WlZkNXlEbTVpNTlwM0JmUmJRQk9XTTZrdThZZi9CbW56dUw1L1ArbWlUZWpw?=
 =?utf-8?B?OEFFZmNjWENZaEhXTzB5eVZWL3pEZ3VYOTJUTmc3VGdTd1FhaTBvNlZ2U2tt?=
 =?utf-8?B?OUl5SXhPY0JJSHdCd3RUcHgzWlpIbWNNN0VkWkhqVXhMbENwMTd5NnRaYXZP?=
 =?utf-8?B?bERJM3lha09LQUd5MjNEK3c2aDVnQ2JtY3l6Q3FOQlNocDk1TjdSa1lYSjVV?=
 =?utf-8?B?RmxPWEcxUnpKeHpSODFlNnc5NGJWQjBWUDlxWmo4MmdKNG9uUnRWVEQzWVpT?=
 =?utf-8?B?R0ZYcldpN21xT245MXcxMVJBdWVFbjY3Qmt5S2dCWUpMSmhwRmd1N291NTI2?=
 =?utf-8?B?b0wwTkhLYU1TeS9ucXNXcDFSR2xoak1yUTJNQ2V2Y1hmM284WlRPemhXSzBi?=
 =?utf-8?B?T2ZMY2piZHNMSEcrNllCUktNUVZMOGlMU2FoRGYrbUVEbzMxaityanA0bHNl?=
 =?utf-8?B?OVN2OWZrcFJjK1VxdUxobnBUV0MydE9YRU1GQWYwMTIrbDZ5UDlDUFZSQVNK?=
 =?utf-8?B?NHQwdnk0TmhoYXVudzE3WENxRUNiN2VYaW51VmdkTU12WmJiV2JSOEgvdkRy?=
 =?utf-8?B?VzZPQmx3cDBoVFYrMWl2MEZpTERoWDNZTkhFVjFpaFV0UFY5SklKd3JialNX?=
 =?utf-8?B?VFRsLy9LRTBNY2VlSXV3bGxnOWR4U0F0SDJhU1dvTHdQVWt6bWFtSjhuNi82?=
 =?utf-8?B?blFIcUUyYmJYQTVmSGFJcDkxOThrZ1VPTUpwTVF2ZkdIenFKUWI1dWw5bHF1?=
 =?utf-8?B?aVNSZGtkNGFlQVQrVlVHU2hxbjJaM0d3RkI1Wkh4Sm5lQnMvNkd5QS9ibnZn?=
 =?utf-8?B?VmRNTERYdHZUZ0VHRkZlbXNWNjMzaXlFVHlBSHNacmtIQ1N1R3c2SXBLSE1E?=
 =?utf-8?B?cGQ4dlhlclpIWGpEdUY4bkhUek5ndlArdkV6Q0FpZ3BjT3p3TFBjWEhzUHpP?=
 =?utf-8?B?dG1nZW50MFE3Y2RHV2dKemJ1NGE1MXgxRmtQKy9XWW9wdW9PRVFaTEJlT0Rw?=
 =?utf-8?B?bis5cWpocnI2VjNqeEpIeGZ6WU44czlEQVRWczVsQzdYWnRhVXR5bE9CcUtT?=
 =?utf-8?B?cllVZ1Vua1BZN0pubWdtSDFlc0xUTTl1SktvOFAya1BKd0pTMGtiL3lTZFVy?=
 =?utf-8?B?QlJNVlVudEFMZFRKUkM0SkRQMnpwUGJxQkpDelpRU2VxUE9NcG5VWnIrM2Mx?=
 =?utf-8?B?UldDZ204ODZKRkNuWmNPRG1TQW1LREF4Snl3YmdEc0FsR1p2VXgybHo0U3Nm?=
 =?utf-8?B?WU9oNTNWcHE5VHlKdXJZaElLOTNMdkZ1cktLcFNZWW1oUFZZa2hoTVYrLytn?=
 =?utf-8?B?SHZNMzBlazJIRXZZN1d2b0NFaGtkdGJrbVFkOWRobkNRd3AxMDMrS1dmdmVh?=
 =?utf-8?B?bysrTGdRY3NIWEVoc3lRY1dXYmpvNFA3WEg0TncxMDgxYkE4TUN2VEFQbTVy?=
 =?utf-8?B?b0pOUXVNSktySW51bWZPSXZUODJyM1czRDZnSEJIWVpwRGZqMVZtd1FmdTg1?=
 =?utf-8?B?dHZ0R1BOanVXbjhuRUI5NHMwSlVuOGV4dnNIdFZLQkJlNTNnSnpvTDlIZkVZ?=
 =?utf-8?B?WDNjalVkUzhpczFTL0xncXlTYktaUUJBSFVSN2tTd05hUzZjZ2MraC9rVTlU?=
 =?utf-8?B?MWM0YVgzQ3lQTklTcTMwUHRUZFpXWWJ0MFhyT0lpN095M3VjRmVqZ1dHRStB?=
 =?utf-8?B?YjZFU0U0ZUNSZ2tLNzYxajVxSFl4dmNoeXlnQTQxMmZIVjBDRTZBT2dhNEto?=
 =?utf-8?B?em1WaGFWMFMzMEFoc1dqUGliazEycjZCOWc2a0hnRDI3ZXJ0RzdZVTlLc2Uz?=
 =?utf-8?B?MlNqeXY1aitVVnNiZU83WnFrVkdsVEdkYy9ueU9PRTA1TktrejVIV3ExUHV3?=
 =?utf-8?B?RmhXWnBqTUl6Nm5aOUdqSUlUYklwQU4ybXorbzh4aW9JQ2hnSUFSZnE1Y3Bs?=
 =?utf-8?B?VnZIaCtONzdoUzFXZGpxalpqV00wc0UrTXRsZWxhUTV5bXh5S0JXQlNMemNO?=
 =?utf-8?B?Y0VNQzZWOXZBWUU2SkY5K3p1Q2lQejNLVlNiTmpoSUVQcGNsZEJGcHdyOUxT?=
 =?utf-8?B?dWVvVE9MMnZZM0tTT0E5U0xDTVdaWXpjQnNtQUsxRUFEei9Ed29IWUFpaCtx?=
 =?utf-8?B?R0VSekxrMXIwK2ZobHhBcDNnZW95eE96a3BjVkVqZWN1VnVHVkt6dy9saWIr?=
 =?utf-8?B?dHJ0MnpRaHRCVU80aFV0MFJIN2Q2ZmtVU2U0WjcxU0xXc1FQeVB1a04zMUVn?=
 =?utf-8?B?YnpiZVowU1lMUkRSbnJ2UDZBM29zVk9VWGR1dGhrTEtlTm5LZ0U3b3FidVdi?=
 =?utf-8?B?U2k4dWVmZHVrYnErRTJocklHSi9tTEJHRUlBOVNqTWJKakx4VzQvazViWUp6?=
 =?utf-8?Q?vxC10xW6PvWt/DIiaxnVwboYy3Ncxzx1T5p1WCzjByU1t?=
X-MS-Exchange-AntiSpam-MessageData-1: N4v496Yg0XPJDQ9ljztc67JGhPA3ZtqCdy0=
X-Exchange-RoutingPolicyChecked: o/zD3kY0k7K51FMigezEs+vOz+g36RGOJX2j0CC94ALb7eR/UcTK2bOwSzI6zuG10nMyiXepvI6jSemK6MxEPPtWrVPdeZPIjEJz4C0K1xUoOIG5LNdyW47DJNxN+ZUHPXFT3U9MEX+7xnLcPLBzCTXYCrj5aq6SLgxgnBDnShdxTJlOzHnQLhXBs6lcDyc54xdiB1geqJfbp1K+Ncg04EZm1zqG09q3d/uEe13U/T5VE9ry9tTbzHSXDQBwIopvne53FtVvAIu+2EOKjr6/g9cBhSMkRie2XC14PKL4wkpwexi/nmFxV+uJ7STiynJoJmVeYfVgqz/GKV+jA0UflA==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ff592cb-d301-4cce-2c4a-08df5bbd859a
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:42:45.8874 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kMNosvWrrgGWIW0sAFTPMAw1xGnA/eIwmoPkuMnTS/pV/4LXEXqek4Sx9pmjlswiO0dFnIVkZ9AJFSgoO8EKm2V13abC4BggNeq91aQZ8DI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR01MB6796
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: g74YKaCsadXLipX85IPaErMGloVmgcrxZHHxCUMNTgM_1797457368
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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

Several i.MX8M boards probe the CAAM job ring in SPL. Some of them
enable FSL_CAAM only in their defconfig, so no target select of
SPL_CRYPTO covers them. Select SPL_CRYPTO on the SoC when FSL_CAAM is
enabled, instead of relying on the imply in FSL_CAAM, which a later
patch removes.

No functional change, the resulting .config is identical for all i.MX8M
boards.

Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 arch/arm/mach-imx/imx8m/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/mach-imx/imx8m/Kconfig b/arch/arm/mach-imx/imx8m/Kcon=
fig
index c852c1c742e..c84e78f19de 100644
--- a/arch/arm/mach-imx/imx8m/Kconfig
+++ b/arch/arm/mach-imx/imx8m/Kconfig
@@ -8,6 +8,8 @@ config IMX8M
 =09select LTO
 =09select ROM_UNIFIED_SECTIONS
 =09select ARMV8_CRYPTO
+=09# SPL code may probe the CAAM job ring
+=09select SPL_CRYPTO if SPL && FSL_CAAM
 =09imply CPU
 =09imply CPU_IMX
 =09imply DM_THERMAL

--=20
2.56.1


