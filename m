Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD65606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 03:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zpGZGdi3;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=oQI/amAZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5085440F00;
	Wed, 16 Dec 2026 03:49:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BEqnVskArRip; Wed, 16 Dec 2026 03:49:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DF6B640EDD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797392976;
	b=Nx3A7HYhznnY9Jn02VLjs3kZvEN67xNMhA32uJNY1b522UJyJlD5W5rsTA4j2YwfmzYL
	 FjiHqGpbJYgjTzHonlQQBEltM/Xhb1m+Tih3l3hWrIZhaSQHQnzJyoSRqlHOzeMfq3pgV
	 S2q7LERsxjp5YEOMgn+wdUNu93oswLzEK+z/EnzgYtTP8DSKXner5iC5PASx8QwFc6DlN
	 GxkhSxRsBtNJDOskbnL6GSB3r3Zb3/xCAzPa62GdBJYKn073IJAxtbutACYE1TtVfotMK
	 DIWPdR5jpwI9FMym3EzeNlkDeDwMN0qM7I2CK5bvGnTnw0vlshCIoTrjhMp6SEDGj/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392976;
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
	bh=sYYV8y8O4mmaVY7Y477538EYVkptN7kwOIBNquodtTE=;
	b=E/uzHn2oyOi2m5k/dj6ZdELDT2OhEdR/b3SR69jAjA004sd60yMZzS43lSTxE+ooq4R6
	 BeLGKXT0nj3Psrm3uWQl8rtuP6LBvhbbEkOob8BcfFHOjrI8ALOMFENHIwUyWfJL49RgL
	 to56CkiQb37UWXiTbVCtZsAHQ6D7oOWX1d4T2lqJdsYOuW1cr6+mjxLfpdzx8R7CJmv43
	 pgLdkXJFjYyZArVljgFA+6aXOEUY2n0jOquF9kG5d5HZexkHDKBOry0l1DuAZmbD3XblP
	 uYCb18CvPrxci23DzsudLCHRIixKMK0bxOVuxB5xpayVtY3lIgXpsBDo+U6gehK1tzA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797392976;
	bh=sYYV8y8O4mmaVY7Y477538EYVkptN7kwOIBNquodtTE=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zpGZGdi3ECtgFqr8RKYQe1WCwygjSV3lKRon+Ab5VYKPqlwpuqXU+aKKl42bFVRKz
	 wX6Q4aaV0r8IbexIleAIcky39CulPLj9D5mgvpFNY+DbX60aGqwJA43FwAtXmphcCX
	 MJkbv8tzWq20iQhFWvFy5rOJly4uRwmZtelWulfmN//+1BTeKMuwqLu7yJuKL4Y4V2
	 VHrdI6Iak6oiG3fFPAJWsausw0MBQFbRoJDM/g7yOXVa9xRnJuZIcZFDA/xdCRvW+J
	 cf59kLD+KJ9U6ufEDXIuxI4vbkRA1Hl0rbljl1S/Xqt0SGIsPNseXMona2uaxKnxRw
	 5/i8aV3NeVI4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF6B640EDD;
	Wed, 16 Dec 2026 03:49:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 41AC84AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3354940677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WF2o2EkiiuZL for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 03:49:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6DAE140634
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=oQI/amAZ
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6DAE140634
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sYYV8y8O4mmaVY7Y477538EYVkptN7kwOIBNquodtTE=;
 b=oQI/amAZVPd+GV2gARX2KlpVBnjDe4f4gfLx7CK2qju4hu5RyNByR0GyHWd/ODjfVAYz7urfMkN2CK3Qm9pwpmFocVqke+KZvkc6aq/q6HUSmwDuF4QGKNx7pyl1LdPtCFifnD3uTvte/zsd0GtnaonEs7D4OWxw55dit/j9BzWh6jShf8QON8grE1Oi2GpwodQmTC1aZHF3TLtojlYWNwnBGtMQ5jHrjNeQkZlT27Zbhk4tlIe3oir/Vfh9cl7IK02tb00MBsKVi/Gk+G3TAKpdlQnoRLx+MiYxGH6GYIHfrPfRDtDpS+Kj/M0NwpPVUBgPHa2hP6rDjLcEHVW4uA==
