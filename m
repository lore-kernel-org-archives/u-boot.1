Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD4B606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SSkwr9ey;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=Oo45T8Px
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C670380F7C;
	Sat, 12 Dec 2026 07:02:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D_EBuWWVn9bC; Sat, 12 Dec 2026 07:02:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EFBCA80F88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058944;
	b=bd1JoK4xa6ul82kLYmrQ2BhX7QCr/RkCw4ZtcxiiAfpBfjf8kUkpCzuBt2mpYwpU5W7c
	 PTfwf9CTKeNm30zHC/zlgcBiMqMM77PGIHmo/9Krxpfk1Pr/dvMazN3TI6tcf/AAK/i8X
	 mLdSSseF+CEcl17LsCmMD+GNgErugnyB6+OEm18ZvXh7a8ajTA+F0Sv4xZ27ZfFMABZ2O
	 EnBDi1XvpR+N/HL+8cbOGehvJwNdkMRiOE1EhqKDTa4/5BtWZAxjJLJY0oAnOL7WZOOAG
	 jXGvp4mNGG/UlPZhjAwU/ciWdtYnOU7LV964MFcUQjb86P2zRGTt3nBkfHz3ApcbyHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058944;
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
	bh=tYnKraSolTmmsaBdeC2zchgzBHbA6iEId8gQ95rIe+M=;
	b=R6jpz0CvcbihQSldUvsAMMuap4OBJwHfqDeq/yQCwax0exWCH6sz5Q6te6ecXqgd+izq
	 IgIJey8nzgiP22hlEn3eObBZ9PGGE7OUKm0MtfuObf7NVAgAdGjXoIeGclbEjNeffe5/i
	 PgKh0gxcqNByTDaI9qk32lEwaggb1EM0E35KRS1d6uo5WGxkR9j4f3jn7iJe2mItrwTBH
	 +v99L5+ZT6CSJsksLMgZubdBV4ruHHQYnLHJm1fLqhc3cmvh4A1DG4Q/Cvvl14x654GPa
	 eApUnM6Na3KDs6/luyzN+iB2l1bQixh9pCzeSCiFw3ALIA3KaUkTJHogmscQPpgN6pA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058944;
	bh=tYnKraSolTmmsaBdeC2zchgzBHbA6iEId8gQ95rIe+M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SSkwr9ey1oDtoZCkAQID2pWZSX7IJupRpF4WJuoldaeyrN46Yr4/EgXoOrm1cTdtx
	 FxJi17py3NqiwJTbN1/CSFcgGG5WMasNeuDWWH6a8uq18G66S6VWvfwV+Zq7cSZxpM
	 qquQHHDpNnzoI8YgM4hhb6kNFC0O0ufBZVfUK/s+6yvkiHgvkFmf/ZQqa2MEE7vkOA
	 xLfSlmQBhfY8C4NAg7ylDQE+syrgkD239YfXz9S2ppztNwXY6dPgC8QabhgApXGk+x
	 9tXJUdZRa/d2WXyJ4MA0/IRvHb1RpN8bGLCkPsZM+A8TJcGqwT2wnqxyiaI3noJ+f5
	 rfg8tHcz8RxBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EFBCA80F88;
	Sat, 12 Dec 2026 07:02:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 37FA51BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:20:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 35BCC60ADD
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:20:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0OtraCrO_7_g for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:20:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B341160B02
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=Oo45T8Px
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B341160B02
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tYnKraSolTmmsaBdeC2zchgzBHbA6iEId8gQ95rIe+M=;
 b=Oo45T8PxnIgUYZ3piEgNFvQPz2DjiZUcCz3x8mfuQFchDg48XH0pHzlmkhMF7OB+A1+koTTJ6mcEzBYbU4qXolSBKMzjncCFHMXcZ9946ReEL1BJahu4Nh0Uyo3VclStNb621LX9zmN7SkSHCchkTL77D427vi880jVVQTomzM8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PR3PR04MB7371.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:20:06 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 16:20:06 +0000
Message-ID: <38573a38-5c44-4886-bc34-9e2ddd54906b@cherry.de>
Date: Fri, 11 Dec 2026 17:20:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] rockchip: Use a common SYS_LOAD_ADDR clear of SPL
 and the RAM boot FIT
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
 <20261023-rk3576-load-addr-v2-1-d2a42a1e90df@flipper.net>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261023-rk3576-load-addr-v2-1-d2a42a1e90df@flipper.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI6PEPF000001F2.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::91c) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PR3PR04MB7371:EE_
