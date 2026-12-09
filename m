Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EBF606A320
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 01:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VOyuYmKY;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=qk0gwsBb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 80D6E80F6E;
	Wed,  9 Dec 2026 01:58:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YMGQwR_0A3TT; Wed,  9 Dec 2026 01:58:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A06B180DD3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796781485;
	b=BiVh/ME530qQUGvwK+Tm24cc8KsAlsry8TNCVTAd9TGRJUhStKD3UCXzjt6RklzQkrUb
	 5Gfc/1UlOk9efOaSmHbsrgHjri4ubt7OtERy9RMM5X1YgPt9bjEDglMSYMgCiMndn1tdQ
	 ad5jrB/khPeg00WBHpFUvdofmS5PtBsM5yf8BCnVjc5/dQ2ze3LVX7ft2SLAG0e7L1rqg
	 YxHmj6b+rmahvB0lLtQU4pdOKDKQLTSKJkyA0DhKj5kP2dabSf9gHT8BBGwdWBbzKnDW4
	 CrL9Fq5TaE7y2b+wnqAjIHL9mhymeU/MHz8VeG1YOe8q/bkJy7+uD4Q2ANwhbgikkjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796781485;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=TFpwwjnmpuYEPS5nj5IYEroAUsyLVe2u0GvLUULQp70=;
	b=KtKY+b7EbLM1m1LV3q+S7iYQjQW2bXFyTUZCk2Gls4vzs41xWbfrZfWCHD7I2u7He4oA
	 MbJFfqPnPl2448/NwZTTPo6vaJY958tR1A1BCYcFsd3BcS2+zFS9XZa0jJ0sj8RjhCLNJ
	 ROZ2hShNCqiNXxksrJzGzmkNYnUiK+tmOPnKOub8muikxh/6dBB177VkIwGI9tf17yexv
	 2fY2ZDY2yhv08WCMvlhgWNio6TTlTxS+4JSQ21x24t7tF7MSCjCn8XMxRu4Koz9JopWHy
	 VtPJ2mh7LvS2xvsnDS5bXBXb/OmwdN0CIlq5grOdDzZaUEc4S/B92FG9MnLpnWKTg2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796781485;
	bh=TFpwwjnmpuYEPS5nj5IYEroAUsyLVe2u0GvLUULQp70=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VOyuYmKY7beAfhyx9qwDeHrak6hzzKoZjZlpNu4uGK8muO+xXu0OpizLNpInNlOrs
	 1Mltmk5kqOoXnZM4VKGs+3I3aMadIP103pAvEN1dVhO/764qbiwKf/8kNq7QIiMWB/
	 RkjBVP5rDAbiybRAK3ozP2zgHF3oiIstjBdjN7iS89sjgueqCnr1g/R4MLrDlxG+x7
	 bfx7t2KH/y9aOuYAa3klq1EPXfNbfAh7OgY0co9HB57t8h29eO+iccCppKy4hw09Tv
	 rIzglCZodK1L4sr6jcAWf/ze9cWMx3HkyH7DDSz8ubrvdPYjZbawBNkEfpv9scidl/
	 uyrIMxQKNA/lQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A06B180DD3;
	Wed,  9 Dec 2026 01:58:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 79615325
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 01:58:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6A76B400EC
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 01:58:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9NX0pZo5DqgA for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 01:58:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6D8CC400E7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c111::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c111::5;
 helo=dm1pr04cu001.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=qk0gwsBb
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c111::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6D8CC400E7
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 01:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TFpwwjnmpuYEPS5nj5IYEroAUsyLVe2u0GvLUULQp70=;
 b=qk0gwsBbhStOTLxr63D3+ilk/0MepZRBspq2F3zNvB1thrKucudXdKA7Hy1crlD0SEwhSlNvug+Uf86yJa1kApyFoiTIVCI8GwPnHKdFqhVujYcn/uZkKsLwDvDDdW9bRLckciimt66NAoOo/MA80puzQzqJKDr6t9yWRprdmikbojItaTP3hLOdqmm3ZThL1VG5njHCLRVsnnwQEVv3sVItVr+wpc7p7sQ6+Z5ESw5TkbYFo46iJMsSiglqxpx2Aq5gQh0i0phweIQGPmht25wQvCPEqSefA134MuOdQwno0GZ9CvayD85Au3p0VMGpxRbbiv1AjPrh9eW9BoPKrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by BLAPR03MB5508.namprd03.prod.outlook.com (2603:10b6:208:290::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 01:57:58 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 01:57:58 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 David Lechner <dlechner@baylibre.com>,
 Markus Schneider-Pargmann <msp@baylibre.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH v2] arm: dts: socfpga: Add separate DTS for Agilex5 NAND2
