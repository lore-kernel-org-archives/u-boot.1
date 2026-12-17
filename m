Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D055606A6A4
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=opkPqBar;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=aLvG+c5P
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C24718213C;
	Thu, 17 Dec 2026 14:40:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l7JffQ1rnyNG; Thu, 17 Dec 2026 14:40:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 81CBC82154
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797518433;
	b=ezfC4iTiKuxORptv1fbJNlxIkPEgkFsNEWsnahMScA6mcH3GWilMu9XZnv+xl1jUPPua
	 +Z+/UH71nKTlEXxLUWYB5gfHScLf0tcipDo+XaFOP7F97mUVXf+Ih+vKkJ9OA4IBQMJfc
	 zzxgo+697JRhyH8K9uzw6JbQZ3KGO5PHxAuX2cssYsYVCBhsemq6bJtHKGmoP/FBKxY1l
	 DD3Kblv0QUtfFKrG+0jElVnpl/9RLLUdVnxcKtv/rLHp3u7/IS4tRQhwhaabZSjQvSR1T
	 4CuREfn9ucZopFh7pcDtKJnHW/dfLdFfPYdseCHLCla1Yt3LqxZLFysepxBj5Yg22+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797518433;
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
	bh=1r9QPk9vzTL0GF0DswKDpatEiJwjTlG5Ncfomy9Gmx0=;
	b=KvNCClyQp92FltT7ev36WhTScYgEznEbT7DYuc0K/PL5+SufUMJX01WuHWM/Xl/InxrD
	 2adzOGECfFzZk2Vm87kKJ2IoDZCcdGzt2bfXTXEEuj9+VaMQiTVZZGAc7dL5FAg2pvGXZ
	 DaxKxaikf9mJiZP6UYnUI67a3zjyo2tiHCAxREUl6UMAhqpOR/Em12hMPdNBK12ZOvdzQ
	 LOscB7KWS/F5LvW4DNVg2oQvy95M5FzWbK6rrTlea3M0rWg3Pxq9COw3YtFJrcseJzPLC
	 ZYIw2Uy0bnrwVYPIh+E08PjDvK0Siqb7mJxsSHj/VTmNAKf+LyMjMrYBrr3j+OMP08w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797518433;
	bh=1r9QPk9vzTL0GF0DswKDpatEiJwjTlG5Ncfomy9Gmx0=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=opkPqBaruJ3GRDkouKrfCmB5JDryI74+BBXvtdWuZCd4jIJs3wNIz9mqreC9gv+fz
	 gMTqtKEr+JxJLOzGCFJ/FZ+8pJHlyZNttCLbJ1ViBCnQdQx2cXK59Khx9sA80iqMIV
	 Ir6xPaDgRjaLco2sw9+gNIYfFXJJtTmTI7yaC2G7rIeiEq3TzYf+aMX5DddCjyOF9v
	 jCyLpnI+ug22ctrAQwlxhhzMrbp6UYpVtNEhMPeEu6wVJ0V/vmAcqGbsSDisGGZ5YV
	 Eq1I0EEZjPrVXhmXiG5/tapGKMT3UETHt6boRrBggNLbOHzd5dUXw038eMhSc0dDHw
	 4H7L5+gsR/sWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 81CBC82154;
	Thu, 17 Dec 2026 14:40:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 86899105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 766CB40C83
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U7SW-HkEdp4F for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:40:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 519C9402DA
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=aLvG+c5P
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 519C9402DA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1r9QPk9vzTL0GF0DswKDpatEiJwjTlG5Ncfomy9Gmx0=;
 b=aLvG+c5PG7IFCKHxioYKr58oZf7hMh7+hIcuFpXHI+4jvhyjB6m4REEOigGVbwPsDsXvXa6CPhmnjneOSFXhWhi1toxWhNDumita9hn1DlHKTVQCWeLMIb09IDlzVe61NjhScj5kSvIwU5zTZE8QHlgK22gbzaOFKle75llXRg9vFLojv5gUmZGf0g4Y9Qp1JIVnOMWrwDj2HgmPu9hw2zWxHJ6Pb01Szr0gcWfTwE9iAQD45S97suylUWYw2K6a+rz6EI9+TQp4BGfVRU86gCEPZZFl3o3yP4fjg+dbq3rF6uhwS95UNrvzzSoVEAXb+BEnRoStfqP2IHh0D82F9A==
Received: from PAZP264CA0073.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1fa::19)
 by DB9PR10MB6451.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3d8::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Thu, 17 Dec
 2026 14:40:21 +0000
