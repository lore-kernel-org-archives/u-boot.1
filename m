Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FCD606A338
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 17:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dh1XTpCh;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VFXJoK9M
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18AFE8222E;
	Fri, 18 Dec 2026 17:50:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AY5GRKcpxo_I; Fri, 18 Dec 2026 17:50:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EDC23822C0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797616217;
	b=rAB6s42EjZBC3j92OgJleE1/5T0S+fKD14QU0BYqnRf3f/gJeTgJmvoZFwShia4PuOw7
	 IJj+79mEZ7SZbxtLyNcScrxbmUMaSkZS7Dxf+zUPjJkJ8C7+EIF2mgrog4W9ZqF0BifKT
	 BZE5vUF3TsOSWJMlJSVddVZaSYXUA7RupA5ZUg3keBSQ6wjuo0BRLm2U+ICq79RIGfGcP
	 KRhVCPDNOvYTVX3TscmlP+SAq1CrDMDzaBGgRlgg/Imq9tnQOOdZvmOGb1u3aTZ4Eq3Om
	 NlpZyVa7ffp9k3LjD7O8nZ1FH12jD1ffOS3UNAKhinffftOUwedMRKJ+s6fZK0vbgog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797616217;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7aTEQ5G6KfCQQXDDMF6a5BgGi+F3enozY8QTlJ82k3g=;
	b=Na77s51/qhBw2GeGrmhsszznAgDVQvQSNJC8kqeZgtBNd9sYu//vRU6TBINfCnPy33av
	 EKWI34s1MsKlsAgxKeYTpsX4H43IRx2JISIVlHINB+COdAbeuVWSJM80DbWWqV8tuWNUN
	 M+bxrz5026eU97RZOpKuodqV3FA/GbLL8oDGAHvL5HdEQ9hf0lSCquMO6WSI0zWxB1uBV
	 Au6aoQ0CGBVNsF8mXnTHDTfqygEnRzDhh0k59oz+HVOxlNLaqW9l7xW0MdpxyZaqMdTll
	 Ls1p/LZfl0zgvZW/DFR8TzGUF9+GGgrcgg2gaGZoPpVnFdBHlEhuqe0g+VBVR7PhFeA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797616217;
	bh=7aTEQ5G6KfCQQXDDMF6a5BgGi+F3enozY8QTlJ82k3g=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dh1XTpChh4eUvIYKekYcZilZYrHFAiev36pch3qNMNBCllXzebQi/izsPD4MlY7vG
	 0JX56hfflaRKYi1cBMgIfFt5vsd3tZjEN+JTRhqmlUShnYgFoCasi8MyyPqAQdtTDB
	 v88QUC1NEr4h9rzGSAQlI1IS0FZoO+QcgLK6bkti3FPW10RH4QoSZy+d5KqxcvEnOK
	 O6fsSvAjJnES8rqriD2IoJvR6YwjvGRmvq7Rt3xzQSC39MHyoVnxHeR5mgbJLLsrYl
	 woItt0pmLyIIXPpOk+KvAxy4qokUzdtuwkEGUNYJn/W/ZAbIBoRiprVqOdk12d3AZ5
	 XQb6/bG8ZzxIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EDC23822C0;
	Fri, 18 Dec 2026 17:50:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A074B364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9219B40C7D
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Psi8v5xBGsFe for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:50:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B184240C75
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VFXJoK9M
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B184240C75
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7aTEQ5G6KfCQQXDDMF6a5BgGi+F3enozY8QTlJ82k3g=;
 b=VFXJoK9Ma8l0nM04ielkNW9LQw/lU0NkttgtW0rZO8njhitZBZr+82IbCBTps/xWOW9uFzO6vbS7YcyiQ0GPg6xINE43C4WyzZyyqgIx+uNuKb8+6NqyzVAm1bjpZ0DyfSAAUBKnGP1PGN7GNJToYFofIahc5BNFlI4TOF7r/dOfuC3pldCjNDge0MZpvy/VU5k3Af7NZT46gM75X0Ki19/Xvv0pU2S/yGPhg7r/SvJvTCV+GgnGzgB5uhtx3U/CmBbM1UniPZocpOhOjh8g88F5sb8TK3g9b3EARJHD0i/GdJyYtDD/tQYeb/TM2Z+vQVdTn/2k28n0Q6POyhbJxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by GVQPR04MB182027.eurprd04.prod.outlook.com with
 HTTP via P2P; Fri, 18 Dec 2026 17:50:08 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:50:08 +0000
