Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68880606A332
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j3HzY9uO;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=D6uMJweD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 432CA60688;
	Mon, 21 Dec 2026 02:41:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id snTTZ6C5lY0p; Mon, 21 Dec 2026 02:41:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 06C486069F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797820905;
	b=LboOg9myEy68bZnO1xJ+C+yBvwYzBOVq82L3NEuZAu6/WooFG6tuw+eCEC8h0QAj9tWz
	 qCZ6HyiOMjww6FuLsOg3axs2vG9BNh328L3/OxrJLRIpXygdFCjvki8ksOK7dHVslUe7t
	 x4MH/PrMFu/p+PWEWlOvH6acTel66qEU1f4anVPZ6ofka4xg2YV4QvqdQJp6JfAyMbBCE
	 NMnFJ7I3bi5M7TnX0zLRn0PFGTlpVu84PrpPUKdwIfSm0hZ0OnYgOGomsuEol8hshoKHw
	 Q2Oy1MLhv7aeT6ABewGtIo2pXOVCIcSvQRywsvN1sGA42HfW9XQhkC3OQK3X6wY07Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797820905;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=68F/jdvCxNMFicyPsLGVqSNyp1Iwp7Qo1NhDYO0aGkU=;
	b=sgxwpgUITBXj/k8EOjvVJMlFwFwLOrUVk0EcpZkYEks3MkoZEZi3AocyC1ckSU+W9aEB
	 Sa9L0M/Ul/Gor0NjW7HhmpwmfeF/acI3eD5yhpnwYW8GyF2p8GV6yBrGQXWMMK1wrPSZB
	 ge0drUHvQURku55HChYtW7bQQIe/s+SJoVh3onZjB7huv0fy6/B7kiqtqoAnpYRVaFhvo
	 iownli3z+ZifstWI+1QH683SUmP+VH8rzAZEGbT26zEbhGKdfaUSVrDRO55yw6o58UuaJ
	 ix39OKmOCxHi8njFk/qlnLhE4y/5eBP13SM0nKZveVF3IKjnRL9eB4LugCkqNelKRsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797820905;
	bh=68F/jdvCxNMFicyPsLGVqSNyp1Iwp7Qo1NhDYO0aGkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j3HzY9uOPxqA1tIjUIB3EG2FURhup3m3KU2SohyVoqyostuKN5WqCthsEa2WaawGz
	 WO4M30OIoQslV+o9sLpU4barbgezmlbjxVPA5P5ZboXzGQF9dlLlU58ejltdVzv8x8
	 3BcWWjO+PCwvfymBCVgnSVbUzRBO6GZJujWnRgpFOADVk8lNHmSUYBsv1Q3G8A2ihz
	 rcPxXFxwFWv6mCcK6xqdU+peWJvTj1oUUxTIR+2b7dDBxLV8XaOZuQ4b+RLLfaA4rn
	 HzRf9XiivkPDy3TdSVsTjxCkjrCdRt1WqDlpelwwd8EtrS1OsYVpEJT7sSsIQS000J
	 oNOogXQZ3A6MQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 06C486069F;
	Mon, 21 Dec 2026 02:41:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AC304330
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 90FC040074
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cj7u1CZysLAY for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:41:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 738744006F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=D6uMJweD
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 738744006F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=68F/jdvCxNMFicyPsLGVqSNyp1Iwp7Qo1NhDYO0aGkU=;
 b=D6uMJweDnDqw3ZPjXNmqy5ym1IrZlZSXYagFZOoTZV6ey3NGPLqrWObtUKJFnCzE8FjMwgJlG3ypv69Ugq2mPas95ADhX/KvjpuyIv8KbbukI4a4BdL6ZqwfiHrDqPJMKxlfpIe6uyG/l449fPmpyThKF6c+TH6jdVZhkQyriZuHu0vTdDaMtJVh5SE88a1ucHzEd3PztmfP+cilDc3a+0L79YfbQ8gOf9u6IqE09PO7Wmj4zFyshdNUFDoH9qVB4B0+nJqabmL8Gj3FftMpDvPSpgmvSe5mVLUrMm3xzaktN0Sovv6s3BtHDoijEYbAfzV1h7d8x9+eFWDJFqo3Dw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AS2PR08MB9762.eurprd08.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 02:41:30 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 02:41:30 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org, Harald Leschner <picohari@googlemail.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 7/7] cmd: add support of LWIP based web-console
