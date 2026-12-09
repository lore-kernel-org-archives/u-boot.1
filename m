Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857FE606A335
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 17:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T2julim4;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=ga8wNmMe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CEFD605E5;
	Wed,  9 Dec 2026 17:44:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6scvXY8kCPEx; Wed,  9 Dec 2026 17:44:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6F7E16069B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796838269;
	b=sHgwadiPMO/xE+d/wQmmD5qeZkKAwdgrxo3HnHg3rXezciHKosnXz7G3vyS7jT50RDGc
	 +42rf2aj8SvwAL0CAX2u4BYaUImybWzyrQ/LUfJ641tm75beuaBcn77OkoDHOdjWF0gz9
	 OXTxA7nLTqpwdnjdWFIr+eS/W/suZOhjUYnTEXU+CLNjfxbVrKkICebufEFVJyGwUDv4/
	 Q8Fnx1ZAv35sX9C0OWWuQbtVratR42fm+12Dwcqfth/VbZ0mQjG2Z4c6lXhtpXF9blNMr
	 kyGyRrjyHw7oJUK0gbL57b8QxazCbs5pQwaqwXYZu/qQEei4ln6Ih/qZaEvEhvBKYmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796838269;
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
	bh=xZn3j52tY9yKpGWJbdBKKOho5BdMc2VHZstnZX/DTQg=;
	b=ii435Y4q0UMcN1a8V5V+xXRyf4G0s8yEH6kbN6aEQEyU967tzYUIH02pEIRzVwj3lbDf
	 R0Lfv0PZpks7YqNIXaLWNwg183cjGUvHvT6k4nz71wym5+XCIp3xzNJZiJvbBFshd+NPO
	 eGsHcnNWbRU3WselgvPy9PXOZwTaCJpv3ZPe38MF639PaPX+dywARjcpRaL5kwJ3JTtvD
	 4Sb+cWgHo/BwbSHcLza0oiBago/BEwTg+aTyrUCkf6FqlCsCuIPVyWAdFJeskzsEy+cdl
	 GptupBeNK4giBtbBZ0UkWR4vJ1zrJZHdqMokJxI1/RhGP5udrosj/57+bjHL2RLtCww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796838269;
	bh=xZn3j52tY9yKpGWJbdBKKOho5BdMc2VHZstnZX/DTQg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T2julim4wNI7ZIWImhBJ8CDaFdq62XNurrXb9UFVrkaxik5NsPS2pwTYyhjhLSOb+
	 w8daJ8yiqvd3olnc16KAPecrVQPzIK8XTuBGN1KcY/Ggb2S6lUkkP7sureId//euI+
	 bfJyqSqh74vhvzv29hwfdViv/NkYIj7jGkUXxy1PgXN7OqXcmqOdCwW3O42p1w3ohk
	 jyaaCERXOxkhuLkWq+tmBI4ImjndAlwG5G6el7p0/55kZTnVs/qI2HBeMnPlEk4s36
	 JGBnmGtY97lFgv7xy374KWAjplf7bZyzo5NWaoKmmQ35Viv7JpHJQ5B6o3I0q4ls7G
	 a2rGyh76RPMnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F7E16069B;
	Wed,  9 Dec 2026 17:44:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 62088317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:44:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4834140359
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:44:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J6uFN3kqlizo for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 17:44:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F39A640352
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=ga8wNmMe
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F39A640352
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xZn3j52tY9yKpGWJbdBKKOho5BdMc2VHZstnZX/DTQg=;
 b=ga8wNmMesyYY8jSG6TDvGlS2Q1TCrc6r4qbYsosG3+FDTfV9S2775TrMsDP6YlySz7DDwP27MImzSwniQQH8xGQE346HMmP82EwjjCKAsrIT7m7Iq5FOxoHOBawNkKwbi+KRvz1uunabYxdPdo72BhhPCR2lm2wbRschhAZkeu0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by GV1PR04MB9516.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 17:44:17 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 17:44:17 +0000
Message-ID: <465c0dfe-9872-4944-bd35-51c61fed5df9@cherry.de>
Date: Wed, 9 Dec 2026 18:44:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/5] lib: rsa: drop support for engines when OpenSSL
 doesn't support them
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
 <20261204-openssl-no-engine-v2-2-b93d0d3f1986@cherry.de>
 <179676875089.2112139.13837870491482939281.b4-review@b4>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <179676875089.2112139.13837870491482939281.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR06CA0198.eurprd06.prod.outlook.com
 (2603:10a6:802:2c::19) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|GV1PR04MB9516:EE_
