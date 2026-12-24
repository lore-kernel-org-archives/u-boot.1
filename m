Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C602606A320
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k4sYlv4v;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=XN0Mx+lF;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=XN0Mx+lF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 159F260689;
	Thu, 24 Dec 2026 12:34:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l-_mkO-Gh184; Thu, 24 Dec 2026 12:34:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 530FB60C10
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115673;
	b=Z+nlCxQ5KcGKt0ieH3pWYitnQ1KQoscfllWTUGMg3tWwRh4zg2jXBG5KMaRstdo3lDE/
	 Oz69XKWUFYweU8bylSzT3QfqJz6jKPqZ2qa17AdODUtgLPcfH/M0j9iejiHFXj+ndQW6l
	 l1tgeXJP3/FHP8ndUzwMdim3LfN7ptuszsSC4VSWDu3ZS6l3q3Px+CUViydTLYoyCpgNK
	 qzVbCzdcn471ghAVrw0TNPYZy8dM3/dBBAOC2hCy8wc1xJjFOjvbRSqvvb7sIdNCVkiL9
	 aY2SZTw2RRWpZNaj3PTCwDRhK76dtW8IvvR7yWdEEukca++PwW6KUXGkdMjq+xrN+eA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115673;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	bh=7e2Gbdrc3pvAZQQiqlGuz3c5FawtI5cA/dC10BAXAts=;
	b=EO5TcBaZeX0YWkM0lEZYFuunD5AjhziMC4+jjq4BTnsUxhOxi1b18OgeUtIz8ESjc3rr
	 oT6gC2PFDv2fi5z4J/k4xXT6jk/dFMST2jico7E8si0VM8o/SRD1t2x1qnpkT4GFpuZik
	 ULmzMPXsuFpqPKM87UAPZ6Kh/U6Dvi/pqsFomjzsNsLWsEPVPmOo1GueQNC4E9oSZKL43
	 hP1GKdftTZvUXHyXKecl+ypjw5EyaosfGeGTUYZrTIciM5wAS0Fs+yXBvk4nuRZbX/tPN
	 wx0kIbxtH2VwpOJbPm4MSKY4fy97bUsMlPBKuUOTR9+SiIjK0lRW5Fn00WBLyvmB+vg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=XN0Mx+lF;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=XN0Mx+lF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115673;
	bh=7e2Gbdrc3pvAZQQiqlGuz3c5FawtI5cA/dC10BAXAts=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k4sYlv4v/zd4fyu8J2ySYsGwLlJYvS1lxBP7YUHwYMU9eF2rELe5URdL44rfuQIcC
	 TQNK3fLNtbranSfQaxizOk67TVFgD8C2DjabU6rrjllFB3lTYrgxozTVUahDoHLUmY
	 EySoMM4TMwX+7eOzjbosKyDyC4PpL7RNBLQA+shmgXzTsp59y1XZXDhYnOliTW9EO0
	 +UcX1aX+znhYVIXDUSgBYO60berZb0yYjDnvQUfCU/RmVy7umleGmOA1GT+O0rk5bv
	 RO7MA9sTKmcglVG7rVHxFU0G1hXyfRRX/5c0qRI/X8UxcvITiIzVQXidINtLFYzUF2
	 YGoLlNogN9eyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 530FB60C10;
	Thu, 24 Dec 2026 12:34:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 233F73A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:34:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 20E5D60C10
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:34:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tkqq_R8Yy7su for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:34:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 18E6060689
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=XN0Mx+lF; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=XN0Mx+lF
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 18E6060689
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7e2Gbdrc3pvAZQQiqlGuz3c5FawtI5cA/dC10BAXAts=;
 b=XN0Mx+lFmtOKRRrKx+2ZE7ab+XJDsFpziK80U7XOgQxvcCZbVc/21ILGAYEk/VJb4m05ceNrM2LPdLu0wNh8r1tcl114+weGqLd7DpVnl3dOr/GZljqL8wB6XfTRxfP0FzryhFhViid2ALXkKcuErWjFKbPIwrnjIRLgAZRYvCw=