X-MS-PublicTrafficType: Email
client-request-id: acfd2e72-7b91-4b3b-8375-7848715d52b7
request-id: 620a0e87-c9dc-402d-c23c-08df57a29e3e
X-MS-Office365-Filtering-Correlation-Id: 620a0e87-c9dc-402d-c23c-08df57a29e3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|366016|1800799024|23010399003|376014|10070799003|22082099003|261026140227099003|10067099003|261021135927099003|261021121427099003|261009223027099003|261022075727099003|261102123227099003|261022115727099003|261022105027099003|261026121527099003|261028144727099003|18002099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: wr9X5NhBoLludj7T20S5ramGT11zJUXeHytgU66x3mYBpS7MmRHiRb6i2gRebyv7A0oFfzyYxGPp8D8ReWe4HA2U010O2jsRYwA2eDTL81c9J9+kc2DJ1S0BSdiq79rhMseT6M9ldZVLejNlCEPEYWz73l/o3TSZl8T9P/4A//tvo8bBcFA1k1qdgmYOCDijJjE857wbG6qNmU67MIIy+ECNDwJV1dzscuJ9IKG4Yaw0A5QFGPuhhdxbxN+HpHiQMYO91xS/x6OzJWuRDlqQ/wHHpCgsEo2Fk6qu4SOsvjs7Dp5VX968qZn3jX8grpXHsBYMg8uei3AqRG3K1q6A41V02Ai5/M5JQpnjGsTM61Z21X5GcRLFBh3hymgO2SXPtigZRXFukSm4A7VLZEGmJRxJGNdGsDWoNXouLvo35WX2OzRJ/EC1kUeIm6DS02IFsfLRuQqP0JQNvPD7OP+cYkkwGfiV5ReQcvkj+M8FepDkev1ZqW1Wd1K7FxZwQwWx3Ojg1SEloCkcVckWwy9y3yVo3QcGQlfYanT4Yp9y+q93fW5yHzqkR05/5TVPBHGlsMX0BZtzTPz0gaj9f9Bmnif44vvX6OIbFIxAtAVOYYqBiqJRTa0XgVcKPsLOlDRfcJKMUeHjjcnPLbK+sumV4Us6NSz74/RNn0eLV8xoiZA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(366016)(1800799024)(23010399003)(376014)(10070799003)(22082099003)(261026140227099003)(10067099003)(261021135927099003)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(261022115727099003)(261022105027099003)(261026121527099003)(261028144727099003)(18002099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aGdvUnF4SDBub05FMXZ5Y1lXeHVWUFFaWXVmblBjU0R4dWYvdE1JL0w5TE9l?=
 =?utf-8?B?SHFMN1BNMjkrSms1SHUzZ3lVMzJHbUlQWCtla2VuZ2F4bW9FTjRVQ0ZJUXRm?=
 =?utf-8?B?bWQ5MmtsaFhsc2UyWmUrN3pKVHFjKzJmQjNzTGFTRFdCamF0azRHUjRGNmF4?=
 =?utf-8?B?ZjJJTjExRDF4MTBmbkcvWkpRdlgxeHI5NFVOM2Y1bFV1czk2Sk5FMHRXeFZT?=
 =?utf-8?B?WFZPSW83NkxhZkZIRWpiQlE1ejRZY0xadEJWcWpyVkpxTXBnQlBGNTN5eWJk?=
 =?utf-8?B?RHcrVFF1SDEvYm9CSzJud1pHUDRCZGdqbS9UT3BlaDFjRitqM1U3NEt4OURm?=
 =?utf-8?B?VTlSZnJ1SzVUR2JNUXBBenY2cmgwYmZDMEpFNUQ4R1hEM1dmSm90WFVwNU0r?=
 =?utf-8?B?Zjh1eUhwVFBXWFFvSHNkdTNXTHE5Y0NoMUw4TEovT1hkcVdqdUxhRGFLeGx4?=
 =?utf-8?B?am9IV3UwZWFXNGxJenBIV2p4OUFWQ2l5ejlNa0FrRVlIZCt2d205aVZJVDJh?=
 =?utf-8?B?NXB4NVgxZWtBbzlBL004OWhsOFU2dWxSa3RpdTZnUktBUzdsaGNwTktCTjkw?=
 =?utf-8?B?NTRDMGZYR2Q2L3FNQ3g3c2VkeEc1ckZBZjdNS0l6NnRCZVFYVTZkUmdDeTYz?=
 =?utf-8?B?VVd6VEo2WG9uQ0s4NHdjUlFWc3g3TlJjT1M5cHh2UTdrbEYrblY4WTg3aFlB?=
 =?utf-8?B?VTF2NWRzTlc4NWZTZVAwMHlCWkxwTzBGWkZFQ1V1RG16L2N5RHBrRnZTOEV1?=
 =?utf-8?B?ODFibjNlcXIxTmxKZEJXditNemxTbSt0UG4vZkVQYnBhK0cvSHFlcUJqaW9j?=
 =?utf-8?B?cmpTZU9PY3VkY21TZGNScVZHSHBUellsMk9sYVE0ckZnMFFBRjlFSm5GNXFh?=
 =?utf-8?B?YndzS0pLd1d2MWhNWTBhdTVxS1RvYnRqcTNVT3djTi9qZHFjMkxoaEE2VVR3?=
 =?utf-8?B?b0lTOWgrRmtTT1JnM3ZpWFNnRzRGOXFFMlFxQ3RMV1BxZzd6SHRlVGMrSk1y?=
 =?utf-8?B?Q1FNWjlUQk4ybjhLOFowTnVYYkFnT256MG1CVEpHZzE4S2Y3M0d4NUwvMUdZ?=
 =?utf-8?B?dE1QWmlmYVlTUXhEcUxsNzZhS1pCY0tRekhzV3p6R2IyQmkwd3UzRHNWRUJv?=
 =?utf-8?B?TDNmaXdXSXpkR3lrSGFRMWlSLzVVL21NVzRtWnFseWlXWngwTVFrc1NBNkht?=
 =?utf-8?B?dzNvZGZ6OTg5MFU0SC9JbFNKZFAvSGZLMHRBOUZ4QWJiTVhaM3U4c1ZvUkR6?=
 =?utf-8?B?TFJmeFpONWpaZk5kTDlrUWRkMzkrWWw5STlZWUVRODhPaHcvZFBwRHRHQ3VQ?=
 =?utf-8?B?ZGlGV1gvUGVlbWJ2V0ZGdjNnUysveTZDRlcxMjNBdTlBU21wY2hZMzlOc2pT?=
 =?utf-8?B?RTh3aGpvSk9vRFlKTWdBa3lUem5RS1pxcitURVhtVTBVL2VLd0dndC9uZjV2?=
 =?utf-8?B?VlVDdEFXZGRuNlV1bXJtUFRvZm1NU09yVk9KcW5pWStvaDlWd0RnV3cxbXI2?=
 =?utf-8?B?RE1OUGV2eUNwNENWRTUyRTBubCs2TWYraGh1YnplQW9VNjVobG50ZHlidXlv?=
 =?utf-8?B?bXEvZlhTc3dCVC9teFl6bHh4ZVdKMzJhTnVaVmxEN2Q4bmZFYmpwZk8renV1?=
 =?utf-8?B?cFJaQWl4WWF4TGoxY3djRFptWkZMcWx4c0lEU1RjSi93Wmk2clFkSThnbExi?=
 =?utf-8?B?dHBKVnhaVVEwRExaeE83Uyt4RHFqTjVqUE1lSzRYZUVrUWlZeWxEcTFHdjhr?=
 =?utf-8?B?VzIrL1AwRjdUTjdvM0Q3Y1BHWWFxd1hYREF5dUZKN0M1QlJGcXZDR3Q1K0RB?=
 =?utf-8?B?SU1sUUx1eTN0bGVVOWpHT0dpRVRUdGJsVHMwazU1dG00b0hlWWV1SEYzdm83?=
 =?utf-8?B?T01jYjd4MEp5d0RzRm8rWlJIRGVzOU83bFR2QlZzcFZiNG5tTHFIbHM2d2VR?=
 =?utf-8?B?YWFpSHVGcHU1bitDV0RRTW1pTkRyY2g0UXg0N3JjeFZ6WngvN2pCWmN3Mmkr?=
 =?utf-8?B?R2IxTG5vSnBjc3B5UUFUNU5McmVJQU52WXM1NGp1S09BNVpmMDNtN05ESjBP?=
 =?utf-8?B?eUZqNEtoSXJWSzk2N01WWjlKQmdjaG40MDB0ZUhJcmc3TWxRbEJCKytzRUxk?=
 =?utf-8?B?eVhnTkVCekpXMzg0TFZralFzWGh4R3Yxa3BkVzhjTFlPQkdjZ1FseXdCMks3?=
 =?utf-8?B?NTdPYUN0MExqazRJQ1o3V0hVWEx4MkNXRjlRWmJLekxJSmlManpvaFUyUWt5?=
 =?utf-8?B?K1JXbG1hNHRjSnBtZVB6TmhCUmV0RTBmaFJicytHaG9JZldJSW5qaE9wYUo3?=
 =?utf-8?B?bDlJNkxORS9Yem9qakV4dzNaVkNDaDRvbWVHUEFxWG1vbnluN2h6S3d1UW83?=
 =?utf-8?Q?GZ9OCXfJ7yVHEQzXhyNIcaUUHK9nHv9Qy9Dyl0Rgf0OII?=
