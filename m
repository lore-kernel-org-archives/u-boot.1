Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B54606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yX3R3ARI;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=YcDxincn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 636D0405E6;
	Mon, 21 Dec 2026 02:41:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SWgBbt9t79UM; Mon, 21 Dec 2026 02:41:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A25E1405F0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797820897;
	b=XyxmceFypaM6stfnDPQ4VSOtCnCvNJ32ZRA/y/8cPeQZxLJJbNDpMyLkPXWmAGKylZpb
	 6/2zv3phdEwaY/OF46zYB+KoXulumZpSEUsTa0tZ+zn8zFeEAr/nwGkUZ58AkwLSvlUVG
	 0EBI4KCZYHgMugpeUcvgYd+dpcyvKTYOxtbDOYHn3Z2RO2Ir7LK9FOQRyO5qQ/AGdyaSh
	 hS5PxWnVnWRkjUqU/6CSuqB9l4ozpbihF2cd1k0JTNWyCXUHYxeLaagwLdb8Z75ZbQ33g
	 I/MnslumSfWtrV+6/9lOqrVZrB2uzl3Gg+XzXEWGPPdKw4MJ1DB63VXH+L3YiU0vyuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797820897;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=xCkZmtxfKsRy65JW2tm+bWWGyCYrmm/tRXYXTDHNm8I=;
	b=OK6ocsH613QCvK1E93dqaEqwoU/Lv+JhQsM4/znRxNjSG8tZCMpUTWSwwe+fMrikkSrP
	 oSod5bNKI2VI5q0D53cW5PWQMAb1QiDOxEKuxdSVBnqxLpivQhLRU4v9CSvnVKtDJGee+
	 u1nfGPiEkJEKn51dEtiarwmk77CiNFvu9UJr9eiTh4nlinHDh6qhPccOfbUok2Z5XHHyB
	 pbt9dWKMIHCCxg3z0+wf/ISFLRL2QN6UKg1rdJlLiNOr90sox6X7IypDUTp2MvswqZKqf
	 qoIe3hKstehUUwX0vnIZ3T+jEDZ+kWr2cuLlnjS4RVjUsuGtWiKdzI1SBkyBTtJEADg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797820897;
	bh=xCkZmtxfKsRy65JW2tm+bWWGyCYrmm/tRXYXTDHNm8I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yX3R3ARIvNNAyUVGPBu9W5lrwAGbUzPHM5NDqsDuumnO+s22QGSOp8JlN/bRAAh5x
	 mAzQuKnjQr2TJPLmlpBJ9Phc8ppyXcAerS+j1Wmp7o9eCqVTcMSEphzTs8x5KsYoPc
	 T/C8gYofX1zg4vsMsgLNArtpiL05sBszPj4JfB94PcgU1znbRyq9IQTdyqxabAf6ZT
	 xATBIuP71wRFVO3pFEXDx35YGmpixhd1v8IW6ed/G9dhE4yOmOuM5R1yfwfPpy4ngQ
	 h5GGwFSomWRi0RPDiFqpdit+QAv1b02R8D2O9LBnZp2nJPoInJmbp39tQehhRgicuH
	 zJOuqmVthWAoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A25E1405F0;
	Mon, 21 Dec 2026 02:41:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 258DA330
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0B554400CC
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id giT82Vs4dAEI for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:41:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0C4B04006F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=YcDxincn
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0C4B04006F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xCkZmtxfKsRy65JW2tm+bWWGyCYrmm/tRXYXTDHNm8I=;
 b=YcDxincnh7wyLrZwScossBre12v6iiqxKKm6/u+V9wccxPKcskZtHkVfNg4maORTEfyxUbPr4r5kMd1zS/pARJGPu71uJDfeueEnM+LZNcxmVnoTiq3Sh5TPgUmFU4sHO8noG6gt401hgoAeQe0m+Ws8MH0fXuxQ+BOFdISp4wcpJZjBGL6K/+iYhZyf/xTE/mlILtq+Y374wGVVaIstXvupboOi5Tv3FxlSrbKHsxH2jFFOfWO/NHOyzYn/Yr9HhhmrTX963K1FXb0VyeLbDxpGEHGfF3Cq5nsEjcpWSGtUvC/hXO43nbdxpBzEWXWPh/qpb2ZRzzGnmuRItgRSfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by DB9PR08MB8700.eurprd08.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 02:41:26 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 02:41:26 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org, Harald Leschner <picohari@googlemail.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 4/7] lwip: apps: httpd: allow data transfers a bit smaller 10G
