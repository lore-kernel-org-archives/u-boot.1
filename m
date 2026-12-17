Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1233B606A693
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Zw1Y0DKO;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=BsCgU7OL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1A1682174;
	Thu, 17 Dec 2026 17:07:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wn5lqFdsKmJd; Thu, 17 Dec 2026 17:07:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 330028212D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797527253;
	b=fTw5FTSGUE8wh3WmRJBQKkXJErxja6xdCBxh/rXYzi7QTfvE3Ceshu+HNNyYaUU5Ypws
	 Su61VJsouyhc6+WUV3trq46hIm6p9KeTJflRtH2L5gqmFDafk4WNzNPrNA/oJoL67CocW
	 nIcdjAOsUakRq2uTcs8h/dVbSsEfxikZHf0TKrW48S3iO9sKFyytruIA8X+RDnP0Ps2rr
	 HOAGTnq+obcOEql6juwwCGddwJ11deMQsMkyUgKKYn20L40z5dTQzWUTjDm80+zSXsdES
	 zP56IojJ6hdUKJrowakB1+sHvJ+s7uquLL0NbYgE7BiwJ70/iIwmSEOt2HjZ4fuIBDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797527253;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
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
	bh=Lxm4Ni8qt/Gg0Aq4hbFNksWPCgQj7cyjdHOeLVKeufk=;
	b=SE4/Nxu8OxILmyBAAjoMbxhYJSoUcfPpfEyQP7zdgYkInAOXxqxAPZQ+hfgFFVgpkOnw
	 SUtnMkZGHF3V9rpVia/6daBZvZMwW5nun2VoTCgtnfcy6ihCQjidNR/YIKMZqDfBkEYc6
	 gVojwrmf0Xa9IHLMp0hjkZ7/qmTLNCfsqmtF/1ZcHjffXi7x7HYTBnpcw9vV3maeLZSVM
	 EqmW77JSe0nkqI/oE3PR7rhpnJZb2or9opJNz2v2M9ghaQn+dyO/mZSZNxOd5WG2BDnGU
	 Ss0nFZQzRG4HO+togSYsgS9X+WoZyOhod+lfGB0t/qiDNdgqVT3eZ3CD7242YBHhWDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797527253;
	bh=Lxm4Ni8qt/Gg0Aq4hbFNksWPCgQj7cyjdHOeLVKeufk=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Zw1Y0DKOEqLCgiGl/qc/ZkuGFTBBXEykT8MuDs9T8s79uEhcvJjQbba+zwFTWz7qB
	 miGvOmox015imbREVy/8/fiw5E4Wi7OvuP9y9rSHy6mUqcakX7jvzN8GmyMn3qZvLh
	 z676a5vYopEWlZlWzOjCJvTmEDIj3i4boznWpSVTccyvxp5b9kh7CWGsPEf/p4Nqqv
	 p+PCzHazDR5DtjyutEjGvAcS9lOBvfd/1jokiuXGGEEoHeXssNVAvheaGg9JnLGZ6j
	 v+ZQKteshQQLVGOTLmtGLE2S+Q83MHk1E9AQ8RniU9d1W/sRP1aWoh4NvxsoU4iAvp
	 ZYTvGQRwhvwEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 330028212D;
	Thu, 17 Dec 2026 17:07:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AF90FF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:07:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9583241123
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:07:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x2fm42yKgawI for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:07:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4563941121
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=BsCgU7OL
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4563941121
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lxm4Ni8qt/Gg0Aq4hbFNksWPCgQj7cyjdHOeLVKeufk=;
 b=BsCgU7OLaPDVk/ZJ8dI4OyPJg9XtAb2yl7DEy2dBBUsdm6qBETQ8xipRW51kOjHBJlbEeXc6lPkImq9MzCCJKmS1bk29VPiBEj4f/uTnXvBdTrnlD49zO7LH38ZJ9vQWwInWwOsRB7q2K665XArtTa5/Ywy1lhsvh0p5Y1Tmb7B84Tyhon/RJlXqhXnyjk/QL7+DTmRYXF3dDlwJ4iq9VrIcJAsA7xnClUP6Zsq4g5oauAsn4ziyPVaNwH/PqEiSjSCG3KkKDtQpjIaZPlmpcKzoUJcFjWrs1N5eS03c3rTfMQM9LTc+VocluGTw5o7TQjRhv7t92ECdsid8FOh2Vw==
