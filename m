Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D02606A329
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 14:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WDd1bDtm;
	dkim=pass (2048-bit key, unprotected) header.d=kontron.de header.i=@kontron.de header.a=rsa-sha256 header.s=selector1 header.b=Lxv2+RTB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7BA5A80DFF;
	Mon, 30 Nov 2026 14:30:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3UUKrm3ogsjF; Mon, 30 Nov 2026 14:30:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 485A780DA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796049017;
	b=TGabplb+v4n8opVXFQwQIsqqQbt49kgUDR6syDCnLKeBRTHjYNeEYFlrdapOCoLG6WOq
	 2U6226F9T1OTC6fEKajNwFTM5N0sPh6ujoC0nYegg78f4JwUnkRXaLcypyYlr7A6CjEES
	 WUTwFRwzFvWH0CAuWypI+QwkAMZ5CS+7xW2/N2jOv6NL3WfVE2zslBCgJCHC2bH4F9m5O
	 XNFsPn7tkODjtVqbbm0uwJ+XZNtypHbjJhisZvsrRPb1UcEYI9+2A57wKm5tYuccrRAWD
	 Eb+YQYJ3sZgdevhqmlf+45na4oXEXJsSbzBISyDKPDHTTwOFSZn1e83nxIpCFO2sb6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796049017;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=pdqsn6OjKVzJcR6/7s6KkCxK4BC8XDXaxa0kg+709Sc=;
	b=njFfk0iRKz70ZUcWFU6wDSj6AhtKzQrIXmx8CwmEgJJg7NSF7CInBdIniz3okbFIxCoA
	 0UbO1J12TUCisFLlrHFZeUrR9YmHI+g+P9s8ygbkU+cYmaEE4HLZPMzCw3mXk92aYOlqj
	 qJAce3u9H88LnCpNUHSBAf3poPghKXklUWPIh2PryguKDrSq+kP6LY5lMXvPp9KGPcd/6
	 uSfqjo9L9R5H7in2AfYvoOU7XeUltqrfs8h/BJODzJr0TIL4SeY8RibzRU+3dHKbX9zve
	 q8/IgfF9BT6w+zXfd0G0CtbKkUHciUcnMAVWBwjHXu+yef0wFP2fMJ0b9SFazytnZ0w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796049017;
	bh=pdqsn6OjKVzJcR6/7s6KkCxK4BC8XDXaxa0kg+709Sc=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WDd1bDtmcErhllFBx/mqJkpB5amfMpBLyjq2thHm5LxP2+H/HBAYw0vL2V+D0mUO7
	 Z9Ff4M3NHCJ7NzAbhwiDfRglDZkk85FU/MNjmCQ6DH0HGEITDjlBKo/f9YLDt7xaZv
	 w6Hbbuaqn5AlzeMWKtD5V6sRigMU4P5njlBttJsi+Y7naWUAMYLnBiVd58cRq9g+1p
	 BrPxHOHoSVGhKI9HkZ7ormp40hDXG64K6zyP6DbTvCXp9DMZZVoxzmPeSIf1A/SSt/
	 P7Glk4F9oElq+9L0pQ4eUpb8DRvYt63l42jr43y2Jn143qilgVVIWaadPESfUeTGJF
	 TU5IhfMgMJ30A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 485A780DA6;
	Mon, 30 Nov 2026 14:30:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D96C49D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:30:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0F8ED406B2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:30:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cQAV1_zYpswn for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 14:30:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EAB864060E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=kontron.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kontron.de header.i=@kontron.de header.a=rsa-sha256
 header.s=selector1 header.b=Lxv2+RTB
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EAB864060E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kontron.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pdqsn6OjKVzJcR6/7s6KkCxK4BC8XDXaxa0kg+709Sc=;
 b=Lxv2+RTBpBp8XKyQQJFDqmLEhK2pUy2OmJly+aA5gymwPZcrRIq9d9Ftpn/QxuJ/8nyvs9f7kRLHDEWzVRQSfRK1Khu++2wY3lDzKNfDwD7MlD2U+riOyk6WeKCfkCq2MzBuieLYV+N2a4Z4E2Idn+Na93JBExKruniL3L0XtfbnVCoosyu9FM/qPlF2089HVoXUEhOm57bxgG7+SeuHDY4rfWq80aL2vOW7hQhbX2A2AS5OOkmG/MZ+Zs64uQiRzpzJx/Tx/D4Mb3/vRBTI+7he1tYV40BATOGhDoL+v/I7Gu7QjRFjSS/cWzxeNOPlA6IfF02B4+lJeaPMM7Gqqw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.de;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by AMDPR10MB992293.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:70c::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 14:30:06 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0688.006; Mon, 30 Nov 2026
 14:30:06 +0000