From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
To: u-boot@lists.u-boot-project.org, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 Conor Dooley <conor@kernel.org>,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v5 0/2] riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2
Date: Fri, 18 Dec 2026 19:04:06 +0100
Message-Id: <20261218180408.1050541-1-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0389.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::7) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|GVQPR04MB182027:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2e2cd2fd-b4a9-43d6-890c-658f88de27ee
request-id: 3c11b14a-10d7-427a-6a45-08df5d2f5ac4
X-MS-Office365-Filtering-Correlation-Id: 3c11b14a-10d7-427a-6a45-08df5d2f5ac4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: M8J1LUszzItHoWzYs900D4nJvHUL4vuCEEdSKDgcChD5CrCUDjuO6VUuO7h8wQM32irBTF81f0j5LAuZeQYilySPOk1i/WtFFY7JY78kxTRBdeAIQ9xl3E1XZ4fM0QRX7FPd/AwLMeP/WNHmaUUiVbHgUVtYSbeeZeauy60qvv2ipvSdFop3jjm0yBQT8wPto/9NgE3FDj5ZSpR4ABKdd2wz2sersvKRF7yw4RIsRwCD8JNcw+7HRsD4E0E6VaponJwMnuj+U6Z071jjmzxXOuTAyo1nu5+ejEm83ChzN4XNJw6GxCzDZELf8KRlpbhRdcZ6QfLhvLl3/VL/PHJvJ7YiqnYrWwK3vsFGE7ZOuwzCK5cl6yMftRykvoO/7eyi9Hb2+VS8Ju68n6JRUo0QaQA9Dx3Cgkvr78anp18GzjlQB3ya72873DdFaEpo+uvytN4NrKbo/LTOTMSEAbQ/uYTRa9AYLNGkadNlGb9tD8z+34LmQ13iOVpGA8ojP2eiMvo6iHFm18zwuw9tjyv1lGvpGh7r8mJjDa5VFQwfHknWcX3gwzPvpLB0Xi3JWi6m1gKIZqTMO4M3VbPUoGK7Z+NXb8uI3+cReJHAjbuGomqtVPIINEDEkrpYxC5gxYnd
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?a5Rt3cuqX/BBtgotnDuE+1FX8vFC8qshGgxzTSCct4GFGBElCOFsRvwWxfHU?=
 =?us-ascii?Q?WUUiiiF+lSsiriEJ/gm5B+N4tszVuwnle5m0wdePXWDkQXKixSP+FqEQU+Di?=
 =?us-ascii?Q?lzY3YvM09aumPHFsxwK6QWtcNEmgYcJC2779AcfkeL1FQGMgcBrUH7uYvvvQ?=
 =?us-ascii?Q?DlGzy6rypxlNShLOVNPX2YRwYjvYK3w1Jmv4q4hHVp3Oz88TZXrVFTGNJYOr?=
 =?us-ascii?Q?91Il3Bh/gFtGoCqlsBYyuJL8lWvnRzoIi6oEzOsEFB9JH2TIFceO+ci1DuM5?=
 =?us-ascii?Q?1ShLtx8ljLqMAmNR0E/M8eUhfuvGSrY68nVh2AIkYjQkHAmnDljrDVIOfPzc?=
 =?us-ascii?Q?sBpMZBEuomuXNAujgAReCFTWtcA/R1mcI7qiYEGhP4GnAQ5w0LGsWuqEEZeO?=
 =?us-ascii?Q?bNRfECGXtXkU8+3AwN6JtROp/uVTTsMeebeeroSTch3gHuV7ue8Ceb6jTZMA?=
 =?us-ascii?Q?D2NpStQmqjSdgSi9L2W8BqLEeNvgHj6QGDgDqpLXT9zicJAqDUUtnV9OtO/8?=
 =?us-ascii?Q?tY89phZdEcXQcwBXw9nqXlu/3bQXoTv8TxLkIG9UwGncwHBjndZeH0g05hSn?=
 =?us-ascii?Q?7fEkHehO/tVDtg0g3wgWxkux/+DTpBs1HoPdVFJ4ezk9UCyhr8zwmyIO7pUE?=
 =?us-ascii?Q?uwE8FmPK+3gyl3bjKdHPxlq83zJvi9a5htqVPem5YzflrcTCqKoxQ8Wa9ZJb?=
 =?us-ascii?Q?KN+ZB5ALf9ieQIe+agk8N/Lq2/A31z/M3mCMup9iLkca3V7CMFNMtb943FhT?=
 =?us-ascii?Q?xovx10fJ9WTqt596iPbCKN56Rp8GIQbZPIDk2OnM8VLkKwpeWzvHnPnIbtuO?=
 =?us-ascii?Q?1ioTQdCvEYbpETOxlL8xHCN5NnehdRIVOx9Ijn/R+jxR6xQL79mnI45fgKQv?=
 =?us-ascii?Q?XJxt8H/KqWryqcJd7E3sQSfggvS+EMFlbIj5gBqpeK7WjRiOGAwPsC6SiYtM?=
 =?us-ascii?Q?1x4ews1H9zwCvEZwUVEfhv82eDXMxHrRhWPN2inYrXw7BjCrEstHl0aViwa2?=
 =?us-ascii?Q?DeNH4/oeP9eN+9VNtXI5jIFMSkdK5m1EvStbLceB9goMkYOzYPhTVBZVMYeF?=
 =?us-ascii?Q?nGI4KS5Iaym1/MM0DHNIc8J2BPCGHnqmS6gY26eIqdYoZCULZGD3dUv2cJqy?=
 =?us-ascii?Q?hEwBYI9TqGUzsa8DMDSFnl7xJm7R87wFOc3WHauBfhjWisy+r1BJ9Hjf2ab9?=
 =?us-ascii?Q?xWkJwYcdVl4T6Y6qsEsaNvrncKhi126fCA6Mc+3qKQY9rwOK6QCBVNrCbIPT?=
 =?us-ascii?Q?W2s7agf8REG99BrTiZbJFCgGjw9eYAxG+bbMKu1l7xS43LWx7kemxpUt0c90?=
 =?us-ascii?Q?nQA33gGJXDxUIXZPVDznPQjXEA31Xh7lP+b0yqFbmn1zgfFBwOEjucSLaiRk?=
 =?us-ascii?Q?VkOFXEHkaqltib1IS1NF6CpKMwTYVO1JZJJ2L52BaZHAhahpRX2/EovDanAn?=
 =?us-ascii?Q?Y7guJQzPiYdjGxThJeTDE18E4gr+UgX+nhi8f2QfZq30MRSrepoVWtDtHxcF?=
 =?us-ascii?Q?Y4nOwKhx+OOfw67CKVoLjRA325OEPq0vz5q4a2xg5RafQloQb7FkLlkyAMVW?=
 =?us-ascii?Q?E6SZ+189HKZRasCRVzmjFvmo8X34T0IHbQWIKOb1b+SLL4H6nWACDRdV+cPm?=
 =?us-ascii?Q?nrbwl/TNJzQkWkHao0cEdKMxCDjnH9SAT/kRhdT33VNurZ8XT8Wq+SUVRp6k?=
 =?us-ascii?Q?yOHz//I8CB4A5+s6xGG9WL4V5BWpxzL2BY5AYf+j2NiAgm0PC039v/gkY0Zx?=
 =?us-ascii?Q?ejkebavXS2r4G0V2R9SlwRvQRGWzoH7GMftxcr9nS7UyVOOPZrA6APrfB5Jb?=