Date: Wed,  9 Dec 2026 09:57:44 +0800
Message-ID: <20261209015744.5942-1-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.43.7
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR20CA0005.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::15) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|BLAPR03MB5508:EE_
X-MS-Office365-Filtering-Correlation-Id: 95268ffd-c696-400b-f835-08df5597d8e9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|55112099003|261022105027099003|10067099003|261009220027099003|261021123027099003|56012099006|261028144727099003|261102123227099003|261009221727099003|261009221227099003|261009223027099003|261009223327099003|261021121427099003|261021135927099003|261022075727099003|261026140227099003|261026121527099003|261022113327099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: gNZj4qezlhFyAneUK0Ikta0QF4Vf4xQ+bk8LipdLgp5dEDKT3qJsSht93gk5l9krcBcPzAvXR6t+qschF59GE8fOlKzxhlfFuVksMzt2pORDeGvMHZmEltnrM/HSKk/DuDeAqhcx84b6Fb+bwJR7WF2E9OK7MIraYiqvGy9SF8YRUa9tDcmPkzKdFG7KPo8lNYtwGnTEcwPv6iDPECxZaGC/w5G0kb9XxtXXjE8IdcKA5QiWBkTzlnzkNbImUnxtBZhfDXZwjrEKPommol2Xo4r/X/5pRDsd820FE6Se+z4IvulKIZruas8Y/XcDZkweqNieaWTst6zaw73HUTT/7yTb1wwmG0ryobPTRnO4qJZRqLdn3Sfpdh1mgSTf3488tokalNUtD+kJTajaxDosxgymnAZGua6icim2K9mgGUco5OSx4Vz9vZsGx0Iqm7JpmilSWE2bh5muEW8EAjta+GFqMraU9K0R6qDKS6ch84G9qAixdiSwM1ZJ/LRm1m3JMDg8/ZEJsdQaOnCt56jiLSACosUbloQ+SVLAw6YJrhYXdlsISxkUX7tvvDBNHSnE4YoKFLUIeeCbWDs+QckcA8y44MFEWxkCCFBaUyHbrLs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(55112099003)(261022105027099003)(10067099003)(261009220027099003)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261009221727099003)(261009221227099003)(261009223027099003)(261009223327099003)(261021121427099003)(261021135927099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022113327099003)(18002099003)(11063799006)(6133799003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?t2bmxwYzIT/maLkPc6xI+ws8oamAaVkNlzXNMmJHTy6Vrn40IpRr1FWvBggO?=
 =?us-ascii?Q?vXe+8Id2gOM6eve9EZWprVgxd3nTGBlCQEf2VMyjTRuaBXamOb0xeEoQr8s3?=
 =?us-ascii?Q?yBNujnsOcurEo+KRfwk5MwA0frzWGfzeG7HIC7UCNtkwN5SKlnioDWn2qkKm?=
 =?us-ascii?Q?qzjmxg4R4qrm0nHToiDsYC23BNnOEInIsnHspXoi+36lp5trlK9eskMQt3/7?=
 =?us-ascii?Q?zhntQsmbggAJhd5QZB4ahaBsCehrRp1G0MT0JERxE6217LNWbrZDk9Lmh2Rl?=
 =?us-ascii?Q?idkqjmcgwfuSxkSQ4Q3BmyhhhMsx/ytjciwLxmyrzeerGtL0rXhC9FccMiWt?=
 =?us-ascii?Q?MLGcz+PGSspuTfzMDFwtGRZspkPD7Bf5JB60JCZLRPcTj7Bawweo1Uhx0iG9?=
 =?us-ascii?Q?SUCr7cQIn36NkwLDf0lm1WLiFD/xpSHM5UzqRZg063lhqPVnXByZSuA1aIN8?=
 =?us-ascii?Q?TuaPZpTnu5eZZ30GyvQZR23O/5MdZCOiz18l8X/ZoH4Qb+ta465PEO0xJNIh?=
 =?us-ascii?Q?xitULu+OVwssxZDIlIPbzUNaf2nGl6okTv8QK7hPykRqYaJz3XrKlRjCfXtc?=
 =?us-ascii?Q?pPU/X5ODrxGEK/OvmXop0zX05Hd/lejKGptiALz2c0ko0is4m0xJHDKmnGlQ?=
 =?us-ascii?Q?X69ZYE826rBSj6ActT8JpIngerunJ6ykZPOcmA65dly9M0ZC4BM1DNtY9djm?=
 =?us-ascii?Q?3o8x8v1LW1veEj7KmLBNZWFStRM5RHjjbOR7qtx7jLudXFgSGYT9rw2YPyBS?=
 =?us-ascii?Q?FeISPqPVCoaZkiiu7yKcuWLC0DKjhNLd5BoEaJHSEPzVNu/wbchO/k6Gjm5q?=
 =?us-ascii?Q?MooFd0Sr4U43+YVWd+vCnGzCV5fgl1atD1J6UDK6VI8jwdPlU2T6EP1nQny9?=
 =?us-ascii?Q?A/5JfdphTBuIjF3xVywjFSQ81PPdZZEEIzX3AXZuSQPdaH40PFY6/cJvKKKZ?=
 =?us-ascii?Q?+gSg7tH4IO9ZZfbkgRe16oBKbtF094Xaa+ynP0AkkU6EI8bGn9MhkSpYdXoO?=
 =?us-ascii?Q?eWoWZggOMmfG+ZUpnFMPDZ0bladTXLWHtjoifi+7Gn4DYH1jpqOhiohQeo9y?=
 =?us-ascii?Q?7CKOkKNEebzTyt/7rGK7hUGoKOievTVQVjklRVJ06Jn8anBd7ZJJNM8PoucV?=
 =?us-ascii?Q?Y3CPbY6hDh2BA02tEn2RB/yYjEQs19BfPFy7B7bwC2REtTrgLA3PBWMa56WM?=
 =?us-ascii?Q?/wrX26JD7hTT1wwz1wU31cnD1JtDKs+weVYyEL04Zg02Kr3fN+1W2fFIuSvO?=
 =?us-ascii?Q?f4uWQ/SxXvI3oVZmjR36qvc0ZPeYCeaOO1BI3AhMcgd1iFaFw8L5zwCwc9tg?=
 =?us-ascii?Q?gtMLPAihAMZm60C0RBuKkLmUO8zfVQcDcfA8CLS/Kg+1SqInjgn8zIHal57M?=
 =?us-ascii?Q?38mNN3B/5/ahSx9J6AMh5wcSHVZyJMJpi6plPIdRfazVZN8cY8Op33JuKqCr?=
 =?us-ascii?Q?kLs5ixJbNSwW/bV8cBGetQuEo5cNHsMetf3kCuGbRKSol0IR2r1pT+2lmqla?=
 =?us-ascii?Q?GcdTPLmcVry3p5txIIEadqFjDhn2RbStH0v0m4CrmDTKJ7Qlf2OMHBidq05Q?=
 =?us-ascii?Q?ALtEHu6l7bPJYMYN9Zo0JBcnxK5XolaoW/VCCKNUrB8LFLQxHpmVrbbM3/x0?=
 =?us-ascii?Q?qZ1wJ5JVKiVQcvek/6y4ytTa7YKVbyixuO161SpbhjddQMsrazyKWMwQDIn+?=
 =?us-ascii?Q?fkfSx7l/rQkwE+vxUh8bubMAqX9EKjHfefU8DqRZEcnIm/tpZnESq/VQefky?=
 =?us-ascii?Q?Krgcfr+Dy8Rt+VBILMaRPDGFou9raqk=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95268ffd-c696-400b-f835-08df5597d8e9
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:57:58.1474 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 82NvILEpGdR8/dB8cZkRlInvkWo4ge3j4jfKA66NFTPm5T7IUqH/ZNKb+y0UjGq7lxw95C6lcrqbQ28wRHxwdn2euPtL7Ybq5M4upJyK2Pc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR03MB5508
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Introduce a separate DTS for NAND2 boot flow where MMC is not
enabled. This ensures that only NAND configures the ComboPHY,
avoiding conflicts caused by DT not matching handoff ownership.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---

Changes in v2:
- Taken over by Alif, Dinesh has left Altera
- Removed &binman { /delete-node/ kernel; } cleanup as this has been done
  at arch/arm/dts/socfpga_soc64_fit-u-boot.dtsi
- Updated Altera copyright year to 2026
- Add Alif as one of the Agilex5 board maintainers
- Add MAINTAINERS F: lines for NAND2 DTS files
- Drop MMC/SD bootph overlays on the disabled MMC path
- Restore gmac2 status = "okay" to match socdk/emmc siblings
---
 arch/arm/dts/Makefile                         |   1 +
 .../socfpga_agilex5_socdk_nand2-u-boot.dtsi   | 158 ++++++++++++++++++
 arch/arm/dts/socfpga_agilex5_socdk_nand2.dts  |  10 ++
 board/intel/agilex5-socdk/MAINTAINERS         |   3 +
 configs/socfpga_agilex5_nand2_defconfig       |   2 +-
 5 files changed, 173 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/dts/socfpga_agilex5_socdk_nand2-u-boot.dtsi
 create mode 100644 arch/arm/dts/socfpga_agilex5_socdk_nand2.dts

diff --git a/arch/arm/dts/Makefile b/arch/arm/dts/Makefile
index 22f10c8ecc5..9269bd9f338 100644
--- a/arch/arm/dts/Makefile
+++ b/arch/arm/dts/Makefile
@@ -418,6 +418,7 @@ dtb-$(CONFIG_TARGET_THUNDERX_88XX) += thunderx-88xx.dtb
 dtb-$(CONFIG_ARCH_SOCFPGA) +=				\
 	socfpga_agilex5_socdk.dtb			\
 	socfpga_agilex5_socdk_emmc.dtb		\
+	socfpga_agilex5_socdk_nand2.dtb			\
 	socfpga_arria5_secu1.dtb			\
 	socfpga_arria5_socdk.dtb			\
 	socfpga_arria10_chameleonv3_270_2.dtb		\
diff --git a/arch/arm/dts/socfpga_agilex5_socdk_nand2-u-boot.dtsi b/arch/arm/dts/socfpga_agilex5_socdk_nand2-u-boot.dtsi
new file mode 100644
index 00000000000..939572495c7
--- /dev/null
+++ b/arch/arm/dts/socfpga_agilex5_socdk_nand2-u-boot.dtsi
@@ -0,0 +1,158 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * U-Boot additions for Agilex5 SocDK NAND2
+ *
+ * Copyright (C) 2026 Altera Corporation <www.altera.com>
+ */
+
+#include "socfpga_agilex5-u-boot.dtsi"
+
+/{
+	aliases {
+		spi0 = &qspi;
+		freeze_br0 = &freeze_controller;
+	};
+
+	soc {
+		freeze_controller: freeze_controller@0x20000450 {
+			compatible = "altr,freeze-bridge-controller";
+			reg = <0x20000450 0x00000010>;
+			status = "disabled";
+		};
+	};
+
+	/*
+	 * Both Memory base address and size default info is retrieved from HW setting.
+	 * Reconfiguration / Overwrite these info can be done with examples below.
+	 *
+	 * When LPDDR ECC is enabled, the last 1/8 of the memory region must
+	 * be reserved for the Inline ECC buffer.
+	 *
+	 * Example for memory size with 2GB:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>;
+	 * };
+	 *
+	 * Example for memory size with 8GB:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>,
+	 *	      <0x8 0x80000000 0x1 0x80000000>;
+	 * };
+	 *
+	 * Example for memory size with 32GB:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>,
+	 *	      <0x8 0x80000000 0x7 0x80000000>;
+	 * };
+	 *
+	 * Example for memory size with 512GB:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>,
+	 *	      <0x8 0x80000000 0x7 0x80000000>,
+	 *	      <0x88 0x00000000 0x78 0x00000000>;
+	 * };
+	 *
+	 * Example for memory size with 2GB with LPDDR Inline ECC ON:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x70000000>;
+	 * };
+	 *
+	 * Example for memory size with 8GB with LPDDR Inline ECC ON:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>,
+	 *	      <0x8 0x80000000 0x1 0x40000000>;
+	 * };
+	 */
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+		u-boot,spl-boot-order = &flash0,&nand,"/memory";
+	};
+};
+
+&flash0 {
+	compatible = "jedec,spi-nor";
+	spi-tx-bus-width = <4>;
+	spi-rx-bus-width = <4>;
+	bootph-all;
+	/delete-property/ cdns,read-delay;
+};
+
+&flash1 {
+	bootph-all;
+};
+
+&i3c0 {
+	bootph-all;
+};
+
+&i3c1 {
+	bootph-all;
+};
+
+&mmc {
+	status = "disabled";
+};
+
+&qspi {
+	status = "okay";
+};
+
+&nand {
+	status = "okay";
+	bootph-all;
+};
+
+&timer0 {
+	bootph-all;
+};
+
+&timer1 {
+	bootph-all;
+};
+
+&timer2 {
+	bootph-all;
+};
+
+&timer3 {
+	bootph-all;
+};
+
+&watchdog0 {
+	bootph-all;
+};
+
+&gmac0 {
+	status = "okay";
+	phy-mode = "rgmii"; /* TX/RX clock delays provided by Agilex5 I/O hardware */
+	phy-handle = <&emac0_phy0>;
+
+	max-frame-size = <9000>;
+
+	mdio0 {
+		#address-cells = <1>;
+		#size-cells = <0>;
+		compatible = "snps,dwxgmac-mdio";
+		emac0_phy0: ethernet-phy@0 {
+			reg = <0>;
+		};
+	};
+};
+
+&gmac2 {
+	status = "okay";
+	phy-mode = "rgmii"; /* TX/RX clock delays provided by Agilex5 I/O hardware */
+	phy-handle = <&emac2_phy0>;
+
+	max-frame-size = <9000>;
+
+	mdio0 {
+		#address-cells = <1>;
+		#size-cells = <0>;
+		compatible = "snps,dwxgmac-mdio";
+		emac2_phy0: ethernet-phy@0 {
+			reg = <0>;
+		};
+	};
+};
diff --git a/arch/arm/dts/socfpga_agilex5_socdk_nand2.dts b/arch/arm/dts/socfpga_agilex5_socdk_nand2.dts
new file mode 100644
index 00000000000..e1a740277fd
--- /dev/null
+++ b/arch/arm/dts/socfpga_agilex5_socdk_nand2.dts
@@ -0,0 +1,10 @@
+// SPDX-License-Identifier:     GPL-2.0
+/*
+ * Copyright (C) 2026 Altera Corporation <www.altera.com>
+ */
+
+#include "socfpga_agilex5_socdk.dts"
+
+&mmc {
+	status = "disabled";
+};
diff --git a/board/intel/agilex5-socdk/MAINTAINERS b/board/intel/agilex5-socdk/MAINTAINERS
index 4a52891e015..43578ff3eab 100644
--- a/board/intel/agilex5-socdk/MAINTAINERS
+++ b/board/intel/agilex5-socdk/MAINTAINERS
@@ -3,8 +3,11 @@ M:	Tien Fong Chee <tien.fong.chee@altera.com>
 M:	Teik Heng Chong <teik.heng.chong@intel.com>
 M:	Jit Loon Lim <jit.loon.lim@intel.com>
 M:	Dinesh Maniyam <dinesh.maniyam@altera.com>