Received: from AM0PR02CA0123.eurprd02.prod.outlook.com (2603:10a6:20b:28c::20)
 by PAVP195MB2234.EURP195.PROD.OUTLOOK.COM (2603:10a6:102:2fd::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 03:49:23 +0000
Received: from AM1PEPF000C1ADC.eurprd02.prod.outlook.com
 (2603:10a6:20b:28c:cafe::8d) by AM0PR02CA0123.outlook.office365.com
 (2603:10a6:20b:28c::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:49:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1ADC.mail.protection.outlook.com (10.167.242.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:49:23 +0000
Received: from lws-haller-privat.attlocal.net (172.25.39.212) by
 Postix.phytec.de (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 04:49:21 +0100
From: Dominik Haller <d.haller@phytec.de>
To: Dominik Haller <d.haller@phytec.de>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>
CC: <upstream@lists.phytec.de>, <u-boot@lists.u-boot-project.org>, "Wadim
 Egorov" <w.egorov@phytec.de>
Subject: [PATCH v2 3/6] arm: dts: k3-am68-phyboard-izar: Add bootph property
 to wkup_pmx2
Date: Tue, 15 Dec 2026 19:48:53 -0800
Message-ID: <20261216034901.744538-4-d.haller@phytec.de>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADC:EE_|PAVP195MB2234:EE_
X-MS-Office365-Filtering-Correlation-Id: f3d78367-17d0-46b3-006f-08df5b2792ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: oUw6Z0um2RmzLse20KtmCcTs62b/5WHtXG2EVQZouBpHvRkIJJG5fOKk/LMfIkXLJXPfLGsYZEIxNDzSjM5XHPxUBRUdaYWQ8KXdCUUEnZWYBaJl58Lca7uElqd4xZL8mfNJ9NwW0E7STIm6fIomG0Gjc6uB/vrALKkvlGByz7XmOEtaRhn06AgM8GOi1gdKwwSTj+NPt12wFqlEVph/Br9hFdc7TRFN1MJoRfxF9rTlbktEDkBbgorKen7ZVXtRmqpubBfYNs6+xQgAfPITZ/jrfEquLv5cxw9A087OrMFRMlBaOlxipJgnD/I4lTrtCj1j27yt1jMJcSXqc3aUS59mNI+8sh3ioUpKNfxMSEA9YV2omEeNFQzjUHgQdsbQuy6wAh4SXS5tDBL5KP9Bg7nw0crPQZKv+A6w+KfWzA/7sVW3SumzLAdZzs1yl7e+kSCkmOSsYESA9e33oaiqlFw2KsUm0x/MjPNeVhe2e23W59VKehu9OxiJKyF0w3jOVjRQ/WYAKVA36GV/PIW5q4pBNJs76BsjIXygCl78RK6urFRWMDZuEYuwO9qhnL+Y0Jvicz57+BybGAhVxgP3bOT5S6wOxSHx4WJ4Vav1Uc/rHzID2L53VzWV6XZuezd9Cgr658tUSGfSd+oDmAwjM7KLvOxQ+hWbxXFmkE2ufeblvhgPLdP40WUrizse4CeflTTxGlEYLm83C8c9JpPPPw==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oLlMSdAFusjZcbndur300Ggg7o6p3EbTNdtftIMDXXb/EscFRFM6/RP6/rpk7w+sDQtndOKfq6NCxByzrxEk4O0imDb2DUXu4JulfjgA37Amox3s6TA/mSYDUpNBzl5IzizAVMxC5eyit9rR9KKIc5caeNhsLVHkuJpXpjppJ9HGc7AQ3X77EnTXaUW92oS/DyRnYTov63M31YG/U6J97gwuB897m0rW0dmhGNEAFI9C9WpzHZTO/lIwhOiDM1RZKWNzXnv3CcvX9f1H1kEdvYxao+0KlBv0St+5zw10mA59uQjoZAKoD/onMxwYI0nNNegxnteOaCLFEHysuQnY9EcioKx94Mg9G67Fjb8imK+NKUnnKT4NQ1okH61n/34EMY4UvqdObhpJ0koDHuJZgkRskz9IVGKuHcSpGvJvTqwa5q7IBm/s/3K3OyaYOMcL
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:49:23.2936 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3d78367-17d0-46b3-006f-08df5b2792ba
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1ADC.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVP195MB2234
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

Add bootph-all to wkup_pmx2 so the wkup_i2c0 pins can be configured for
the eeprom readout.

Signed-off-by: Dominik Haller <d.haller@phytec.de>
Reviewed-by: Wadim Egorov <w.egorov@phytec.de>
---
 arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi b/arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi
index 503ed69d123f..37556533358e 100644
--- a/arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi
+++ b/arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi
@@ -9,6 +9,7 @@
 #include "k3-am68-phycore-som-binman.dtsi"
 
 &wkup_pmx2 {
+	bootph-all;
 	mcu_i2c0_pins_default: mcu-i2c0-default-pins {
 		pinctrl-single,pins = <
 			J721S2_WKUP_IOPAD(0x0a0, PIN_INPUT, 0) /* (G24) MCU_I2C0_SCL */
-- 
2.43.0

