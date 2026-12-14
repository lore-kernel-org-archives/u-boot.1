Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0918606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rz/t3YJ7;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Ex8wXACj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CF30B40564;
	Mon, 14 Dec 2026 17:14:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oi7c3I7f2qAk; Mon, 14 Dec 2026 17:14:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AA72F40580
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268464;
	b=Su8LybN9EUtPvG9E+xWc1qQootUhgeLgRr3UJUMJKbEbcfOw1JnHm58hAdWyrAJ6EzAU
	 x3g7MTueufjl+6C3OTs2Ywsaw4jghHlLNG0QNSgE6tKvw0FnIm9S9WYM899aZ33qFDeIc
	 cAGbP5wUjGNHBicS8OxP49BIBg6t+rNNURkvg4NIvAEEcxwmjdB/uoGZ/E3uztSsWWIyL
	 18iz93MvJEbc5OW5SeFnDLyTTIKNyCyJybkbRDUOBV3RGj1fy013oW/QS4CgjzKnAUYBx
	 qcfJH+3ezkteWsQJwfOrEJrGE7TWzIm+QUJJT/qBTxQdmwnIz6U6psL5I8FyU1RqIKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Vtg8qvFI0nhtGQHnbSJsvQgQ8aogX4eUnyx9j551FaI=;
	b=bfmfLq6djhxyCXRerhhyM0Np5t1nZowj0DY9KDJalHarna/fxriYdFQPUrrVgikGBkzA
	 Zfxr0ltt9fE0AuUu59DhmYNbZr2oSluLSf3l16Uq3S0hAPXbZeGmu9lC0FqAwvZIh0cQe
	 oKLrv7YLYQiA5fOtY18pA+6Ex5kML8tRZdEYK0mDZcU1BqBli8YKLNDK+bJdtaGsBFs1d
	 MejZvuxHgwOPqFy4mXlvT7S/RQbb4QZjCldOoyIGyphk4e2eNAfzvm2HClwRmUbpcTH6b
	 rJdhR81HisgyicZbRiyKvjenkPclyKmUcBbdOEl1Dogl5PrjgbrN1ruD3ewQcQb8qYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268464;
	bh=Vtg8qvFI0nhtGQHnbSJsvQgQ8aogX4eUnyx9j551FaI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rz/t3YJ7KoK0QpCQcacpQJ2rDwuTZBBmb4k6wVdqWBBQL3NcTmZ9XArVs0j5LhNYi
	 DJSPbpIKbkVFn85+C0V5h7Rct4Bq+yD/wLHjixvn0EfmfzKz6MkyT++u6n5s5KE14y
	 O0BgruzKRRzd95N9AZjW7sLl6XSVVTragTZYzYOXOqtpG7J9QNwky677r9N18VyEco
	 oxjmm84u0mXd0b7CcUQIRlU/MCaJKhAYJr0+VrhjyJ5v6OWIcqonopln5THcfQWB+H
	 0InIO7OGJTDwovefnyYQN8VvUudXIiRnO93ICPqSx3wpyeLZ4RI43HUnBkAKdwZgZS
	 Iymsxnwv+2FLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA72F40580;
	Mon, 14 Dec 2026 17:14:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7560425C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:14:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 66F8840131
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:14:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pWXcEYhk2XRv for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:14:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 61D6840076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=Ex8wXACj
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 61D6840076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vtg8qvFI0nhtGQHnbSJsvQgQ8aogX4eUnyx9j551FaI=;
 b=Ex8wXACjpVQBKEQ6+i6dqumw+RWSxS0SBFSYVziTFn8pcUNAcLzFGlQe7vkOsM1YaiLF47N0Xo5/My3dR3tbxxJxhBS4EiX86tSreUbXwdWN+zW1BuAwscDpoXmrxwezHx/k/13vlAJV3bZ2azQOhNoCPfaD4lsVZS/+om6CjtCZJSKyHX5+WinFZicdlJZd9ptlzPKZvqmnQsXD2dSw5cgpPnhif68vNebprcQN5CttqliJul+TaAha/Qq0qWVIp5Ur34jcY/kv3v1Fgu/P5CzzFRMJbB2jKW3E7MgMDQNNaoBRlSwAEBGsyCbz9cxfdy16wV5gqby1BbRZtTzP3Q==
Received: from DB7PR05CA0078.eurprd05.prod.outlook.com (2603:10a6:10:36::38)
 by DB8PR10MB3257.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Mon, 14 Dec
 2026 17:14:17 +0000