Date: Mon, 21 Dec 2026 05:40:50 +0300
Message-ID: <20261221024114.1233525-5-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM8P251CA0024.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:21b::29) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|DB9PR08MB8700:EE_
X-MS-PublicTrafficType: Email
client-request-id: b1fea49a-e884-478e-ae7b-584ca7939192
request-id: b0a7c2ed-f56f-4342-e161-08df5f0be8e8
X-MS-Office365-Filtering-Correlation-Id: b0a7c2ed-f56f-4342-e161-08df5f0be8e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|18002099003|22082099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: V7sgFS710+/EKQAdz06xrgzIaBp4N3zW8+SL4CznZeyTBExllDE3zphXIwXCjgdgyZ3M+8LxWhGbYuAFUB/T18oSpMUZ4l/UW8g1KB/5Vu8sguTktRmZzkha3s1PRsjLB9aOtWdoN3MLpO2nqyyDJRVCctwkCa+a1jlWwwKeazWD+mHqgZ1Z9I0W0W2MM5rVtzH0BYF4gX0zRYC1bCUnWiqhD5DLuBa6IpF6BWm7Gjgyp+Ew5VT5oDQ2P5WjfOsVLLj4vqzM7dmYsaxMk7sLq9NBMnvzvZTC6yPjHXKuoB7JsOa0HW82RZbpFMsG7JmC/ufbgRcaZcDkuWIHJSkelWZfPH+zeaux+MzsKkHvNKOEqexodX4/o+NYkrskEbH+fGBN9/A7W1g8ijg5MAago07utPX3emdITifYZk1FC7OYnJKYfPGfK4mP7kLLNaHH/UdMfUYMhmsEl/LF1yxRxmYidSvWEjDZhqMI6+bqKPVUSWoqkTP15XAeNreKSJXHIKP+dVOWfKyJWRaJ3jF2Os4GSHMKMKgpD8PrbArvAIB0/rAo+luYdJ8DJftmudrZSMrwTA95Wlt3hVDYLvdHry+5KE87lVVxloqX4GMLMr8SRV99sqIXHAChgj0y0HLHDmNfrCyT5hrrmNLM3R2kPd9Frge0dysrg5hWFlrKOCmKAeAWXf3YlQ3Sslay3ca8afMe2GG0581UVq1uV50uepajAOvHTXKNLZaZoJE0YK0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1GavYS3cFyGYh+jEkdWVPEB1B3TNpVgoY/oO2H7Y3s3EPaAc+8DxfB93cXjL?=
 =?us-ascii?Q?9fwgeTLC/HRQMUxgsIrk1jOTyv4z/LzX0bJDxitSQoJ62jgkDBvM/mmwSM7o?=
 =?us-ascii?Q?gtvswgnuagGmZImSDc/pwStSs8uUDcA0hMep9AynLSjBrGVfCqLwW2fT2BHl?=
 =?us-ascii?Q?BVI6ifxiJvRqoP+1ImngbayIzsfPB/E3gjbIb7BdV2Aw7n344axauLHFYevF?=
 =?us-ascii?Q?j6OUj79aUMYn7MdVDHddl+hJVivFdZJl6bv5d1WQBbTV+FwlJ3L7CTuziVpJ?=
 =?us-ascii?Q?E6zdIag0sg1zw+kC7/xzH0eXUeTjOvNuYO0AGeUfGn9FuWN2jv+vg5qYvf00?=
 =?us-ascii?Q?QHy7S688Vkp+j4UqbJhQhIPoNjmpNm8RCOmrBnuy+SPacBYzqwgpy7+w51v7?=
 =?us-ascii?Q?XzVA6uAW1Ho7WRi9GCxIqjTb2RCxn++0v600GKOaXZKiUr/WEH0BZ6oEQXfs?=
 =?us-ascii?Q?2IVMDkC6uYA15HRQnNNZI47GtjEMPUMER5qr6aQpsQk+ylLlY+96+UGPyYA2?=
 =?us-ascii?Q?ObeOb4ho0xQVGZx8jXpXDyBW2xtgns9Rui27ztUVKxSOJafLK8srTkPfUpev?=
 =?us-ascii?Q?J8rxbDQKkhl5NCCpIwyah3FcEN5E/qetUo0G3FZUuqFgRlhn0nDe3mCElFL/?=
 =?us-ascii?Q?IDKqfCnNC2as1PnzP+ul0a40ddVInmWJR7w8pfAW8IcupkwrGHuYC15PNEx2?=
 =?us-ascii?Q?R7VHVCKEoduyPnURMIoBzk/Jh2DlxOYesoZAaYFCiBrb4YX9XYpsRxPryBGA?=
 =?us-ascii?Q?9KVHxYHyDTR1M6OE3esnryffGaQQBLndMec8JnvM5TZElosd3T+BwfBK2k5G?=
 =?us-ascii?Q?av7qjNOMxUe+OQjtoKtzC+lJnASHlZsCdO/dcUQ5KGFocEwbw8lMGD5+P7jD?=
 =?us-ascii?Q?d8oz1zE0Bg+L2/zQVsIoahraLyW8wmU0ExEBmdt9YZ2+uhaBXtA1T9hv8pLA?=
 =?us-ascii?Q?+27vhtd5wWociIkoiG1u66kd+QmWJlkLzsmTBcsvNQt1hYCukTkKnavj++9n?=
 =?us-ascii?Q?qGTkrYqY+cNKOJ73qYdoorgiDVy3HIEhtaMrx0JBCBtOOxmo4mdCKDzFTBdk?=
 =?us-ascii?Q?UIm9w6jvpDQtuwCgWTYMxGTl+s1xlJvznE/HCU4LvTb6KfXqVV3eoDseC8JR?=
 =?us-ascii?Q?Oy9LhKGqYvzBerSrhFVMNzrES50NgrsF4OemifzDLOjooIvfVFnr2UMwX8OT?=
 =?us-ascii?Q?+ylzcwCZd/j33imhmjSSz0sI0fsyWs2UfSy/uZoeG3Kz70iRqS4Nuy3ssTjo?=
 =?us-ascii?Q?F9isyHERlRf1g9aDKyqyBZdWj+q+JMRFS/uNhHWAF+Fqh7OLvjuECOBJYyqb?=
 =?us-ascii?Q?OhXVeJF7Z6nFUgsyRW/ninzzHCVEMpilr0KnBnD9rOFot+nNAnLpfHUbPHMt?=
 =?us-ascii?Q?X3Y/fp5QaeVC1grotu1RZ42rbCerfgdYgJJsPjUtbYrz5Thvv4yQdqf+15WF?=
 =?us-ascii?Q?Iy4vdA9uPAp6our/9nD1a1z6rasmZkrxSgMSV1chS9tF0avY7BRCHm8E0Zan?=
 =?us-ascii?Q?o5zxupYBqvNGfmHXb9B3Wo2bmBLqwVXDgWj129yw9JUOVprbHwx5fwzp1jzx?=
 =?us-ascii?Q?2L20sJ7gkQ0DyvXrXF/pA97E2gUF2gww0JVtj/x8Y7DtxqrwLqR4RUtJTZoK?=
 =?us-ascii?Q?DBkqnlfTj2IsFcW6jxWTwv5wQ4WuyjD7qv4Co3SQ8IK4n8Ln7HuFa3eMWh3Z?=
 =?us-ascii?Q?En+0Xf5tk5BbPsJ3AWFcZa3cbtuI7vMamPC5ZKJFNscJaQzQeY+5ihl4F/DL?=
 =?us-ascii?Q?7zXYAIZAmqSGUlytjASajDDJQ8B73Bc=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: b0a7c2ed-f56f-4342-e161-08df5f0be8e8
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:41:26.8032 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: du6TSeT8i1U6MYB1/Y++Jkm8KNZC+MGFI5prp9aTsaDGFf3oDjJ90eXRlgpj6FhjWOjdIXEqVChx30wlKPeJ7aW9dk/CnFH9i/cXsSF73uM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB8700
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently lwip uses 10 char buffer for parsing Content-Length value.
As result valid Content-Length values should be less than 100000000
(a bit smaller than 96M).

