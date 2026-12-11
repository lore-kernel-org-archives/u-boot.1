Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C073E606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 21:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ROOtwUTU;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hThDlODT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84DF181067;
	Fri, 11 Dec 2026 21:02:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cs6UvPF7kY2O; Fri, 11 Dec 2026 21:02:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C5CE180D2D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797022938;
	b=Bghsbe9GtsEZzr7TWwTDJYw1qH09lslqlY/fHG4I/waDhN5cKqfL50G7byxsWf1A5q+C
	 w3375WCVv9seR35mY3R4G5xiFY/x3veShVuUWCUaZnCbLZrNAf7btHkqoRP+XNUQEKPwF
	 4GNDogavGwySyPVKcJh3wKYulPeZyyx3EubU0h4FPQYC2FamTVHinRX7acSVzBMhlrIJ/
	 wWTlO2HtNMq2s+QNFQZ3rqdiQfNM/aItiR6IPAiG+0GrqobpTnGotYf3cAQu7iP9oukfz
	 q/vCBnsQczbEHerxL4wgS0g4AzJLjBE0jTiVyQWKVn7PE0H21YgW/Tc0roJbgoe+qtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797022938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BV059ON3KAl0cg6nYencVQsBwIlh6rzJ6c9MxzbnyhQ=;
	b=lRFIuCUUcv/enLzcKVumMlEFsNpxzI6wAGiH7HGknK3zMY5mfoRsXTE5cs12LTGEmjD1
	 vaQZwATTds/eBG+AoOJ4/kAWE/8a5O+xvWfjmgmYN6hJqjQ+bWuEZcyg92ZNtzwye8fGE
	 xhIxQJuJ/D9dhnOUbKwpUIu2wFy2eKJRcxcudm1WNhgrLJRdyzDMSihSfj1rSZ3r1oJwN
	 yQikndwjlXm2ysokKl5SVjIgdKaUdIp/Lt5GCRQbxg19NrQ4j3yXqJnT3QAJIz87iOwiZ
	 RFZpbnm+t71knl+RDoZ9fFaa3K3LaSRNlwR6EYG9KHmbn7c1K7R+MGOpJC8qyW0YuJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797022937;
	bh=BV059ON3KAl0cg6nYencVQsBwIlh6rzJ6c9MxzbnyhQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ROOtwUTUPsYpTzy2PBHcvDMkglqMCgOkC/5EMjwjROUbH4DrIKrPNLdcyxCVpGXV2
	 tX6NUOB/uSgyYObca+459Di2XbbNIv0Y0sfNaaWq0zsXMjNOGraiNeIc6k0U+Ym9WS
	 s4f69phampt1ioRneZWuz6fCdP3z/8TAT4o20ebMTbSspoyKbL4EgzevV6O7muCsm1
	 jYtmncJFcPO4qlukCD22e86nFKsb+OKDkEKP9EoTbOQg/nE3pUBWLAv5i+bNAh0BYi
	 pXwW/4u0gmPKRg+01ax47mMRcDWjpA1kwDc9U8avkrUZdgkkq7CeBgyf/KBHBVNciq
	 JH5JHXenTLX7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C5CE180D2D;
	Fri, 11 Dec 2026 21:02:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E1FBA1BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:02:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D2A304042A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:02:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id azNXUd9CwNan for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 21:02:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1128540111
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=vladimir.oltean@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=hThDlODT
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1128540111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BV059ON3KAl0cg6nYencVQsBwIlh6rzJ6c9MxzbnyhQ=;
 b=hThDlODTmxQmmHBYBlHl9r8GuTTCCgBPu2DMXxS2/eMyy3PfJxkaliBosHS6NJuC62e8+jtOUIHeNDXEK8mB7PJbS8vtGaPv2h7WRAmdrTxA59NXNkNDB8G3B9+H87NQeMNonPGZptGBPP4iC1dnNoCzyc6UNXZFl9ozi4W4AtDtTRdIx1qaAtErAtKEr2kd08C5ARrE2DlsxrLoF7y9QEM3v5R91zl68dyZqymnUjSOA9CWndn2DP18VFL+2Wojw227Cgf8DZf9fGKfgKw+MOgHQG4v9QLx1T+wlMAzRXFzZ4rT3/QuHcWJYB8C7ffVgR9gG1eChuXFK7xtzTAKsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by PAXPR04MB9139.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 21:02:09 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 21:02:09 +0000
Date: Fri, 11 Dec 2026 23:02:06 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: u-boot@lists.u-boot-project.org, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, 
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Message-ID: <axxi40UYR7hS1MTm@lxl00025.wbi.nxp.com>
References: <20261211095706.3622640-1-vjardin@free.fr>
 <axv0MNGq94WVHEEb@lxl00025.wbi.nxp.com>
 <axxCUzi7XR0IZBj4@L30177.local>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axxCUzi7XR0IZBj4@L30177.local>