Received: from MI3PEPF00008484.eurprd02.prod.outlook.com
 (2603:10a6:102:1fa:cafe::94) by PAZP264CA0073.outlook.office365.com
 (2603:10a6:102:1fa::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 14:40:21 +0000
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
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 14:40:21 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:41:36 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:40:01 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 15:39:54 +0100
Subject: [PATCH v2 3/3] pwm: mtk-disp: Remove duty_ns against period_ns
 test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-upstream_pwm_fix-v2-3-aae71f38a9cf@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008484:EE_|DB9PR10MB6451:EE_
X-MS-Office365-Filtering-Correlation-Id: f111601b-804e-4420-8ea3-08df5c4bad9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|7416014|376014|23010399003|36860700016|11063799006|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|22082099003|18002099003|56012099006|261021123027099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: ArwUMdtiHd/ZzPjukVp2iNg4jK7b4x4UJYEGQ1l0tSFVZJ5Z3O4Ir5QblSVclXvBdl7vuquz4Hx/PwOwaNEWjBGE7c9o3uX+J8joRyJxiko078tEvpOuXTd7Nye5OpVlWjkj6Zlu15k0jeKO1wMTpmaHSxzwfNV1D6zq/hmhJCkSjAf4nuBSsC5tc7AjtoLUZG6uphGblMawOenipr5azUPcGP8DygXGpj14qDY17fcv9d63W+E+JGlKzxDTC+xQQruQjeC7nQOMm3XZuIW7FbM7Tqb2Dt8Ob6cYw2OC6r3XOF75n6ky0z+x5lAYrK5ox/lMhAoVwTPlmHY+/844KNnCAVh3i2qLNwfF5mrMaYBboWtxlx4saxjZOnFYoyRT28A/1cS14k36HfWFqxhRHrzfTefy0uI4FAcoCn5mvbUhJ386P8GbdY/M3fsZalVeoPBL/tGhU49tu04wlJRyHU3d30ItqyKwKueajLpRnjTZ3bOA/PDUta+UB9q0RXXcJMJT1c0R93Q+9DZB1e2ruV9aGGlCmtvFVZYlU7iLtftRVSH85MmFQiJDX15rb7m9A3QHa3rPZxQoVT3wzvYbiGjTkrHV4ooQKfXSJxwK1b+Zr5SBjQlhMtpEm4Ft48L3K9Y0+NqkZsfWr5ju4Dc4Qfj2cfSH5I/zB9CuRX1+fM0BAWyFfzZmpT9y2fV8N4HevvHGLbivBEkUsKAUpyWGYQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(7416014)(376014)(23010399003)(36860700016)(11063799006)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(22082099003)(18002099003)(56012099006)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: isxEwcPZO45+fx+pmS77s/YK5BHfdSifr9w3e3O7V4KQgDMaVnjCrBH0ZVtSzPaIhzbZF5W9JMZAI7VvavMO+Sc/iyq0kFwyaAC6eJv5SvrSRxF3l2zF5JRmMCaYLQjXdCEwnT2J1dJULRzDutQXbyilIIt2mTOtYOrzG2x19mX2ttLgL9BGAKfUW3daSE9QWvJ3UPCyNLOIt9nX8ZqzA9+L0VVbPRdYtmfe8uZOZ5h6UW9aXNIBEjHbOGfxdHcjbgm83/Rde2GjjtoHpC47Tlsr5ZSA45AiXdJGQr9Yxza0IXCOTxyzVU1AY14+v2YyCs7Jn0G/CVmSNYi+qRQKwnTT30/RTsinrKbc5RUahF6ETVPHue61rPN/ztiBw7sVcqigleCnEcKm6urOrVsoptX1KNirelMULAvYRHUSHzjyfj5YufFi56R4O3W2yWtx
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:40:21.4688 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f111601b-804e-4420-8ea3-08df5c4bad9f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008484.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6451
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

Remove test which forbid duty_ns strictly superior to period_ns
in mtk_disp_pwm_set_config() as this test is now done in pwm_set_config().

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/pwm/pwm-mtk-disp.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/pwm/pwm-mtk-disp.c b/drivers/pwm/pwm-mtk-disp.c
index aeaae006a45..e52ff796c48 100644
--- a/drivers/pwm/pwm-mtk-disp.c
+++ b/drivers/pwm/pwm-mtk-disp.c
@@ -58,9 +58,6 @@ static int mtk_disp_pwm_set_config(struct udevice *dev, uint channel,
 	if (channel)
 		return -EINVAL;
 
-	if (duty_ns > period_ns)
-		return -EINVAL;
-
 	rate = clk_get_rate(&priv->clk_main);
 	if (IS_ERR_VALUE(rate) || !rate)
 		return -EINVAL;

-- 
2.43.0

