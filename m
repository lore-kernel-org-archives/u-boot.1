Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89910606A325
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b5AfqXa5;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=AMMQVAac
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A06460866;
	Wed,  9 Dec 2026 22:09:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BlfmImnnHw_q; Wed,  9 Dec 2026 22:09:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6403C6083B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854196;
	b=oPzBfyY6bK8m/k4ahyWHXkPNCO2TYkzqp/UyOMTZlR11sqRghTEO6+O+QAzxGkBm+u3T
	 kK1EH/B0wLxLSLLphEj4qOn65jQ2OKSACVRpGdsgP+3NLidZyT9yMy5g71ieHVsdtmfUy
	 W/PjzEpJRhF2PqUSrsh3UAzGGW+fE+8Bopk9BgnukcrME5Vs6vQmOsqBwqU3tJGeXhNrz
	 BNFqXZiOnKgdBBHeEgzJ36uLEcYyhJS00SwrgeyhwlQAPhbTVyf7B0M3YuPsrNe5J/hX0
	 aE8sS/qdT/Pw6yyG4bb82LS0okU82JH2jNoOQUjEB2ji2vU9bqYdTvjvWKlE9visf3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854196;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=ExH4puHbWcuonnJJCrxCsirHP7/90iHIDVHU0M+jHPY=;
	b=LScYFfj1td9SVDwZ7/mSKllPsttKTDp84CPVf1QxHYG5WxVrKLNPjl0EUOf3ILTJxnF7
	 iL1bYVyznHopvcZaRdyHdzMQ+R3jMfMl4XHGeolv21bhqBDFkqb6Ou3aAMotoU252PJJS
	 nXMSzD5K8zaywDcK3vZH9+LdF1As1mJBMvmYlTwTWlARutjHhqQGr6FT5Us09FL+fv2Wa
	 efOQo4wfcz3nWf+4PG2JMrbSmOO1rPoGOe9ROWdLl9Q4tYPYTdt9a6aub41R4oIBt+R0W
	 C/L/7gdBw5W+F2tTKOGzEi7a8KvihOyRkV+n55Z68iqjaa6iJF2M4Exfo1TWPK6xFtA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796854196;
	bh=ExH4puHbWcuonnJJCrxCsirHP7/90iHIDVHU0M+jHPY=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b5AfqXa586I40F52+nzKUbxSdCRat5NQ6vEHHpVsy+UGj9e4tG/KMgx+PFhXp0ZxP
	 O7qsawvgho8N2rhkbT56zfXjVmXUVOzLCP9ZA+6mCeH5BwCj11c7eqHVjrRKSx1mlv
	 gSKAj7L2ewFhEcM9LXyg+OCweSSvIJL/42AABVbM/pkThWAQ/ArNb88MFNBXekOI/u
	 b+/FGvvmlFKZ1dCmkKyQpvaefu+qNt9CEYFhP5kznRJ0SpdfBSFAwyevW+qus/umgV
	 fHfMjLLSVBBBnRWowDLrsj5ipoJ3/nUy6dQtiPh3HhOSDbqqcceFFV9IecmyyViiDb
	 H4U1/LbMtDrtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6403C6083B;
	Wed,  9 Dec 2026 22:09:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 11367317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:04:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0330540C8F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:04:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4cpdZljun-v5 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 21:04:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E95140C8E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=AMMQVAac
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7E95140C8E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ExH4puHbWcuonnJJCrxCsirHP7/90iHIDVHU0M+jHPY=;
 b=AMMQVAacZw5xjMuD8YOPvDyvnQReBjIAps9U/uDSxIaMLfGvfZjUYQKRKTlpyyuDCbX4pY2WU82AwLM6tw+CwnXzwNJgahRtLisqXcgi2+eYPQoshlgBXORMYQBbltT7mFPIOY/l3BUX7J/FYWbH669OVv+gsfr1DxtlbSIA2fuT6MUVL7FmgvKMSBOSRP85IzUmQYjStToOAQODNk2x86AYs0q5E9WNMxGN2nEgMgKBZc4gFCj++q6+h1EJ28eYcedkj5oJ97UpRvmJq2fyYrlwR2gQ3D/AX4FhJoAYowk1v2WkjbMmxFRd+feqYurHoZJDwaB0CrbH4KFCfD9byQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AS8PR08MB7717.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 21:04:10 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:04:10 +0000
