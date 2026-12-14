Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A34B606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zrtN/54m;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=RWWA9/BG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 518B680C2D;
	Mon, 14 Dec 2026 10:17:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QVq0iKZvKfOL; Mon, 14 Dec 2026 10:17:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F19B680C33
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797243452;
	b=SoxgVn+Eulwup6JPQv4n4GQpGweFR6rLf5grZIaEM8kwiuqXG/Wclf1afEALkAHmaaXZ
	 cxHO9o1JyyCsiiShvtxlmlGp2btnwyBJT4/MgUbJ27C4ObkEuODHh48z/3MCTmMHrKXx/
	 5pf3WcpwHBKXCUM2swZ+FGPdxqR78xVfMQeZzCawcUdK3m9anOrGSuceV6oE6oaY5o/iw
	 q2X7ES3UBGx6gMqEndimAbMbpDP9uwGRqtXBSIcDz7pq/j+h/ioH0Qpy5W+DBh/AFyZL/
	 mzJS7JdKx38yd8xum7W3fTdpLEFg8uFB8sFnBZZpMiPulJCkYVEkEbv8lN1JffAF1bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797243452;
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
	bh=C0cJtBO/zs8z3ldpmmrczdl2S90Xo6jMxa3jUomgjy8=;
	b=qnLeCNVdOHHEI52q4WjIpaAb8AoYe+r2uhga6DmRpe2sf8+UcAfK1dRiZ2rFVog8lTm1
	 bKj+4h2QSbSi/JMwZ59zgtdbIVFzp8YkEjCQK3/xLu5IoPF+5a3wGgxH19fG30InzwoML
	 rG+zhZiXM6ISGZbMuYwIuaUw72ykf+A1Kqkn1Pr4guABcc4brcpwQDvPPUAHI+VpLlHpN
	 G+/L1eGOew4eYIx7GxD8MwPBXHmVLhSAHnaXHDX5O4Ih0IoD8jnUYT1WarCK2CF9sRHff
	 fkWeX1xnYIFzlWkTJmJ8FKt4zGdDEp5qCA82pRtY4CcWvIxOSsUI1KiG38Z38B1DxKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797243452;
	bh=C0cJtBO/zs8z3ldpmmrczdl2S90Xo6jMxa3jUomgjy8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zrtN/54mxvoYynTZ+x6/Ga4m1y4Gd3XFO2hALaBHpAgg+9QGch29WPQO/51r1xPtP
	 IJwMtErVEuocRZWZblj74skc6sG4Hf3ubpMUyQZ8eVXwHo2H3/G0BcliRWNz7cIlI9
	 tsLHu9A2ZNmzZMZYz+W68bqTL75lIpNgBS+I8YgGLlF/KsLCqAkIe+aEq0FAKj6P+b
	 P3t/zSvtpvW4oV+2A5Y4LdvsO67VFaKZeyJKDUTvyh7Zp4xBELQQioNCKluJKDXpdH
	 lmNUFx3MusORoACMYkF8Mlk3zwm3etSfDzBWveNGQswrBEEZrjY1SrciSKlKkVG4FR
	 mXtu/M56BnfQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F19B680C33;
	Mon, 14 Dec 2026 10:17:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EA870D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:17:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D00E840191
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:17:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8wmz1CX_ZdIc for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:17:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E181E400A6
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=vladimir.oltean@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=RWWA9/BG
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E181E400A6
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C0cJtBO/zs8z3ldpmmrczdl2S90Xo6jMxa3jUomgjy8=;
 b=RWWA9/BGGDCvt02161+KnKUGiKELOBIrHVpEQkmZcFi/nhfToarZIK5Qj+TiYZFNcemf3k710UnYOoeNkK3rTG5bL2+yptR2CI0SvryzxlNOsHdAKixX8hlvaDNuBXlrtb+EQhab1q30xtrzBZ8FDPrfAZUiMAD1wewVaeBztYtSsxcGJdbYK0Fypm0CfRAplXlfrku2cpTAEACM+Truv3T4MSC43kkVF4erOBAyvBEAy/IwaV+sftxmgKaFbbgapajDsUa7dzE8OdiDZS+U6zhHZjepDuk6FmSVAMe8aSO5/4qW8Yw3Xn0Gb0RWBE8TwhO/VPiGQIrmX6tD+E5Dnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by AMBPR04MB11838.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 10:17:24 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 10:17:24 +0000
