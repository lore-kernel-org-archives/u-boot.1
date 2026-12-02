Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D09606A333
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 08:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eY7AXGI9;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=DGGKi5Ik;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=DGGKi5Ik
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1D7E408F9;
	Wed,  2 Dec 2026 08:12:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KNXbbbMryQKZ; Wed,  2 Dec 2026 08:12:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B4075408E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796199152;
	b=j9IOCanR2QOkQLKti5EeutnLsmJfJRHyS4W8yi/tPXzXoVFbKZbcWyWByT6oh7617csj
	 J1zoyngaqIr+YfZiKmzxmD2VML8/jVvaphcd6sdr2MfKeP1N0vxJ8qfH/rNxdo6GUoZua
	 7esZzp5Kvu8GFzx0N7Uy43LvWDfzJanpWb1m1+dT9srScPKEDfVWET5FcaMW64Lw6LzCK
	 g68hdkzARzbg3RHoq6utUT2xSsds5YqiRtoOG3CxdYDE9aDnFQz/1k0SS33jMhAvEAslk
	 2wnqC3JqvtEWcqt5lbJL5OTsQwpwPdMBs9ju1TY+MdVmc7Wz8ePZtqUiUwdvxTV8Svw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796199152;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=hi6hTlcTT+JjQrHrqEZWH9vpltWrIVPhOfEZOBgNyJs=;
	b=GLvY3amF2jllxoxG8kISkIrSDHsG2DFwwG3UrWV2LdrV2pzG5qbJLSUH1+FjgFlCjXNG
	 usYpEYGMq3d3EDDkVLqH8nrpVBSzIWmrcPfPDjtVPfR1kGfwAhXIfik01Qb6q7Rvd9/Ne
	 QszNySqDi/s75X5/C0aGLQ7H176DfGtSpeYvGiVnQIA0xEga4n4idfK0y3RphgadZTHbV
	 LXfpLwnwMfBK46HGE0fXXVGIwCOR+V5689dnsIYnzqvqVMhx1TptqQ6bBqk7SB932mqH/
	 zAGzlPOPc+u04gI5ZQciFswHablfPHC23GAT2hQOIcotAu+8XIwirMkChgZMkUyScmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=DGGKi5Ik;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=DGGKi5Ik;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796199152;
	bh=hi6hTlcTT+JjQrHrqEZWH9vpltWrIVPhOfEZOBgNyJs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eY7AXGI9UsA5o6h5dNWz3CU9MRB0n1ySLPyXchww0g2AUQlVPZ8qMcyvABn5N/xw6
	 E2IgaQe6pDhUB/GqlFUZSJIC1YTHlBNICuUtEaSQfvIk/tYdw5THdc/W9A6kpIJL7m
	 0KnNYAcz/ajHa8/+bTNqyplc55PJqCmJEC3M2lw149LiR8FZA65QMELahR/nQz/e9G
	 Agqj/UTAWnv5DWHXBrrPEwx0m1D2nXBdPgOX1P9jVJmIlPyKbLRY4ANEPUqNuhzH65
	 Co0S9sZ8pKwfnWgzk8kOp/6M1KT//hSwMRhl1wZCNXasZpX1sieH5Ip7UYo6hlzNKy
	 NvPee02o0MvHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4075408E3;
	Wed,  2 Dec 2026 08:12:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 97A112BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:12:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D4E0408E0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:12:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EWfHgcWa6EpQ for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 08:12:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BA7BB408E3
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=DGGKi5Ik; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=DGGKi5Ik
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BA7BB408E3
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 08:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hi6hTlcTT+JjQrHrqEZWH9vpltWrIVPhOfEZOBgNyJs=;
 b=DGGKi5IkQVmvPcu+5G64jNOlVnyvJW6xStSsYoSclzHVFeon3HqxsC17dxqn929XuyMmW/ougaPXBXmEOWYsuftzAmWtdGAlL4Al3STTCoSlP3mHw3TXOwf61aHzNhKLyH7p7xK3gZwT+ZRfz8QJ7Rue7Coa8AtRVA5BvFvrPgk=
