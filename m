Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C101606A33F
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fa+dTJAm;
	dkim=pass (1024-bit key, unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=NK+sZQeT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 301FE81ED8;
	Thu, 10 Dec 2026 14:23:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p4rP1KVTYm-6; Thu, 10 Dec 2026 14:23:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5F9F781EC8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912612;
	b=iZphlrgdt/p7KekpOCziOfJ//Tht3AyQhN87y5PoT/SLARfStwvmNv+gHh6KsLMwcfJt
	 RPh/zBkYxAv9XTyQxW8MmP0jH2eFjcfY/b8mOVGL8tkbSNM+3+f/QOvoAxmugqG+qbMRi
	 A87PFTZyvDC3QFRm8Fq0YrvMQzaQMlEKrI6DIhcCO2ieeBN4iExLJO7tJx+WPuFq+lr72
	 afLHMvCSI+8okD9zv04Pn+e5SH49mzO19KYlHROE8WAvkMBo8m/8kWdccITQBcSOVX7WX
	 dnd16GyHY54cCHJWfJQsoe3r5nTLbwstmrVqQ9I7DLlt89ucWaoAdES/GS0+WLHMwgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912612;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:References:Content-Language:From:Cc:In-Reply-To:Content-Type:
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
	bh=cIOTThKOuVaSSv3jqfiTjHlQcNkMoxkIWe4fIlweUGo=;
	b=VUzaYl2jfe5tUfwRRP5pQEzPa6taHgmYfMRsSQCkgC4cy90hbm/m/chYDMuFplXcGaFz
	 Z5QsAa9Jc6RDd7NuKmut+pY81UMlsbVGg3LgrYunnS7yRtH4T7KrcRsP18aDvk+3AWfPO
	 zI+KHZ+r747uivDq02hNue41sH5sJUrP+W6RTUE9k+7fDtBrk3L4DRj1b7U0zFWQcGtZU
	 /D4xeMrRR9AM+528nPAHhAX8YOkpWEMsQ5hQBoTPxqk246euN+YilHVIHQnZj/WktvC7D
	 jhlzwKN+moS6uQ3BMfeiGPZhJyY44Gb547nXWcaXQpi+VM1dDQFLvHYxpFk4soJGLpQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kontron.com;
	dkim=pass header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=NK+sZQeT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912612;
	bh=cIOTThKOuVaSSv3jqfiTjHlQcNkMoxkIWe4fIlweUGo=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fa+dTJAmi9SuUDQu1e5DQJeo7yESSTd9sknz/JkVgHmp16UBl7E9W2n6FO6agXqef
	 IAuensWQKo6GG4XozlUcsuG0K9XEnPz8tty8Xxem1tOPIiPWEiYwFiPKPPLCwmagdl
	 /iUoHpxmMAR83dEJrfItrsV4tbcGLVZjDWRj8K8AvkO3YJjKSGxzbFXst/2lqhy4c7
	 1p4dDReqHMD3nQcGiYes+x2SAzKYd74k9Mj0v0OMaLy1lzilkSTqtiBR9boMdDLcvJ
	 Goto98Psno7wCmZM3Z+aGsFe7G83MtbICS0EXhKJWK/C18bi5CFUsThC9UhIeKGzPj
	 Zm4eNmvR3CbzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F9F781EC8;
	Thu, 10 Dec 2026 14:23:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ED08B372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:15:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D24AD81EC8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:15:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bWx5eDcYODaa for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:15:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3066B80E27
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com
 header.b=NK+sZQeT
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3066B80E27
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cIOTThKOuVaSSv3jqfiTjHlQcNkMoxkIWe4fIlweUGo=;
 b=NK+sZQeTk1zEgnoVYBHcJEJs4pVgmvg0Fll0MYfi2NMF9Gt4fe3kijAJGbJVZsF4cEczoOQ6FpW+6Cl3icIuUswaBHUz4aAVJVkfpQQtTOOrrJ2NbbrAZi9JWXX9oA+2Lf4VXTUz9UTQ0j+vomO2bQHj38vNIgnnuCNjtqgzHd8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by DU4PR10MB8803.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 10 Dec 2026 08:14:54 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 08:14:54 +0000
Message-ID: <25671ae9-9267-49e6-b64c-7a9f92cb6013@kontron.com>
Date: Thu, 10 Dec 2026 09:14:52 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/6] spi: spi-mem: add spi-mem caps support
To: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Frieder Schrempf <frieder.schrempf@kontron.de>, Tom Rini
 <trini@konsulko.com>, Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>
