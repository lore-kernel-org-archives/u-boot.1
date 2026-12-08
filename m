Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2A0606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 13:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WxTxcXFI;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bVli0qnw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DBDE180D02;
	Tue,  8 Dec 2026 13:58:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2xp26acSpmJQ; Tue,  8 Dec 2026 13:58:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 22A4680CCE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796738330;
	b=iIg+A/dTCh0hjZZgJtV/m2BLKg1FQVLQzoZ49tOu9VCTe/bX1PyIlONfnF5BElPJsGOD
	 Gwsx2ffA2kwyqbEaX8oqnjZfqAeKmXrjSL2lb+4+yMrF8J3sGjy6eiQZrIOhYwqH59V7z
	 knsbtOm3Tb5D5BKhnNobvCtIMW2bMig0rkTheLn+H1w1Oy4K7m4B/uRUFEKguC9O/Dc3b
	 abPQQTWoh3NI5J4hUiRyyTutRW470W7uwR/mXypjI8rC2oFCUw+/95ZOa5BtdnoGtE5xs
	 OEPWL3fkAo4Qj0CyAQzZWwZD0Lcu5aUaWwo3K0Lhz7kRp8Ppf9a5aV2Et7PTUvWzoQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796738330;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=Pl43w3Q1mKolLsbQVWIvupJELv/qEcADX9t9o86/jtY=;
	b=I3TSMjU2wYIHFh/+vM2xLo+haXL3YzSjJ7mz0m8Yf8T9iDTjt6LwAKnu9ids3FN3LRep
	 bX8XKEwr+dZ+DXDvMU5anx8XnTvB//4Ta8xMp1772ZJ9UAYHSOhg263S91bWf1wzsE5UW
	 sbnbv2bHb51z3j3qSuSrSd34RAoIj5it7aCpG1wWOdEl6UdikJa1gzPsZ33sBcsPbAGcU
	 ylK1soIhJSQw4dlOmKonxpqEI2FBIQ6uHrYCTf/MgEdpboiHI+aKffMdtpu/UhQ/czZ8q
	 UrolUIA9Msxhvw02vh8iaSFlpGaPtVUmqio9vXWj4fyjgyFz9uuhjv204Uf76wuNSWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796738330;
	bh=Pl43w3Q1mKolLsbQVWIvupJELv/qEcADX9t9o86/jtY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WxTxcXFINtjTYIsIgFmkA0TMFLWV8XspNY5VvEIbQhVJWx8Y3oUiXUW58t+clXsZk
	 FzVx1mTp2p1zhq045nhO9gIqLlcTmLIA3CvVu0WbKIHbPx+SCzSK5wWisKllQfEwmw
	 UivjXIuKbBQ2XJP8vm4NFWSsI3gyXdIOWo0VOOeK1p6vp/Fk4a7vI2PNjiXhm0p6xp
	 BPsKMmmtls1DanyngY6KRV90ffcxVeOJ6YgmeF1A89gUhrnl/lpQQHJSQ1JK2lGrgh
	 LofpDk7QyVy5xj7E2f3x5Pv8CAf3Nka5B09grSBXxMX4ZfQBJi8SEd1fkYVFfQ8tui
	 cvCM8NLB86EJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 22A4680CCE;
	Tue,  8 Dec 2026 13:58:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F2F437D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:58:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 45309405AB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:58:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Md2bMoXt-DH for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 13:58:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1D869405B5
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bVli0qnw
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1D869405B5
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pl43w3Q1mKolLsbQVWIvupJELv/qEcADX9t9o86/jtY=;
 b=bVli0qnwnInk8IUBsZGnm7++FATDy8boAJtljolSj3lRzX5nfwt7W7ee5cnyQCKPTrqO7Ds58jfQn1nRLT2+rPR953DlLVU2vhlXydjVwoULmkIk9jbhQvfg6vngYV01aRWxYT1bKQKYlA8l4XsRnNVMOZuvgjzom6sx4elKqM3+xFRbVDBegpynxcEGijnK9LWGKqMjfuoc5mAG+f/QGupiZZuden8/P5/svc3TvqQVLuOk2ebzVkc7eIxg6MP4KGyU4fz2agfISP/xvOfeOtnuUOyRdOlXWTh7D//4AHs8hecyYd8BZXxWtzBjTdnI0c37SI79sVY7Atjq4YTsxQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by AMBPR04MB611652.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 13:58:43 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:58:43 +0000
Date: Tue, 8 Dec 2026 21:55:17 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: ye.li@oss.nxp.com
Cc: festevam@gmail.com, u-boot@lists.u-boot-project.org, peng.fan@nxp.com,
 uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com
Subject: Re: [PATCH v2 3/4] test: dm: add basic SCMI sensor and thermal
 coverage
