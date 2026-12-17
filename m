Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D6B606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d5KkOHtw;
	dkim=pass (1024-bit key, unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=dvYR3PH4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F85F41115;
	Thu, 17 Dec 2026 13:32:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xaQdbIzBdZsS; Thu, 17 Dec 2026 13:32:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D69E40FCC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514373;
	b=fos6/qY2WRv8o5kwuIhYjfT/AUuBqK+1jMC4Q+wSlgaPIuAmUDiIz+xdeQM20FfAnOU8
	 JRtWTMRo+KKzLqMYS0VH2CwwbQAR0uEP7+LY2k9wd4i0Gb7BlPAtG3MQT+9DW1kojuc/m
	 QGylxZFfV+i8p6/9qth2ccyEa9sY7Ah1v/Hrl8WpFMyMhl3SX1HQlUPH32BlNPvsNZULO
	 B0timuevNwFMokZcwvbnTN+Ye2+EMQ5IthGkLNtd8TvfkfcsJpSkm+IZrA2GS/1a2cHtD
	 Ln8kYT/rbecr1rc2KXZ303N9A7/L5aGzqQRk2Q/kW1Ldbg4pCBTYkxbSsPfiNkdimDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=utDrVV8YKHOgXakrixjwF80PCmUL/8DMNM9F/qieZiw=;
	b=eeUDlQuXBhDXvHpbFVsNGWBE+xD4UznVrE3t1lu/bv099t9HlLNn+5oRIOaDH2OdvpkX
	 hpdPgXoPclv+IDvypuvTpI2F0ShPizoUaz4CDezhSZOoGViPNQhaLDh00vP1FJoubShAp
	 NXU+OJPUHgph0FEs+ky0uhVs9VsOGKDdWEr2m3MkNWkPgxT9x7Dzg1Cmj51PSyCOq8RB/
	 cQKCiO1MuNF8Bx4AbGaVCLx/lkMQ33qurT/qdF4/s6r0ksHJVlvQoBg0svy7F86W4lb/M
	 +VhpwZEnz7CMMeN2dgLUJmzXbqV37Ba0kEvqZGMrcIoe7E/wSmmNiADPOlYQEPHeQtw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514373;
	bh=utDrVV8YKHOgXakrixjwF80PCmUL/8DMNM9F/qieZiw=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d5KkOHtwJXsL1sTl2vfZejAPLIIR6wF5VH8g7ntiJkJ/ocPbazwbgWVOm0Zbk1O7p
	 6H/A5pBYkZY2X88brQMUMUpWx+L56Z7faVIz8Y/vVnvy715gUVV5syKdLZ/iuxfGf4
	 5Q7AD6vuG2RVgR10UOep4FBl5mxuiq4EI/rhgsp1GUFQk8saSN+rbq9nzgTfn8MdB+
	 V6yl3ZmrqMvyZNUP7BUDBi0plR/fKizyy/OpUpZH+6VPkcyxEAuUPnhgncfu0PHfz4
	 xjTIeRPIAuSigo3AmNHStMB3yNWs+Lde6/ZW720nk8Ad1NRp4CLQv/3v34H9nNrQ/u
	 kdHGizy/ldFJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D69E40FCC;
	Thu, 17 Dec 2026 13:32:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 552F575E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3B7A4820C2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jiv_2O3dNK-j for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:14:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3B96582064
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com
 header.b=dvYR3PH4
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3B96582064
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=utDrVV8YKHOgXakrixjwF80PCmUL/8DMNM9F/qieZiw=;
 b=dvYR3PH4hKz48Ya4NCwG1SgzMN4hpzvjNp+cmFplitPnEO1dAMngLkxsYgM1n51G+qj/n0nYGEs6i7Ytxt3kV6wcugIRLppXRGIG+vl5MOu7AQtQYCFBayURJWZEaBwrfxSnOGiIUQ68PlY+VNBagVm39kWIRg40eHIc8EKtPP0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by DB9PR10MB7147.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 17 Dec 2026 08:14:40 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:14:40 +0000
Message-ID: <b2cae47f-2542-4a68-9614-136e5e53d0ef@kontron.com>
Date: Thu, 17 Dec 2026 09:14:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 9/9] mtd: spinand: switch flash to SSDR mode just
 before OS start