Date: Mon, 21 Dec 2026 05:40:53 +0300
Message-ID: <20261221024114.1233525-8-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM8P251CA0024.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:21b::29) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AS2PR08MB9762:EE_
X-MS-PublicTrafficType: Email
client-request-id: b256279d-2882-4ddd-abe4-a37567f520ac
request-id: c745cfae-df06-4f78-d194-08df5f0beac5
X-MS-Office365-Filtering-Correlation-Id: c745cfae-df06-4f78-d194-08df5f0beac5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|52116014|376014|10067099003|3023799007|6133799003|261028144727099003|261009223027099003|261021135927099003|261021130227099003|261021123027099003|261021133027099003|261021121427099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|11063799006|56012099006|38350700014|10063799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: oWwsjfY5rf8kB8MmwEVIY76yrwMe/YeCqZ+ivDChg7mSLQ68A4jKhfpH1cZC6Pnb7/nWIBYiWk7bx4bSNEbNaJLK5ESS9r6dH6HSqe5VV7bbc801KaGdB7S+l1MgUcoX+beIUnMbuEDbRfNbo4DsP96nAtZFo0TkJ9CV2YdVbu485v2L11V7rpBqNGhQE/QUbYa13d7SuxKsB+PeqBEoJacSoIJw3AwoMxr+rqiobP4Ma47/ODKoUSn9LIcvByq4OQUUVZbi6ND3ZP2ln7uvpKi2L+6ZJAuQZFbwQwHDBMZp+WsNgpyzXxpxFjvt5SI4aA8CnIFtI2h5ziRoZADUH0+itZhZ7WEy7afAhYQVd3TIWeLxX5ad/YUm46On9+JfzG8sw707p05oIWTZbb4gJ7MG42mgcSIKeVeagwiTyUyrk3LUvCgeM7C40+7k6R1LG3N6ePscqvsbIVzz+bitTzsIlFuQeLlZOXo0RAiyV/FEKTLGlJcpN/3nZURBm0uWhBm/Aj4jI/ol6rhsAxQmQxBEH1GognTbSmr0s0NRf2pPSQywDtxnBLHYu8hBbYO6ZHHB64Nd251PNPwqyA3OPuXkV/4xy9V3VhRSjgSvJLvM77ys7hOFWi84939ZP+6cOxy+4hve7Jsn0h8Q1zKZ3cKHNM5/GwML010ZlDPX7jITI447FHXh1Xgu/admi/wi0vgoOOTdE6oQ2UuBwNB6Qbs6FARdR2JoAzb04N5e/r0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(10067099003)(3023799007)(6133799003)(261028144727099003)(261009223027099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021133027099003)(261021121427099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(11063799006)(56012099006)(38350700014)(10063799003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cE13VVNER3JmcG9qMHY2UUxTMHZmbHdzRVBrSi9yTWs3eDFyYkE5Qno1SnJj?=
 =?utf-8?B?eGFBZk1Qc1Qzc3ZFTWZ2RnM2WXJaRVB4ODRNbnZxelBhOXl6aDZ0S25TK0l3?=
 =?utf-8?B?L000L3d0V2Z4OXhsQUo2cjJRUUFBbjZwRzNPOC9HQ3QxREp2dDZia2xBQzMr?=
 =?utf-8?B?cWU3bTl3QXAvcW51cUhmS2NxS1I2NjJoVDdqYzJFb3BGdUJmUjN4OVArSVh4?=
 =?utf-8?B?UHlRcms5eTFJc0pWY2NYcnA5WGhpM1ZKekxWUHFqNmRQUnZ4T1BxNk5LQ01k?=
 =?utf-8?B?TEVTamFIMDI1QXBaR1VHc0tSd1Y0U3MyUHJCL3ZsVUtyOUxsOUdHSS92NjdD?=
 =?utf-8?B?eGNCTDE5WklPREkzTDRNOG1jZTlhc1NITFc5cnI3SDd1MWNGVWh0V3JaWEha?=
 =?utf-8?B?K2MrVng4UGdCeSszUXk4SGltUStPZ0hQbklIczRBTk1IOVhjdS9PMVUyNFF1?=
 =?utf-8?B?TEljWkNNTHc3dDZWazh5cmsrZ2pHWnhDOGNNbWVWbC9QMHlNR3I0QzJpUXlV?=
 =?utf-8?B?RVZSZENVT0pYbmhaSlZWYUx2ZGMxQW1EY0ZQOG9EU3J2djZUQWptS2IxWWVD?=
 =?utf-8?B?TW0rVml0VVI0ZlBSQkxDWTY0UEwyM0VpaDcwaFBvUG16V2FrOHJqcGx6anF5?=
 =?utf-8?B?cEpMV1ZKcktNZ0dNbW1VS09VUCtGVXhqU0VmMkFYak81ZlVuNDN2RS96S1lC?=
 =?utf-8?B?SUUvcnFsZzZnV2F6TGZGajlCbmdSUElCZm02Y0ZUUlcxd3pGUHZpVDlleWFT?=
 =?utf-8?B?UTRNT05RZXBvQWM5TDhiSnViNmx2YndYZUZJVzFpK043ZG5rNVgxbG92UW0v?=
 =?utf-8?B?VndrcXU3NWRTcG0yb0tWcU0yaElYd3lpMEVNVS9IVVpwbnhxS3cvNXNOZTRu?=
 =?utf-8?B?RU9KYTZqTXBFRTBTR3QvQ1BobUdmM1U4SmRDWmlUT1pQTldKeXdzN2t2RTh5?=
 =?utf-8?B?MGtoZEM3RlFqNS94RjVjVGFVVGRSZWNpRlJxQVlreVRLRVpvQ1RNZnFzZWpQ?=
 =?utf-8?B?Mkt4UlFLT0E4d0Zjc09tM21EWUxmUUh3SnVvdUVuL0dudFdDOExZL2lFcWFw?=
 =?utf-8?B?QnZpRmg1VWtqbTY5MnVUZlBDRDY0alpsUUlnYTJYWkN5QytJdURaNnR3cjZo?=
 =?utf-8?B?SmdYRVh2VVp1TjdBdG9ldjc4U1hZdzBxRU55VTgzZVo3bXRZTVZNUytqR3Z4?=
 =?utf-8?B?UmR0aHZlbGdVUXNNNjlFRVE0czVUNUQvbkZjenpSQVlKaG1pdExpSFlLUVNl?=
 =?utf-8?B?aUdFMkdNS0ppRmxkN21JMklPTHNhTDlHWUQwazNNVzZvNVVHR3hHTDRSNlda?=
 =?utf-8?B?cnM2V25KMzh2L1pFMWNSdEdHMjhMYzlIb2kwQVd2bDdtL1lmdUxpbkZHbllH?=
 =?utf-8?B?dHFRRUVJYVpuL21QT0NWRWRlMzRLOFJZVFlqZkhxK2Q2QUFjelRPT21hQ1NF?=
 =?utf-8?B?TUt3VDBlRGdkcjBGM3NWQ24yUVhoT1ExNVZ1dWQreFE4ZTFBUERZanAxSGNy?=
 =?utf-8?B?dXp1eXhTUUZHbGJRR3Z2N3kwZHVZVmdlT1hRb3l0cGJHakhkeXVvV1pvcS9M?=
 =?utf-8?B?Z2E1c0gvVUlOQTVqemgwSjk1djdFdkx5K2pwTkxsa2VQNFJmZlVsMjQ3S2Ft?=
 =?utf-8?B?NUFKMWNsR2FwTnhEZFFyQ1JIQUpRVGhuaUtqZFhtMktpd0FMOFAzaVlpUWZ1?=
 =?utf-8?B?UnU4RXlJM3p2WGVsTVlPSkwxeU0xc1dwZWxNWVQ5UVoxcGNwdkM0YUVIdG1J?=
 =?utf-8?B?cnNDdnlkWHQwaVRFK3NxcXRqeG1hV0NNR1BTUW9wSXZYcU9qVVJqOWVPTHE0?=
 =?utf-8?B?YkpFSHNlUE00U012KzRBRVNhRDJ5c2RVSmJ5a1Zpd0FrcVMvSUlPZmFSMmZK?=
 =?utf-8?B?RDhJdEJPdjdEWWEyUE5QRHh3cXZYM1lrZmptekJlYzZWUzZEeWZsajdUMlhG?=
 =?utf-8?B?eDI4dFYvWGJCNXFqZXpUNUVIMnQvSDVXNHd2eUpDai83aVF0Y2UxQ2E0QjB6?=
 =?utf-8?B?eW1CaVVSQjhuWUJadXhUaTN3SVJteWdIRkM3L2VEbGlMdk42RkpaczR4SWs4?=
 =?utf-8?B?N2g1RC9iVTBrVGxXMSt0ME1IL2tjNDJ2cTdFZWJMQUtMcndsU0hSeUpjUjdW?=
 =?utf-8?B?UnU1UDRxU2RFdnVxRHA1QnN2Zk02bU5ZRTMzTTV1UFZncEdpTFZnUzZDQkY0?=
 =?utf-8?B?NkpOMHR2RUZNalNDZ3pyNlpwd0ZGSWJ4ZDEvS3VtN1UwWkwremFTOXBSRyt0?=
 =?utf-8?B?MFJFSHh0T2lNSDZrQTMyc20xekdWQm9WWFRBMkI2dktXUFBRRmQ3SVJLMHRF?=
 =?utf-8?B?bGJKVlJaTGFGS0pQUkl1OE01ZTZ2MmRET1VFY2JxWkYvVmVyZzFaOUc2WFQv?=
 =?utf-8?Q?ave41dkpZ5EgwQVQ=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: c745cfae-df06-4f78-d194-08df5f0beac5
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:41:29.9954 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qDKWq+TjOI/IU2U1ososJI3jQ6n77V5HOPvVtikJf1lBdpLmD8uWJLojl80CyOYoBOFhjtYwVeYiFnjV2kPnEUh1HakZzDsxk15pFgly+v8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9762
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,CONTENT_AFTER_HTML,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support of running in background HTTPD server with WebSocket
based web-console. Web-console allows:
 * run commands and see commands output
 * upload files without installing tftp-server or other tools

The web-console reads data from stdout and put data to stdin,
so if somebody types something in serial console --- you'll see
an output and vice verse.

This is mostly a toy, so comments and ideas are wellcomed.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 cmd/Kconfig                               |  17 +
 cmd/lwip/Makefile                         |  21 +
 cmd/lwip/web-console-fs/400.html          |  28 +
 cmd/lwip/web-console-fs/404.html          |  28 +
 cmd/lwip/web-console-fs/index.html        |  17 +
 cmd/lwip/web-console-fs/upload_fail.html  |  28 +
 cmd/lwip/web-console-fs/upload_ok.html    |  28 +
 cmd/lwip/web-console-fs/web_console.shtml | 205 +++++++
 cmd/lwip/web_console.c                    | 652 ++++++++++++++++++++++
 common/autoboot.c                         |   7 +
 common/console.c                          |  21 +
 common/cyclic.c                           |   3 +
 include/u-boot/schedule.h                 |   7 +
 13 files changed, 1062 insertions(+)
 create mode 100644 cmd/lwip/web-console-fs/400.html
 create mode 100644 cmd/lwip/web-console-fs/404.html
 create mode 100644 cmd/lwip/web-console-fs/index.html
 create mode 100644 cmd/lwip/web-console-fs/upload_fail.html
 create mode 100644 cmd/lwip/web-console-fs/upload_ok.html
 create mode 100644 cmd/lwip/web-console-fs/web_console.shtml
 create mode 100644 cmd/lwip/web_console.c

diff --git a/cmd/Kconfig b/cmd/Kconfig
index c64ca1807ef..6d1c18751d0 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -2382,6 +2382,23 @@ config CMD_PXE
 	help
 	  Boot image via network using PXE protocol
 
+if NET_LWIP
+
+config WEB_CONSOLE
+	bool "WebConsole with file uploading"
+	default n
+	select PROT_TCP_LWIP
+	select LWIP_HTTPD
+	select LWIP_HTTPD_SUPPORT_EXTSTATUS
+	select LWIP_HTTPD_SUPPORT_POST
+	select LWIP_HTTPD_SSI
+	select LWIP_HTTPD_DYNAMIC_HEADERS
+	select LWIP_HTTPD_SUPPORT_WEBSOCKET
+	help
+	  Enable HTTPD server with web-console and file uploading
+
+endif
+
 endif  # if CMD_NET
 
 endif # NET
diff --git a/cmd/lwip/Makefile b/cmd/lwip/Makefile
index 1050ee4742b..e071e310e09 100644
--- a/cmd/lwip/Makefile
+++ b/cmd/lwip/Makefile
@@ -8,3 +8,24 @@ obj-$(CONFIG_CMD_TFTPBOOT) += tftp.o
 obj-$(CONFIG_CMD_TFTPPUT) += tftpput.o
 obj-$(CONFIG_CMD_TFTPSRV) += tftpsrv.o
 obj-$(CONFIG_CMD_WGET) += wget.o
+
+ifneq ($(CONFIG_WEB_CONSOLE),)
+STATIC_SUBST := 's/^\(unsigned char \)/static \1/'
+SIZE_REMOVE_SUBST := 's/^unsigned int .*//'
+
+web_console_generated:
+	rm -rf $(src)/web-console-generated
+	mkdir -p $(src)/web-console-generated
+	cd $(src)/web-console-fs && find . -type f | while read fname; do \
+		name="$${fname##*/}" && \
+		name="$${name%%.*}"  && \
+		set -o pipefail && xxd -i "$${fname##./}" | \
+			sed $(STATIC_SUBST) | \
+			sed $(SIZE_REMOVE_SUBST) > ../web-console-generated/$${name}.h; \
+	done
+
+.PHONY: web_console_generated
+
+obj-y += web_console.o
+$(obj)/web_console.o: web_console_generated
+endif
diff --git a/cmd/lwip/web-console-fs/400.html b/cmd/lwip/web-console-fs/400.html
new file mode 100644
index 00000000000..ffde038d284
--- /dev/null
+++ b/cmd/lwip/web-console-fs/400.html
@@ -0,0 +1,28 @@
+<!DOCTYPE html>
+<html lang="en">
+<head>
+	<meta charset="UTF-8">
+	<title>400 - Bad Request</title>
+	<style>
+		body {
+			font-family: monospace;
+			margin: 20px;
+			background-color: #1e1e1e;
+			color: #d4d4d4;
+		}
+		.controls {
+			display: flex;
+			gap: 8px;
+		}
+	</style>
+</head>
+<body>
+	<h2>400 - Bad Request</h2>
+	<p>
+		Your browser sent a request that this server could not understand.
+	</p>
+	<div class="top-bar">
+		<button id="backBtn" onclick="location.href='web_console.shtml'">← Back</button>
+	</div>
+</body>
+</html>
diff --git a/cmd/lwip/web-console-fs/404.html b/cmd/lwip/web-console-fs/404.html
new file mode 100644
index 00000000000..b0a5c75a456
--- /dev/null
+++ b/cmd/lwip/web-console-fs/404.html
@@ -0,0 +1,28 @@
+<!DOCTYPE html>
+<html lang="en">
+<head>
+	<meta charset="UTF-8">
+	<title>404 - Page not found</title>
+	<style>
+		body {
+			font-family: monospace;
+			margin: 20px;
+			background-color: #1e1e1e;
+			color: #d4d4d4;
+		}
+		.controls {
+			display: flex;
+			gap: 8px;
+		}
+	</style>
+</head>
+<body>
+	<h2>404 - Page not found</h2>
+	<p>
+		The requested URL was not found on this server.
+	</p>
+	<div class="top-bar">
+		<button id="backBtn" onclick="location.href='web_console.shtml'">← Back</button>
+	</div>
+</body>
+</html>
diff --git a/cmd/lwip/web-console-fs/index.html b/cmd/lwip/web-console-fs/index.html
new file mode 100644
index 00000000000..ae77bef8299
--- /dev/null
+++ b/cmd/lwip/web-console-fs/index.html
@@ -0,0 +1,17 @@
+<!DOCTYPE html>
+<html lang="en">
+<head>
+	<meta charset="UTF-8">
+	<meta http-equiv="refresh" content="0; url=web_console.shtml">
+	<title>Redirecting to WebConsole...</title>
+	<script>
+		window.location.replace("web_console.shtml");
+	</script>
+</head>
+<body>
+	<p>
+		Click <a href="web_console.shtml">here</a> if automatic
+		redirection to WebConsole does not work.
+	</p>
+</body>
+</html>
diff --git a/cmd/lwip/web-console-fs/upload_fail.html b/cmd/lwip/web-console-fs/upload_fail.html
new file mode 100644
index 00000000000..25851fd2fdd
--- /dev/null
+++ b/cmd/lwip/web-console-fs/upload_fail.html
@@ -0,0 +1,28 @@
+<!DOCTYPE html>
+<html lang="en">
+<head>
+	<meta charset="UTF-8">
+	<title>Upload Fail</title>
+	<style>
+		body {
+			font-family: monospace;
+			margin: 20px;
+			background-color: #1e1e1e;
+			color: #d4d4d4;
+		}
+		.controls {
+			display: flex;
+			gap: 8px;
+		}
+	</style>
+</head>
+<body>
+	<h1>Upload Fail</h1>
+	<p>
+		Your upload has failed.
+	</p>
+	<div class="top-bar">
+		<button id="backBtn" onclick="location.href='web_console.shtml'">← Back</button>
+	</div>
+</body>
+</html>
diff --git a/cmd/lwip/web-console-fs/upload_ok.html b/cmd/lwip/web-console-fs/upload_ok.html
new file mode 100644
index 00000000000..606751ec5f5
--- /dev/null
+++ b/cmd/lwip/web-console-fs/upload_ok.html
@@ -0,0 +1,28 @@
+<!DOCTYPE html>
+<html lang="en">
+<head>
+	<meta charset="UTF-8">
+	<title>Upload OK</title>
+	<style>
+		body {
+			font-family: monospace;
+			margin: 20px;
+			background-color: #1e1e1e;
+			color: #d4d4d4;
+		}
+		.controls {
+			display: flex;
+			gap: 8px;
+		}
+	</style>
+</head>
+<body>
+	<h1>Upload OK</h1>
+	<p>
+		Your upload finished successfully.
+	</p>
+	<div class="top-bar">
+		<button id="backBtn" onclick="location.href='web_console.shtml'">← Back</button>
+	</div>
+</body>
+</html>
diff --git a/cmd/lwip/web-console-fs/web_console.shtml b/cmd/lwip/web-console-fs/web_console.shtml
new file mode 100644
index 00000000000..a0226848bce
--- /dev/null
+++ b/cmd/lwip/web-console-fs/web_console.shtml
@@ -0,0 +1,205 @@
+<!DOCTYPE html>
+<html lang="en">
+<head>
+	<meta charset="UTF-8">
+	<title>WebConsole</title>
+	<style>
+		body {
+			font-family: monospace;
+			margin: 20px;
+			background-color: #1e1e1e;
+			color: #d4d4d4;
+		}
+		#output {
+			font-family: monospace;
+			font-size: 14px;
+			background-color: #000000;
+			color: #00ff00;
+			border: 1px solid #555;
+			padding: 8px;
+			resize: none;
+			display: block;
+			margin-bottom: 10px;
+			white-space: pre;
+			overflow-x: auto;
+		}
+		.controls {
+			display: flex;
+			gap: 8px;
+		}
+		#input {
+			font-family: monospace;
+			font-size: 14px;
+			padding: 6px;
+			width: 600px;
+			background-color: #2d2d2d;
+			color: #ffffff;
+			border: 1px solid #555;
+		}
+		#sendBtn {
+			font-family: monospace;
+			font-size: 14px;
+			padding: 6px 16px;
+			cursor: pointer;
+			background-color: #007acc;
+			color: #ffffff;
+			border: none;
+		}
+		#sendBtn:hover {
+			background-color: #005f9e;
+		}
+	</style>
+</head>
+<body>
+	<p>
+		Running: <!--#ubootver-->
+	</p>
+	<p>
+		IP address: <!--#ipaddr-->
+	</p>
+	<textarea id="output" cols="100" rows="30" readonly></textarea>
+	<div class="controls">
+		<input type="text" id="input" placeholder="Введите команду..." autocomplete="off">
+		<button id="sendBtn">Отправить</button>
+	</div>
+	<br>
+	<form method="post" enctype="multipart/form-data">
+		<fieldset style="width: 100ch; box-sizing: border-box;">
+			<legend>Upload File</legend>
+			<input type="file" name="file">
+			<input type="submit" value="Upload">
+		</fieldset>
+	</form>
+	<script>
+		// const WS_URL = 'ws://192.168.1.1:80';
+		const rawUrl = 'ws://<!--#ipaddr-->:80';
+		const WS_URL = rawUrl.replace('--#ipaddr--', '').replace('<!>', '');
+		const MAX_LINES = 500;
+		const POLL_INTERVAL_MS = 5000;
+		const RECONNECT_INTERVAL_MS = 5000;
+
+		const outputEl = document.getElementById('output');
+		const inputEl = document.getElementById('input');
+		const sendBtn = document.getElementById('sendBtn');
+
+		let socket = null;
+		let pollTimer = null;
+		let reconnectTimer = null;
+		let bufferLines = [''];
+
+		function applyLineControls(baseLine, incomingSegment) {
+			let line = baseLine;
+			for (let i = 0; i < incomingSegment.length; i++) {
+				const ch = incomingSegment[i];
+				if (ch === '\r') {
+					line = '';
+				} else if (ch === '\t') {
+					const spacesCount = 8 - (line.length % 8);
+					line += ' '.repeat(spacesCount);
+				} else if (ch === '\x08') {
+					// Backspace
+					if (line.length > 0) {
+						line = line.slice(0, -1);
+					}
+				} else {
+					line += ch;
+				}
+			}
+			return line;
+		}
+
+		function appendText(chunk) {
+			if (!chunk) return;
+
+			const incomingLines = chunk.replace(/\r\n/g, '\n').split('\n');
+
+			const lastIdx = bufferLines.length - 1;
+			bufferLines[lastIdx] = applyLineControls(bufferLines[lastIdx], incomingLines[0]);
+
+			for (let i = 1; i < incomingLines.length; i++) {
+				const newLine = applyLineControls('', incomingLines[i]);
+				bufferLines.push(newLine);
+				if (bufferLines.length > MAX_LINES) {
+					bufferLines.shift();
+				}
+			}
+
+			const isScrolledToBottom = (outputEl.scrollHeight - outputEl.clientHeight) <= (outputEl.scrollTop + 5);
+			outputEl.value = bufferLines.join('\n');
+
+			if (isScrolledToBottom) {
+				outputEl.scrollTop = outputEl.scrollHeight;
+			}
+		}
+
+		function resetPollTimer() {
+			if (pollTimer) clearTimeout(pollTimer);
+			pollTimer = setTimeout(() => {
+				if (socket && socket.readyState === WebSocket.OPEN) socket.send('');
+				resetPollTimer();
+			}, POLL_INTERVAL_MS);
+		}
+
+		function scheduleReconnect() {
+			if (reconnectTimer) return;
+			appendText(`[WebConsole: Reconnect in ${RECONNECT_INTERVAL_MS / 1000} sec...]\n`);
+			reconnectTimer = setTimeout(() => {
+				reconnectTimer = null;
+				connect();
+			}, RECONNECT_INTERVAL_MS);
+		}
+
+		function connect() {
+			appendText('[WebConsole: Connecting to ' + WS_URL + '...]\n');
+			socket = new WebSocket(WS_URL);
+
+			socket.onopen = () => {
+				appendText('[WebConsole: Connected to ' + WS_URL + ']\n');
+				resetPollTimer();
+			};
+
+			socket.onmessage = (event) => {
+				resetPollTimer();
+				if (typeof event.data === 'string') {
+					appendText(event.data);
+				} else if (event.data instanceof Blob) {
+					event.data.text().then(text => appendText(text));
+				}
+			};
+
+			socket.onclose = (event) => {
+				appendText(`\n[WebConsole: Connection closed (error code ${event.code})]\n`);
+				clearTimeout(pollTimer);
+				pollTimer = null;
+				scheduleReconnect();
+			};
+
+			socket.onerror = () => {
+				appendText('\n[WebConsole: WebSocket connection error]\n');
+			};
+		}
+
+		function sendCommand() {
+			const cmd = inputEl.value;
+			if (socket && socket.readyState === WebSocket.OPEN) {
+				socket.send(cmd + '\n');
+				inputEl.value = '';
+			} else {
+				appendText('\n[WebConsole: No active server connection]\n');
+			}
+			inputEl.focus();
+		}
+
+		sendBtn.addEventListener('click', sendCommand);
+
+		inputEl.addEventListener('keydown', (event) => {
+			if (event.key === 'Enter') {
+				event.preventDefault();
+				sendCommand();
+			}
+		});
+
+		connect();
+	</script>
+</body>
+</html>
diff --git a/cmd/lwip/web_console.c b/cmd/lwip/web_console.c
new file mode 100644
index 00000000000..f905ae13fc2
--- /dev/null
+++ b/cmd/lwip/web_console.c
@@ -0,0 +1,652 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * httpd-upgrade support driver
+ * Copyright (C) 2024 IOPSYS Software Solutions AB
+ * Author: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
+ */
+#include <command.h>
+#include <env.h>
+#include <image.h>
+#include <mapmem.h>
+#include <net.h>
+#include <console.h>
+#include <cli_hush.h>
+#include <version_string.h>
+#include <linux/delay.h>
+
+#include "lwip/opt.h"
+#include "lwip/apps/httpd.h"
+#include "lwip/apps/fs.h"
+#include "lwip/def.h"
+#include "lwip/mem.h"
+
+#define MAX_POST_SIZE		(256 * 1024 * 1024)
+#define DATA_START_MAX_OFFS	512
+
+static int tsize_num_hash;
+
+static void show_block_marker(u32 offs, u32 size)
+{
+	u64 cnt;
+
+	if (offs > size)
+		offs = size;
+
+	cnt = (u64)offs * 50 / size;
+	while (tsize_num_hash < cnt) {
+		putc('#');
+		tsize_num_hash++;
+	}
+
+	if (cnt == 50)
+		putc('\n');
+}
+
+static void *memmem(const void *start, size_t len, const void *ptn, size_t ptn_len)
+{
+	void *pos;
+
+	if (!ptn_len)
+		return (void*)start;
+
+	while (1) {
+		pos = memchr(start, ((char *)ptn)[0], len);
+		if (!pos || pos + ptn_len > start + len)
+			break;
+
+		if (!memcmp(pos, ptn, ptn_len))
+			return pos;
+
+		len -= pos - start + 1;
+		start = pos + 1;
+	}
+
+	return NULL;
+}
+
+#include "web-console-generated/400.h"
+#include "web-console-generated/404.h"
+#include "web-console-generated/index.h"
+#include "web-console-generated/upload_ok.h"
+#include "web-console-generated/upload_fail.h"
+#include "web-console-generated/web_console.h"
+
+static struct fsdata_file file_error_400_html = {
+	.next  = NULL,
+	.name  = "/400.html",
+	.data  = __400_html,
+	.len   = sizeof(__400_html),
+	.flags = 0,
+};
+
+static struct fsdata_file file_error_404_html = {
+	.next  = &file_error_400_html,
+	.name  = "/404.html",
+	.data  = __404_html,
+	.len   = sizeof(__404_html),
+	.flags = 0,
+};
+
+static struct fsdata_file file_index_html = {
+	.next  = &file_error_404_html,
+	.name  = "/index.html",
+	.data  = index_html,
+	.len   = sizeof(index_html),
+	.flags = 0,
+};
+
+static struct fsdata_file file_upload_fail_html = {
+	.next  = &file_index_html,
+	.name  = "/upload_fail.html",
+	.data  = upload_fail_html,
+	.len   = sizeof(upload_fail_html),
+	.flags = 0,
+};
+
+static struct fsdata_file file_upload_ok_html = {
+	.next  = &file_upload_fail_html,
+	.name  = "/upload_ok.html",
+	.data  = upload_ok_html,
+	.len   = sizeof(upload_ok_html),
+	.flags = 0,
+};
+
+static struct fsdata_file file_web_console_shtml = {
+	.next  = &file_upload_ok_html,
+	.name  = "/web_console.shtml",
+	.data  = web_console_shtml,
+	.len   = sizeof(web_console_shtml),
+	.flags = FS_FILE_FLAGS_SSI,
+};
+
+const struct fsdata_file * lwip_fs_root_head(void)
+{
+	return &file_web_console_shtml;
+}
+
+static ulong httpd_laddr;
+static int   httpd_ready = 0;
+static int   httpd_started = 0;
+static int   httpd_env_id = 0;
+
+static void  *post_connection = NULL;
+static size_t post_content_length;
+static size_t post_boundary_tag_len;
+static char   post_boundary_tag[128];
+
+static size_t post_rx_bytes;
+static size_t post_file_data_offs;
+static size_t post_file_data_size;
+
+static struct net_lwip_ctx lwip_httpd_ctx;
+
+const char * httpd_ssi_tags[] = {
+	"ubootver",
+	"ipaddr"
+};
+
+u16_t httpd_ssi_handler(int ssi_index, char *pcInsert, int iInsertLen)
+{
+	const char *ipaddr;
+
+	switch (ssi_index) {
+	case 0: // ubootver
+		return snprintf(pcInsert, iInsertLen, version_string);
+	case 1: // ipaddr
+		ipaddr = env_get("ipaddr");
+		if (!ipaddr)
+			ipaddr = "192.168.1.1";
+
+		return snprintf(pcInsert, iInsertLen, "%s", ipaddr);
+	default:
+		return 0;
+	}
+}
+
+static int httpd_check_section(char *ptr, char *section, size_t head_len,
+			       char *data, size_t data_len)
+{
+	const char *content_disposition_ptn = "\r\nContent-Disposition: form-data;";
+	const char *upload_form_name_ptn = " name=\"file\"";
+	const char *disposition, *pos, *line_end;
+
+	disposition = strnstr(section + post_boundary_tag_len + 2,
+			      content_disposition_ptn,
+			      data - section - post_boundary_tag_len - 2);
+	if (!disposition)
+		return -EINVAL;
+
+	pos = disposition + strlen(content_disposition_ptn);
+	line_end = strnstr(pos, "\r\n", data - pos);
+
+	if (strnstr(disposition, upload_form_name_ptn, line_end - disposition)) {
+		/* file blob section */
+		if (!strnstr(disposition, " filename=\"", line_end - disposition))
+			return -EINVAL;
+
+		post_file_data_offs = data - ptr;
+		post_file_data_size = data_len;
+		return 0;
+	}
+
+	/* unexpected section */
+	return -EINVAL;
+}
+
+static int httpd_check_multipart_form_data(char *ptr, size_t bytes,
+					   size_t expectation)
+{
+	char *pos, *section, *section_data, *next_section;
+	int last_section;
+
+	if (bytes != expectation)
+		return -EINVAL;
+
+	section = ptr;
+	last_section = 0;
+	while (!last_section) {
+		/*
+		 * --<boundary_tag>\r\n
+		 * <zero_or_more_section_header_lines>\r\n
+		 * \r\n
+		 * <section_data>
+		 * \r\n
+		 * --<boundary_tag>\r\n   or   --<boundary_tag>--\r\n
+		 */
+
+		if (bytes < 2 * post_boundary_tag_len + 14)
+			return -EINVAL;
+
+		/* search for section start */
+		if (memcmp(section, "--", 2) ||
+		    memcmp(section + 2, post_boundary_tag, post_boundary_tag_len) ||
+		    memcmp(section + 2 + post_boundary_tag_len, "\r\n", 2))
+			return -EINVAL;
+
+		/* search for section data start */
+		pos = strnstr(section + 2 + post_boundary_tag_len, "\r\n\r\n",
+			      bytes - 2 - post_boundary_tag_len);
+		if (!pos)
+			return -EINVAL;
+
+		section_data = pos + 4;
+
+		/* search for section end */
+		next_section = section_data;
+		while (1) {
+			pos = memmem(next_section, bytes - (next_section - section),
+				     post_boundary_tag, post_boundary_tag_len);
+			if (!pos)
+				return -EINVAL;
+
+			if (!memcmp(pos - 4, "\r\n--", 4)) {
+				if (bytes >= pos + post_boundary_tag_len + 4 - section &&
+				    !memcmp(pos + post_boundary_tag_len, "--\r\n", 4)) {
+					last_section = 1;
+					break;
+				}
+				if (bytes >= pos + post_boundary_tag_len + 2 - section &&
+				    !memcmp(pos + post_boundary_tag_len, "\r\n", 2))
+					break;
+			}
+
+			next_section = pos + post_boundary_tag_len;
+		}
+
+		if (last_section && pos + post_boundary_tag_len + 4 != ptr + expectation)
+			return -EINVAL;
+
+		if (httpd_check_section(ptr, section, section_data - section,
+					section_data, pos - section_data - 4))
+			return -EINVAL;
+
+		bytes -= pos - section - 2;
+		section = pos - 2;
+	}
+
+	return 0;
+}
+
+err_t httpd_post_begin(void *connection, const char *uri,
+		       const char *http_request, u16_t http_request_len,
+		       int content_len, char *response_uri,
+		       u16_t response_uri_len, u8_t *post_auto_wnd)
+{
+	const char *content_type_ptn = "\r\nContent-Type: multipart/form-data; boundary=";
+	const char *boundary, *boundary_end;
+	int len;
+
+	if (!connection || connection == post_connection)
+		return ERR_VAL;
+
+	if (strcmp(uri, file_web_console_shtml.name))
+		return ERR_VAL;
+
+	/* search for boudary tag */
+	len = strlen(content_type_ptn);
+	boundary = strnstr(http_request, content_type_ptn, http_request_len);
+	if (!boundary)
+		return ERR_VAL;
+
+	boundary += len;
+	boundary_end = strnstr(boundary, "\r\n", http_request_len - (boundary - http_request));
+	if (!boundary_end)
+		boundary_end = http_request + http_request_len;
+
+	if (boundary_end - boundary == 0 ||
+	    boundary_end - boundary >= sizeof(post_boundary_tag))
+		return ERR_VAL;
+
+	if (content_len > MAX_POST_SIZE)
+		return ERR_MEM;
+
+	post_connection = connection;
+	post_content_length = content_len;
+	post_boundary_tag_len = boundary_end - boundary;
+	memcpy(post_boundary_tag, boundary, post_boundary_tag_len);
+	post_boundary_tag[post_boundary_tag_len] = '\0';
+
+	post_rx_bytes = 0;
+	post_file_data_offs = 0;
+	post_file_data_size = 0;
+
+	tsize_num_hash = 0;
+	net_boot_file_size = 0;
+
+	printf("\n");
+	printf("httpd: load address 0x%lx, content_len=%ld\n",
+	       httpd_laddr, post_content_length);
+	printf("httpd: loading: ");
+
+	/* default page is "upgrade failed" */
+	snprintf(response_uri, response_uri_len, file_upload_fail_html.name);
+
+	/*
+	 * e.g. for large uploads to slow flash over a fast connection, you should
+	 * manually update the rx window. That way, a sender can only send a full
+	 * tcp window at a time. If this is required, set 'post_aut_wnd' to 0.
+	 * We do not need to throttle upload speed here, so:
+	*/
+	*post_auto_wnd = 1;
+
+	return ERR_OK;
+}
+
+err_t httpd_post_receive_data(void *connection, struct pbuf *p)
+{
+	err_t err = ERR_VAL;
+	struct pbuf *q;
+	char *ptr;
+
+	if (!connection || connection != post_connection) {
+		/* bad or terminated connection */
+		goto error;
+	}
+
+	if (!p)
+		goto bad_request;
+
+	for (q = p; q != NULL; q = q->next) {
+		if (post_rx_bytes + q->len > post_content_length)
+			goto bad_request;
+
+		ptr = map_sysmem(httpd_laddr + post_rx_bytes, q->len);
+		memcpy(ptr, q->payload, q->len);
+		unmap_sysmem(ptr);
+
+		post_rx_bytes += q->len;
+	}
+
+	show_block_marker(post_rx_bytes, post_content_length);
+	err = ERR_OK;
+
+bad_request:
+	if (err != ERR_OK)
+		connection = NULL;
+error:
+	if (p)
+		pbuf_free(p);
+
+	return err;
+}
+
+void httpd_post_finished(void *connection, char *response_uri,
+			 u16_t response_uri_len)
+{
+	char *ptr;
+
+	if (!connection || connection != post_connection) {
+		/* bad or terminated connection */
+		goto error;
+	}
+
+	ptr = map_sysmem(httpd_laddr, post_rx_bytes);
+
+	if (httpd_check_multipart_form_data(ptr, post_rx_bytes,
+					    post_content_length)) {
+		/* multipart/form-data is incorrect */
+		unmap_sysmem(ptr);
+		goto bad_request;
+	}
+
+	if (!post_file_data_size) {
+		/* zero sized file was loaded */
+		unmap_sysmem(ptr);
+		goto bad_request;
+	}
+
+	/* move actual file data to the $loadaddr */
+	memmove(ptr, ptr + post_file_data_offs, post_file_data_size);
+
+	unmap_sysmem(ptr);
+
+	printf("httpd: done\n");
+	printf("httpd: Bytes transferred = %ld (%lx hex)\n",
+	       post_file_data_size, post_file_data_size);
+
+	net_boot_file_size = post_file_data_size;
+	env_set_hex("filesize", post_file_data_size);
+
+	post_connection = NULL;
+	snprintf(response_uri, response_uri_len, file_upload_ok_html.name);
+
+	printf("\n");
+	printf("httpd: upload successfull\n");
+
+	return;
+
+bad_request:
+	post_connection = NULL;
+error:
+	snprintf(response_uri, response_uri_len, file_upload_fail_html.name);
+}
+
+static void httpd_background_poll(void)
+{
+	if (!httpd_ready)
+		return;
+
+	if (env_get_id() != httpd_env_id) {
+		if (httpd_started) {
+			net_lwip_stop(&lwip_httpd_ctx);
+			eth_halt();
+			httpd_started = 0;
+		}
+		httpd_env_id = env_get_id();
+	}
+
+	if (!httpd_started) {
+		httpd_laddr = env_get_ulong("loadaddr", 16, image_load_addr);
+
+		memset(&lwip_httpd_ctx, 0, sizeof(lwip_httpd_ctx));
+		if (net_lwip_start(&lwip_httpd_ctx, NET_LWIP_ADDR_ENV_STRICT))
+			goto fatal_error;
+
+		if (eth_init() < 0)
+			goto fatal_error;
+
+		httpd_started = 1;
+		post_connection = NULL;
+		net_boot_file_size = 0;
+	}
+
+	net_lwip_poll();
+
+	return;
+
+fatal_error:
+	httpd_ready = 0;
+	eth_halt();
+	printf("WebConsole: failed to init network\n");
+}
+
+struct ws_io_buf {
+	char *buf;
+	int buf_size;
+	int buf_used;
+	int read_pos;
+	int write_pos;
+};
+
+static int web_console_poll_active = 0;
+static struct altcp_pcb *last_web_console_client = NULL;
+
+static char      ws_stdin_buffer[100];
+struct ws_io_buf ws_stdin = {ws_stdin_buffer, sizeof(ws_stdin_buffer), 0, 0, 0};
+static char      ws_stdout_buffer[4096];
+struct ws_io_buf ws_stdout = {ws_stdout_buffer, sizeof(ws_stdout_buffer), 0, 0, 0};
+
+static err_t ws_transmit_stdout(struct altcp_pcb *pcb);
+
+int web_console_tstc(void)
+{
+	return ws_stdin.buf_used > 0 ? 1 : 0;
+}
+
+int web_console_getc(void)
+{
+	int ch;
+
+	if (ws_stdin.buf_used == 0)
+		return 0;
+
+	ch = ws_stdin.buf[ws_stdin.read_pos++];
+	ws_stdin.read_pos %= ws_stdin.buf_size;
+	ws_stdin.buf_used--;
+
+	return ch;
+}
+
+void web_console_putc(const char c)
+{
+	if (ws_stdout.buf_used == ws_stdout.buf_size) {
+		ws_stdout.read_pos++;
+		ws_stdout.read_pos %= ws_stdout.buf_size;
+		ws_stdout.buf_used--;
+	}
+	ws_stdout.buf[ws_stdout.write_pos++] = c;
+	ws_stdout.write_pos %= ws_stdout.buf_size;
+	ws_stdout.buf_used++;
+}
+
+void web_console_puts(const char *s)
+{
+	int len = strlen(s);
+
+	if (len > ws_stdout.buf_size) {
+		s += len - ws_stdout.buf_size;
+		len = ws_stdout.buf_size;
+	}
+
+	if (len > ws_stdout.buf_size - ws_stdout.buf_used) {
+		ws_stdout.read_pos += len - (ws_stdout.buf_size - ws_stdout.buf_used);
+		ws_stdout.read_pos %= ws_stdout.buf_size;
+		ws_stdout.buf_used = ws_stdout.buf_size - len;
+	}
+
+	if (len > ws_stdout.buf_size - ws_stdout.write_pos) {
+		memcpy(ws_stdout.buf + ws_stdout.write_pos, s,
+		       ws_stdout.buf_size - ws_stdout.write_pos);
+		ws_stdout.buf_used += ws_stdout.buf_size - ws_stdout.write_pos;
+		len -= ws_stdout.buf_size - ws_stdout.write_pos;
+		s += ws_stdout.buf_size - ws_stdout.write_pos;
+		ws_stdout.write_pos = 0;
+	}
+
+	memcpy(ws_stdout.buf + ws_stdout.write_pos, s, len);
+	ws_stdout.write_pos += len;
+	ws_stdout.write_pos %= ws_stdout.buf_size;
+	ws_stdout.buf_used += len;
+}
+
+static void ws_open_cb(struct altcp_pcb *pcb, const char *uri)
+{
+	last_web_console_client = pcb;
+}
+
+static void ws_close_cb(struct altcp_pcb *pcb)
+{
+	if (last_web_console_client == pcb)
+		last_web_console_client = NULL;
+}
+
+static err_t ws_on_data_cb(struct altcp_pcb *pcb, uint8_t mode,
+			   uint32_t offset, uint8_t *data, uint32_t data_len)
+{
+	if (pcb != last_web_console_client)
+		return ERR_VAL;
+
+	if ((mode & 0x7f) != WS_TEXT_MODE)
+		return ERR_VAL;
+
+	if (data_len == 0) {
+		/* ping */
+		return ERR_OK;
+	}
+
+	for(int i = 0; i < data_len; i++) {
+		if (ws_stdin.buf_used == ws_stdin.buf_size)
+			break;
+		ws_stdin.buf[ws_stdin.write_pos++] = data[i];
+		ws_stdin.write_pos %= ws_stdin.buf_size;
+		ws_stdin.buf_used++;
+	}
+
+	return ERR_OK;
+}
+
+static err_t ws_transmit_stdout(struct altcp_pcb *pcb)
+{
+	u32 space, space_reserved = TCP_MSS + 20, len;
+	err_t err;
+
+	if (!ws_stdout.buf_used)
+		return ERR_OK;
+
+	/* this is needed to avoid connection breaks */
+	space = tcp_sndbuf(pcb);
+	if (space <= space_reserved)
+		return ERR_OK;
+	else
+		space -= space_reserved;
+
+	if (space > ws_stdout.buf_used)
+		space = ws_stdout.buf_used;
+
+	if (ws_stdout.read_pos + space > ws_stdout.buf_size) {
+		len = ws_stdout.buf_size - ws_stdout.read_pos;
+		err = httpd_websocket_write(pcb, ws_stdout.buf + ws_stdout.read_pos,
+					    len, WS_TEXT_MODE);
+		if (err != ERR_OK)
+			return err;
+
+		ws_stdout.read_pos = 0;
+		ws_stdout.buf_used -= len;
+		space -= len;
+	}
+
+	err = httpd_websocket_write(pcb, ws_stdout.buf + ws_stdout.read_pos,
+				    space, WS_TEXT_MODE);
+	if (err != ERR_OK)
+		return err;
+
+	ws_stdout.read_pos += space;
+	ws_stdout.read_pos %= ws_stdout.buf_size;
+	ws_stdout.buf_used -= space;
+
+	return ERR_OK;
+}
+
+void web_console_poll(void)
+{
+	if (web_console_poll_active)
+		return;
+
+	web_console_poll_active = 1;
+	httpd_background_poll();
+	if (last_web_console_client) {
+		err_t err = ws_transmit_stdout(last_web_console_client);
+		if (err != ERR_OK)
+			last_web_console_client = NULL;
+	}
+	web_console_poll_active = 0;
+}
+
+int web_console_background_prepare(void)
+{
+	httpd_laddr = env_get_ulong("loadaddr", 16, image_load_addr);
+	if (!env_get("ipaddr") || !env_get("netmask"))
+		run_command("env default -f ipaddr netmask", CMD_FLAG_ENV);
+
+	httpd_init();
+	http_set_ssi_handler(httpd_ssi_handler, httpd_ssi_tags,
+			     LWIP_ARRAYSIZE(httpd_ssi_tags));
+	httpd_websocket_register_callbacks(ws_open_cb, ws_close_cb, ws_on_data_cb);
+
+	printf(" * Open http://%s in the web-browser to upload firmware\n",
+		env_get("ipaddr"));
+
+	httpd_ready = 1;
+
+	return 0;
+}
diff --git a/common/autoboot.c b/common/autoboot.c
index 4b80ddb5b28..d813a1778be 100644
--- a/common/autoboot.c
+++ b/common/autoboot.c
@@ -59,6 +59,10 @@ static int menukey;
 #define AUTOBOOT_MENUKEY 0
 #endif
 
