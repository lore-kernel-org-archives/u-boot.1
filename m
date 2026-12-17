Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92532606A6AB
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kbH1WVuR;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hLsjJEqR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 60EEF81F3E;
	Thu, 17 Dec 2026 14:40:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vBH4f6GDH77j; Thu, 17 Dec 2026 14:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6A5282133
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797518431;
	b=GUZx/7kaiZKYp+/ppQLpa41VAyG/7TYJBuynCFqpqKxp0gWPPzNEhgoDsIU2U6IxdZEu
	 Q/EgpSqUFPHIJxeO8tPHVBiIepd+C02odJAFY7r26YZHhUeG4TMeyP5XN3IrS2Qnnx4NU
	 3a4CFYaOaPMYlt86riSaqShHSXn6h8UoKGekoMOD1JoZx+uIjPvy36NOSBLnsIhqgiY7z
	 E2e7tJlSYAmzCgmAI1T/GbCCweJ2TqxQDvTkOe25S33BLe/5I19AumN6iJCfPqjwgT11/
	 F2/QZV9xiei5LPfe2U49grkqtKMrsRKPN8/q1cZLn+n01qIiz5EK4nvs8GgCShI1Evg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797518431;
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
	bh=QKcv++ROZxGs/qspnFVN2iVp8aHoeSP/bx9XFRF+x3A=;
	b=O9AUuhsIR56Nq4/JzEwOhSIx51uB2uwM8V9UXYY8FoWsN8rz6zi/AB0FYUB3GZdoIFmV
	 6IeXRWlGe4aUIWuYQ/Nq9YqMpJZAZyibeKDA7fkRwVIWuAHNysSQuAzyRRL4AyAXRas0Y
	 m0fGLRoUb3RJZYDEABKdlQDg/ekf4KmB5C5HNxOMILZQbcIwRlGRrpYEiZVwK1q0UGICi
	 GSnSB7oGdmxxgAVwQR5icmsS4AzE/fOxqsUVBZwYRV1scqqRU8pHAEXcpvDwPYsIQQBKe
	 jND3zjLuHROvocQYURG2XHwMrFOubViTuqFtdt91eQ6AICPUJWMAnzAhoblJu2L2ttA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hLsjJEqR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797518431;
	bh=QKcv++ROZxGs/qspnFVN2iVp8aHoeSP/bx9XFRF+x3A=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kbH1WVuRrSuxE9WJ/owx1m62IoZ7Fe8i0zXDMHcUVSo9TEYm+AQAYuPVuw8cCnVxt
	 uek235gFptIwiKA9fsidBl6MScYOCPetz80YNaNu7bQK1pc7FBgWzkxqt7E84ST5nF
	 J9KG8Vz40VJKiQRfEIfSLtpn9bAB7ue7f+BRtGFo6vJBvisBgqU9cttJ5MZG1gyDPE
	 6aL6ohYH9b9hxffEKgPgP7e7Asoqaos63nI445nT6PrZEq3I18gRuPLtCFODZCQ/UF
	 S1zBDWygGlC6VH6OxRNWJgBJgZNi21EVe4UgibHCEOTgoyROnuA/ZeXIyoBzDiPHPp
	 ROwd7yx5s1biw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B6A5282133;
	Thu, 17 Dec 2026 14:40:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CD0FE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2E74582133
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Uh54SoWktiR2 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:40:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 836F181F3E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=hLsjJEqR
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 836F181F3E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QKcv++ROZxGs/qspnFVN2iVp8aHoeSP/bx9XFRF+x3A=;
 b=hLsjJEqRUG+ilu7IdjPNvIBss+A/ptetVuVYD0rrai1+KcFG+B9XIApIVM1VCQXefT5gvxbiajRIvWh2cTbPqv43hRo0QD94SrcfLQqjvfW5SSh9CX8SD0SatikVDiomigH1M0Js4YKFUte2YJBduETe4AGGdmybEr3CgIdVGBmlNVCsQBYffQFd0RsLjZi+81ON4wvv8CEp47IjouFTQmS8aWi/lCmggHazUToTlJc7xXXiBsCNYusRPpnoNAA9bvXcSzkKF9ppzYIN94PPaySkURFgRwlZ0iaur8n+Ge03W/+0/NCJhroMi/aVwRqAVrrDRyp46jl7b0uvhOQYkw==
Received: from PAZP264CA0087.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1fa::7)
 by PA1PR10MB8894.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:441::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Thu, 17 Dec
 2026 14:40:21 +0000
