Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A9B606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HoKKZXMY;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=fT+Pk4/A
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24FA540C5D;
	Thu, 10 Dec 2026 15:30:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vSS1fog3VJTM; Thu, 10 Dec 2026 15:30:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8448540C2E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916608;
	b=gF4xuZ/WoISpYx7rGhlDt2yHXCXxRt0QPJmQCltgSTuCQfmfZaWfH7hcVpNfdPQvK/6W
	 GBDVnQLePzEZoONsxcmhoD5hvxb/jAQRmW9tVSa0CPZI9+sozozU8mm2Y/dRVdQtOOkFb
	 CLRrENUY85LmIWyeKzfLE/CXlJyjZ1/pWX+2yxXM94yMSfYRr6rsrwYN8Mvp5GjsFE6l5
	 TpcXpQbubTODx/P6893po37b5R5BhpvPiLPdbEYxh58hyKPJXOqV9noQTOtFdM/uPShMC
	 IruxnTo1fQhA/TqqKNbtD4MzkH/EhFfaX8BTXlR/fpz5z1EHELQbLS5yb7Va5vaMUUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=W/eG9p7Z6MXqXC7limAP/q8S6ca5QQfi7iRpqvQC53o=;
	b=IooCjiErMv+tSxPqSFKcCCwoqbeRTD6YAoqcS6dZsA3cyds0X1ZOB9XqontJmdl5ZrBO
	 nMVk5nIMcnb5RrFY+LqzefXshpckVYfmNbx3YPMhBRc48HPfsjEuFNLxow6GBhQDklncS
	 T3xV8T43zVqDJumd6JrMK6nyI/kAkZ4hGsgYV3L/evELRjgSDhk21IleQlJyOiiJH0FfW
	 Uvynvcab4jS7t8lm1c9cQR/v5rvjfBKESTL0sAgUGOpOrMHqSQGcoPaKWYjeZcm1ZzQG4
	 th7zXi95lU10xFNgzoFaNF1aUs5TjpEjlXdjLIH40rTE4nezOEBVwdndjOu0c/iXbmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=cherry.de;
	dkim=pass header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b="fT+Pk4/A";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796916608;
	bh=W/eG9p7Z6MXqXC7limAP/q8S6ca5QQfi7iRpqvQC53o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HoKKZXMYtOWtuW/osh/rUhhW4qQZgbnVOlW/cL6Pe1nhrsIeCo/fTFXp2+ncTxMGM
	 /9bP9EoWNZo9iSQXt/tpQFpcKKLoDhtkGix0nC1XQGs/V6Xaz2rYVKCcfyZCBmvu1g
	 FeXzFNzwkisva8dFQwqzSdIJb9hZD0VIAX+SJ1KiFf1w7zsieoBeN+ZTqLiuAbgZjA
	 aWs394HTz4NmoId71nhOqlsdJmyBfoapknARwD7yEmJtl5qIJvlbMNOLkOTOOMBQVq
	 RyNq/kSjRv638RuIHTT1BoZ2Cm9erbyAxMSlGKENrz5M1YxXcREuAfbyOMtClXPYl0
	 Qnta4PCvwFqnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8448540C2E;
	Thu, 10 Dec 2026 15:30:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8DB69317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:30:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7F54340BC2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:30:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dmLgPGeHuqj9 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:30:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 535E340B1B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=fT+Pk4/A
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 535E340B1B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W/eG9p7Z6MXqXC7limAP/q8S6ca5QQfi7iRpqvQC53o=;
 b=fT+Pk4/A/kKab3bUtxUBbH6eRGQfzyl8DS70kmBbdeDGqJOkXBn+0iZm/OBmMMCWIc/guBy8chw00PHwVe+iSXqNnpMlBxkV6+xjKktlrVgrMPYildkfv3E0T+GlC4QMsdObNLvd2PwvkuE73qWZuIsBt3Xm7VBYY6M47dE73DI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by AM0PR04MB6803.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 15:29:36 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 15:29:36 +0000
Message-ID: <e957a38d-80db-44b0-8e66-11895abd66e4@cherry.de>
Date: Thu, 10 Dec 2026 16:29:34 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/5] binman: test: only run OpenSSL engine tests when
 engines are supported
To: David Lechner <dlechner@baylibre.com>
Cc: Quentin Schulz <foss+uboot@0leil.net>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>,
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>,
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Marek Vasut
 <marex@nabladev.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
 <20261204-openssl-no-engine-v2-4-b93d0d3f1986@cherry.de>
 <179676875092.2112139.301178629238382652.b4-review@b4>
 <480ac45f-fac8-4cfb-93db-7acc6c96a3b3@cherry.de>
 <179691479641.2112139.5718633180679715286.b4-reply@b4>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <179691479641.2112139.5718633180679715286.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI4PEPF0000012E.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::8ad) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|AM0PR04MB6803:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7805ad47-75ec-44d8-8501-00c52a972624
