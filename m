Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAEF606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J5nutalP;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=sPnvv1sG;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=sPnvv1sG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5464560C1F;
	Thu, 24 Dec 2026 12:31:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uxR9aip9rn2w; Thu, 24 Dec 2026 12:31:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 45A5960B51
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115483;
	b=YXQwxa/dMJ2C8YGqSiVnMQCTDdTe+OYJo0j9S77g6a4kl95A/ti5UNBYbo37mLEPM9Ay
	 TPCtBEz8SI/+rYwx/hWJTl6Uz8XRpa6zreBiJCqpRKLv4XMlJTMqBGu402ARLsSK0kQ7D
	 ecsgdsZDTxp9UB995k4jPiP14/TQJfU5jBTm8TqSRqbliG6VITMer8vdW7jTqxorhQiIO
	 Bkca8LS/XSPpT7OD/qQuUZP2PY7gUS1qCaKnLRkKER/0BvoVvyweH+gQr6mtJMi3tdkD9
	 7Xl7B/FMFwfE/Pnbt3GhCuOYdzm7ZOH8Ai0Hi6ES2NKbbHky/thjclP8Mx0dM39eT4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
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
	bh=DY4OR9RFiVDSK8w3KrkMwTCWU61Etkx2SqEloM05oQ0=;
	b=QSNASQM+IKT8sr3ZpUBhObsnSzQs1Ha/6gZQYVbyZUZyLS9zxnEfOF5nSU+RDStEubla
	 AB8Zq7E60MGEdKB/0OFe9UtIy1RdS8Ek+iXTuAelLDe1wNzRXfy5choKzHru57HU217sr
	 KGYnP5ARuzpdxk31ZCdZNUf1ymmePeyKaEJiv+M5vDiOTiomyLa/wQa3xp7EiOf0IFfu4
	 Qoqlq/fY6wGIr/oq3nU5hVxOsQGJIKBwmFE5DV5sK7P7f3h2eDINyby9M8M9vVx5CQq1X
	 luyyPTvwGZCFoqPkvk68ADLofEfOu/oABln/ba+xA/JoqY56iiTflPXSjpBNltiEeHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115483;
	bh=DY4OR9RFiVDSK8w3KrkMwTCWU61Etkx2SqEloM05oQ0=;
	h=Date:From:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=J5nutalPt80ZYUkz+qsrxZ1mAyIzp276G/EaOQqhT29HjNhT6V+LZvrQYYNfo7vTj
	 3az6iKHw/TEanyOBLAVeg9dM5XiR/56XRnl/RrTFO7MpN/lygbZRQMrXKU4Uh7tcv4
	 bnsEwpzCCRax4SHg5Ud25uaoXcf0JPl90ZfUmDOtQrBpLIXVa9+Rqd2ZWd7RhZUnwU
	 evqJbEwPB6eBzpXQix3FmgplliqMOja6vbfQMGKPmn+VC77+RwNKzCao0D8939bRKE
	 Wq0mPnsCgsfTt9xHAPXulr6KkhGGsxfLcGEqqlp8yAgpPsvKM+/xiHdd1b+Ov9ZF6A
	 lso/ofiVzqb/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 45A5960B51;
	Thu, 24 Dec 2026 12:31:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B90391A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9EB5E811EA
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ygGl8EZr3f2 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:31:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AC802810AA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=sPnvv1sG; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=sPnvv1sG
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AC802810AA
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DY4OR9RFiVDSK8w3KrkMwTCWU61Etkx2SqEloM05oQ0=;
 b=sPnvv1sGFHwRvneacmOThPrgS69/bduEOAOwEv0MHHKbs3H1mGzC1w2qZ7PKfS0OTqnPp2V/JzkDDGbgS4uLKIHSH1T/LbdyAqLN8UoHCdiLh4Fbn9dupvaZt6TsKciWANhCfIaOXPvjhDF5hlLc/PYnqMXOOQsNXr6u6FFXMnM=
