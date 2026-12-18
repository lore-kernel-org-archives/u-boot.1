Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D49606A69D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 12:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=goRNwfNW;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Na2fhq10
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C6ABD40C38;
	Fri, 18 Dec 2026 12:48:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6V3ZnSAF3Qvd; Fri, 18 Dec 2026 12:48:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1473140BAE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797598093;
	b=UPhGMpYyqrnW5TaSqG3Aj02pe94iJF+DZljhiMWGb+tbMOu7Vf2iSpxewVFeQK4s3CG0
	 GjXAzuZfpfdnNLP4okjmnyREc5Ax4T5HLZIOZcZqihEFiMgjtSTpfhstTC9QfTxFz/yxz
	 L44/MljWDcqyPHeb6rkjMAU52noM38T0cJPagtfz708KTM2/nj6qZ7dZGNlFSyCV9SZ5R
	 bHF1qiAUDoO/uV9vLaIX6BE51HsN4GEfWvLePMuPk2RtNI3Ah6121T1ccjekROkq4O/rE
	 4kKdJjhJLjReA4xm/gqOUDyPp2B+5Oivx4iLRjVze2VprZYxblRWIUxCcSnUFl8d15Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797598093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=p0GvEsmZ36JmVuBZg/HBDsyZxG5c3WQG65YQ78m0tGI=;
	b=UX6MLerkrVZBTFEBd3PMou031GR0OhJnpRwJENT3zs+uaddIQ4dHLLxbmh8O4eZ9pOw8
	 ZvUTQC9PmcPXaZdsJLTrwQ7vszsCj0VTKPEdwkq1LsLime0QlEnnDFK/CB7FR7e2EQoHC
	 WsPcRIsW30WvfZiW1Yqsp6FO/4viWs1ArGcq3ySmFjR8UcZ95e7r0hmfdolUkgn3Pc/pA
	 V5Z9vFasYbAKDdIPgXFy6Fha6K9E2wRenPJpN/o3XsoE4QkXWG4gtVTFIjEfiHzsbhOF3
	 J2a1nZQO8zuG8fsLJL727X0COt/bvn/APXnQxkZ1yrK9P+ZHOE3xYW+Hf5cYEYs8KSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797598093;
	bh=p0GvEsmZ36JmVuBZg/HBDsyZxG5c3WQG65YQ78m0tGI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=goRNwfNWoHTwsIAECa3sECR/cN6Ea8iqSuBy/KgO0QePtF1u+aPg7bc5igqG8XwCl
	 dZWFRSF4y6tdefas9Bie/CGNDDbdSz5iO2r7YqyJflGxV+f1QAgV63BKbFY4/MIiNi
	 F1uubzTvmS0Zv78ViRx8Dw9Hj8j2vefh7EjXmqNELiwhnb1xz1XMuXksqM29bO9CDO
	 ESVmHpFPADRbi5w5orpgondJ4VvLMfYYBuQJ8JZcvh0o/xcWMQPUZi1CMIqDyY8fTO
	 ceX0T1nv3r870Ml2qDMMOxVIEeIgdfvfgJZMgupfPD4Mz2OKC7BTCLeslKiVivY1rK
	 ZX+PK1kMUKWXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1473140BAE;
	Fri, 18 Dec 2026 12:48:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9002D169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:48:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 760D8606FA
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:48:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hIyIVzSaaMm9 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 12:48:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D344606ED
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d405::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d405::;
 helo=ty3p286cu002.outbound.protection.outlook.com;
 envelope-from=yangshiji66@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=Na2fhq10
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d405::])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9D344606ED
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p0GvEsmZ36JmVuBZg/HBDsyZxG5c3WQG65YQ78m0tGI=;
 b=Na2fhq10VquAVqM7SK2gqqM37tmLBv8HDt2aO+dXk5bvHoT2hDiEHcS2DnzX0DD3Fhp38yyJdYbvHoYeNZ8S/bxEayznzTorCBdLayAwtBY7BXjSIiI1jIxsJaeKjYZ1wqyrmG9f1l7XCyTsuvEoMaleGV0KSxOmITUeV7HJOwklMnIAKEJO2SW8B8cuZZZEVqjM06ItlGRMJrTZEGbxylQiRivlDVuYWrdymLQAStnBhNW4aX8/Ng+5TFWvNv8stUUk2u4QXEWLC8efxWqCtD63ybL+P8qGA8L9tCEiKEuT2rI/r0wQgWvNmIT2UocRW9DkDzayHCsUkkK6tBlNjQ==
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14) by OS9PR01MB12278.jpnprd01.prod.outlook.com
 (2603:1096:604:2e5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:48:06 +0000
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2]) by OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 12:48:06 +0000
From: Shiji Yang <yangshiji66@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Suraj Kakade <suraj.hanumantkakade@amd.com>,
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Shiji Yang <yangshiji66@outlook.com>
Subject: [PATCH v2] Makefile: tune LZMA compression parameters for smaller
 binary