+#ifdef CONFIG_WEB_CONSOLE
+int web_console_background_prepare(void);
+#endif
+
 /**
  * passwd_abort_crypt() - check for a crypt-style hashed key sequence to abort booting
  *
@@ -510,6 +514,9 @@ void autoboot_command(const char *s)
 			disable_ctrlc(prev);	/* restore Ctrl-C checking */
 	}
 
+	if (CONFIG_IS_ENABLED(WEB_CONSOLE))
+		web_console_background_prepare();
+
 	if (IS_ENABLED(CONFIG_AUTOBOOT_USE_MENUKEY) &&
 	    menukey == AUTOBOOT_MENUKEY) {
 		s = env_get("menucmd");
diff --git a/common/console.c b/common/console.c
index 54d1249422d..56d20556746 100644
--- a/common/console.c
+++ b/common/console.c
@@ -25,6 +25,13 @@
 #include <asm/global_data.h>
 #include <linux/delay.h>
 
+#if defined(CONFIG_WEB_CONSOLE)
+int  web_console_tstc(void);
+int  web_console_getc(void);
+void web_console_putc(const char c);
+void web_console_puts(const char *s);
+#endif
+
 DECLARE_GLOBAL_DATA_PTR;
 
 #define CSI "\x1b["
@@ -535,6 +542,10 @@ int fgetc(int file)
 					return console_getc(file);
 				console_tstc(file);
 			} else {
+				if (CONFIG_IS_ENABLED(WEB_CONSOLE)) {
+					if (web_console_tstc())
+						return web_console_getc();
+				}
 				if (console_tstc(file))
 					return console_getc(file);
 			}
