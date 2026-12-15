Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2233D606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 17:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SiCHrDyq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA0D840D35;
	Tue, 15 Dec 2026 17:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z9Z9AuLE7sLd; Tue, 15 Dec 2026 17:30:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E517440D06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797355858;
	b=GMg0NOSjFCn/43RIfqLD3rrwWGNn1SNt4a1HKjuyxYy0wwzAA9fb2u87kCTz1ruGcZ2H
	 esY9KXALTSMpSRVfy/OFiMc/PxIEdKzu99LUzcS9nRO10MfUhxbeqCXoc1Akrm3tG8IpI
	 rYZFg5qBdj5TrEdNRnqJFB/M/aLpX0+ruh6+ViKol2yxWKO3XC/aDVxjY7QKXl+SBr02N
	 Aiwb4RY5JJzUXeEjXUQ3i3XRBtLKEeY0PRHCem2c0ks6YKAelVXanYxoWGxz7+Nw6uzK0
	 BrCo+ze0j6TyHvSLxONbX2MvbUt/c0oLaXuy83r3xPCQt0HSKB4jRAmzdk3WboWWmvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355858;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iqPNJZGlT9sipaKQmfkiPy4P/oKk0RzmayfxE+qQKjA=;
	b=KpT53NmFp5kt+aQ0HTlHCgyyQxlDEDBKKelwPjA1lEDOH7HQiOmujZ/EP2SoV7x4uuZ/
	 lsCJQtEQ7qxdG8l9H2hhv6ICSCUXTep939HEsCfC0ZSEJo0RxPOAIlaXRDHRKQNvegMxk
	 iHN3JAR9a1Z/deiPF67k5c4WJhktplz7GzRssvHeeT2VC55sXnTuomd6EDbRePG1/Lzfh
	 c48XLvE1BwQPjrM6E6NuNhxKDrPkW3O4PlhwGelueWwiz4Yxwvz492/eMVE9bk5RQhtXx
	 LSNER7LwWota9x7FP29PyDw+qljS7+Hd75cFPVVP8w0aoj+bVl3emS+ylJtptoRA/5w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=data-modul.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797355858;
	bh=iqPNJZGlT9sipaKQmfkiPy4P/oKk0RzmayfxE+qQKjA=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SiCHrDyqw7EQ656TdJdCCMLKeBCCXF9rs0Q6QbEYqqhtZLyODhFLIPtHmdQqnEPCJ
	 L0ByqsgWl7k/nvvEX3+TCzsTIUy7Yc6PSbYcZqD3ld0jx8irqVRT9p64jU6UahnNrP
	 xIhhAtG+ts3w+AoFyE/fw7xMeX8GBgCcn56lRfgWSgmt3X0XYKUjqIns82bAMeXu1+
	 ceZA6dcrTlepaguWgsYHZto+je6/N+gF+uwjZr+yrXUaKCGWUpRVF3kWTm5j7bj1r9
	 XeTOJ2YYtMrtsLemc39GlcV834tVkeVhCuDtlE823GHy2y5J2jHxKiUJouG5GsYyOu
	 9MvdRAaDrHb9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E517440D06;
	Tue, 15 Dec 2026 17:30:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B7378D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:30:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9D32E40D06
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:30:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5gdaIvp041JZ for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 17:30:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7D5B40D03
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D7D5B40D03
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:30:53 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11020135.outbound.protection.outlook.com
 [52.101.84.135]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-90-nu6qbOLwPtC23cPggvnTcw-1; Tue, 15 Dec 2026 17:29:27 +0000
X-MC-Unique: nu6qbOLwPtC23cPggvnTcw-1
X-Mimecast-MFC-AGG-ID: nu6qbOLwPtC23cPggvnTcw_1797355766
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by DB9PR01MB10379.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Tue, 15 Dec 2026 17:29:22 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Tue, 15 Dec 2026 17:29:22 +0000
Date: Tue, 15 Dec 2026 18:29:19 +0100
From: =?utf-8?B?QsO2cmdlIFN0csO8bXBmZWw=?= <bstruempfel@data-modul.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
CC: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, 
 Lukasz Majewski <lukma@nabladev.com>, Marek Vasut <marek.vasut+usb@mailbox.org>,
 Tom Rini <trini@konsulko.com>, Ye Li <ye.li@nxp.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, Xu Yang <xu.yang_2@nxp.com>,
 Jason He <jason.he_1@nxp.com>
Subject: Re: [PATCH v2 0/3] usb: ci_udc: fix a crash on a mass storage reset
Message-ID: <ayFwka4Vukm_kQcH@DATAMODULBOERGELINUX>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
 <179724239994.502074.1981533397872154223.b4-ty@b4>
 <xhkdb4iceoo90.fsf@mkorpers-koolstof.csb>