X-MS-PublicTrafficType: Email
client-request-id: bec3a00d-be7b-4ce3-8f3a-14c851d41e68
request-id: 0a68a9b7-68ff-4e63-bc90-08df561c0c07
X-MS-Office365-Filtering-Correlation-Id: 0a68a9b7-68ff-4e63-bc90-08df561c0c07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|10070799003|366016|23010399003|7416014|10067099003|261022105027099003|261102123227099003|56012099006|4143699003|261022075727099003|261026121527099003|5023799004|261028144727099003|11063799006|261009223027099003|261026140227099003|261021121427099003|22082099003|6133799003|261021123027099003|18002099003;
X-Microsoft-Antispam-Message-Info: /9ZkqYX0lLpAszHXmjQbMJpDY1p3TDEXF0UL+UTG8HRWMDwTaYoKV7kinTQvrfRBu3zOq8a8w9GClX4lfb63hdB03dWmi47i2LTUyt3MZ0x3Ax1sRYogbhanlZZgpY46G09VHRaLf1DgoFtHhB63EuyVYwpZvNCrKr1lUnRyosl0+Zpwv/ctbQhIpY8Yr91ELabinUBWtN9e/u9ULRlXZt3w6p5Pmsn5ZQ1QUcLGEwlvElu7EPL7Nwf+cLda4ztQQJP+LVvmeyjWV7ED/R/DkoiKxukYY5BHkqRNU3kZnCIN/MgrT0MTWcDrDaQ8LEuCRcAvdv9PaWuVewuYg61XThspSkQDHSyNblZaHVu7uy7+kJEy7rwqq9JyMdLDNw9EGOtX7K/6R0crwcnDjLpmjzjuZ9vwryJbvUrs7QBkZDsFORXzsx8fngnGo3zit5jlxAdlfvvwOY1e+R7AIfUkMCJR4AKbBo1y9VTETGcma1S7T/2lI2zEzcfHT3HNfn49sTc0etglLQTj4HSY5nST/m//5lub0zXUrB76QsaEu26cf1TPIv0zdgTNSPxqNU5TCLXen9gOJyHNsKuAqCMq4Rg53d3vIu5Z3KAelwqiFS6IVXC1y/72AguVuDi8585wQOYNlGVY0EWz0g2faLobzv9mMOSMpGwUEi/ADDEUPd4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(10070799003)(366016)(23010399003)(7416014)(10067099003)(261022105027099003)(261102123227099003)(56012099006)(4143699003)(261022075727099003)(261026121527099003)(5023799004)(261028144727099003)(11063799006)(261009223027099003)(261026140227099003)(261021121427099003)(22082099003)(6133799003)(261021123027099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NE51K1h5Vk9oRjlYa0lBN0pDV1cyaGwxUDdnNVA1L3JOSmRVWktVUVdNekt5?=
 =?utf-8?B?R3lpazJwUlJnbG82NEVZN0l0eG5hdUYyc29yQjd0UzlTQWZQdmFLWDZrVzRZ?=
 =?utf-8?B?WVVGcW8yQnRYR1N1M2IzSTIvelV1T3htUTZzb0ZTQ2NpRDF1UDVnRGw4SVl4?=
 =?utf-8?B?TStFOVpMUHRPZHRjbyszTnJpOXJ3aGJNMlBBNUllaDFBdzIwODZjazg4TTE3?=
 =?utf-8?B?YUhyTFR0NWFzRGZ1RjhmY1phNUlmOEo1VHpGQ1ZzNU1rYVBMU3E2WW1BbURC?=
 =?utf-8?B?OGNkWFZWeDlMOG5LeSt2eVZtaytsbGdBYjFOTUcyeDc4TTNFZmNWN3h1Y3RE?=
 =?utf-8?B?cEl5NHF6c1djcnZkWnI2Y2Raeks5WGVkYWdydnZRQlNmM2t4QkZkeUk2RzhF?=
 =?utf-8?B?VStGZnkyMmlwRUpFV3FYTURuTjZGMlJyd2FBclVhQVRCSi9UODRoSmgyMXU4?=
 =?utf-8?B?WVM2eUtMSWdIZDFJWkw1WmZPby9kWTRLWUhlWkkyMG0rSC95YnlwSHk2Y3BH?=
 =?utf-8?B?b01VRUtvMTBpSVMxUnQ3c25MQjNUbGZvOHdleHoycFVIK2FGUzJiN0dpb2Mz?=
 =?utf-8?B?eGdBTmpnTDhSNXVoeWJKbXVGR3dZaklXaVRtaEdicWpZdUQwQ3NQQTZoeVh0?=
 =?utf-8?B?MFZJSTZNRUc1SU5iTTZHRStkZ2gydTJ0MGRqcGJsRmhBQzhpUGNLQUc2KzAz?=
 =?utf-8?B?SForUnVkd1RNYkNzYXo2a1ZuMkdqd09Lbno1Qld6MnR2SFptT29TVVpNZzF1?=
 =?utf-8?B?ZGhGSTVLbXN1TFFqTWp5LytlZGVoclRnWm1IZ2FSQnh2ZWpFekUrS2RJWk1a?=
 =?utf-8?B?UjZWd0FsL0VadlBaNG85TGtTVUYyb2RLbStSTFJTWStnQ2pUL0s4MmkrTVpP?=
 =?utf-8?B?bE5TQU5qakNueWpNVFpQNDJycVpZQnNQTHRSZXdVYVRhd3RHR0hUZDV1bk1I?=
 =?utf-8?B?cVdTNTRTeDMvay9QRHpkaEVVc2U1dWk1Vk9od2llSVFyc2M2NC9NK1pXN3VX?=
 =?utf-8?B?cVkvY3kxN2VwbzVScEZkQk9JWWdiR3pSUjBOWW1xbVlWWmxmbkE0RUd5VEdB?=
 =?utf-8?B?eG44S1ZJdjZvb0U5UTN0ZjM1Y3JQQ0w0NkNpU01Yc1pycVIva1gzSHNaTjBp?=
 =?utf-8?B?Wk8rb29LamhBU1R4cEhvejdJSlh1dXl4R3oyYVlvam9MN3BOMDY2YTBKSnN2?=
 =?utf-8?B?eFRUUEo5TjJxTGlKS0xUOWNNZ1hOUU9objFwcFpsdzNib2l0NU9TZlZKNktE?=
 =?utf-8?B?OEdJLzZkbHN6ekF5VVlXRkwrcEwzaVFLSU9UaUIrclV6SUFqTHpFUEczVFRh?=
 =?utf-8?B?SkhxQ2l6VEtsMkI3cjJmM1VhaENIVG55cXVnRThXeHdQUkJUanFORFNPSVhB?=
 =?utf-8?B?K3MyZzlRa1paMnJvcU51TU5JejJvNHpJYzVXWjVuZ2I1K0pMUFMrMHQ3WmZO?=
 =?utf-8?B?NlNyYzFJRllmWmVTQTdrRW5wUE5BWW96L0NKVTh3VFRVWXkwa2kxOFdpaTBp?=
 =?utf-8?B?b0JUcHc1T3phUU5Wb0Zwb3ZCT0NCTUdFNzdTQ0VuTlhyQzJYVTV6MTRGTDc5?=
 =?utf-8?B?ZXlHSFNuSjAxRDJYOERyWFBQcmxNRnNVWGFmMVF2cG9Wd1ViNUcwYkZOWkdv?=
 =?utf-8?B?bGhVODE5cTlpLzc2ZjhvUHlQV3RLalRlSHVWSjNVR3FOMEZhdUpkVDZtWGN1?=
 =?utf-8?B?VFpDdUI5b0xQUFVuWFFxd0xLRGZJZW15d1o5L0o2QVoyeGUwWTVRM2pQUEti?=
 =?utf-8?B?eklLV28yRWErVHJyNUtMSzFoVU5JNTRJMi9BWit1Z1VUOXRMQURJaEtDby9r?=
 =?utf-8?B?RzNnODdxYjd3MTZBeDB5T2g3M0kzQ3VVVm9YbmcrYkt0OWl0Um1CZ1Ivd1FD?=
 =?utf-8?B?bGo4YitRSEhaakZZbDFDMkJrWGRENkUrVHErK0k4VVc3dDUwR2VMc2lOQThC?=
 =?utf-8?B?VTNJUVg3Y0tqRDB5amlpV0Z5RmduNCtsSGdKSTdWMWVUcWZlS3lSZHdjekFU?=
 =?utf-8?B?MEJodXphbkZ4VVJPWnMrUHFvZTkxYkNFTEg3QjF5M0V0U284allBSDJmM1RR?=
 =?utf-8?B?c292aUU5U2Exd2dBUVNiRHkxZGF4OEdMNFdYNmkraE5UZ20vYlo4WitDWSt6?=
 =?utf-8?B?dUxQSjVLakNHR0Vpc3VHcjBhampJMTYrdTQyTGpPTWRqN2hkL0haYWpER3Z6?=
 =?utf-8?B?eWVsNUdxL2J4Vi8vYUZKbzNPL2tJTE5ZYjREUWl1Z20xOFRnRmlsUFJlTnBz?=
 =?utf-8?B?b3BPMFRyY3pBNVJrYTBpZW9mMUhhQ1ZobnV4NllkU216dWw0VVBiN3dWRTNL?=
 =?utf-8?B?ZXVVMTc3dXdqdWpWd241TTZlbVRmQ1RSaEIyOEFrd2JqM2MzU1NRV2NCK29s?=
 =?utf-8?Q?6ZWD9nCw6xjncl3YPPwoD9LrPyfgAEmkiNDlsi9ehgxBc?=