To: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Stefano Babic
 <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goat?=
 =?UTF-8?Q?er?= <clg@kaod.org>, Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Mark Brown <broonie@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Raymond Mao <raymond.mao@riscstar.com>, Alexander Koch <akoch@initse.com>,
 Yuho Choi <oss.patchbox@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Cole Munz <Munzzyy1@proton.me>,
 u-boot@lists.u-boot-project.org
References: <20261216234742.3987624-1-mikhail.kshevetskiy@iopsys.eu>
 <20261216234742.3987624-10-mikhail.kshevetskiy@iopsys.eu>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <20261216234742.3987624-10-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM9P195CA0004.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:21f::9) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|DB9PR10MB7147:EE_
X-MS-PublicTrafficType: Email
client-request-id: c89e8be5-6d0f-4d9b-aeeb-b1ba2e88618a
request-id: 7a2282ba-63d0-4577-91e2-08df5c15cc22
X-MS-Office365-Filtering-Correlation-Id: 7a2282ba-63d0-4577-91e2-08df5c15cc22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|7416014|1800799024|376014|18002099003|22082099003|921020|261022105027099003|10067099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261022075727099003|261021121427099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: AXln7VKYJUpG399d31Wq285fu/bfEF/Ols/uZ4ewyc5SWJk3ondEOiSJOjdDAlXMNu8dBVNnZGCaP+2p1WHIXJjML0pXaO+l2WoER8bGP3DZEudyBVgoBTltEX1HHbnYyJbculcDqD3AmyuvEymc3pwJFXe+yrHZmNk+1CDxf7WnKwKoVCLa9IqG4fS1cPya4pbztu8bQE79teTGwYbmHXMeuYTR4jm003vAMg7JxvbICmWKNynyBtNtMcuoFUJeRpzW2iSBMQoXONGwelg1zWwhyk2RI4lU3UDx9SmjD7Ea4sws3vx/bMvoio69GVDN4Q7aGUC7w6QssncBtagnM3NupxwYBs21XbdOTQF7Ouu07sWGFsI5UApqpvzXl/8IdmRVgaqRCrp+F0M1KQCIy8nwJBAnPtTJHXxCQYQXMwboPFohMVpxGRbHsA0EZP1QqZh7ZlHKZO6WzoxUrvdu283H9NpA4xPY7hAg7pjhaG09ksOskDOvwNVUBMq0H4na61CqJ0UeAAtGj5NMd1znN9v+yO79L9WIHmB/VmopRcbBYCapQYW2UyGWwOdoMIU0v++BwXP7RkepKBCxZtonL1P1pKjOmRJxd4yJAulWkhWWKNuftUCp95VhD/pM8yQo95Q98FTfS6zGtnfltsGriZH2Y01kdSEwkOQl2RVSMgTbnm4ulHyQZgdR4PlU+CKPxJpYVQUNAZFDRO90qYtcLA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(18002099003)(22082099003)(921020)(261022105027099003)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ckx5NktjUGo4NnFwT0dXWGZ2YXUwdGw5dnZTZm04VEdoK3UyaW8rT0VNL0R5?=
 =?utf-8?B?VWJJV1NxQWM2KzVmWDMrNlFzMms1cWg3Q1ZkY1JpM1IxQStINjA1M1hWenAv?=
 =?utf-8?B?TGQxRmxZVXRVaEtLcTJwYjZNQ3drNkU1OUJzeGJmVDIrMWd6a3JFUmhQaEdD?=
 =?utf-8?B?NW05MTV4MlhmSkhIU2dXZjNzQ2xhUlhCY1JOamo5cmFaVk9wWWxPNzl3VTNo?=
 =?utf-8?B?TS80bGJrODRITlFJTHo4V3BlWVlXVmRGTmtXUm5VaXYybkhFU2RSSExNNWhF?=
 =?utf-8?B?SVZsY3RsNzRZaG16ZWNvay8vZlpLV1NOY2docHFTV0M0OHZhS3dtUmp5UkFP?=
 =?utf-8?B?YWtJY0Njb0lTdktCeGY4clQ2enRnT1BPVXVTQ3Bpbnorc2tuY256WFZ0ODFy?=
 =?utf-8?B?TWhIRU1GMVJGdTY5dXNYc0VGb3dkOEdYZkJscFpzdUJuNDVDRmNVUnFCTjNZ?=
 =?utf-8?B?Q2Fpbit4dm5kWTlacXVBVS9VVTVtenBDc0F2QXdWejZTbGdDeG1JVmxOb3NV?=
 =?utf-8?B?NSs3TUJXK0VKYXdac0dCeVNPTHpjZlN4Nk5yRGUwNGtHbndQNzFOa2M3YmJ2?=
 =?utf-8?B?T0NValVTV0gvRlVJWVg0ZWloMldzbFVhQVZBRHZOTzVRaDF0cEVwNXlkM0ph?=
 =?utf-8?B?U1hMM0NBak1Na3g5Q01saGt0UXFrczlKbW1VL3htd1doWWU3TnpPL005RWdt?=
 =?utf-8?B?OGJ6TDFibWpRUE9QNlA3WlJoVU9hMWdZUnZJaEQrZlp4Q3RSSzFyNTFIUVla?=
 =?utf-8?B?akJldGcrWmFPZ25Cc1hEUzMvU0FMM3hJU3pMZUVPeXFnakF0QUdpcGtMVHpD?=
 =?utf-8?B?UWhINWk1RmRnb1RBbWMrQkY2WFhUY1VsNUhBM2ZSMElSMkdCLzhYSWhCRWdw?=
 =?utf-8?B?MlhyTlVlRGpPSGN3MGQ5cVloWmVQbkxGRGJsM0hSRlN0VmtERE1aWlBzUGFL?=
 =?utf-8?B?TC9qSWhxYmdnaW5lc0xXWXhKSzJpMWNuMHJFR2FYclczTFhjM1lmNGkvRHBt?=
 =?utf-8?B?MjB0Q2VLUU9EU2gxVzVVeGJIM0VkSHlPc0hEYTBweFBSKzJzajMzUnRsUmVH?=
 =?utf-8?B?ejdlalR2MVBCOU55V1NES3ZabXN5MThpWnE3S0pYZFBTRUY0UU42cHFMTXZo?=
 =?utf-8?B?aHpQckl2WVFJeHF3RlJTdW5zZCt3YnUvVlZMWjIrUjQ3c0JPVWdhNXRabkRm?=
 =?utf-8?B?T2VMdEJMTVJiNUE4empDNXJKV0lJb0ROTkZLeG1Hd3lENmpubXhRSlEvdits?=
 =?utf-8?B?eUxocmd5MXZ0bEVBZjFGVWlVbjVvZ2x1WmlOY1BKcktBTVBYYzdPbWRjTFg5?=
 =?utf-8?B?QjVkY2hCd01UK0lZTm9KVTYxR1VUbDZEbTR1Y3krenZERmZIRnhuR2hvQXVu?=
 =?utf-8?B?SkJtK3kwYnk5QnBiY3lJc3Rkd2Jpd2hCdnYySVcyK3VieFZXZlZmQTV0ZW1W?=
 =?utf-8?B?UUZOZ0kxbmtuSkVHVGdnRng3ZzFwclRkYlBJbzlja3RXa1BJVzZxcUxQNGZ3?=
 =?utf-8?B?RFM2SVFYNUhHVzNrMWJ0Uk1NWGswTngzeUNpVkFjSEh1Q3VMZVJJTENpeHVn?=
 =?utf-8?B?Y1h0eDE1QjJBNVZTSERRUUI5UDl0ZjNZR3oydzlOWVdWczFKM1BubzhMblc2?=
 =?utf-8?B?aC94WXZzTHgxdWF0U3hXL0RJTmdINmdZc0lySGNWYlVSTUxtczY3ZWl4bFNl?=
 =?utf-8?B?NVdEZzNhOTFXN0N0cjRXdkhuOUVwdC95aEtFNVdmaTgvOVVWVlBOQ0lPd09T?=
 =?utf-8?B?NUh4aHZYRlpOcVZmRDZJZkxCd2VLajJwSzFsNGNPRmlXYnU3TjYvYTYzRnRk?=
 =?utf-8?B?ajVvQXJjTjBNdkFIM1ArOXp4THZJNGUvZEtKQWhMbEJoQWN6NnN2UWlWZDBI?=
 =?utf-8?B?K0k2NXlwell5L1F0RWEyd2pBZEZ3RXZnWnpwTGV2N0xJL09uSFUwcDUwNk01?=
 =?utf-8?B?WTZneXo1VXlMV2RIcE9lVldlSndLTDhGMTlIM201TkxWUndkbCtUdTV4Ky9P?=
 =?utf-8?B?d2RBRitMVWhtTEM2bTBUUXpJd0R2dU5GY015MVUwUlFMTnhEeWxZOWljTEZD?=
 =?utf-8?B?Q3duSy8yRFpqS3I2enovVDFhNXN4VldwVU9JMm1nVU54VTBYTldEM01hYjFx?=
 =?utf-8?B?bCs0OUU2c2preGRFWGpzdStyMnpORUdFVWc5Z0tnTEVuSWZJVGcxQ3NvemRw?=
 =?utf-8?B?SGtLMXhaa2ZzOVBFTUN6UVZTRzJ6cEU1S2hIbWw0dkF3N292Um42ajRiNjZV?=
 =?utf-8?B?M2UzdDcyQllHQXdrZC9ic21UWkJlZ2VyU2ZVUFo5aXpTbmprTHJsaURzam1l?=
 =?utf-8?B?dktsSDh3a3FkVmFDbTA3UVZjNGp4QVZTUXVDTkhPcVlLeFYzeXFiRnlmNmhn?=
 =?utf-8?Q?epjWEP9zSyutYdmw=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a2282ba-63d0-4577-91e2-08df5c15cc22
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:14:40.2426 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cq+K+cYBeT9OetcmhBmmjImn1H2/t6JiY8RASdCHzAj2WiysKgoPjCZp/zCx/vd3cWRKJClIZ8N82XqsOxktjdSjuuhc7IxGaWgWWJ2sMCU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7147
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17.12.26 00:47, Mikhail Kshevetskiy wrote:
> Some flashes (ex: Winbond W35N01JW) may switches to ODTR mode.

                                      ^may switch to

