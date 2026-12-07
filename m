Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125E0606A691
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 15:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wfLxkgQA;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=gImySgXi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E00E760715;
	Mon,  7 Dec 2026 15:23:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id isoBPIAVOCyY; Mon,  7 Dec 2026 15:23:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0234560735
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796656988;
	b=LxIDFqO7Z8KuMxajAyz0ZJQLj1BQ/J+g6KhoIvruHED7LcLc0XULhhNMBCUcWZhGm22C
	 u3VEnP2WPNBsycGdF6RFKNflhNOQnbkt//SVrPMafR/fZVNP1zlngGabCp66YB24qQF4S
	 xlcj8+IA0P0HwwMOrsHwtr8ln1kU4ZZMzDAocecl7qOn+r62VN2hsjeSJtwFpvhZCoUNA
	 Y2FELoJBhdnkQ5uU/CyZmdEMEZXDabQ3cBPIKIIe8L5zQe681vkKkayk4T5059z1fu7Zo
	 fhU0AV9zA+FfAU+8LY7NzQYE/XKx4w2FJifHSJu2mFPtZQQlJOOk0if3r1fVfZRwA9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656988;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=HkU39Zry+uw03OrjDmniCaJfcH6ulo1p5mf2/S6P/J0=;
	b=M+KfOgdeREqRMvW7zjJ37hgqJEQRosd7JR68IdfkGFvPsj4ItcwkN3a9ueu4B80xbQxJ
	 E8goxweXH/HmOPKwhLh5XEHx/94kXV4bfmkIoIVqmg2Mi2cvMl8wm0yDp9HYC5qtDMwrl
	 ReJCeyvgk1n2y1ID5UAjC8swdSmXBdD/4+NwOfoT+//r7qIE4barB8BpD6l3YlCTz1Z+N
	 rFFmR0GpbjtNJNUwaGN5VE289DZCOz8kYUFNWxzhKOnivvBn3bh+1vaUWjKaeQhMX73sd
	 0rGcUKFAqjkZmdXWtnFCcXcQhv/vPtzTtywhrSvZY/k8QM3oCP3kPu+0MfbGpzjEJdQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796656988;
	bh=HkU39Zry+uw03OrjDmniCaJfcH6ulo1p5mf2/S6P/J0=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wfLxkgQATZCBuDUaY48Bx6HX/QnLDLJF2VcvntIOyOeudIpxDhdYKqbHH5G9kUVKv
	 2DJNoBZh++qcG+ntZ9k0MPTSe6rMAnnNjOe3C3ODHRZXhHVtbK3dE6/+BYUv5Rtt1a
	 kPcBWk7iX9+5WTih44DT7nSV0yVpN6rUvFIvflRevfL8WDlYPfM5dSIzgDHZEwOwPA
	 zy++LZNdKZpwTkcUyTNuBwI22q2jE3usszTqsjTtPixw3IZkaRAgyaYQVJBLfkXigg
	 COdeHu3UFjYGceoXnKYPZdnPBddK4KIBRbsXptpqZ3JMwOdo5154PX78E+qjKiABf0
	 97nkx5x+W76yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0234560735;
	Mon,  7 Dec 2026 15:23:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E8A362A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:23:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8C6EC80B09
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:23:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qKLhAXt14AoZ for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 15:23:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43A8180881
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=b.hahn@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=gImySgXi
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 43A8180881
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HkU39Zry+uw03OrjDmniCaJfcH6ulo1p5mf2/S6P/J0=;
 b=gImySgXieYnxFtK21FrObQzKxnh52iszbcFlaOmoZEmKbD6hpOyaHz7iHougSKqzbZuadb4GjjjpEh7H4aqoiz55E3LoA5bg2z7fV6B4fyD6aWr2OobkM3w8OQNu/JUOo/bwNu7Q0E81vr4reGtSKAAe1HX5uLHWVTID1SFel0BhZcXobTj9Li9zlOLAdQ4PxtSAwWwr5YQvcXgVBI3uRUEF+Rd2tzZmgN8LI9b4nK88l07V1Ztriw/eWONhGj61lpnk4tQU2JZKP9Syp8h0lrOoiCXmbkxcXPJLZiJumsApHxv4rafqL+yZ8H9l5YvDo8DTGUhGyb9LiGnfh5u3Ow==
