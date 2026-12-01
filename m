Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2271606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QR/AYYKT;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gPpj37an
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 51C95606F2;
	Tue,  1 Dec 2026 13:57:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tVR0wYahKi6P; Tue,  1 Dec 2026 13:57:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3A13D6085A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796133476;
	b=aZNLegODrpnluxUahGrw54ZdXsUrSe5lSXeM5mwyjsDg/aLYO3Fdz4713DR2Y4oPFiRP
	 gga+sCGYBkPA6mPS4qyJUouLVCnNcUd1Per2IJc7gRdrpymCLGVilmYxpZxl7sKdaHKJn
	 0uynFt4Pf6clAhMnbSkKUmWILXJWupxLHnTBG/k6mE4vQRMSdTF9QPdF3FV1iyv1tXDzm
	 LOrH/Yc5YvObB4MHnwDdmZ/Sapxjh48SCBhX2bxKHyCEERjvS94Pm1Mp4IY+beC3Sw09Y
	 JCkUR+kJF+OXry5FcVVuria6xrnPhnalFAYt6D7gHmaR3eEizQDcwMUYqP2QgvPFyvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796133476;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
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
	bh=ctavnDNlZpW1cOaO+A6Sv3KeICAAzbQPdKxHRWyw8G0=;
	b=n/Yd3jTTBkXY+7T6zRQQ6SZ6mfXan3sL7Ag0DPrIWyEyF4lSxSaMBpyJ/O4lDkzQ+vxk
	 HQsCpqm7u3Aal6s2UR6G845/iJm6eQA/lL8o0nNaLE4UYLkkeMdEjDasCa+sc9EbRkufu
	 X8YywziZ9NYfXCE7DAO0S6TV7At68BE+aFz6GUXNIvAzNjwMJfClKCdJEfSZfsjfQKYbj
	 SJAjNhgKpSRfUWfLM3yw63TAkEU3/vT2Z8ADHWYpbo4OM2pWdLX9UWXQcJT5jBQuGfqM9
	 mVGVxVJvELoWra8PzkkFiua+RVIX2W8GIG6UJSk9OZ+qJpr7bly9lU82T9Pwai1j4tw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796133476;
	bh=ctavnDNlZpW1cOaO+A6Sv3KeICAAzbQPdKxHRWyw8G0=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QR/AYYKTKcDrWhxiSZGQ2cd5tFTGTJPKcf7TTyC665lOHSpFChkgSHirpvR3lt8v/
	 KF8EgxRZ75ln2dVfdO+OUULbzeGagIQWJE+T4SVNajN7sI75WUqIgtKOVX2f6pJpoF
	 +h1NILi3kz74TV8+k6rQs2s8NYA16dhftrx0Whha7yBsKKmySIZeCLc1YlujJ/1ZE8
	 pMJCvLTbAEBqLPBUpnsXQq5gSOrbctS3abQIjPcsLKAeLxh9Y00Tz8RWMhNkPiMk2a
	 EwY9zbnR0Erzj2qAd9qivxFPrVkzbRuZ8Iy0pdTfvYUg8bNE8r36ak2gmFlHTGpbcO
	 Z5Xwjm1lt+ffg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A13D6085A;
	Tue,  1 Dec 2026 13:57:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 18F3F1184
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0827580F28
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Scmtv3Pn7l06 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 13:57:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6A63C80F1C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=gPpj37an
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6A63C80F1C
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ctavnDNlZpW1cOaO+A6Sv3KeICAAzbQPdKxHRWyw8G0=;
 b=gPpj37anXiut7zGyUCgsYCdAdlO77oGJ99wkQqxWxgoNF7Cudumnedd8o2eNKq1UywJgrOMrktVcyCcFsbyGcGoh+820nyw5Uzci1jD7h35swA84r8/fOW7CNoPPRSpIoRhWclKPvZWE6UuC6pxPThE7pVtIgy+BWbj6qeGtoJZbfSh8aQHQyjXlp+uvIbsoZeE/DNLx0mrJUW72zjwMG8KqF3x/wAC5jqDw4mDMFxo4fTByhJsY2DdEq3TZHDnwKR/zM/H9jD1sA0+tyARsXUSsnN9eM3pJEJj7TSTKp6PcXApJv+RMopitACfFiqIyE6S9HNQpETxTK9mKc2W4og==
Received: from DUZP195CA0018.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:5bb::30)
 by GVXPR10MB8413.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1e0::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.4; Tue, 1 Dec 2026
 13:57:33 +0000
