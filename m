Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A310E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wP1EfwrR;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=CtIK+EpI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4794A410A1;
	Thu, 17 Dec 2026 00:19:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1T9GKIXggZFe; Thu, 17 Dec 2026 00:19:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 917F540FD9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466766;
	b=kHV20nkMUH0Y+VsoLCgUe9hVcXMD1mwUBF/XOPnS3e0RhSm/9sM7VyofHSO/KRNe5gOH
	 bDtvZh4x3xc4J06Sq93ZB7+mubsLEDH713SgIG0EoFUloDSUpDvrLJeBnqzbMq91d2t0v
	 /+QloPkKlZGreNwaQIvGOGQFj86PCll24iB4UEKvFo0u+A4XDnFApplX9lsv7xPhn2ZOg
	 k35mJ4oI6sm9hn1gPAiKs6GiuXh9Gta4CKZs4f7ho4Z0Mke4CT0jBaLK5Lpo63Q0M476x
	 XmcSe6eA+yl29d2wiqDqq3uzZQRLJG6DiuIsQykf1KHEShT9lNFl1xQMS7XuFo9ZOiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466766;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=P3BNWpFgBKpDW0/dPEHZz1DGbG5kn9M9+RZl+KEOpZo=;
	b=XRfUWZgEUPnD8u5dM93RXulnmK37+/kwFKEyA6ukXTe3STbx5QvPsD//ggAmkPDO1qT9
	 7ACq3OrYulN4WNzUILP1rLr7DrzFxSA21f0Vln2iMx4Xt/oUa1HIDxGXfce6sW3ZwdGj1
	 260LgdnyX7soFeGp8l1ai5MUuvFE5Q/q30QGgBRQnlyaXTQAhCWudAjJ51pYdGP7yKyRz
	 uNAyOFc+LMJLQLsEPKYXb0/xQ/wkgyNFmvoK/Ed/8sFvwohy4OUxXpHqkSxisITtEem4C
	 8dEhbQubvqTQ5ZDkIQ3vnNhKsNOHENzqc7eybpDxXVZmZy2yLIgTVUpwflWx8nzprdQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466766;
	bh=P3BNWpFgBKpDW0/dPEHZz1DGbG5kn9M9+RZl+KEOpZo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wP1EfwrRdVylWPk1G1Tr1zilbBh7G234AATG5gcAwLpw4SvsQcXJPyFY/7xBsJZc3
	 mntzw++oHuAdrvI51T5pURc8uS2iKXrwcV/lxaDK8oCg+iHr3+nHggcsvvAAkZvOT/
	 7D1FMu1mB0qqHyq8Iak/CUiuQI/l5D6xr4rfCP+4GaW0xHgNqozUeHTMU/8DogDFAF
	 yP17Xmx47/H0tNS9FEPT6wSZ6IlrWLdcnnFA0pX1b4EArJKL0E/h2e7iuKEcjgP75P
	 28wOfOsz9VtZGSoe9AfycGLWAbjvtEuqnkniTXFb1b2ytn4u7sESwFys1NT4QvTjiI
	 yhdWxEaXYXBFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 917F540FD9;
	Thu, 17 Dec 2026 00:19:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 06E031837
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:51:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E19ED810CA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:51:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TnsE_bXEMrpF for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:51:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 33879820DB
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=CtIK+EpI
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 33879820DB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P3BNWpFgBKpDW0/dPEHZz1DGbG5kn9M9+RZl+KEOpZo=;
 b=CtIK+EpImbIAVy087ByZvg0yk7HiVE0idT5MnGZPhYzUKz59cNF8mioBay+UqIXBT2Ak230bSebbMtMIeC/enQNzExR7chS0kXMAjlAG8gWdcZcSBHsKVCtY8zzBZ4jw231tYzozKCfM4k9yx5cyx8Esp4PjNkfUkCkpETJ8PvvflnnKQfSnM4y+SlHuEmW37Ee1EOT3D8+Alm69syJx/9CgUrY5mhHNzBF6kyzl5wyj2WwJgP1wB/4Nsnq6CSawxbZw60nZt2OP6LxuVUlpeGbtH6AQY4Zv93JFMjCSCv4anDgz3PINNUE59yz+qoWxjb/RbYVG5gd4frSVcTY+Zw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AM6PPFA93D40C15.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 23:51:12 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:51:12 +0000