X-ClientProxiedBy: FR4P281CA0203.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e5::6) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|PAXPR04MB9139:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9440b165-f4f1-40d1-85bf-28ee580b1d9e
request-id: 064f7a32-2a16-4302-8e79-08df57ca04fb
X-MS-Office365-Filtering-Correlation-Id: 064f7a32-2a16-4302-8e79-08df57ca04fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|19092799006|1800799024|23010399003|366016|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: et29BC1GlgMT/qJQXpsSIswsdP4m6iGP9wgwtWKn9JUs0M2OEyvDw5gYNk48zaIJKx8hs8+Ahs5hvEV18ynLMbHF/YhWQY+x+Car0xgC9JEIoO//E+ApD5lJmnCvvuUNQjrE5Ylzgx4OdX46XPBa5izrRPRRjXESWw04NMBmVfOop3RWrf/H0kSVHOme7NqXl6U9RdRrYg5RgTQeJZaL7XtT3nhRFGiwgFgV/lJ8FZSUkjd4yODI8M5s5PRnEY645zzzUJCCi/uZ/39JmyfqWyQLYFJh2BXYMUgMlauvNjWXx1OfhlULB92sKGBLb8BkenvYLxkWJrNw8vPYdb83MeC+o350d/XhgGTLd1Vc6/+HB35KMZyZAi5SXAk4ts/Mow9GE3sAGywGrtRWwQYemes7cQi/PsupUtOfDn3AvIIAVHoqeMsMLlyryy2o7jZjYYptsCVRBkfqbV1haX+jSft4RvdYAx5kQoOGqJD03UGQ7+Enl0B9UELkKPNyHejzcYEyOVdbyRrCvBQJAoLu+sCi+rDox46JDYlYAzW5rt4KcL/glcvfe8vEAcrCYZtj0Wq+p3WE2Ve1FT4fh4PBZ3QHZ2TSWwWBMEgzJvDqA0NryWlfsKKENzFWpkqVI3jdxu4ku7cYjYhFqpMTgrvG486ZqC/9ZsvML6ohtiTSYFk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(19092799006)(1800799024)(23010399003)(366016)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?DwLlqXebd00e+Z+RxhV87TxZIj25+/FyxCmMdAYu/IHXCtYTjvc7/mI2+/?=
 =?iso-8859-1?Q?fzaxVJ82+lNSYYeEJdUDUvz16ejKG8kGYWTAexhcgRoskwDLZkopoOinUq?=
 =?iso-8859-1?Q?no6JYhVCsISXFDEGS4KiwVQtIpblteT/Zar+crS/QlM50B3Ph5zgGhySD6?=
 =?iso-8859-1?Q?K3HJz0m3hFwhOKXDf0vOupiyi+FqyqBxWRHFCGI8+12s+xAeWxiUu1oU6g?=
 =?iso-8859-1?Q?7PVScODjrD4bJOWoQHF/LFHvmUAh3w4/wxa0umQjCSwcJ4AzD7Y7Cq99li?=
 =?iso-8859-1?Q?b4Iel8zeyjW0kNv4BRCTcW9fjVcBRboEU1WD8Gtvj/C5upDT7uvFyXHynB?=
 =?iso-8859-1?Q?LvOcqScUSE7l5C5anFsldvouoQM3nOum144ZZee8cLk+NWrXIy1esw0t6l?=
 =?iso-8859-1?Q?wRDj9BIPP+z5zwqpxD6cpkDGcjbFTejp0hhtDnXDHoOmfDcbyWxeR1kgds?=
 =?iso-8859-1?Q?i/geuk9P0k20iS0+bfFJN+qUG78yt1p0l5l/1jXjnZYlS71PXlaMkHFK6P?=
 =?iso-8859-1?Q?RgHuri1DQOJxo4DfgjFDX78F7Lcc7F9IfOhkiYJSOD2+qWyEFV0rlybz/U?=
 =?iso-8859-1?Q?/QgnIPtOvGSB99MBuHO51kU19hyMRp5QLuekKgXmTm+UGOmIfbDEP0pHbI?=
 =?iso-8859-1?Q?Z7075Wf3ikGRKP4ijl57tW1xQB1j226xandPlmYJJRxb+vbzTSdHrqWF0X?=
 =?iso-8859-1?Q?3dW3TZsMnO48Gjruk4SKJNXFD9nW3GJa+Aj+l6TAYRBrTKzHwXpHL60YPM?=
 =?iso-8859-1?Q?PwuiWZ4VoRmtBJMR2xD4VgzxR4AG8NrXhXagRFwQ2oSQ/PhnWBUeA5IYMO?=
 =?iso-8859-1?Q?HBCp1MWUDM9X9refrUtouDLqD636S+bnCCQ9lr/d1m11qtFH8kaUaDF5bo?=
 =?iso-8859-1?Q?84f3xKNvb2drlIQ8WGteY2SHmSJAPVbjyXwJEiUcL33Rf8+SlV2BVj3rLm?=
 =?iso-8859-1?Q?B2c/M/UhgzoStqxZs88cXySwX3DQ1CmCgezS5hTy+329Wa6sDKmsK2xiuq?=
 =?iso-8859-1?Q?5UDUO9TtW/t/9EC2msyinWMWoRxZkMJTLgYlPbQ4RSiyLTB8qjDyYg/iGW?=
 =?iso-8859-1?Q?br+wFbRCDoXJMmebVf9UQ1IY7INgj8x3QEiBJWWiVTv75wkqy8M9DUdoBm?=
 =?iso-8859-1?Q?KxMJjBQcVE+CIcUCpO5d6z74wS5KXO8LOjSQmZCPuUeOoxFE5gPrMxXLdi?=
 =?iso-8859-1?Q?Xw5kxUMaB/1AQQOTUNnN92Kdzuy77OhsIBaaCUuxbVezVHj7dr2UjLg5kH?=
 =?iso-8859-1?Q?MrUcY4o1oy6DqJFh1U8fFzuFgr2kXszsplTVewjE+mV0sjPsj2zn45RSRk?=
 =?iso-8859-1?Q?JwQAmyyQaumorZyfENg4RhjRuJ+mDefAbeeHr8A14Z2UBVI6j+hbzY+TJL?=
 =?iso-8859-1?Q?cCX9k8ylgEYSRTB4nsACWo11A0Ka7lWf6sYLD1BsoaUnDUD4lIzLTXTo4D?=
 =?iso-8859-1?Q?ORA0NzgNuLZ9LIFMM3b3sK/4gPhZgtb+dJURUCNownMcvYCviovDELFkvJ?=
 =?iso-8859-1?Q?L/Onu1TnuiLKBzCZMLEkjKntk+a9P/YDSMf/uLcnV5Q0YjNYmxbRFBXV6f?=
 =?iso-8859-1?Q?TvgeYR1gqj1NfyRediaPwUAP23OsIF894JXkHg3C+wB7iGmDW9D1+7t4TZ?=
 =?iso-8859-1?Q?vkFCN/e+8FAHuJyct0fJoLKB45A+sIkjSYq5SPxwWe1+FJ/SLPVvBca885?=
 =?iso-8859-1?Q?BL0ikCrcy6bqszBypYYWQx2oNPqreeTHtWiDrc0DAqzjj10KStsxIGQ8u5?=
 =?iso-8859-1?Q?33SASSRQ9l5YP8PfzUA9TVJ0wmyW4nYSr+qGMGZ08Xf9PN46j2aQbsd5we?=
 =?iso-8859-1?Q?WJLaDiJJu/fpVkPHgwi7y4iYfVCQblmZcPDadmOhNpoplQLoKLdwX29qaq?=
 =?iso-8859-1?Q?mb?=
