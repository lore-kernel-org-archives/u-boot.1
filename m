Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB67606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gcYIKl2l;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=EiPTLefT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7BB540C24;
	Sat, 12 Dec 2026 07:02:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id avsAw67M-3We; Sat, 12 Dec 2026 07:02:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D01B440C2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058949;
	b=HJmsbgRAzbiQR8BhAi4h7x/PpSftHLnN4rRahbNkavMB9gASkXMix7RkibnV6ZQYvR3m
	 udjcRjzotDoIZVf0wp4ioLvtEnmRMMqMvsgidbf/oD8fEdUTBF3HRymiWdNrSLWarrS7M
	 4JnSv01VZLmNcnpqQo0+2OfsnrmEuDjkKzroG5d5hnFP9K/W64HfkWn7wrWEHBK8WjIPz
	 Gj3vLUDZ0FyVRcWfvpN0+S+FCaXD+6WeceJH9EDA6M4gJwZbmCHGfn2N5ehWC1SOvDmCG
	 Nlt35iBnPbZlOAVmss0o2k9L6Cw4gB/FDwJr/RY4COZ5DMSs5X9zbB0R4A3a06pcGMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058949;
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
	bh=igKY6t6JrWAYMYZX7Y+1PUMzygnUDv/9sMtTSLYcZ4U=;
	b=esc1svvQJq8MKZx+5fvRauNfOxF6iv4yDLevfIVeJG9d/hCKPT4traeYV/Bvr7z94Mms
	 n/0UJXHLO4yxkrOxVuw0SMQouxZ1kPnexqE/0eDivGDFr5Z3pOWxmtiqT0/KOeU1aMEPm
	 q8/ziEYB9Zl4xFPmHqN4lhmZkDCMLmL7drTnj0lEEoWTm5sHMwHl+5OOzZg9w8xQLfUS0
	 29YjvmDTPVlwatV/9Hyp1FMl3OZcJGK2aUgPTEX5ViLbZlnL3zKwd39US/TTKTGmvmL+k
	 aESN5szBm4LSTWeaarL5vcohvtZV3s18/y7AI5jWgVZ5R9zwqgUTWnDGPBHuWCMwYSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=cherry.de;
	dkim=pass header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=EiPTLefT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058948;
	bh=igKY6t6JrWAYMYZX7Y+1PUMzygnUDv/9sMtTSLYcZ4U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gcYIKl2lt/LTnJKg/8yiyA22peJvB9cK69R33nxR8WqgJnrj6PD6s3iWF5/vzKYIK
	 0Dt9FULsHbgyfkS99Y1hV+swaysuO9HJJGss9pONu82GDn548s/orSkiC/29oLQWH1
	 3kOxklXwcDhqQ1ufcmxhcVFMdP9eBQpLBLeMAnJ01KPW+X4F0TptbO89I4gMJDun7P
	 ECroy//EFOhIrcqGHdfD2XTghMIsCqg9eRzJ+sdjEPC5xjR5aBb7V7ap3AkSI8X7mb
	 WOaVMutMdmQNQ2ZqWIzQtMQqdrIBRRiKNNgewk7IldX3TKuLrlPo5WSwl4Dk+x7/lE
	 APpVDUOBB0sug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D01B440C2D;
	Sat, 12 Dec 2026 07:02:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E2370111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:50:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D05EF40AA6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:50:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id plLv5f7BuG3t for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:50:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4C97140744
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=EiPTLefT
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C97140744
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=igKY6t6JrWAYMYZX7Y+1PUMzygnUDv/9sMtTSLYcZ4U=;
 b=EiPTLefTa+UJWteTrAbw9DQ8ZiP3pwBwiUvJkC0PduG7NUX+K6fVGfJiBBroTZznm3dSBYeu1q/sfLgv8k0h7arG1QMtwpzzoo6Q4tK5GClTOGcrnhk0MRZxpBUgEz3PcwjKTSIBKzzAx7fn9zrbKf9GV4/23RqCSrvf7yc3j/A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DB9PR04MB8446.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:50:25 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 16:50:25 +0000
Message-ID: <cc9d7e17-1ed4-4b3e-b40d-7ab7f7a7aa57@cherry.de>
Date: Fri, 11 Dec 2026 17:50:22 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] rockchip: Use one memory layout for the default
 load addresses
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
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261023-rk3576-load-addr-v2-0-d2a42a1e90df@flipper.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR01CA0049.eurprd01.prod.exchangelabs.com
 (2603:10a6:803::37) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DB9PR04MB8446:EE_
