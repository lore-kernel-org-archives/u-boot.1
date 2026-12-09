Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA97C606A325
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 18:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ywFhYkT1;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=Auqx2Mw+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EE5160AEA;
	Wed,  9 Dec 2026 18:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TS7-xtFJS9wf; Wed,  9 Dec 2026 18:04:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 242636069B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796839460;
	b=k/fyOmSTSTfZiIbl9tYOqUJvCtgB4IATbdv4GneXyoH/JbH/1CKnMrHQ8i9PWfU1yro1
	 /O1Doqv28cxCJ8ZTP9nxjqILWPRs6JHqJRsfWP+8nIb858k4YFntRTIp7MFsuGd/SgW4e
	 0YZfHwqKw3nM2D+FV8PZ3Gxacf7eJOhBO1ScmSKifHm0wHNW3vzH3HXC3xD9ghOpiYPSP
	 9ywpOWKb0bjUm1JDnFqOYlf4Trfo/u37RAjX1tMItF4D0MqD13eQIbz5IhXyxsjqFikJO
	 ldGbHykqYJJq2N1XEy1hcOfHuXDKKd0TcqkMvCh16Quo47aDr+T2ebz0b1XVAk27cxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796839460;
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
	bh=l1kNJ2w6Ks/J+rs1SejQv1bXz5fnhCp3U6ODcHK3k7A=;
	b=b1mF+gsg2bq1+9pO0Q7SkSY/9KwOmgQP271Q4ykZp7sfLl0nFLh+cF2+t9LDco0DvdXL
	 YO8lNKaFO3WF+eWJ7wfKZQcqAtNSPuzeO3rX3iy1hZyIWasUlah09CtmWiTY1RbMM6P0O
	 dRa4igVrvHRuiUVQ8vgpbDrxhkysm7nJ36i/kwHOiy6kL5N0PXCREsp0lEx3tT6VFK1Fw
	 0qa5aYl66jyecqIfZOjt7yWXR8/a/ASJDiedhRzmFd1ZmP6V065sait4cD2XSSdMa3FI0
	 Fof9t0JZwqHID3ZF9RR0zJZ9/sDaCXuIonZhjLhUPxjty71lhJlYMUzBY8Io5bxthNw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=cherry.de;
	dkim=pass header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=Auqx2Mw+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796839460;
	bh=l1kNJ2w6Ks/J+rs1SejQv1bXz5fnhCp3U6ODcHK3k7A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ywFhYkT1V0Z92CT90bmcUzHLFZW/ofq8f5sNZ4x2viYwponDQMmFl129ej5RYe/X2
	 hzCH6x6wZ+D5LiknmLf/w/K7iYFIOS1t7ul8xnzGjJ1qUJRnf1btM4I41GIf78YHWc
	 sSrVJCom4RuuMNI8Nkik1hPLQ+znAMOx0Rl1PlMr9FzYWBFZu9CXEiB6yJuJS2zCIs
	 mTkUE8jscm2bqlPTSYPuW6ijQzlQ7+f5u3ciDxkpij/jiX0eJtecIgTZ34PkMF9c+Z
	 RhLBGsguNQLfxDOaezr4wrTH2ziTYgr2zS5OYx9uE+w38aQ6aAuyq4RtkP9B/qMYJk
	 vkgtltcu+kuzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 242636069B;
	Wed,  9 Dec 2026 18:04:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E4CB1C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 18:04:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8B9EC6069B
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 18:04:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cu9wQW6iKkss for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 18:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1AE560685
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=Auqx2Mw+
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F1AE560685
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 18:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l1kNJ2w6Ks/J+rs1SejQv1bXz5fnhCp3U6ODcHK3k7A=;
 b=Auqx2Mw+aaL+PplqIQROx+zdHxa2LDSGmU0vOEykxnExYqiZBIfxFeBaS/iGDaPdcDjVl1CuVNKpAC/gQqWgS5jbWCfVr85jdQQxu6AjUNXkWxrDQaMtWAcp3gsCgku57VuCXXC7SP/dlEqaFzo705WSIMCD+G/WgdldH+T4Hf4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PA4PR04MB9221.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 18:04:09 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 18:04:09 +0000
