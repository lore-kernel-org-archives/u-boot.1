Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA74606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YfmUkhN5;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NoLGRTgj;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NoLGRTgj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD1088122F;
	Thu, 24 Dec 2026 12:34:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 35VcputPAatG; Thu, 24 Dec 2026 12:34:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C70FC8120D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115661;
	b=DvGDrhOezVULZl/E8S7fZKYujqWPhEM5BAd7QG0FMaSHJy2gKUDbHnlWpvsrjDgIrpZN
	 LOwdhlPVvPa5kg4r57v4h9RWLXcjjKvSrE4az3GMozntsAFlY+Av1GxTcU5ypqTtBbuoh
	 9Ez0ZViVXjn72n79I9JiQaym1nDUobJyYmKdX4shEE0iLwOxNs2mjF4R7lOZTd9l/Ydh6
	 OtsNtoNlXXewJUdxodi9V0fPJOwpkdalTURBxB0i+5RWtQfVEbr9NqmPeJmlhxGEhUJkW
	 CU15vLoPS8j4NnfNx3J8evzGetTEfRYY3Xf4UYuS+xTfRQqujA3FgFpw3Z4Ufx5b4pQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115661;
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
	bh=HuNXeKgmGpphEvNmjDaCbE1q95WsU8HeOr9LsOuwBeA=;
	b=Wc8TZOphVWG3UZfkOxcnVT3RDeBYmjPeWjp5GifjamjF/u/nmlXaCLjtZmlk4xIp2lpH
	 Qc3W5RSqJujI2aPW1cwv7Uqy2Eh5S0hiY9U76kC/a+0FYguugTOcuHcVX01qndI53m5gD
	 nlC8UKW9R1L0o8K3faBtPgjTGelONSrPnl9U7RV+c/dqLLqssBiL8RCMCfLmQC4wNJvqL
	 H7VJQvoMoKXMdYwbPzfT2muUlduRihUxU+hdByTmDFELZPSsMB2+fhSdkwbgjO5HqdAl3
	 XCz4ObPCBIHuAkCkLkrva0xQH0RSzsZ1kbKZe/1we1B3ZIBlC7PSLtSo2WBmsh1WMCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115660;
	bh=HuNXeKgmGpphEvNmjDaCbE1q95WsU8HeOr9LsOuwBeA=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YfmUkhN5CZpLTf9TRpYUpBuVl7IYFUJRbFVScgYkT8tPUXq7qq9uQjcDRy6Wi2uX0
	 swmqSETZry1SNsZDS57J+RXV64YE9ri7NiBnmkXN0gPq3Xr/UTspgCDCbsn07BeAw1
	 /yBKH4qMn/cefWpwva+GHi/mZFslkbgvpqdNfrXiRh4bj+z+K1YFpmT+q0MWHZ+iIc
	 oK1HgLphaqym6yT5VGjz5DyEWfJPTEBD+zTojqJG1cSFqkzFzbUY6+/L+o7ID4m5L1
	 5LauDdbAZx0q3Y1vCC2ASzhBobT/8HADa/xNR2XTePI2J5D0YRMbtDOtHGc/AtbBBL
	 zq2i7ysFnGsKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C70FC8120D;
	Thu, 24 Dec 2026 12:34:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5BB941A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:34:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4C7BA405E6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:34:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tJegLTzZgBJ3 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:34:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 02C714008F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=NoLGRTgj; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=NoLGRTgj
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 02C714008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HuNXeKgmGpphEvNmjDaCbE1q95WsU8HeOr9LsOuwBeA=;
 b=NoLGRTgjQOE3fLBgniQnoFjMUNdrhEzs0IscGJZ2rBOSpOk+uaTewaWjaFZzFP8m2yJ8vrO4gPDp9Fx6nMK5GdeLFCUAaTv301c4xzS6Pp1PJONKf179lKRXASlj05Qtgk9NFsE7865EArswdGdlqpv11m9/4M79xPPjmbYmSNM=