Received: from PR1P264CA0062.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2ca::17)
 by VI2P195MB3028.EURP195.PROD.OUTLOOK.COM (2603:10a6:800:2de::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:22:49 +0000
Received: from MAD0EPF000008BA.eurprd04.prod.outlook.com
 (2603:10a6:102:2ca:cafe::a7) by PR1P264CA0062.outlook.office365.com
 (2603:10a6:102:2ca::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:22:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 MAD0EPF000008BA.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 7 Dec 2026 15:22:49 +0000
Received: from llp-hahn.hahn.test (172.25.39.126) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 16:22:45 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Date: Mon, 7 Dec 2026 16:22:35 +0100
Subject: [PATCH 1/3] board: phytec: add imx95 eeprom detection
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-imx95-libra-upstreaming-v1-1-ae0b61c9e75b@phytec.de>
References: <20261207-imx95-libra-upstreaming-v1-0-ae0b61c9e75b@phytec.de>
In-Reply-To: <20261207-imx95-libra-upstreaming-v1-0-ae0b61c9e75b@phytec.de>
To: NXP i.MX U-Boot Team <uboot-imx@nxp.com>,
 <u-boot@lists.u-boot-project.org>, <upstream@lists.phytec.de>
CC: Tom Rini <trini@konsulko.com>, Stefano Babic <sbabic@nabladev.com>, "Fabio
 Estevam" <festevam@gmail.com>, Johan Jonker <jbx6244@gmail.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Joseph Guo <qijian.guo@nxp.com>,
 Peng Fan <peng.fan@nxp.com>, Alice Guo <alice.guo@nxp.com>, Ye Li
 <ye.li@nxp.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, Yannic Moog
 <y.moog@phytec.de>, Benjamin Hahn <B.Hahn@phytec.de>
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656958; l=4047;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=+9mmpJ2VRTQDML4/+mjnd+LxfR7QCmYqOq0MymMGLj4=;
 b=Ssz0jwO1NGjb5l636KY7EoPSsQUBpw4JV3C2dxHG2kD05hflrqowesuogrebdnCLjkKLpj0BC
 X8VkDcSjqtiCd4XQCCi59MvCq+oUOhavrzi0j93uWT+T/3FRhUTIG1x
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BA:EE_|VI2P195MB3028:EE_
X-MS-Office365-Filtering-Correlation-Id: 93684d4b-0a23-4e8e-9543-08df5475f407
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: /t2Lyaak8ms53LwA3ex3nlL6aAaqpqneQxBpQ9oBLmhp5kTNkgy0MaGU13MeHD4x7ygEsoDuVOMHYGoi1ZCvI7RIu4yLFovJgDP43Zdh2k+L95bdRYVtAlFrPuT/waCpogVdoC8avSgCyed71MnJ5Hm7Ge1dr0NPo0iWu2OiCUPXD3+AajZCU8EnVGM47Qsb/uXw/KMMbWzruiMAd627uhQsK3P0QUpO0x/3cMVV51Xp9MyaTz0dFrguHpgIRXxjCbBoBB5YE7u7REXshKqwcMLssHL1tHKnomBYD/cE7cftyutky8FOwfjCV8qUUOyFEt8CdARuSxUfLL4RnTK2IfBMlf9Aqf6o8/zwItfoz6ua3KJxeDWCLsML8tmjNZ63uzN151KtkM8+7TSkrbdR64WnFLRBCjkUmrN/9omLKv13LIzLYh2l8UK2Yy5tX+Yz6EV+Iza+2PS9XiSSvSpRvta8SK+NFo1laDe9rzT/r9aOYrbstLLR7RC9lFpn67YrRL+tD62B9JYP41G84EsqvzAkYnScYxW5mVIQ7cKKCYVkPBQN3c+bORdWKdNG4WIa/86m/0DyooVqsr9xvn+YHAMcWhziY7/PFG/Fz6Mjrvy9ZXUwPSq7Vmf08SmOpZKRBJMIg8gPy3mKUo6tE0Se6Dp4PgkmJxd0334k4XPrUlZvn5oaJagJIOJ9077U5hgm6FyYL5jQMJ50iFR6iC0Ang==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(7416014)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UAvxPTdf96VBVqoElCTMY+eO2QqHBjVlcyO5QrXbe+kI2iNk1pvS/vL/oxl0q82IFoeautq50JZS+Y5XWb6jpuz1kxMX17tOZUispN11NEBqATw5SNl3N4nOwO8rSS6e+3lujMUPqOd6muEgpT7OV0QJ67STUQcV9VLrLyDxpbzBdVwXXvtib+8T5BIRfYmLzDDCEP6U+m6SvEfg/VSbZdQgugj/W1DS1mIzr2cMEmnmz+kT+NmKQJ/OBkPbtvwZp62qlgTkYNqIAEHyXWvH0XvV2Em901d7HQIGDEr+P8rLk1UGOqF6zpNFbKj+mZp1SKUAHu3Auetwxk0DFlouuhQVS8cKO+mnM7JE2VGXAaBYJym7yDvzhNIX5YzNHSmR9dh1mlTycxbfcacZ1Az/vH8nLkhToB4dLMV3g6/sn0mSLb5msdsU9krWmWh+7Ggh
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:22:49.1107 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 93684d4b-0a23-4e8e-9543-08df5475f407
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BA.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2P195MB3028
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

Add basic support for imx95 to phytec eeprom detection.

Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
 board/phytec/common/Kconfig               | 10 +++++-
 board/phytec/common/Makefile              |  1 +
 board/phytec/common/imx95_som_detection.c | 51 +++++++++++++++++++++++++++++++
 board/phytec/common/imx95_som_detection.h | 15 +++++++++
 4 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/board/phytec/common/Kconfig b/board/phytec/common/Kconfig
index 87fa70632e5d..85b5e73b0344 100644
--- a/board/phytec/common/Kconfig
+++ b/board/phytec/common/Kconfig
@@ -21,12 +21,20 @@ config PHYTEC_IMX8M_SOM_DETECTION
 
 config PHYTEC_IMX91_93_SOM_DETECTION
 	bool "Support SoM detection for i.MX91/93 PHYTEC platforms"
-	depends on ARCH_IMX9 && PHYTEC_SOM_DETECTION
+	depends on (TARGET_PHYCORE_IMX91 || TARGET_PHYCORE_IMX93) && PHYTEC_SOM_DETECTION
 	default y
 	help
 	  Support of I2C EEPROM based SoM detection. Supported
 	  for PHYTEC i.MX91/93 based boards
 
+config PHYTEC_IMX95_SOM_DETECTION
+	bool "Support SoM detection for i.MX95 PHYTEC platforms"
+	depends on TARGET_IMX95_PHYFLEX_LIBRA_RDK && PHYTEC_SOM_DETECTION
+	default y
+	help
+	  Support of I2C EEPROM based SoM detection. Supported
+	  for PHYTEC i.MX95 based boards
+
 config PHYTEC_AM62_SOM_DETECTION
 	bool "Support SoM detection for AM62x PHYTEC platforms"
 	depends on (TARGET_PHYCORE_AM62X_A53 || TARGET_PHYCORE_AM62X_R5) && \
diff --git a/board/phytec/common/Makefile b/board/phytec/common/Makefile
index e09dea01d49c..d02de4b59833 100644
--- a/board/phytec/common/Makefile
+++ b/board/phytec/common/Makefile
@@ -11,3 +11,4 @@ obj-y += phytec_som_detection.o phytec_som_detection_blocks.o
 obj-$(CONFIG_ARCH_K3) += am6_som_detection.o k3/
 obj-$(CONFIG_ARCH_IMX8M) += imx8m_som_detection.o
 obj-$(CONFIG_ARCH_IMX9) += imx91_93_som_detection.o
+obj-$(CONFIG_ARCH_IMX9) += imx95_som_detection.o
diff --git a/board/phytec/common/imx95_som_detection.c b/board/phytec/common/imx95_som_detection.c
new file mode 100644
index 000000000000..a17d25f202a9
--- /dev/null
+++ b/board/phytec/common/imx95_som_detection.c
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) 2026 PHYTEC Messtechnik GmbH
+ */
+
+#include <asm/arch/sys_proto.h>
+#include <dm/device.h>
+#include <dm/uclass.h>
+#include <i2c.h>
+#include <u-boot/crc.h>
+
+#include "imx95_som_detection.h"
+
+extern struct phytec_eeprom_data eeprom_data;
+
+#if IS_ENABLED(CONFIG_PHYTEC_IMX95_SOM_DETECTION)
+
+/* Check if the SoM is actually one of the following products:
+ * - i.MX95
+ *
+ * Returns 0 in case it's a known SoM. Otherwise, returns 1.
+ */
+u8 __maybe_unused phytec_imx95_detect(struct phytec_eeprom_data *data)
+{
+	u8 som;
+
+	if (!data)
+		data = &eeprom_data;
+
+	/* Early API revisions are not supported */
+	if (!data->valid || data->payload.api_rev < PHYTEC_API_REV2)
+		return 1;
+
+	som = data->payload.data.data_api2.som_no;
+	debug("%s: som id: %u\n", __func__, som);
+
+	if (som == PHYTEC_PHYFLEX_IMX95 && is_imx95())
+		return 0;
+
+	pr_err("%s: SoM ID does not match. Wrong EEPROM data?\n", __func__);
+	return 1;
+}
+
+#else
+
+inline u8 __maybe_unused phytec_imx95_detect(struct phytec_eeprom_data *data)
+{
+	return 1;
+}
+
+#endif /* IS_ENABLED(CONFIG_PHYTEC_IMX95_SOM_DETECTION) */
diff --git a/board/phytec/common/imx95_som_detection.h b/board/phytec/common/imx95_som_detection.h
new file mode 100644
index 000000000000..48bf4f068b9b
--- /dev/null
+++ b/board/phytec/common/imx95_som_detection.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Copyright (C) 2026 PHYTEC Messtechnik GmbH
+ */
+
+#ifndef _PHYTEC_IMX95_SOM_DETECTION_H
+#define _PHYTEC_IMX95_SOM_DETECTION_H
+
+#include "phytec_som_detection.h"
+
+#define PHYTEC_PHYFLEX_IMX95	2
+
+u8 __maybe_unused phytec_imx95_detect(struct phytec_eeprom_data *data);
+
+#endif /* _PHYTEC_IMX95_SOM_DETECTION_H */

-- 
2.53.0

