Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F4B606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 17:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LEjT3WQY;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=NAF0mbfI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98EFE608C7;
	Wed,  9 Dec 2026 17:51:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zonbpJ-U2maL; Wed,  9 Dec 2026 17:51:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3382B60A42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796838673;
	b=Nd/fxa30loB6qBg9C6YALa68hy+halBPrVaqvYq8VOkHGvs69eQz1MNhdxqxCakeuiuA
	 WdgXB+YXUaihch7nZKMkqzBkocn03k1RiNSpNZV5vwNZcPmCznk19MjwvcwzTdvzeF20t
	 qWGjoRTf/8Uwv9wx627ZBGeI04CkNm0nBF3Z1mZRPa8qS5WiBweQwRxzfOhm8p0d7ArNq
	 nIJS+sjC9pnebTcu/zuJwRUize0EAG71NPHnLAeKNBwAWlz9dA9+M/RsxpHrfhR4Nj5eg
	 k1EluQmZ5rU+f3GSwsuKVSZbSnGMAPlLS5lMlvQkQt8VqOrZ4BuuM7yU2FkuWL+cR+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796838673;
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
	bh=ff9ZzRDjc04cjcv9dJpdj2FW7qAUV04m1xRPLgACCvc=;
	b=VJnBYNU3G7hs6Rq1dXzX47pUGfcFmciYbwZzmJpy5dfKJNpHZggMLwS7StV6FlkboXFq
	 71fRrEvF9zvQKZc+bRpulbEVDu45I9qJ49TjT6/awbJ2+IeusxUaIuJMPflzvKEkynN14
	 KdsjF7WkFtvQNjzVGrW0Jjzwnf+Dw/3gWLRYE5GFNqQeK7nPt/fWJZsDp5RK5HFnOa/0C
	 YxQ4ZZETjsWm/JVgTWdqikJDJWp1s8CPIbsNzMMct25kef74rj7n7rEKDAQLoa3Lzj1Ok
	 05CNSf3YeWWsEeB1+GJTGsFiovBu15P4CtmLxb3NG2bhqi15ICqMjkDi1bayu7ambLg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=cherry.de;
	dkim=pass header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=NAF0mbfI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796838673;
	bh=ff9ZzRDjc04cjcv9dJpdj2FW7qAUV04m1xRPLgACCvc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LEjT3WQYzq2N71ECjWk8gs2TdXD4ur+JyKli06alZb8SQIU/pVs++RARWnD/pggDK
	 Ek4dAvx0iZ2gUD2mqoKoA7RERsPNkK3wLFwq2cK/TnqQA3+StAZDXmQPbKWLML0dGq
	 YLT/CHnkO2PkRxfxw6AjXQhbGltZ2a4wLJypjAezj47yGRDS6hd6rHxzlyDaUPcIIN
	 v8B+10hqvDB84Z8JvAqQnCWghyb0l/RPlltVEWFbGpg39Hju5Av1cliHgPNw79mpNT
	 xPtUsuVMCGNYrWfFx7SVeduhTsdmaFz4cGlTjKwZnOePgZXEUzx0V46sFJMAPWElIX
	 VWRiYpu0wGgSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3382B60A42;
	Wed,  9 Dec 2026 17:51:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 101A2317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:51:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EAD9F60A42
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:51:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A6NHnk9FkL-5 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 17:51:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D64F608C7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=NAF0mbfI
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8D64F608C7
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ff9ZzRDjc04cjcv9dJpdj2FW7qAUV04m1xRPLgACCvc=;
 b=NAF0mbfI2/j1T2UYI3P1Yd1Q0XZ2MLfR8nKls7uUBF/8q42cYWPkaQ2lRe404YiRC77zX7Jf5yf2zvAo8VwNBTdB3jah4i0ZYWYjFeUDwgSYLBVQPCQ3iGeS3sO7JLohuUv4M8CM0ubpWIDO27VTNMGiWlGIjBCsHs5ROt+EqOI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DB8PR04MB7034.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 17:51:04 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 17:51:04 +0000
Message-ID: <6745233b-c3f3-43c3-b844-ae4b4c054124@cherry.de>
Date: Wed, 9 Dec 2026 18:51:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/5] binman: test: dummy-rsa-engine: make a stub if
 engines aren't supported
