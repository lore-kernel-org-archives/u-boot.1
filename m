Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B40606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 10:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J6rlM8Jj;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=llczCQU6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD1A060ABA;
	Tue, 15 Dec 2026 10:33:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yaGtrG856Olb; Tue, 15 Dec 2026 10:33:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA38460A9A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797330798;
	b=kGA1OStPXgrynFOw+9X2okRPxvg2VXHK80YEBBv4O3zPNxxGrDfBT9zm+8Oawimmy1H7
	 ZAbuyEWLLSr6FZ4QLQObNwW3TCitPQVVP3McGQKTsVB5lc5OBgfqpE0WocnwgLQ8WpzZF
	 OnDp7Jiw8PldkUzzKLxeHK3JLg+Og90NB595cNQCPPoIW3MgJ33UhL5+mnS1zkOxDlWwh
	 E7RtgkreSv/FX4R4VulPa0nVZTjbD/CQ3ja2L/jz0LN3lhmy8Wvc6LTIfvbYtjRK32IXe
	 RQMW3MInm+SkYFE4wuaHryxF+YTjdbdJmF7uQ8JsmxnAkaGiqhVaWlYrkyLeVs+JD0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797330798;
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
	bh=dxL5j279AJXHN5SzTcPW2Ag4Cck27H/01yHzuCJrcyU=;
	b=dVSLdJ11d3TAz31QqsDsFEP742cxkjd3uiq1ih3qx6qJ2sKpjpCibXN6hintYy72Z20C
	 KEBwW1BKTxi60yIWosNOa3m947R4WAj9GfDF0SeRhrh+ifTiwyq564pseFZtROFzs1DHZ
	 byduMCxtyZLl/ttAMUseAIY8/frOx08gkGlHVxVfOlLKY4rhi5H597wRsS8pw3r2BabZ9
	 0LnZ+61ZnJOf6mq2hJdNDQq6fUMMeL3h5Su8PAV0b1vjqz1Q8QEn3Fff+tn63p9Teo/IR
	 sqYNCs13cP0z0cGVkDlRN/Rmg22qIS32iD6gTwkfsLU/1/7rGsbAtT1oqhwObKekcIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797330798;
	bh=dxL5j279AJXHN5SzTcPW2Ag4Cck27H/01yHzuCJrcyU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J6rlM8JjlHgduXyzjDkfTXML7KSVklRPL2cNDuxAZDD8DdQjGo1JYL/dL6vdVUSEc
	 H5JFiyiKTAdqcQaMQ1tTYgfqAVb24XMhZ8vMslTYwfZF9bxToGcaYa6YfnVoW0W4g7
	 DO6x8hBAgITJyv/obAAid0pV3AjeYzSn49BSMR5TBN9cqxM18XK1cdYmULNDQOPr+9
	 nqR9kbpVowovkhE8gT2VscSylRiwWTmx73sfWvl5eygOHHiIJ99bBFi242MU0M2OfN
	 IcYUtJ7tX7oNxn2lOQCrAQjECRKL7zSibpv+PcfX++4eoxBJzip93UJmlHGdK7t8DL
	 z7Q3IwIRGpvIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA38460A9A;
	Tue, 15 Dec 2026 10:33:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A41B11BF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:33:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8A1714055F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:33:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FWu06sH4g-um for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 10:33:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6911A404F9
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=llczCQU6
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6911A404F9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dxL5j279AJXHN5SzTcPW2Ag4Cck27H/01yHzuCJrcyU=;
 b=llczCQU6p2bPfRUrOax2VEKU08mbN/EU43F6m68Waod09bMh/G95B3F8lq9yUemSxar9sCiz50q7QL1UQAICLn3DnkRQeVKDTZXAs1FAjuEqhKI9uK5J2JvP/1u2s+14hYMeFossd+6zZkL43l+v5s+PWvHE2LZmZPDVpSkw2HE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by VI0PR04MB12030.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 10:33:08 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:33:08 +0000
