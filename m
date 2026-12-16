Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AAD606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 03:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YWEqdsBT;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=NDuXlnYq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 143C560DE4;
	Wed, 16 Dec 2026 03:49:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t5wlUEhTqhQv; Wed, 16 Dec 2026 03:49:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 60ED860E06
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797392978;
	b=KP13DkDYCfm1dGPTOI6K4uBh4MMZ6ZPPCw1xM4YuvHjju6cxrlhymvIibysV1A2kTmYd
	 eR8X6w6SCEOItl6UAEAyU08fXt+QXIL4d0Xz5MfGrswZ4t0C2g1LIhafuXF44ZExAixLh
	 ZuzqteMGquhKfNPvPjg3OCC4jsCd6iKg1ZeE6xYWJrW3VIe6DcPkFKQ5bR5QGvO0gdWDV
	 Q4NWUfvbPPPLjOxahtaY646Qv2uDDC318mjtCBo/CrPThh703L0e3EijNz4QZGHp9i3g2
	 KHbVnniPKBWJ+hK9FJ5Mkm3twgK8Y4ONYArs3UjDmU7ph2sHUbjRA9SEJBOizQRnGvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=0tcG0KQyXBIjD1ikcalT2EjbexEHZ2kHE+jYF5cocaM=;
	b=BLrITNBIIcT/1tP2lWjCBBAJKymcN/hZlHtWA62vZbkwoR097d7qyX757eaDoCfy190P
	 nAtHdnqTfQVnkquKjuo5hM2wwSGB5D124yGwpKDBwh3bFMYmP1NkoBp8ssad5JSLRaX8M
	 O+Ss2DANL+g/sJpnKKXU/JxP22oZBnY/YHYz5dZNFxPrL8nbqXJO7SwD0QTj1w/j/PnJN
	 J/ajNqYCLkcptkm7EsFsdjxapTUqxwwV3uWom/41hgWnDOsvx0nBJ3ZR0Yt9mBLPOat2B
	 BMm4YJHGtVHWqgrDW8h2m4SIxbqjArqbH3nrGxe3RjiI/In6mgDjY5U/4vJbwA/k2yw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=phytec.de;
	dkim=pass header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=NDuXlnYq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797392978;
	bh=0tcG0KQyXBIjD1ikcalT2EjbexEHZ2kHE+jYF5cocaM=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YWEqdsBTSZ/VimmMfz4RginwoHWw+N5TttpeIUED0zuWQgZHSrg/7hcfmLZB0173F
	 JFxlWmEiSTLRuxc+r53uZqwPDrO/gCQ8FeLJFTW4g1lB4ABdaEzkkyhqJm+lmusk+J
	 +ymQlkcByb9pizmic8mwNoXzCtnXYJ4/ScgkCe1C5Nf8xm6AewRzUYL5Cq2UIZ/dVf
	 Fag4ASU9/+ttS8jrJetP/STdsCzBnArHuQXSnSCutOTSEwbXqB3N3Ew17IYsJOiyvS
	 E+x/vw4v70pAFIDuXDmc1Xti2WQivBVHMDKIxC2czBdjBbHELBjB0FO/vHnXrUpIH4
	 s4+XXdyVbs1tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60ED860E06;
	Wed, 16 Dec 2026 03:49:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 44D2C105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 36E1460DEF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bwL8N1yNX41s for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 03:49:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5BBF360B20
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=NDuXlnYq
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5BBF360B20
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0tcG0KQyXBIjD1ikcalT2EjbexEHZ2kHE+jYF5cocaM=;
 b=NDuXlnYqUtqfL5pXgcmd6R6EUEq9LecoY75wKutkUxdgvvQpLYiB6K42CssvlpMrfNOgGV5Bm3/x8X6ORjmHliNgXS9JKwtB1g8eG+CTL2dQwScqdwgMi1gkk8ueIVt6f4h8zwf0femfmBkru6A2A5SLRrSJE4/NtHlABFmqU07rpr19tXjCUn9vs9Eqth9aNMT+IrU3QeESt8GgNDuEqbzz0se6VGSZ9UlxrYcaQalCpJDLo+fvX4rJYYNTTgNcwm6Y3GMMujEvc/Oh9o3qBKia6qn4eg90giXyIe9/gAeUCqocnF1C275qCpwnZFzsVc8AlsqTlo8xpFBXliOO7Q==
