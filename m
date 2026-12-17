Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6926606A68A
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JD7xjuUq;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gToM3XZP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 930E4821D5;
	Thu, 17 Dec 2026 14:40:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rknx3_mLg6CC; Thu, 17 Dec 2026 14:40:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D996F821CB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797518442;
	b=lX/bv4Mrta6Q/Nv4oRIIR8TsFPdfBrCBMmnWqckUyxodN3IFOGU60ww5vdNWP5JNEdsm
	 VCDCuuDt5d/i10RKwu0sOaEL8IhA0tT8npxekUNC+NiSnNayClgeERMlSjnQ4h1Mz0g/p
	 AO15rJJlWo4Va4kuDA5VALR+KB3gSJ+EQzdpZy6TC2Dc53RGrTGBnw+lvSz6NIHPWv/8f
	 jPyPzmtxxGV7v+EPmZzvauNel5VuJmPiUdR8I99kWc/fOr34nGaHgYB2ov5bsBK/bVkY7
	 SXV+Tv6JJ26w0vPP0UF59HJ0DFjDyBYzdm+sYZZ5ZCTPO/C/OLsmWNJVeHv4jSuDd4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797518442;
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
	bh=oFEkbeeBN3Bs5Nin69kEjjSaQtSGLm87McbXuTQFF4c=;
	b=aWqCyAEYCnpLNv40H2Y/yJx3LFX/v+6GbkmNyWvfU7pPBh9z1I+Dwg9jMCjKci/AOcM6
	 W+BiL3M5heQluNPQNHYEi2TjN0O3H1gxDb8HFaELYphMqPKa7OfmuKF5CFqgnYe7Jr+QA
	 awVg3rFVg9VIxmns02jrzffYUTw5d2HKxlvdNf7usz6tt6tzku0fEdNugBUBmzaJoKVur
	 Yf0/DA9tIgoJO4x6SPV1HOa+vy32Akxhu2s9RZw4SGodnAUFRiyvEM1Uoe2mRfWNPyGOf
	 zpmqMLSxhpPuyQZRUYI+fmI7YKjSFywBDMrqpUpIXsZR/URUdbcTKfgCdVTBQBVrsWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797518442;
	bh=oFEkbeeBN3Bs5Nin69kEjjSaQtSGLm87McbXuTQFF4c=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JD7xjuUq6MN+81gxlUXBYLn+WSSTM3DLYNBFxO1U0I5RtacAXioG86QXFgSKAzIYv
	 TmXFWroq9XfSI+a2J/rRddKc29MDEeZ6O09+3x+OO5zf4TSvOpeUt0LtIP1beEnH1z
	 OWocCwuM/c5ByG8iteHq57X3GRMzlwaXRoHWfJx15G3IrlCbAdyIJJKGil1QaEC59k
	 +vjWLF3MnAyQ7j6All6ZFxJMyEywm4AqKDWjC6qn8UsK6fpFj208al01+IzHyM/kAV
	 CoYlVERsa5Hk+/uUDvurW7UCyC77T4CHeD5+Y6vafwKX58cP0modRT4EYE2Q/OuCH2
	 zi2gVg5TZScRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D996F821CB;
	Thu, 17 Dec 2026 14:40:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 114C5D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0384B60F2D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NjxqFxst34CZ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:40:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D8B660F2C
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=gToM3XZP
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9D8B660F2C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oFEkbeeBN3Bs5Nin69kEjjSaQtSGLm87McbXuTQFF4c=;
 b=gToM3XZPsJPrDVRyIyCaGEMLM4HUf3npXeR4fo2GbXZHlCW1sJXatEfJ0sltFlurqjjQMbszT8J8jYGBZPsbaj+txP6QcKYJc+cqT5mc+e937I70JccqcamfTPp8v2cpS/wfB38+JMh0eTJoGJ/1NGhpT8ZauTY8LYw9DkxPteTVPYzKQ1XrOZ6zhGIG/+qzD1gcWx8JBgiMtLmtLP4ILbzb5PkEjgm0boxW3h8oCUGeKXzo6GM8HZsYGLFqWBDYBDZ0tUKsb2hQThL0KLaBpJvBaZRaVA8hQUl7JKYFLfXxFluccYWDYZuLlnocPT1lXXjojOepdzfCoR28Js9ZtQ==
Received: from DU2PR04CA0016.eurprd04.prod.outlook.com (2603:10a6:10:3b::21)
 by AS8PR10MB6673.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:565::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Thu, 17 Dec
 2026 14:40:28 +0000