Message-ID: <480ac45f-fac8-4cfb-93db-7acc6c96a3b3@cherry.de>
Date: Wed, 9 Dec 2026 19:04:08 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/5] binman: test: only run OpenSSL engine tests when
 engines are supported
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
 <20261204-openssl-no-engine-v2-4-b93d0d3f1986@cherry.de>
 <179676875092.2112139.301178629238382652.b4-review@b4>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <179676875092.2112139.301178629238382652.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIVP296CA0007.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:357::13) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PA4PR04MB9221:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9cafcdc5-7dd2-45c1-9098-412c7e925cf4
request-id: 869dfcaf-194a-40c9-76e5-08df561ed2dc
X-MS-Office365-Filtering-Correlation-Id: 869dfcaf-194a-40c9-76e5-08df561ed2dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|10070799003|1800799024|366016|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|261026121527099003|56012099006|10067099003|261102123227099003|261021123027099003|261026140227099003|261022105027099003|261021135927099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: rATTvoTn1u0uZzqpI+cWpdPBVfyKX1Ztl0M/XDJ2qMeBrmqwp36NuE3rrLQ3KqwETbAbgwR5iydns3KY2hKWGHxmlOx14PViMhPEaJYREavD30PXCAEBDqWZQzIaMJfOSi3eB0JwcSxW0gpR4jhxYzApsGVJquOJ7GyQqgo/YTrtJbVH6Tn3OG90C65am0+RAAcib1A9voQU3MVmphdoQ7Ij9Rzdw+TEuDa+LMv/V/of/pw5iLen4lfPGdPaB61rDpQ6bDBQCzRtPx5TAlT3MaUf58BP15mVI32pp7xJjembnAnW2NDTDgbxet2pjEhwAVRjVnqxdAj6uzX6IDQK8eZAI/n9Ue3qfvu1Pmo8JNvAUKWRTXymbNz6/SmYaQ+nM8Ycxz+z9QM6qcHIXUubSsa3bs9bsy2myUlwpMrehAlQ+b0fh3PDTs0GACSqqVKWBtdMKx3NvP7F2XmzJLzCU1SH40aPCL/SUizIFgfufiilfBDJdDohnVnazy4XCtNczvRC9eV3+IplZCAkSAHMKhtQ5wGOa14k2JcWoLf5IB9+nTiz/t8AGoq6pUfh34AyFP2epFUlEggGOt7viQrnibV+aH5hnNjnhfKFRcjQviQ2cs5nXjF2vDrh7pcXCcZQtFr1UBgOB33D/Id8THCtYPAThaiKMLCDjjeiPAz33jg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(10070799003)(1800799024)(366016)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021135927099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T20zOGVFamVNei90VWhKVUhKR2NYK0FhZDlMUG9uQkRIWG14V3BWZG93Y3ZW?=
 =?utf-8?B?N3o2NWlpVzNmR2JQL09FTXhJRzdBM3VuQ01LeG9pZ3FUeGd6Mi81ZE51V1lx?=
 =?utf-8?B?a0lOQjdKREZVaDdlRy8yMHdlTXprcUZxOFdFQnc5OVMzL1ROZHBnYk82a2hy?=
 =?utf-8?B?NzdKZmFKRGhRMnVHTFNJcU56SmVhSWhIckUxcjBVVVYvaHNFTWNqWW5NbWds?=
 =?utf-8?B?ZTY5VVVTMzRCYTJwOU9iZjJoYWdSZFhSZUNwWmxxZjNFOE5YOE5qYlprd0Zz?=
 =?utf-8?B?QThlcW50WjJpZVE1UGM0cG1XWjlRSjA1ZVByWGZ1Y21NR1Q3UzdmZjN5SEdm?=
 =?utf-8?B?RkNmRC92VW5qMmFESDQ0ZXk3aFFwQjF2dzVlVVEwL1B3NUo4bzAzQ09rNGUv?=
 =?utf-8?B?Rm9zTTlqQTNvQ0JiYmJCaHVObG9KdWJtcWxIKzZYcGZ1cDFMMkFGbHppZHFU?=
 =?utf-8?B?b05tU1YvZzFTdGt2UkxPYmdTemhrSnByZ2ZXTmRsZEZNejZxOVBTeHVlRDhH?=
 =?utf-8?B?UWRpTWZoQkh0R21IcTNubEpoZnAyMzUySENBWHlIR2dFclY2ZTRBUGsxSmUy?=
 =?utf-8?B?NXFmRWFIei9Ya21rbjBYeUNWU3YxU1VYRUhmU0xwRVVmZlBEWk1nYXhFTXRk?=
 =?utf-8?B?RU5RNEVFdUVtWUVYaW8yV2Z1Z21uRVVxemZQUXFjUUphdm1PSWIxTWVyUUhE?=
 =?utf-8?B?dzRmS0drNXhGY0RqaG9TWXM2bEU3RkUveXBKSTJTdmhCMWhtWHU3aHlXc2Zh?=
 =?utf-8?B?WFVpT1k5NllOd2NKNSsrZWg3RzFnU3BxcUhNV29sa0hYOFRlVzNKSk5Zays4?=
 =?utf-8?B?U3lObnhEUUJURUdsb29zSGx3SE56aHhuempqYlVZRFdybTZHMmxZTDlnWWwz?=
 =?utf-8?B?MlpvVkJ6RHJCUzBSYmJlUjdqYlRGQk16QlR4cFZERjRaa085T1QyL3lqeHpk?=
 =?utf-8?B?UUNQL1pRNXg1MXlMbXQvWXJSUG4xaEoyOGFrMkJOVE1YRGpQSCsrV2YzSFFK?=
 =?utf-8?B?UjQwRzV3cmZTUmd5dGJwNWRrR29ZK1hZdzR0Y2Vidnh6N3kxR2RyekNoN0Uz?=
 =?utf-8?B?M2VCdWxPTi92cCs1b2cwK0pGYXgwRHd1bHNLNzA2dmZ5aEtNaXJZWGRPeXdp?=
 =?utf-8?B?MVdGMmtVb0d4SmRHcXNuUWhrQUV5ZUpRTVRLNE0yUlFib1NnR0x1a1p2ZURy?=
 =?utf-8?B?YVM4dkx2TzBvZ1pNR1cwTjdvaU03b1hPMFNvTGtac3VSUDNwbE45bWtVS0pt?=
 =?utf-8?B?ZUNIS2pZL0hnd0dPeGxlVEwzZVlZSnFoR3VGVHhkVFY5N3p2aUMxUGFjTGF6?=
 =?utf-8?B?UDFLc2JkdStBSm5jUC9zbFZsVTgrYTJ6QTBHVVQwQVFwWjlOWVkzZHdycUJ0?=
 =?utf-8?B?TXpXWm9aSmZIWlRQVnl1OFZsWjF2ai92dG5Mb2NZQUpEZWRKVkVZOVZSb09W?=
 =?utf-8?B?aENSQ1d2dldiOXVPanNKZDQzbjVxR0o0b2JUcWJFRm1IZDRHems5WUtvbU9F?=
 =?utf-8?B?UDl2TXJ4blh0SEQrL3hIbzI2eTRoUUVmdkdzbmdvcFVHc0FwWmdNTmZVQ3ZY?=
 =?utf-8?B?Z0x2eElVYnZ0QUpDVWVJeTFhNitUaFRtMDdFaENJVVVhVExadFFsM1VNZERK?=
 =?utf-8?B?QWpjMVNXSDRaWHNkZFl0djNGZUZMOTlSeGhhNWxIcDBxaGNJaU5uM09TN0ZZ?=
 =?utf-8?B?MmswZ2ZLZFNGOFZFcFdGQVNjdWViZHYvM1RwRDZIZWU4dzFyWTBUUTZBQnpz?=
 =?utf-8?B?U0pLd3pOR0xKTlpDbmpWS1dyeW5hWGZYWHB2UEFsYlNkMTlTd3p3ZWZvWjhJ?=
 =?utf-8?B?ZmFVR2hxNmkxRHdDaTQvc0VTQUhkRzVHVWtxT3dGUDgzWm1KUU0zU2RIMFo3?=
 =?utf-8?B?V0QyNWdwQ0R3TmVVamNnQnV3bUVxNU5yalZvSDFRMWhtWGVIdlZ0VVZDUk5u?=
 =?utf-8?B?V3JMaEZJOFhSZzhIOU9mSmU1RTlZSmsvdmRjUk9VdlhWRXRkVWN4am9hT3p4?=
 =?utf-8?B?REZybnQ5V2VzWG05c2VZMnhYL0VGSnI2d05mc3EvcVRxZXptUHZnTzkvOTJt?=
 =?utf-8?B?U2lzYUNwdDJydVVmUDF0TmNDVmY0dW9DcHYwcDBTS0x2Z3htbVYvblQyOUhG?=
 =?utf-8?B?L1d4cFNFeEFlZ2VUTWJHTTFOLzMvSEdERnd0WEhMRk9kV2ZNbmw1WWNpVkZt?=
 =?utf-8?B?aXBGVERVRGJyUU1rM3VpR21vekpKQk0rNHdWbktlaUp1QUxGQXlKL3lqWk83?=
 =?utf-8?B?dnN4aG1xeE9KcTJ6U0NCOGZUVStKcHBQMmk4ajYyeitLNVI5Z0ZidjF1SXc1?=
 =?utf-8?B?VEl4WU4zWDNVaXRMZEJqK05zUFNXSUI3ekd5cEpTRjc3eG1iOGgwQ0hQOHh4?=
 =?utf-8?Q?4VcjEfxgD9WVAA7TDjuvDC9aF6oudZCl+AT4WtfNnLy8f?=