Date: Fri, 18 Dec 2026 20:47:24 +0800
Message-ID: <OSCPR01MB150190529C3AE6CE9D3A7DE60BC5C2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0012.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::15) To OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14)
X-Microsoft-Original-Message-ID: <20261218124724.809955-1-yangshiji66@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSCPR01MB15019:EE_|OS9PR01MB12278:EE_
X-MS-Office365-Filtering-Correlation-Id: 645a4a4c-2a6f-4e36-8068-08df5d052911
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|19110799012|8060799015|25010399006|51005399006|4140399003|260925184616899003|24021099003|15080799012|10092599007|12121999013|24121999003|5062599005|22091999003|5072599009|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?NF1d9c/w8D7I27pIxnv4P5LVGDVLX319wKqLBGx2+iHkvoEjSRzccitWkCw+?=
 =?us-ascii?Q?R4+OUnQhDtPzzIQbvnW0HdWBaul5pgRZ7HMtbnFWsPlR4zyCT7bmubWGMd73?=
 =?us-ascii?Q?CyWKGAp2QeJvhmVebfvQsnyMdWzyDQHFcnAnX7N3jaOVHKiVoyF2xUXDC7ad?=
 =?us-ascii?Q?9xwWAahsMkD/WZ08YBt+pEz4A3rM4nTd6Cph0FW7ZiAOXU68yE+kDIHmmga3?=
 =?us-ascii?Q?m9LfKEh9WmpNctUIbdx3R7cM2EP2IQjbJWgP19cZhIryZP5Yk0F7596/+jLV?=
 =?us-ascii?Q?bJ4+9QxC/kLNw8uw4ABwLZTmbXcrnTNmBhuEHdTkLIIkb1Nfh9zRk8q56C8E?=
 =?us-ascii?Q?v0M4hIDyMak5eFl2TFX+Ronrb7Z2+dVVoSm3BPjs6WWAPmawn1UIPKZCse/L?=
 =?us-ascii?Q?dkD9Y8z8ewlSh5nNNwerk1MYd2MIbPmrnihaR//rK6GL1A0I4rJhUajVtJV0?=
 =?us-ascii?Q?x0C4xXLKJaRe/SD8gg93gnlRADShnOKQI897WTnQjz+VFW0RsipeKOxuTGTT?=
 =?us-ascii?Q?KsBcbPGZpIGoM1Zt4BMxPdwSIYbQuOd2aCbNPRnkDOlAu3SnpMBztvvolE/r?=
 =?us-ascii?Q?PLVSuMH4YsX7uuHAuBr7LzJmiHK5KA78RHIqa0W797SlPhXsLz76hTXnm1g2?=
 =?us-ascii?Q?hBl3QVW3QsU6K0hLvW8JYDBHhykjuR7rVAZS3nSb0ORwczHGzVGT4iElEcvf?=
 =?us-ascii?Q?Gl0rtzb1KtOlW1L4S8VZl8vSvJvrBfujflIzThiBCeBg9NLxKEoJ7RIH1sIV?=
 =?us-ascii?Q?y8NwZYs257duF9e7+Hi2g/GlogLjQJxCPywOKURFfyhQjIdAP1alXDrfcykO?=
 =?us-ascii?Q?mb0k22RV1qnbzL+LJhDfVFSAaH9KSObx6H7bH14ixvxX7dARqtR2TdVtxOVY?=
 =?us-ascii?Q?UpWaJAmgMXqJewLzOYauzBZRe2HODPGEn8x7EcoB1gWlJtsrYPDQrYhwU7s4?=
 =?us-ascii?Q?2F+LornsnjtA3XkcDDqosY8jjPBvXPQ/HXWKoO+KSPkY/xbEb6Ii7tDCydSt?=
 =?us-ascii?Q?Vs8ZitRqRZTPE9sXG09Rr0AeA1WxCXLQOQ7g72psZ91qkgygQi1zQVDA79tw?=
 =?us-ascii?Q?F0shKX9zdNjbioJPbzDF7mjRecFTNfaeKXYENxEbDdwI1nn+/dcIaYRfP/N5?=
 =?us-ascii?Q?ReVqi8Q1PeMu?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ixDdQMqxAL95gOnWoaFPl5w3EkaNDXbyoO4aXi2SZrPf3sZmjHobnyliG348?=
 =?us-ascii?Q?DC7SFEt1hz5o4GmcoBYMpLAZRYtO/PX7UbT1pedgtRg+VhlL3PaTOGlxtBxn?=
 =?us-ascii?Q?pTj24aG94BBRvIDaZVkrmIhzAKhqt+b/7iBw7dPlNry9ZlLSHjOrpTZaLLkB?=
 =?us-ascii?Q?djXVTgGO4K8dKRXAInFC/FAAYkRGNnK3wJlTG5YG3gYYN+5zEHLF3IlacSQ3?=
 =?us-ascii?Q?dqkOODp1pOtt1CUlE3f2HPRWPfMaesywOEdeVhfSiTNiiY0712aK4e+OAJFp?=
 =?us-ascii?Q?eHRkaiuCw880zDkqoOq813nF0jyQPAcWpCYF3cdfavRkVuD8JUyoRTz0Uw7c?=
 =?us-ascii?Q?T47oizK9XqlfNZRgn6LtKSykCOiMnpvc3RMV5/RWfwtJjTpLO59s0f5LuvZH?=
 =?us-ascii?Q?MHFIX1vRoq9BA2kM1Emo9tiSJpY7sixLyowBl+zQTrvPdk3rLDACNrVm/0O6?=
 =?us-ascii?Q?kaCUy78dI9AeBFuXPAZThfnHQl8Ynrak/Kjy9EO9MaPYkw7ceQL9nfKRMO+h?=
 =?us-ascii?Q?qt2z5ojaAJU9rxgUGQ+ucGcVK3tWwqQPRm08tTG3gZSZKU/XE//ARPV7L4Ie?=
 =?us-ascii?Q?s2iuR6tYaDRgz0Y5v7wGcBlFvGkSvjTCKIVgdCwClL5Ng/8WcBCuyZFzm2GX?=
 =?us-ascii?Q?C0w8w+oh53LY6lWEoOypGA3m46fVuADK6vJ7f2ay+QFwT2K0Ujh+blasHpMD?=
 =?us-ascii?Q?FxcUFeuNU0ekvFGmxeoStc30PAK86CN0ITC3T7dtlcAqvrusYdBz7KWjtIDu?=
 =?us-ascii?Q?X+r2hixCcVqGxygs63goh/WPJdjMcwIAYxHr+PcvF9GtDldtQ5y0PiCGV0ST?=
 =?us-ascii?Q?WHfa0TjRjDiW4iNG1cilcPZbJMZRLAqhZOuw6ZPUeivCeJPb6ODx0XzprKhL?=
 =?us-ascii?Q?fNvooATpvXTL7liMIp0hW/mSfvtBHp4B6Xp1LkArqTVpwhYa6+9cmcTVqWUi?=
 =?us-ascii?Q?YDNJr96M7T5ozDFtN8Dm5fBHLGH2aZJ6XUgwuVIYc2mOeW3l/6WuO7NM4ffa?=
 =?us-ascii?Q?fRfdVFTqR1DtvaiGGU4pLqKOAMh5UUAKqXEfTgLZDfXE08CJlN3XQeqLg4Wx?=
 =?us-ascii?Q?peF8czaoU7QbFjHw1xji3/jGk4dRMDnpWlTzL0DFYak9mMbLDUjPaguBlH/h?=
 =?us-ascii?Q?f9GEUntHd6QUzPdX/65dd+bkmmPwl+pyl05XmVCV4wOEcRiQV6s7ujchjjZg?=
 =?us-ascii?Q?Q0M0U7Op3+f1spykeFWp1jwDXKcgxLMtSUpY4fLR3wr3sZ1BuTreXQZ1xY4t?=
 =?us-ascii?Q?GFFSNXmp9ZRbH+YO8QCBOGjxBX+iI/Zayq2ESpCyWvkCeuRCmqD3c5zXsKiD?=
 =?us-ascii?Q?rTnbFV1eV4igkruypHedFTLfj7QfjPfM3BpWm2vNl4m+4vBb8GJeKdE1cJ2/?=
 =?us-ascii?Q?QSTQKqCX27h4vz+H5uNS2XTu37QO?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 645a4a4c-2a6f-4e36-8068-08df5d052911