Lets increase HTTP_HDR_CONTENT_LEN_DIGIT_MAX_LEN to 12 to allow
sizes a bit smaller than 10G.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 lib/lwip/lwip/src/apps/http/httpd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/lwip/lwip/src/apps/http/httpd.c b/lib/lwip/lwip/src/apps/http/httpd.c
index e05019b477f..d92b16386a6 100644
--- a/lib/lwip/lwip/src/apps/http/httpd.c
+++ b/lib/lwip/lwip/src/apps/http/httpd.c
@@ -1831,7 +1831,7 @@ http_post_request(struct pbuf *inp, struct http_state *hs,
     /* search for "Content-Length: " */
 #define HTTP_HDR_CONTENT_LEN                "Content-Length: "
 #define HTTP_HDR_CONTENT_LEN_LEN            16
-#define HTTP_HDR_CONTENT_LEN_DIGIT_MAX_LEN  10
+#define HTTP_HDR_CONTENT_LEN_DIGIT_MAX_LEN  12
     char *scontent_len = lwip_strnistr(uri_end + 1, HTTP_HDR_CONTENT_LEN, crlfcrlf - (uri_end + 1));
     if (scontent_len != NULL) {
       char *scontent_len_end = lwip_strnstr(scontent_len + HTTP_HDR_CONTENT_LEN_LEN, CRLF, HTTP_HDR_CONTENT_LEN_DIGIT_MAX_LEN);
-- 
2.53.0