X-MS-Exchange-AntiSpam-MessageData-1: O5/7HrCgLQ+iwm/1Cf/MCZzcATjG321KaFk=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 620a0e87-c9dc-402d-c23c-08df57a29e3e
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:20:06.2657 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g4oAMq6s5RXQgiuFnwPfYC+bZQJY712ZTEUJaEoguisKITHGsnyT3uzZKBSspbkskLD1KfQBLS1KatDG+9eQy0e7qx7iryMnaZ/qRHlDfr0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7371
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
> SPL stages the data of a GZIP or LZMA compressed FIT image at
> SYS_LOAD_ADDR before unpacking it to its load address. Each board sets
> its own value, and none of them suits the common memory layout:
> 
> - On PX30, RK3328 and RK3399 it is 0x800800, inside U-Boot proper since
>    TEXT_BASE moved to 0x800000. With SPL_GZIP or SPL_LZMA enabled binman
>    compresses U-Boot proper, and SPL then unpacks it over its own input.
> - Elsewhere it is 0x800800 (RK3288) or 0xc00800 above the start of DRAM,
>    which a RAM boot FIT at SPL_LOAD_FIT_ADDRESS reaches once it grows past
>    some 6 or 10 MiB.
> 
> Default SYS_LOAD_ADDR to 64 MiB above the start of DRAM on every board
> using the common layout, and drop the per-board values so that new
> boards do not copy stale ones. This is the first round address above

