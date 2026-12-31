Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09F9606A683
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 09:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0ZFO3bL7;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Z97ePU2M;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Z97ePU2M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E29E405E2;
	Thu, 31 Dec 2026 09:34:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id duWjRSultZnK; Thu, 31 Dec 2026 09:34:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 954074039C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798709693;
	b=NdVm4aBNpbp5l6aWU41O33phaSVr9zZeoXhQCGNCdjHu1KEtrdDrD9Gz8djPyf1zELVW
	 5+DMtw3u/GVqiK55QlLlQTdeSSNqkfvzZUE3gX2cZ2Fw16I2fsdQ4zA6igQQtsGugLEw1
	 2+cRu9W19IgqQrhyNFZWmehP2u5KlwvTtVQGZOBRxx/juMDuHzgsxTRy2WdJhI7iG8o3/
	 xAWz57BgwXLbg7c+23/PHOq1nNzLksdGTfyXZvNBImnhrQjPLT+aF+TYYGsVLwCfxzAfv
	 RsguzHpHTMBYH/l3yFTpEFsFEdBj9dVVhebo8HhcZ8ZWR8X+AmnfKHDTt24UGYSK2sQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798709693;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:x-checkrecipientrouted:
	 NoDisclaimer:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=NxV3QZ/uiGhOxEDFFuHCpYLygvat0SYSXyzsqj0Tkq4=;
	b=UYSu14jgPQTpbyFzK3RlQpYUcnBl8NxQNykDQqDtl2mb2Oii49PYiwNOhttVJjStSLHZ
	 5P5IoRByxRszX1fNMGCeoknyStBkk4SeJRW1c01H/QLITJobT97PIzdkDepIUT+++VVnV
	 l6PiT1mTR36vA0ZBCp/aQsDuslov1mq0cmHeMrQI6tMPIpCnrsyup3RALnAN6wOwWnqV2
	 fSMZh24NEc98yR9zGzR7p7CzGz6/fZI5m/Yxmh3z6QhQOmrUUS9z/e7i9lRfVjS6AL3W/
	 N/QhvoYWgbg6cEsUm6yYWH3YaMSjlhKlkWe6PHJT6+ET32Da8nKEhdTC5utQcC5fo+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798709693;
	bh=NxV3QZ/uiGhOxEDFFuHCpYLygvat0SYSXyzsqj0Tkq4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0ZFO3bL7DpdyFy+y3RHSi3LQcR3E4znA/urHSGHlVfr4STTSyOzvID6P/bqv/AkJn
	 dVw4ZPBKSKMG19XMuqOAo7dnu9vhhZWpJszqXwsxAcWwE0AJOuTwaT+LexVqrc9v3k
	 zKiei3rN4zvu9bQtS5ncplvtFrMS/glC7HrWqiWuHHAx8HqMz9vRcEgcblbmX4dnDZ
	 pcC1FPPYPJhc7pjbAlsiC1K91/pUKLXTfunBFEzZ3oNLaJE84h6VpT8RgdKAgHNhBH
	 7Vx6ZbspThH1xSxwwxXp3W/Gxllx3Bgf2qY1sEqWK9SGlzlU79bvEeshRQf2V5t0yv
	 38Em4yPgRJUTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 954074039C;
	Thu, 31 Dec 2026 09:34:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 90AAE3D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:34:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 81E08400A7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:34:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sv1KKnQFrEh5 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 09:34:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7111740042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=Z97ePU2M; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=Z97ePU2M
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7111740042
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NxV3QZ/uiGhOxEDFFuHCpYLygvat0SYSXyzsqj0Tkq4=;
 b=Z97ePU2MTOocxL0nbiklutmkJtnzNVZe7RCFjrK+h6QgjsKsGtrqPe4NEOmNx8xTDG4n28Vvz7Jt6dntRS1EL1YgCwYpDMeL9nOSoNABTdWBkb4aqH81a5K59d0Q08S1sfFuyrukjpZ2eM7PO9smVf47dKL+4vCZMBwdP2On2rM=
