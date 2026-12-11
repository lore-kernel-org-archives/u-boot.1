Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943B5606A329
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JwYjsR4y;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=WxwBSLLx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F335281EB4;
	Sat, 12 Dec 2026 07:02:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XRx33nmg6214; Sat, 12 Dec 2026 07:02:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E417B8114C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058951;
	b=MPJ0LYere9Fcz7uNENlszTM2ugxTrTgvgDBVTACCnKnY/bZP8xQ4a8PHakVOFV4Id/88
	 IjLVVapRPsz0QbR55QxyNtoeh3yqtfHU39vDkFHifxOFYA3biI6kjxftU+Av5XmM6WJzM
	 pXR/vhSIpWxPB/GaB/4wjr7Y4CJdOAEccb5wz8pKdD6YOgmmlRbpKXrFjR7uOxFXzQ7Bz
	 Wl8fC7cPSO01b0/azvRqTKr296FUYeMjiPc2zdsMQDBpiLHZxZZ3amyzFAU2hVDhFq/RB
	 oHPbBL1JXz99KGgH1VQ999PCGfrljkH4Ynnvi1cuQNX4ci4WVQNLGVfFZ5RXOTlLS+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058951;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0rCvdoRSTznFLoYQ1YXpQfFf9RjpQM1Wrccj9iMs3lg=;
	b=o6l8xzio50+klP8/fpqPbjZthzylumW9uxLfCsco7ft0rTCz5CgD3nN6uy8cooq4nIfQ
	 CWU3f6RVblekWAmF/BtoCsFbfrH6xyKD7M3dhQZLndS3Rz5mtRY7MCMfK2EtqhayiMWJG
	 wgg2q+P7kt6HfjjV8TX9FCOAWnZWWM3AO+GeTkpnlBNvZwlSiSGe5sWqVCf/WeNeXfJS5
	 PWq+OKvTLDV8SKoQw+RXKpXbJMHZDwbyiA+e1Q12J5osxA13z1c/wceV1F/InMyFYWSzS
	 OHJgkfJ7DJwdUWCyVrB8jnLK05VpScg2VxsBHzdu24etRzlJ801GIFt8/LtQq24V6Aw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058951;
	bh=0rCvdoRSTznFLoYQ1YXpQfFf9RjpQM1Wrccj9iMs3lg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JwYjsR4yAokudm51Y2gS4tvdZ7WvPfPUkX3ndRb5wfzRk/Tn8RZSBvtYFNUkNQrag
	 PbGvSa2XOB4OdAFJLAA96ah9TFIan//9etaCjuEqU39yeMcSCeRZe7gzZgqJ1lKXEz
	 sCD8LyECTcrDP6QxLTsR7cAOvp0UNnIqBxrF/YHEoBD8ZQTsH2JFWuGj7iMyxSSz1b
	 KA/LEoHTzsq3A7656eQrslrNC0agK23me4ZpZfrzJLA2iFsX5n5NOF4AbrUUauu3v9
	 rKenxSZA6QHwI39/Q+ccRYY6xU7CHaQ2k+kE/Wxs536l3UW3EZKXpDbGc5c13/S3o9
	 Zcx9F/Yco9kMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E417B8114C;
	Sat, 12 Dec 2026 07:02:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CB05136A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:41:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B11C46061D
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:41:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ggeY-3Ngxcor for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 17:41:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 45F9960616
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=WxwBSLLx
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 45F9960616
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0rCvdoRSTznFLoYQ1YXpQfFf9RjpQM1Wrccj9iMs3lg=;
 b=WxwBSLLxNYPLP8HvgiL6mQJ22mCO8n2zZuhK0UDIc9gGk1KhfRER0mC2GG/VLhBMMhmPZEmb1zE4MVkgSWFMj6IMQ+Jrqi8BOzFDauFQw/FU5K9JY9ZkJLu2AsLbm3uW1+AAZrhQ3z9D4GaTp/EqueCt8pYlooYgvnEGcpyjI+Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by VI1PR04MB6784.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 17:41:42 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 17:41:42 +0000
Message-ID: <96b4a139-66b4-466a-ac82-cf6238b8a2a7@cherry.de>
Date: Fri, 11 Dec 2026 18:41:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] rockchip: Share one default env memory layout
 between common-stack SoCs