To: David Lechner <dlechner@baylibre.com>,
 Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>,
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
 <20261204-openssl-no-engine-v2-3-b93d0d3f1986@cherry.de>
 <179676875092.2112139.6232235135316087288.b4-review@b4>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <179676875092.2112139.6232235135316087288.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR06CA0228.eurprd06.prod.outlook.com
 (2603:10a6:802:2c::49) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DB8PR04MB7034:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5c0671b4-4985-4625-b378-5259064d4c9c
request-id: 0c2ae265-0905-4a11-bd14-08df561cfe6e
X-MS-Office365-Filtering-Correlation-Id: 0c2ae265-0905-4a11-bd14-08df561cfe6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|7416014|23010399003|366016|376014|1800799024|261009220027099003|261022105027099003|261026140227099003|10067099003|261021123027099003|261028144727099003|56012099006|261102123227099003|261009221227099003|261009223027099003|261009221727099003|261009223327099003|261022113327099003|261022075727099003|261026121527099003|261021121427099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 4090Xl+99Qkxl55NfEjzTaWkWZcqPpPcL+QtP0kxUXz9VtFWxeWlm6hdcryo/+YVSCCtH1pOzWgV6l8i6LXauU5FOxX1SHl8M/1uh5TqtnQKe3K635WtfBOtXNzOGsg+Ywhz23mTXQFWdfuL6f4WzUOCijWWT2MQySxWL+Av680cwI0hkm5uZKavfvJcI7yC1YU30NcjI3+IL4dh2vRM/WHcxYBc366VYdpztYpppgxJE6XHK2f5Ij67OQ9nPdLiIVJPTueFofV4DrA9k0SplhEPYqeo8aAOvv7NyW7WMELylUd1kP08kQcS2tpSZqdib/D3fw8ebotH0RlsLkOJUosK65YvuI+tZ5EFLX6BB4i5eBZssT9eHgviDL++sqRUBjC/KG3dTfPfK2Uk11IpKA+ueaYbHhIzE/9kwyWwjzEaoJe0Zh2iCEF0UhFRKy0Hoj3gG8Kdh7U4JYIzNB0BlvsyYNoRKlds8CTz5wxx5mZXQeKsJC6wRIGY/YxwWsJUygwpphr27wUzWzzbo2RLwcmt52R5qrr/p4+/q+a1bJXEAKzbDObaDIMXaxYqnN+8IZ0+ml8HND5dJz4Ue+vKJGVP7JJh3YAtBnzMY+7VnDnXiC03Vfh/audV88BZnw4IjyoD4Ja7Z8NWUne2ecV3hBlApm+iy1nJTt03kcWZFe0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(7416014)(23010399003)(366016)(376014)(1800799024)(261009220027099003)(261022105027099003)(261026140227099003)(10067099003)(261021123027099003)(261028144727099003)(56012099006)(261102123227099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009223327099003)(261022113327099003)(261022075727099003)(261026121527099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YVdhZkJTY1NJSzQ5S0FnQWRSYmZUb21aZk91ZHdYSnBtd2h1UkRQRFRYTENm?=
 =?utf-8?B?RHEzV1Vpekx5SGRZZDNJell4ZTViR1g5NWJ5QWFiL1lhR1RJQnk3RThOT1gy?=
 =?utf-8?B?ei9yRUptdU5PbHVaWENJV256NnhPUnIwSE1WVFBVL3NwQzdlQjNDZ0FiUzhC?=
 =?utf-8?B?VmJmY0NVYU8wNmgwSU5DMmpjZGwwVVdFeDRldjZLVWR5MnhEaXd0OFkrN3Rz?=
 =?utf-8?B?dm9YZ2U3M0lOaDAzWnZEVU16SkxWTlg1cnRRa1pEQ09YYVZDaS9YRmJidHhY?=
 =?utf-8?B?c0NqVFRyUy9qbUVWanMvVC9iaHZESzFZN2ZvM1BGMlM1UjJBS1J1Y0xsM2Vm?=
 =?utf-8?B?Mk9vWDZCWVEyRE90Z2c2eUp1aFU0NkxCWm14T041Y20wcnF2cG82WFN5VWJV?=
 =?utf-8?B?bHRrNmRIajlzbUNvdSt2bVl2azlXdnpoaE5xcGtMSjkvcFZtSjFGemRUVE1B?=
 =?utf-8?B?M1V3M1VGRWVaajlxdndtWnl2bng4RjF2cUV4czZURTI2MnBUVTV6NXRndldJ?=
 =?utf-8?B?eUhodVBOQ0NHM3BJajZ0Z2t5R3RIUG9WY1dTN21Cdnl2Y1cwNklXc0phNVFq?=
 =?utf-8?B?UGc4aFBDdDBPWmk5dXRZNDJDOFdYUkJMSlVyZGhTVWtiTFhTTVVGTG1WTTN2?=
 =?utf-8?B?RlNONlpCb3BKMW82Tmh5dnRQRGdWak5CVHpvZTBPVTZmVHJzQzhCbGNISnVm?=
 =?utf-8?B?THhuRVdxcllXNktHZE5yZjFoUmhVcENySTZjMmJnRklMczJrMGZwd1p5VVBq?=
 =?utf-8?B?VVpzVGwwcElnK1FsOGtmNHpkZ25VWDhqMmZxSlBJT05kSGdhRDVGMWwxbEFD?=
 =?utf-8?B?VWN3b2poZ1d1LzREV1dnVi9wcExabDRNTlZTYUJwVGN6eVJrU3NCU2lwVkx3?=
 =?utf-8?B?SWhhZ1JwMGI3OHhmN3oxNjBJdHdnb1NIeFdvMmlOUGlFRm1CNk1VVlBvbGU3?=
 =?utf-8?B?TnVEUUR6dUJlTGxyZkJCVG5mQnBtc2FmTUYrY1lObC9Ub0dNR1M0V2xKOC95?=
 =?utf-8?B?anRhUmYvVUROd3VkNjEzcHRNSm9IeEp4dFZnZjRsZHhhdWZHbnc0UTRTMmg4?=
 =?utf-8?B?SmVpZGl0SjFvVjlOeHUvd2NGcC9WNkkvNnU0OGtiZEVQekxQVWQrSXpZR2ow?=
 =?utf-8?B?bmdGUkV4Q0JiaWUzWDJOMXFhL2NXY253THdtdEZoMk56YzdWT3ZSNmZ2WHJo?=
 =?utf-8?B?R29JaXZmN2Nhb2J6eHJMaTFaQ2crQ1hoSnRvV3BTcnVTTHdzQXVjM0pYd1Nl?=
 =?utf-8?B?VTE5dFcvUnA2di9vYXVIUUswSEdYbFVaWTBWYXU4VnpkUmpGMWlrRG1CMW1M?=
 =?utf-8?B?T3JFbUhrODNhekNySWVvT084R1BrVUFEUlFlZ3Q0L1Y4UmVXaGtZRXlpSFVR?=
 =?utf-8?B?ZE9BN0I2RDlIVW44K1EvTDBBNm5ZWGdPZWZZVytKUmEvdFR5SmhGMEVMQ3F6?=
 =?utf-8?B?N3VmWGZkUW8rSW1zdXpZdmNyWnlRdXhZOHhEK0REZVQ4MU9aYW14SDFtczdG?=
 =?utf-8?B?MWlpaTZDRWwwVDRjOEhuWjRaSDdObi96dUN3MWlHV0tpNG5JQi9IRjYrdUpM?=
 =?utf-8?B?bEg0aGtLY3pDcnhVTEdISEpKRC9xZCs1RUR5NXJPMVdNTnJFRDY1NGxicE5a?=
 =?utf-8?B?V0FydEFPOTNFMk9tK3k0SnNvUXkxYm40bDgwMWh3V1J2R2JLTVc4MW5NaEZw?=
 =?utf-8?B?TkM3TVprY3Z1aWhWMEhqNWpDejVhdXVJQW1Bd0FlZ2xudlN2alA2RXVsRXJO?=
 =?utf-8?B?SnFCaDFsMkJGK1VOd3RxR2E4UnZjQkpzMmF1ZjVUSnNYK1BKd2VFKzdlVlkw?=
 =?utf-8?B?cFZXU3NOZkt4cmIrdjJDTHJXZExxcmc4MDFYMGlzRUIwb3NqN2VSeW1wT25Q?=
 =?utf-8?B?bkI4UW5VNTgvaFBoV21QYVcwaDZiT0Exc1VoNFB1Y09IdUNxK08vN2RVWS9H?=
 =?utf-8?B?OStRMlJSSzFDU09wVktWTmhwYy9mNG1nMThQaFpVYzF2dFRiTzJNeG53VjNv?=
 =?utf-8?B?MEtvbHVMc0xRNWpKR29Pa3h1QVZnWVl5a3pPMlFMM0huY0JJdWcwWGdtOHVE?=
 =?utf-8?B?cXAwSlpFRWhnRlJ3NTh6Y3kvanBSekpQOFdJVllOMzRqNmRIR3prT1dnQWdn?=
 =?utf-8?B?bTAxcFBGSVowdHhXeXd4eUU2QU52NmZYTnlvUHZwbFB6TkxoT2Z1K1I4MlF2?=
 =?utf-8?B?djErcXd5OXdLOUpqMW1SZ1lrUVJITUpsNVp6TkVyVjBRR3hJTjkxYldDYjFo?=
 =?utf-8?B?b3NRTnZ1Rm94ODZaU3poc2hMODNKNnhUOEZLcW9hbnltY1pjc1pxbHRramVQ?=
 =?utf-8?B?MFZNTXFGUzNNR3dZaGVielF2YWFaUnc1ak9aejFEWEhQTS9nWHk1azM2VitR?=
 =?utf-8?Q?ER62ybez5gIyqiSwlQOx4Nu+RtK9L2JpbYpPQhrd+Up4u?=
X-MS-Exchange-AntiSpam-MessageData-1: zHr4dYR3QtCW/9gaMeh8YrvnKTYnsbWN1pY=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c2ae265-0905-4a11-bd14-08df561cfe6e
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:51:04.0679 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /pV+74abQtzXg1IiabUy1OAwP/6BbgnNDbS6XNGnHQh8AiOw+R9tnI16Y9HrgiZVLo74qc+UONO9n4l7PbhY0ToGspTkffdjd4EXLR2z6Vg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7034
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

Hi David,

On 12/8/26 11:25 PM, David Lechner wrote:
>> Engine support has been removed in OpenSSL 4.x, so this won't compile
>> anymore. Just guard the whole engine code and make it a stub for OpenSSL
>> versions without engine support.
>>
>> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
>> ---
>>   tools/binman/test/fit/dummy-rsa-engine.c | 6 ++++--
>>   1 file changed, 4 insertions(+), 2 deletions(-)
>>
>> diff --git a/tools/binman/test/fit/dummy-rsa-engine.c b/tools/binman/test/fit/dummy-rsa-engine.c
>> index d163e917a8b..083c5e7fa5a 100644
>> --- a/tools/binman/test/fit/dummy-rsa-engine.c
>> +++ b/tools/binman/test/fit/dummy-rsa-engine.c
>> @@ -6,9 +6,10 @@
>>    * OpenSSL can call it with 'dummy-rsa'. The only supported key_id is "dev".
>>    */
>>   
>> -#define OPENSSL_API_COMPAT 0x10101000L
>> +#include "../../../../include/u-boot/openssl-engine.h"
> 
> Can we avoid the relative include and just rely on the include path?
> 

Not easily:

diff --git a/tools/binman/test/Makefile b/tools/binman/test/Makefile
index 338d02c092e4..82b60b62646d 100644
--- a/tools/binman/test/Makefile
+++ b/tools/binman/test/Makefile
@@ -93,7 +93,7 @@ openssl-engine-supported: $(SRC)openssl-engine-supported.c
  	$(CC) -fPIC -o $@ $<

  dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c
-	$(CC) -fPIC -shared -lcrypto -lssl -o $@ $<
+	$(CC) -I $(SRC)../../../include -fPIC -shared -lcrypto -lssl -o $@ $<

  clean:
  	rm -f $(TARGETS)
diff --git a/tools/binman/test/fit/dummy-rsa-engine.c 
b/tools/binman/test/fit/dummy-rsa-engine.c
index 083c5e7fa5ab..b7ab1dd6dee3 100644
--- a/tools/binman/test/fit/dummy-rsa-engine.c
+++ b/tools/binman/test/fit/dummy-rsa-engine.c
@@ -6,7 +6,7 @@
   * OpenSSL can call it with 'dummy-rsa'. The only supported key_id is 
"dev".
   */

-#include "../../../../include/u-boot/openssl-engine.h"
+#include <u-boot/openssl-engine.h>

  #ifdef OSSL_ENGINE_SUPPORTED
  #define OPENSSL_API_COMPAT 0x10101000L

Gives me:

Error 2 running 'make -C /tmp/binmant.uvpoa2_b/elftest -f 
/home/qschulz/work/upstream/u-boot/tools/binman/test/Makefile 
SRC=/home/qschulz/work/upstream/u-boot/tools/binman/test/': /usr/bin/ld: 
warning: 
/home/qschulz/work/upstream/u-boot/tools/binman/test/embed_data.lds 
contains output sections; did you forget -T?
/usr/bin/ld: warning: u_boot_binman_embed has a LOAD segment with RWX 
permissions
/usr/bin/ld: warning: u_boot_binman_embed_sm has a LOAD segment with RWX 
permissions
/usr/bin/ld: warning: elf_sections has a LOAD segment with RWX permissions
/usr/bin/ld: warning: elf_sections_tee has a LOAD segment with RWX 
permissions
In file included from /usr/include/openssl/bn.h:20,
                  from /usr/include/openssl/engine.h:24,
                  from 
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/u-boot/openssl-engine.h:10,
                  from 
/home/qschulz/work/upstream/u-boot/tools/binman/test/fit/dummy-rsa-engine.c:9:
/usr/include/openssl/e_os2.h:261:9: error: unknown type name ‘int64_t’
   261 | typedef int64_t ossl_intmax_t;
       |         ^~~~~~~
/usr/include/openssl/e_os2.h:262:9: error: unknown type name ‘uint64_t’
   262 | typedef uint64_t ossl_uintmax_t;
       |         ^~~~~~~~
In file included from /usr/include/openssl/bn.h:22:
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/stdio.h:12:52: 
error: missing binary operator before token "("
    12 | #if !defined(CONFIG_XPL_BUILD) || CONFIG_IS_ENABLED(SERIAL)
       |                                                    ^
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/stdio.h:35:28: 
error: expected declaration specifiers or ‘...’ before numeric constant
    35 | static inline int __printf(1, 2) printf(const char *fmt, ...)
       |                            ^
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/stdio.h:35:31: 
error: expected declaration specifiers or ‘...’ before numeric constant
    35 | static inline int __printf(1, 2) printf(const char *fmt, ...)
       |                               ^
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/stdio.h:60:25: 
error: unknown type name ‘size_t’
    60 | int snprintf(char *buf, size_t size, const char *fmt, ...)
       |                         ^~~~~~
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/stdio.h:5:1: 
note: ‘size_t’ is defined in header ‘<stddef.h>’; did you forget to 
‘#include <stddef.h>’?
     4 | #include <stdarg.h>
   +++ |+#include <stddef.h>
     5 | #include <linux/compiler.h>
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/stdio.h:77:14: 
error: expected declaration specifiers or ‘...’ before numeric constant
    77 | int __printf(2, 3) fprintf(int file, const char *fmt, ...);
       |              ^
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/stdio.h:77:17: 
error: expected declaration specifiers or ‘...’ before numeric constant
    77 | int __printf(2, 3) fprintf(int file, const char *fmt, ...);
       |                 ^
In file included from 
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/linux/stddef.h:14,
                  from 
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/malloc.h:245,
                  from 
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/stdlib.h:9,
                  from /usr/include/openssl/crypto.h:25,
                  from /usr/include/openssl/bn.h:26:
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/linux/types.h:11:9: 
error: unknown type name ‘__kernel_dev_t’
    11 | typedef __kernel_dev_t          dev_t;
       |         ^~~~~~~~~~~~~~
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/linux/types.h:14:9: 
error: unknown type name ‘__kernel_nlink_t’
    14 | typedef __kernel_nlink_t        nlink_t;
       |         ^~~~~~~~~~~~~~~~
In file included from 
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/malloc.h:363:
/home/qschulz/work/upstream/u-boot/tools/binman/test/../../../include/linux/string.h:20:10: 
fatal error: asm/string.h: No such file or directory
    20 | #include <asm/string.h>
       |          ^~~~~~~~~~~~~~
compilation terminated.
make: *** 
[/home/qschulz/work/upstream/u-boot/tools/binman/test/Makefile:96: 
dummy-rsa-engine.so] Error 1

setUpClass (binman.ftest.TestFunctional) ... ERROR

======================================================================
ERROR: setUpClass (binman.ftest.TestFunctional)

Now why would a relative import fix all that, no clue.

>>   
>> -#include <openssl/engine.h>
>> +#ifdef OSSL_ENGINE_SUPPORTED
>> +#define OPENSSL_API_COMPAT 0x10101000L
>>   
>>   #define OPENSSL_SUPPRESS_DEPRECATED
> 
> 
> Don't we need these defines before the openssl include in order for them to take
> effect?
> 

yes, good catch. I will move them back before the #include.

Cheers,
Quentin
