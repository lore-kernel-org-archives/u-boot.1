Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0C0606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 02:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E+qJvMCp;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=x+XvFl7V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 67CB9405F3;
	Fri,  1 Jan 2027 02:01:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JBTfYJ713IaG; Fri,  1 Jan 2027 02:01:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ADF44405FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798768892;
	b=doEpcoAiZ84elUycoWnyUcy8QwcnkdNrx+ZchQnuD4YdWussKcQthZmtbkrfcnyqv5WY
	 JqPMNelw7QeawdTM6egbOHzXiQKBSXscYYD2H/55vHTYh7x+aBQMh+hdk8vTsYDVAo5ra
	 XEZ2gblalwj019AFwNvNO7YeuOoWdq9VM1DzwEM7cUYW5yET2M8DH08MKj4TLA7Gvd7sc
	 K1QEkVEgAi+IQi6Qq8I5plnfz5TwlvzNcg5mqVyjlxj9v17h4t0Vebtnx+BPsGe8vX5th
	 JSXUfJN+P3pn0ALV/mRj1FnuY18WJ1Rlfib5ajmAEHD/yujtiXeUZOAaVm+P933endA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798768892;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=MO9pZvW1nwOEJyG4aO6xzdYc3vNjfilMMAwhgnW7jLY=;
	b=PpPc4wtp31dV7Hjoujf1tlTm46cPpRAj3Huaufeu7MH2tSrZjx7+69ZpukM24Nxg8fJx
	 G/i7PauP8khS4zNj/l26sr/ngNJ4PDN8Xr3rWc/dvA1i4tgG/ryLaehdINN9ybzJdaKBI
	 iVhA8BFazIAnpJQCYrs53AJwnhLfOkyYnTwRXPrnfCxIWn1d4lwof/z242JwJKHVtDaDo
	 UJBH9cri1MEDbXrhGGqSf8KtkVjHcmrBkjf8afcSI0N8j0zejWOTBOB6Ah87yULiI1Xqk
	 kwqu9qKynwSRmccYXhyQmmtsP0rksa/unNi53rPULDaUlengJAZT09nxQXjpHUMH58g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798768892;
	bh=MO9pZvW1nwOEJyG4aO6xzdYc3vNjfilMMAwhgnW7jLY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E+qJvMCpDoCOFYFSvnJsN9fWxXA+9oL/NdpcliXFn6zHfNseY6muAQ5IZN9SZRv5V
	 BsfQjZR8P9enDOWGzHc5eV+gMvFUC6COOOqmJwKAN9JdEDT3XDHGEOST9rGJ3VwREI
	 I9yeIbfKAkXlRraFHaLhpbUiqTf7ZpFYjo7ZvHsRaSJtFjx7wqSlo1zhRy88zaidNZ
	 dI8pOQDjD4XE5jDTtCCDWwmqx9ywQILHhxg2Y2ik7AFVXMQchVOPeQGHoR2QMoQRnd
	 NTlQlYVogZeInoH7ud72ZZ7JCR/T5q/zX6DCBZ9ivbFULf2z/KxIFGxeGylU9OWa1J
	 xGx3Fab4MDKFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ADF44405FB;
	Fri,  1 Jan 2027 02:01:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 95BDA1184
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7BBF4606EC
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AnD-gUh840Np for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 02:01:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 439F260698
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=x+XvFl7V
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 439F260698
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MO9pZvW1nwOEJyG4aO6xzdYc3vNjfilMMAwhgnW7jLY=;
 b=x+XvFl7VzlYxPyzwzjROOITzOzxDop9rqYxmji1LKD4I9NulvnCPoiZH4jBMKnITLO3rGZA1XMoe+7o719G0ZNEyk5rDWZc7QQjjlcgTbj66AJa7ZJAAbWiJYxj6Rw528kyOc1Z/h9YP3hr7ITie89cTYiisdxyStXr7qV74QKG+TuTG/kLUsu0AOmX1+9J02I19D9lUV0y8RNE0vMqRNDHQH6NqCQ63jP9bekurg84oo9GTQ/FSlh9ksO8jUKN0Lzf0Ysr/IZhUk67XlbgBqcSGVdZ46VB6qZPk7zsvd/ONu177iWV/t02bc05qGytOwJpB3r4BQYFGIGiK0ewlBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by MMZPR04MB848208.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 1 Jan 2027 02:01:23 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 02:01:23 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Fri, 01 Jan 2027 09:56:52 +0800