Received: from DB1PEPF000509EB.eurprd03.prod.outlook.com
 (2603:10a6:10:3b:cafe::19) by DU2PR04CA0016.outlook.office365.com
 (2603:10a6:10:3b::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 14:40:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509EB.mail.protection.outlook.com (10.167.242.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 14:40:28 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:41:24 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:40:00 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 15:39:53 +0100
Subject: [PATCH v2 2/3] pwm: stm32: Remove duty_ns against period_ns test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-upstream_pwm_fix-v2-2-aae71f38a9cf@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509EB:EE_|AS8PR10MB6673:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dd2e1ea-3b85-4ede-d359-08df5c4bb1e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|7416014|11063799006|22082099003|18002099003|56012099006|261026121527099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: /bwMxtxiAMxVzHnBQDV3S4HubQsswI6INYrfBRSQ+hsrO43eNVAS9dEw/+IVy1FjVXVxfEuQt4O5jFBHQ028Xb1VUqvyre9rwHOwmhV6TzyUf/mEEhInBWpCB1nwhcKzURvd8nUOW3Ij8UPHZX8b7mUH/wTWy8fLGAZpGGdGFvI72UMfdwK+d2O5tU1RHNo9Dl+BzoD8iYMjQPm9Cobc5XyBAkRXlHbkzDzyC6yLE35GEHN77nhYe+txJ82vOAri8dKKOvv32GwSumGcSpHtC7SsbSApcHH5hJEYbis1dr4y7f+hwXdC9cW38Cvn8IduAzapD3v8FDs94jnD/Yz29YZeo3xUxkfa2ruk/tlb8ssBvzMjVFvW7kGSVgmlVsyK9dJBZ8q3bwLWi4SVEcCy0L58j/jp1Wb7bQ0KcyFI2d6Bf2Z2/blGBOi8rHslRFaJJWcFfM72gMrJqK318v6z3BYE7leagJhvqNZDUNwQs2bzJ8l3lE/kHOAMNnEP+WKNdBpY0E3+h/gLvdjEWpM/0t7P4DOMH067Pb3hyCrqpGY0TtF90OGTSgbNwYIPx6qlFo1HrC8YVdkTSOzyiMZ2BGWEYsVmJmoLTZXgqgsngP3Z4KZXK3M3UqIuDjDl+dCUog9P5UyKkfWXxRt51axhFDGowVEdjN35l1PiWIwzR2Db3G6I3B89xhSNe4Tqlox1bXHNLYSWNoqvG28+xH1FcA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(7416014)(11063799006)(22082099003)(18002099003)(56012099006)(261026121527099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ry7TkXoIBKy52qMh0D27hzEbG0IPsaaL98mqvzHuX4GsNqEHMjJWo6hyxl4+xE0w0RMzijY45UKr24TuFmzCzYTeiEt9BV3n+JS1k/+IWdlg/Cnfam4HBzYgOV0k+LtbDNGVsvVfzXSpSKZio1o0vb/1eM/9T2N1jg8SsTjBI3Jf/u4un+3v5M+SYis/G/LT6A9Zk5AXs1i0dWoYnYubESC4H9yL9wcFy9SJDPqqMYaxHn2epHbF0We5rswK0LU8vFn7n44+onk1QJd0DDceXDPJ0mVD3l/vgUSmy6zKFh9hhfHtyksf53muDxH2+7HEBU6iYHSrDguE1cm2gfbra2hETfU2Gv9KlVGTx/KdqRSX1WktvgnMrBwcMy+VKMmxYSIm7XCsWLHokDSgcDpF8G0RB9yoIatx3vLyXX0P+ppShNWlCKzbSYuk/PWggn9H
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:40:28.5425 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dd2e1ea-3b85-4ede-d359-08df5c4bb1e2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509EB.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6673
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove test which forbid duty_ns strictly superior to period_ns
in stm32_pwm_set_config() as this test is now done in pwm_set_config().

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/pwm/pwm-stm32.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/pwm/pwm-stm32.c b/drivers/pwm/pwm-stm32.c
index 212389088f7..57c73358eb8 100644
--- a/drivers/pwm/pwm-stm32.c
+++ b/drivers/pwm/pwm-stm32.c
@@ -38,9 +38,6 @@ static int stm32_pwm_set_config(struct udevice *dev, uint channel,
 	unsigned int prescaler = 0;
 	u32 ccmr, mask, shift;
 
-	if (duty_ns > period_ns)
-		return -EINVAL;
-
 	/*
 	 * Period and prescaler values depends on clock rate
 	 * First we need to find the minimal value for prescaler such that

-- 
2.43.0

