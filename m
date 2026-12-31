Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9C3606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 15:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KbRGDXrd;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JjlwC4tk;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JjlwC4tk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2428580BB2;
	Thu, 31 Dec 2026 15:25:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4y0DG73jklvh; Thu, 31 Dec 2026 15:25:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 32E4180BA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730713;
	b=SZHbm35gPLfZVnzusqV7LKWhLwToiGS/90stdwDaLKqFZz0rANXaUJD0gb49JsD2mCJO
	 qLXmVkHLjrYfqE11ecUCC5WNFEBtl7aiohKSThNouimDKeftia36JI43gnUMq8shQSknj
	 eGAVanVpY8VG+qpktrMIKY3fyQyhp7hlPW14x1JUpeLS4oK2sqCx9R9C9Y16b97EziRxC
	 +STjOBhlN3jNeHqljglPfjZ+XaLAf29u8WHIfgIejhdUDwL+p05opwSioM8wGWcIlpjBZ
	 aB1ZjIxSseOgFumr/wcMSTeSoumBGvIKsPaCYiZ22UY38dDjF+AdXmiWj9m5TOOb+xQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730713;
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
	bh=j3jzf7GqSIHHXwH2QLqeS+yY4xoWjOvj6mvtl9ZqE0Y=;
	b=pPmg6j4MFuvnXx7E6ar/yj4qNJDXY4m+OgEYfrIvB6DRQ0rQDzMbOm1XpR1VndvGq9wI
	 XG4Lt0TbkSGIZ/Gzcke4y4Tj5e9eHouhha4OuQjrHrxT8Z3LodJjw4fh6GhAze9fAZDNh
	 /rKaTeYgARNDDpxgiiu3jClzcN6i6EU3cfPmjcVa+jni2e5aopqJ3WUhy/nj9EuvpvT/U
	 E0nrWTvpj60aZ4fCKIdsZkW2B8NU+KQFWZ3rPRfV0a38lQHM+V2D+8A+xodO2Di+lwnI0
	 toEthJXUUSWJHt1FW0FmiqTdRfZEr1LW1/wJqaKmXFhkwKzygV5t6VudwUPbBTwC+vQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798730713;
	bh=j3jzf7GqSIHHXwH2QLqeS+yY4xoWjOvj6mvtl9ZqE0Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KbRGDXrd0TUZxFOvsv/OC0IHS0dgaPqCsxPr48xTAI5MyodGVS+EJtwL2RorBeOe8
	 W6k5p+SzN/ob9E1LTfyy6FBhRcaZKLuVWEdMEvZGv3paWj+8aHtuGZCEtFTySDkFti
	 DARuFyjzLgYZ7YyCKzvZ2BEn+LwSQjG6YW9HKNuFYQOrACI2rTBlJbl5BZu1ia59ls
	 2kAWEDfgAWn8ET9c7ya1MkQXKu4kVYfbuhmkM+6NRp7wp3ym5V4pLmQln2Lub7IOmd
	 AYaaouqXp6jX++P0dVRrbDOE9zI4ko3nhrB02uYEAmk58pfh+lAuXk47878m8DSBM5
	 Vlv7lbahJkD/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32E4180BA9;
	Thu, 31 Dec 2026 15:25:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D956C448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:25:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CAF1F405D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:25:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SyPuRiRc6z6A for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 15:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D1C39405DD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=JjlwC4tk; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=JjlwC4tk
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D1C39405DD
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j3jzf7GqSIHHXwH2QLqeS+yY4xoWjOvj6mvtl9ZqE0Y=;
 b=JjlwC4tkXFy10z9lgWASOJj6dbpcRutos0tE46kdwv3JTzrZeLOJV6KYpNoJtRDkRZq69cioYoxEGb0A0TgHX8T0YGOL6+5BAkrO8aDfPzNxbhpaAeeKN9XTWWgqWrhXQun5QnBS6F40rRBcaPb4wqXSGZQyX2qzwYaFlzQbaeI=