Message-ID: <4e5fafdd-8f1d-4c39-bb6e-006ed9ba1224@cherry.de>
Date: Tue, 15 Dec 2026 11:33:07 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/7] u_boot_pylib: gitutil: ignore log.showSignature in
 log_cmd()
To: Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
 <20261214-remove-patman-v2-1-6b57f86e3c0f@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261214-remove-patman-v2-1-6b57f86e3c0f@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIVP296CA0001.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:357::12) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|VI0PR04MB12030:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4684525e-8c2c-4dcf-a4bb-c4672afa386c
request-id: 263bf23a-a615-4a3b-262f-08df5a96cfac
X-MS-Office365-Filtering-Correlation-Id: 263bf23a-a615-4a3b-262f-08df5a96cfac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: sEfxk95BJ53sLsVvaRT1c6Lho2wngrFgDSF38YweeTI373GD+040F2LaR7UV0qAFhduFENOPaWf4vNFw0diVhUXhUyDN9xuzvy4HyBnBZBzyD9HFeJ+ESsv+VCuQn298aL30/OgypTFPPVwtiZzUFzv6mUyjEAI73wTSpKSPd3+graX/cYhlX69gtZl0ps1tP7CsxmYTbLlZ1qkZw79+2TEuhP9uyksAmdsrE59Q0BjhqNy3+OtmcBEe+jbZ6Yo/k59UkbKAHpGTo18TWhvXSf5NZobLS7cYTalSQwlZQY8n0ZsSwL1fMrOxX1gQBuVngTfg5yZ+OpvMkIjFSWOfmKr0g7x0+P4ujc3yJYzGyYa3geU77285PGNrqSc2obqBAyU78r9q7kZGxoeaNDPvaARExoE6mLPPvtr2H3+Br7SYSTPwC0y96kuA9FpXijwcDSgl5f/7B1h/jIHlYw/zUicTGWO6JBmW1+XXXlA4zjXCKNq1S8CZYmDVfHvRNiSJTyiorl9ob3QDmsDB7aMPbF+VlsM46MuJXQud7K0yIeklQle0+u7BvSo+giDTPfQ+sxNYoIO2SJX8ODSA76WqdWyykRTKNQt6JfQItPVe+nWpJ3RfbqgUgTCa4rCgJRgUCV48afX7FFZMbRzzBtoLzjlAQ2a7ldqDA815uFS+pCk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEtlaFUxc3RCZnhGcDQ1U01LMmVZejA2YVV5dkZ1SXN6aU5tWjhhTk1oQVNz?=
 =?utf-8?B?MDUxRy9lenpYc2hrWFRuMEdtS21XTFBEdHlLS1NCd0dRaENnS25QeER6SXI0?=
 =?utf-8?B?bmlVYTlHYm1Bdk9BdDdPTCttK0tablY1VTVrRXFRNFRJTjF2Mm0rbHh5RDFj?=
 =?utf-8?B?OG1xcU05UUlmODVicTYzM1lNWksrQ0FCa1dWUTQ1VnorNGlQbW45VlI3NVFB?=
 =?utf-8?B?NEJBb0psZ1lpa3o2SHFFdzNkNTh5UFU3cFB3Zm1MSVUwM2Q2c0VTNVpvVlBX?=
 =?utf-8?B?R1VmVm9JeFVuZVpBQ2MzNXZPYUF1YmRac3lYYytLWUlWUVN5K1Rham93K1pl?=
 =?utf-8?B?ZG1Vd055WDE2djRiNlpTMDdpeS92OHRUVUJ4YlJteFRhWlV5NVdkWjBCYWd3?=
 =?utf-8?B?WFJDdTVGdkRYTTJuQm9xQlZoekRhU0xBdTN3bERkWXJxMXp5Z0VabXhYVXVV?=
 =?utf-8?B?ZHVGMjBadFJONW13QWJ6cERzL2c4UU96dnEwcnpBdzBXWWQxUXBWd2QyQW9R?=
 =?utf-8?B?N1RNWEk3M2cxODBiTUZ5ZVVoeUN0Z2xIN05lYW9jVWJiWW1lVlBENFhyWkJ0?=
 =?utf-8?B?TCtaT20rMHZXM3VONFZIejVqOXZncFpPSzVVcUdhOVBRc1VUODUrODE5NjBl?=
 =?utf-8?B?Zkgzb2gxUTNKQjBMUVdHZXZ5VEM5OUl6UHB5dXgybGhtQ05yVHM4SittSFZ5?=
 =?utf-8?B?bEFyV1F5NEdGQkJIYnJLeHd5OUZybTMvQWhwemtmL0hDaDhiQmF6Wmlud0Zu?=
 =?utf-8?B?M3QrNkpDTXhBUlZvMTYyMmVRSUtnY1dGY0lGd2l1MDdXV3lvL2NpUVhxb1hE?=
 =?utf-8?B?cGZMR1VDUk93Q1pUZ214Qm9wUW9jblZIZGgyMDErQ3hjUWxqb3IyMEx3YTBl?=
 =?utf-8?B?Q2hBSzArdVorYXhnR1FRSUY0SjN6N2pUank2MWhXbXBVSGxNTGtzQytzRkZn?=
 =?utf-8?B?YlJ1eGxOSmdNVEZmNVB2ODhXSFFubTlOWXRiamI1azArUjAvVnBNNm5xZkZu?=
 =?utf-8?B?ajltYitJZWM2OUVRZUNqV0gvUkRYT0lqUTZPNnlGVkwvQ251TFpreFVnNXNs?=
 =?utf-8?B?KzdBejczaDEvb3dGUzhIVW5MTnhDMzloVUltY1pRSjdqRWNvc0daQ0s2M2kr?=
 =?utf-8?B?cmM0VlQ0OXJOM3kvVnUyRW1VUVI2OXNrTkw0VVhHNnpNRUFOdDJzK1Q1d3Jk?=
 =?utf-8?B?b2NVcmdUb1FaRm4wL2JIMXd3RU55aEZEalduQ0tFazR3QkV4Y0hzcmJRYkUr?=
 =?utf-8?B?QXQ2V2NrdnNIanhqRWdTRi81MjVuVDQ2L2xkNWhIbFo5TXlCR3Vyem5IdS9U?=
 =?utf-8?B?MkZsZWpRY0NEVkRCRDZLNSt2MTJyS0trTW5GL2JSazg3NXRhckhKR2ZNS3lk?=
 =?utf-8?B?UnFYQWMvY2RxS08vSlRsajk2eDFDWlB3NmNUdXBwOTJhc1JyZEhYdXVsTExE?=
 =?utf-8?B?czBqVkU5VEVFQmpWMC9uYmkvMDh2L3NUdGlvM1lqR3ZvMTVFSVF6Y2Rid2R4?=
 =?utf-8?B?eFRnOExnWjI5V1dRcGRnNkQxcEhoOTgyY2ZLZEF1TWZXbG5HR3N0M1VKZzhU?=
 =?utf-8?B?dm9rbzFmRnYxam5CcUZsRENYN0N0ZExVOXpMNjg1MWJ6SlZCRzhoeHgweHFn?=
 =?utf-8?B?Umx0Q1cwS0VIZmJ6bmx1R0V2aFc5TFRDNGN1TXY0NkRHNDlhdXRJZDFrZFA1?=
 =?utf-8?B?N0g5Y3pZYWFTMzFrTmxhU2VGOCtUQ2EvNUo3UjdJb2x4S2U2UFFpNUpmdWtX?=
 =?utf-8?B?L2xEKzBRZWJRRzFFSVMzKzg4cFEvUnNZUHIrN2ZzZmRGRVgwR1pBN3U5ekFs?=
 =?utf-8?B?dEI1REdURUZtVjJ3VWpDdnQxMDNidjViMDUvdTV3WnFHcXlkcC9XTmUzNTRS?=
 =?utf-8?B?R01IUUtieUVrYkM5WmJBQnNhZU1QdmRwbGN1cGxEUDdMT0M1ejhoZnZ6S3VK?=
 =?utf-8?B?SVdMSndLMGJ0bzNBalYvWVd5dUtWRHExZE9MS29lczlaR1ovVjlyYWZUamNV?=
 =?utf-8?B?d2VRbDEyRnR6N1FwcEFPYnpjbUdRcEVWK1crMFNGbTdlcGNIR28za0NrQzZj?=
 =?utf-8?B?di9kWGZMZkhoL3BpLzBGbDFmbmJiYmtzelhnWmZFTkNFNnExYXp5bFZONjRx?=
 =?utf-8?B?cDd1UlFUbUU5SkNNRWh1djhleVN0d2dmaTBtNjNZeGpOWU5rSzNKaHBpd2kz?=
 =?utf-8?B?Qmo3NnRhbkh0bFVsZm12SjlMbHRxeG9uU3A5YVBOaFVlb3NHWjRBRDlPemsw?=
 =?utf-8?B?WnlTbmtCWVRuM1hOUGR6bUdsWFdZQ21ILzhwbUt2SmIvMTFoZ2F3eFN4N2tv?=
 =?utf-8?B?RHpzcUoraGdwcVZoTS9FeGEybGpvbGxhTGI0V3REWW9Nb010VmNFdz09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 263bf23a-a615-4a3b-262f-08df5a96cfac
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:33:08.7080 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L/VxudMry7rYw88C1v1oDm8ud6qv3jdQZdw1t3Z+Z17pqSQhoWQA5/TAd+0oQI1zAPpHWAADdwiGzxYGokziKKvY+f2FXWzPbdn+z2wyBSU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12030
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