+M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
 S:	Maintained
 F:	board/intel/agilex5-socdk/
 F:	include/configs/socfpga_agilex5_socdk.h
 F:	configs/socfpga_agilex5_defconfig
 F:	configs/socfpga_agilex5_nand2_defconfig
+F:	arch/arm/dts/socfpga_agilex5_socdk_nand2.dts
+F:	arch/arm/dts/socfpga_agilex5_socdk_nand2-u-boot.dtsi
diff --git a/configs/socfpga_agilex5_nand2_defconfig b/configs/socfpga_agilex5_nand2_defconfig
index c9c7077be91..a6a8c34c9b1 100644
--- a/configs/socfpga_agilex5_nand2_defconfig
+++ b/configs/socfpga_agilex5_nand2_defconfig
@@ -2,7 +2,7 @@
 
 CONFIG_ARM=y
 CONFIG_ARCH_SOCFPGA=y
-CONFIG_DEFAULT_DEVICE_TREE="socfpga_agilex5_socdk"
+CONFIG_DEFAULT_DEVICE_TREE="socfpga_agilex5_socdk_nand2"
 CONFIG_BOOTARGS="earlycon panic=-1 root=${nandroot} rw rootwait rootfstype=ubifs ubi.mtd=1"
 CONFIG_TARGET_SOCFPGA_AGILEX5_NAND2=y
 CONFIG_PHY_CADENCE_COMBOPHY=n
-- 
2.43.7

