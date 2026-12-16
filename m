Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1555606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 03:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z4A4gg8u;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=dKAc+h6X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95B9F60DEF;
	Wed, 16 Dec 2026 03:49:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id snzYx1O4pE5k; Wed, 16 Dec 2026 03:49:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B9F9460DE0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797392971;
	b=nU56T5Vp3t4bJXI3nygpSv4AtAty0WgivFi8Ep8jxVDNUacja71/FWwgbyOlxe3RsCDI
	 VR0hQa9xqF/mCPY+ikfFziiVDyYRNmYW+k2VV2fSpxUA6fZy8zVwfXKY6T3s0WxPqxPej
	 Dhz8WuqpR8kZsBryUa70leOSPOrtoYDCWipm7LXG+bdTuDldX39itEr93TCpoE0L2IfWA
	 XaF9G3rLykoe8JMdeopc5ZBYk/sVkKB3T5BpF+4LM6I1fhVWPEdDwFsjVCYp5EUlCslzp
	 ULrrzE/KgW9vvt1Oy+ajc8UOrxvMaHKG8hfp3zuOxjF9bu4PmCJ5iYvSAb8nldV7/mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392971;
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
	bh=/tdRHUgsYWek56HikVPHOIdOL1K7q0D/jpY2KYCw4ss=;
	b=d6hUA1pgASkk5PukAL7OrrDltdPA5zbbMxpM6Cllh6TQT2QbkuUXdGC0FlHFZ1d8JHVk
	 L/petUSXP68M1bNVD0w3zroipmxFbmtF5X4dpGHxrxLSjR9W9PzpZkrmG5t03SZuwKliJ
	 dwzPNwrGDB9yEWtRf6ClTX+Dg+4GlLgvduOQGBlW5REK5lF4r7iMIU9YnYnd7I9Oneb4W
	 zCXyYrYNK9xDUzySxfPH2+KSkjpxcHXAZPs3IECuNkFDZB7yVGxogP109IntUv5ffchZK
	 V7Y13LxPY5DjGW7rKfji5V9qYpcmeUcKQqUekst5i7BSwYW+zZ266VGj+doRipWOBwg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797392971;
	bh=/tdRHUgsYWek56HikVPHOIdOL1K7q0D/jpY2KYCw4ss=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z4A4gg8uCSZM1DZezOGEPWwAuWf2p7+ESxtvO0iVHeAKq56vP2GX8x0xKRinUUQsd
	 1iu+BcplW6TGV84yBJYtSt0RMGdlv+Nw8vSgeihsjlVxiouOQxPaL9pbfMV/qLwldp
	 fCH9lJLkvlPFRsTBWgctF5t3lQWwP1QD+DqXQh/aw591WvZCQhJ3BFjdkAYMkaQrFc
	 4M5Cyrbc90zErntOnZRvEh/Qa8EeRhAF1XL5ejCEifIrJxbXbkNmHCx7v39/GOX5Mr
	 DhpFseDNFTEcPLsqz4lmaZ0Lkg6AWzvPoRuRGRk2OwBuQ1EZtGCjxHCWilx4ZwLWcz
	 bG7R1UGTBrs2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9F9460DE0;
	Wed, 16 Dec 2026 03:49:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 63A02105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 543E540681
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8_NNCbWdLUfZ for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 03:49:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7EC1140677
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=dKAc+h6X
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7EC1140677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/tdRHUgsYWek56HikVPHOIdOL1K7q0D/jpY2KYCw4ss=;
 b=dKAc+h6XnOPwNtkP7cXHJnCErXwAwOVk9V+XA6RCOLFBUFMywOquOXlpRZKlX8So1OaRNRiXgjan3B5JJsvT5bX8eQ+8DAO4Q8P04MfyhKWjHpcHAZWm61KzZhbyqlC+zx2HbJ1XJaytoHHN055G2bdFt7GIkckKCATzfFnpWT1zvoMWvRpSrOHc03zxpNjqasvaFq9/E+SA+sjQ7MVkEs45OZ735F5cAXieVxaimdPYcrN/UOGNMLbYzUoNXHPJbJO1os0U5H52ri99ddK7nFsNZp6UwN+PgkkiCYx7dZB9KXKwB3DfZtqaWCSVjRZbY/2imBGSwM30MCeLWCmApQ==