X-MS-Exchange-AntiSpam-MessageData-1: vkwWXg0NLySG3w==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c11b14a-10d7-427a-6a45-08df5d2f5ac4
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:50:08.1443 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5wdtrAX9nWIQQRGcMAuOqLlNRLZ4qof5SRTwfEzXxy6gBc5iOHpImnJaysJV6GCPuY+CkCLenpRyNeKCTBvFZsKRRK+pI+83sj6gl2hZ9FkNrLOY8HumOWfJ73d6Jd8gSrn2nINJyNFuN6praDuEQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVQPR04MB182027
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the OpenHW Group CVA6 APU, the FPGA SoC
built around the CVA6 core (https://github.com/openhwgroup/cva6,
corev_apu/fpga, release v5.3.0), running on the Digilent Genesys 2.

Both configurations of the core built for this board are covered: the
64-bit cv64a6 (rv64imafdc, Sv39, 1 GiB) and the 32-bit cv32a6 (rv32ima,
Sv32, 128 MiB). The SoC description is shared in a dtsi and the two
board .dts files only carry the core specific properties.

As for the QEMU and OpenPiton boards, each core gets two defconfigs. The
*_spl_defconfig variants use the standard RISC-V boot flow: the CVA6
boot ROM copies the first SD card partition to DRAM and jumps to the
U-Boot SPL, which runs in M-mode, loads u-boot.itb from a FAT partition
and hands over to OpenSBI fw_dynamic carried in the FIT, which starts
U-Boot proper in S-mode. The plain *_defconfig variants build U-Boot
proper alone, to be embedded in OpenSBI fw_payload placed in the first
partition, which is how the OpenHW Group CVA6 SDK boots the board today.
No change to the generic RISC-V code is needed.