X-MS-Exchange-AntiSpam-MessageData-1: cAb6MWFt7/EZNlVJfAahQBKBt2B9E7foBTs=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 869dfcaf-194a-40c9-76e5-08df561ed2dc
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:04:09.7616 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AdXHHRGiRq9qX1Zfm2/atTZt/x3K9TSr6xq22N+/oLd4EqCa19LCmw3Q7X0K0MuAaj//mkm2U3ER7Q37WA7saSqbHgRZ53N26FXWQqAvT3w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9221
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

Hi David,

On 12/8/26 11:25 PM, David Lechner wrote:
>> We have tests making use of OpenSSL engines, and they depend on engines
>> being supported by OpenSSL at build time both for compiling our dummy
>> OpenSSL engine but also for mkimage to be able to make use of engines
>> (via lib/rsa/rsa-sign.c).
>>
>> This is an issue because OpenSSL engine support has been deprecated in
>> OpenSSL 3.x and is removed in OpenSSL 4.x. This is an even bigger issue
>> because Fedora decided starting f41 it'll not ship openssl/engine.h
>> anymore by default (one needs to install openssl-devel-engine) so the
>> binman test suite will fail when attempting to compile our dummy engine
>> or when trying to sign with a PKCS11 OpenSSL engine.
>>
>> There's a bit of a dependency issue because *technically* Fedora (41-44)
>> still supports engines even though it declares it does not, it just
>> discourages you to *build* software with engine support (you need to
>> install openssl-devel-engine to work around this). So you *could*
>> theoretically use engines for signing FIT images, provided you have a
>> lib/rsa/rsa-sign.c (via mkimage) compiled with support for engines.
>> Considering we build tools in CI just before running the binman test
>> suite and that I'm assuming people will follow this to run the test
>> suite (I do), I made the decision to have mkimage and binman come from
>> the same U-Boot tree and thus trust what Fedora tells us is possible or
>> not by having a small tool follow the same ifdefery we have in
>> lib/rsa/rsa-sign.c to gate engine support.
>>
>> Note that I know binman tests isn't the right place to test mkimage, but
>> the signing infrastructure already exists so I'm abusing it right now
>> for that purpose, until we figure out a better way to test signing with
>> mkimage (without needing to run the binman test suite).
>>
>> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
>> ---
>>   tools/binman/ftest.py                        | 30 +++++++++++++++++++++++++++-
>>   tools/binman/test/Makefile                   |  5 ++++-
>>   tools/binman/test/openssl-engine-supported.c | 11 ++++++++++
>>   3 files changed, 44 insertions(+), 2 deletions(-)
>>
>> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
>> index 567ffa96b2b..73551929bc8 100644
>> --- a/tools/binman/ftest.py
>> +++ b/tools/binman/ftest.py
>> @@ -8472,6 +8472,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>              OpenSSL Engine"""
>>           if not elf.ELF_TOOLS:
>>               self.skipTest('Python elftools not available')
>> +
>> +        ossl_engines_path = TestFunctional._elf_testdir
>> +        try:
>> +            tools.run(ossl_engines_path + '/openssl-engine-supported')
>> +        except ValueError:
> 
> Is this going to swallow other errors besides exit code of 1?
> 

I don't think so? tools.run() raises on all non-zero return code as 
returned by Popen.wait(). See tools/u_boot_pylib/tools.py:run_result(), 
tools/u_boot_pylib/command.py:run_pipe(). What are the other errors you 
worry about? This binary can only return 0 or 1.

Cheers,
Quentin