X-MS-Exchange-CrossTenant-AuthSource: OSCPR01MB15019.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:48:05.8622 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB12278
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When xz-utils exists, use xz --format=lzma with lc=1,lp=2,pb=2. This
reduces the image size by ~3 KiB for gardena-smart-gateway-mt7688
(274128 --> 271138 bytes). OpenWrt uses these parameters to compress
the Linux kernel, and my test shows that this combination is optimal
for the program binaries. Legacy LZMA utils lack support for these
options, keep the original lzma as fallback.

Signed-off-by: Shiji Yang <yangshiji66@outlook.com>
---
v2:
- Simplify the xz utils check, suggested by Massimo Pegorer.
- Add description about where these parameters come from.

 Makefile | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Makefile b/Makefile
index b7e0cf5dc12..ce954aca07d 100644
--- a/Makefile
+++ b/Makefile
@@ -1359,7 +1359,11 @@ quiet_cmd_pad_cat = CAT     $@
 cmd_pad_cat = $(cmd_objcopy) && $(append) || { rm -f $@; false; }
 
 quiet_cmd_lzma = LZMA    $@
+ifneq ($(shell command -v xz 2>/dev/null),)
+cmd_lzma = xz --format=lzma -c -z -9 --lzma1=lc=1,lp=2,pb=2 $< > $@
+else
 cmd_lzma = lzma -c -z -k -9 $< > $@
+endif
 
 cfg: u-boot.cfg
 
-- 
2.53.0