To: Alexey Charkov <alchark@flipper.net>, Jonas Karlman <jonas@kwiboo.se>,
 Kever Yang <kever.yang@rock-chips.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Coia Prant <coiaprant@gmail.com>, Chris Morgan <macromorgan@hotmail.com>,
 Frank Wunderlich <frank-w@public-files.de>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Andy Yan <andyshrk@163.com>,
 Liangbin Lian <jjm2473@gmail.com>, Joseph Chen <chenjh@rock-chips.com>,
 Tianling Shen <cnsztl@gmail.com>,
 Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>,
 Chukun Pan <amadeus@jmu.edu.cn>, Klaus Goger <klaus.goger@cherry.de>,
 Heiko Stuebner <heiko.stuebner@cherry.de>, Nick Xie <nick@khadas.com>,
 Jiehui He <jiehui.he@foxmail.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Peter Robinson <pbrobinson@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>, John Clark <inindev@gmail.com>,
 Deepak Das <deepakdas.linux@gmail.com>, Alexandre Vicenzi <linux@alxd.me>,
 David Bauer <mail@david-bauer.net>, Xiaobo Tian <peterwillcn@gmail.com>,
 Sebastian Kropatsch <seb-dev@mail.de>, Ilya Katsnelson <me@0upti.me>,
 Niu Zhihong <zhihong@nzhnb.com>, Suniel Mahesh <sunil@amarulasolutions.com>,
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>,
 Tom Fitzhenry <tom@tom-fitzhenry.me.uk>, Loic Devulder <ldevulder@suse.com>,
 Chen-Yu Tsai <wens@kernel.org>, Levin Du <djw@t-chip.com.cn>,
 Fabio Estevam <festevam@nabladev.com>, Akash Gajjar
 <gajjar04akash@gmail.com>, Maxim Moskalets <maximmosk4@gmail.com>,
 FUKAUMI Naoki <naoki@radxa.com>,
 Christopher Obbard <chris.obbard@oss.qualcomm.com>,
 Banglang Huang <banglang.huang@foxmail.com>,
 Eugen Hristev <ehristev@kernel.org>,
 "Matwey V. Kornilov" <matwey.kornilov@gmail.com>,
 Jianfeng Liu <liujianfeng1994@gmail.com>, Lin Huang <hl@rock-chips.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Elon Zhang <zhangzj@rock-chips.com>, Joshua Riek <jjriek@verizon.net>,
 Johan Jonker <jbx6244@gmail.com>, Torsten Duwe <duwe@lst.de>,
 Heiko Stuebner <heiko@sntech.de>
References: <20261023-rk3576-load-addr-v2-0-d2a42a1e90df@flipper.net>
 <20261023-rk3576-load-addr-v2-3-d2a42a1e90df@flipper.net>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261023-rk3576-load-addr-v2-3-d2a42a1e90df@flipper.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIVP296CA0126.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:358::16) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|VI1PR04MB6784:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9650b06d-1e7c-4459-a845-992b69a0c419
