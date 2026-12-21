Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A417E606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 19:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I1i3uc1k;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=QLJGPHtL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80EE8605E5;
	Mon, 21 Dec 2026 19:40:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pJ9LuyB9j0Mq; Mon, 21 Dec 2026 19:40:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C8D16605E6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797882051;
	b=KW7cWvVmIIrZy6zYpYd91y5tPWSHK6LwqgI88eexD3Y9de7gLvdrv/2IaFvp0Z+UkMvY
	 KT87Rl7wLJTC+ntZnWrh6Yua2AoROe/I54B7/ZZnqioxmKDxr5eOxscBbWg/Jb67spq0r
	 4G06UgVUC8XMCt/MGH4p8wwVe62H570YJvM3Nlt7M0+OZ2ZxJPd4Bsr1BLMReX+/X81J9
	 +d4sBLwOgDEJgFa+ez+vFYwKXFoLunHpnYvjiBZNtIeKw5Vb0zQ3s8l1Q/yH7s632/0M7
	 BM2VgkBg4GTHg3OCRSVSgGvIgmxDKMSPErQdgFv8KoQFhnNB9UOTrUoDtpAZy7H3qiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797882051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=1WzOXvZq1NNxXT9BIC5kj5fYattU2ostwSVQQsiZKxc=;
	b=OuhomkJbEnGAuX7m35vre2Rlv5GVM64+WeseH7slI2bdLZm5LUQrztC8gHUgfy8Snrze
	 o82r8oWvtH7TwTSmDK0vGOAJLJ5rsuRQt+zTDZ7p8shlhDMewZ0owk2cCQmf+oeEwl8li
	 p5ogLZ2P010EDGdx0tVyEew+0SR2gDXnrMSaw+yoKIeXgjH8pIuT2W8+11XFkOYi4QXi/
	 mZjpNwi7DdNWNNRFyTS/1a3Sr7ynLrwMqZ9aPs4xnbswsaFjF5Y/liLxioZ/+a0DawC+G
	 6xjQkZ8kplXmozjwiAu54avocZODtbRUGgegVdaO19YTS2IcPqQWU2cB/P9nB7r1chA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797882050;
	bh=1WzOXvZq1NNxXT9BIC5kj5fYattU2ostwSVQQsiZKxc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I1i3uc1kTry6zxGwcn6ZQFyfbhoqN9QjkRnNaK6HVI63OR35eaNFMFNpd4OI3H7FG
	 3Z1YGrVN4vHjCS5eVBxGR8nn/RKeimjeuVo5QCsIDzwOLZKnhZAuYJxdhYc/1IOMkG
	 LPyl7eZpg2tOIb4U+5+TdXY4WoO6fpMsIn8uGCpyLDwc41Dz+bZvdpRGxzGF8MFyYt
	 sXVW2Ttvgd7sywnJuZshkjotLUkm6GEAgzYXMAdJsfpo25lO/6o5TaROlIAkLShkmT
	 14Hxk5wFnOLmPLTjOz2xX/ld2ZgtWSiHmDpoaBB/zj/raC75FyJrsOKsXw0z3DHfuL
	 9s1qnMsfypJng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C8D16605E6;
	Mon, 21 Dec 2026 19:40:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 14CD825C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 19:40:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E64DD404F2
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 19:40:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UtmIQ0zlKc-Y for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 19:40:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 66969404EE
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c111::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c111::9;
 helo=dm5pr21cu001.outbound.protection.outlook.com;
 envelope-from=tanmay.kathpalia@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=QLJGPHtL
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazlp170110009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c111::9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 66969404EE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 19:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1WzOXvZq1NNxXT9BIC5kj5fYattU2ostwSVQQsiZKxc=;
 b=QLJGPHtLykGyYRSUcG/a/MVtTeuCgrlH+ODQKVlJjhpFct68CL3wTAjXCvdEbtX6Y3mYEmF7cPkmeJA18D6sObJbdZ41lO7uL65B2+wAILbQO+bZ3cMQ/EG3O2GShGgYLmqDWw/RzyPbfdxUIBRrnIdaHe84GnEbvaSyf7FcE7+M+C9H93WIaiIkboQ/P/SRMSNKxsxrFJIIQR2j+X5q7S2R/dgVijpPGuYdnBYnHnvOfbr556J0/Jzz7omwYk3TRuY/FumzIKvUAC4ykpbBefCaHwPfNfO5b5mI4V6ck4Ll120EZgbBhjID23y3S2nUiVb+OL0xjEVIkLDx540PZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DM4PR03MB6208.namprd03.prod.outlook.com (2603:10b6:5:39c::19)
 by SJ0PR03MB6486.namprd03.prod.outlook.com (2603:10b6:a03:396::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 19:40:43 +0000
Received: from DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04]) by DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04%3]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 19:40:41 +0000
Message-ID: <11f57a27-7527-4136-85ac-c03434352c77@altera.com>
Date: Tue, 22 Dec 2026 01:10:32 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mmc: spacemit: configure tx clock
To: Yixun Lan <dlan@kernel.org>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org
Cc: E Shattow <e@freeshell.de>, Anand Moon <linux.amoon@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>,
 Dave Klotz <DaveWK225@protonmail.com>