Message-ID: <dd51d5f9-b83a-4b28-bea4-03670f26c485@kontron.de>
Date: Mon, 30 Nov 2026 15:30:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/11] arm: mach-k3: introduce basic support for the
 AM62L
From: Frieder Schrempf <frieder.schrempf@kontron.de>
To: Bryan Brattlof <bb@ti.com>, u-boot@lists.u-boot-project.org,
 Anshul Dalal <anshuld@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Paresh Bhagat <p-bhagat@ti.com>, Swamil Jain <s-jain1@ti.com>,
 Udit Kumar <u-kumar1@ti.com>, Chintan Vankar <c-vankar@ti.com>,
 Apurva Nandan <a-nandan@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>,
 Manorit Chawdhry <m-chawdhry@ti.com>, Shiva Tripathi <s-tripathi1@ti.com>,
 Hrushikesh Salunke <h-salunke@ti.com>, Neha Malcom Francis
 <n-francis@ti.com>, Andrew Davis <afd@ti.com>
Cc: Peng Fan <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>,
 Dan Carpenter <dan.carpenter@linaro.org>, Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>, Daniel Golle
 <daniel@makrotopia.org>, Johan Jonker <jbx6244@gmail.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
References: <20260804-am62lx-v4-0-01746157643d@ti.com>
 <260a4db7-8cff-402f-80e6-ea8b2fb93148@kontron.de>
