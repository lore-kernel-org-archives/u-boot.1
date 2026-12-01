Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604E9606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 00:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lBTC1glO;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=BGAn6nDj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D2214077E;
	Tue,  1 Dec 2026 00:47:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hy5Dw7rNzBhz; Tue,  1 Dec 2026 00:47:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 753144077F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086043;
	b=JzeO15IVuh/T6lkjv896eoscbpgX61nb22QBnyALLyl8gcDEj8+D0q5TnrfdG2kKeL6G
	 C4kRWU7rx8MCyy7mTOhSrN5YXyuEuFcYTD8wHcJzuLmC79Sn996QGVor4H7Ue4iT3TTr9
	 BHdTLZHuD9dUlJpVVlwOcvs0QssFjJFz41gfU1DYr4BAdo3SOkgf+sb0dONMbt12rnK+V
	 leGXdd0qIm59Ygt6aD5KHrxEXARqGSHiHImiiLzlIMfgKZLwhloGwROcqYQT8PWAa+LCG
	 Q0FxeJpn7BTHVSO8h1r/K4ayfk2L7yknlXojBUFN0XphDak85cqZ6K0mUsICDxtkq+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086043;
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
	bh=4MGN0SbYJCKi6Qpy2ft53TLdESlkm2bjbNdf8f01f4I=;
	b=rhW999a1/maJ3JYw7IyxjIerLfMXmKFlUR/SUG5LOx7KUtkTy48dr6qVLVgaIycMcNFl
	 6DKbDEaqyCSjNR29HzZcIb5MyZlfEvYQGG9Y/gIkm0GxIGg0RG/87FeSvzhXiMSpJI244
	 Ib1ix2AN1q9E7O8Dlu78CPyXqRNFtCat+959JKfKX030dzXxvzKYAgi3UPdEkVfgLburW
	 mM7dSqrA+nZcdh8aW3+zU48M9DfohMBEeYIkwPSy+HNvZcupfV9BH4dq6X33u/wFJg4GV
	 YG8rOSdGXDXzuPLlRD5nfG8ZSughBibUB0f6iYLmmKDfONNGAnvxaHAWdKfEwwNQXnA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796086043;
	bh=4MGN0SbYJCKi6Qpy2ft53TLdESlkm2bjbNdf8f01f4I=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lBTC1glOAaEKEeoFZhKEwDpkYC5PWzQqRpPouSreBY4d03pvTxxPLUfJ7JcwboICf
	 XvZRTzxgxrjDpQ59IgEAOWccKHK575dpRmPwf4yx+nzQLAo3kf9edCcGYzRBxXVTr/
	 /GXUotpA2x+thsPl0ErCc5WQafgv3Yhu7lqPSudrSfqm9QyAJKOeQfTcYIG6A6Cpeo
	 ty/rrtuO0iyGRXYwRuiYiwMb613OwUuqb6e+92LrIEwvOotS2RIiybuwUvXFGD7GS6
	 7gaZ/adLSQ8AepPMbzDfISuvdboHEeEklAD+vZShp9AEGK0eKEtpQSE3dnvYfJFmMO
	 GOm3y8SEgq7EQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 753144077F;
	Tue,  1 Dec 2026 00:47:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D2FE49E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2734D60803
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UoWsHY1Hf6EQ for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 00:47:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8F9BD607E7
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
 header.s=selector2 header.b=BGAn6nDj
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8F9BD607E7
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4MGN0SbYJCKi6Qpy2ft53TLdESlkm2bjbNdf8f01f4I=;
 b=BGAn6nDjxQRO21d6psIxf0UjUcpaSav1msNGdStiBloU4lb6tl+CRbqnzUC+RiQJJ2xSKIBjVeDOvQsqW8Gk52kzZ3r3VKXcbxqHHjxkpxvaBPoCx9U7+QjMYBtyQSErvWusATimhNN3SAEuKlqwG9KnJctmadjAlJDiyJeEdUrqxR5Byddx8m2on/LyRn8oUphHTTctn2Bd0krQCGmFfEVDtJlsUdkpn6QPURHHnIeGArX1eWF/jEUgBgHmJDymtuiJaOoWr08c30aofMT21KmmnNLsuOG3hiDo2c1njaNlbonrD+rZFrgQ/IT9CLPIlwKpwpnFZnZOOpMpuELsAw==