Received: from AM0PR02CA0198.eurprd02.prod.outlook.com (2603:10a6:20b:28e::35)
 by GV1PR08MB9916.eurprd08.prod.outlook.com (2603:10a6:150:a6::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 12:31:10 +0000
Received: from MI3PEPF00008557.eurprd05.prod.outlook.com
 (2603:10a6:20b:28e:cafe::22) by AM0PR02CA0198.outlook.office365.com
 (2603:10a6:20b:28e::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Thu,
 24 Dec 2026 12:31:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008557.mail.protection.outlook.com (10.167.240.11) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 12:31:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DY4OR9RFiVDSK8w3KrkMwTCWU61Etkx2SqEloM05oQ0=;
 b=sPnvv1sGFHwRvneacmOThPrgS69/bduEOAOwEv0MHHKbs3H1mGzC1w2qZ7PKfS0OTqnPp2V/JzkDDGbgS4uLKIHSH1T/LbdyAqLN8UoHCdiLh4Fbn9dupvaZt6TsKciWANhCfIaOXPvjhDF5hlLc/PYnqMXOOQsNXr6u6FFXMnM=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AM9PR08MB5940.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:30:33 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:30:33 +0000
Message-ID: <d209239f-b8db-4f8f-8d0e-41214907cb7e@arm.com>
Date: Thu, 24 Dec 2026 13:30:32 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: [GIT PULL] Please pull net-20261224 into main
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0083.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::19) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AM9PR08MB5940:EE_|MI3PEPF00008557:EE_|GV1PR08MB9916:EE_
client-request-id: 50f8c56e-8cf6-4f1b-a3b7-26c85fc9b3db
request-id: b8d8c52f-d052-48bd-e135-08df61b9b498
X-MS-Office365-Filtering-Correlation-Id: aa67cf2d-9bc9-49e6-382c-08df61b9ca1c
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|261223233116899003|1800799024|376014|18002099003|261028144727099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info-Original: j5yJiD7KFvi8HODGCWzdtJWY0Oe9TVDjr992yzNV03LhXgmsfIov1Oer9RPDKQKUNRvio/pS3NoceYASNpHQKx9W3uI1yBIH7CeCj7s573UOqZc/6QrMHJGZc69eicZwxLMKx1Bs2Vw8Zg1NkeVLM8/UplKTGAuEhldrTsBlg+rsxtaO2mbMkFIFhrLWKrb83Tr4Oz9H7nzRY7oWLJVwfl5WGeGfTWd/5+DNt7oHx6hCPTrzfAY9MAKYLvSVmez7R576SRPcV1794jaFamzQIH2+RKfYWGrnPpmwAm/3YC3mKovKDmQCBUOe/tAFYG7fBrEUBm/MIm+A6o3On0L+3JQ4QzNsHNBHA1zHJyvhCgQIP25vAAdDt2Kt0s8rnrUKy8fepSUKKRZy4XL3GHPLJ2OCaMwicMfTnyj5N/93GzFzo7xM6rNPmtqjQtytsCtvQjQCpZIWJwz9q1ldmEKdw4H3iAiKugXY+OlraDluWoQVYR54/+z8nNxja/jckwtFm1fteuNEN637vyJeL8JX+wyRV8eL1YTq80ol9UjULKIp1wefmCNRDrY9Y+sjYH7HiLxHZ7xvi6ETVoseafAMW8ZBEizyFNdZtHfNgl6MdHtMA9degy29k2wFkuzlKFQq
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(261223233116899003)(1800799024)(376014)(18002099003)(261028144727099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: F+HJIlQMjTMFD98/9m4PFcHyIbRlzw7wbw4yJfQqKwDr6S0Z+rUFt2K1rVx2fxh1ytkW06QIynD3FentYgtgrUsvee2VmyKr7qxxCcnOE5Oe8BWgR3E8x1E/NbLKRwAC+JS5tTIULOhv7nP+W2i0+4ZpMYdneVeEp3hqekol4f6N0vJYu5as96etNJ6W04RJAub6tc4E9MwUqPka2kIPi2e2+QWe2+JQcITyWlKwjmePOiLKM04MQfBcy8zgYVOzbVeuAly/u74ltp24wfvjEAqPZhidAsNCMCudaNV3KFcAck422IxuRGUvmzSw5KcGIyhRQFowkw0wIX9tmAZWHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR08MB5940
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008557.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: b8d8c52f-d052-48bd-e135-08df61b9b498
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|35042699022|23010399003|82310400026|261223233116899003|14060799003|376014|1800799024|36860700016|261021123027099003|10067099003|261009223027099003|261021121427099003|13003099007|261102123227099003|56012099006|261022105027099003|261028144727099003|11063799006|261026140227099003|18002099003;
X-Microsoft-Antispam-Message-Info: h8C09mPJ0sEPM2cYr1coGcRh0IcpQFjKwqW9BohrxVUUxew6sncoAmztIfWT5B4OtrXUtu1gI+lGfViIK135GS2e74D+cc45DRDhk9oDuPH+no2lSrusd671ScExhQYOZfnnGqCG9sPByLZz3a2qKFsn/jgB5L2xN/3b073pFyNNBGXzxxReMpv93qPYZVuIb+grWxqzYF7ejt3T5gWVbkYtbbDa+gEWk6vCQFDGXvw+0X/DIe4TCkWtYujrNuPfGzpMGeIKax8oiBXjxW02G8B5eJu1jX5MNi6bARNR9dlGr4o32RRJhPCzg6MrXYU0WYTwJwkP2ps01Rg4G38snaaRBIxS4A3IcEdr36FPjCPOqLKmKvVoiNpU3WHkiheA+iem7nfe0QWGdrfPHSx9NNLI/68RPVky35JWAv7gltxV4g/IDRSpClu0cgfUu2y6RkGRfyoqO9THaJ4hMnJOlU95UxdAP6K/sjy+SUMUbZUwTT9/5aocNVoAvvX8R63ZHp5Ou9zBFWkK/WEoJiaZkc8RKmE/O1aYi5nWXHRscN/eM6pk7KBj7jeEhogXpc27r7m/050MX+n6/Z5xoOCBG4cv6+pLE6EVbDyyn7Siw7GbrRUquRjpkeA7Y3Ts/InhwMHW5VBWj0uzAx+HfRz+DQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(35042699022)(23010399003)(82310400026)(261223233116899003)(14060799003)(376014)(1800799024)(36860700016)(261021123027099003)(10067099003)(261009223027099003)(261021121427099003)(13003099007)(261102123227099003)(56012099006)(261022105027099003)(261028144727099003)(11063799006)(261026140227099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jXm0Xk1PxxcWngknKjc6ugZ+mBiDG4f6H4418y/rfuM9eU+QO+NW2uc1w7o7iiCFPFAD2CFy3Aifon2oS58eJuMl3uWsK3mbuEhCpZLspLNVwdJWmwFXypuJiolaxYAPKS/CAelJAVSUb3gWngH6gHuxMtLob1L/sHo/OcoflHblLrr+nIeLiEY9FF8dJJBob1GH8cZZaq2oIP2JWuO2w1j5F1aMe2NvvGoFt2lPn1bIR8szanApJBXvqUkKPhvo9Z24SydX0Cu7nxQ+ho9V/1IbQ2lIgRPXUBNX8Y1ErWqV/9RyBfUYTwqGf+Ssb4W2JzvTfvx0Sex20P72kph/kOCgI+2BNKUcD/76ux44RhHhp5ZKLfC/bD52bISMgcKvXZdaQZdpOZlhQv458YvSumNoKhgMFSDRA3vekI5WvaqOsDgDA84QTNIEgYQYeYWq
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:31:09.6362 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa67cf2d-9bc9-49e6-382c-08df61b9ca1c
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008557.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB9916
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
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit 904d52b8cc8ae5e7983fc2a328a1fde200702c93:

  Prepare v2027.01-rc5 (2026-12-21 16:38:10 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-20261224

for you to fetch changes up to 8a8ec4755e5c65660726b8b228b931b0f72f97b8:

  net: dwc_eth_xgmac: Fix 100 ms timeout units (2026-12-24 11:34:24 +0100)

----------------------------------------------------------------
Pull request net-20261224.

net:
- net: dwc_eth_xgmac: Fix 100 ms timeout units

net-legacy:
- net: tftp: answer a repeated write request in tftpsrv

----------------------------------------------------------------
James Clark (1):
      net: dwc_eth_xgmac: Fix 100 ms timeout units

Victor Cheng-Yen Yang (1):
      net: tftp: answer a repeated write request in tftpsrv

 drivers/net/dwc_eth_xgmac.h |  2 +-
 net/tftp.c                  | 32 ++++++++++++++++++++++++--------
 2 files changed, 25 insertions(+), 9 deletions(-)

CI link: https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/pipelines/2595

Thanks,
-- 
Jerome