Received: from GV3PEPF0003BF0E.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::14f) by DBBPR08MB5948.eurprd08.prod.outlook.com
 (2603:10a6:10:202::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 15:25:03 +0000
Received: from WA1PEPF000099D3.eurprd04.prod.outlook.com (2603:10a6:1d8::16b)
 by GV3PEPF0003BF0E.outlook.office365.com (2603:10a6:158:400::14f)
 with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 15:25:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 WA1PEPF000099D3.mail.protection.outlook.com (10.167.242.27) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9
 via Frontend Transport; Thu, 31 Dec 2026 15:25:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j3jzf7GqSIHHXwH2QLqeS+yY4xoWjOvj6mvtl9ZqE0Y=;
 b=JjlwC4tkXFy10z9lgWASOJj6dbpcRutos0tE46kdwv3JTzrZeLOJV6KYpNoJtRDkRZq69cioYoxEGb0A0TgHX8T0YGOL6+5BAkrO8aDfPzNxbhpaAeeKN9XTWWgqWrhXQun5QnBS6F40rRBcaPb4wqXSGZQyX2qzwYaFlzQbaeI=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by VI0PR08MB216609.eurprd08.prod.outlook.com with
 HTTP via P2P; Thu, 31 Dec 2026 15:24:22 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.011; Thu, 31 Dec 2026
 15:24:22 +0000
Message-ID: <c4251e98-6d0a-4a01-b39a-c42c23d0de5d@arm.com>
Date: Thu, 31 Dec 2026 16:24:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] net: nfs: Introduce NFSv3 over TCP with LwIP
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd@arm.com
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-3-marek.vasut+renesas@mailbox.org>
 <7d3e155d-aed5-4a00-b5c9-fec3e8ae3c7d@arm.com>
 <84ac148b-fc02-4351-9fde-35f4815aef97@mailbox.org>
 <93cd4edb-ce3a-4aa2-8a64-f24a78a7243d@arm.com>
 <38a72334-a762-48c5-915b-6022812dbc71@mailbox.org>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <38a72334-a762-48c5-915b-6022812dbc71@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0356.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18d::19) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|VI0PR08MB216609:EE_|WA1PEPF000099D3:EE_|DBBPR08MB5948:EE_