Received: from DB1PEPF000509E9.eurprd03.prod.outlook.com
 (2603:10a6:10:36:cafe::4b) by DB7PR05CA0078.outlook.office365.com
 (2603:10a6:10:36::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 17:14:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509E9.mail.protection.outlook.com (10.167.242.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:14:16 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:15:38 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:14:15 +0100
Message-ID: <61804b51-c579-40d4-b9d1-81cbc4fcbda5@foss.st.com>
Date: Mon, 14 Dec 2026 18:14:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] rtc: stm32: add STM32MP25 support
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>
References: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
 <20261201-upstream_rtc_update-v1-1-c1c5c9f0a646@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_rtc_update-v1-1-c1c5c9f0a646@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E9:EE_|DB8PR10MB3257:EE_
X-MS-Office365-Filtering-Correlation-Id: c4cd696d-b150-424a-4d53-08df5a05af20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: /HQfJs8XTa9JnW14RPX4ir6SH1OcJP9EZGYDib41jZSa2l2Dz3Ll4cQnpLut2L6XViCkPODcoNQZF/iegYVW7AjGCqdOdGUGJJos6h8fkoPAuHTZMNJZ7erC4aTsC1y32R+LPWAStFJL9Rxxrrb7l/BVBwg3oH8egrdqJaTWBtLmWRpSbM83DGV+sBKr6oVcNdpucqV9iWvvCGRshiPdDv81S/VnC8MJm4ud4uF/miKuRd0F05EscP7TzJGX0R0I3bPAJQnnWo7SQhhVvesyYeRMthoZYSyFI+XhpYvzaN2tdlIjcdZa5nMvWHNlYXcdaoAsXggh3mf3baFsfI3GIO/aLYeaj6oI7MYNgqOtB1+a4bCHHOaRGTb0+eXO1aPWs4nmgSQXiu8/LoFysidY/FxiN7uVTzanrJZXbC/RE1kauRu+30mq8hyA7M/YvL5PoW9ZDu7S+Hr7um4wJhwBAt6lSz6b//MsMYtrayXw2N3x8yK1jEUth0V5T2AV1Ok9PEeRd2hDw2WGl2QFhvoaZmY31Sbcqmo0aM0+a7nxuQEC7U2be9RoVo1Kr3b7jq0GBNI0xHLMoO4K2wMDYLLHJ0MCnTpw9qXcKLwhFH00P4YIGm6OCYYToVA5frmyVhdh4fcl6cRJAQl0ndUb+VnYz4Iu7l2mnEF7RIo3V1KPlsR3QWtBPapyvByBUfbhqz3ke3kVM7mGOZ01qXrv1pvimw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: e+9Hu/cfzQ2PB1mg6herpdZXV1zrhHRpDHNu2Jhp52x5pUdBg6g7l00lBVBMjzwASIyCr1EF0dfjD6L+nIbuYBaNbRY7r4eqt2PgyF18gcLpKa40Cpmm16U6qYnrr6f9bHrZi67Q6P8G4S6VV2DdB/gFjQFW05L4aC/GY2WQ8WcGlKM5oAGFpB/Jc36i3k6xEzrazeIzwoSIVIunAQB5LxC/4i9A0tCsXjSTSvpNElC9hfS6BuGY0n4m8v8suKfeNe4DIDz7PoB/DtdtidhWb6wHU/7THrLkEpi+gzeUYi4THg3YTHnMzY7mf52RdRuxezyQr4jfE13pwg/bSs1qqVGAnEgatZovL2YkTLya/y4+RfMlvPWssTUxsmC5ozlkONw2gyxAwhyz9+PNDbsJD9ekoAV2GVAyzZaleEWFy0geSap7KRMzryAVBGMa1X7N
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:14:16.8156 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c4cd696d-b150-424a-4d53-08df5a05af20
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E9.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3257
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

Hi,

On 12/1/26 14:57, Patrice Chotard wrote:
> From: Valentin Caron <valentin.caron@foss.st.com>
> 
> Introduce st,stm32mp25-rtc compatible. It is based on st,stm32mp1-rtc.
> 
> Difference is that stm32mp25 soc implements a triple protection on RTC

minor, use uppercase for SoC name STM32MP25

> registers:
> - secure bit based protection
> - privileged context based protection
> - CID filtering based protection
> This driver will now check theses configurations before probing to avoid
> exceptions and fake reads on register. At this time, driver needs only to
> check one resource: INIT. Other resources are not used.
> 
> Signed-off-by: Valentin Caron <valentin.caron@foss.st.com>
> ---
>  drivers/rtc/stm32_rtc.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 55 insertions(+), 1 deletion(-)
> 


with commit message udpate.

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