issue: misleading statement

The end of the sentence is misleading. This removes per-board values not 
to avoid new boards to copy stale ones, but to actually make them use 
the new values, otherwise they'll use the one from their defconfig and 
this patch won't have any effect.

Can you remove the end of the sentence after the comma?

> SPL's own stack, heap and BSS, which already cap a RAM boot FIT at some
> 57 MiB, so neither of them can reach the staging buffer. It also clears
question: I'm not sure to understand what you meant to say here with "so 
neither of them can reach the staging buffer", can you clarify?

> TF-A and U-Boot proper, and leaves 64 MiB to stage into on RK3506 boards
> with only 128 MiB of DRAM.
> 
> Fixes: b57363a2b9b6 ("rockchip: Move TEXT_BASE to 8 MiB offset from start of DRAM")
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>   arch/arm/mach-rockchip/Kconfig                | 5 +++++

issue: 2 other defconfigs missing

configs/graperain-g3568-v2-rk3568_defconfig and 
configs/orangepi-5-pro-rk3588s_defconfig

issue: overlapping loadaddr/SYS_LOAD_ADDR and ramdisk_addr_r/kernrel_addr_r

We have an issue here with loadaddr/SYS_LOAD_ADDR either overlapping 
(ramdisk_addr_r on PX30) or being close (32MiB) to kernel_addr_r/from 
ramdisk_addr_r. I see that you fix it in patch 3, but that leaves two 
commits (patch 1 and 2 once applied) with some possibly problematic 
addresses. I think it's a good example of when to break "one logical 
change per commit" rule, here, I believe it makes sense to squash patch 
1 with 3. What do you think?

Otherwise, I like where this is going. We have a few boards not migrated 
to ROCKCHIP_COMMON_STACK_ADDR, mostly old SoCs. It'd be nice to have 
this enabled globally for Rockchip. I would first focus on SoCs for 
which we have board with it enabled, and some without, so we align 
behavior for every board on the same SoC. Such is the case for RK3288. 
Work for later when someone has time :)

Cheers,
Quentin