client-request-id: a8c5ef7f-eaea-4b97-a3b3-98ce24c9cd5b
request-id: 069500af-511c-4330-b123-08df67522588
X-MS-Office365-Filtering-Correlation-Id: f4af86e3-bda5-46cf-8c98-08df67523d6b
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261026140227099003|261009223027099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261028144727099003|6133799003|4143699003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info-Original: Rhz4v5sJwELghB5LKAuGvJY+UZremi/92AJ1HpZSgSCfDTCUdA7SwdvpPeDVF2ENk3eJl3a65YVddarXvivQWFERXsXaYyWKg2PmLMQwvcN0hR3ZKaBzY0lVlAbAdHm1Gsl8ylYOOGw8w029XmmRUxlvgwIpoeZ/pXdduBDedUa77XM1yFnnTxsfyR9n2BzrR1WrJNStEc/GlI5rGUv/+nNThi3xXJedmMs3ekx85inVKCyVwfQ3aTf26KzsGakRScHg81IiklHdgF9plNgp5ZJdZ0MJ/Xe6/hHeESfLcQRq/yxvjZ52bhuDWlqe3wEKEwvF8wRpQUGkg1clAvoZGQtofiP4gQeZepqNgAulsqzeMPgAOIlm4/SYjfLM9sl4kYC4MLj+Djg2MyZuEVm0LSwzjrjPNSSAwIfaW0tPD3EH0nsLO9uYB9gDqXk18l0vIlNlz0/I7cFkgsWYNViuMWNi4IJC+DvihB63ILz2bdn6MTrPHIBNsDjpXhTqjwkS+9Gk7bFAbOpnk69g0S3V0qSqxI3S8jUBLkJ7mQh0WvlOEmAbMGSzZsDMoM7hd5EWAlrNmBn40XIkTzyg6rp5t1ndPYDmk9s+Wo3L4Kf0giLXvIEAwEuVvnQpZQIXc/RD9hbA9ucqIPufvnfSw6R7I3D0J9yg+wrTPIc6P6NK6xY=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261028144727099003)(6133799003)(4143699003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: cTRQMuWm+j+rwSKyL5aD3CSHW2R2Gr0hKGNdQP6RgxSck/26tPGMH+qBs7cPa/L8lk8O+E6YMWwLbAjitOTghshrEuPKLS4EkVKuryvtc2xZaMY8CHpm57TfRQzSK4pjSn1XfD6Aq2m6DJOMFLVUyYlj1ZjFbD6pI27MPsPpayWTaxQnlyb2cyZtIcDfWLLzzhqyJ03qfHn2B7KlWXNmzgls7LoTIUIEEsPshNEY1BcRzZ52KpIuIt4ewlJPTRtTn9bUFg0sOXD0yrb8fXk4ADfjRVO3dGYHi+qDHdev0qGI620Y8O64DsMlZkDdbPCva97nOa8o+6d2tCESsjQL0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB216609
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: WA1PEPF000099D3.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 069500af-511c-4330-b123-08df67522588
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|14060799003|261223233116899003|82310400026|36860700016|23010399003|1800799024|35042699022|11063799006|4143699003|5023799004|56012099006|6133799003|18002099003|22082099003|261022105027099003|261028144727099003|261021123027099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: CntZcb9BNdTLXEI2dsLb6CnofyVQ4ckylY8itbWngZJ1eta2czcF/UzfLgovq0P+MfiPjqiCBOFmRP8ha19sXzoYyM35xlqTUMqpvJc/tNlvwD1XbwETCi0YHJKJUEG8EYwwZDToMCsUZ08nWjeSMHrYL8ETFKey/QsaIUA2hePJep9MGWkqo/RBvgopL/kyo1n9j4cu700aU9sSbDjGtrDnAC6heGFA0Zwx3vFBciWxpBIuRyOowo3kKaQIfFI5DCcEckQAY8oc6YPNG0iCtszqQaKPTiyRkWf8+io5G2lDRxB5gD6NrPubn1G/Qds+nR+jBxHmU0m/kFvxMCno4K8qa8JFvy/GDZ4tLDApsTeBejjfg2hkGQcCzdydStxFa/ka9E+V/vGYrpTfTMOF+fCnsCEjz9Ka61XW1lqFuoPbAbAYbHRuxoVr4iUumkWn3q8n/jJ0+gabroWqf1R9Z/KvPAW8NK9qD0ds2322hOHmM4Z487ZHZ9mVuM2QAo9dGHhLJ4VYArmLFLQt7jB/nw6Hzhy1xloeVkvMLM7jexWsAsMFpWhHrefAWaAkr88RbAmWfkMMdHSKyRdrZCd3cavNuNbMEXUjEaSB0VhAqHFAK29yHmCddSwi/hSSV8SddrrlainVpjYPsqx2MyABPurlEqZJXKHRpjbyu+x+GVp8fT551ef1/55TaPekCtQLhdDJXpDS3no+3sLBN88J/g==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(14060799003)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(35042699022)(11063799006)(4143699003)(5023799004)(56012099006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zItmN5Gdl1LxCo6pYtfRTeETyZRfmhHj1F3UyuedtI5F89z+NMcjBmeHjn6q/Sj4jBxkxmJc9lFdp9R3wx49ogjk/YqRK3Aev4KaIxNnNnRKAX6z/HYkC+KsbgFyEc/nruIKaNAtzQXj/26ivkxExDt/oUSPjvd+ttPM8GTQngUAa5fbdXO6vmCp/YgZjAFpX4BtHIu9ic5IdaEjcguFKKgjhvwr8rX6hLQRv6xbcbx4q8bzcXYPawzNB/qtO32KaAHKOc1sn5flyoy1o6sUjEyaPSeyzrBUkpfNM2hmr1mZJjBgIX6DpF9vvlo3uRx0fFijOjnd0V30wZiVckvz0Auey47WGYs3eIGNzGkcTQAv3cSLx+5SJZ1jJFgH/N6XDuiV3v5wGzoARtk6qITVNXydsuojlgUZayTxyqfP1zqbEFT2UjoJxdk3tC83wOvV
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 15:25:02.3461 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f4af86e3-bda5-46cf-8c98-08df67523d6b
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099D3.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB5948
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 15:51, Marek Vasut wrote:
> On 12/31/26 3:20 PM, Jerome Forissier wrote:
> 
> Hello Jerome,
> 
>> On 31/12/2026 15:01, Marek Vasut wrote:
>>>>> +static err_t nfs_tcp_recv(void *arg, struct altcp_pcb *pcb,
>>>>> +               struct pbuf *p, err_t err)
>>>>> +{
>>>>> +    struct rpc_frag_t rpc_pkt_frag;
>>>>> +    int plen, ret;
>>>>> +
>>>>> +    if (!p)
>>>>> +        goto exit;
>>>>> +
>>>>> +    if (p->tot_len > sizeof(rpc_pkt_frag))
>>>>> +        goto exit;
>>>>> +
>>>>> +    plen = pbuf_copy_partial(p, &rpc_pkt_frag,
>>>>> +                 sizeof(rpc_pkt_frag), 0);
>>>>> +
>>>>> +    ret = nfs_pkt_recv_nosend((unsigned char *)&rpc_pkt_frag.pkt,
>>>>> +                    plen);
>>>>
>>>> TCP receive callbacks do not preserve record boundaries. This needs
>>>> per-connection buffering and parsing.
>>>
>>> This one I do not understand, can you please elaborate ?
>>
>> TCP only provides an ordered byte stream. A call to the receive callback
>> does not necessarily correspond to one altcp_write() by the peer or to
>> one RPC reply.
>>
>> For example, if the server sends one RPC record containing 1000 bytes,
>> lwIP may invoke the callback first with 300 bytes and then with 704 bytes
>> (the four additional bytes are the RPC record marker). The current code
>> would pass the first incomplete record to nfs_pkt_recv_nosend(), then
>> interpret the middle of the record received by the second callback as a
>> new record marker. Conversely, lwIP may deliver two complete RPC records
>> in a single callback.
> Is there an example of handling this correctly somewhere already ?
> 
> Or can LwIP handle this for us ?

Not directly, but I believe the best example to follow is lwIP’s MQTT
client:
- mqtt_tcp_recv_cb() in lib/lwip/lwip/src/apps/mqtt/mqtt.c
- mqtt_parse_incoming() in the same file

The NFS implementation needs the same general pattern, adapted to ONC RPC
record markers and with parsing state kept separately for each connection.

Thanks,
-- 
Jerome

