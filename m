Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83145606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 13:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jsYBSog8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5DF9E8620B;
	Thu,  3 Dec 2026 13:19:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PPKHp0YNqwwB; Thu,  3 Dec 2026 13:19:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AB8CA864DD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796303989;
	b=Gnu7MEaBtIt7c/H3YSYUwCX607xizKTPjCDABzMpwlm0kFdXkfhOeKIAj90xafi20Ctt
	 5lu2OoiF/MVhpQ9aZNiNxvoZNd3fNs4dj5CpCxWAYm9gU1jrQVZovzPjiQoAZ6dJgXP06
	 n0/FuA0aJ1mMruMbCMHTym6YOccyHvVxmgfDw66lPydt3QpQ6lh+WNiWwFHyfdW8lwp1X
	 x3fgFdhKcsxtKcXNPy3cKSMmTxe3ivJhx/KVMYRsHRYAD/vL+k7lP0CWK2EYxTm8w77PJ
	 EdEOtNEAOkOydudESpuvniMkjn8dU4aZgDs6xiATM21cK5uZw1VCVp6ljUqTEP0nczQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796303989;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-MC-Rep:
	 Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:
	 Date:Subject:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UreEJmmMRPt5OxZ9YxbfigqjmmGUWujTRbQVKn38Ddg=;
	b=qxRz3mK5D6/jmbtZeMvFodpxLPrz/ModGlkWtKVrrh2Cr7e61z5eOypirlY5ThUENs40
	 jipezTY5Q/tDexrCUDdoinvemZScOZ00POQ2bz79tz56D89jz7DE3K/GaY1wXZ0+7FIiJ
	 nB707CFJK5iw1WUMGxSvIDYmPeLab1dTAieVa3AtwezveMWg57UnrjknHSR0LxwNzvDtQ
	 AxxLZ88IgtxSedsi39b02/5uHrewkgd5fIXblVdPtQL21qXLEr/9ffEtbkASj0snWB2ck
	 SsytXC//CS6aPPdGJ6XWKpHtYR0T1svijx7t/S68oY/O9zqMxbI0moYuM8AMtpImiSQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796303989;
	bh=UreEJmmMRPt5OxZ9YxbfigqjmmGUWujTRbQVKn38Ddg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jsYBSog8DAd3AVcBP9pDsW+z9ehKEgefyE/KBsOnQRylasgClL+cdcfvC1z+BFgCS
	 p+jK0qj/UYbaIV5pmWt/jTtK+fad5lGNFoMnGXGaSphZ79USqpDAn3ULX6d0huQqw3
	 ZBhLiyUYf9ZP6ncRCFBkwTFCK1CstDQSjDCwhZbIx7cClnCqEkEFy+YkI3lWcvt3WD
	 MDPiZaghswfJKN5k0/jkuzbBD4N3/20lyt2tc4pK0u9GyqjxtPU/E0uozfgg0cZRay
	 wvmg7WA/K96lnX8JFauGIRzPbes79aXOL7YdRrjtWxJ+HKZYaUmAcGyxMyPB27J6hV
	 NtZ/hB8PRNkHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB8CA864DD;
	Thu,  3 Dec 2026 13:19:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EA1C33E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 34885409E0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TxAHtvSooIdE for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 08:56:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 37434400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 37434400AD
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:41 +0000 (UTC)
X-MC-Rep: binary re single
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazon11021077.outbound.protection.outlook.com
 [52.101.70.77]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-9-tw81AwH6O9qr91yyBY4EfQ-3; Thu, 3 Dec 2026 08:55:26 +0000
