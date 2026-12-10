Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C07606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g/JsSfgG;
	dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=JhCesm9G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE59E81ED4;
	Thu, 10 Dec 2026 14:23:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EloFoJM90YdE; Thu, 10 Dec 2026 14:23:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EF2A981F08
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912616;
	b=CcLDSOqn6okjeoj99M05YwNmIjAU9xiYqzw0iJ/WXYiI1DDn29/BFW2VOOQOfW2BAp4y
	 WaMWvngQxJuTPGLz7LBAVynLnpQDjDYtfWO3SZXjAazrEc1FZSie3wDjzaqR80Ka3cVWf
	 3mqa566zp1ODKKWm1kwtPAru7uVnM0g9IM++plLDMdV+D5KO4y32I4CHigMo38tnwA920
	 bolDPxoM66LwUTma7wiX4t8MmRg4G5fes+E0DX8QITO4Q1ujwwmHaW9VAFpzow8K5+pun
	 HmPDcwpHu3YkA1ipVjy23YT/L9RtQa21PeTxFuIe7TcyQ/+92rlhOl7eW4OUwInCSWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912616;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:References:Content-Language:Cc:From:In-Reply-To:Content-Type:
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
	bh=b1oI1qdY4SgFkPlBdNUeJ1+mGC7ZBHn4o2/emQ+2Isg=;
	b=Yw2tX8A1X/oF73KtJZM2KjF5AxFp/BYtA5vf+gV28FMvi40xDD1hAmuvc/htIo/I1bAp
	 kbIGYN2L2ZVOZr8iyYBq434dixFN8MGo1bJswt/TjwZk0QjaDE+kjERBxpo5T0Gf9WwW6
	 6OgPbvGfJ8ySTsrc3ic6lbhIAyWpOlkb/5k211/RrtCShNKSlH35hwFC0jUNgcmWOIaxE
	 rFbOWl39FndGsCzUmE9kEqylTj2A2iJ4MJZP3fi+yhvCOx8G0sAfpiUnOF0n7igA3BHzb
	 gQLAgqyM9rpCkRdrc+du28T1VIqEnp6PvZcrnAgZpLWGIRLPA2BP2721ANdGPk9DPCQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912616;
	bh=b1oI1qdY4SgFkPlBdNUeJ1+mGC7ZBHn4o2/emQ+2Isg=;
	h=Date:Subject:To:References:Cc:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g/JsSfgGncE69AVUUaalfLwhLt9EkqmrwvwZGV1FYy44mxGwCSVKfuqURF7Ctyyg3
	 AtIicAQXFATAzMzOuirgbLh2uUJcnrtqWuuxs6xltdQRCJBQbS6Dnac2+ROx1xlrbB
	 /njFrk4oJ0NyBQj0eSMj6PxDZvJbEsYhlt8TD9D7M0wnM/d8dVe2QjL/gq7x4AYV2N
	 7mA56fwvWTNdZtoThxFBy0EFm9K/p6ENfqh7OhGhqkGH27SsAlIn4SRxH17VYOxavK
	 5o7vzTyT1njcdIAwNTpMAkRIxhoYDjBU+sYUzLK52JuzVHvvlvVExfJSVb9OljXePY
	 YKTUzWNn6Mf2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF2A981F08;
	Thu, 10 Dec 2026 14:23:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 59E7325E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:22:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F75A40602
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:22:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eRAMm0eBMbFS for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:22:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4AA1840071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com
 header.b=JhCesm9G
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4AA1840071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b1oI1qdY4SgFkPlBdNUeJ1+mGC7ZBHn4o2/emQ+2Isg=;
 b=JhCesm9GicUJDTAAeEo+jbDn1OjMZncL4z9WRTseNuAFAPt0Y0MDeYPMoEMZROWCk5lpbxGGiQkjgSMwAg4Xa0QmynzapKC8QGwJ2lEvBwoE+du0Drse8xdy/XTGtUEM1hPbyaS97E5P5ZjrHnTxLq32RndeAnVL0Wxzp9IBQ00=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by AS4PR10MB5418.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 10 Dec 2026 08:22:27 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 08:22:27 +0000