@@ -553,6 +564,10 @@ int fgetc(int file)
 
 int ftstc(int file)
 {
+	if (CONFIG_IS_ENABLED(WEB_CONSOLE))
+		if (web_console_tstc())
+			return 1;
+
 	if ((unsigned int)file < MAX_FILES)
 		return console_tstc(file);
 
@@ -563,12 +578,18 @@ void fputc(int file, const char c)
 {
 	if ((unsigned int)file < MAX_FILES)
 		console_putc(file, c);
+
+	if (CONFIG_IS_ENABLED(WEB_CONSOLE))
+		web_console_putc(c);
 }
 
 void fputs(int file, const char *s)
 {
 	if ((unsigned int)file < MAX_FILES)
 		console_puts(file, s);
+
+	if (CONFIG_IS_ENABLED(WEB_CONSOLE))
+		web_console_puts(s);
 }
 
 #ifdef CONFIG_CONSOLE_FLUSH_SUPPORT
diff --git a/common/cyclic.c b/common/cyclic.c
index 1cf5b25d1d8..2a314c9054c 100644
--- a/common/cyclic.c
+++ b/common/cyclic.c
@@ -128,6 +128,9 @@ void schedule(void)
 	if (gd)
 		cyclic_run();
 
+	if (CONFIG_IS_ENABLED(WEB_CONSOLE))
+		web_console_poll();
+
 	uthread_schedule();
 }
 
diff --git a/include/u-boot/schedule.h b/include/u-boot/schedule.h
index 4605971fdcb..e033d574fb3 100644
--- a/include/u-boot/schedule.h
+++ b/include/u-boot/schedule.h
@@ -5,6 +5,10 @@
 
 #include <uthread.h>
 
+#if CONFIG_IS_ENABLED(WEB_CONSOLE)
+void web_console_poll(void);
+#endif
+
 #if CONFIG_IS_ENABLED(CYCLIC)
 /**
  * schedule() - Schedule all potentially waiting tasks
@@ -19,6 +23,9 @@ void schedule(void);
 
 static inline void schedule(void)
 {
+	if (CONFIG_IS_ENABLED(WEB_CONSOLE))
+		web_console_poll();
+
 	uthread_schedule();
 }
 
-- 
2.53.0