Date: Mon, 14 Dec 2026 12:17:20 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: u-boot@lists.u-boot-project.org, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, 
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Message-ID: <ax_Ap_SZMQ3An8G8@lxl00025.wbi.nxp.com>
References: <20261211095706.3622640-1-vjardin@free.fr>
 <axv0MNGq94WVHEEb@lxl00025.wbi.nxp.com>
 <axxCUzi7XR0IZBj4@L30177.local>
 <axxi40UYR7hS1MTm@lxl00025.wbi.nxp.com>
 <axyHo_GgUrrCXPG4@L30177.local>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axyHo_GgUrrCXPG4@L30177.local>
X-ClientProxiedBy: AS8PR04CA0059.eurprd04.prod.outlook.com
 (2603:10a6:20b:312::34) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|AMBPR04MB11838:EE_
X-MS-PublicTrafficType: Email
client-request-id: 622d9830-8e76-4943-bfc8-12f1d9f021b1
request-id: 5aea5808-25cd-496f-28cd-08df59cb722e
X-MS-Office365-Filtering-Correlation-Id: 5aea5808-25cd-496f-28cd-08df59cb722e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|19092799006|366016|23010399003|1800799024|56012099006|11063799006|5023799004|4143699003|3023799007|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: DQ8CfdvD5lUqILD7fkX8yP3iRjZeH0HMmzm2E7BaGl0XyQ9fGw4Y9WtVTUgpW+ix9gHuUNArbI2psBopgu1u5ehDLxKbJMstqbp218JWwbCeSZ8J6/vUZ6dWwBwzNB2ASJM17ptsVYH2g4uNZA4yqwd/QKq2fCRjkLl8tuAoJpJgedVzkoWQjY6SIvkzbfdXRrmzYmcE7zWLM54UI6zZEIQG7AnhZOjj5yV1gaBQXr046N7xQ5wE62kfUzYyUKKdN54zLTBCAmdTc6UEd+gOrz3JB5EH+gl6C4HP9L0L+TnrF34MNtdMfAi3OzOxy750R3Y4ikYlkyhBDeGIC7NC2fwlDxz5/J/SBTymdLLKrzV6660e85bcFIhPQkBstO0AaG/xVnIjxjPmRLk3aY3ur99SFisOxaVTtJ21Pvy1Ak84zzDPd9uQMRXiQJ1rQh+izh8fjbukyaidv1WVJwALgHEzx4Od3THPRv35/MfzGnf9BXBrHySQg9Qmo31K6gncyh4IglR3xmZGHq2s9zOH5mBH+MgcIx10e3JOe74860m/YnXrlRzz3mFAUGMXuXJeugv+Uihc9dnXD/VnHXwsNYfEo/LOU1q8YkDszTaY6+v/b1xyoX6ZMjKSJbFxe+TjemAvjB2Wf0uuigXZ7YVIvdewYW4BqTpjw+Wguo2lzXVfJKMYO25RtthCR3cwnG2lNumiYrDSp1hepfsJrSuZJjcZhjhB9KRpZRFCF6t1rI0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(19092799006)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Wb1DdkTSB+qFp+H/oT7uYk1hZxak3FDAgsX1+MhU6ig6v49AFJaE1ewE9byr?=
 =?us-ascii?Q?oasYZa0wiKZzMqJeL7m9F0+jvOEM0QH2NEohYie9f3jUwbLMtEkEwbgDldz1?=
 =?us-ascii?Q?Q36biaBQWgJyhYt2OcfDEjrHDMo2hElhk0Si2Ap7rbH4fTNrXGT8s4Vtvu99?=
 =?us-ascii?Q?GY2wpX35n8e4UHXxaPsVv6DbCtIgXPXgG4AwzTOPpVN0uGu9i+rTpbUoDYQL?=
 =?us-ascii?Q?W7qIiPtRU9wTANQeJvgmtd0GhMFSDvl4O6QElftgVMuHwkVMGbFJ3MGI+IlP?=
 =?us-ascii?Q?4UTMPdkkhyRwjW94+4uSuE5JLmzOIwDeI1oF9Uk7nhDsqo9IUPJAy+FEm8kw?=
 =?us-ascii?Q?n+OUGYNqr0LmFQUh9mG575EWv31IK0Bm763bcjuDCi2ZnP09LZs0+u7/7DUm?=
 =?us-ascii?Q?RxUTboQ5HSCrCWHyYbE5lZHVZNw+ElvwDZJ+xue+OSHG7i5+jrbKvXo1p8TI?=
 =?us-ascii?Q?zdLPVfX3SBLyhV0mdSzA+eykBNOHPAoCRidvao/a/7z9LlaNv8Tv0hZDHULJ?=
 =?us-ascii?Q?C6FAR/6j4y7RSsZVpP8s8l67HYeY/omEOnxIGwrsNIzjIIoOFGI7drJXygMT?=
 =?us-ascii?Q?hnDdRC+Keh8F0L601eTgvPRsekmXExZVq0NGnPunXwHkYsHzQd2ioCjKVb8j?=
 =?us-ascii?Q?PKnFd2MAWW8nv63OV3hDVq9fOT0Cxp9i6SvzAeYwOiWCloessJd2NhskeGSA?=
 =?us-ascii?Q?KoiO8E4HRoG/8eYuYF/wg6bgybzq1h3afCbep7AC1Vn663t5ZHdqMBzSjIvM?=
 =?us-ascii?Q?vRwpjufEzghfCYf5zBQ//hly9iOkVO1g/OvfyBTCW36GiJtjizxHz/Ybd82c?=
 =?us-ascii?Q?Ertl0T35Al5mSOzzfd9eOdCX1aNB/6F+GtYPiKn4W9kRGtmFTHwt5ONyfnJq?=
 =?us-ascii?Q?+RNqLcLbSZqyTtjuPkmXsuOUHw0uATAC0ZmLYiQT3BIaHB+yfsaWUAPCD/Mn?=
 =?us-ascii?Q?LdHgfeA7wts73ItF+yTAjWyjV9XNBcgN7X2QwxpfgN0DdC/dXlX4m1I/2Jvb?=
 =?us-ascii?Q?q8fJ6RwUbCulq5YfwnvvrAt2WXdnXSNhTXj/JVCOrd9a6I36m6SOEq773ZBJ?=
 =?us-ascii?Q?xZ3VUPHuMimHCcWEoC1FAi+rsNv2fxaerY8hbcmzU1WGQlOt7wsF3BvZnfn7?=
 =?us-ascii?Q?d0NHg2kvmA5MA1PLJMC1VxwuurmV+Zs6jAyawV9tYbXkKpaVhlnNSy99m/eQ?=
 =?us-ascii?Q?iqEN1OGsV1y4d/GNnusxF4E5QAtFkx1ttHCcuS9pGr+eSRqQkJ3cOBoMzGKX?=
 =?us-ascii?Q?ksYqR3emjMnkAI1+SSUPjTZRGwL+YBryAenoOrehj+ejMMy9GGA5XLnCkB7r?=
 =?us-ascii?Q?/fpl1wXX4NBZVivvzpUO5jQFzpl+3weNd4ksWuBKNdsx5tGyQLVVObRUH6IM?=
 =?us-ascii?Q?y8ugul80ZzknkaDrDlBIXQJzJ2ky36p54I6qm/8mZR2/DTJQVTy9WrOh08ZC?=
 =?us-ascii?Q?rcl6745s0oJvHwyV9x/RdEF9v+gc9ktcbhlcExI40wECr/HEUbEf6D2IsK3L?=
 =?us-ascii?Q?e/VZsgQwN71BISvqQA43hNnsdULErS5fJ9JXlgp1DZMWGg2n09bXP94LgPuq?=
 =?us-ascii?Q?exX0oUWQFeuHqfJwZEbvS09+wEtHPs0HCMalf/IuJx9pKLEflqwhnw/c3mfw?=
 =?us-ascii?Q?AreyqBnvvUurJeDp32zIF8BUASX6V24bqRqO6QHGbBNIsDyUjPdr5zm9ztNQ?=
 =?us-ascii?Q?sIHEPBrxWhIBcv1D1PD2RbI813yuBIhSLFSwzUoXa6YrtcimESQkWEZbcXoQ?=
 =?us-ascii?Q?MymazIpxfg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5aea5808-25cd-496f-28cd-08df59cb722e
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:17:24.0019 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eyl1hb2aYb3/fE/BvwPPwaLo+J8dBmTzya83A9lkyDHe+e8tW+oWcT0IZdMWiwVhTIFjF9Q/kC2dTMiZeB4m5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11838
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_SPF_HELO,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 12:30:43AM +0100, Vincent Jardin wrote:
> Hi Vladimir,
> 
> > Can you give me a device tree patch that allows me to test your change,
> > so we operate under the same conditions? Brain is currently out of
> > service for some reason, I tried to enable the driver with the attached
> > patch, it didn't work and I didn't investigate why.
> 
> Right, same than linux.
> 
> Two things are missing with your patch:
>  - the driver is not built: CONFIG_PINCTRL=y is not enough, it needs
>    CONFIG_PINCTRL_LAYERSCAPE_RCW=y too. I gave it no default, Linux
>    has default ARCH_LAYERSCAPE. I am puzzled... to add it in a v2 ?!