request-id: 24affdf7-8c77-4652-c2bd-08df57ae049a
X-MS-Office365-Filtering-Correlation-Id: 24affdf7-8c77-4652-c2bd-08df57ae049a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|366016|23010399003|1800799024|376014|7416014|4143699003|56012099006|5023799004|11063799006|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261021121427099003|261022113327099003|261009223027099003|261022105027099003|261022115727099003|261022075727099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: MgUFY669/aIj76KPZsW1b01AZu0E4QZjww/J4ARnqnhQIUaGlqO01LZC21kA2HUI5rSEYQlvt9xilLam0Zzw2zBdZk/XCzt8Hc93NM9Z+mN/dbColBfPD+cwKH+H0FWGm99rdpk97EO1g9WyfUgsA4oVk5Dxwa5l3KUzpWGOO1kpxeyknhrvVZcQqfrIpDu2A9RpWsBosnKOApU79orAzw3fqCurLl104YpfOdXafkgv6wDyWffAq4NXpAo4Lqm1rUN5n6HioCMghUW4Ns2evoQqNzZlTchwbomTsvpk1Ro/JE7IOuHBA1uqEjIK3+v7WxenPXF7OaWdxiO6hG0R6rvtvtlaMqFnxqzXsL3NR2ztC+w1QJLcFlCAguo0oHbfFW3WT8Hq+I7jWT0XLtM8fKVCQUE+h2k1diWMc5LAuE8IS0VGn+8VguNFLyRBEmMZXLcNIrrj7LzNF4IoCRU9fHg3ud//44N/pdxXmG/0R7Gy6QpQWwgcpPmMIqklphQopYDTFgqVGC/abO8FZVG07/mT6LJ2IBT3qEHs+5Lk9copRim5w3u6P9tMadiTSirhAz0XexCQgejVJ8VnI8NNaDJPJvVjwTFTbCRPQYTiE2kQLDT8LTJ1wez07Xnm+xQ8StTJ/XxmBvd0oH0LutbYx4tyPN67pp0ZkOcjhF8RtNI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(7416014)(4143699003)(56012099006)(5023799004)(11063799006)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022113327099003)(261009223027099003)(261022105027099003)(261022115727099003)(261022075727099003)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGZrR2c3OW5velVjdVRYSVQ3MlZUdC8vc2tNNTRRVk1lSDYwbGtRVWo1SWov?=
 =?utf-8?B?MUdQOTRONDlhQkhFYVU3QzFQLzVMMkFSTFZMWVg0TWJlLzZRQlVBYkE0WUJH?=
 =?utf-8?B?SUdnM2x1b2RySDdnRGxhTGlMVStRVCtFdWgrUVpoSmxTUzE5Y0E5QnVML1JG?=
 =?utf-8?B?S1lNZmpyWXNoS1NFUElHUk04M0VnRmpiTDBtOU9DbDdZUnBROEJVK1dBZ25P?=
 =?utf-8?B?RHZGMkhQdlFIQ1dzakxCUHdUKzlEMXArOWVUNUJEaWlTT2JYTmFxWmJPREhB?=
 =?utf-8?B?dWw1eUN4NnFNWmtOeUVlSzR0R2RFc3VsRWdDRFVxTkJrSm9LRExORHlETzY0?=
 =?utf-8?B?ZlgxekNYcVNFTWFhc3FmZHA4R2I0ZkcyeWU4amNVU1NPYjNFUFdjSUc2cVF1?=
 =?utf-8?B?bmxadUxOWHZud0lmcmo3N1NSWXBGUjUwK2lMOUZPYWhxeHhjYk1FL3l5WjEr?=
 =?utf-8?B?VmpQNzJnTU9qdmdqZXhYUWtSQ1g4SVVVWlRUWFlmRUd1Yys4S3lacXFIR3Rk?=
 =?utf-8?B?bFNLaUsyNDhFUGtnT0JZZkE5OTAybHFsMk90OTFpaUw5UzNRT2FBc3QxOGdi?=
 =?utf-8?B?QVBYUW5rcHVwTDlFTjZRaVczVHZidEJYWTZhOTRnYkdCU2s0QkhRK1ZaZXdh?=
 =?utf-8?B?WEtxQnBRWHd6WnNXditiQ0x1N2toc3ZXU0xpOGl2Q1RJd0Npa2s5cWdHSnFZ?=
 =?utf-8?B?d3ZFK2FCLzUyVHZlcHBHNjh3b3lzcXJndi9jRkRNc0JwQWNLcWRrNWViSmVj?=
 =?utf-8?B?cS9lb3ZDK1hrU0oySzlRb1Jrb3hvTmNHc09vZ1I4OTZHczhkRjh6ZUFZY0xZ?=
 =?utf-8?B?V2UzNk5QYmZCUmVFK1VhcVE4VUhPMER3S1hQZmxhcG1CQ3d6M2FhM0h5V3Mx?=
 =?utf-8?B?UHZQTlBuMHU5bDVrT0xzbTFRZktib1pMUG5hNjJjQnlnVXR5aW80MzM1UXpz?=
 =?utf-8?B?YVcvZVN2MmlCVWJXOEF5V1I1eE42UUIwbVlna3BoUzBCaGljSm01THNJN3E5?=
 =?utf-8?B?Q1cxczlDVW8vOTJFSEVXa0M5WCt4TmNBRWkvMU8rNUd5U0tmUjg3T2F4NDlP?=
 =?utf-8?B?L1IwdTNpcDBxQmtuYzdVZWFHYWdzTStEdHVBRTJtd0pXWVVyQkFGR3FVTmNt?=
 =?utf-8?B?UlFJc2VlUDI4ODd2USt0VTR1WEZrZEpEZ0pmQUdPaEhDMUJJbExMd2FVNk1h?=
 =?utf-8?B?QWRqQkZLd3dwOC81TE1PTGczbkw5VXBSR2svQWVyOW5rd2c3M0NsL2pQUGRo?=
 =?utf-8?B?WTFFU2w0NFF1MFhpcithRE43WUZlUUVHMm9UQTRLbENLUVhETS9vWGxCSTJl?=
 =?utf-8?B?WnFEaXhHaUtEcWF5R2FjeWNJc0NudlJLcVo1dXBDNStqTDFFd0pLZitkZWlP?=
 =?utf-8?B?TFdGRnBJR01GRzUyNm1PcHhXUG9LRlhKeG1RYXcwT1g1dzN0TE1ZTmF6Z3p6?=
 =?utf-8?B?RVU1UGhycWEzelc1emFRNnp2SWJIZWlDVEEvYVIvN1NoUkZSZjkwVzRCWEx0?=
 =?utf-8?B?ZkRlT3ViMXRTNkhTdEpXekdjaTgyQmtoSUdaOVkrNnVrQWpjT3ZXYkxjOGZF?=
 =?utf-8?B?YjBJOXVsTnN0cSsrWnZ1K2JOTHRzOC9ocm9wQzIwSkJhbVNoTEVFcnJmVms1?=
 =?utf-8?B?YWxmeVlaNHZzcXJ1VjNXa05rTmk0S1R6N1k4V2x6aExUMWRzTjdjd1B1YXpT?=
 =?utf-8?B?TTdnb2ZYZTN4ejdDdDRrbTcvLzhuRWZKNDVuU3FKWDZia2x5VXV2SU9UOXVD?=
 =?utf-8?B?NXN6eXRtamR1cldya2FReEJPd1RMVDFMNkgzT1JuWDVIdFBJdGxwd2t5SUlN?=
 =?utf-8?B?dzU5Q2JMQ2QzamNyRGR0aHZlaExvenZSVGpOTmhuQWlHWFlPcTJ4OEF3ek1S?=
 =?utf-8?B?NTRraHJHeHdzM3FYQWk1dVQ0WHphTEhJdE5iVFpGaDJpNy9WVGQvWW9tcmp2?=
 =?utf-8?B?YmFOYnBEV0RSMzZVeUlrREgwekRhYzRuSTErOEVNSy9EaTB1T2F2N2VEOTNB?=
 =?utf-8?B?anBlY2RhdkhZdU15Z1JLdWxRTDZQWjBiVGt6K0FyRW5hT2VKa3ZVK09LZjVQ?=
 =?utf-8?B?UmRaZ1dheGFxVkt4L2JEbTZWNE5KSVptSmxabDI1MWpKNFhXR2ZiS3RvdHlS?=
 =?utf-8?B?czl4dnZlZU8xTW5Yaitib2ZBdEhIeG5BS1VaWndPTk1nY2RzNzZqQ2NwNDRz?=
 =?utf-8?B?UUYvaGx6KzdUb21VZ2Rrd1A0OEdLSmU0bTBPWEM4MlMvOVlsLzV4b0pZTURO?=
 =?utf-8?B?YzNyQkpzM3lrcUowWHBaSEw5WmtjR0lxVVgyRHU5MlNROHQ1TEgzdlZ2MFha?=
 =?utf-8?B?Z2tBb0dCbmdudFFHUVBINW5FMW8vUldpbmczN1M4eHhoSXBXekc3L2tsdkRj?=
 =?utf-8?Q?50ZS/C3d22TAad0Z2/P8bc75ou8lAt1fyKLv9CTC4wXXf?=