Subject: [PATCH 1/4] arm64: initialize the frame pointer register
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-dump_stack-v1-1-4995fb517cfb@nxp.com>
References: <20270101-dump_stack-v1-0-4995fb517cfb@nxp.com>
In-Reply-To: <20270101-dump_stack-v1-0-4995fb517cfb@nxp.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Casey Connolly <casey.connolly@linaro.org>
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Greg Malysa <malysagreg@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Thomas Perrot <thomas.perrot@bootlin.com>, 
 Josef Schlehofer <pepe.schlehofer@gmail.com>, Peng Fan <peng.fan@nxp.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2P153CA0020.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::7)
 To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|MMZPR04MB848208:EE_
X-MS-PublicTrafficType: Email
client-request-id: 492c188d-e9e0-4661-acb4-cd1dcf8ed528
request-id: c36c4d60-6021-400f-f831-08df67ab2323
X-MS-Office365-Filtering-Correlation-Id: c36c4d60-6021-400f-f831-08df67ab2323
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|19092799006|376014|7416014|23010399003|366016|1800799024|11063799006|56012099006|22082099003|18002099003|261021135927099003|261102123227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6zytGG64P2bBhGhLcNMEPaZ4iE/gt9usCxlaAOVawB/ze0GMU7BH1MVNcRyfIPvTJ9F698c/JtHTxAsoudefzcbXb8yluz/TkKdWuwoW8jcdEszfqXUnH27YuExHKwVdG56sSCAtL10i486JFeYt9k6tik7iNsuK8n071zaZr54WK06UVsUlIqPOhngIiFt3wFo6w6+pyHAhH58qcuRSeQ0iqXHRp4hvC08fhcKH+e3U6tcRFBF5z3ffH/McSL6k2JtubWjNTAMdbjIjBKzVCU87mRuVyuJKEvKHjacO5n5f3Cs86unFqnrGHT6RFmIx9Z9p6/Wf12AzeTZgGcgq/iQAAEaF93b+mdbCXvwQyQYYNfptv6RU7nzxykNqLuMMqXweBiaXHdaEihMYsEuLBYyGtCkRaqvEvwzv+xsGg5tM92w/rCi1ok5XhGSW+8FVOq5AELL2Cdltlbr1/B7uqGzZK53Cq7wDznJNhMChZE5CcRm3w2GLyVex9zBxhh7dyLNluC7MfDmYxEteOBpxMEqMoNV90VWedlHXmP1QARm8jWxwbncwml2NXL4vk9dPxG8//mBqbjRThbxuuxfP2MyxN0aMvWXYFHrFiKDgdAOw/PjjdVIQ4dGuIUAXwhfhnkhSAbq2D+UnRUnAzvi1f73BEEIKyZCHJXf8eBgI0Jc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(19092799006)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(261021135927099003)(261102123227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVRCQkMyVGNUblBLQ2tkQUtGUkgreTdQQmhKWUgxZzQ2UnB2SUdmRWcyUHI3?=
 =?utf-8?B?Um5WK0RhWitnYkZYOTVOK3VkVWpzWVdJVm9RWnpaZDE3VlYxZW5oM082ZktV?=
 =?utf-8?B?RG5yL0Z5SVYvS3JFRGdjRFRLeXBOeDhiOTY1TXNnaEFIOENBNXJ1R2FpUUxM?=
 =?utf-8?B?dVRlemFkeHRqVWZ6LzBXaGltdnJESVNNMHc2WUs3NVEzM2dZV2pqb3BZWWJp?=
 =?utf-8?B?MUtaMDVvbDVKczkvVHNBQlVBVktUZjc3K2ExWDlCUTRCTDZKcDcwbG9kNTlm?=
 =?utf-8?B?VzRTaDJodmRKV1FHYWdhZmU5QUFUSWxEeHdvVVZWUEhoNUhTelJZdEtSV3BQ?=
 =?utf-8?B?czdIRzNETFRESCsycjc2akhCTG9oSGoya054QVcrTVBybmhRSTI3NU1UOVVW?=
 =?utf-8?B?RkZ2ZFVtZEROcUhkYU5uWit6a2Vib2FYam5MeGtNOU5iM2xyZHhYMHhxNGRZ?=
 =?utf-8?B?bVM1VkgzTmtLREE5Z3djT3NNMG4wMWdFbHJYeUNFTnJyZ1BNUzk1T3N4NWpj?=
 =?utf-8?B?ZjJTSi9UZk1Vb0pLUlQ4NlAzR1U4Q3lZUC96RGVvR1Arb29JcjRzNWdudk1D?=
 =?utf-8?B?WGZiVXR5T2lOZEJTWEdjVUQrcTA1RUpwbGdrK2xJNS8yWXQ4RmpwQ25NSWRs?=
 =?utf-8?B?VEJLSkN3VU1kNHpRQU9URzNXOVpmWWtDNWQ5TFozdE1aZDlQU3VGT1R0Q1Jz?=
 =?utf-8?B?Nlp0TlVtZE0zMDNYTDRVMk9vVG1MVWxXUUEyL3FPOHlkd1Y1bXdHRVZMVkRm?=
 =?utf-8?B?d2pnSC8rUUZWN1VsZjlRS2JPRmd6N1E2ekNLS2hMRjBhTmtYdVNjMGZXdHZI?=
 =?utf-8?B?VjBoMmlUWmtHOVFTcVQ5dDdWVGM5VVBLRndyTVE1U1FrS3pXcTM2WE11LzJK?=
 =?utf-8?B?ZUI2bEI3RmFBcXdwRmorTEZkVngxZmh4Q2ZSeTdEbUJiN0JXL2Q4ZDRZcDVw?=
 =?utf-8?B?R2Y2UVV4dXdlUWVZTlhEL0hldEdzZmJoSFJWSEVrQ28zbVRTMWRpR1JzZ0Yz?=
 =?utf-8?B?aDRIeTN0RHhVUk5ZY2xWb3dWRWhHUUNqdS9odXFWNFZBN01xNmdUWjQxTnRh?=
 =?utf-8?B?VnltT1VOeFU5c0l5SWR6SzBnYUtIcjA0ZDAzcVlVWGwrem13RnU1YkdFVmRJ?=
 =?utf-8?B?Tkk3RTBzaVY2V3dBZkdHdU9CT2pmbzRkK0JaNkZ1ZXYxV21KQlQ3aWhtb0dm?=
 =?utf-8?B?Zk5jdnRuN1B0ZXlRQmhHdHBpOXBjTDZrUkpiWm5XeWxJNzBEUHkrbzBkL010?=
 =?utf-8?B?VDdvUlp5eXM2cnJoQU8rcTVsYjhvdkJob3hRSk8wc2V2bC9BdTA1SHR4blY4?=
 =?utf-8?B?TE52UGRBN3dEVDB1MUVYQytiVkpOb0VNSmN5REF0VEpzaytEMWd5aVF4U3dm?=
 =?utf-8?B?K2MwU2ZCYy9WcmFCWnl4UXA0Qld4Z2VkRnFobU5ESzFGdzBMWmt6a0JFMlpT?=
 =?utf-8?B?aFEra2RMQ2ExTTg2Mjlyc0xIdzhLOTh6L0l3QytveFVkazZVTzZjK0wzVUFQ?=
 =?utf-8?B?Y1lKZDBDYUVDMzZkRy9ZTmUvTzM0S2dDZ2w2aFBZaE9IWVBVZ3hobUZVSEdL?=
 =?utf-8?B?bHlKREk1ekdOZjhvc2tiYjdpeTNISHpJY3lnQ2lNb2RRQWY4cGJKM2dGWWlY?=
 =?utf-8?B?MVdyVS8wYlpsZzR0VVZ5RXdXQ0g5SkdMZy9jVTBVK3pGN1FIMGVIRytrZ2or?=
 =?utf-8?B?NUo4Z2JaUWsvUUlFTVJPZ2M2STVscjhpaW1qdnlWc3dseFpQV0NXYXdBSm1B?=
 =?utf-8?B?bGZ4TjhqQ0F5anhoYXptVlkrbzhyVWMvY2V4NWdmT3JSSFVDS2xLVGtIQUxy?=
 =?utf-8?B?cHN5ZUxNdFlTbWgrcHhXc0dmWDA1REwvMUVVN0xVd2x1WXNnTEY1ekNBcm41?=
 =?utf-8?B?SVZuV29INGhnODVjK0F5YjBSeVlNNXJKVlkvdllvSTBZOEtoNlM5ZHYvNFgv?=
 =?utf-8?B?bXVYT1FhbFRueENyd3M4cU9jbDhwQVhQVXIyNGI0R21jOGZKMHNHcEN4TzVo?=
 =?utf-8?B?YVlYRHMzMEZMVm54MExkTWZkeWtPUDJCN295c1dmWVBZemxDK1g2aklweTRH?=
 =?utf-8?B?dnVUbWlieXlaOS9lWi9JSkdKUVZVbEFYWlQ5TWJSY3grTUdtR2Jwa0RIY0NO?=
 =?utf-8?B?VWNWWStIK3dZd2lKODZLaDFWR0oxSW9qZ2ljMjhkWHV2bUtaOTFNSmREVVRR?=
 =?utf-8?B?NUt4T2IxNDVYVm5BdG5zdC9FTVFDQVRuRHVYQ0JCV1VyWWkrVFpoSVB5TDZw?=
 =?utf-8?B?TTg1Q1pwSm1CY3pPUnI3K1Nvdm9wV2plRlFSSHE5bGlVRUNvMFZjdm5kcEt2?=
 =?utf-8?B?d1hhR1c5VGs1SGRHN2RRRVJ5RWpYcTBNMWpuaXREajB2Wk0vOXJ1dU04QnNF?=
 =?utf-8?Q?LQcMprscGfFy1WVsEehiAGKIak0YVAJ3uUNMZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c36c4d60-6021-400f-f831-08df67ab2323
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 02:01:23.8022 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KnxfxS+F3VlrT7ii0Vpl6z4rc7LvnxVKOwVSHhDB2m7moLVE41RO9QlH88BnhwglXzRHoS6IUI9oAQ5teTUfsfkRZinY7QW6kH9fGxtQ+xgOgwVln+u+H0uZwx0Tm0X3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB848208
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Heinrich Schuchardt <xypron.glpk@gmx.de>

U-Boot may be compiled with frame pointers depending on defaults built into
compilers are via explicitly passing -fno-omit-frame-pointer.

To stop walking frames it is necessary that the initial value of the frame
pointer register is 0.

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Reviewed-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 arch/arm/lib/crt0_64.S | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/lib/crt0_64.S b/arch/arm/lib/crt0_64.S
index 3e7627aa389..b982b2d7a3f 100644
--- a/arch/arm/lib/crt0_64.S
+++ b/arch/arm/lib/crt0_64.S
@@ -170,6 +170,7 @@ clear_loop:
 	/* call board_init_r(gd_t *id, ulong dest_addr) */
 	mov	x0, x18				/* gd_t */
 	ldr	x1, [x18, #GD_RELOCADDR]	/* dest_addr */
+	mov	x29, 0				/* frame pointer */
 	b	board_init_r			/* PC relative jump */
 
 	/* NOTREACHED - board_init_r() does not return */

-- 
2.51.0