Hi Guillaume,

On 12/14/26 8:48 PM, Guillaume La Roque wrote:
> With log.showSignature set, git log prints gpg output for signed
> commits, so the helpers counting 'git log --oneline' lines return too
> many commits and buildman builds commits below the upstream. No
> caller wants that output, so always pass --no-show-signature.
> 
> Suggested-by: Quentin Schulz <quentin.schulz@cherry.de>

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

Suggestion below.

> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   tools/buildman/func_test.py   | 5 +++--
>   tools/u_boot_pylib/gitutil.py | 2 +-
>   2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/tools/buildman/func_test.py b/tools/buildman/func_test.py
> index fce615ba8b83..b369002d4c3b 100644
> --- a/tools/buildman/func_test.py
> +++ b/tools/buildman/func_test.py
> @@ -301,9 +301,10 @@ class TestFunctional(unittest.TestCase):
>               return command.CommandResult(return_code=0)
>           elif args[-1] == 'upstream/master..%s' % self._test_branch:
>               return command.CommandResult(return_code=0, stdout=commit_shortlog)
> -        elif args[:3] == ['--no-color', '--no-decorate', '--reverse']:
> +        elif args[:4] == ['--no-color', '--no-show-signature', '--no-decorate',
> +                          '--reverse']:
>               if args[-1] == self._test_branch:
> -                count = int(args[3][2:])
> +                count = int(args[4][2:])
>                   return command.CommandResult(return_code=0,
>                                               stdout=''.join(commit_log[:count]))
>   
> diff --git a/tools/u_boot_pylib/gitutil.py b/tools/u_boot_pylib/gitutil.py
> index 59688aa71476..80a41adfdcac 100644
> --- a/tools/u_boot_pylib/gitutil.py
> +++ b/tools/u_boot_pylib/gitutil.py
> @@ -32,7 +32,7 @@ def log_cmd(commit_range, git_dir=None, oneline=False, reverse=False,
>       cmd = ['git']
>       if git_dir:
>           cmd += ['--git-dir', git_dir]

suggestion: how about moving logic to here

with:

cmd += ['-c', 'log.showSignature=false']

(NOT TESTED) so we don't have to check for its presence in func_test.py 
(like we already do not do for --no-pager for example).

Cheers,
Quentin

> -    cmd += ['--no-pager', 'log', '--no-color']
> +    cmd += ['--no-pager', 'log', '--no-color', '--no-show-signature']
>       if oneline:
>           cmd.append('--oneline')
>       if USE_NO_DECORATE and not decorate:
> 