Received: from DB9PR06CA0018.eurprd06.prod.outlook.com (2603:10a6:10:1db::23)
 by DBBPR08MB6171.eurprd08.prod.outlook.com (2603:10a6:10:20f::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 12:34:24 +0000
Received: from DU2PEPF00028D0C.eurprd03.prod.outlook.com
 (2603:10a6:10:1db:cafe::12) by DB9PR06CA0018.outlook.office365.com
 (2603:10a6:10:1db::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:34:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D0C.mail.protection.outlook.com (10.167.242.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 12:34:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7e2Gbdrc3pvAZQQiqlGuz3c5FawtI5cA/dC10BAXAts=;
 b=XN0Mx+lFmtOKRRrKx+2ZE7ab+XJDsFpziK80U7XOgQxvcCZbVc/21ILGAYEk/VJb4m05ceNrM2LPdLu0wNh8r1tcl114+weGqLd7DpVnl3dOr/GZljqL8wB6XfTRxfP0FzryhFhViid2ALXkKcuErWjFKbPIwrnjIRLgAZRYvCw=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS2PR08MB10266.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:31:08 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:31:08 +0000
Message-ID: <eff851f1-d04a-4345-91ca-2335c7294e0b@arm.com>
Date: Thu, 24 Dec 2026 13:31:08 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH next] net: lwip: wget: preserve non-HTTP URL schemes
To: "William A. Kennington III" <william@wkennington.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>,
 nd@arm.com
References: <20261212-lwip-wget-scheme-v1-1-17fff4a8621a@wkennington.com>
Content-Language: en-US
In-Reply-To: <20261212-lwip-wget-scheme-v1-1-17fff4a8621a@wkennington.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0078.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::18) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS2PR08MB10266:EE_|DU2PEPF00028D0C:EE_|DBBPR08MB6171:EE_
client-request-id: c28ecd25-b0d0-48fb-b3b2-f388c05c7d97
request-id: c884158f-f684-4029-2518-08df61b9c976
X-MS-Office365-Filtering-Correlation-Id: cc7350c9-60a4-43bb-258e-08df61ba3e09
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|376014|261223233116899003|366016|23010399003|22082099003|18002099003|261028144727099003|10067099003|261022113327099003|261022075727099003|261022115727099003|261021130227099003|261021121427099003|261021135927099003|261021123027099003|261026135527099003|261021133027099003|261026121527099003|261026130827099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info-Original: LHApRuI4OHDNWtDlfsrAfy2ko1MS680EfIxxKfJlFRwXREkgX2S1NMamHsNsXimWB+tNe/bGYaVG1M03Ip7qV33EATLXjEsrMPWycQ14IAjknzho8NqaiG9Aibg+D4aSKlUht1Bzcv+P+N7zmW0Q5AmdoF8pNhzCguSRhzi9IoHtKyc1aoIRWUoEspqaisluC5IPkh/MclunWkhUbWw1M/5oeyz6w/rpSQVLmwLVhjYeeWK4Xp7WKM/POQSLOjapIoisX4D/cuL/lxn96OMEE+9XIQM7HTIQW/INeP8XwMbyCG3WDwHGuFRsc+3lTKjpkxpM+lsTXdRJavk0i6cC82OM/niI09fQp+yu/TApcvPam/ttvZauYEgABjdFORREcq6c9HawDWrxRSjq9TjtKqDnCwnA9y2hVGR9kC7O/UFcS8C/neENpse75c0gxQdnIFebpwWUQuF3oYt3lhxpeyFPxFoNyuy9y7oCqyy198oOrDG6JaqjR0kcdTuzooOetiLTGMsnHHNS2LnJ445eiRG3o4bczJZSVLP1qErx25YXYPgslX9AMRedXqxwtE8Zu8breCrilmR3n8zcEly/KTETc2fIEVHFRNqidhHksFEromebCz+Rya8GnRfA9KZC
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(261223233116899003)(366016)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261022113327099003)(261022075727099003)(261022115727099003)(261021130227099003)(261021121427099003)(261021135927099003)(261021123027099003)(261026135527099003)(261021133027099003)(261026121527099003)(261026130827099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: oc8aW1V80/YZz1uiTX4J0vgl8fQs3B0K+qRfpiiMbwAqpnie26NWfzyuXVa4qjBc/9EbUeXNnvT3ZrKY4HVNnPGIgVL/YI3AS6zA/W3k+AOzk8w05NIEB8lqmrea5vJFe8vpWwjrwgu+zuLd4U8SYDZRqgPkRtS24VSupgZ5SFMav5dfcf8UJlzhFITG+SEJMhtCZb6Hv8BlVX69FuaSGfxdt+VyfS30vdlxJqcTzTG+s+WmO7r4F3rB3onrReDV6KFrgx2FQvwxPFY+fIMXwDVaGtltLgS7O03F0jcqV3uvljX4cxZ8NyC9WoP33nM5kY9NtI7skBeYNZ+GTSqi4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB10266
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D0C.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: c884158f-f684-4029-2518-08df61b9c976
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|35042699022|261223233116899003|36860700016|14060799003|56012099006|11063799006|6133799003|13003099007|22082099003|18002099003|261022115727099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261022113327099003|261026135527099003|261021130227099003|261026130827099003|261021135927099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|261021133027099003|10067099003;
X-Microsoft-Antispam-Message-Info: s58B4VSjkPt+T4e2Ssf1f6/zXU63sQmIlZEHzgxKa3ORFV7LsmcUnNuCi64LKGry6c147Dose4FXA2tWYh3fyMCMvZmfjBLVQRKjr/f06MuQFvDezBN3c+MxGKi7gkdu8Ajr7V17ArZ2moFqIX0sTX4MScJGafnzepeXm4+okNQzi/eOHqBUtokK9EBgnVenCKIxUbyF0AM1h1eTFXSZNZAzj8n42S8axN8qRiRlY2o8K2Dy2GVGPybKWzBZbl9Z/AlEfCUlhdL0bEMJlA/1n02ThPgcuYpi+ZeS7Zm24XJLFAGnwlKFjDA3Scf/yNNQlStRv47TTATFxUuX1bHbsxdv7EQkYbEqN3CcioyILKcc7zRuz4ayAYUdIoEfzCvAtdStg9nDfMAxi7RusQi3AgRUF/GJ6W6s5pefIHxtsH8CyDrwZBNZ+tkkDBPRuovmxpaL9p05V+LX7KUz1cOYACyTL43V6bVLEjZYSpe5om1QrsbM2OuMx1+vjCZjKlxUqaC61ho8gdWd7OmFXBvCNj/lNxv6QukJv5lEfTTNFyN4jJai7HHI51JJYG80sC98cAYT4YXGasuZg+KFwTvBRqaJaCLHjjqnEAd93sgnhkI1MRFfKpu6SL1NR7bWHM1MvUS8+x3rtSEcwBeIzmmQdY5V+tP/LzfiQiAA+lFYZCg=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(35042699022)(261223233116899003)(36860700016)(14060799003)(56012099006)(11063799006)(6133799003)(13003099007)(22082099003)(18002099003)(261022115727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022113327099003)(261026135527099003)(261021130227099003)(261026130827099003)(261021135927099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261021133027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uLgABz8al2b8wOzRohfK6TNOpY6pJ3kb7QJCDulUdiX9hTN6H5chsei208vmWczz5ZueO7kJ359jBVEmwHEr8nQPZSIIY+D6YFlwOngJbun4VyuDRpypjSarN0QFk9RUBUlBBgQQsykQWctby+iea22wM0oljAJ7V9y4VZPZNVyemqYRrZue0KV1xt8/beP44M+n6mjDxv5yog8Ed7NMQnZb3bbz+GTsrE9V90rixkL8S1tJgJ6hm1w4IobMhP5jOskDD3rChBl0aOf+hKFO73Mp9j3Mff6YxpmcaAy1KW4DytdoiUaFy3B5rOzF08IXre1bttnkSf8HyDCFzZ2Qf21/UkHJnBSUOOQP5emnNgWbmC9hwrDyzVUfpd8xv48vivU4ALFX9bSzfB8sEua6ggEa271sMh2bdDdCVyfsIymVzGvVpBHcE/kbOTHVDq4K
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:34:24.1491 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cc7350c9-60a4-43bb-258e-08df61ba3e09
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D0C.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB6171
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> parse_legacy_arg() only passes through strings beginning with "http", so
> URLs with other schemes (such as ftp://192.168.1.10/x) get rewritten into
> http://ftp///192.168.1.10/x and trigger a bogus DNS lookup for the scheme
> name.
>
> Pass any argument containing "://" straight through so parse_url() rejects
> unsupported schemes immediately.
>
> Fixes: 3c656c928bd7 ("net: lwip: add wget command")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  cmd/lwip/wget.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied to u-boot-net branch for-next [1] with local modifications, thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/1] net: lwip: wget: preserve non-HTTP URL schemes
      commit: 1840554a4747fcf7c60686f47fc0d12869ccd720
      Note: Applied with local modifications.
      [jf: fix trivial conflict]

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