Received: from GV2PEPF00048123.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::1f7) by AS1PR08MB7404.eurprd08.prod.outlook.com
 (2603:10a6:20b:4c4::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 12:34:10 +0000
Received: from WA1PEPF000099CC.eurprd04.prod.outlook.com (2603:10a6:1d8::164)
 by GV2PEPF00048123.outlook.office365.com (2603:10a6:158:400::1f7)
 with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Thu, 24 Dec 2026 12:34:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 WA1PEPF000099CC.mail.protection.outlook.com (10.167.242.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 12:34:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HuNXeKgmGpphEvNmjDaCbE1q95WsU8HeOr9LsOuwBeA=;
 b=NoLGRTgjQOE3fLBgniQnoFjMUNdrhEzs0IscGJZ2rBOSpOk+uaTewaWjaFZzFP8m2yJ8vrO4gPDp9Fx6nMK5GdeLFCUAaTv301c4xzS6Pp1PJONKf179lKRXASlj05Qtgk9NFsE7865EArswdGdlqpv11m9/4M79xPPjmbYmSNM=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DBBPR08MB6057.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:31:05 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:31:05 +0000
Message-ID: <aa9db53b-a3bf-41c6-abe2-7491daf1e33d@arm.com>
Date: Thu, 24 Dec 2026 13:31:05 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH next] net: lwip: dns: guard dns_cb() against NULL ipaddr
To: "William A. Kennington III" <william@wkennington.com>
Cc: Jonas Karlman <jonas@kwiboo.se>, u-boot@lists.u-boot-project.org,
 Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>,
 nd@arm.com
References: <20261212-lwip-dns-null-v1-1-58a1937aa289@wkennington.com>
Content-Language: en-US
In-Reply-To: <20261212-lwip-dns-null-v1-1-58a1937aa289@wkennington.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0078.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::18) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DBBPR08MB6057:EE_|WA1PEPF000099CC:EE_|AS1PR08MB7404:EE_
client-request-id: 976a0f93-565d-42ed-ae73-8451d37a646d
request-id: 7a245190-6d6b-4b91-6be5-08df61b9c798
X-MS-Office365-Filtering-Correlation-Id: c18c3baf-e7b8-425d-78d4-08df61ba34b2
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|261223233116899003|376014|11063799006|56012099006|5023799004|6133799003|18002099003|22082099003|261028144727099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: VUYt6e0h/zY+vepyRZNmiDmL+cSiGX5P0/3lQRJCFvY05USp6W5a8zAjYZxnp8Bsd79oWp7s8kHm2+wFSgk4UHU69rQg8KhHG9GUFt+aKPgdbOcUOfFNBL1AAaSc9Yx60ykshyFaQQboGy6+UEPx8dVjQFNuKRxwM5J45O3h/bQbieNLQnefrFqllO6/Ng0I+HvLb1LQWvAS5R2RE01lkz3B+1jKxpeCNJpqyYlllfF6fFhlO7SwYvIfiVwAL1u2pyGPf7kR+Cy9C1RZUpL/1Dfmi7DbB0PKUwOIkrCEurDiT7HqUDFbQmkIc2YzgRXjrYsR47CYS8/qZ/ddx7rifZ7v4CZtajSZSJtDofnW1L8aAipXB9+AfUjC6KQp92S2PtUbm1qv41OZEsDmOoXQVldQHSFuG7JbYN89fQQjUBR8mVkfXDtbOJUzSFU0cEEeLtbAuE20E0+keGU4pmwgAI3i5Wo7IyjOCPno9dGqobEP3fYt2KgjbZ4Uq7Mt2L99AGfZYwVYaYsmFfbIZh1goyWl2gW7mdoEd0dqNcx2udWQxR/o5xEFeqF8cq1NTE+p93UWIL2velW+BmEMdHarc7SOfkN8CpzMLk/P50oIG1EKD9CNVPlGfFXDiO4+U758
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(261223233116899003)(376014)(11063799006)(56012099006)(5023799004)(6133799003)(18002099003)(22082099003)(261028144727099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: U39hnpCOcTdXsC55wP8E+owCs7TnmaW8hxHkqeZnS5wHIpIylUkR/PA1rbd2cuIovIbdbO563yFR8mYj6vN/xPeqOYZGxTHnfQD/4fLuZ0aM8Ei0AFYS72bsppfQFaJg55icQQOftjJEtnRFpb8+IvtdnBzNpyzEfHKiJTRmW+DrFreiHXVg8Fvrd5D90goypdEw7Drjm4tUeYfsKnK29lVSwRJ67dSi0GzW1SANsQUgbfjuTNG/uSOzGx8LrcBU+RxKTWty7hXdIOSku/e3lL4dG3sGj/AwtQpJh5t804OnPC31HhbbhgS0I/mNlMJ0BO2SkllZ6SWJYgRX1JrC4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB6057
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: WA1PEPF000099CC.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 7a245190-6d6b-4b91-6be5-08df61b9c798
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|14060799003|35042699022|36860700016|82310400026|261223233116899003|1800799024|376014|10067099003|6133799003|261028144727099003|261026121527099003|261102123227099003|261022075727099003|261009223027099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|56012099006|11063799006|5023799004|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: k5bmnhfzGCPHiuz8mFvOLbi/90r4VNMed/TX7+xXX6pc5FuJRI2mgDHSDaLNiDlFgxyknOKJIssSZcgAGm0gr44fGquraLnfE/pfN8O6E+fSojoJWppSQxBvFNkIBOGK6r+RPI0aKqIauX+JWObXBUlc4NEA/RyzH3DCNio2LZhuTWxhVoVGox/I4RlXqAOZZwnNFeFvXqkUNcS6jOkUKbb3ufynwz4Auw101OEkl+/xe3qRoaZrPImzT2JG864DL5ngpqWAedc5Td/Bs73wJW16TU1drY+FXjtliUUteGKDcEDQiYmFK43jafdR22dsi2wVQWe2WWMt9R9WzwTYR1W8W9iJM91AWbC77ARgIzC00QIE5O6z2wBBr0+5NF26cEUTmU+47Pnw5LDZiTfdxbra7fo3qWLwgqatmG2mvQEbQysRnfvLk3oPz0ItwX0xkWQQylsrJIarI9teCG7PUuq13TTlHUkqmmgqqerfvrTd0twMIApcqWkxk/rNrF1RfgrjHGyWYsYA75W23kRmwY6EkGi6efBjoUbbOVebPZpxeJ7cRL4QE3X1Nl+tFFLOJFApGMvThXlFtbAoCM4PRfVRlVTG07f4sPqmZLKticSOtCdCd+l3p9ItFf1ogXyFCgkIC+iFI1P4m6mpRKf2pozg/1GtS2zauHSaUHVVOWY=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(14060799003)(35042699022)(36860700016)(82310400026)(261223233116899003)(1800799024)(376014)(10067099003)(6133799003)(261028144727099003)(261026121527099003)(261102123227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(56012099006)(11063799006)(5023799004)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Tg+0GleLrPQj7viAsAzxreh3i42PHZM5Pi7clUvPBdfiJXZvtfpDyrcFJFh8kY8C263f6gql8/ye1UvMkJkhUzPvk+p00OMTLTsEvcbTabRXEdLujGrWvS1tFTiI5qNw+KqBYG13dgvP4uY1wyHmvjU0KodO/CZ8a6cOwvSbYNbkH73fecp6ZcoosH8YaIloC2pJ6Z7Z+hiZJglXmRqKDZShKwrWB/40mj5+s5qDGz77YJ9fGvtkHMef+q6n7chDxRoYI+ULHDNUnLooL6kq9dQZgXML5EQ8JdWIjamnFEnHpZJ3uC9H2UcYCbf/UnP6YHw9IupYL1tx29RQSUvvOFgAB4I5awgN0JuMyNmh0XV5fO7S46duJmr93CBBznKuenbfmGJs+z6VrRGPXfuQkentpVyzQLn7M99M8UkQt5StbtmXumoCAxGNcixxrmWF
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:34:08.3946 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c18c3baf-e7b8-425d-78d4-08df61ba34b2
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099CC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7404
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On IPv4-only builds, ip4_addr_set() treats a NULL source as zero. On
> dual-stack IPv4/IPv6 builds, ip_addr_set() evaluates IP_GET_TYPE(src)
> without a NULL check, so a failed lookup (such as NXDOMAIN) where lwIP
> invokes dns_cb() with a NULL ipaddr triggers a NULL-pointer dereference
> (at offset 0x14 on arm64).
>
> Copy the address only when ipaddr is non-NULL, and zero result->addr
> otherwise.
>
> Fixes: 8d89b16ea4ba ("net: lwip: Use ipaddr helpers")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> Cc: Jonas Karlman <jonas@kwiboo.se>
> Cc: James Hilliard <james.hilliard1@gmail.com>
> ---
>  net/lwip/dns.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Applied to u-boot-net branch for-next [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/1] net: lwip: dns: guard dns_cb() against NULL ipaddr
      commit: 21b5d06e2bc8a320a5ecf1bba7b75e9310db7802

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