In-Reply-To: <xhkdb4iceoo90.fsf@mkorpers-koolstof.csb>
X-ClientProxiedBy: FR4P281CA0448.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::15) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|DB9PR01MB10379:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0a2e2a23-e49d-4729-94ac-5a7c372d97e8
request-id: 1abab795-40d6-4eb5-b0b7-08df5ad0f4eb
X-MS-Office365-Filtering-Correlation-Id: 1abab795-40d6-4eb5-b0b7-08df5ad0f4eb
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|7416014|1800799024|376014|10070799003|18002099003|22082099003|55112099003|261021121427099003|10067099003|261026121527099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|6133799003|56012099006|5023799004|4143699003
X-Microsoft-Antispam-Message-Info: mMnWXCUFZDbzUUHJDbvPkqS+AKQYwSJ6HljaK4q7DvtULvFPSte1pwAuGEn+QsCthDXv+OaRqdV7+FzqK2Gl27fdxK0/NmmHJmAr8zyzJ/QMfFOU0KA/eKkGeT4M/ferXBjSLQGmnjwRQouwRqygj9Cu+t/7FEzTyEixInmYoQ24YDMcyjYd3UHwz23dquPx//udILssKsdWIO5SlMFYbmpJ3Ezsrz+SIm+PNLrk59qV+PzAEOzsMU87bsMV4TwNMZC/1lrC7CsmTdP2Wm2wda/din4leJcK3gdwbyLmqf08K1icObIPywK2Zd/BqtYpxgoROjKJZjwxcybfPx7qczTFjd7bTtcI+TKlCTunTmrpnqrEHTqvsyUmkKveNGAAPlp/ojqDLZ9x63IjNCz8SQUjedTgepHOYqlmvo6w1uw2YuGyDUDHV8Nzbzy3TzzsJfDdfYGOVrVGcyuQv1jb0oEf7kRcUQ91n7o+59CkckKAh7HRS2fycyFS4jRqaxH1LCTU/vuk994AD17BXFklqjowNJoeKpS3+pZ9CRvQJsgiuF0N0xT/kLeLBxJyz5nvw0dWD//a69XrKjJBNMgRKh7JK6YAdj/ojlpcMTlsh0l/wGx8TBjOj2W5jdIJMo85
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(10070799003)(18002099003)(22082099003)(55112099003)(261021121427099003)(10067099003)(261026121527099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(4143699003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qbU7Hr+eeH16JIce3EF4iCWvxLp0ZKAb+uwYkDNMQQ1/JDS54m+dlXL2wcQM?=
 =?us-ascii?Q?DQUE4zhQCvSi0o86uZZfyelLh0PFS/eM1rz4PXjU/mG5+aFIyC/4B0jhatbR?=
 =?us-ascii?Q?yCJSVkBosSAYuN8OgtQYd8aY7G2LK18ewjY4iCB1UfPBSmeHo1s5mfPaANuX?=
 =?us-ascii?Q?X//KU+AC3dYCs4+7vCq/sPujJ2NBSwQ5I/YnT13vGpmHvZuylzbkqqizWVXJ?=
 =?us-ascii?Q?EfO5GQsMYGbrp/9LDo+wduqIV22IWXT3uXUymvHpyHhoI6tMnnkiq4O7+ZHP?=
 =?us-ascii?Q?jsTTdaySV8QbST3sNJhTUywRxIwRPYPkc7qlhE/Ucu4ATZAhuyw5Gu5q4F2q?=
 =?us-ascii?Q?QTDWAFw7ivF6qb5mJGJ6bUR08X7gx8a4GCYmydmyziWIYql64IOlsQe4kqEh?=
 =?us-ascii?Q?ClRGSbUECxtq3E0FnRFnrZjyFjMQvRgVk8EiczL4zOxUKyMvquTovUQmzIDk?=
 =?us-ascii?Q?hsvf8EaY4vptt8+UvhlaDNvDcPkmm+Ox75ICNnCC7CvZmxtuyBNT+Eme7Kcg?=
 =?us-ascii?Q?1UC7/CfBsRsEJhh314m31kqGDilkDggFXk7bi7LNVaA3hjzC/aFt34ew5S1z?=
 =?us-ascii?Q?SKLRuG653deobUEZFN9OxSz0JFvsVDHCDk5ElRO/yALXrmyTY2ZgmrdLz0np?=
 =?us-ascii?Q?1qozphnHvBG2LayyUeZJiTP/2vV4MfKAYrF4fjOLtwCEVzeXzOVs5xGs8MGd?=
 =?us-ascii?Q?rVlLUKbKwLCZtxu6tpagO5T4V90dCgvc3maRwiUcOQ73vwFDtOUY/UnFKa/F?=
 =?us-ascii?Q?Uc0EMreJYGZNzoMaIE5b8wCiM+K/QJGScBETwfhwNVnzWKi/MNkzJZL8xK/g?=
 =?us-ascii?Q?ehMud4YGkfnLjAbIkgMCgoE+1cQFHcD+wrtJkPTWZRMrVRRTMQFARG3GmaKr?=
 =?us-ascii?Q?aRvNt2JjQvskr3pfoybl7I6MyczjnwMaGob1NL4d6+1MNQ/LxG44N3obzw/O?=
 =?us-ascii?Q?1qed3oxwMoVMh2NHbmGBDFk8BskPbqU2aH4IazdeWGE7sD21coZ0HaV6QnUn?=
 =?us-ascii?Q?3SmYV1+fl5y+z0X9F/y+iQPwKShPGR7WX5tAcpOJnrQSfT57VKBJpoWXmzeX?=
 =?us-ascii?Q?hwwGnKclIsorxEelVoDq+iRwGAnCQKr5OoL73SFxw6Qi9zvGs9DEJWf+f2C1?=
 =?us-ascii?Q?UKJG+prT4y/wzTXJhEXD7rO91occ8mWUKdYBggp41VKlac8uQ3KE/v/SDYSm?=
 =?us-ascii?Q?wY7+3Z4/SmZ44lQV52YXrb1fU56MDaebhEosp4fmOmJmFY5a2u4B6AER8vAc?=
 =?us-ascii?Q?6VFwqlgbZ8A5IvPzmY7A/Tb87wGBlzmISTBT6s/Zh/GnkURLPuZMvXF6AbE+?=
 =?us-ascii?Q?4+UXTHWu6WyPrwc2rynvUPLgl8Nsh5FvMayc6/uzCWizZBL1U4bcsaEUJoYD?=
 =?us-ascii?Q?fcR68Q1923AEw7rTAU3QxIrhPMfQzsaGn6p0HSXwop0ijVaKWLNBZPxze6S7?=
 =?us-ascii?Q?O2Hxf9a/GoI4l0G+q1koXNZaWbI/oFkbuU4gaKW/+473/nu8GjR0qHkilLZs?=
 =?us-ascii?Q?M0KO+7hy8Ad9CypmNGJ30XrUwgIlugv4CNIB1CvEOpocm5QDkhJzmEq6gSQz?=
 =?us-ascii?Q?0a/iIeHrgYJzryZNmNmmjT9Fn/+TNBYqTQS69ye15wCd9HndvSkEQxAZf6Cw?=
 =?us-ascii?Q?ynFoiGqCVvHFvfyyseR7kOQCTyRil+n20ZqalsLw4Iuk27mJQVKcelZKpOVc?=
 =?us-ascii?Q?wQW22Gw2qXpr0gZtqA/HSTrubjvdS9K1HKaC2gWcllj2gECWTaIIPCFG4yuu?=
 =?us-ascii?Q?ieCQdfRjYe3gHDAt3ZCk/CsYd3HWspwtuTLBBxmp4s7ZrZ5KFC8ccgbfUq9F?=
X-MS-Exchange-AntiSpam-MessageData-1: 9bVR6Q7WGbsPOvBzEIF02Z0tfyIvqrR7L2Q=
X-Exchange-RoutingPolicyChecked: UK60oYS1XtT4Nzynsb7gV6GHhfY/GUxZzPEnklBWn+9LXA70ADDZqY9b36g5TZrvqvyyocTLOxi+A3/+o5ybgehrY4L8nNg4SV1xxkqLNxC80I1mD1hp0C6moRSmHe/pSfni7Xni4bdvegdarASENbmGzu7UEu8PGr6fgHx47x0eM7E+cRBPnFHDLWRXWiRL4rpHAecQcBKDObSpXHYlPoBdK2ARmkyfL+73saq2SYDlH4XOCtdZHTPoNfWU6OrkE1DZyULwroM1yih2M9cR8A/E509bOQimpXyqIqTikrykUp9j9u/sRCWp8SSf8352ZrXB+ZV44QbzhaM+T3jeqA==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1abab795-40d6-4eb5-b0b7-08df5ad0f4eb
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:29:22.0790 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Li03JePF+uJBKhshVrm71Op11ju8ZtopDB/xiVGgbylG2/NyKjRo38tLx3OE7Fxyf3F1VPxT4q1dtrmu7EAUzX73QlMyoDt8cPcBRkSVrU8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR01MB10379
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: k-OKpgO8qkL_U01SBgryRKmr-Ux29Z__i3dHFvYEeQo_1797355766
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Mattijs,

On Tue, Dec 15, 2026 at 11:02:35AM +0100, Mattijs Korpershoek wrote:
> Hi Boerge,
>=20
> On Mon, Dec 14, 2026 at 10:59, Mattijs Korpershoek <mkorpershoek@kernel.o=
rg> wrote:
>=20
> > Hi,
> >
> > On Fri, 11 Dec 2026 23:45:48 +0100, Boerge Struempfel wrote:
> >> usb: ci_udc: fix a crash on a mass storage reset
> >>
> >> A Bulk-Only Mass Storage Reset during a ums transfer crashes U-Boot on
> >> ChipIdea controllers: f_mass_storage dequeues a request the controller
> >> still works on, and its late completion hits an empty queue. Patch 1
> >> stops the crash, patches 2 and 3 take a dequeued request away from the
> >> controller.
> >>
> >> [...]
> >
> > Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/u-b=
oot-dfu (u-boot-dfu)
> >
> > [1/3] usb: ci_udc: ignore a completion on an empty queue
> >       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/com=
mit/b4527dd41bc45d3dbe76995a9cd07d9bb03316ce
> > [2/3] usb: ci_udc: factor the endpoint flush out of ep_disable()
> >       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/com=
mit/f71c034050fa935804e65dd5d38d4c569459b214
> > [3/3] usb: ci_udc: take a dequeued request away from the controller
> >       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/com=
mit/79163c61d095f087301577c48ac7d25c608db3db
>=20
> This series seems to cause issues when building SPL for imx6dl_mamoj:

That is unfortunate...

>=20
> 2026-12-14T12:51:34Z  arm:  +   imx6dl_mamoj
>      spl/u-boot-spl.bin exceeds file size limit:
>        limit:  0xefa0 bytes
>        actual: 0xf011 bytes
>        excess: 0x71 bytes
>      make[1]: *** [Makefile:2439: spl/u-boot-spl.bin] Error 1
>      make[1]: *** Deleting file 'spl/u-boot-spl.bin'
>      make: *** [Makefile:179: __sub-make] Error 2
>=20
> Full CI logs:
> https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/jobs/175455
>=20
> To reproduce locally, you can use buildman:

Thanks, I was able to reproduce the error locally.

>=20
> $ podman run --privileged -it -v "$PWD":/src -w /src docker.io/trini/u-bo=
ot-gitlab-ci-runner:noble-20251013-23Jan2026 bash
> uboot@0e9e5f4a1594:/src$ ./tools/buildman/buildman -o /tmp -eWk imx6dl_ma=
moj
> Building current source for 1 boards (1 thread, 14 jobs per thread)
>        arm:  +   imx6dl_mamoj
> +spl/u-boot-spl.bin exceeds file size limit:
> +  limit:  0xefa0 bytes
> +  actual: 0xf001 bytes
> +  excess: 0x61 bytes
> +make[1]: *** [Makefile:2439: spl/u-boot-spl.bin] Error 1
> +make[1]: *** Deleting file 'spl/u-boot-spl.bin'
> +make: *** [Makefile:179: __sub-make] Error 2
>     0    0    1 /1              imx6dl_mamoj
> Completed: 1 total built, 1 newly), duration 0:00:28, rate 0.04
>=20
> Could you have a look at this please? Maybe the printf()'s I recommended
> do increase the code size too much?
>> Could you have a look at this please? Maybe the printf()'s I recommended
> do increase the code size too much?

Sadly it's not the printf() that increases the size this much. Before
this series, the imx6dl_mamoj SPL had only 167 bytes left in CI. The
series adds about 280 bytes, nearly all of it in patch 3; the printf()
accounts for only 56 of those.

Maybe we can disable CONFIG_SPL_CRYPTO for imx6dl_mamoj? It is only
implied by FSL_CAAM, but it adds 4992 bytes to the SPL. As far as I can
see, nothing in this board's SPL uses it: the CAAM job ring is only
probed from arch_misc_init(), which runs in U-Boot proper, and the CAAM
node is not marked bootph-pre-ram. With it disabled, the SPL builds and
links without any CAAM code. I can't test it on hardware though, as I
don't have this board.

If that is acceptable, I can send an according defconfig patch -- either
in a separate patch or as part of this series.

> In that case, can you respin converting the driver to log_*() if that
> fixes the issue?

Converting to log_*() gives exactly the same size here: without
CONFIG_SPL_LOG, log_err() ends up as the same printf(). And as the
numbers above show, it would not be enough anyway.=20

--=20
Best regards,
B=C3=B6rge Str=C3=BCmpfel

DATA MODUL AG
Landsberger Str. 322
80687 M=C3=BCnchen