Received: from PAZP264CA0093.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1fb::10)
 by DB9PR10MB7265.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:454::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Thu, 17 Dec
 2026 17:07:15 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:1fb:cafe::75) by PAZP264CA0093.outlook.office365.com
 (2603:10a6:102:1fb::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:07:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:07:14 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:08:49 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:07:14 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 18:07:12 +0100
Subject: [PATCH] misc: stm32: use reset driver name instead of default name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-upstream_stm32_misc_update-v1-1-b86019625ffa@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAL8WJGsC/yXM0QqDIBQA0F+J+zwhbRbuV0aIs1u7A5t4dQyif
 5+rx/NyNmBMhAy3ZoOEH2J6rxXy0oB/unVBQVM1qFb1UslBlMg5oQuWc+iUDcTelji5jMIY3Ul
 91WZoe6hBTDjT98jv42kujxf6/B9h33/NdrDpfgAAAA==
X-Change-ID: 20261217-upstream_stm32_misc_update-995315459706
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855D:EE_|DB9PR10MB7265:EE_
X-MS-Office365-Filtering-Correlation-Id: 10c2195a-31d3-4fb2-abf1-08df5c6032c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|56012099006|11063799006|261009223027099003|18002099003|261021121427099003|261102123227099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: uU3gkGG1l8my+FW5OBFt3AdVL/XSb33/cX/wFwJQBKT8MTS4mHrDPYLHep+vecTiR7i3xsXrsGiIatgfZj258n18AkPSz8zL8teG5RkpfUxl6LdjfLYjTCl5Ph+lfFhGMrwmiYMRGXb+X49VsIAmK7eWk6jzCv/nD1ZbbSY/HfbHRx1KO6DTJR82C9S+mM6kOIjiizQ61lkTYI6hFrj7sxOfboty6Y9nwRi7XCZwvIEyLuFQJ6lPGlu2EgqAJdk9ltoP4c8W4cl5T3tqHFBO16qwT/wkVxEoHliUgojrpEHn/LZH9IvPVtK6rrtfrHCPu/gr74+MRrz3ZCBwJ3LpB1y5O7IUs7ZnE7pT+ZOz1GG3mYJG4RO38IWJAutUNbZpkhkOVm9ACYN0W2SNF3jHw+tuSk5hIX2yX2GgWFH1w79fdXPZNRVxT8bGYSUxdwwiBFvnjSJIq9LO1hOuAGEhYgMY+3X34S9tnyDQ6QvVTSW4z6SNBJ3qQP9sMBT8MQM3N1qW+MWO0CxAgdSSH9MUFsAMynbEjrJwG31JBvquayCWj0NUHEb3//2mViPG69l//9I1rXrG0bc34OUYZQcHJKdPT40LxCGazUV0JT3rOnkBr5E61A/a4HRvc1cAQpH4KBzwr7OjHJddaG3cNW+HvqMTiUIEYM+gEP+gWsPiI6QnUvsCxYJn58P0hDfOt9D8VfD9a7f8y8DZeooiczE8xw==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(56012099006)(11063799006)(261009223027099003)(18002099003)(261021121427099003)(261102123227099003)(10067099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6WSYNWwDhLjJw6yvvxb0dg/cgGhW/yG8a7jhkqF3X5ECShQtdS5kVU6F23F7mTne+5dTeJWKkUULONGBmPvOYEs7SYpXp7vE6aGgr2Ah0VzCRM64bTwT/Q2KZLKMB9KsFqrG1fHUkNaKZOQXB8Vcpt7D3E7BOvAiSwtTrmu2K5FJ2qZz1NZThHdw6An2hX3bRmoZ5Hu1e2XEqtoGwAIxkPtTLMPxupkmEJp/KDnhloxMas18c8TjJrZYsTXOfcERT7YkX5v/FElkZX4i7JtB5lxqaLn1GDDQFvfp4wlYOjjZsmJ7s0ORZXfnZah4EEfSxQcwxcHH138uDhoTjf7K2lkNDKtSxRG7LqsEzy98hZWQKzGZgikxSwKNqxDz0LwD/ZQcI0uGZ8Qei6mOXVWOGoIamtO8vQTtzHuJCLmDZLTYH6kNVHFhEoaTN406Zi7R
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:07:14.7687 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 10c2195a-31d3-4fb2-abf1-08df5c6032c0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7265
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

In case of error, display the real reset driver's name instead of
default string "stm32_rcc_reset".

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/misc/stm32_rcc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/misc/stm32_rcc.c b/drivers/misc/stm32_rcc.c
index 15bf69f7d57..752f10e368a 100644
--- a/drivers/misc/stm32_rcc.c
+++ b/drivers/misc/stm32_rcc.c
@@ -76,7 +76,7 @@ static int stm32_rcc_bind(struct udevice *dev)
 
 	drv = lists_driver_lookup_name(rcc_clk->drv_name_rst);
 	if (!drv) {
-		dev_err(dev, "Cannot find driver stm32_rcc_reset'\n");
+		dev_err(dev, "Cannot find driver '%s'\n", rcc_clk->drv_name_rst);
 		return -ENOENT;
 	}
 

---
base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
change-id: 20261217-upstream_stm32_misc_update-995315459706

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