Received: from GVZP280CA0090.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:275::12)
 by PAWPR08MB11487.eurprd08.prod.outlook.com (2603:10a6:102:509::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:12:20 +0000
Received: from WA1PEPF00009B37.eurprd05.prod.outlook.com
 (2603:10a6:150:275:cafe::14) by GVZP280CA0090.outlook.office365.com
 (2603:10a6:150:275::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:12:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 WA1PEPF00009B37.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 08:12:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hi6hTlcTT+JjQrHrqEZWH9vpltWrIVPhOfEZOBgNyJs=;
 b=DGGKi5IkQVmvPcu+5G64jNOlVnyvJW6xStSsYoSclzHVFeon3HqxsC17dxqn929XuyMmW/ougaPXBXmEOWYsuftzAmWtdGAlL4Al3STTCoSlP3mHw3TXOwf61aHzNhKLyH7p7xK3gZwT+ZRfz8QJ7Rue7Coa8AtRVA5BvFvrPgk=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by DU0PR08MB7689.eurprd08.prod.outlook.com
 (2603:10a6:10:3a7::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:11:45 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:11:45 +0000
Message-ID: <c7160824-8ac9-49f8-adcb-8b7085ed251f@arm.com>
Date: Wed, 2 Dec 2026 09:11:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: Please pull net-next-20261201
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
References: <85939ff4-15f1-42c1-9ecf-b7f861c99d3d@arm.com>
 <20261201191334.GW3176972@bill-the-cat>
Content-Language: en-US
From: Jerome Forissier <jerome.forissier@arm.com>
In-Reply-To: <20261201191334.GW3176972@bill-the-cat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0078.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2bd::7) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|DU0PR08MB7689:EE_|WA1PEPF00009B37:EE_|PAWPR08MB11487:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d91df1d-5381-4446-702b-08df504bfc91
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info-Original: 0Lva8k2eAnjTZYUjMHjzOvHw6kJBn5b09DAhJHrkV1W8hA+12BevIaDPK45M7QX/gtxhT5fBTpiqDEkbeegSIWWsGHcriS7I7NSj7CJSJqxDT9R3a0eILxHYKJz9iYVMySsOzKYzYvRleiKgxjrB83ku9kAy5cp620fuZZfcO+QGwOWeN+tR/TjSFLFMhHZFwYEmg5BPvD852MGMO/N3FUN53qGuyJH+GwSytM22kd7uZG+JbhQgSlz5pwVxgCcTg6JaaguCxDtBsDW8OvlZW3oE5RAnGECyNFGV5oriunVX9uYdrTKP60tlvoF1SkcMMCS4+HqP7JMCZLho4Zlr8gdLA/jqKxFgh4X1pbA9Mb8MdQ87KY0vJt0u35kFeXxelIyFcYDHUwLU+MByYWe0wMGEqZQ4f2yk5EFSRXj3CSmUPfmYs+b9hoMxO5+hjgTkF3aiXikXc1dKeMCeOgZGbo2vc1WE1aNSqcZPt7TxDDVHXivXJB3sy7iB4ZmRhVkx6da/8dOvBChsGpojKtpG98tMGMmj8/cljRzBhj5ntXd5gPuSMmBnpmq50osuX9TmKHsvSP8gt7G252pzDnC/IMMEkMvisnJLYip+ZJErliIF06h/ne0aoboI31L6ZX2F
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:AM0PR08MB11733.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: UU4a5t/LFYX5kDDcKK0E7Xf7HtknDARPIOgNWEYVebjsPcf35uomYsSOCgptohOenQOPqCXFm8hF1Sdv3YGTVe6cfa6BIrRQxPp0JmZuKqss0vZPM8D9q1L6XUMB7/NEjTLqjNB49v6m5LH/yemtGS5deBf5euRf9Yd3EwGd7KiS8WEMEBqX241q5EudpWTrna4kTBhLypmjtmallOfIwW0V6VUfdjGpoPVUm+bstEmXP8ZOTtdw+vj5uxsrkdSuQ7ZxaLTFwGzPhGdCl30YBuo/FWESVrQ5hGmUPoyo+TpQpe96RxegCI7QDuF0YuW/r5mKoyRLjg94wexYqpwraQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB7689
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: WA1PEPF00009B37.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 06ce55ca-669e-4f66-26bd-08df504be7f9
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|14060799003|82310400026|35042699022|376014|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: gjzs+vrKWkdkM0aQgpgcDj7JNbqy/OL2yf2a1yBbT1XAHKvnuSMUEnVDpat39pYrTcUBZ6u+9yJikhchbRlkVcKzRSZpwOJK771lyD7+7aZkfIkgdmNnRAYxhmkqDDLXJPfnqIP50nlxSDBhCUjv+6WqhO0E56EbcpDeNd1d/BUEVksn3EDK/3lVXzv1ESIxP50JR1jSbnWJg0C03UT7x1XuDPnrOP+p6L1tCcmCn8ixG5g18B+YI4KaBL0PSRhNf3ce3fVDnmdBvlFni4Z8ZfCfasU30dVH6rXIo6HEHvVJrjBj39lRZxI9ZiXtKg/SuVLATzvjbyUf4CHdkkZapo3xyvmCnQ3rLRCRSreNYiIKr/iZYytmzkUiZF6eUTblxBHp2giA/E3X9SZiguugo9iskVq7OwD+p1fftyMt31aYdX9wIIL2sU6QhAGb/KS+0TyG/GIgljJYRdScmDTHDMkM6Xw0WEz+5fDXUPzIf79s8nF6OdFztnMtsX6IBKfjac/BNoDUfrkeryzWz3GaM6kabQ5aLv+NYXu6NEnIoAZvRZqBsd+ADgZcc0hhB5R+u8BqTFv+/Lt9RilFHKDxnpTkuuUmOnsXlOfM1RIh3syLchi2AJ9ZLZP1nKpFOXaykrQYWtI3U/30wNI/cANm01tcaN+ldgJmehsj/TJTtvw=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(82310400026)(35042699022)(376014)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xJ+nzxO/8bag/ONrjpiYWAJAirqsiIvGo6oGTRuvJppRrCHdwVUlXB3lc7HVEZa86iUWNKXbvxPeKLKkX6pvnjKNp63uD6l2xZjyK2W1Jqba+e8Aco8DWj0EKRezheN2KjNp5s8MoDUuGODsyxn9cMKJcPTZSC5YEwrfu06i99LbWfc5lAwqOJcEGdvneMnTS7XbhAptPeXZ87eNUV6IZUdFzqR+pz3yMZ2Y19DuYyqmfxAHEpvxktidj6BoWxOByq9edrjUUk249QOXcmDFl6KMjrMcZTixHChkrq1t/dYcOH9dDQPRXgI3A31uV1jgSpj+CfMQLRsLLQXUGMcYgk2lV+dXQEgzxaksjzIWr3feM8CCbkWakCCZf/2pjmVH3/UP9nS5f5gA0mlxAQWiRiDamDzR8vF3CIE6NYcHpnpgWysDluCDgZMg+5whkns1
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:12:19.8842 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d91df1d-5381-4446-702b-08df504bfc91
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF00009B37.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB11487
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 20:13, Tom Rini wrote:
> On Tue, Dec 01, 2026 at 04:30:10PM +0100, Jerome Forissier wrote:
>> Hi Tom,
>>
>> The following changes since commit 8e939402ab242b02e50cea8b98c51cb4c51546fc:
>>
>>   Merge tag 'u-boot-imx-next-20261125' of https://git.u-boot-project.org/u-boot/custodians/u-boot-imx into next (2026-11-25 14:52:00 -0600)
>>
>> are available in the Git repository at:
>>
>>   https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-next-20261201
> 
> The tag is currently missing.
> 

Sorry about that. Pushed now.

Thanks,
-- 
Jerome
