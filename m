Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5C0606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pJYKGZA9;
	dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=NCzEQCiI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2B31B81010;
	Thu, 17 Dec 2026 13:32:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yjUWd9rNUiI5; Thu, 17 Dec 2026 13:32:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 75C8282246
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514375;
	b=NEDXg2x4UmN71CmyoTy0WtBYnfTIha0CVhUHeKCmb2dobdmBx4mqZEwoa9G/cI9rSY5b
	 +qGbZRcJhBQgvTWKF5D/n3Hflih278oyT18L9DUGPouro6z9B49SZq9SWssd+U3u1IHKO
	 VnkZJOSVud1MAXCNb59gFc/AvYw7kwzxcZk1PU5yXhN1oAoy1/GtCt9/DNwkWe02UYRuh
	 kSE2aVHVLSXX9HDAfFswQ+ywLTnzDlK8YhAWgEHZ5C1qJAQdcuydw+vO2h429TJ6IiNWk
	 QRSdxlS8404NBtIVkoST/me9TAPAehU9Fqm/icO5r34rs6nUbx7NuzIYodoxKW8AGHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514375;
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
	bh=LZSiSVmQTO4puij6t0A4fgkncb69NVLhN6+q+9FvSvM=;
	b=nNLT8+YgFjEc2YzMWUkWDsUrMNvWs48GQayS5VmDdq4oFBi+HxBOVOguUNu61zU8qbuc
	 Yv/c7n/2jqoZCCh+oDcObGudyWyJBySCv4H+91LUQTHfvMUBxRkEsVLH7x5C7PQjnfZcN
	 K7oZX+zQs07nuYGZXCEvMp/WFpeAQkeOLyZ4uMw5b/op76QEISkcwqSJ5Xw/V8QdMQCFN
	 yxWhTK38AiV8YOdvNVjOFYMkXV05DGY3StbOo7OQywY0W5FXujZYRhQaEREuyJPqhxEhM
	 hbTp458N1n/l8mTz7TLVu62ScA/wCX2t2SX8Jgx2j2Po979UUuvHvemb6KrV3oeAKPw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kontron.com;
	dkim=pass header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=NCzEQCiI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514375;
	bh=LZSiSVmQTO4puij6t0A4fgkncb69NVLhN6+q+9FvSvM=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pJYKGZA9nkRSKDbNjw8iMG28r6sNU6WQD2SQPQTVr55CblvPYJPnGpZVc/IQszRm5
	 mOCDCjmhnex3hvjt9rody6WAhPjrS7/ZXNbSVeiqrmJy1+ix6OPmhognllxbEx/PTE
	 NUQHqdieFrcPGJAm37eWVXtxTCG0c76AKJhrLlzMdj16XWpMilpdZMOY/f7x/nils9
	 YqxO75mPBzB4Yz4xH7rsTK39FnsF4dLvqklRD2a/DEN4R9WP8Uh5b3edmZhyztIHtp
	 GaTf4cRf3an0wtYovU5JAsEIOsTB1U2GyrayTgqMSaIrBsmYRtJILUIrtOPRPAF7Iq
	 tZejch47Wxb5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75C8282246;
	Thu, 17 Dec 2026 13:32:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 79F54E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:16:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6B9FB820C2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:16:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K8dYc3h5SpE5 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:16:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B761F82064
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com
 header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-mysnt-onmicrosoft-com header.b=NCzEQCiI
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B761F82064
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LZSiSVmQTO4puij6t0A4fgkncb69NVLhN6+q+9FvSvM=;
 b=NCzEQCiIeGMWzak8Fr7w8RkD4AvzIswjx8Si00BWc4dxYr47pWjeSJg2CZF/V29Re/ppvO7kdHgyfBpjimF6uZKMF6kZN7My9Yq5Sut9ggP1ZO64FuBWaT0V3Zn9W0GE/tu7jrJZt+hU3z+vXvu/gVOfYysGf9b2jvXUtfI1CR0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by GVXPR10MB8958.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 17 Dec 2026 08:16:02 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:16:01 +0000
Message-ID: <2bf55488-0e7b-4b41-8164-de73f7f9997c@kontron.com>
Date: Thu, 17 Dec 2026 09:15:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/9] spi: spi-mem: add spi-mem caps support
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
 <20261216234742.3987624-2-mikhail.kshevetskiy@iopsys.eu>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <20261216234742.3987624-2-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM9P195CA0009.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:21f::14) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|GVXPR10MB8958:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1c5f2f60-68f5-4852-954d-51fbbee9a3aa