X-MC-Unique: tw81AwH6O9qr91yyBY4EfQ-3
X-Mimecast-MFC-AGG-ID: tw81AwH6O9qr91yyBY4EfQ_1796288125
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by GVXPR01MB11721.eurprd01.prod.exchangelabs.com
 (2603:10a6:150:2c2::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:55:18 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Thu, 3 Dec 2026 08:55:18 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Thu, 03 Dec 2026 09:54:28 +0100
Subject: [PATCH 2/3] usb: ci_udc: factor the endpoint flush out of ep_disable()
Message-Id: <20261203-bst-main-ci-udc-dequeue-flush-v1-2-7b3279b0a4f8@data-modul.com>
References: <20261203-bst-main-ci-udc-dequeue-flush-v1-0-7b3279b0a4f8@data-modul.com>
In-Reply-To: <20261203-bst-main-ci-udc-dequeue-flush-v1-0-7b3279b0a4f8@data-modul.com>
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <bstruempfel@data-modul.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: FR0P281CA0087.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1e::12) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|GVXPR01MB11721:EE_
X-MS-Office365-Filtering-Correlation-Id: a146d8d7-ce64-4199-5f4a-08df511b27cc
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|7416014|23010399003|1800799024|55112099003|261028144727099003|10067099003|56012099006|261026121527099003|261026140227099003|261021123027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|18002099003|22082099003
X-Microsoft-Antispam-Message-Info: 2MlRPZVciMyP+hvxAtuEsv3TZiYUybvlByTYAaJF01YuAZ7qYRmgBKL4jmL1nHeUk5ncFsOdTeRumOlfi+NgIl05uZdTWmVbl0Oe40wicur8rPfZN4ZGr/Thsb33bl1jOyQiNYYQQHktNTbuZTzJRWgNb+Pz/KJRAWrqQJLl7AdaO6kYqMGJq+CIcfIzWehjiSaQloRblPwZWZuVTTcKHkpxrebr99VO9olGIhygSXgcbBI5yqttbQ4YmVL5KF2sEa0p8XM6iR1dM65KgB6HWScb7g77YFpsMbitE7koyVngd3tQifweLgjflkt6XkHGvzAf0ahmLP4aanYrT63YhXKiv1lkEw8sQbVP8afgiNV9k9fN3GuaJeYJKh5pZUVHcVhLq8Q4weeMhRBgfwtppxkSseHCZzLyZlR+gOVCCGTCcg6jRzggeXcuuKaAQaA7Di+Rvnu3/HDKVOCNVSSpiY39CNhhvAHwLkq1m1l9NlMthHdUCAwkGaYVIRzGtPaTd/uBYmYnW0IaFeagtMBMRM6d24ibLHoq5/5uMrarVgygyxbouwRZvaNfCUo6X4Qsrdv/9Azmd7GnqNQ3lskrtbNeRPUwVmrTlPpjKHDjID1UC6hzt5S04MXNMgQnQu/I2O8s7UvXI355ux6FKz/XI97KAuMANza2MaIcLdtNltY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AMBPR01MB12905.eurprd01.prod.exchangelabs.com; PTR:;
 CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(7416014)(23010399003)(1800799024)(55112099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YkRyWUh0NnB4SGtYUnN4R0dKZmpxNWkrajRQeXhsTTdJMnNvWjh2NWQvMm9E?=
 =?utf-8?B?ZDEyaE9HeGM1Q3pZeGs3eTIydEpRTkl5blNuNmZGRGp1amRPWG55VlpLQmVv?=
 =?utf-8?B?NWRmbEpyWEovU1lrWEZ2b2VPNVJLNkR0V05pNzkydkZMVm5ROW5Kc3gwTU05?=
 =?utf-8?B?czF1S2MweHVNcXpObm1DSGZVNjFWOFBFMW9TalpUcmRQejZ6VVdSaWdoV0c3?=
 =?utf-8?B?QkNCQ1B0ZEhXWjRZT3lLWUtHaUxBYncrdGVrSnJqczV1QldQNFN0M2NoRHZ3?=
 =?utf-8?B?UGVCYWhUQmJDMFVzVWRRWVk5eTZZQnQrS0lkSm1JRzYydHZjVEYyQ0MwWnlH?=
 =?utf-8?B?ZDA5YnFncTR1aE8vSlVyOE5tVHh3WnoyQ29RTlcrYkYzNFhiTnl2L1MrR1Nx?=
 =?utf-8?B?QVlhMGhKR2xQaExIWEZrOUNUaTB2ZzhjajlDbkp6Z0ZHeEs2bjBjaXN6dE9v?=
 =?utf-8?B?Zi9OL2lXMTFweGc4bFd0M0NabnVncTlHcittZmpDMzBzMEdMSmEvNzl0UUVl?=
 =?utf-8?B?Umo5Rjl5TytiZlQ0ZEVsVUVqc2xNdXcyUHl5aGU1R21FQTQ4V2hXZ3Y4eDdL?=
 =?utf-8?B?eHhpYndXbjc0a2tKK1ZkZzdFNExTWU52NVMySm9YK1dHb2xuR2V6R1dFWkNC?=
 =?utf-8?B?K1dNL2VibmlLTUlxY1JiUG9Ra0FVczlHMmhvaDJ3YmNycEMyejZWbmkrQkNz?=
 =?utf-8?B?QUdWZmdwcWVNNW9ORVRCZ0dKWXFmMUxHMzh5NHFtWkZ3c0w4cXNUc3kzZnV3?=
 =?utf-8?B?RW9uVkh1L3JLZjJqSG5zS3ZuK2FTRDFBTzlGM0FxTEcyUU12RmxMYjBGQTZl?=
 =?utf-8?B?aEh2Zmd2Y3VpOE1lS0xQc2t0Tmd5SkxIR2U0WjZRaURGV2pUTFB5Wi9ZbmVJ?=
 =?utf-8?B?TkNLUzRZVXZGSjZoZ3hlV0xUTm56NGdwQnNvTDNRdnZsLzhkaGE5ZzNVbVo2?=
 =?utf-8?B?SmZGNEFxL3BJaHJZVGFBZFJ1N1BTbkJDYVhveWVKVGJPbmlYYkc3dXFKUWt4?=
 =?utf-8?B?Q3JDMmJWK3ZReG9Md1IrbE1tNFdjSmREUk5CQTIwT3RvMlhlL2tMQkZmMm9O?=
 =?utf-8?B?V0ZmV3cvcDJIRHA5bEVnOWV5RGttL2taVnczSlcxK1BIR1hzcG5HV2RiZ3lq?=
 =?utf-8?B?NWxpbTZmUjZwQjVNWjIxTXo3b2lhUGdseHVKNTI2QkZrTW9mWnlIa2xnQzMr?=
 =?utf-8?B?NUZERnRONGVhdERPZWlvNEpVNDFRbjV4RnBOZ0ViOGk0U0pqeGtEem1GdGlF?=
 =?utf-8?B?NmxHeWVoakxIMjRpYVNWYnlmOFc1VnVtV1k1M2hpYmdWNkZlYUlXeGRlbXpO?=
 =?utf-8?B?QlcwVnVCRHBHdlZCVCtuK3VDUDYycVlpbVZWeDZWUFk5Tm1GNklvNE5GWEhK?=
 =?utf-8?B?Ri9MWjduRWdZYUExSXhEMHhCZ2NpTllWVVl3aXJSOUZTeUprR2pCdFVkWk0v?=
 =?utf-8?B?K25WK21xbzhkNVdxKzZQUXdGL0xCRU9ReXdxb0d4aHRNSm5XaDViUXlFYWkz?=
 =?utf-8?B?NllHRjdTdEYrR0VYcGdyTnhJdlpQckRpMmhocnRpanRNM3V1cDRmZGM5NUht?=
 =?utf-8?B?UEJnTHJXekFEVCtnT0c2TGQ5d2tXVVRuT0ttcXFBVVVJTU5XWVNFN09TU3RD?=
 =?utf-8?B?NUN4a3Y2UTdMNzZpaWY5S1NBUjdDbEZrdGt5V3NnUWZ6b0dJVlk4UXNIc2FC?=
 =?utf-8?B?UU5FR1RsTm00ZGZBVmJCTmUzc3ZyYVJZeGRvRVEvOTljaDQ2M09jL0lrMGlV?=
 =?utf-8?B?b0szTXhXTjBPSFk5dmxuSkhXclpIc2ZwR0hBN2pPS1NtR21HTk5JbzQwNTFo?=
 =?utf-8?B?WWEvU1dOcndKMitnQTF3ZEludTFNOUtSYWp1TDJVRWliWFBvQyt4M1R3aWZx?=
 =?utf-8?B?NzcrR0krY01EaUp6S0Z2bVNCSlZpTFZ2N3NXaS9GNG1YcnN3bURIZno1eWdh?=
 =?utf-8?B?VW44YnUxbjlSN2ZOQnJpRExPMGVQb1JwUnVHZmdCTWpocERMNXNiY3d3UVBr?=
 =?utf-8?B?NElsNHcwbFowSmRveTFFQjREQVRMOE5wVUtPeGtSUU9pV0xvclZoaVVpZ2N0?=
 =?utf-8?B?N1daVmhnaGh1by9QaTJucTJza0VVKzhCUFNJclVpVFFWSFJCT3ByMVcxWGEy?=
 =?utf-8?B?OGxRSGs5dUY1UE5XRnc2WGplN3o0TUg1VDdlem1TYVg3aDg0dVM3WUFJajJC?=
 =?utf-8?B?NGxlZ0I5L1Vxekp6MTV0OUFETzJmdCtCdXpoanhtQjRXdUNuejk1bFNWVjZi?=
 =?utf-8?B?bXFhZ2ZUWjhSS0RMUVk0MHUvcStsdXFaVkNrWml5VWUzbGlCcXcwdjhmWjNr?=
 =?utf-8?B?VWdWYW5panR2OUNRT1BvNGVrYXUyMTNqQTJhRjZUZnhBWTVBUDRVYjhaYjl5?=
 =?utf-8?Q?eOviLsP26AbWOM77Qq9CG8h/xR0VlKkiO0t2JmUS0k7QD?=
X-MS-Exchange-AntiSpam-MessageData-1: 5Y2iXdKiINKoknM2n6eLOjzKpl+mR03CTIE=
X-Exchange-RoutingPolicyChecked: C7VW3oO2maMjJqs2Yc/ikwd5LwdUOacfrRVqdVIbkVns8SPvRlvBgvykxjeRZKLxiQy0eh1m3ZppdIdVspaqMQDfhRkK8vJQRmJHiJZ2CmxF4HXxFu75E3E3h/03e+OUEL7q2bvJjXJsnP9f0y61MAFPPL+ZpAAT8BqKArbNldGKKZ4ViWZ76jghtDEmBjdup2tcPL0FqWgxD1kc6kn09bj8Ax1LNJxEzRXqsPEi3sIpwHWjTiuSEdx562V9VmJj9LA9FtYpK49FYNEqWbcP+enYSZ0Gmp1M9shCc86tvjGbum++1Zet6fHDAgL465FC1hapzzdHcxgJ89Vw4oDUSQ==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a146d8d7-ce64-4199-5f4a-08df511b27cc
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:55:18.4328 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2oEDRcIVdqI3B/Kum9KjAIwaJNpX/7Ne+80PMAmEGRzLeU5Q+c0J+bIBCtiyywhsfXzQPYsyH6RFFIsUCd75TGcywugZtwMIoIJF905lB/k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR01MB11721
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nz6E54gqqKorA9Fj2SdzypXAfqE8C0gq2GXPRKovqi4_1796288125
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 03 Dec 2026 13:19:41 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The next patch needs to flush an endpoint without disabling it.
No functional change.

Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 drivers/usb/gadget/ci_udc.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
index 276e742f486..fc3e789b758 100644
--- a/drivers/usb/gadget/ci_udc.c
+++ b/drivers/usb/gadget/ci_udc.c
@@ -386,21 +386,12 @@ static int ci_ep_enable(struct usb_ep *ep,
 =09return 0;
 }
=20
-static int ep_disable(int num, int in)
+static int ep_flush(int num, int in)
 {
 =09struct ci_udc *udc =3D (struct ci_udc *)controller.ctrl->hcor;
-=09unsigned int ep_bit, enable_bit;
+=09unsigned int ep_bit =3D in ? EPT_TX(num) : EPT_RX(num);
 =09int err;
=20
-=09if (in) {
-=09=09ep_bit =3D EPT_TX(num);
-=09=09enable_bit =3D CTRL_TXE;
-=09} else {
-=09=09ep_bit =3D EPT_RX(num);
-=09=09enable_bit =3D CTRL_RXE;
-=09}
-
-=09/* clear primed buffers */
 =09do {
 =09=09writel(ep_bit, &udc->epflush);
 =09=09err =3D wait_for_bit_le32(&udc->epflush, ep_bit, false, 1000, false)=
;
@@ -408,6 +399,19 @@ static int ep_disable(int num, int in)
 =09=09=09return err;
 =09} while (readl(&udc->epstat) & ep_bit);
=20
+=09return 0;
+}
+
+static int ep_disable(int num, int in)
+{
+=09struct ci_udc *udc =3D (struct ci_udc *)controller.ctrl->hcor;
+=09unsigned int enable_bit =3D in ? CTRL_TXE : CTRL_RXE;
+=09int err;
+
+=09err =3D ep_flush(num, in);
+=09if (err)
+=09=09return err;
+
 =09/* clear enable bit */
 =09clrbits_le32(&udc->epctrl[num], enable_bit);
=20

--=20
2.56.1