Content-Language: en-US, de-DE
In-Reply-To: <260a4db7-8cff-402f-80e6-ea8b2fb93148@kontron.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0409.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::9) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|AMDPR10MB992293:EE_
X-MS-Office365-Filtering-Correlation-Id: 42586700-73f7-4d8a-f655-08df4eee6db5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|921020|10067099003|56012099006|261028144727099003|261026140227099003|261021135927099003|261021121427099003|261022075727099003|261102123227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 57xm7kOJt/f616/vb9VsI69vDiVw95rucxHp7iFBmvILTiTUuxw0/fZu0H5vxgYGSqA0TCqpW5tTpxR8L73A5Xqz0EBELF/49gDzHUX1gVJbuvZ8pZpnJdC16EwhDoE/9Jq+Rvdg3Zq9UNvhSWwBj9uRQyLLHS0yQR5RCv8yDdYAS9HJutanXKrn8OP+NGgCxOSmXyU4Ld41//eOu72PkyAuu1XEE3uqnE5Y3b4bIOc884gvuezanT1P0E+iqGek9MNiRZlPU0kl/dFaagc03TXqYlNX4evPI5iV3G2by1M+FP8E7a8n9bFgBLSOCEIrau8Mmx6DMhDZzIjAlZrVM05RM9Ly/lV1wio+j+e1jNGyAGyMWRadsiZEHdQOY/WkDGIpEGCW0aKWynwd7wWAjZZZ5VAe8i3cwyEsAqYYq0IMw4meZaXiIW/bBtC9lsk1/aZu33yR55bAgXh7XnXv3dB+cbOkyZeGFwHTUWt+p36Wa8SG/7CNQTHjTU3eBcbI31e/MzAAHqqHR7B6wgWkubgD4lLVAV+zIC2vkJDBJSQCMs4ewfnOm6MixWM72gBiEmok99vQtTw6i/ohcXvuHAqFywHxvQT7aUOmtxFxZkwMq03mvsuXfByS3FsvlGmBtaxc9NlkLh6/OY3DjtC52peh6qgpIpqZuPq2Wn+xZWw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(921020)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021135927099003)(261021121427099003)(261022075727099003)(261102123227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFpCNXRaR3RnUjNFUG1UZTlqK1dGc0ZZVk8rc09pTExlTGpLSjB1R09sc3hH?=
 =?utf-8?B?Q3Y5ejk5bGhBRUdoQVByMUYzUng2b2NGK0VHUEc3YU8wam9vUWVtZFVrUStJ?=
 =?utf-8?B?emNDK2ExRzc1MXdrVG9RZkxveWlVQjFyRVY4OVVkQStMM3NJenVSZTJiK3hS?=
 =?utf-8?B?bExvVU03YjhCeG5sYUlTaXhSR04vVlNlc1FoU003SmhvWVpZeDduKzlpK0Y4?=
 =?utf-8?B?OHREdHdZVFZqdjI3Q0hkM3I5T1RiZHRPbytvTVdRd0ZFdGQ2c1JFV3lpRlhy?=
 =?utf-8?B?TmlYNmxtNXBWMzJia3lxZHk3NGdFSnpiSlNLZlcyc3hYRngrUnVlNS8yUDhk?=
 =?utf-8?B?NFJkemlPeXNuQ0R5b1R3UFQ0NUlDV3kwZlFidCt1L2xHN3VvTm41L2dwSFFP?=
 =?utf-8?B?ckR6K29COUtXSnhyRzlVUmhiVEp0WFVhZ0JjaktQcFdOU3hHa3V0WHhjeWZY?=
 =?utf-8?B?Z1FxaW1JNW5BMWhYbnNRcHJva2pvSmdKWkdPVEhFenIrSjhJSE5XYy9Ud2pD?=
 =?utf-8?B?SW5ueXNydXhrK3BwSW5iTUJCSmcyNndMeVJ4QmxOeThnZXVOK3kvaXBYMUNU?=
 =?utf-8?B?R2lZOW5wWWkvRGNuU01VK3BqZDBSTXV6Y0N4a1F4UlUzSURrUi9lVlJlTnFM?=
 =?utf-8?B?eGVYY1YvdXl3a0U0YVJZWnJ1cTcxdmtFUjZjMmM0bGpMakJjTTIrZm40dFZa?=
 =?utf-8?B?bDE5Rmx2QnB2a2xSNy95MUxiT3UzaHZqSW9xSnZmVDJLMWwxSThxM05ycE15?=
 =?utf-8?B?RWNub25CRS85dm5yczcrM3VZaFpPLzRUZENFVDBFbGMyODRLOU9UM2xRUUtE?=
 =?utf-8?B?VVdXTXBLSDJuOUNZeGN4azE5SDJIQm9sc1p2MVRyMWNOL0Nhc1RoZTVlOHV0?=
 =?utf-8?B?V3B2ZE9XTEtwK2lEdXA2ZXh4elJXYlMrZFdFRk9Jc2p0LzAxLzR3WUJnVEpS?=
 =?utf-8?B?TnQ4dEFxa0lWaDJFR0VabjEzZ0dSZ2ZXbFdNY0diNjB0Ny9uSDBYNGNHMk1W?=
 =?utf-8?B?cGowQm9oZ1Jtb0xRbGRjNWpRSlo1YlFkaGpTN0VHWndoeTZCY0tYTWdUUDJ6?=
 =?utf-8?B?bHFWZldwSGwrblVnN0lSS28xSGxzR0VkSFNOZ201cUpzZTIvT2ZPRnplOUJ6?=
 =?utf-8?B?ZlgzQ2tDQUNGdGtETzI0b0E0MmhORVM0Sm9UMU9oaksrL3NGL3ZvL05qM3Z3?=
 =?utf-8?B?b0dMWXhMMVJHd3dkV1N5Q2hrMkFWRmRYYnorZEd3VHR4OUY5clU1KzdzTCtq?=
 =?utf-8?B?bmxKazUycDllTE5tVm9DUlhhN3psSGNrN1Q3U2tSbFVYVG9jcEJFTll2a1RF?=
 =?utf-8?B?Vlk3WGEyTWJuYmVQKzUwdXB0N3Fjb01pWUg2ZEdPcld3Y1RnUEpuSnhLVTZ1?=
 =?utf-8?B?UjZ0WEcyWXhDZktFTTRjbEswOUZ1cnYydlJIdU1yYk5qNndrMGV3dlZPNkZD?=
 =?utf-8?B?dTRNMlVPMkJUQnI0NDNOckdMUk5pRjlFT1V6OEJQb2hHVEFPbW1DVGlVR3RC?=
 =?utf-8?B?Q1BVL1VxOXRZQm41bHdtVlhGVUFHT1VUQWlSQjMyOXpqcGl4OHB2WURFZ3ZG?=
 =?utf-8?B?Yk8yWDdVcUtnbUQ2UjZYcDJZSWUyMEkzYnZMcHJsZWh4czE0T3BsQTdrRUdF?=
 =?utf-8?B?NmEvVkFCTTJJcEh0MHVVTWFybnJxZUczUk1WeGEwaHZPQmtGSVFlTkdpZk5B?=
 =?utf-8?B?UVk2cmp3YTdMT0xhbWEvQzJUVlFlT0JmVnQ3d3FnZ2RXbnN1VlFjRmN1RHlI?=
 =?utf-8?B?Q3ZQY2NhQXRucyt5Mm84Y2psQ2hBQStDTUZuQmJmQThHdEZUSnNGOExZRjlj?=
 =?utf-8?B?aHpZVHBDbnloUlFXTWxraUNMZ3NhUnUyK29qSTBINVBEdk5FdEFzWkRiVjRr?=
 =?utf-8?B?bkxub0Q3V01hNUV3dThrTEYyV1k4cEZXWFUxU2JHUUhzblBmNFl0amdFYVYw?=
 =?utf-8?B?bVJNNTVtd1UyS1VQV0ZaTlBNU3lOM2RXZHNvY2tkOGNVMkMwSWJCdmRibU5F?=
 =?utf-8?B?RWMxK21CTjJuUmJ0WU1PQjY3NXZzemNzOXZIOEtiVkJ1SFNxYVpOY2kyTVVB?=
 =?utf-8?B?NEg0QUVCSjNQSkJMQWZrc0xMWGp2L0Q5THNDN1k0UWhRUWUxM3BmT0tlc1B1?=
 =?utf-8?B?ZzV0ajQ5S3lha3EyQy9ZUTR6bkwydDluTHV0UHdkVmE2am0rOE1CUnVieFMv?=
 =?utf-8?B?V1RwemJNYlFpOUl2TnNvYk1aVTZLUXpaaThvZ0F2WkVpTVdPSGpZTTlqb1k4?=
 =?utf-8?B?Zkd3NnVsTUNKVjlDUlFVaDRSOVFpZGdKd0JDcG5ONFdYVFhiMFJrTUZtSmVn?=
 =?utf-8?B?UnR3UWIxZWRXNTlWZUZidjBjVWFqczA4ZGZXWmo4Mkh4Rlc4dDdVY2VMMEtI?=
 =?utf-8?Q?fQH4XSTc3WWOTX3Q=3D?=