Received: from PA7P264CA0287.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:370::15)
 by DB8PR08MB5465.eurprd08.prod.outlook.com (2603:10a6:10:118::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 09:34:44 +0000
Received: from MI3PEPF00008555.eurprd05.prod.outlook.com
 (2603:10a6:102:370:cafe::16) by PA7P264CA0287.outlook.office365.com
 (2603:10a6:102:370::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 09:34:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008555.mail.protection.outlook.com (10.167.240.9) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9
 via Frontend Transport; Thu, 31 Dec 2026 09:34:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NxV3QZ/uiGhOxEDFFuHCpYLygvat0SYSXyzsqj0Tkq4=;
 b=Z97ePU2MTOocxL0nbiklutmkJtnzNVZe7RCFjrK+h6QgjsKsGtrqPe4NEOmNx8xTDG4n28Vvz7Jt6dntRS1EL1YgCwYpDMeL9nOSoNABTdWBkb4aqH81a5K59d0Q08S1sfFuyrukjpZ2eM7PO9smVf47dKL+4vCZMBwdP2On2rM=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AMBPR08MB788160.eurprd08.prod.outlook.com with
 HTTP via P2P; Thu, 31 Dec 2026 09:34:10 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.011; Thu, 31 Dec 2026
 09:34:09 +0000
Message-ID: <b6df3536-8f7b-452d-ad6e-469d9a3b1391@arm.com>
Date: Thu, 31 Dec 2026 10:34:09 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] net: nfs: Reorder nfs_pkt_recv()
To: Marek Vasut <marek.vasut@mailbox.org>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd <nd@arm.com>
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <0240f723-1a24-4bf6-b85c-b1f31941d3bc@mailbox.org>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <0240f723-1a24-4bf6-b85c-b1f31941d3bc@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0063.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2de::18) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AMBPR08MB788160:EE_|MI3PEPF00008555:EE_|DB8PR08MB5465:EE_
client-request-id: 2e0ec887-2d4c-4e7d-bcc3-dca99a5178ff
request-id: 80c57fc7-fd7e-4405-ebe5-08df672138fb
X-MS-Office365-Filtering-Correlation-Id: 79af4464-b794-4ca8-55ee-08df67214d4a
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: wrXQVyuICu7kOr5cr28BnSL4rgJcSwdnu2/eyopNliBFcpke0aBpR9bHNaTEIYmZ0cNMAqgwCy6TmDE5gN9gis2cWgbUkgt6lgU1+phTxkEM6UzLhx7Ewj5xu2Z6rig4N8ynWsIqM+Uu3tEKqq7SPaZ11N7j0QafUrL1n+MFA1Wpbiv4sWnm0vYFEc2n5KZwRrcdoCFfS95LSDxYzAVFaag/nxZPF9Zk83qY8t3ifCYk5e0sE6SY05uULJ7H9ht/Oi+HZ5Iwdr/C0O2rEAYKv3LOu8u9eM4WazlhDOreH+2jV54zbsh9pAeoDNODOT0HhdqT+6BLuIGe/nouUoJMjUTZGy09Q+l/yOYnPfEsYAWGGbq2s+3rxmhHB62KEGMQ6wLdYObk3H+LUxZ0XILhSbRZ+xDwhaVH2/BD3b16cB2OHcNzk5pRobDaKarr4TGmF8le7rsVprR4cc3ui3nzTp17SLy5yhYr0xdhqXc3AW26eOiqgO5lCQPUkopmek1urs7lKym4x/uOtAta8vqm5zDt4oEKBl5fV/vaapLM1CyWb0wGNYu9vgMgNmr1Ke263XmVA+W6mx1P8ll5qBE2cZdBF+GQGzZ1dv0Gg98V05XpuDN52c5vkDkroY312ZvRElcvMWt1acies2XYP9q97fTA/BxZnpW0rldMiQeHCAA=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: Dbq4DA/9qhF+frY5FwvwWKlSBYPQlEZXfIH3T3Ov8wNzfLSFcrGQBjtA4M7cmBI6IXVlc+r8KqRENvb5HSKa2YATa7uwcRnCOlUEfZ+jafbA4vqLUQubY+mQS5j3alqA/4g4Qf7LLIF733Lljzto+XPdrJB4M6fPgR4VO/JwfuuSdQRqndwy+N9aVh4fYdQrMWlB7Ddhd/fvaFcc2BikJgr4e6Httb5Q1QnFY3U9CBpKy8+qlfm5Oo4mLkqu9Wfzb1iA0FfjBKvXXCIm/0U23Y/D2mutYm+ctsIceGiax/w066VUn2UNGu74TYWI3KQc8vlaX6GDSexKI+wayvsMhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR08MB788160
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008555.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 80c57fc7-fd7e-4405-ebe5-08df672138fb
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|36860700016|14060799003|23010399003|376014|82310400026|1800799024|35042699022|18002099003|22082099003|10067099003|261021123027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: B7CHNE2k+YFrkZ1ALqj2komBEajeYOAOzIOtnEzRswmeY89PhncgiQxZDWVJ/XG7PO9sx6eLceFcm5UDlKJL/I1X9KWBEO/5CGXMMG45jTHggeIKyYP3rpgwCNwiQXRVQ+NmcXW/C3S/HnjGB00bCop986IZsD5hzfRZtYukxKpX/y1oEVwkgRxXUzOaH2X9L1M7gC8Vr78ZZmz2ZcUZ5Epa2f2jcaaInixU/94XmEYg2NG6dAONfFT4gWQKswuP2PPWWuB6ul+z1ke9qV4klAogwNlKo7YZXxABrKPxd2bxRx6iDR1q+9oAhZUnpJotvZopujvmFaa78GQ+nWORr522oQ3b33IRuu1DA3zXQiQzOKqlZcKi9779h8wdhzlejZbHJ/+nahjVN1v35LWDFYmocaKwCBCc+r8CBbOLEcsQ3V/TTYg/eu8PwpXWtF7nOPF+YODqIX0SA50cSVe1KqwcnMLWwvcOYZPdJhKsiBibJ1oWV7FMWulHsN//h/dMwPeJKuAb14OGcA1pm7JPzFPTXvPP0ckSETpDwYS1Ou/E37yP8a+F9IxZrYzSlAk8npbfRjvjMEUNYpz2sE7TiLeCKNKAcPCGcgk64tUPiRbB8dkuJsi+0Xqz59xQSa5/ym7U6nb7KyChDnzJGiDZxdJg9atW8txPLNhKkng7QEZBOgM0t6myQelWTit53icrSRxqyeZqb+W93p9lTh1/Ng==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(36860700016)(14060799003)(23010399003)(376014)(82310400026)(1800799024)(35042699022)(18002099003)(22082099003)(10067099003)(261021123027099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xTAldlKWFm5pBUVuPV+uUo20L7OjlrNCCirPGbum+jMG1jZYGyRaMto5MOGGGAtGqe4vt4NFQZVZfq0szsEIJ6zKDyJ8FUeJ2akOMNHSxuK1TZczkqLoYXLWStBQveUxyT3L1PM3+OsmyS87/hTZb+eBLopcOF1TTF8g6F0uhKWP5XIrm8phU+owlcFDN0Qc1RDAyqajjjTVcEWtiSM6qAf+NO3wc9wlftlJ5V9ChMqFhQ7v4hRJALwk2U1eWnHLheVqqsPLYG3CLySz+Rm3+z2IzQEoGH2IztOxgtU6OUN4qOyQoghLAOl/d0FVYHamTxvoERbg9r8TxNqaQfY3LBOCZiMgWkkmu7g1E104znFHI2E3jK2w6weiusyeLsa4/2GVicNYDPuhqSfW/brJS4a7REHvIr50YseG/SPs06k+MX00e77DvYrt6o0qqOVu
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 09:34:43.6447 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 79af4464-b794-4ca8-55ee-08df67214d4a
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008555.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR08MB5465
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On 30/12/2026 18:40, Marek Vasut wrote:
> On 11/21/26 6:01 PM, Marek Vasut wrote:
>> Slightly change the formatting of nfs_pkt_recv() in preparation
>> for removal of nfs_send() call from this function. No functional
>> change.
> Hello Jerome,
> 
> is there anything I should address regarding this series ?
> 
> Thank you.

Sorry for the delay. I have now reviewed the series and will send
my comments as replies to the original patches shortly.

Thanks,
-- 
Jerome