request-id: 86e41cd6-5fa6-4a4f-6993-08df5c15fcdf
X-MS-Office365-Filtering-Correlation-Id: 86e41cd6-5fa6-4a4f-6993-08df5c15fcdf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|376014|23010399003|1800799024|4143699003|11063799006|56012099006|6133799003|921020|22082099003|18002099003|261009220027099003|261021121427099003|261028144727099003|261021123027099003|261022105027099003|261102123227099003|261022075727099003|261009223027099003|261009221227099003|261009223327099003|261026140227099003|261009221727099003|10067099003;
X-Microsoft-Antispam-Message-Info: pI2MdOwwwKoWsM6YuXS6qEFJ4oM4GJwu+U31v5haABqnSlsE9VfPQYnGFooBMs+FBBc3lunE6DdfE2pG1Zh4ruSQ0ZK/qc0JLLY+jdEysre7GJ1QUBuFZS1qrKpsPuZWq41igSln2fGTqcdSYW0b90Pwvs6HzScfJkHen3caxLvDoXKJUwDO091XaejloUsoS67InLj3UtKxbQUsYCTyB42lDn5+1vxXZOeeePcLvXgfNmGaXQXj/8cUjBvXcb9hxVVTMNrQSa1V50p8TS9IgVRwts2ZUuvTfVjI039tWPdmdAOiyhxVIfLUbB7qac1cIbJjIZml6VgDAX5BIELS30PoS5WfzUUrR7fWeoZd/5X4PRjDrABV/cTVBJw0T0SQHzNWH88Jj0QrG9RwTNYolMhGw8wrBllnfoUQWlipJOd8lUDdWub9Fcdw46MWfRLYs9qBFGHaHFFM4MeNKLsWS02qgSB3aVEfjDJcZ2tgueW1qFg3r+jcwFzJuxPV3tOy1gUEeB1eV2ho9kJRG6BFx7hXzGhCNCAZOVAVs62zT1usWIva+kF6ViPYizKeqQ2ua9khBM689YPWe+d0SMJPQ3WFdjltYfiExPCjOAy5W3ODTCKeHqoFRWMkSmJWdT7VJopBhXmU+ikFg7AwjgSJo7iO+XN8qSzSXxAkH77/3JI/Ft9CgB9qv+3Fssys4DXOQjbkR2Lrnve149ex+eKyqA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(56012099006)(6133799003)(921020)(22082099003)(18002099003)(261009220027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(261102123227099003)(261022075727099003)(261009223027099003)(261009221227099003)(261009223327099003)(261026140227099003)(261009221727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UGdmMG5wZEFsTmpqS0ppcXRlQVVRMXFMTEdhdmRjTmRXZFhuTUJLYjNwVTBY?=
 =?utf-8?B?WFQzdzdUeHZ0aXh3VFBBVmlwa0ZiaTBqa1B1NlZDTmxwYkpQNkhabThvbVUw?=
 =?utf-8?B?Z09FVmNiOE1pY2pqWkJMTVlOUmk2VDczVVBnL3kyT0FRMXo5aHZFa1dWaVFZ?=
 =?utf-8?B?SFcySjdWdnB6YnZVYUYyY2ptcDlrMU1KRDFvVWlxT2VYdG5vRllIcU15eTZT?=
 =?utf-8?B?eDJudGVGVTBSS2Ztc09hUUFhcjUwN2VucktxZFdxbjY0TFEyd2VVa09BZ1Fq?=
 =?utf-8?B?NkplcTQ5ais0TEV1OTIwdjBySStVczR4eTl3ejJBMDI0T292ZnR5MmhrdWE0?=
 =?utf-8?B?cEdLRW9GSy9PaktsejJLcjRlb2txVlowVUtDOWZwaDlHZE5SOUhsZ0dURDh4?=
 =?utf-8?B?MmxJS2tKaDJhNjVHeFMyVHhNZm1Ha205VXQrek0wVFhwVXJiK3VVVTdzSFZh?=
 =?utf-8?B?REcvdXZaWm1HaW1oMFhBNHVVRXp6KzRackNBMVdrbVpaVUJWcFRGdVpFU2w3?=
 =?utf-8?B?eHA5S3lnS2N2c1lFaE1nY2hRbXEvQURnZnFQWUVBNFowOUpMMG9aZW9UTzFX?=
 =?utf-8?B?NERCL0VSL3pwSkQ0N05jQWVKTStxd3FUTDJiQWMyM0FzUXUwQWlmQXBaS3JJ?=
 =?utf-8?B?Q2NuWHBIT0VVZlpmbjVCdHZ2Tk5JSDJ4WitqR2gxdW50WVlKOTQ3cGQybDY2?=
 =?utf-8?B?bW5ya1FrRnFmVVVQaHhBK0FRdWFnbDRTYkR2N09iUFhWKzJKWnVJNjd4d2dL?=
 =?utf-8?B?TFR1dXZ4MC93TkhKMkdRQmdvemNnZDRJWEhJTGhNRGMyU0FvUHZaVTZ2Z3FZ?=
 =?utf-8?B?dDdsMUdDL0JkNmJuM09FbFlSTGlRaVRmQ3lhbnJwQVN3M3MwcWlpeHVlNGJ3?=
 =?utf-8?B?K1FCSTRDbUZDSGRBUTRoUFlYY0dqbmErSWdnZVFJSUNvOE5TMXJILy96eWtn?=
 =?utf-8?B?cENNUVFvWW5XL0NyZXpOZTNxTWVkQ3F1OFBQa0I0eE5OenRHaVZWYXhRakpB?=
 =?utf-8?B?QnZoR05YZUcxV0xqSXZTZ01sS0RpSG1NSXVvdmJXaEQ3Rm5PaHNXdUZ0QUxm?=
 =?utf-8?B?UUNRVmxzNzVkQWtPLzIxRnF1bUFtZHF3amVXN2hrdUZGeUNRUlI3RE9JY1hO?=
 =?utf-8?B?S014YmI0UGlaVTlDVGpNZC9wT2k5blRpL3hxV1h4aEJIbjZQTFZMQnA3UEVF?=
 =?utf-8?B?dENaK3U0VjIwQ0VjOWZROERvME1RdzYxb0ZhbXNVcFBPUWlpNDBUZmZBRUNu?=
 =?utf-8?B?aC9OTFlycDhNWjR6NkozZ2dxREtwYUVDZ2RONDJodGlTSnRQSVdNSU5kUEsw?=
 =?utf-8?B?SGpJQjgwU1piTnVLU0NKL0Mzd3RmYU1aeHlQQVQ2NmRzb2V6YlRpR3ZwWGdV?=
 =?utf-8?B?V3VMZWo4ZkNOeHpOWmlKTW1ySFRycENOTDRpd0lpcFRiTTBQakZzY3JMRDF0?=
 =?utf-8?B?cndrVUZwTUJ1bUFhRVNsNnUrSUJDNC8rTERnQytGZDAvampoZWd3VkNUeXdq?=
 =?utf-8?B?b3NncmM0Y2NjQWEyeWVNbVVtSWxaQWlEQmpoRWhCbjdJMkw2QlBtOU5vRk9h?=
 =?utf-8?B?SEpKRHVKZHNkS2ZIV0l3cWVJbHZSa282c09UMnZQcHRuWGpsWWtrOHNNZ2F2?=
 =?utf-8?B?blZ6MXBMYXY0SDRJMVBkTU1jNWs1amJhNlRFR29wL1ZRYmJrUVRndnFmdGRM?=
 =?utf-8?B?RDhMYVowNXlEeDlDUHZsQWh2NFA3dkVyTTkvZnNtQUJkVWk1eFNjMTN2MHpT?=
 =?utf-8?B?NjkrUWlHRlV3ZUZTT0poYmorb3I4WWtDRndTQVlBcWljc1M0NlV4RzRhZUxr?=
 =?utf-8?B?aXZzUDM0S3IvSzRXc0RWUWJpK3ZIZnNZbWk4MmpNUnFNQjhlTERMTktxZ0R5?=
 =?utf-8?B?OEU2OWZNTU1ZN0toNnBoM3RyMHFlUmttRGVvdGNjNUY2Um8vaTI2RnpEUTVK?=
 =?utf-8?B?OVRKMm5seEpYd0huMXNzR3NSbXFsRVNtSGlkSkllc3I2RWxJdWlUQndSZnZv?=
 =?utf-8?B?M2lWK0cxK1VLUTBHNjhIUXAySm5QaXNjb0oyYU1odGJTVzJqU3JLdDVPcUt4?=
 =?utf-8?B?VERHNDVjc0M1WHRDUTI0MEMxSEdZa1VxT0wyeXltMG1abFBrWFJ1R1B5VVhi?=
 =?utf-8?B?Ym1YTUJYM3lhKzB0NDNEUTY0TlFnMFczNkVqZzlRbHdhKzdveWxZUDBNYVV3?=
 =?utf-8?B?SDlxaDV4R2xxUjlXaTFPSXZ3UFZXY2NmT0grYTNqYWdRRkJBRUV3UUxuaVFP?=
 =?utf-8?B?Vk10NERJQjhXYVE1V2lrL2tGUnJNSWU3dDFvRDEyZ1VnMGhDbjJtOVFaMWZG?=
 =?utf-8?B?OTRGS0l5U3JQUjVMSmxhYzVjY2pDRVNBMzhkcFE2WWtBRjB0MkJuNS90SjMv?=
 =?utf-8?Q?ZvndGa9UlcEKMDY4=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86e41cd6-5fa6-4a4f-6993-08df5c15fcdf
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:16:01.7955 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: btJCB6/ilNpxV7hGgC3BBD//DOxpFFgbD/75BmnBDNrqmMR5yNKWOsMMKrxjHkmzVylVafQHs9kx6kn1jue5OPHJ/lBEQLNjl3janbvywyQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8958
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
> This makes code more generic. Also it allows check for DTR support
> and emit DTR operations only if it supported by the spi controller.
> 
> The patch preserves original u-boot behavior introduced in commit
> db58dc5438e ("spi: spi-mem: perform odd len check only while writing

Nit: checkpatch wants 12 characters for the commit SHA reference

> data"). Thus u-boot's behavior of spi_mem_default_supports_op()
> slightly differ from the corresponding linux function.
> 
> Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>

Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>

> ---
>  drivers/spi/cadence_qspi.c | 10 +++---
>  drivers/spi/nxp_xspi.c     | 12 +++++---
>  drivers/spi/spi-mem.c      | 62 +++++++++++++++++++++-----------------
>  include/spi-mem.h          | 19 ++++++++++--
>  include/spi.h              |  1 +
>  5 files changed, 64 insertions(+), 40 deletions(-)
> [...]