Message-ID: <84aa72a1-15cb-43f2-bfd8-70d1d075f9b9@kontron.com>
Date: Thu, 10 Dec 2026 09:22:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/9] spi: cadence-qspi: Prevent SPI NAND continuous
 reads
To: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>
References: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
 <20261209211222.3871071-8-mikhail.kshevetskiy@iopsys.eu>
Content-Language: en-US, de-DE
Cc: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Stefano Babic
 <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goat?=
 =?UTF-8?Q?er?= <clg@kaod.org>, Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Yuho Choi
 <oss.patchbox@gmail.com>, Alexander Koch <akoch@initse.com>,
 Michal Simek <michal.simek@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>, Mark Brown <broonie@kernel.org>,
 Quentin Schulz <quentin.schulz@cherry.de>, Cole Munz <Munzzyy1@proton.me>,
 Boon Khai Ng <boon.khai.ng@altera.com>, u-boot@lists.u-boot-project.org
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <20261209211222.3871071-8-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0207.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ad::12) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|AS4PR10MB5418:EE_
X-MS-PublicTrafficType: Email
client-request-id: b4ce2d59-22c8-4f22-9aa6-72de6440f6ed
request-id: 776906dd-e015-4ec5-4ec7-08df5696ba1c
X-MS-Office365-Filtering-Correlation-Id: 776906dd-e015-4ec5-4ec7-08df5696ba1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261009221227099003|261009223027099003|261009223327099003|261009220027099003|261102123227099003|261009221727099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|4143699003|5023799004|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: 08LjAUE0OoyI0ywitYXCshzkMr4nSh40rOsUzzOYzHtgcsOczVVr9LnzRC7eJFxvJZrFJxLNCdizAkIhVaiej+XX5lQljLXkaISW98SC+HapivVXkskASE8XdwO0DqNjDdmXYWdQFGf/HAUijberJies3hjA88y+np3dOpHTFYZgD3N+or1H9eOG4D7TYoDDDgiTli5zjEJ6FQ8XO+fxPIgDtI+HZ3zJRy1bdBcWQSF2WlBnbSRqEQZuMz3L8EvaTqItImNT9NA1Qv6z5knNDJberWmEJ+gIur3fT9E4LMq92RMjnnEyJlACEOf5cwyd1we9c8LhhEPCP0BiIu+RnWHzQb8Tfae/z1J5QpzeLADkhKSWFrYxoqQiyLlOdNnIYoX8LbNAwZZLzrB5eXumoVknJiOPRaXOG997gS2MDG7dj1lIqLqweKAq6Lbk9zftlgcTB1YfjdULuWUgKUHA74H3TsQ66iAgYVy7zOGkLp03S9nAl6CV4oBVAeifIpI+tm9/uan75VvjVnbeuLRwjKHh6v11Vm65gteK5eOjw7WUu4+QLbjfyepE14TfCBMl+0FCOXc8t/Fq/XnLSQoOD50BqZcZz6CO1rBJC1/5wpUEqGqGA8PPBxY2IecaNZX+yEOb9eAXKqkRb+BAU03v5mMIYAtCjtCHhE5dGDJ5Oqg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009221227099003)(261009223027099003)(261009223327099003)(261009220027099003)(261102123227099003)(261009221727099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(5023799004)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aGloZDRWR3hxRDA3VW43ejJPZEd5OTc4U2tsN2NBWkVFQjRtQVp2eWxLQzNI?=
 =?utf-8?B?VGZLNW1ydFF3cmROeGVQSW82ZXBWTGJFTk9OV3ZSVHZnckdiN2w1b0ZlRTlv?=
 =?utf-8?B?amlVY2dSY0FOWkJ3WXFqRXIvdSt3LzZHbzdRWThRZnVpNUlzQXZHUkdUb1Ur?=
 =?utf-8?B?WGV4Y2l4cWJObjhjU3B1SDFKc3Z0YmN1VEt1S2xxeSszYWlpR1pGV2VpQVFW?=
 =?utf-8?B?R1c3amJPMHVNRXpub1k2WEZxRUYwcVFUSDVha2tEZ0JoK09SdGxNN1JUUHhi?=
 =?utf-8?B?RWp1YnJ2VHQ2TG5mL3BsdlNWa3NNWnVTMSt6Znc0V21yN2lrU0lVYU02cksx?=
 =?utf-8?B?aGgydER1SzQwYUdVTVpuSFk1MVZjTGtvZzY1MlJ3aTVKRmtmR0x1SW5STE0r?=
 =?utf-8?B?UEROMTRDUWxpZEtZZFdjb3R5c2ZoN0NqbFd2eHNKNENKMVMranhIV0xXRnQy?=
 =?utf-8?B?SGtiaVViZ0phR1BGeVRnMGIxOW5qckMzcm52blN6SlFQcnRVOFo4aDFJb3hK?=
 =?utf-8?B?SDBJbytVNlpSVlh1c0VOZzZsZ2JVOTNQQldES0JBV2k1KzNVdlFlUjVNZFFj?=
 =?utf-8?B?dGRXcUN5NEtMVndlZDZlMUVNRGpVVWZYeXRxV251c3k5dko3K0lPYWZycnFB?=
 =?utf-8?B?R2RZWUZJeVJTaFJ2TGFBSW9mWUJiQWs2V0FUWXFYdVRad0lnd2x4NWpMTUlW?=
 =?utf-8?B?cTM2NDBJcDBkME9qWVM0am01RjB3aW50MkZEQ2F4NVdBaHZPVTQrd0IzeFRH?=
 =?utf-8?B?WWFVWkg3dSs0cnl0NG5qbVFxT2EwQko5NzZFM1ZRaFg2elkvMzBCTEMwL0pz?=
 =?utf-8?B?YSt5MGd3M0RlMTlhNmowUmgwbnM5b1RPUFB1NWo2UmY2ZTRITUlnREZ1RDh0?=
 =?utf-8?B?MVl2NmUvWS8wdHAweUxmNWszQmN4ODJ2RElIclp3dG8rNVg2UTQ5VTNuR1VT?=
 =?utf-8?B?L2oxREZ1VVFKOVBKcmhDa2FuUmsrSndvTkxNeEc1QXJYaWhESHRWSW85SGhY?=
 =?utf-8?B?aEtyNGI1YU53WTA2Q1EvZE9DWENJOU9CWmJ0WUZ6cmNqL0lNd3VkMExUaUhk?=
 =?utf-8?B?WU94eXhxRTh1TGpydGxJU1VZVnJ2UDNEaUQ3ZnZIZEl3V052ZUE2NkxpYm9X?=
 =?utf-8?B?TVdPcU1FZW11d2EvZUZBc2Q4d1JXSi8ycERxa2pER3lmMElHTTQ1VVJzTHdQ?=
 =?utf-8?B?alg1MjB0ajNtV1c2UkpjQVdxTDdDeGR5WFRaOE43M1Rxc3RjNVIwd0NWUVlW?=
 =?utf-8?B?MDdCT3FwOFNNUmpQWTVZZlVvYlN3ZUZ6WnJEMWNIZ29UQzl2SVlMWUlnWTFa?=
 =?utf-8?B?eUNkb3VrWnEyUTRWRDBhUDBEV2g5TWdHN2NQd1RvdlQrR3FGeGRCQUdlR1N4?=
 =?utf-8?B?UmNyRUdZbzBYMWFPQTFyc0svL3lIQkgvN01RWGoxVjNIRW4wcDFSNUpoZTZr?=
 =?utf-8?B?K1BqWGhydjQrUHdNMi9wTU05WXBrNFFFeldIYWlydElGVDA0VzlQdHRaa05X?=
 =?utf-8?B?c1liUXdxNmlxRFpsNkk0cGJJRkJzVEZONWVnYWh0cU5GOFF5ekd6Q1pzeWtJ?=
 =?utf-8?B?TzhnUkpvUjh2OWFLUmVIczJCMWlKYmxYTmRUQnJpUjM3d2pVeExwcmdYMEVO?=
 =?utf-8?B?RDQ4K1M5empPKzFEd3hqUWczckxrZmljMURsUGE1Rkd5emVLRjYxRHlEMU5k?=
 =?utf-8?B?NktyV1ZnUVlUZDlUYU5vVG1LN3lqY1JxWVRpL0pvMXJmS1VzQ21LVmFaakRI?=
 =?utf-8?B?bWlyWTIvVGU0cXppazJ5cWFTY2RtM1FMekNzdkxhM1h6TE5FSlU0eElQaWUy?=
 =?utf-8?B?cWVCYVh4QmN1dzRWbFhWVHZwSWZHTDBxaWorendJUWx0Z3A5aUE5SmYxbEYv?=
 =?utf-8?B?TmRISzBQcUpUTGlkSkYwU2hEN1Fuak1HRUxJS01HUk9rMlBQL0U2OHdvc1pn?=
 =?utf-8?B?cml0ajBMUGIwMXlCR2lYT0QwYWRHNTNCL0EzMU4wemNJNEpXMmdDY3lvM0xy?=
 =?utf-8?B?TEJOMWxrUlI4ZVlNUDJENllZVkk1RFcrOUZzcEEvc0dPN0xGQVJQM0VBTzdZ?=
 =?utf-8?B?SUxZL0dLNTFyVTkvVzBMWVQ2Nk9WMlpWSHl3blB5aXIxSjFkWG9jTVB6STlp?=
 =?utf-8?B?LzB3dTdsTXM4SnppQjVjK3h2MWMxVEVzeDJCR000dUNudjVtNTJ0eDhoUUti?=
 =?utf-8?B?cytxazZrbXB3OGtMQTRpNHZXeTVQVDhhemNra2tCM2JCQ1BSS1hXeTNaRlV1?=
 =?utf-8?B?Uk5ValByT09TZklRM2NNdmxIUTk1TS9DYzUzVHhkaUFIcEFUVDNOQkwwSjMv?=
 =?utf-8?B?ZEtyczhmYzV0d3RLMVFRaEh1RGNzbHFqUk0rcXVUVE5WM3hvcVlqUGEzdmo3?=
 =?utf-8?Q?UL3T6um6AgFO3gco=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 776906dd-e015-4ec5-4ec7-08df5696ba1c
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:22:27.8748 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: atlGahXy61pryLjj97SUkdnHuUwCaAbojyCsCfjvy0AksEwCdIEznnaClfRsqLgzCfda6tHicqf8DrSeObXek4lFb2RvkN1TQMZvXcDvkjs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5418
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.26 22:12, Mikhail Kshevetskiy wrote:
> TI AM62Ax errata i2351, entitled "OSPI: Direct Access Controller (DAC)
> does not support Continuous Read mode with NAND Flash", explains that
> the CS can be deasserted almost at any time during a transfer (basically
> there is an interconnect arbitration every 1023 byte). This is an
> expected internal behaviour of the controller, but this leads to
> spurious CS deasserts. These are totally forbidden during SPI NAND
> continuous read transfers, because they indicate an end of transfer and
> the continuous read is then stopped on the flash side.
> 
> This patch will disable continuous read transfers for all cadence-qspi
> controllers for safety reasons.
> 
> Based on linux commit 3716c71d1c7783c6d731092403eb9f44c2a3a995
> ("spi: cadence-qspi: Prevent SPI NAND continuous reads")
> 
> Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>

Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>

> ---
>  drivers/spi/cadence_qspi.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
> index c3be4b1edb2..02e67ccf73c 100644
> --- a/drivers/spi/cadence_qspi.c
> +++ b/drivers/spi/cadence_qspi.c
> @@ -471,6 +471,14 @@ static const struct spi_controller_mem_ops cadence_spi_mem_ops = {
>  
>  static const struct spi_controller_mem_caps cadence_spi_mem_caps = {
>  	.dtr = true,
> +	/*
> +	 * Some cadence quadspi controller is capable of deasserting
> +	 * the CS automatically whenever a too long period of time
> +	 * without any data to transfer elapses.
> +	 *
> +	 * Thus, set 'no_cs_assertion' to true for safety.
> +	 */
> +	.no_cs_assertion = true,
>  };
>  
>  static const struct dm_spi_ops cadence_spi_ops = {