Message-ID: <axgMRZ6wPkwJiUiP@nxa18884-linux-1.ap.freescale.net>
References: <20261208014228.2025706-1-ye.li@oss.nxp.com>
 <20261208014228.2025706-3-ye.li@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208014228.2025706-3-ye.li@oss.nxp.com>
X-ClientProxiedBy: SG2PR02CA0164.apcprd02.prod.outlook.com
 (2603:1096:4:181::9) To DBBPR04MB7883.eurprd04.prod.outlook.com
 (2603:10a6:10:1e9::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|AMBPR04MB611652:EE_
X-MS-PublicTrafficType: Email
client-request-id: b0aebf6a-6bac-477a-b967-4a98e3142ee5
request-id: 3520b34d-a069-4a0a-bb92-08df55335ebd
X-MS-Office365-Filtering-Correlation-Id: 3520b34d-a069-4a0a-bb92-08df55335ebd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|19092799006|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: kS27q/5mEHPNFRXURIgv0kz+Jzc6rVmgfwY7WkTEnJ3tcORf7V7iZqJLZfNRESWbOe+SJfCRygVhQYAvaskWQUFvSrtWKOf14BoJJMMRpQ5YhpjJMljesqwb5vYXsC0YlHQSMNdRNUHaux+vyCLp4nnD9Sbrw7fz4FpNgx/hXBkudbfchPUxHGhn49NCxZK6hZs7aRPn++Y1R/JfYtc9SyKLncJjZb4t/2qXeS/66xFJyieaaOT+VJAp+Aa3V2leK2hcskIxhLO9kkXnOY8PyqpCE+fQiPlkYYbX9BJEZMoIu+4hITe0jkaoHXPviq3rgsyWt59iT7ZPSSU+Pj384EMXDwA+2Egl6FZA+KUZuzwg/H8RWEHl+3c3t553Ofvm95V2S8yZHhVKB4poObHmJVnp+nBxhD1fEIDdxd6asBRTAH+HIIHyceIRpbFu/Bx4qwRSYG7++t/Z6bbhRNpGktcJBsE8X64xUb0mVaabaCchCPpHaOBwXr9ML8hvo12usFylNY64BwjAN4/zGjDLSZR8x6LwRghFY/558B4LZlz9oGqyjj7YZKxcn1q0GkxFb5WGYKTDwDnMvz3HpUbv5DKtf7EmIDdbP3bu8yTWAJukJEnGneHUUCLgvzwUGLqwjc/9JpfR7Jr6lZcNacWh9bMKBiTOtT7izXe/CQ3R638=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(19092799006)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5lzTtzPsCSz+TB2yOKX45zb5OMSP9r1io2rUkjWKaRrIoOct6gX/3shCZN4P?=
 =?us-ascii?Q?1Qz1JBcI/hneyFei7Z3feE+k/aO3BrwwpL/TOh40poqz6GZzs+EcXyhAy3r1?=
 =?us-ascii?Q?dsAf83697/t3dyO5ju6ZuEK1k3+BYmr+h/q7MpY2yPyz3cy9wAs7wKhq44Rw?=
 =?us-ascii?Q?ZEgo6hZQMMQGUGdtMThyeBqmGBz0Y5cdP2bkao0boCrKtaZzA8a5xVasmB5y?=
 =?us-ascii?Q?BPue1h8qbrXfdSwfKpTyemDGZ8wGTVUFvEMWSPLW3ih8DXFJ8LkJQdeZMgwM?=
 =?us-ascii?Q?KIxelTrt7hKuxEpHRv+cLwG18PyG2Y1RQDoky0uNG0zm4ecYHrrq3Goe6kZ+?=
 =?us-ascii?Q?1vkWRjE59UnFBMcAops3l8NCIu7cndYWVrpvtBvt2l8IsD1mHOoGI0W5Xo0i?=
 =?us-ascii?Q?8Yr9wiWm88JS2Rrip7gMttAfImTi3De0/u269xcy8BlcBhX1m+htZ0ROt9us?=
 =?us-ascii?Q?OBagWItmJiJ2/g/JtVuV1DEJEv70Ckx3KeJNGbcVoo3bsiBMhM+O/iOY7YLM?=
 =?us-ascii?Q?B/yDkjIaakmSkdSzEql6XuBZf4wFuOGnZ4bna67BEPc18c4la+mgylVfcxgY?=
 =?us-ascii?Q?AGdgJLy8vE1nprjXQj5sWNc53IbOvllMRETgqkTGNwMV83UVWrVCHwGNyhpF?=
 =?us-ascii?Q?VkQv0aqA+2MqB3D6v7pc7N9s5bFDwYKjJRP61MtE8Jd3wofzCPnKDq1t9Yzq?=
 =?us-ascii?Q?tGzY09R6oLCT3MRbjdNo7L0VZ+XuYEbINvLnf+oXZCEX/ph3+FaBB4twG9cV?=
 =?us-ascii?Q?hRgr/SpDRnIrul8FgGaFsIir224o5xChMze8vEt5iCk2G/HqUZL4TK/8zfPT?=
 =?us-ascii?Q?22ysUhsewbFIKFONwYiYoxPpR5ABvYli06k3IzVVWJdsGngJGR/fH3Bw8D26?=
 =?us-ascii?Q?Yb6J4Whi4tB/Nuse2qVNleyGi2mkoJCNLGmIMBWWebeT/4yQRGEHBreYSmWc?=
 =?us-ascii?Q?NPpJ4XcYbUNl8CHetG6hFqpsdnaw/6JlzmglqB0/VFYauN/Aal/FHz2uKmZ1?=
 =?us-ascii?Q?G8c8mSmqoZonsvG2VfxG7W5A9JSU0lCD6uX5EYs//e3CvJoQl6gtHaY0GASF?=
 =?us-ascii?Q?uRF9vA55E5yCKbVG2sxaXK7vkBVFkBfGn1jn1MdDtK6MXOMGCZ+Lazvp8THO?=
 =?us-ascii?Q?kbutkK6DYY1czl7fC7to/Lik965ykuhT3C1c2HqP/LYoItv7FYoxsArovkMf?=
 =?us-ascii?Q?1vx3dC/Hv1QQNiaO4LcEiyuP7MrHLkXn14D6CrsIKWTNpeJUfk4qbYWWuoN4?=
 =?us-ascii?Q?MWavOsIWEKuG+VlPQcTRF/U+PpLWW4i0cw6GwbEXZuETD5RKAxEXGXKgcWKf?=
 =?us-ascii?Q?OJ5RYa5iNFiKWNz9tfSiURLUu7KXCieyx6tEc+quHPu2moyzFReHl6joNWBb?=
 =?us-ascii?Q?T/TuBehM2alivcLswz7hgp3r86hkex+MlvIGYKn9nfizAtxaa2lND/GC/JAr?=
 =?us-ascii?Q?39oqaznt1zvC08EzXo7jBkFYrmFOVJmPtzFYvHfsggc8ONbOfOT2KxVmOg1D?=
 =?us-ascii?Q?H8okirCKqVhJnkY+eTsRbHjduj3z7Hn8qmyPw4yPqpuawbEFZYmXBMDsMNaE?=
 =?us-ascii?Q?6FQk+MPehEh8thGrHyNCc204x2U9/Ze662FPVISNj/cI9XYAsLKR+JrMX2mN?=
 =?us-ascii?Q?GunCa4Fh5GJVDdtcnvQ0AdAWdft1+sUm56gntRrLgrFa8PgQzvz/BqqAI2zx?=
 =?us-ascii?Q?+3Kz3QC18iy269Pm4mUNCHVRNWtgFDdgwRsXlDFnzsszF8rhg7ahXVCmI9Rb?=
 =?us-ascii?Q?CYvr+8om9dLCw2C2MT78qc87WE6/Z8mGQQORZpNF6iNTRkM4LLRF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3520b34d-a069-4a0a-bb92-08df55335ebd
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB7883.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:58:43.3267 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BpeuZAyeCmumi858/dRQsOjOMb1ALMMfWVN+qa68oM23aHyzSb9xPAGDH2u2blPRNDxQHX+JsQTYmM8v40JHBBgJuWxRHLA+82WtUBwzn+gRaUJePLWoYzJRK8f55dyV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB611652
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 09:42:27AM +0800, ye.li@oss.nxp.com wrote:
>From: Ye Li <ye.li@nxp.com>
>
>Extend the sandbox SCMI agent to emulate sensor discovery, readings
>and configuration. Add sensor and thermal-zone DT fixtures and
>enable SCMI thermal support in the sandbox configuration.
>
>Add one functional test for sensor metadata, scalar readings and
>enablement. When thermal support is enabled, also check the
>DT-selected zone's temperature in millidegrees Celsius.
>
>Signed-off-by: Ye Li <ye.li@nxp.com>

I will fold below change in this patch. No need to resend.

diff --git a/test/dm/scmi.c b/test/dm/scmi.c
index fa6276d8705..76056a1a3ad 100644
--- a/test/dm/scmi.c
+++ b/test/dm/scmi.c
@@ -328,6 +328,10 @@ static int dm_test_scmi_cmd(struct unit_test_state *uts)
                ut_assert_nextline("                      - bit 31: Clock state control");

        }
+       if (CONFIG_IS_ENABLED(SCMI_SENSOR)) {
+               ut_assert_nextline("      Sensor management");
+               ut_assert_nextline("          Version: 0x00030000");
+       }
        if (CONFIG_IS_ENABLED(RESET_SCMI)) {
                ut_assert_nextline("      Reset domain management");
                ut_assert_nextline("          Version: 0x00030000");

Thanks
Peng