Received: from AM8P191CA0011.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:21a::16)
 by VI2P195MB3364.EURP195.PROD.OUTLOOK.COM (2603:10a6:800:329::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 00:47:14 +0000
Received: from AM1PEPF000C1AD7.eurprd02.prod.outlook.com
 (2603:10a6:20b:21a:cafe::48) by AM8P191CA0011.outlook.office365.com
 (2603:10a6:20b:21a::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 00:47:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1AD7.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 00:47:13 +0000
Received: from lws-haller-privat.phytec.de (172.25.39.212) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 01:47:11 +0100
From: Dominik Haller <d.haller@phytec.de>
To: Manorit Chawdhry <m-chawdhry@ti.com>, Tom Rini <trini@konsulko.com>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>
CC: <u-boot@lists.u-boot-project.org>, <upstream@lists.phytec.de>, "Dominik
 Haller" <d.haller@phytec.de>
Subject: [PATCH 4/6] arm: mach-k3: j721s2_init: Call board_detect for non TI
 boards
Date: Mon, 30 Nov 2026 16:46:37 -0800
Message-ID: <20261201004644.381033-5-d.haller@phytec.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201004644.381033-1-d.haller@phytec.de>
References: <20261201004644.381033-1-d.haller@phytec.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD7:EE_|VI2P195MB3364:EE_
X-MS-Office365-Filtering-Correlation-Id: 720921e1-8043-4a8b-377a-08df4f44a3cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|11063799006|56012099006|261021121427099003|261026121527099003|261022075727099003|261022115727099003|261102123227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 7NktHK30igvmL7aoostezZYOuV6RlnAw5sJ9oeIPUq1qFppF50JAnj6iHboBsgrxA59lyT4cRJa0g6Zthy0YQqV2fw20T5+idG8Uy6Iaq1jge3qqN7dApHVaLlMFzcaLPryY3IDJLzeumFSu8sAYPNIQAB2VJifgAwIFFU07qapO/sLErRK8R4Obi/62oZJlWpMtNLQXffurfgIi/6yJML2G/p5VySXldDcDv8ri4QxXQh0eebG57X2yl84H35aniAYfD5V8j47/wXU+l/81Fyzy068/gGFGDot3AG8ZbSVTBwGbwKGGaEIjH3JvXp6GJhRJnpriOimgaWL2xqS1bPa977GUTwuB95OMV6CKoNxCrGxktzv9g1w7z6fl9ajSYLHgSIK/UqcicVKbZt9cTzeQWRtNGDkDVGw2tXXtFmNRGcL92sgN5tlxhW2+RTcCYYcZMcPTzI3ge6lRfwqbDYDAYvWtLfXcnVViktcU2OrUmo4ufYXr0lPsFTPPX3jVnq1RXzoyySloWja59EqUKenehK73rJKo7b3sxst1oyEBtnvBJMdu9YxUD5AApXVoClx9bJW26EEYkNJGQY94l/L3cPurzCrpiMSOCrne6UPdsNXKA0YU2EJt1uAisEPj9Lnsu0lqOKITYNZ2q9N/+rvuXu0NtVb1wl2h+AAAjTxnZlp4ANm5HszX5C2AJw9+3Iy1Xa+TkNKVTYacMKGAHw==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(11063799006)(56012099006)(261021121427099003)(261026121527099003)(261022075727099003)(261022115727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3/wWEISzEHv7C+fynI4dPLIxGtC5H/sh6SlQIsQXryFbrvwGGkKRCF7UIWIklZ1WvctmoSg702WtDdW1KGsbgr3Gu0IyGpY69PPFbL7MyLDIzHUwJXKaWS+avg5lsXu4tJrAN/hQz3PSR7SDEhA8bdhA/Mf2fA3Ki5ahQJV8zLonavQQ7qPJ3LOe2Yaa4kMgKVa6I7g5oce3i8/QucMh13+FCZ/gBzJKpu8XpB9+aD88lwH3lu7m3cYz3MlW/e8EALk1DnE0EEqg3aghLaYIy+oBw/AgnsPGZKbetk+9/iSxBZoaA4+Zpu2/evrbsQopo1CGFR4l4hXw7f64BlANvStnipig7nwPsu7waXDRkrvwuJr+20erxZl731KEQ24wkGwj+ACFoBLbPs8wKh27GlmT6HML+BnLk0uJRPC6hsIkLqunNiLoYSVmcquX7eXJ
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:47:13.3943 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 720921e1-8043-4a8b-377a-08df4f44a3cd
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2P195MB3364
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Call do_board_detect outside of do_dt_magic to run the board detection for
boards without TI_I2C_BOARD_DETECT.

Signed-off-by: Dominik Haller <d.haller@phytec.de>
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