X-OriginatorOrg: kontron.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 42586700-73f7-4d8a-f655-08df4eee6db5
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:30:06.1898 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SyduA8VQND3GsBaUmtvhg3P/Ou7bmXdnefPaqXPOIoCehR2ejHZ1DjSGFqU5/ZSuS9Sa4wuXG9CkFd8tX6Y0h3epZFq2yvCL7ymFJxIXK1g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR10MB992293
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.09.26 13:01, Frieder Schrempf wrote:
> Hi Bryan,
> 
> On 04.08.26 23:54, Bryan Brattlof wrote:
>> Hello Everyone,
>>
>> This series adds the initial support TI's AM62L SoC family along with
>> the AM62L-EVM reference board.
>>
>> The AM62L is a lite, low power and performance optimized family of
>> application processors that are built for Linux application development.
>> AM62L is well suited for a wide range of general-purpose applications
>> with scalable ARM Cortex-A53 core performance and embedded features such
>> as: Multimedia DSI/DPI support, integrated ADC on chip, advanced lower
>> power management modes, and extensive security options for IP protection
>> with the built-in security features.
>>
>> Additionally, the AM62Lx devices includes an extensive set of
>> peripherals that make it a well-suited for a broad range of industrial
>> applications while offering intelligent features and optimized power
>> architecture as well. In addition, the extensive set of peripherals
>> included in AM62Lx enables system-level connectivity, such as: USB,
>> MMC/SD, OSPI, CAN-FD and an ADC.
>>
>> AM62L is a general purpose processor, however some of the applications
>> well suited for it include: Human Machine Interfaces (HMI), Medical
>> patient monitoring , Building automation, Smart secure gateways, Smart
>> Thermostats, EV charging stations, Smart Metering, Solar energy and
>> more.
>>
>> Some highlights of AM62L SoC are:
>>
>> - Single to Dual 64-bit Arm® Cortex®-A53 microprocessor subsystem up to
>>   1.25GHz Integrated Giga-bit Ethernet switch supporting up to a total
>>   of two external
>>
>> - 16-bit DDR Subsystem that supports LPDDR4, DDR4 memory types.
>>
>> - Display support: 1x display support over MIPI DSI (4 lanes DPHY) or
>>   DPI (24-bit RGB LVCMOS)
>>
>> - Multiple low power modes support, ex: Deep sleep and Standby
>>
>> - Support for secure boot, Trusted Execution Environment (TEE) &
>>   Cryptographic Acceleration
>>
>> For more information check out our Technical Reference Manual (TRM)
>> which is located here:
>>
>>     https://www.ti.com/lit/ug/sprujb4/sprujb4.pdf
>>
>> Happy Hacking
>> ~Bryan
> 
> What is the current status of this series? I would really like to see
> this find its way into the main branch.
> 
> Thanks for your work!

Ping! Is there anyone at TI who feels responsible to move on with this?

Thanks!