X-MS-PublicTrafficType: Email
client-request-id: 89310d50-03f2-4e14-a1b3-16a4f750a810
request-id: 2b2d60c1-8b2e-4955-5160-08df57a6da8e
X-MS-Office365-Filtering-Correlation-Id: 2b2d60c1-8b2e-4955-5160-08df57a6da8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|7416014|10070799003|376014|1800799024|22082099003|18002099003|261028144727099003|261022105027099003|261022115727099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|261022113327099003|261026140227099003|10067099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Ol8oqVG6O1IRrKauaaJ3ptb+LNHoA+Unb1UQM95S34+O+E1VHxjO0g6+g5vluAAJd6r3dm+7Y+Fr+GTZ9r34kHGz2aUwEixUkTdo6+P8XPeb0jsV9bwRJNTE7v8NFAfvYB+pr0GPTfYeux978qrWZDKmG0tAl7330Lh3pIh4wBN7d0y8BJFdmDfdnE9XXOKykcomRh+aCWBJevLZddNbdaK2SRWOiLsmGLwa1MAFIEHk2pj5VvqtWoT09u4Q9doW2JP9jgTpYtBhO3w0At2jvjhOZm0flKBum6z0phO8xGGh5oi+xCxVQOUrGohwyrrEJZSqwP1wRKXsjCoboCzIZYPAyN50TgRTKRThXP4Tk2MC7UMs8EKRzFeafc0NKloARjLmHih4GVlwIizIJ4O+LMoDEdNyNA718JYSMLuIpgetxm0TiAsIYK7X4Pw85BCvzc/07KY5Oh4HZqqFTM1J5mvjkvuJChvqHDbKyqyY6eC5RdGwnrVex0eBCnsQKQiy41/5ENBSJqFDT4d6jhSZk56YBqTQ1T4S7X5Mxqu+9czVV6lJxwJ7lC1KO7Wv0e3V1wGIIGD3Mip00lYep9KM5qvdf+JVncQe8Ui+gAh4eJiYAfVlpFEfUSHisfTAWeYYDkrldBZHocIbblrF7II97TlLACSoG+db975gtHlYKPk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(7416014)(10070799003)(376014)(1800799024)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261022115727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022113327099003)(261026140227099003)(10067099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZjdkK3EwSmRNZjFLYzBGWE9CZWs0VnB6ZXpyL2hZYk9iUUxib1NJdWI4dFZQ?=
 =?utf-8?B?M212bEd1cmRObjhhbmg0NlhlZmtrUXpRODRwZWJkd0ZYVFlxQk43dGU2WGxt?=
 =?utf-8?B?YXpYUDJNL0Z4Z21JUFQraEcwZGc2UG4xdTVQVEQ1MDhRVU9ub0FIY2RsTWxE?=
 =?utf-8?B?Z1lpMmdPTGFGYzdqK3RVYmswa0xxd3A3cmhWWE9HYkpVaE1Ud3pwSDJNUWNo?=
 =?utf-8?B?Z0puR2d0RGxBbkJ5Rm9kTXpwVWM5bThLbVdQclh5cnRYN1hnRnpRWCtXTWNU?=
 =?utf-8?B?M09rM05tYjNRRGxiTVZsSVdMWGUwYjVFdEpDNUsxYmFreHJPM292RHFobE13?=
 =?utf-8?B?YjR0N0J3RUZGYnpRdllFbmZjNU1uc3pkdEQwdWZndWxGTjh2b3Y1QVZDMWlT?=
 =?utf-8?B?ODIyc2QraG9hSE1hNWl1TGE4MjIvZEQvSlZGdzlxSUp2ZzluVnRFVnFYZ3BS?=
 =?utf-8?B?Tzk5bzRtalNHbi9tS0tQTE9ocVRvMjNLY2JOQmMwZEI3YnZBeUx2TTNQbWF1?=
 =?utf-8?B?TGVOQjFndi9MQnppcHVVQUhLUVFNSmtBMWN3VE80amRWK0xVaHJkOGRnb1pS?=
 =?utf-8?B?QU5JMkhQYVdxeE1NWFQ2azVhR0Q2NHJHQlVBdTdHNzhWcXRUbGtvVVVibTZN?=
 =?utf-8?B?ZU84bE5sTnpTVVNnbWdWYmFlbUxjQkxYYnpZL2lVUEFrKzRZc1YybWM0UytC?=
 =?utf-8?B?akhJZlRVbWF2Tzg0em5nVEF2MVVzZ3U3VllKLzRZU0YvVlRUZnRzcEtaUUd2?=
 =?utf-8?B?bTBHK1d0ZzhRUjR3Nml4M1ZqNTV2MjB0L0FhMmsyQVZLdE5pRFIyQjR4SzhY?=
 =?utf-8?B?NlI5czlISVFyVWc5UHV6eno3eFUreExPWmlwUU0wald4dmlWTmE0Mm5USDZI?=
 =?utf-8?B?b2ZOY0c1TUw5dEpESTVoTkhOSmd6ZjVldytVNFVacWdDOWNja0ppWm1iQ0VR?=
 =?utf-8?B?c1FhQzhiU0lPWnJ2Y3llTUNpbmhHWVhURHRLUEJidmRzUk4yR1hPOXRYMVVS?=
 =?utf-8?B?V2JPMm9ETGN5dVZ1bHRKeFNYSFBjMDdRM1lQSEREeGlNdVpPT3REZXZuTzJ3?=
 =?utf-8?B?bUxYOWJ2VWpOS2p3bGtWSzh3L2lzMThWZmtaV3RUdEQxMzB4UXFQdnlDTWpS?=
 =?utf-8?B?cUtNUGJWaUlLSHVsV3JuWFE0eER0VTB1TS9NZ1ova0NmMlF5VDhxemtEZFFh?=
 =?utf-8?B?TUIvTGFYZlRUTzJ2UUYvSTlnTWY1U1hrRXdpSVQ0MDFxOG1BQ0RZNzhxYW5u?=
 =?utf-8?B?Ym5IRkQzbmtZdTloc3hlY0lFMEx5bnZOZFdjYnphcmhJODdaVEJ1MlJIMkIx?=
 =?utf-8?B?c3VXV241YVZxMk5GaEMvY01RUDlWUVV2NGVVRmNRYjkrcy9iLzRIcmRCc3Fl?=
 =?utf-8?B?RTZtVlBJV0d0c2dYMkNHQ3pCeFRiQ3R4UlF3N3ZYeHJtVUlmbjJEOHgxN1Vu?=
 =?utf-8?B?ZU9EbHNMQ1YvbXowbS9WVEJBUEw5bmxUYVNWbUtRSklXRDFRVk0xUXoxUWxJ?=
 =?utf-8?B?bkR3NXZIdnhqSS9ZRm9FRGU5L21UdXAyK0E0OFQ0TmdYb1ZwZ0h6SkMyZFZs?=
 =?utf-8?B?RU5TakladDhJNnZrRmxxNCt4WWlxRXpqOWVEdjMxR2ttakNyOXpLWjhJSXhx?=
 =?utf-8?B?RDZIK294MVJVOGdtOUtqSjVVTlA5eWFJV09JdXVkUmg3dFpKSU5NcmQ3RlJi?=
 =?utf-8?B?czYzV3NIa0hMWGNZUXFqT25zVm5CcGJVckE2K1ZpTUZaMDJGd0lpeXV4UjV6?=
 =?utf-8?B?L3FPbHNmM3hRMWZ0U3FMYWIyVVYyUlp6YXAyMnhDc0VKdW1FUFlQSnlwcnYx?=
 =?utf-8?B?NnBFQjJlTHZROThzV1lBVnRwWWFQR0R5cUpNTXcxQmVPYXVTODFNcnA3SkJk?=
 =?utf-8?B?OWtqM243N0tMT2tkaEZXZ01lNUY1THRwM2doTjd1S0dsOHZCRW1DeWxoTlhT?=
 =?utf-8?B?MXR3bUs4TnJFbUFlUTc0QkNXK0h1Y0xqcnZZNWkzVVFrd1pPdzdSZzUwejVV?=
 =?utf-8?B?c3l5c2Y0alJYRmY3enV2K1lIVFFXU2ZnMDJyMTVMMXBZMU4vSU1nYTR5QzM5?=
 =?utf-8?B?YThpSUEwbzV3WGRWVlJVbjhtcGNCeExCczREMFJ6YVdiQm9OaXNYN0J3Sm4w?=
 =?utf-8?B?STdYUmhIVjhadjBDR1lSOUF1NGpqdHoyYVc0UEkvN3BtM216S1hLR04xb1Vx?=
 =?utf-8?B?cWY0cnl0eWh6Rm9jM1NnelVQeEVTU1l5djhtam50OW1BYjBCVTZ6dEZYWlNo?=
 =?utf-8?B?b1ZtKzIrWGQwOEFsN2k5M09ySmVxZmxVYnJkOEdHVjNrUFFqeGwyaU1BNjdX?=
 =?utf-8?B?eWZpb0ZrRUxMUEg1UGJIbGNESjFOZi9EWE5WemdLdkNvOWhwSERKT3pvbG9k?=
 =?utf-8?Q?4q1kG7V5r6dLqT+a5BCpO6lWm7RQ7taoCzA3Gnz0A374P?=
X-MS-Exchange-AntiSpam-MessageData-1: kP1mDS0zQBZ2NTkoZQpmV9r4Ev7eFFkJESU=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b2d60c1-8b2e-4955-5160-08df57a6da8e
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:50:25.4661 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2T/BdP8I0UCUdHM/ulPCgQ8cquk+098wyizRVeLOrkoCzsKrjkV61gcaYXxpXQq1zyx5vyJKD7Mr6UTXZaxOJ6psjbd0zIdl/rFR82yOxjY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8446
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 10/23/26 4:35 PM, Alexey Charkov wrote:
> v1 moved SYS_LOAD_ADDR on RK3576 only. As Jonas pointed out, the other
> SoCs using ROCKCHIP_COMMON_STACK_ADDR share the same DRAM layout, so this
> version gives all of them a common SYS_LOAD_ADDR default, and applies the
> same treatment to the default environment, which so far came in three
> different variants.
> 
> The resulting layout, as offsets from the start of DRAM:
> 
>    0x00000000  SPL, then TF-A from 0x40000 (first 2 MiB reserved)
>    0x00200000  SPL: RAM boot FIT (SPL_LOAD_FIT_ADDRESS)
>                U-Boot: scriptaddr, pxefile_addr_r, fdt_addr_r,
>                        fdtoverlay_addr_r
>    0x00600000  U-Boot: kernel_addr_r
>    0x00800000  SPL: U-Boot proper (TEXT_BASE)
>    0x03b00000  SPL: stack, heap and BSS, up to 0x03f88000

Where did you get 0x03b0.0000 from?

For me, SPL_STACK_R_ADDR is at 0x03e0.0000 and it's preceded by 
0x0020.0000 of SPL_STACK_R_MALLOC_SIMPLE_LEN, which means 0x03c0.0000 
here and not 0x03b0.0000. What did I miss?

>    0x04000000  SYS_LOAD_ADDR (SPL staging buffer, U-Boot loadaddr)
>    0x05000000  U-Boot: ramdisk_addr_r
>    0x0b000000  U-Boot: kernel_comp_addr_r
> 
> SPL stages the data of a GZIP or LZMA compressed FIT image at
> SYS_LOAD_ADDR before unpacking it. On PX30, RK3328 and RK3399 the old
> 0x800800 has sat inside U-Boot proper since TEXT_BASE moved to 8 MiB, so
> enabling SPL_GZIP or SPL_LZMA there makes SPL unpack U-Boot over its own
> input. Elsewhere, the old values cap a RAM boot FIT at 6-10 MiB. 64 MiB
> is the first round address above SPL's own memory, which already caps a
> RAM boot FIT at some 57 MiB, and still leaves room to stage into on RK3506
> boards with 128 MiB of DRAM.
> 

Thank you very much for taking the time to write this down and explain 
where you got the addresses from, I learned a lot from it and will 
likely go back to it regularly :)

> The environment layout keeps everything up to the ramdisk below U-Boot
> proper relocated to the top of 128 MiB of DRAM, and keeps loadaddr out of
> the windows the other addresses need. On larger boards that trades some
> headroom: 74 MiB for the kernel in bootstd flows, which never use
> loadaddr, and 96 MiB for the ramdisk, where most SoCs had 128 MiB and
> unlimited respectively. As far as I can tell, this is the only way to
> make the layout uniform across every board with the common memory
> layout, the small RK3506 ones included. I'd like to follow up with an RFC
> series that sizes the load windows at runtime from the available DRAM,
> so that boards with more memory can again afford larger images.
> 

That seems interesting, eager to see how this will look like.

Cheers,
Quentin