Message-ID: <21d1130c-b5c4-49ef-bf86-129d99693a83@iopsys.eu>
Date: Thu, 17 Dec 2026 02:51:04 +0300
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/6] spi: spi-mem: add spi-mem caps support
To: Frieder Schrempf <frieder.schrempf@kontron.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>, Tom Rini
 <trini@konsulko.com>, Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>
Cc: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Stefano Babic
 <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goat?=
 =?UTF-8?Q?er?= <clg@kaod.org>, Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Guodong Xu <guodong@riscstar.com>,
 Raymond Mao <raymond.mao@riscstar.com>, Mark Brown <broonie@kernel.org>,
 Yuho Choi <oss.patchbox@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Peng Fan <peng.fan@nxp.com>, Padmarao Begari <padmarao.begari@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Cole Munz <Munzzyy1@proton.me>,
 u-boot@lists.u-boot-project.org
References: <20261117224236.3150882-1-mikhail.kshevetskiy@iopsys.eu>
 <20261117224236.3150882-2-mikhail.kshevetskiy@iopsys.eu>
 <073ea3b1-d068-4131-acf2-8c20621a96f5@kontron.de>
 <11fc770d-fdfb-4f5c-9dbc-cd47a5abd08f@iopsys.eu>
 <25671ae9-9267-49e6-b64c-7a9f92cb6013@kontron.com>
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Content-Language: en-US, ru-RU
In-Reply-To: <25671ae9-9267-49e6-b64c-7a9f92cb6013@kontron.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MI1PEPF000008CD.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::43b) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AM6PPFA93D40C15:EE_
X-MS-PublicTrafficType: Email
client-request-id: 59a072dd-5ebc-4d1c-a291-19d1c39e7cdf
request-id: ee1b998d-00cd-4845-c06a-08df5bcf76fb
X-MS-Office365-Filtering-Correlation-Id: ee1b998d-00cd-4845-c06a-08df5bcf76fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|261026121527099003|261009223027099003|18002099003|22082099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: 6zvO2yB6lumhRu3WJIUvd5pwnMNhJBn/11SmyQHFMKVjBAXjXXc3gFgPen3Z0k1zEgbEeBu/ywBxvPOcqE4hQtSMeg91Ed5fBVCaZ3Qi5sWJAv8UngSGuyKNguZ7PUzH1odqdUwYw5x/SN8/ncaBdPvAOfDr1WKGhZnWWcHLkj5UTNk40pOfN17pZ4wRb4Fhx4qVg0Rquzn9vnqpHF2qxgSULn3XBHQOKO/19POHsbPt6xMlomFhXGMKrj4eWC0WVn5OZ4GIQIUoMRQOH4bAogzE4ALA2viksRpEhQNOdKuowGD5l3q1nwoCIFwuj+1PtOM+AQDmuTyC+Ufy8VRjDGLWRQYvW9nxt0GP2+3cdZ5Nqi3pI48CoaswgsXO0kxywa57H7FVK3YRQJLoyV71CmqXYEShup0pI1f37z6hNCmfGbk8Ubt/uXHKP2VSkC87corQt+ycl+9ZoOHxjxVfW/VprBVJtP2URS2ZMqxGD7IMEcKpOi2GtHSimb+ZEDHWYk2B0AW1TYYR9yrryN0vcHv/OfXeukgbupWYD6ieqd0AI5M07jHBJMLxbX9BfXnBpV5XKB4RhEXry6v0HtS21MHjaIagn5N/N97KlbujLDyy6hbe9vYcJmqsySweMWbiMoGgwkNxU0hP+G5iOk4Ygvko2LXWoN1TCUiFFjpEaRc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0dDcHdiSXBybzhSTTRUVW1qek1JTXNJNDFXT0N4KzZYWXloQXdpM0JJZEYw?=
 =?utf-8?B?SzZ1MWFGZFVkNHpjM3VhTnNkcW5yeXVlc0ZFVGVJeW9JM2NlVWtIRTV2aWZa?=
 =?utf-8?B?YnBobll1S08xTVp5V2oxMlVrRG9hTmxHNU52UURBSTdsbFZjL3dMOW9HZ1Y2?=
 =?utf-8?B?VlQvR3p3bEF6UmtBdlI0K09mbHd0RE1TaDBONmM0VElSbHF4aWNEUzBlMjNG?=
 =?utf-8?B?MVBPUkszMnVLaUJjOXkwZlNkL1NOa2RGUFE5MEUyR0Q4Mi9QdVVJWGtEMUFj?=
 =?utf-8?B?VFg2UFhKaTM3R3RSN0ttMXA4UU9iRVBOdXZjKzNzS1krdTkvcmxDKzc3UDJ5?=
 =?utf-8?B?T2lxb2dUZ0RSVXlSd0twQXMzSWFncHBSaWl3eW92M1RyQ1dxcUdZMWlBbWJE?=
 =?utf-8?B?T1FyTUhFMHZqN0x5Skxob24zeUtVQmQ1TjRlRHRyd05jNFErT0N2N3UzVWFn?=
 =?utf-8?B?Zzk2WXlTSElmVTBLR2VTaDRBcmlIVTZhR0lIMU55S2x0WC94Z2JqVDhhSzZD?=
 =?utf-8?B?dkRkN0d6eFNLaHhrRXZ2alRZYjR1Y0xKamdqNXJOYnlkVnFBZ08yc3FDdWRQ?=
 =?utf-8?B?YWtyTHRpNk5EcjA3VXN2cmdBL1FCdDJ4V0ZQNXhEWWdNaXBXQXNrT2t4cjAr?=
 =?utf-8?B?VHIwM2UrZDZXSTNhVW12NGtjKzZndktRRFFVSEFsWWtOTkRmR3lBNm9sSGxr?=
 =?utf-8?B?R0Nmd3ducXhKNklyY3RJWjJFblJMdnd1ZXN2blZaRkhWNjVDRVFnVEVNN2FQ?=
 =?utf-8?B?NkRmQVVKaEJTTTVnczJjMzVycUFBMnNtUlZZZVpTWi9yTENodG9xbnJJTGJ6?=
 =?utf-8?B?RUw3VW91enh3Ym1jeHZqeXJJMWtibXhzTTFRbG53SFRsbytyN2Q1dHVSY3RG?=
 =?utf-8?B?aHFlVFJBWEVhWlcyRDN5S0wwL2tRaHRiTUpLTUxWdWFBZEJ1OEpnQTFzY0hk?=
 =?utf-8?B?NEFCOVY5UnhsZnl2MG9vUFdhR041c3RxT3NGc2tURzhJY3BvaTY3VnVpQXA3?=
 =?utf-8?B?REZHSStLYkQrcG1USGRwZXRBcXB3a2Z6ZStaQnkvNlpZVEdmOWFXaXpqeEFm?=
 =?utf-8?B?eWgyazBXZTQwcVdIbzR6a1Zud1p5ZFlzeGllSzJ4QWJVc2FzT2c3ankwek1C?=
 =?utf-8?B?SWdudGhzZFVoV1BDVHJXYUxwbUppVzdkNnN5N0crSnBBcXhoK1UwWFVpTUx3?=
 =?utf-8?B?dXBGeTYvMGUrQTdrOEtld0cvQzMwRW5rUlMvRFFUdTFUVGJYUjBpcXUzTnZ1?=
 =?utf-8?B?Si9jTjNPSi9KdGZvdml5TE9mV0xHZ1FJeG5FaHNVK21yd2tsWkZWZDc2bU5x?=
 =?utf-8?B?cEZzYWJna3JSbkhIVjhuSDdiRnVwUmlzSGJSNmZWSFZVUjIwOGx6c1NmcXNQ?=
 =?utf-8?B?Um1qYnRvMlhJazVGS1R1UHhiM1FmQ05FRllCSzcxeTRkc0N1YzJTNGdOZ1Yv?=
 =?utf-8?B?NWxnUGFvVkxaODNkd213YWZVcjZ6VHp3djZUZGlKQXkzcndZQkRtaFVJcUY5?=
 =?utf-8?B?Ri9IWjUwakhvb3NUdlM3KzVBWUJReUdKREZiUndKVFgyclR6Njd5Nzg5dkxW?=
 =?utf-8?B?dGxVWmF6UlkybnhKUHU0eEFHdFNxZXVzMGQvK2xzU0d2SGpuM0IyeHVrMU9V?=
 =?utf-8?B?dnBUTDh6ellndGRTNzVBWTlKMVo3YXpoelVxbjljWDV5eHA1V2VESzBhazdz?=
 =?utf-8?B?OGRVNjhTVThRZDhFMjhrdG5ZU1FodUtyaTR6dURKZkhsSStqeE1ydzFNbnlF?=
 =?utf-8?B?cmpRdDFYSXIzR25sYW1ZRHlkYW5tKzJNeUdhR3pzSDJOZHVOak41RkhLcGw4?=
 =?utf-8?B?VzlmM0RMN2pjUHZXZTNDaGc4bUJqRTkwVmM1NEh2d2VYdVF4S21UWVNsRXNp?=
 =?utf-8?B?QlEyMXRPbGdNUU41Y1h5Nzd5TTI3OEM3T3drUWE5akZaR2g2SzFQczdoZFda?=
 =?utf-8?B?dTk5ZXQyc1d4UE9KUWRULzhaYnhLK0Z2VW9QeHRiMW9FbDd0ZFZxcFFUR0NW?=
 =?utf-8?B?OFRWRHRmdUQvT3IzbEs5bWxMUzhlR01kN01yaTJCNkEremVMR1V2ZTJ5N28w?=
 =?utf-8?B?M2I5NFRaVDNmUmFXU2NyYXNpZkxUV2JBd0lyV2RTbnpRbFdGeVVzTjBwRFNK?=
 =?utf-8?B?YkJRazJPR0FUVkVjVUE0THQxVjVNamRSb2FpbjVxWjJMMmpiN3VSMXBreW1x?=
 =?utf-8?B?NUdhakQrdVg5dUx4UE9JWDhJRU9yQzJTa0J6RFl6UElSYUxtTVNnRks1THpr?=
 =?utf-8?B?V3lxRkpQQ2xFcno4YlpoYTJ4ZzlVV0d3NmVsTkhhTTV1YnN6NXduRTBVUUdp?=
 =?utf-8?B?SVZuWGVvSHBEdkc3dGJsZVp4bjloeTJZZDVLanZHbXV5TUpzeEx6ZlNMYXJI?=
 =?utf-8?Q?GYJQ23ifQYk0/iYY=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: ee1b998d-00cd-4845-c06a-08df5bcf76fb
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:51:12.3654 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CkMPbidYtOdaqk8wAgOB1iOykalyCGKd3X3J3lBNrx+BAnllnI2LxgdCWw16oF8Vx6szLm/5bZ3dSaNlj5kIHIM0MHKEFBKqbnAJq02fbuA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PPFA93D40C15
X-Mailman-Approved-At: Thu, 17 Dec 2026 00:19:00 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 11:14, Frieder Schrempf wrote:
> The SPI controller driver switches the mode per op, yes. But the SPI
> NAND itself is put into DTR mode. For example Winbond W35N writes
> W35N01JW_VCR_IO_MODE_OCTAL_DDR in w35n0xjw_vcr_cfg().
>
> The chip is left in this mode until it is reset and Linux will not try
> to put it back into SDR mode when it sends READID and it also doesn't
> try DTR mode.
>
> It looks like k3-am62a7-sk.dts would be affected by this as it has
> Cadence SPI and an octal SPI NAND. So someone with that board might be
> able to run into this.
>
> I think the best way to fix this would be to just add a remove handler
> in U-Boot that puts the chip back into SDR mode before switching to Linux.
Yes, flash operating in ODTR mode must be switched back to SSDR mode
before OS start. See the fix in v6 series