Thanks, this was the missing piece.

To me it would make sense to add a 'default y if ARCH_LX2160A || ARCH_LX2162A',
then the defconfigs would only need to enable CONFIG_PINCTRL.

>  - nothing uses the node: no device has a pinctrl-0, so nothing is
>    written to the override registers
> 
> The PS below goes on top of yours. It enables the driver in the same
> defconfigs and gives the I2C nodes of fsl-lx2160a.dtsi their default pin
> state, with the labels of the Linux dtsi.
> 
> I tested both on the Nodebox v3 built from its in-tree device
> tree, fsl-lx2160a-nbxv3.dts on fsl-lx2160a.dtsi, so the same conditions
> as the NXP boards. Its RCW sets XSPI1_A_DATA74 to GPIO and SDHC1 to SPI:
> 
>   => pinmux list
>   | pinctrl@12c    | layerscape-rcw-pinmux    | syscon@1e00000
>   => md.l 0x1e0012c 3              RCWSR12..14
>   01e0012c: 1a008600 01250400 00000000
>   => md.l 0x70010012c 3            RCWCR12..14, nothing probed yet
>   70010012c: 00000000 00000000 00000000
>   => i2c dev 0 ... i2c dev 4       the 5 enabled controllers
>   => md.l 0x1e0012c 3
>   01e0012c: 1a008600 01250400 00000000
>   => md.l 0x70010012c 3
>   70010012c: 1a008600 00000000 00000000
> 
> The first pin state writes the whole RCWSR12 value to RCWCR12, so the
> other fields are kept. pinmux status decodes all the fields, and Linux
> boots with the same pads afterwards.
> 
> thank you,
>   Vincent
> 
> PS, for the DTSI:
> 
> +               pinctrl-names = "default";
> +               pinctrl-0 = <&i2c1_pins>;
> etc...
> 
> for the defconfig:
> 
> +CONFIG_PINCTRL_LAYERSCAPE_RCW=y