References: <20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org>
 <20261213-05-spacemit-sdhci-misc-fix-v1-1-2b5a5cf58389@kernel.org>
Content-Language: en-US
From: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
In-Reply-To: <20261213-05-spacemit-sdhci-misc-fix-v1-1-2b5a5cf58389@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4P287CA0123.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b2::6) To DM4PR03MB6208.namprd03.prod.outlook.com
 (2603:10b6:5:39c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR03MB6208:EE_|SJ0PR03MB6486:EE_
X-MS-Office365-Filtering-Correlation-Id: 52d4181f-2fda-4a74-f476-08df5f9a4be7
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|23010399003|366016|11063799006|4143699003|56012099006|18002099003|22082099003|55112099003|6133799003|10067099003|261022113327099003|261022075727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: XPIqEg2+GNA5FRIlJMIJUpvA4nn0kjp/8CPlQM16aT3oAC6y5ghBYhmztVG1knyqUtT69hDoD3CL7ndgOQh5WVQxumv0OZRR0Vzn68rg35EkDQDbLf/E/TJ8+w3EGSYllJ0qduhsnjirNM4gcm8VZ9Wvvl2J3A34i5WK7fd2g+xRXBN3jXKqIrZncyQPG3QMRXUzYSOKZgtCxQeVyx3pC2gKv4V0S0iMWWuqqa3kglTiwH8Luldm/9eqqvB6H7s1TegJZah0otRzkIN+hewdP/K4Au0azKM0t9qZ5FxbjN2MPsF6ZYUuusYCnJPOY2qhy/IUo4x2S5+tN0+YyvH5IZFRfsOGNKdjnMtIhzwUT67iye7kaIzIKbhvfDAA6Dal5xbo0bmo1+Qi1jYtMnqRfiKfQ+nlMKFg8M9zq4Ml1NICaOfY/7AqZyBJUsqBRX4BqslyPrK0lk+Z+kHAqlUFX40/U5OSSHF+LGUTOyLPTtJSwYI+U08vK+z01ILEQGlQD90QeWYK5ICt5W0YPWNinDkXA+aKsgx39DfmoSDj6tpvtIXp0RnurnK73VEOTCznsvyLYRKt0vFcjmVJhOYDWEDLMhkf4LTffb4qP8so9isyrm1DnUVViH7zc5aNC0ZFZ/KL3aDrT0a22h2PaC2XKe/fvpwaIUJmz3IP98cYOgI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR03MB6208.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(55112099003)(6133799003)(10067099003)(261022113327099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WVladUZ6b3ZoZHp6a0lGTDlZaGIzTGpWVlQzK09YVFNMS24yRTR3bTZFTldq?=
 =?utf-8?B?ejhwOFJtVEdtQ28yQk10VjlpTCtZUUdFQXlPUU5kdUs1S2x1U2xLZUpvZkha?=
 =?utf-8?B?bXVUSjdQM3VMdG1Hbzk0bDlmNGZzczR4MDlwclVkSGN6Qzhnb3c2SEcwamMv?=
 =?utf-8?B?VkZyYzA4d3NoR21NUXY0NDY2R1pGaURTQ2NXc080djFoR29tQXZBdWl1Wmsz?=
 =?utf-8?B?RXhsTW5JUG51a3ZSWmhvWHVpMTdOQk5aQzZEOUxPTDlwWmJnYXRPaklzYWFh?=
 =?utf-8?B?M3k0Y0FuaUpCaTkyZ3ZjZXJDMy9Id3pRZW1paEh3bTlseFlrUUJ1WFNtQVF1?=
 =?utf-8?B?M2dheFMvYWx2TVRwQ0tzTTMwWXcyNVlRTXRlbnZUVmZpc1dqbWkwZjBpWlFH?=
 =?utf-8?B?V2JXbGI5eXg3bytoNW9aSmF3RXVlZGxtcmVSckNiSWN5WjJSazcvT1R5WlFI?=
 =?utf-8?B?SlRaWWtsMU9zcmFmMnNLWXUySzRiUUN5TnhvdGJaS0ZpYXZiVXBqVnFpMU1D?=
 =?utf-8?B?bEt5RWFlL05ub1MzOW5QdmNvZ1BqU2IreVA2WHd1ZnlWT3JRaHNnV3VYSy9Q?=
 =?utf-8?B?cmhmQUtESkdJaFZBV0MwMTI2ck4zREc1L2VUY2tFTThINHB1NERaYktTM3Vx?=
 =?utf-8?B?aFQzbDZINkpuQW9vcFpUNmRlenJDclhTQU9aL3k1YlBRRVNiY01ZVCtCK0NL?=
 =?utf-8?B?c25Fa0djZUI4RUZjL2ZlYmtDZi9BZnJoaVRiWDJVbFZad3FZd2VkVHl2UExE?=
 =?utf-8?B?TlpRR25wREVrMGYrajQ1d2tOSnY4d2pMc1NHSjJnNURTNy9DSHpWcExCZ3hp?=
 =?utf-8?B?empEUGxFOWhFUzRrUG0wck42WjNhbFpJcjNBdGUwSlljVEsyQ2p4anBKc0Fs?=
 =?utf-8?B?UmVodnQwTzZJVEw1YzBLVENtcS9ISHZiallnamdkR3M5VlFPMkFiN0VMYjZL?=
 =?utf-8?B?NDNZZ1VaaGxUWDlVOGdPLzJpRnhMdmhCMUFEK0hFMHF2Yk5yMk9XOFVwaUo3?=
 =?utf-8?B?RzVjRHZabU1haWxmQXRzYkdYK3cvbXYrNEpBV3g4cElaWGFlWitlNFd3d214?=
 =?utf-8?B?VHBSYS9hMU0zc09aMEdreklNbldOQlFtQnR4SUpKUUg5QVB0aG4wdDNPL0NC?=
 =?utf-8?B?OE05MjU3WDVSNEZWRFU5Q0lXd3pFSGZDWW96bzBXRTZVSnBIWXNndjMxb1VQ?=
 =?utf-8?B?NDE4M0p6dS9xQTlmY0hoSUM0QWxMVE44eUcrTlZTcHZIaTBTeXVTZjErOUE3?=
 =?utf-8?B?bERoQytzVmlMSFJRL1JJbDNSaS8wc2kxOUlxSGFOazFSeU1HZzN1Q0kzV20y?=
 =?utf-8?B?bTl1SDE5TGxkUDNVTGdkQ3pJMFhaMFpCQ2FBbmw0MnNmbkhEcEJ2MGpPSVMr?=
 =?utf-8?B?ZktkVEFWOEt6WUs5WGJuUkVDYkw5bnAxVzc3YUhqQTJDSk9ZS3FjemV2YnY1?=
 =?utf-8?B?L0Z0OHNqdWxlUm52VUVpdmxmWUJOT0ExSlV2U20yWlRZb1dQQ2JaNEtjdUVk?=
 =?utf-8?B?MktmZ1pyQWhUZEtQVzI2TVk4SitCUjdIdklhV2pBeDg0U3JzYmFLT3lmRVFD?=
 =?utf-8?B?b2RCUGtPRnI4bG4xZ2t4UnFaMnhBOFQ3OGtGSlBpZ3IwdmhEU3R3SjJheWxY?=
 =?utf-8?B?SDdTZnAyY1ZtRXJMM3p2UDA4bTVxMHN5bEVWK3lwQndBVS9idXZoK2Q2U3Rp?=
 =?utf-8?B?d0d2Wm1LMExETmg4cUZaMkZnYUhOUjkrUkJsMHU2ZzFycmxNcVB2dnpoNDM3?=
 =?utf-8?B?dnZQMDVIRVIzbi81SjBPMVFVcTd1UEhCUW9ZN1FxRHpPYWtZQWdkcS9UNndn?=
 =?utf-8?B?Z1duTisyQi92dE9QWXA1M2xBN1ZDN1J0Wk9IMVM4bFY3c3lSOHlOdHhpRmFC?=
 =?utf-8?B?bmk5NHViS3A4TjdrTjNNaUlBVW43YjJMZk5ub2FVOStIK21LREV6TUM1U2c1?=
 =?utf-8?B?WExoVmdKa0FhUEdMQ1pEUlg5d0I0YkxmQVVMZ1ZTbVc3NTNiQnQ2djAyaTVp?=
 =?utf-8?B?eDkrd2J0QTB5eTZQbDJzaGRMM1QzZnVuNFlnNEdpc3dtK0J1ZXhROUVSNjln?=
 =?utf-8?B?THU4ZGJTY2NMV1drSTFGVTY4MWZvTWVpZEhsbUZNaklaV0hiZUlIdWgxTEUr?=
 =?utf-8?B?cHY5d25JV09sT2c1SHFzem9sWHBHYnZVcmJHRjk2UVlQVVZDUFQyemQ1cjdP?=
 =?utf-8?B?WFhRa0lhL3NyL1ZabDBOQjZINTY1aFUyOHdHQW85MUdKYi9QMVpVSDgzUjVC?=
 =?utf-8?B?bGgzUGpaOVI5ZFAyZ0dHTmNCZEt3cXBxYUlnUDZ6ZXJoOXo5Z081azRsVG1x?=
 =?utf-8?B?dEhtbXFhTTVzTjVOWDllL2RmekZ5djJVVVl4T21sSnpKdWtVdjArVjQ0L2J2?=
 =?utf-8?Q?SYZTtOkdZ3xmAouU=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52d4181f-2fda-4a74-f476-08df5f9a4be7
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB6208.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 19:40:41.5871 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3YqZC68kQgrNaLv1CbyZpJlGLuoSeSbaBzTkyLfNceTbY5pg5go3d0/zGk5hthBeoxB0hZ4xrEjFcqmSmaJY2geGNj3e56gNF1jtjHi6cAw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6486
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 13-12-2026 12:21, Yixun Lan wrote:
> The two MMC modes - MMC_HS_52 and MMC_DDR_52, which also need to
> configure TX config register.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
>
> ---
> I wasn't able to test on real MMC device due to limited availability
> of hardware. But in theory, it matches the controller's capability,
> it also align with kernel side code.

This doesn't actually match the Linux kernel driver for MMC_DDR_52.

In Linux (include/linux/mmc/host.h), MMC_TIMING_UHS_SDR50 is 5 while
MMC_TIMING_UHS_DDR50 is 7 and MMC_TIMING_MMC_DDR52 is 8, so:
     if (mmc->ios.timing <= MMC_TIMING_UHS_SDR50)
evaluates to false for MMC_TIMING_MMC_DDR52 and clears
SDHC_TX_INT_CLK_SEL (same as UHS_DDR50).

In U-Boot (include/mmc.h), enum bus_mode is ordered differently:
MMC_DDR_52 (4) comes before UHS_SDR50 (7), while UHS_DDR50 (8) comes
after it. Using `mmc->selected_mode <= UHS_SDR50` therefore sets
SDHC_TX_INT_CLK_SEL for MMC_DDR_52 while clearing it for UHS_DDR50,
which diverges from both Linux's sdhci-of-k1.c and the K1 TRM (where
TX_INT_CLK_SEL is for default-speed / SDR HS hold time).

> ---
>   drivers/mmc/spacemit_sdhci.c | 14 +++++---------
>   1 file changed, 5 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
> index fdedb9a301a..089f7c1919d 100644
> --- a/drivers/mmc/spacemit_sdhci.c
> +++ b/drivers/mmc/spacemit_sdhci.c
> @@ -336,19 +336,15 @@ static void spacemit_sdhci_set_control_reg(struct sdhci_host *host)
>   
>   	/*
>   	 * Set TX_INT_CLK_SEL to guarantee hold time at default speed,
> -	 * HS, SDR12/SDR25/SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
> +	 * From MMC_LEGACY to SDR50 modes. See SDHC_TX_CFG_REG (0x11c).
>   	 */
>   	reg = sdhci_readl(host, SPACEMIT_SDHC_TX_CFG_REG);
> -	if (mmc->selected_mode == MMC_LEGACY ||
> -	    mmc->selected_mode == MMC_HS ||
> -	    mmc->selected_mode == SD_HS ||
> -	    mmc->selected_mode == UHS_SDR12 ||
> -	    mmc->selected_mode == UHS_SDR25 ||
> -	    mmc->selected_mode == UHS_SDR50) {
> +
> +	if (mmc->selected_mode <= UHS_SDR50)

Since `enum bus_mode` is not ordered by speed type, please avoid
comparisons on `mmc->selected_mode` and instead add `MMC_HS_52`
explicitly.

>   		reg |= SDHC_TX_INT_CLK_SEL;
> -	} else {
> +	else
>   		reg &= ~SDHC_TX_INT_CLK_SEL;
> -	}
> +
>   	sdhci_writel(host, reg, SPACEMIT_SDHC_TX_CFG_REG);
>   
>   	/* Set pinctrl state based on selected timing mode */
>