References: <20261117224236.3150882-1-mikhail.kshevetskiy@iopsys.eu>
 <20261117224236.3150882-2-mikhail.kshevetskiy@iopsys.eu>
 <073ea3b1-d068-4131-acf2-8c20621a96f5@kontron.de>
 <11fc770d-fdfb-4f5c-9dbc-cd47a5abd08f@iopsys.eu>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.com>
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
In-Reply-To: <11fc770d-fdfb-4f5c-9dbc-cd47a5abd08f@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0431.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::19) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|DU4PR10MB8803:EE_
X-MS-PublicTrafficType: Email
client-request-id: c9e6d2f0-1bd0-405b-a0e6-3bc672dd0224
request-id: 204ae605-8e4e-4ee9-00ca-08df5695abd8
X-MS-Office365-Filtering-Correlation-Id: 204ae605-8e4e-4ee9-00ca-08df5695abd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|18002099003|56012099006|22082099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 18n3Ue87RSKMTg3gnAklUExruPNHKSizf4Vkz83ltXYJei/tRktSQQM3WgtQCuNbuYBNwZMbOBQLyQq/61CJagq2LxXvTjIZ5Ntyg6Bh7xc/W/mMzdTQ1TRMtrKoD+YMblixNzQ3URG+UZajDk50L+W7LOLfRhTE+R2wvvvSwr2gPSnLhfwQn/GPcg/K2ydR1OsrW8Iqw9PO4JI9TXDxbzpjYzVZ7EmWznkgeM4s6Vuw1+3xZpz8ILilY/Vt7iexcO/aFL9a2XQeQ4KVtj8gs2bHbkuWAB2TH14buql9IWkJUlRJnM2NR903lmqsHPQzVKfwb9ynww21cAVw5EWsh3TROcS3V6Bwul9xZKYZbGTYwGzFL8e46J/Q1C0lZv9BhlQT08sgyjCrf/9V3kXJNIpTJ0LwA3PUBpeXcKcgbynRM1mEeuRBM8h+Fhr1/pkM5QHcfYmj/K/2XON2um+G7ZqxcdWCqSjA21qow0HHzwIiqQPnIxg3U9FvHQ2g0D8akKwHlw8tNVQnibDDHtnkAko1FC5BnAiTx5/dw839/HjThGwe1fnAouOeE4/wg5iGBejqSYCXmdANSF1nW3wfIgstiLZGx1o5clIS1dkZ/3O6QsxS6vhLsFyB1MUSvUzAu6Al2Ue/aC8uwEaFSfUDwSj3mQnD69iwXk5gMFdHl+E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(56012099006)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UW5sQzhad0l6TFR1Z3ZlZUdCTWJVQUJtclpWRVliU2xGVTFjaUhGSkxvRHYy?=
 =?utf-8?B?R0pHYVl4bG1sNDFQL3RMV05yQ3duL2RQcUk3Qm9hRU9QUDlVYXhoa2tkZUE1?=
 =?utf-8?B?SkVnVEN2ZGR1dHRFanF0d1ZSSVZvMXZ2aURGUHI2L2IxS3AwbEthN1h1WkNV?=
 =?utf-8?B?YmZlZ3FCTHp3aHlvd2hCM2NPbUUybU5yNDhkNDVLMlJzdTFUNkE4MklHOGl5?=
 =?utf-8?B?aldzNFdqTFNGUktaMS9iWC9LSmRqUGZ2OFZyZGtXL2hjTWprR3FXYzJOOEhu?=
 =?utf-8?B?WlVoUEIybzNaQS9ualU4d1hRQlhaVlNFUDRPUldnZE4vNkxRUUJuYm9KcFYx?=
 =?utf-8?B?UjJ5QVZwUjFTc2ZhSlZ0THIxc0hOS3djaEVGY3phVGpuVVRaYWNtS0w0cHd6?=
 =?utf-8?B?VldaNmtJemc4SitLUXUvSEFyc2ZkM1phalFwa1BvbzJQdzhoQlI1T2ZXd2Fo?=
 =?utf-8?B?UVhBZUJ0cjhMM21vV20zMEc4VVB6Z0VBekxPdUtHUFRDNnh3WmdJa0hoVXhY?=
 =?utf-8?B?Vkl3SjBNU0tIWVNSZS92WFQ4NTByYlJKTEJ2YkJVUkMrTW1SNkFSVXoyMHA1?=
 =?utf-8?B?elM0T1FUZTlFOU9FUVdxeDljZ1drWC9xMy9EZDVRWU5IaEU4NXJwVHNXby9n?=
 =?utf-8?B?cmZCWDMzZmlJazEvdnVkVUdWUmtwa0RaSFhKcGlib3R2K2JjNUNWWXRjaTBy?=
 =?utf-8?B?WmxBMHZUd014TnlWbXNSVVJYMmJhVlBUTGNMaGlVYXdTbXp0L3ZnbEg3RU96?=
 =?utf-8?B?ak0wZ24wRXVLNG1yZjI4dDRIaDZveC9kaWFPbzJHVE9yWjlpT05QU256REE0?=
 =?utf-8?B?a1h1YklmcE5mbjZ3ampOUVhxQ0xxWkIzVkZWb1FwRGNOWXBoa2xiZi8rUlJW?=
 =?utf-8?B?bThMcTdEUm0vM1g1bW1zcjlQY3ovVE9vMW5zUVM3a2dNRzh6a2pzbndldS9z?=
 =?utf-8?B?UEc5S2t1ZGo1NGFOQmdYTk5TRUNNcEZzaUs5NGh0Y1pkTmx2UDloYk9qSENU?=
 =?utf-8?B?MTRKUy9IMytoOElqaDJOK0ptTXowUmR2YThZQUdVckl4aDNXTnIrR3NHWWVV?=
 =?utf-8?B?T3RnaUY5OGxkSCs2dXhYTTdKK3ZpWGlxUDRzMFpNV3VtSDU1VHJFWnlWNHZR?=
 =?utf-8?B?bnN0alVOOE82Y2JuZEt4cmlXeXpzYWNNbkl4NG1WbzRXOStrTnVpbnRlRE1o?=
 =?utf-8?B?dDdGWEx6MEtQZ01jMXk5c2R2Z0d3VXp2eUlFL3RxYmFVb2NzcVVRUTBMaGdZ?=
 =?utf-8?B?Wmd4VUdXSlhBZEZMWnA5dHJvMHZVSWhLdk1wdUNjVDJXVzFpNWtYQnpuZ1Zx?=
 =?utf-8?B?VDVGRGlGQ1FrYW1tMGRObE90MmpxV0hlWHIzOTdscUFmSzY3V3hvMktHVzh2?=
 =?utf-8?B?dkM3QlpJeTZPZXBQRm9aUXRWeW1OV3Bvb09VUldWYlVrQjh2eWlmdnBMLzhI?=
 =?utf-8?B?emxHRGpRQzA3V0J5VjU4WDIzK3EzdHV5VGtiZ3BVQXBzWGo0RityVDh3ejhD?=
 =?utf-8?B?ekYrVlFFTUdaNzBNbFZsRDAyZW5YYk5MVjhJYjd4K2dWRGhvbGtBKzJpU1pv?=
 =?utf-8?B?RnZRUzJQMHA3VFU0N05zc1ZkQVpaUWtZNHozUEkzVXdML2w2SzJtck1kTDlK?=
 =?utf-8?B?WWRCTXMxOGQ4RndIclEvYlYxZTUveTJYNXdJcWg4d2dxaHV4a2VGRWVSQjY0?=
 =?utf-8?B?Vmlmb2VLMEtaeURFcTN4dGk1RVRVamJrOEdCeld4RHVMWVI0NkV6OHp6emdI?=
 =?utf-8?B?dnNFT2dWU0tuRjFjMHY0S2hpZGp3NFA2aHhhN0dzR1pCM1pXbUpDMjd4UDM3?=
 =?utf-8?B?eGRRMEZIdlQzVzRSeXdHS28xT1M0dGN2aFo2N0IyK3pxbVlCZHJ2RTR0cUtj?=
 =?utf-8?B?SFBQY25JKzdSaE4rek1LN3RWandpU0tQclF3bS9SckJ4UkhJdEhFYys3ZFRz?=
 =?utf-8?B?RjVOL2dWK2hIR1hwUys0VHZGU3RWSVhoUEk0SEM3WEJOL1ZJZjdUalVVMmhz?=
 =?utf-8?B?bS9ET3lzRzMzMmlKODFsMjh3Uks5L2pWcTdhL1doN0kxS3BZdVRBam1FVllH?=
 =?utf-8?B?TnVZOVpHMXV2Vmdndng0WWxDU0tKcGR0WlFJamNuNm9IVnVlL01ZY1BsZm9n?=
 =?utf-8?B?MytaUzVXcldSc1didzVMUlo4TkFKbUh3VmxBTWlQbVcrbVdTR3RJMng3dVhj?=
 =?utf-8?B?d2MwNkxmZlVBQVluUWUwc0JGeElVMHkyNEtiYS9FNnR1WmlLU1BNQ29Wb2sz?=
 =?utf-8?B?bDV4cmFIOGxJd05jYXRrRno2L3hCaURyS29jWFlaK0dNUE41OTRFVUJqVUZ2?=
 =?utf-8?B?QnF3NWRUQ0pNMTdjUGFSNlRTWWdjVVNZNmg0R0h2aWpuYmdUUy9JVml1V1pV?=
 =?utf-8?Q?AVEIcYeiziq8X65M=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 204ae605-8e4e-4ee9-00ca-08df5695abd8
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:14:54.4064 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WNhP2tVz+mOohJ11iFCWeFQuQexOJBgr2aDswLoHtH30SBePuHgy69vw2UHmquLnWz5s+ofKzr0tYBjDjLAJ+nbbkzAftz32RhRwFuFF/IU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8803
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:31 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.26 22:03, Mikhail Kshevetskiy wrote:
> 
> On 11/26/26 10:53, Frieder Schrempf wrote:
>>> diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
>>> index bb8e7004a34..c3be4b1edb2 100644
>>> --- a/drivers/spi/cadence_qspi.c
>>> +++ b/drivers/spi/cadence_qspi.c
>>> @@ -400,10 +400,7 @@ static bool cadence_spi_mem_supports_op(struct spi_slave *slave,
>>>  	if (!(all_true || all_false))
>>>  		return false;
>>>  
>>> -	if (all_true)
>>> -		return spi_mem_dtr_supports_op(slave, op);
>>> -	else
>>> -		return spi_mem_default_supports_op(slave, op);
>>> +	return spi_mem_default_supports_op(slave, op);
>>>  }
>>>  
>>>  static int cadence_spi_of_to_plat(struct udevice *bus)
>>> @@ -472,10 +469,15 @@ static const struct spi_controller_mem_ops cadence_spi_mem_ops = {
>>>  	.supports_op = cadence_spi_mem_supports_op,
>>>  };
>>>  
>>> +static const struct spi_controller_mem_caps cadence_spi_mem_caps = {
>>> +	.dtr = true,
>>> +};
>> If we enable DTR support here and a chip with octal DTR support is used
>> in U-Boot, will the chip still work in Linux? It looks like with the
>> changes in patch 5 U-Boot will leave the chip in octal DTR mode and
>> Linux will try to probe it in SDR. Do we need to switch it back to SDR?
> As I can see linux and u-boot drivers turn on (or turn off) dtr support
> before each operations.
> Thus no problem should be observed. 
> 

The SPI controller driver switches the mode per op, yes. But the SPI
NAND itself is put into DTR mode. For example Winbond W35N writes
W35N01JW_VCR_IO_MODE_OCTAL_DDR in w35n0xjw_vcr_cfg().

The chip is left in this mode until it is reset and Linux will not try
to put it back into SDR mode when it sends READID and it also doesn't
try DTR mode.

It looks like k3-am62a7-sk.dts would be affected by this as it has
Cadence SPI and an octal SPI NAND. So someone with that board might be
able to run into this.

I think the best way to fix this would be to just add a remove handler
in U-Boot that puts the chip back into SDR mode before switching to Linux.

> Also this patch does not change behavior of  cadence_qspi driver, so it
> should work the same way as before.

Yes, but that's not the point. The SPI controller is fine.