Received: from MI3PEPF00008484.eurprd02.prod.outlook.com
 (2603:10a6:102:1fa:cafe::2e) by PAZP264CA0087.outlook.office365.com
 (2603:10a6:102:1fa::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 14:40:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008484.mail.protection.outlook.com (10.167.240.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 14:40:20 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:41:35 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:39:59 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 15:39:52 +0100
Subject: [PATCH v2 1/3] pwm: uclass: Check if duty_ns is lower or equal to
 period_ns
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-upstream_pwm_fix-v2-1-aae71f38a9cf@foss.st.com>
References: <20261217-upstream_pwm_fix-v2-0-aae71f38a9cf@foss.st.com>
In-Reply-To: <20261217-upstream_pwm_fix-v2-0-aae71f38a9cf@foss.st.com>
To: <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>, GSS_MTK_Uboot_upstream
 <GSS_MTK_Uboot_upstream@mediatek.com>
CC: Tom Rini <trini@konsulko.com>, Cheick Traore <cheick.traore@foss.st.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Thomas Perrot <thomas.perrot@bootlin.com>,
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>, Igor Belwon
 <igor.belwon@mentallysanemainliners.org>, David Lechner
 <dlechner@baylibre.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008484:EE_|PA1PR10MB8894:EE_
X-MS-Office365-Filtering-Correlation-Id: b2ed5f79-06b9-4cc4-117d-08df5c4bad26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261102123227099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: NG4fuo7xzUluwB9hislNw8FkiCfjXIdqi1MhOeyHUS63Go6+t0IqPL+wLspCNll8N5aIcI0d4XSOz5fvUxN5hHT3QQgOGyp7z5gnSVoA1OHSdeYMLFy6fDwGwJThHSKi106nCOzjzGZyG32Ij6OxyNZV4ggUTP3aVSFT50mgxxLuPsRJ+V8syVP0tIewt+av03gXIQDG75Zzfd6I1hlQb6SLxKGQ9hbOKUsu/GFF6qdKALhOGCofWYeMLqvHZMJRH/Sa2pFdTxEWxmLJtBMQJtA9cSDqUASLB22hPoKZaK7sM4zutOF1ifOZ6s8A5xY8AXIt//DSEs+MKw4wKgClNJ6OyeVExGbX/TflVDe1b6uSE/jOhcGD6ImFIWFDtrUz60fm+rttH+2ZRUoeUWmyh9eHRdIXMPPsI8SeUNYJD4Dwf2JJLmSsgV3g7e30wk1TULhluMlrlLOdPhj2hImNnjhzsEVOD8UU8R3Z8n9qG6ZhADk7Ne6Ipjf9pYTDQ8bLuQjd3Y3z2Gzt+xajdwD8kDbPCVmvuLu1lZ1pc8XUL3mWsHsrziMvUo8LttM6Pr9tbt9smTxy+kZkHKMMEOr9rKmztM3eGfJi06eyg18Oei5dTb70vW7Rl79L9X60jvECIjzZOAXDqGRQ8B/8l0Gr6YxIlHXw9gbysSQfyAdmlcbWSz93n/w7DlywWEYMeYTGep3Zud5iN8TcJWUuZP1WjQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iH1F+QeH+tpokZ0bl3t1b/sFlA9ishG8n8f3P+ToM/ml7CPcyUFLfJSizs2oa9y/dURbACBGSeT4ZU/gbe8sVf9EIIn/uwk3UxwyMU8wGz3xhDio+IizL+dSP0q+tTg3YXanmPON7rVbxOREIMyEqmLRJfWBUplsQR+QSRyfj92UgJYAda2c6K38Q1Lz/Rn4ktyW1HCrxPrJPnR3Ad0d/DiNLxl9qInlTNKpRUo/OGnOC3NMkf8T2/ZzRn588wYijMEDKYBZTY+SerWB2MYe/eBtoOjvwzeVSF5LWVDr+MJZioSQXrjqsgoYaVYj8Cp60pjHqBkkC+G1jIjkpsSVDdiRgiKu8cNQwPWGWY/kAo7ic6nFSssCZT6EchemQc60v5e9OCIFf0wqg+4Ehp6Lzkl1tLxAXlW1aUWvwNSIS4s7mXJubHXVmNBmXpZnZuyc
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:40:20.6742 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b2ed5f79-06b9-4cc4-117d-08df5c4bad26
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008484.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8894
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

From: Cheick Traore <cheick.traore@foss.st.com>

It was possible to provide a duty_ns greater than period_ns to
"pwm config" command. The framework must check the values before
providing them to drivers.

Signed-off-by: Cheick Traore <cheick.traore@foss.st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/pwm/pwm-uclass.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pwm/pwm-uclass.c b/drivers/pwm/pwm-uclass.c
index 6543db1d623..b4491f7dcd4 100644
--- a/drivers/pwm/pwm-uclass.c
+++ b/drivers/pwm/pwm-uclass.c
@@ -27,6 +27,9 @@ int pwm_set_config(struct udevice *dev, uint channel, uint period_ns,
 	if (!ops->set_config)
 		return -ENOSYS;
 
+	if (duty_ns > period_ns)
+		return -EINVAL;
+
 	return ops->set_config(dev, channel, period_ns, duty_ns);
 }
 

-- 
2.43.0