Received: from DU2PEPF00028CFC.eurprd03.prod.outlook.com
 (2603:10a6:10:5bb:cafe::4f) by DUZP195CA0018.outlook.office365.com
 (2603:10a6:10:5bb::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 13:57:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028CFC.mail.protection.outlook.com (10.167.242.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 13:57:33 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:58:38 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:57:32 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 14:57:30 +0100
Subject: [PATCH 1/4] rtc: stm32: add STM32MP25 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_rtc_update-v1-1-c1c5c9f0a646@foss.st.com>
References: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
In-Reply-To: <20261201-upstream_rtc_update-v1-0-c1c5c9f0a646@foss.st.com>
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>, "Patrice
 Chotard" <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028CFC:EE_|GVXPR10MB8413:EE_
X-MS-Office365-Filtering-Correlation-Id: 795e297c-89ba-41f7-a8d6-08df4fb30c43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|6133799003|22082099003|18002099003|10067099003|261102123227099003|261021121427099003|11063799006|56012099006|261022105027099003|261026140227099003|261021123027099003|261022075727099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: plY34T1HEXNhEVBo1Rli5TaHJJwn+5iLfQAqwkYFSIXJNRNuFvc5dR5XSbuep0FCPkxXG1BXrHXo8lKpzls+givf2X6KJ8pBUP0NI7ATunEEVc05jWC+joVoZJfdA1Y9s84xjUQWRmIlcmD5SoTvIKPJtvH6QLUMrDfXT5sov0IYiEH/+s9MkjVkxu6LJc6Ll2xwC5MOF4IqaQirgb1Yv53bJ88V4/UEMTOeqZPhEVU/qZPqyJHELWKFRH26Iv+Q4lh+a4CftL68kwNI/hDIovR971DpIjbDAHU2sI5yXMHQuGAIn7Oh9BZpXpwSPd9Pb7EMWluFp+78E+9LT8PqGw5HPe1uhapbIS9Q3YljgG1PbEsr6aps4a2/N4DOlDsJXvM9vGdlAdT4NhHonPq0i3wu9Fr3it/zzSBInE5ZOZ888Jf2VHr0HQUhjhmcyHHOLT3TIo76Sb5Rq7fMTRO0i08QKN++k0Usm9uhd9dhVVQmrGQJ64EIoa5uMHe6RLVTgbsZPD513LwO6wJhTRQBXmV9qNpv+yibZ9vAo77hrKq8wcBl39ZoqTeMvwQkh4NZ41Zi1GRZ/4pemDX12caIoizuRFk3ewjRzFBtqs3Sxng06Y5DlFeVV7tKUCdI2gtoW6UyV8093TZfDyp+g1pxbySHFCi3huy/ulwVognaZi1QnYMCVbwX5W7c4c4XIaJTJuQL6fMZj52sPzt4H/EkqQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(6133799003)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021121427099003)(11063799006)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(261022075727099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: owRpxFsbCagjO8uwvdcQ2igldLDN8tbC/oDHtdPCzgzLMhy6oWTBHFH5Y49Mkblt0X1NcH2gx0MMEJ5kU81cRUcQVGFfjYD6y8rQVN8wmQ+XxbANHVbBwT31eyobzS6i+kErwwIFoq8jk67B7DSD1nTJNNIKnfftiAvDa8Nz0kcqTZHa54K49AImfq0PCxvtlAkBUj+0gj5fv0ZRsdamUZyh6BPIrSQPlIWhl2ZJR7aFYJfOBW50AMoikWxuAY4MMrw4bnkSmG14kn75DiFmjBKLNa7Z0gKt2o35BraE6W8fx0OB3vGBWK2c3U37K1iSmnULi4tWrZD5PFSupUmWRNSig2cG+ij+MucYj6HXfTOC+2WquNQHqxxpNsLzqD/cR53C7lvgXmIh0MhAP+PuI4hS7AeVHoGHPYZb93tRaQywqkhehwY5LLx187LsGTCY
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:57:33.2230 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 795e297c-89ba-41f7-a8d6-08df4fb30c43
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8413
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

From: Valentin Caron <valentin.caron@foss.st.com>

Introduce st,stm32mp25-rtc compatible. It is based on st,stm32mp1-rtc.

Difference is that stm32mp25 soc implements a triple protection on RTC
registers:
- secure bit based protection
- privileged context based protection
- CID filtering based protection
This driver will now check theses configurations before probing to avoid
exceptions and fake reads on register. At this time, driver needs only to
check one resource: INIT. Other resources are not used.

Signed-off-by: Valentin Caron <valentin.caron@foss.st.com>
---
 drivers/rtc/stm32_rtc.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/stm32_rtc.c b/drivers/rtc/stm32_rtc.c
index ee70c11c8bc..4e3854f5d4a 100644
--- a/drivers/rtc/stm32_rtc.c
+++ b/drivers/rtc/stm32_rtc.c
@@ -11,6 +11,7 @@
 #include <rtc.h>
 #include <asm/io.h>
 #include <dm/device_compat.h>
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/iopoll.h>
 
@@ -59,10 +60,25 @@
 #define RTC_WPR_2ND_KEY		0x53
 #define RTC_WPR_WRONG_KEY	0xFF
 
+/* STM32_RTC_SECCFGR bit fields */
+#define STM32_RTC_SECCFGR		0x20
+#define STM32_RTC_SECCFGR_INIT_SEC	BIT(14)
+#define STM32_RTC_SECCFGR_SEC		BIT(15)
+
+/* STM32_RTC_R5CIDCFGR bit fields */
+#define STM32_RTC_R5CIDCFGR		0x94
+#define STM32_RTC_R5CIDCFGR_CFEN	BIT(0)
+#define STM32_RTC_R5CIDCFGR_CID		GENMASK(6, 4)
+#define STM32_RTC_R5CIDCFGR_CID1	0x1
+
 struct stm32_rtc_priv {
 	fdt_addr_t base;
 };
 
+struct stm32_rtc_data {
+	bool rif_protected;
+};
+
 static int stm32_rtc_get(struct udevice *dev, struct rtc_time *tm)
 {
 	struct stm32_rtc_priv *priv = dev_get_priv(dev);
@@ -205,6 +221,25 @@ static int stm32_rtc_reset(struct udevice *dev)
 	return stm32_rtc_set_time(dev, 0, 0);
 }
 
+static int stm32_rtc_check_rif(struct udevice *dev)
+{
+	struct stm32_rtc_priv *priv = dev_get_priv(dev);
+	u32 rxcidcfgr = readl(priv->base + STM32_RTC_R5CIDCFGR);
+	u32 seccfgr;
+
+	/* Check if RTC available for our CID */
+	if ((rxcidcfgr & STM32_RTC_R5CIDCFGR_CFEN) &&
+	    (FIELD_GET(STM32_RTC_R5CIDCFGR_CID, rxcidcfgr) != STM32_RTC_R5CIDCFGR_CID1))
+		return -EACCES;
+
+	/* Check if RTC available for non-secure world */
+	seccfgr = readl(priv->base + STM32_RTC_SECCFGR);
+	if (seccfgr & (STM32_RTC_SECCFGR_SEC | STM32_RTC_SECCFGR_INIT_SEC))
+		return -EACCES;
+
+	return 0;
+}
+
 static int stm32_rtc_init(struct udevice *dev)
 {
 	struct stm32_rtc_priv *priv = dev_get_priv(dev);
@@ -281,6 +316,7 @@ unlock:
 static int stm32_rtc_probe(struct udevice *dev)
 {
 	struct stm32_rtc_priv *priv = dev_get_priv(dev);
+	const struct stm32_rtc_data *data = (const struct stm32_rtc_data *)dev_get_driver_data(dev);
 	struct clk clk;
 	int ret;
 
@@ -296,6 +332,15 @@ static int stm32_rtc_probe(struct udevice *dev)
 	if (ret)
 		return ret;
 
+	if (data->rif_protected) {
+		ret = stm32_rtc_check_rif(dev);
+		if (ret) {
+			dev_err(dev, "Failed to probe RTC due to RIF configuration\n");
+			clk_disable(&clk);
+			return ret;
+		}
+	}
+
 	ret = stm32_rtc_init(dev);
 
 	if (ret)
@@ -304,6 +349,14 @@ static int stm32_rtc_probe(struct udevice *dev)
 	return ret;
 }
 
+static const struct stm32_rtc_data stm32mp1_data = {
+	.rif_protected = false
+};
+
+static const struct stm32_rtc_data stm32mp25_data = {
+	.rif_protected = true
+};
+
 static const struct rtc_ops stm32_rtc_ops = {
 	.get = stm32_rtc_get,
 	.set = stm32_rtc_set,
@@ -311,7 +364,8 @@ static const struct rtc_ops stm32_rtc_ops = {
 };
 
 static const struct udevice_id stm32_rtc_ids[] = {
-	{ .compatible = "st,stm32mp1-rtc" },
+	{ .compatible = "st,stm32mp1-rtc", .data = (ulong)&stm32mp1_data },
+	{ .compatible = "st,stm32mp25-rtc", .data = (ulong)&stm32mp25_data },
 	{ }
 };
 

-- 
2.43.0