Message-ID: <11fc770d-fdfb-4f5c-9dbc-cd47a5abd08f@iopsys.eu>
Date: Thu, 10 Dec 2026 00:03:50 +0300
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/6] spi: spi-mem: add spi-mem caps support
To: Frieder Schrempf <frieder.schrempf@kontron.de>,
 Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>, Vignesh R
 <vigneshr@ti.com>, Takahiro Kuwano <takahiro.kuwano@infineon.com>,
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
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Content-Language: en-US, ru-RU
In-Reply-To: <073ea3b1-d068-4131-acf2-8c20621a96f5@kontron.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4PR01CA0019.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:26e::11) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AS8PR08MB7717:EE_
X-MS-PublicTrafficType: Email
client-request-id: 11c3b55f-1ab9-41e6-ad5d-72d892559959
request-id: f696112d-6925-400f-978e-08df5637f838
X-MS-Office365-Filtering-Correlation-Id: f696112d-6925-400f-978e-08df5637f838
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|921020|261009223027099003|261026121527099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: NeqBwEimw77OLIfaOnwkABZbuqdgdxmqHA11TnKcXCFRaK/qZgdgLQo/b4QUhIjX+U3EbNnxFQ0Hg4Ay7e25MPBKBHMRnazgcAN2m9w3mie7k0cxQuHMVs5JVssbV+uFXru2LfEHhQhpc575MiBEwsOUfzM0d7BjGy0sYifGfB1HX96B9RtsMpqGHUBNpDnJJoAJoHVFpcogQP7BKhlSLNF+oxsyScSffS1qovixtO7g11ssI5VWgy8L5vUS7HQdy2RnUdDxgEBO62BuComfOQL4ZOsESA+uTh6ZmZZ+GyknB1/axREatUZyPBDmobXMgJDtu0BZLHzVhs6c6ilMTuyt8ueeVqaNYosS0JaqZZFN75So486oOWYhwzcyNMDj3ccZA9cfk7qAGfyQtbLHePeXzFwzp653/NUKZJMrsQtDfs8L28tsqox5xc3QgHzQ7fXPWcT15cT5qoGWDo0Oe1Ztuy2aIsJTSjKL5JTX+0D3ktV53Bx3Nqc8ApuBwXl0JgH9DoD2FK8jOD/g4ma+dSf7cah1yi6xlWkbThpdvRXZd7/lLG20bn+rsRbHKQu2KbZ3uVtAf9cb24Vn64Ws+FI4UYNkbDpfyyJLzzfqau/u1bn9FOEZi9h3wdevW87uBsGSAu2b9q90DxXbeW2Ene6YP80XCNH8PzHcTRXjOZ22TchgKpxjQkps/4TRvdf/k+8b5TZbMcOOGxwOoSwixA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(921020)(261009223027099003)(261026121527099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkdHWDRUWWFtNUFUcXc4bmg5SGNJemlHQ0g1Zk9CaHlyeElmbFpHanA0a1ND?=
 =?utf-8?B?dk1SRkFDTk9YeVRnQUdoM01jTnhacmg1bm9xdVZNQUF2NFpSaDI5L3F1L2xq?=
 =?utf-8?B?cDRTeHV0dlVRa1pZRk1OVnllVWJvWEJRVnlsVTNOaTdnOVpHUGI4ZCsycWFW?=
 =?utf-8?B?bWM2czVRaWR3TW1ENlNZRkN6M3JNdU9DWUhKcm9YSFZEUGQ0d1dIaDdhR005?=
 =?utf-8?B?MmZTbmdVRVNEQ2hydnJEOXlCUXlDTlFRMnhHV0srcFdic2wwYVdQNGViSVlH?=
 =?utf-8?B?N3hjWVN0R1N5eEtaN0ZsUCtwOUNLU0M3NU1idDRlaUlFMnpVZzlSRGd5NVF4?=
 =?utf-8?B?ak1TODRiZlgwczhPenhUcGZDTG55MVlUeXZXRk00L1c2djI5TkFwK3FNbng3?=
 =?utf-8?B?OFRZSWtCckhJc1V0Q2RPWmJFWmk2NG1DYVNPbjQ4bldRb09hNlozQ1hxekVX?=
 =?utf-8?B?amhaNUFESEk5SzZLSHZLS21MVmRxMUNEUlo5dE1UZlQwejV1V2lSZkxzb3hw?=
 =?utf-8?B?MXFTNEtjY0l6RXRSOURFa3laMmR1ZDZpMDYwS1JVSFZkWXNzTURLbHVhUkd4?=
 =?utf-8?B?TXdDMTRpMzNuK0MyeE9kcDlzMGpXekVzZC9nTHJKOFUvUk5yQjZ3UEtReU02?=
 =?utf-8?B?QTFYci9GdUgyRzhJOW5NcHF5bWROYTUwcHlVNUM4UmNhYkM0Y21UNy9RSXdn?=
 =?utf-8?B?S2pLSXVOL010OWNjeUpUR09DUjQ1U0drVVdaejBQMFdOSWNkZ0RwZ1g4K01q?=
 =?utf-8?B?SnhIejJvTU1uVTNOV2EvSnpLYnFZZ2tTYlZDeDhTWXZIUkV4dlNoYVNxeExT?=
 =?utf-8?B?R1A0d2hCdi9tZTRocG01QVpxdFIzMlRyOTdzc2Z3VUNjbHo4Qy9JNVVxd2NL?=
 =?utf-8?B?SEhEQXZxNFIrME9iNTRMVW8xbVBtVGNTUlVUOU1zRytoaTJtekFIMWFCUVRD?=
 =?utf-8?B?ajZUbm8vVGMzVDdadTNUVGhhY0E1YlNDcUljdlJwN2Y0QXJDWGdsK29hbTUx?=
 =?utf-8?B?am5YNS9tcWk1YzRKaUZOdzl4Z2xlWU9mK1c5WURMS2VoaFVRN2x1T1RCbUtH?=
 =?utf-8?B?ME1jVkZMUnRMQkhQM0daaDJ3S0hlME1pdjVMcVlyNktKOWtuVW0rUm02TjVU?=
 =?utf-8?B?K2V1NlI1b0dnNUJjTkJkNCtyWDJKZEJrQ2QxNHo1SHVkK3RFS2gxZHRYaFI3?=
 =?utf-8?B?bWF6QUYybU16QlF6bGtNdkZtdGRsVVc0QllXRDNpWS9ndFZKS3JpUk9iQ0kr?=
 =?utf-8?B?dzJrUzQxYWNBTU4ySzJ5UnFLREwyNVo0NkVrWlNUNHJuQnY0WEwvU1RkelFZ?=
 =?utf-8?B?dVBhTmJFUlVJcmg4T1Y3QzRrL0FaemY2clU0TU84V3ZmMTlHUHNMdVFZUjdk?=
 =?utf-8?B?WncwOGYzSmxTN2RKbnJYWTZhek83KzhVMVBtdTdiM3YzVGlqVHJtRm5vR3JG?=
 =?utf-8?B?bVFGM21rSm5tbXYramwrQTAyZDVIWW9TT3VEUW9TUG1YWXdrV3B5ZHljSWJ3?=
 =?utf-8?B?WjZaUHNkeHZUdVRjanRGQ2J0ZjJXQ2hGRnRJWFFmUm5tMXl0bW0zcy9hclZW?=
 =?utf-8?B?SjBVS0cwalcvaWUxT0paaXhPL3pZWUdOOUErMWVuNXdXUjB0cGFKM2txZnNU?=
 =?utf-8?B?Yy9mTVppZ3RQU1RzVlNxT0p3NFpWeHNkSXlMeTdVN1p2T1NESktuQThEVi9H?=
 =?utf-8?B?SUtMVFhHRWRlR1o4Tm1UcE9QZ0ZWZ09waUUwb3lIekFHTnliejFvRVRVZ1pw?=
 =?utf-8?B?ZU9pRkNWbUVjS2wrWUp2THF1Z3NUc3h1WUdqSEhOaThZMElIWXZ2enlrSk1h?=
 =?utf-8?B?c3VLTHhRS1pZRXUyWUFuSVR0SU1jL0Y2dE1Jc2hWVHdBMFhOTGQ5elhSNlpE?=
 =?utf-8?B?MFBkak91a3laUzhGSUczckRrYmZHUGVReThleHpqamxlMDl3NmhZajR4M1Zt?=
 =?utf-8?B?NVU3cUZnTk5hU2p2Z2Z5V09pUXkyaWsyTDlkMk9Fd21mQ2tISzM5RXJjV252?=
 =?utf-8?B?SEJUU1dqMnprSHg2OXJCVERUQklKeElZUWUxQ05iR1RpWllzL1R2V3MyN0Rj?=
 =?utf-8?B?clFzU1JtOWlWZUMrY3ArbkYxRzhSc1NpcXZaTHc4OVY2eWxlODl3Z2hHTlNV?=
 =?utf-8?B?T0cra2pjNDRGRy9nOFl5VklOSGpMOFRsYSt0MGV0a2VJYkpvc3g0RnhIWlh1?=
 =?utf-8?B?S0wxQTJTeEJTS3Rqd0c0MVlVUkpDUytIQXBKUGZhR291MFdxMnRma1hnSzJQ?=
 =?utf-8?B?M1JGRzV1d2FickdFVStCZEJTSm5GWkZuYzBBWU04RSt1bVBaVGxoVTZWRlVM?=
 =?utf-8?B?aEk3SWpJVVp1cTNDaU1aeHVETzFVaHd4VkFQLzdmdjBSdTBQbG9yRDJ1YmhJ?=
 =?utf-8?Q?x5eGR4Jz3tmmXniY=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: f696112d-6925-400f-978e-08df5637f838
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:04:10.2040 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pAwoW4Oe3Fzp/g2FQPMbjUDxMlhzgylPY9hAMtmbuheIkn/TvrtWlvA//bTmx4wFZjNBL7nuYEd3uDWI7HCy4RVdgviTRn85EBLn6q+sQgk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB7717
X-Mailman-Approved-At: Wed, 09 Dec 2026 22:09:54 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/26/26 10:53, Frieder Schrempf wrote:
>> diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
>> index bb8e7004a34..c3be4b1edb2 100644
>> --- a/drivers/spi/cadence_qspi.c
>> +++ b/drivers/spi/cadence_qspi.c
>> @@ -400,10 +400,7 @@ static bool cadence_spi_mem_supports_op(struct spi_slave *slave,
>>  	if (!(all_true || all_false))
>>  		return false;
>>  
>> -	if (all_true)
>> -		return spi_mem_dtr_supports_op(slave, op);
>> -	else
>> -		return spi_mem_default_supports_op(slave, op);
>> +	return spi_mem_default_supports_op(slave, op);
>>  }
>>  
>>  static int cadence_spi_of_to_plat(struct udevice *bus)
>> @@ -472,10 +469,15 @@ static const struct spi_controller_mem_ops cadence_spi_mem_ops = {
>>  	.supports_op = cadence_spi_mem_supports_op,
>>  };
>>  
>> +static const struct spi_controller_mem_caps cadence_spi_mem_caps = {
>> +	.dtr = true,
>> +};
> If we enable DTR support here and a chip with octal DTR support is used
> in U-Boot, will the chip still work in Linux? It looks like with the
> changes in patch 5 U-Boot will leave the chip in octal DTR mode and
> Linux will try to probe it in SDR. Do we need to switch it back to SDR?
As I can see linux and u-boot drivers turn on (or turn off) dtr support
before each operations.
Thus no problem should be observed. 

Also this patch does not change behavior of  cadence_qspi driver, so it
should work the same way as before.