X-MS-Exchange-AntiSpam-MessageData-1: OCCtSdNJHrUYKlvdWB9Zpw+L8T9EAcR9Vyw=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 24affdf7-8c77-4652-c2bd-08df57ae049a
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:41:42.4868 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ko0YKZ1gev1R0er/C7XZl+Uu78zWYDe8+G1s2cSD36taSRllhfS7Gmdt+5cb0n1xg7mnC0NLjDQ0WqOo7+IIFvgVLOWQWRirVubQLXeRT2c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6784
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:23 +0000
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

Hi Alexey,

On 10/23/26 4:35 PM, Alexey Charkov wrote:
> Each SoC with the common memory layout carries its own default load
> addresses, in one of three variants. None of them suits every board:
> the PX30/RK3308/RK3328/RK3506 one puts ramdisk_addr_r and
> kernel_comp_addr_r in or beyond U-Boot proper relocated to the top of
> 128 MiB of DRAM, all of them overlap the new SYS_LOAD_ADDR, and the
> RK3288 one uses that very address as ramdisk_addr_r.
> 
> Define a single layout in rockchip-common.h as offsets from the start of
> DRAM, and drop the per-SoC copies. Keep everything up to the ramdisk
> below 96 MiB so that it fits boards with 128 MiB, and stack the windows
> so that loadaddr overlaps none of them:
> 
>    0x00200000  scriptaddr, pxefile_addr_r, fdt_addr_r, fdtoverlay_addr_r
>    0x00600000  kernel_addr_r
>    0x04000000  loadaddr
>    0x05000000  ramdisk_addr_r
>    0x0b000000  kernel_comp_addr_r

nitpick: mention kernel_comp_addr_r doesn't apply to ARM

This is above 128MiB, but boards with that little amount of RAM are 
usually Aarch32/ARM, so compressed kernels are self-decompressing and 
this won't be used.