X-MS-Exchange-AntiSpam-MessageData-1: /wX4oKT6O03CFEYTUhK9TsDBNP8GSR/1ACU=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 064f7a32-2a16-4302-8e79-08df57ca04fb
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:02:09.0225 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2cB30FuAZMrllWi7eUmcCZGFCkhEHU36gEiaW4MsLvz2RB+xOAxGOWp/kBFj9Fpsn+ijcZe7o65H4EHblcFXPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9139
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 07:34:59PM +0100, Vincent Jardin wrote:
> Hi Vladimir,
> 
> Le 11/12/26 15:02, Vladimir Oltean a écrit :
> > On Fri, Dec 11, 2026 at 10:57:06AM +0100, Vincent Jardin wrote:
> > > U-Boot gets the node with the dts/upstream sync that carries them.
> > 
> > Who does this sync for LX2160A?
> 
> Currently, nobody
> 
> dts/upstream is synced as a whole from devicetree-rebasing at each
> kernel release, Tom did it, but not for the LX2160A board:
> the RDB, the QDS, the LX2162A-QDS and the Nodebox v3
> still use the file arch/arm/dts/fsl-lx2160a.dtsi.
> 
> This dts file is maintained by hand and it has neither the pinctrl-single
> node of Linux nor a dcfg node.

Can you give me a device tree patch that allows me to test your change,
so we operate under the same conditions? Brain is currently out of
service for some reason, I tried to enable the driver with the attached
patch, it didn't work and I didn't investigate why.

> So the sync gives the node only to a board with OF_UPSTREAM, for instance
> LS1028A/sl28 or the LS1088A/Ten64.

Yeah, I was around when that work was done by Michael Walle for LS1028A.
https://lore.kernel.org/u-boot/20210902164558.1920849-1-michael@walle.cc/

> Next, once this pinctrl is into uboot, there could be 2 options:
>  a- add the dcfg node, with its DCSR reg and the pinctrl child, to
>     arch/arm/dts/fsl-lx2160a.dtsi, following the Linux binding !
> 
>  b- move the boards to OF_UPSTREAM
> 
> I do prefer b- once this serie will be merged.

OK, I was asking because it wasn't clear to me how you expect this to be
tested currently.