Patch 1 adds the device trees, the board support and the defconfigs,
patch 2 the documentation.

The device trees follow the ones under review for Linux [1], where the
vendor prefix and the CPU, CLINT and PLIC compatibles have been acked by
Conor Dooley. Once they are merged there, the board can switch to
dts/upstream.

The series is based on u-boot/next, where the four configurations are
build tested: the cv64a6 ones with GCC 15.1 and the cv32a6 ones with the
kernel.org GCC 14.2 toolchain that buildman fetches. The cv64a6 SPL
configuration was tested on the Genesys 2 with the same patches applied
to U-Boot 2026.10, built through Buildroot with USE_BOOTCOMMAND enabled,
which 2026.10 needs for the default boot command: the SPL loads
u-boot.itb from the SD card, OpenSBI v1.9 starts U-Boot proper, and
U-Boot boots Linux 7.3 through extlinux without user intervention.
OpenSBI v1.9 built with GCC 13.3 needed a fix for a stack corruption in
ariane_early_init(), which is in OpenSBI master since commit
426a7e2c9ae2 ("platform: generic: ariane: fix stack corruption on early
init"). The cv32a6 configurations were not run on hardware.

Both patches carry Raymond's Reviewed-by and no review comment is open.
In patchwork the series is delegated to Tim and has been in state New
since v3. Leo, could you take it through riscv-features-for-next? Tom,
if that is easier, could it be delegated to Leo or applied directly?
If something is still missing, please tell me.

[1] https://lore.kernel.org/r/20261102141727.640769-1-marouene.boubakri@oss.nxp.com

Changes in v5:
- Rebase on u-boot/next
- Patch 1: disable EFI_LOADER in the four defconfigs. EFI boot is not
  used on this board and standard boot tried the EFI boot manager,
  which failed, before extlinux. This is the only change to the patch
  since v4
- Patch 1: add Raymond's Reviewed-by, given on v4
- Patch 2: replace the example log of the Booting section by the one
  captured on the board with the EFI loader disabled, and drop the
  sentence about the EFI boot manager
- Build test the cv32a6 configurations on u-boot/next
- Link to v4: https://lore.kernel.org/u-boot/20261204161628.1007595-1-marouene.boubakri@oss.nxp.com/

Changes in v4:
- Rebase on u-boot/next
- Patch 1: drop riscv,max-priority from the PLIC node, which nothing
  reads in U-Boot or OpenSBI and which the Linux device tree does not
  have (Raymond)
- Patch 1: drop the board_fit_config_name_match() override, so that the
  common code selects the default configuration of the FIT (Raymond)
- Patch 1: drop CMD_BOOTZ from the cv32a6 defconfigs, bootz_setup() is
  not implemented for RISC-V (Raymond)
- Patch 2: add the command that builds the 32-bit OpenSBI
  fw_dynamic.bin for the cv32a6 SPL variant (Raymond)
- Patch 2: add Raymond's Reviewed-by
- Link to v3: https://lore.kernel.org/u-boot/20261129014817.986989-1-marouene.boubakri@oss.nxp.com/

Changes in v3:
- Rebase on u-boot/next
- Patch 1: enable BOOTSTD_DEFAULTS in the four defconfigs. v2 defined no
  default boot command, so U-Boot proper stopped at its prompt; it now
  runs "bootflow scan" and boots through extlinux by itself
- Patch 2: replace the example log of the Booting section by one
  captured on the board and document that OpenSBI does not print its
  banner by default
- Link to v2: https://lore.kernel.org/u-boot/20261126173454.978816-1-marouene.boubakri@oss.nxp.com/

Changes in v2:
- Rebase on u-boot/next
- Patch 1: sync the device trees with v2 of the Linux series: version
  the board compatibles after the CVA6 release the bitstream is built
  from (openhwgroup,cv{32,64}a6-genesys2-v5.3.0,
  openhwgroup,cva6-apu-v5.3.0), replace clock-frequency in the cpu node
  by a clocks property and document that the 50 MHz clock is the output
  of an MMCM without a register interface
- Link to v1: https://lore.kernel.org/u-boot/20261102135820.640652-1-marouene.boubakri@oss.nxp.com/

Marouene Boubakri (2):
  riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2 board support
  doc: board: add OpenHW Group CVA6 APU on Digilent Genesys 2

 arch/riscv/Kconfig                            |   5 +
 arch/riscv/cpu/cva6/Kconfig                   |  21 ++
 arch/riscv/cpu/cva6/Makefile                  |   5 +
 arch/riscv/cpu/cva6/dram.c                    |  20 ++
 arch/riscv/dts/Makefile                       |   1 +
 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv32a6-genesys2.dts            |  30 +++
 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv64a6-genesys2.dts            |  32 +++
 arch/riscv/dts/cva6-genesys2-u-boot.dtsi      |  47 +++++
 arch/riscv/dts/cva6-genesys2.dtsi             | 168 ++++++++++++++++
 board/openhwgroup/cva6_genesys2/Kconfig       |  60 ++++++
 board/openhwgroup/cva6_genesys2/MAINTAINERS   |  12 ++
 board/openhwgroup/cva6_genesys2/Makefile      |   5 +
 .../openhwgroup/cva6_genesys2/cva6_genesys2.c |  16 ++
 configs/openhwgroup_cv32a6_genesys2_defconfig |  19 ++
 .../openhwgroup_cv32a6_genesys2_spl_defconfig |  25 +++
 configs/openhwgroup_cv64a6_genesys2_defconfig |  18 ++
 .../openhwgroup_cv64a6_genesys2_spl_defconfig |  24 +++
 doc/board/index.rst                           |   1 +
 doc/board/openhwgroup/cva6_genesys2.rst       | 187 ++++++++++++++++++
 doc/board/openhwgroup/index.rst               |   9 +
 include/configs/openhwgroup_cva6_genesys2.h   |  25 +++
 23 files changed, 742 insertions(+)
 create mode 100644 arch/riscv/cpu/cva6/Kconfig
 create mode 100644 arch/riscv/cpu/cva6/Makefile
 create mode 100644 arch/riscv/cpu/cva6/dram.c
 create mode 100644 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv32a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv64a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cva6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cva6-genesys2.dtsi
 create mode 100644 board/openhwgroup/cva6_genesys2/Kconfig
 create mode 100644 board/openhwgroup/cva6_genesys2/MAINTAINERS
 create mode 100644 board/openhwgroup/cva6_genesys2/Makefile
 create mode 100644 board/openhwgroup/cva6_genesys2/cva6_genesys2.c
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_spl_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_spl_defconfig
 create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
 create mode 100644 doc/board/openhwgroup/index.rst
 create mode 100644 include/configs/openhwgroup_cva6_genesys2.h


base-commit: 357b2ed9f1ea02f24cfc79d8af129b5103f35ee4
-- 
2.43.0