> 
> This trades some headroom on larger boards: the kernel gets 58 MiB, or
> 74 MiB with bootstd, which never uses loadaddr, instead of 128 MiB, and
> the ramdisk 96 MiB instead of everything up to the end of DRAM. A 32-bit
> zImage, loaded below 32 MiB, also relocates itself before decompressing.
> 

I'm not too concerned about the size limitation for the kernel, as I've 
never seen a kernel that big. Ramdisk is another topic though, although 
I think we don't need to decompress it for the kernel.

question: should we swap kernel_comp_addr_r and ramdisk_addr_r for Aarch64?

I think this would allow us to have an unlimited size for the ramdisk? 
On Aarch32, we don't need kernel_comp_addr_r as the kernel is 
self-decompressing. So we can move ramdisk_addr_r back to 0x0500.0000 
like in the above. This would mean a different layout for Aarch32 and 
Aarch64, not sure if it is worth it? All this because of RK3506 and its 
stupidly little amount of RAM :)

> Require a layout from every SoC header including rockchip-common.h, so
> that a board disabling ROCKCHIP_COMMON_STACK_ADDR fails to build rather
> than coming up without load addresses.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
[...]
> diff --git a/include/configs/rockchip-common.h b/include/configs/rockchip-common.h
> index d5550a46575a..ed2a026bcefb 100644
> --- a/include/configs/rockchip-common.h
> +++ b/include/configs/rockchip-common.h
> @@ -30,6 +30,40 @@
>   	"name=boot,size=112M,bootable,uuid=${uuid_gpt_boot};" \
>   	"name=rootfs,size=-,uuid="ROOT_UUID
>   
> +#ifdef CONFIG_ROCKCHIP_COMMON_STACK_ADDR
> +/*
> + * Default load addresses as offsets from the start of DRAM, the same on
> + * every SoC with the common memory layout. Everything up to the ramdisk
> + * fits below U-Boot proper relocated to the top of 128 MiB of DRAM, and
> + * loadaddr (SYS_LOAD_ADDR) sits just above SPL's own stack, heap and BSS.
> + * Offsets are pasted after the DRAM base nibble, so they must stay below
> + * 0x10000000.
> + */
> +#if CONFIG_SPL_TEXT_BASE == 0x60000000
> +#define ROCKCHIP_DRAM_HI	"0x6"
> +#elif CONFIG_SPL_TEXT_BASE == 0x40000000
> +#define ROCKCHIP_DRAM_HI	"0x4"
> +#else
> +#define ROCKCHIP_DRAM_HI	"0x0"
> +#endif
> +

issue: do not provide a default

Check for exactly 0x00000000 as we don't know what future SoCs will use 
as DRAM base address (e.g. RK3576 is the first one at 0x400.0000 so we 
could have missed if if we didn't have the proper check). If it isn't 
any of the above:

#error "Unsupported CONFIG_SPL_TEXT_BASE, couldn't find appropriate 
ROCKCHIP_DRAM_HI"

or something like that?

thought: quite ugly way to deal with offsets

I thought of using __stringify on CONFIG_SPL_TEXT_BASE + offset instead, 
which would be more readable, but that doesn't work as the preprocessor 
doesn't do maths outside of #if conditions :( Nothing better to suggest 
right now as we're very limited with what we can do to generate a string 
at build time, so I guess this'll do.

> +#define ENV_MEM_LAYOUT_SETTINGS \
> +	"scriptaddr="		ROCKCHIP_DRAM_HI "0200000\0" \
> +	"script_offset_f=0xffe000\0" \
> +	"script_size_f=0x2000\0" \
> +	"pxefile_addr_r="	ROCKCHIP_DRAM_HI "0300000\0" \
> +	"fdt_addr_r="		ROCKCHIP_DRAM_HI "0400000\0" \
> +	"fdtoverlay_addr_r="	ROCKCHIP_DRAM_HI "0500000\0" \
> +	"kernel_addr_r="	ROCKCHIP_DRAM_HI "0600000\0" \
> +	"ramdisk_addr_r="	ROCKCHIP_DRAM_HI "5000000\0" \
> +	"kernel_comp_addr_r="	ROCKCHIP_DRAM_HI "b000000\0" \
> +	"kernel_comp_size=0x2000000\0"

question: are we sure we want that little?

0x2000000 is 32MiB uncompressed, I wager most distro kernels are above 
that? Of the Aarch64 SoCs above, only RK3308, RK3328 and PX30 have it at 
0x2000000, otherwise it's 0x8000000, which is 128MiB. Any reason for not 
going with that? (or at the very least, 64MiB, or maybe 96MiB).

Cheers,
Quentin