Received: from AM0PR10CA0021.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17c::31)
 by BR2P195MB976635.EURP195.PROD.OUTLOOK.COM (2603:10a6:2c8:18::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 03:49:26 +0000
Received: from AM1PEPF000C1AD8.eurprd02.prod.outlook.com
 (2603:10a6:208:17c:cafe::65) by AM0PR10CA0021.outlook.office365.com
 (2603:10a6:208:17c::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:49:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1AD8.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:49:25 +0000
Received: from lws-haller-privat.attlocal.net (172.25.39.212) by
 Postix.phytec.de (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 04:49:23 +0100
From: Dominik Haller <d.haller@phytec.de>
To: Manorit Chawdhry <m-chawdhry@ti.com>, Tom Rini <trini@konsulko.com>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>
CC: <upstream@lists.phytec.de>, <u-boot@lists.u-boot-project.org>, "Dominik
 Haller" <d.haller@phytec.de>, Wadim Egorov <w.egorov@phytec.de>
Subject: [PATCH v2 4/6] arm: mach-k3: j721s2_init: Call board_detect for non
 TI boards
Date: Tue, 15 Dec 2026 19:48:54 -0800
Message-ID: <20261216034901.744538-5-d.haller@phytec.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216034901.744538-1-d.haller@phytec.de>
References: <20261216034901.744538-1-d.haller@phytec.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD8:EE_|BR2P195MB976635:EE_
X-MS-Office365-Filtering-Correlation-Id: eca0a65a-a52e-4360-0694-08df5b27942f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021121427099003|261022075727099003|261026121527099003|261022115727099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: xbGjJchGhyJO1KicZLLKCmjkJyDJTmSJHpmd9CYmOxBbTYDuBaBLuLfjlOWEp1S5mSoN8fAVRAkUg1+F0GK19XPsjCRAjkECHurdP4LUwo9oqIyJIzrh2azEImokcMPsG04mjlmmF2oF/emrIG2GIukAzDpCooB2fMVk0PaUAVJmLAvnEPMBbzU9wS23VvqvC9e2fCgct44jDm7uiZEGOW180e9Xtev2ncnM4omdW1KlL51w6Gd4+QwoH41odE5Oxto6AEu1CN9ZnFcUjLg14y5gke4C+W6AZBFXMXpIHLCPIgewQ4rMSAgNTzOwStYV/URx+owCJQC8e+OhR0+tMHxTIl3dl61nzvHLqAvSans7eWzQp0RX84mRyiRAdUlBBws6Etp/V/9l40imu+WNyFU2yQqJzPEkGCVg5BcgF016v9xWiNluYnQcEFpK+ZLHXE/qEGb3JpoYAu5tIrSfh0B4R4+03h9zPyDivUgalJO4hNQfiZlhHg+lNCLcg0qWzpny5pWGjpGN5nROlthvQTwrYycRDn33SlTBWenivHbRQM4VbaKnxU0DVBfTQVy/ipUIeZ3E76FOwUCND1MpTI4SHAUzkDsHksBoVbE/b12UW5/fq0f44OH0Mv0c9ofwqjDKXUR4baaSrGowzxWNM/OJRHE8iCTKqaCko/eEt5pEayytZix/DICumAn5RG8ARBGKCnDtxhOgKn6/GG7BGw==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022115727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rYW587wNPbhgtpbirVgXvDQEvx2B0XmWzg7knwSEqf6M5jN6qi2ZOlFAmoEZsQyMFcbmMwt6Gav6VtNOUvEV6QBv0T9uduJBsOcwL/W7QLTn5IPnOMWN5AcCJIPaPAU5eTvJbfqDyZCDvgOJ7JTbRCrpOMPlhNW7oLRSNTeL0D4lmfMkTi0Iic2P7hKvLp8xOYvDDHejKhpPsZno9c7w9jy/bXipvsGSuwziAgjp7VtAqsHFkNGTqmNkHlaqzMYdZoi0N8w2p0aiLbocmzGTDmDGRZBQQRHZHZg/odJ5cjvY4zHXR0FBVu2+1GCIeoSyA75WtLhV/wcXoQ9F3oWz58p2u0FSHZE115HMTZq76rT30Ecxa6K9WqfYuXzGhkP3Zwr/dSm9B73pr6LCPUfldTwTOETX8bg4FmpeYUwkvEDwvC7+IIlwT2Y3D3SM9yom
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:49:25.7459 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eca0a65a-a52e-4360-0694-08df5b27942f
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2P195MB976635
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

Call do_board_detect outside of do_dt_magic to run the board detection for
boards without TI_I2C_BOARD_DETECT.

Signed-off-by: Dominik Haller <d.haller@phytec.de>
Reviewed-by: Wadim Egorov <w.egorov@phytec.de>
---
 arch/arm/mach-k3/j721s2/j721s2_init.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/mach-k3/j721s2/j721s2_init.c b/arch/arm/mach-k3/j721s2/j721s2_init.c
index 780d853423f8..8e6e4c35f807 100644
--- a/arch/arm/mach-k3/j721s2/j721s2_init.c
+++ b/arch/arm/mach-k3/j721s2/j721s2_init.c
@@ -341,6 +341,8 @@ void board_init_f(ulong dummy)
 	k3_spl_init();
 #if defined(CONFIG_SPL_OF_LIST) && defined(CONFIG_TI_I2C_BOARD_DETECT)
 	do_dt_magic();
+#else
+	do_board_detect();
 #endif
 	k3_mem_init();
 
-- 
2.43.0