Received: from AM8P190CA0020.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:219::25)
 by AM7PPF5F4DAF4C2.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20f:fff1::74d) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 03:49:21 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:219:cafe::59) by AM8P190CA0020.outlook.office365.com
 (2603:10a6:20b:219::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:49:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1ADA.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:49:21 +0000
Received: from lws-haller-privat.attlocal.net (172.25.39.212) by
 Postix.phytec.de (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 04:49:19 +0100
From: Dominik Haller <d.haller@phytec.de>
To: Tom Rini <trini@konsulko.com>
CC: <upstream@lists.phytec.de>, <u-boot@lists.u-boot-project.org>, "Dominik
 Haller" <d.haller@phytec.de>, Wadim Egorov <w.egorov@phytec.de>
Subject: [PATCH v2 2/6] board: phytec: Add phycore_am68x to som detection
Date: Tue, 15 Dec 2026 19:48:52 -0800
Message-ID: <20261216034901.744538-3-d.haller@phytec.de>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADA:EE_|AM7PPF5F4DAF4C2:EE_
X-MS-Office365-Filtering-Correlation-Id: 86225197-7ddc-4801-0ef2-08df5b2791bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|56012099006|11063799006|6133799003|22082099003|18002099003|261022075727099003|261026121527099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: cCFeTAVjS3KneoFrz5Bj8vEiGl+PaOBT0COGw22TEvegz/SKcxSygECiQ24fOrZKiO81b3qJvpSNQqbLUoUgX1biL/dx+QG50RluRe6jqrNrIagH7X1sTiXYXU5+F7Q4EMOAZ53LygFBwTa2lHV3nFCIX9gOXyyHlFEWOFzfD1n912b7pLniTd4I+qWUVmXkyETTEJEJv3+cKHAuyv16eHYuh9jLvrpW3aZjEUpKLPDvlNKrd245mB5SWZDkR4XP1Uc2l0XonkZRLX2r2cBUoqP1L0H1TD/4ZsV0vdeHqEhXPDdT38mYiVKZyD652VJemcdVlnr+KF85IyVmZuTskmrU8PepA9ozeoxGM2Ot9g4o43X2qMFYrC+5jjgDf76NxTW3BKpxWyxxHqmjzeuuYuUp1/+RcLHBNUzKf3Vp28ZzVW+qb/TYfnc4Eee9AQsg/228NOLuA8GYCASKFZkKsKsB0409FeyyoCvT7WYVbbq8kVHAqSZ2y4ZpT3xibo5vbwIz1podZAy7epyD9P32+B5OKv69CsCu+eToeZrFNfOJGYuPheZmb+tXzxIeVehfTPYfNZrEE7evM6ngTC3/MXG2arFah+a33wAAn9D0nvM+iUVgmYilRs6iTm3eRVimwgptgLuwqpQX4fSoC6skx5tn64+ZFeC/JJt/hCZAuUBFDQzfkUYXpWApq2JPxbc8/loI5EkVhGPJrFJstv9x+Q==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XxbJWaI2Ylhbowc7L0esXBeS8lf/qib42FtGVDMNBFWWjrmadyT276JzkCq13FyDQ8y7xQdEaEZi6Z5+yo6+VNZVJJApSfsDR9mph5txfFrlg28Js34iwpWnO+4JH2qYpa2tpKsm3KZ8oina/WqfuqeNgFubP63RxVDVl8z/okORtflhaq05kxC6mVBg1y52TLkbWRdhjmg7g+IXCAgFkXjU4s8Wss23ym023yTvnaS/LuH2IxPAFfrqe4XSSVzH7UK+mvYt+wZx/vTzDZh/mx6x+tue1zj+tKeJEbg0sA76RoIjZRGjzCdcqU1QuynIPfkeer7EbS0ATks4RNc4WxzJEoUuK2kfhcwbrekJAE3q+S7dStmSchm2pXH28MXmGwgvqPyX3nebezzPwnjCcOqpBrhKngQBqGQYyu9+/Qm4DMXz0hHh9orK36g1i8nA
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:49:21.6356 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86225197-7ddc-4801-0ef2-08df5b2791bc
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PPF5F4DAF4C2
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

Add the phycore_am68x (internal number: PCM-074) to the common phytec som
detection functions.

Signed-off-by: Dominik Haller <d.haller@phytec.de>
Reviewed-by: Wadim Egorov <w.egorov@phytec.de>
---
 board/phytec/common/Kconfig             | 11 +++++++++++
 board/phytec/common/am6_som_detection.c |  7 ++++++-
 board/phytec/common/am6_som_detection.h |  1 +
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/board/phytec/common/Kconfig b/board/phytec/common/Kconfig
index 87fa70632e5d..f6381bb1e5c1 100644
--- a/board/phytec/common/Kconfig
+++ b/board/phytec/common/Kconfig
@@ -60,6 +60,17 @@ config PHYTEC_AM64_SOM_DETECTION
 	  Support of I2C EEPROM based SoM detection. Supported
 	  for PHYTEC AM64x boards.
 
+config PHYTEC_AM68_SOM_DETECTION
+	bool "Support SoM detection for AM68x PHYTEC platforms"
+	depends on (TARGET_PHYCORE_AM68X_A72 || TARGET_PHYCORE_AM68X_R5) && \
+		   PHYTEC_SOM_DETECTION
+	select PHYTEC_SOM_DETECTION_BLOCKS
+	depends on SPL_I2C && DM_I2C
+	default y
+	help
+	  Support of I2C EEPROM based SoM detection. Supported
+	  for PHYTEC AM68x boards.
+
 config PHYTEC_EEPROM_BUS
 	int "Board EEPROM's I2C bus number"
 	range 0 8
diff --git a/board/phytec/common/am6_som_detection.c b/board/phytec/common/am6_som_detection.c
index f5de5de48210..1883c85a3cec 100644
--- a/board/phytec/common/am6_som_detection.c
+++ b/board/phytec/common/am6_som_detection.c
@@ -12,12 +12,14 @@ extern struct phytec_eeprom_data eeprom_data;
 
 #if IS_ENABLED(CONFIG_PHYTEC_AM62_SOM_DETECTION) || \
 	IS_ENABLED(CONFIG_PHYTEC_AM62A_SOM_DETECTION) || \
-	IS_ENABLED(CONFIG_PHYTEC_AM64_SOM_DETECTION)
+	IS_ENABLED(CONFIG_PHYTEC_AM64_SOM_DETECTION) || \
+	IS_ENABLED(CONFIG_PHYTEC_AM68_SOM_DETECTION)
 
 /* Check if the SoM is actually one of the following products:
  * - phyCORE-AM62x
  * - phyCORE-AM62Ax
  * - phyCORE-AM64x
+ * - phyCORE-AM68x
  *
  * Returns 0 in case it's a known SoM. Otherwise, returns -1.
  */
@@ -49,6 +51,9 @@ int phytec_am6_detect(struct phytec_eeprom_data *data)
 	if (som == PHYTEC_AM64X_SOM && soc_is_am64x())
 		return 0;
 
+	if (som == PHYTEC_AM68X_SOM && soc_is_j721s2())
+		return 0;
+
 	return -1;
 }
 
diff --git a/board/phytec/common/am6_som_detection.h b/board/phytec/common/am6_som_detection.h
index 0b3c9c8e1ee8..d84f7dee6bc5 100644
--- a/board/phytec/common/am6_som_detection.h
+++ b/board/phytec/common/am6_som_detection.h
@@ -13,6 +13,7 @@
 #define PHYTEC_AM62X_SOM			71
 #define PHYTEC_AM62AX_SOM			75
 #define PHYTEC_AM64X_SOM			72
+#define PHYTEC_AM68X_SOM			74
 #define PHYTEC_EEPROM_VALUE_X			0x21
 #define PHYTEC_EEPROM_NOR_FLASH_64MB_QSPI	0xC
 
-- 
2.43.0