X-MS-Exchange-AntiSpam-MessageData-1: OVc5KL0r69NozbXv2P5AbttmrUnIAaX5WBo=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a68a9b7-68ff-4e63-bc90-08df561c0c07
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:44:17.3499 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QkzTlhR6FfHaTMe/EnSTPvLsXuaTaY23McpavaErofasXPuqAM9f1X1EmjvN2liU8Tv6/+CUpGYHcKbuCNRBUpbuCLrShk3Yexp7Y5+VH2M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9516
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 11:25 PM, David Lechner wrote:
>> OpenSSL 4.x has dropped support for OpenSSL engines in favour of
>> providers.
>>
> 
> ...
> 
>>   include/u-boot/openssl-engine.h | 12 ++++++++++++
>>   lib/rsa/rsa-sign.c              | 21 ++++++++++++++++++++-
>>   2 files changed, 32 insertions(+), 1 deletion(-)
>>
>> diff --git a/include/u-boot/openssl-engine.h b/include/u-boot/openssl-engine.h
>> new file mode 100644
>> index 00000000000..ea9a5171d98
>> --- /dev/null
>> +++ b/include/u-boot/openssl-engine.h
>> @@ -0,0 +1,12 @@
>> +/* SPDX-License-Identifier: GPL-2.0+ */
>> +#ifndef __U_BOOT_OPENSSL_ENGINE_H__
>> +#define __U_BOOT_OPENSSL_ENGINE_H__
>> +
>> +#include <openssl/opensslconf.h>
>> +
>> +#if OPENSSL_VERSION_NUMBER < 0x40000000L && \
>> +	!defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
> 
> Is OPENSSL_NO_ENGINE not enough on it's own? OPENSSL_NO_DEPRECATED_3_0 seems
> redundant.
> 

The idea was if a user has an OpenSSL compiled with engine support, and 
wants to prepare for when they won't have that (e.g. OpenSSL 4.x), then 
they can set OPENSSL_NO_DEPRECATED_3_0 globally and not have to look for 
other individual constants to define (such as OPENSSL_NO_ENGINE). I'm 
not sure whether that's possible as naively adding 
HOSTCFLAGS="-DOPENSSL_NO_DEPRECATED_3_0" (and the same to HOSTLDFLAGS 
which seems to be the one that adds it to the cc command for the various 
tools/ binaries) to my make command didn't fail building rsa-sign.o (and 
tools depending on it) once I had removed the appropriate !defined().

See 
https://github.com/openssl/openssl/blob/openssl-3.5/include/openssl/engine.h. 
You could NOT have OPENSSL_NO_ENGINE but OPENSSL_NO_DEPRECATED_3_0, in 
which case engine support should still not be enabled. Now, you cannot 
actually do that when compiling OpenSSL, because of 
https://github.com/openssl/openssl/blob/openssl-3.5/Configure#L722 which 
maps no-deprecated-3.0 to no-engine (at least, that's my quick reading 
of the script).

I'm fine with removing it, we can always add it later on once someone 
complains about this not working on their setup.

Cheers,
Quentin