> 
> On initialization, OS spinand driver expects flash devices
> operating in SSDR mode. Thus devices operating in ODTR mode
> will not be detected.
> 
> To fix this issue, the flash must be switched back to SSDR mode
> before OS starts.
> 
> Thanks to Frieder Schrempf for pointing to the issue.
> 
> Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>

Putting this patch directly after patch 7 (swapping patch 8 and 9) would
preserve the bisectability.

One other nit below, otherwise:

Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>

> ---
>  drivers/mtd/nand/spi/core.c | 30 +++++++++++++++++++++++++++++-
>  1 file changed, 29 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
> index cf49edf15e9..54e997e63df 100644
> --- a/drivers/mtd/nand/spi/core.c
> +++ b/drivers/mtd/nand/spi/core.c
> @@ -2140,7 +2140,32 @@ module_spi_mem_driver(spinand_drv);
>  MODULE_DESCRIPTION("SPI NAND framework");
>  MODULE_AUTHOR("Peter Pan<peterpandong@micron.com>");
>  MODULE_LICENSE("GPL v2");
> -#endif /* __UBOOT__ */
> +
> +#else
> +
> +static int spinand_remove(struct udevice *dev)
> +{
> +	struct spinand_device *spinand = dev_get_priv(dev);
> +	int ret;
> +
> +	/*
> +	 * spinand OS driver expects flash operating in SSDR mode,
> +	 * so we need return flash to SSDR mode just before OS start.
> +	 */
> +	if (spinand->bus_iface == ODTR) {
> +		ret = spinand->configure_chip(spinand, SSDR);
> +		if (ret) {
> +			dev_err(spinand->slave->dev,
> +				"failed to switch flash to SSDR mode\n");

This could be just dev_err(dev, "failed to ...

> +			return ret;
> +		}
> +
> +		spinand->op_templates = &spinand->ssdr_op_templates;
> +		spinand->bus_iface = SSDR;
> +	}
> +
> +	return 0;
> +}
>  
>  static const struct udevice_id spinand_ids[] = {
>  	{ .compatible = "spi-nand" },
> @@ -2153,6 +2178,9 @@ U_BOOT_DRIVER(spinand) = {
>  	.of_match = spinand_ids,
>  	.priv_auto	= sizeof(struct spinand_device),
>  	.probe = spinand_probe,
> +	.remove = spinand_remove,
>  	.bind = spinand_bind,
>  	.plat_auto = sizeof(struct spinand_plat),
> +	.flags  = DM_FLAG_OS_PREPARE,
>  };
> +#endif /* __UBOOT__ */