request-id: 326efa5b-dcdf-4639-4bf1-08df56d265cf
X-MS-Office365-Filtering-Correlation-Id: 326efa5b-dcdf-4639-4bf1-08df56d265cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|7416014|23010399003|366016|1800799024|376014|4143699003|11063799006|261009221727099003|261009223327099003|261009223027099003|261009220027099003|261009221227099003|6133799003|22082099003|18002099003|56012099006|261028144727099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261026140227099003|10067099003|261026121527099003|261022105027099003|261022075727099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: LfUthNt5vZTCp+xyOYXz44y9L97owTIErXoiYtPWh31oqJwuW8a4MDdMHGCRRBcBXKQ2GrHiApjXUYscG4aaUq05UaicBn/bbuh6vOPlONCB5rf8HVN9UKKm8fSeVhM73qAXDdjlalWvbeYH3n+ZdqLAm5TrK4M1+u7ERGpIjydzwDmDhUKPi27ObBzm9ldbOYsA2G9PsBozLeO7xCsY8AThYxJtwJC94yfqHBYJKUib/ExJlTIOlX6LXcJ0KSSvztyovCCV4URAn2rtXxn1fE9FJf8zieEPqIv3aWehWcWbZGRfINcvIhz4PtThCrpiqV4vDActSCs6Jum95IR6VDKBsdapVG7JYM0iCtBkX0D6zK3mZwV+zi8a3yrvyGHAVrTCTRUX8MLSfFBZccB34xVL3c/BY6uBXrFeBFcgDXkv+BY24djybeZRVxJ4sQdWoa9t9ZJCLNLIroJic9Ym50iDc3z/cn0HtngpqV3dTbTb+0raivzW7V6VADWSB74Wh1NOHaqUkqYdjQ1Fx5WQ8PYTjXLhXsjUvNAV/i3qTNUnrENhhzu4B/j6wK3AdoKnnxWYiNuJZZDpoGYs7bCz2U84fa0Q6wtaJqv5/uhv2VWb2TQYMiRiNOpFs8jjeIR9c7SWj+Lrybyh5+NXXE07sR9yWrR+Wy5ao3b/V1/dsi4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(7416014)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261009221727099003)(261009223327099003)(261009223027099003)(261009220027099003)(261009221227099003)(6133799003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261026140227099003)(10067099003)(261026121527099003)(261022105027099003)(261022075727099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S0lCL1VUdU9ZL25VaW1FZjdKWGVQbkNsbUxrOEd1RlB1NUdFNVdkK0pyalFY?=
 =?utf-8?B?eVc4K3BZSHlmSjVKOTQyYWxhNFZnTE9RR2ZNenNDRGpoalkxeENlZ0ovOTFR?=
 =?utf-8?B?a0tzeGQ1WFFRd2tqV2lsVG1qbm5YWVR3L3A1RkcveXlZVXltZHN4V3pjUTQx?=
 =?utf-8?B?cHQ1cnh0ZVRDdUN4Ui9xOTZCbzdpaFNTWUl1SWlpRXlScDJ0NVNuM2d5NEtx?=
 =?utf-8?B?T25vS3VGanpEbm1CZXh6b1BvNVNONVRobUI1NHhOUWY4anVoWHJ1WG8zSkFZ?=
 =?utf-8?B?cjk3czdENU9MTklCYk5VbDZIRG1tQTZCeVY5cU5OLzBOWVJ0eG5ZaDZ2Y1BN?=
 =?utf-8?B?V0g3eWdIU2lXeU42ZTdoRlFGRG9xM3F1OWhFcFcrR2poYXRkY1hCUG52NnZW?=
 =?utf-8?B?Z1F5T0RqTnpNSkh2TTlhLzYxQ3Y2eG9CaVRWL0RrcEJJTTZ0T2xlSEhyc0hG?=
 =?utf-8?B?MmpOcjEwSlVNWGdOeUtzZVRHWmx2UWtNRE1NTmdBK3NuajdQNjkzV28yN0F5?=
 =?utf-8?B?eG5hOTVRRWx0Uys1OTVxcHA1a1ZiNVAxMUxzSGZsczhQQ1VvODZaWlF5QUdr?=
 =?utf-8?B?Z09rV0tMemNUd0VKMjBMdjdlSFREVVh6VVMxVFUra2FaenZLTzF0ZGZPcEJG?=
 =?utf-8?B?YnI5OXA4RWVxY3Z6cTV4WS95d2RHM3N5TGd0VVI0NVFwWSsyeDBqOG9NWDJH?=
 =?utf-8?B?bTZSRlhtTzdGZHBVWlZxWVZWYzBZRjRxYVJvR0FjWG56U2xDclMxanZLT0JR?=
 =?utf-8?B?ZmNJQ3lHQlVRSXVtbFU4U2RKdWVQZC9Gb0swTU0wbUZTTy9iRGRkSkhhR1RR?=
 =?utf-8?B?cFlyNVFWQys5M1RwUHB0b3dlQU1uWVJwMHNEL0JjZUtvMFl5QXZNTkpYVk9s?=
 =?utf-8?B?dXczZk1DU0wzY2xZMUVSS1hBeGh2RkE5ZndXSnZ6cXBKVWQyd2xEaXQ4RkEx?=
 =?utf-8?B?cWRQQU1jSWdtdU0xYUZ6WmtvTzI1cmUrWHliVGI5bXJpQXJWcE1Xb2ZxS0tK?=
 =?utf-8?B?ZVdjT0tZbU40a2ZlOERxV0FaVlVTK25jWHVBamwwczZqM0E3cnZWd1NVaTJS?=
 =?utf-8?B?am9zMnI5QmlnaG5nZkZLNWRNUGd5TUtzbVdQdlcvMWwzRi9mQTNLTE5YMVgz?=
 =?utf-8?B?WVBoUFpKNWhyVE1uOVpOQmp4ZnBDNjFOMHpLcHh5VmpVSHFyTFB1UEczeTZp?=
 =?utf-8?B?WUV0RWdtQWNvMDVuaCs1cEdyN2l2TDZkSDQwN0ZzbW1naXZTTWUrakhaKyt6?=
 =?utf-8?B?ZVVhYXNWT0VVRDJhUDFEc0pVbjJSbGtocm1qOFF6enNyM0I3L3JjdVRkQUV0?=
 =?utf-8?B?QWdNUnRWY3BvVDJqM3owYy81VDhwcC95MlVXNTE0VGtDUlovQTJoZUkzbzBR?=
 =?utf-8?B?N0dxRE5XUlUxQmtKUmJEejl5aW9teXVUQmF0dEF3NlF3M2ZzK0V4cGpHME81?=
 =?utf-8?B?SGlqYnhkN3I5KzI0YkN6L3lxaWRCd0IxNjZKa2xaSjZpV0ppcmx6OVExVVdE?=
 =?utf-8?B?NDZtQmpMWW4zbjZFUURRRko2QzFjNmpjSGs4UkRhTGg3ZGN0dlY1eUdBYlNy?=
 =?utf-8?B?T2hNaTEwWGdOc0ptR1BuTUJ4ZlZTM3BiUldpZVc2M0Y2dkM3TEZnZm1SYzRq?=
 =?utf-8?B?TWZBL25kNTJ2MEZkNXFiNmZybTZFMGFPMTJwVkUyaFhQbDdaRktWMlVnZlRF?=
 =?utf-8?B?SmpTV2ZtNnl0dHVMWlBwdlJqQzYyR3ZPemZlOXRIWFlFSEtCK1lkRlpuSUFN?=
 =?utf-8?B?ZkJWRldubTlaWFdLbVRMbDFiNk0vRkViVnBPY0NzTFhSVFpobys3WkJ2ZUNj?=
 =?utf-8?B?OVgyWHJPYnNHY2VnUlhXbzRCVCtkVUpvQWJkMExqZ0d5VW9xZVFJMFhhV2Ji?=
 =?utf-8?B?QXlxaHFqQ0ZPQmM5NnJhUlpaSmZvRUc0SDBLalArYUhwSTlzSUhFMEk3RnRZ?=
 =?utf-8?B?eWd1ZDB5RlEvVGN2c2g2L2hNOElyTUd5d2FtVkhPdWppMXZOUldBVjJoMTh6?=
 =?utf-8?B?SjBDT1F5cy9MNDQ0Rm9KcndrS2RJVTZFSzZHSXVmUWYxb3J5cFZOWS85V3Ri?=
 =?utf-8?B?cjU5eExCT1lWQzZGQStNSWNXZFVQYS9DdU56M2wwZ0JyRlpoYnhpL08zN0Jx?=
 =?utf-8?B?ZEFZbjlKY2JYMUljNHY0MnpuNXNFTXl3Mjg2NVVYU29WcG5RaGo4VlpyQkVC?=
 =?utf-8?B?dWdwUzZ5L3JmNXRROVdPTHNDTi9UTDRBVnc5QnFIaUZpdVFUWEVRVFRLUTFa?=
 =?utf-8?B?UzNNMll2bkExRjhvREVuaDhvTERxRTIzV1BNeVprbW5aYmdTS0JPNXlZSTkr?=
 =?utf-8?B?eFFmZGZDVmZTVGphNHFkQnF2U0VkanU1RFpBVjg3dWVHc2Nrd1RtQjJ1NS9P?=
 =?utf-8?Q?31bWdVQqdcKCxJsIli5IbwE0e75zGSFI9v9FhJ6wN1r02?=
X-MS-Exchange-AntiSpam-MessageData-1: boe+xD17d/2J8lsPPzGwpKweXdg1nRlwGbM=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 326efa5b-dcdf-4639-4bf1-08df56d265cf
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:29:36.2509 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NSA/Gw7mJ7H0G8LqoB0N1YrlnUgoCTYTzdF9m9ewlE5bAVUR9/KEcxf8Yqdtg9B+hlG0kwiGRqrVORbynfQEmN3/EUWRoGZ+xpqynmzqzS8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6803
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 3:59 PM, David Lechner wrote:
> On 2026-12-09 19:04 +0100, Quentin Schulz wrote:
>> Hi David,
>>
>> On 12/8/26 11:25 PM, David Lechner wrote:
>>>> We have tests making use of OpenSSL engines, and they depend on engines
>>>> being supported by OpenSSL at build time both for compiling our dummy
>>>> OpenSSL engine but also for mkimage to be able to make use of engines
>>>> (via lib/rsa/rsa-sign.c).
>>>>
>>>> This is an issue because OpenSSL engine support has been deprecated in
>>>> OpenSSL 3.x and is removed in OpenSSL 4.x. This is an even bigger issue
>>>> because Fedora decided starting f41 it'll not ship openssl/engine.h
>>>> anymore by default (one needs to install openssl-devel-engine) so the
>>>> binman test suite will fail when attempting to compile our dummy engine
>>>> or when trying to sign with a PKCS11 OpenSSL engine.
>>>>
>>>> There's a bit of a dependency issue because *technically* Fedora (41-44)
>>>> still supports engines even though it declares it does not, it just
>>>> discourages you to *build* software with engine support (you need to
>>>> install openssl-devel-engine to work around this). So you *could*
>>>> theoretically use engines for signing FIT images, provided you have a
>>>> lib/rsa/rsa-sign.c (via mkimage) compiled with support for engines.
>>>> Considering we build tools in CI just before running the binman test
>>>> suite and that I'm assuming people will follow this to run the test
>>>> suite (I do), I made the decision to have mkimage and binman come from
>>>> the same U-Boot tree and thus trust what Fedora tells us is possible or
>>>> not by having a small tool follow the same ifdefery we have in
>>>> lib/rsa/rsa-sign.c to gate engine support.
>>>>
>>>> Note that I know binman tests isn't the right place to test mkimage, but
>>>> the signing infrastructure already exists so I'm abusing it right now
>>>> for that purpose, until we figure out a better way to test signing with
>>>> mkimage (without needing to run the binman test suite).
>>>>
>>>> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
>>>> ---
>>>>    tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
>>>>    tools/binman/test/Makefile                   |  5 ++++-
>>>>    tools/binman/test/openssl-engine-supported.c | 11 ++++++++++
>>>>    3 files changed, 44 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
>>>> index 567ffa96b2b..73551929bc8 100644
>>>> --- a/tools/binman/ftest.py
>>>> +++ b/tools/binman/ftest.py
>>>> @@ -8472,6 +8472,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>>>               OpenSSL Engine"""
>>>>            if not elf.ELF_TOOLS:
>>>>                self.skipTest('Python elftools not available')
>>>> +
>>>> +        ossl_engines_path = TestFunctional._elf_testdir
>>>> +        try:
>>>> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
>>>> +        except ValueError:
>>>
>>> Is this going to swallow other errors besides exit code of 1?
>>>
>>
>> I don't think so? tools.run() raises on all non-zero return code as
>> returned by Popen.wait(). See tools/u_boot_pylib/tools.py:run_result(),
>> tools/u_boot_pylib/command.py:run_pipe(). What are the other errors you
>> worry about? This binary can only return 0 or 1.
>>
>> Cheers,
>> Quentin
>>
>>
> 
> I was wondering what happens, e.g. if `openssl-engine-supported` does not exist.
> Probably not likely to happen in practice though.
> 

I can add:

ossl_engine_supported = TestFunctional._elf_testdir + 
'/openssl-engine-supported'

if shutil.which(ossl_engine_supported) is None:
     self.fail(f'Could not find {ossl_engine_supported}')

(not tested) before the tools.run(ossl_engine_supported) to catch this 
issue.

Cheers,
Quentin
