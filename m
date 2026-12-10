Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D18606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YSUmgulp;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=U6T93Uax
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4FDB181F85;
	Thu, 10 Dec 2026 09:50:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AmqEdaFyIEXl; Thu, 10 Dec 2026 09:50:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 378C281F67
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896240;
	b=XiJEhvtmrWmbJLHa7NQ93qPS99pi03pPJTxQp1DMfwMo5XmNAMIl27vi1sw7iuxroG2C
	 dUUPAica0ro+xLloAVjN/qCfH0SmjE1rBkOWqEMcOziwVvkr+Mm+LCe930cSs9g9TEHiX
	 y9YG5pFwBcl/KM5cf2iAIzagvXtQ9AN8A4Wj0weN2Od4F34JWcQKdoJmj9ua8zt3kumuP
	 VtvOydJYI+SHbwudijJsIvgWh3V8TXVecyETl1NT9aZ/8BB9ztQ+GTTELRgFtfXSozeZH
	 ITx7MsBfNkZ1gkfKy5ynXdnTyTQ9yqWh8z22j8jWdCZBxX3imrgaUzPHERCLl0uRMCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896240;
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
	bh=XKOzb8ZQN441BShaAN89Wm+Z7XG97LTNy8AcVL/ZFNk=;
	b=LkWvzqQeZIrw0I7SUa+hr8cX+AbJiUyDFVCEtfphtG8n4fhw8qw78yCnlcyh82yp8yV1
	 S1u4cK8cFR3VeUaJXK5DpPJm6HUmn1duCcAS+gpume7n5qiICD5dyd/Hpf2/Gy2XFKEHJ
	 ZhU7sDSNXBpJmzYZodvnZGjID+5Ph4glN9nPcx36JF4cQdxgAPK0sPHyAW2oUAXdbFSEp
	 2ZueRLx3ObNT2vMwcK/43bR7EQImojByZ35Spn3CB7Vufiju2QhQpDfhe/fBoMOU+VFNz
	 fUxRoKYE+bAqwqEdRECMulxYf0eORrFPeExU4A0ONn7/h5nEaNIfl54LC0OXqkdoabg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796896240;
	bh=XKOzb8ZQN441BShaAN89Wm+Z7XG97LTNy8AcVL/ZFNk=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YSUmgulptBBCmCqefdov3IYNc9pyBUQeAk0F7Ya3rcDNfpsh4Z974osTbhHv2BHZQ
	 OVZI/2br0rm6frhgd0+eiqW3PEBH3TH6S3yzNa+PBxFNug5TjLBfdeJgP3OA9S41JY
	 YYXiCdNKI5E7gYGzG95vbjVv+9NRXN45QlTP3gAqDux8cQlnSeZT6WFnbMYamHHZhu
	 WQugqkT1OFNoc2xpHXiQ357bJ1vwefqtJBtZxvQbs4US9qZjnK6cMtstMI3bK/Bzic
	 d22ZJ/3ysUVvcsOllWRKwSjP4zNsi1Jl9LtDmcjHggPF9+N8bbdg5cmS7PS7MgYCAN
	 XhnF0R73aqxBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 378C281F67;
	Thu, 10 Dec 2026 09:50:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 50C45372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4233840AE3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o4mgFFSYOtYZ for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:50:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1E35440ACB
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=U6T93Uax
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1E35440ACB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XKOzb8ZQN441BShaAN89Wm+Z7XG97LTNy8AcVL/ZFNk=;
 b=U6T93UaxeAf7y82FyeqKS+yj8bEDcFvyReyIulGVt78/RbQ7Gz9YCxeEy183fJI7fU3y99AawS0wBFE+H+egPiTdhwrCJGR/kQwKMvEMYSEydU98Sg4ZbxVKpwTemmF4prDUVT84LrkKVU9YrxKOQHPH6db2es4Opad/Q268ercZuLyaW7wxhxzY9vzQ3WMzuNgwjsRHldNSp2OKrc5NxAET5p497Psx9Df2TlCVsDllp5UUGYol0QcoBE8j/weOfG+AChaLf8QEufmDg+RctbiySenxrhGiFXsiq+Fv1wET3hkPU96qMufK5PhjrSjI695sV3QRDQSYBm2AcOF8aQ==
Received: from DU7P189CA0020.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:552::30)
 by PAVPR10MB7115.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:316::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Thu, 10 Dec
 2026 09:50:25 +0000
Received: from DB1PEPF00050A01.eurprd03.prod.outlook.com
 (2603:10a6:10:552:cafe::a2) by DU7P189CA0020.outlook.office365.com
 (2603:10a6:10:552::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 09:50:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF00050A01.mail.protection.outlook.com (10.167.242.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:50:23 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:51:31 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:50:20 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 10 Dec 2026 10:49:40 +0100
Subject: [PATCH 2/3] pinctrl: stm32: Isolate IO sync code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261210-upstream_pinctrl_gpio_fixes-v1-2-6994e8ba4faa@foss.st.com>
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
In-Reply-To: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
To: <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>
CC: Tom Rini <trini@konsulko.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 Linus Walleij <linusw@kernel.org>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Antonio Borneo <antonio.borneo@foss.st.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Fabien Dessenne
 <fabien.dessenne@foss.st.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF00050A01:EE_|PAVPR10MB7115:EE_
X-MS-Office365-Filtering-Correlation-Id: 54e2a4dd-ef58-4eb9-49a8-08df56a302cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|260925021311599003|56012099006|260925022911599003|260925021911599003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: cfj8YnjWPRWFaYoSzbO94JSnpHRduyBh63/xW6jSkA7iUcgQTUr1y2o+Aa/Qv3mTLouWKk06BwxadpDlthPe1suOftMhxXV5kSIxKCloITTUYzDVMvNaQh/IYP5cEbtDI9HQgLgzVb+YCd5HGyUXaxhHrP5a0Ljy3BVfjlX2/mI93CyzTf7FGT6l93//MdlbZcdJfUcfh0VKUCwB6/SIFReRzq6CZwQZEiJDIMzy7UVY7mB1Xl3NWokEdS3HwIZ23UKgiMdUPUbrnvEMZ9BNpGBc9aRXc89MAJlRjAJ0eOZRFVj9hZ+yPxJ5giXNSY5ykwncI5W3h3EXabu0UyDJ9ATz8/EKWpHSWYG1LXFs/YtPFifJlAzO1O7PxPXMh6ya5Q1rsAzd78a8EmW/iZOKyXogjkKf28+//wCc1i5gdD9SSiGHbDxPQkrwp9Tjs/DaWKodESacyXC7ltw/CuAKqDgVoe9MkAggm+IuVNogyQLVqbpTMk4wd5IhmJ0lnDjHFHw3xwdg3dLoBpIzxrgN3u6ZC5xdMZi0kbqW2PJhdWUDZRBANfOe4Bypgl/msyUKFdlMi1wBib3uIT4tik98qkqHsH9TGoCDUsBwPcoO0BOsqh0WMKRoTjZEtBNPaU9FpF31h2nhi02GTG81QNR2eTAPesw7BqKSSWmbAihRcrHF9Ke5qMOhusCg4Kn3dsO+AMlaf8q3XjPmdqIiWjzxXw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(260925021311599003)(56012099006)(260925022911599003)(260925021911599003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: npHOB7752Qjf4IukVZeGdJuTDzdigcm29o0Ju4ykM3tYclEhChuWzJ2bqR3F4r9DhggKNsnS3/LbO8vDMIEuiDwz8b4FSZsg3Aijxgiry0+7Yi73T7sA+nQZo6zsuL2ZsnTEruoy6v2VSJb7VLhJVgASyxMPz1kZbqX5tjnF3HyDSbZJms2O7Zi3wwXxq0X/Q/pjtnL+2QCFAkyGin/+KlM2tJ+4pz6sSD/lYRe6Bf1hwosxaguanjeEgIgmTPOCkN8npIgg0FRVx6X2ksP7wxNn8j2DKpJGZH8NOKUCE9/h32WtC/QDZAAmb2puZahn/reX4AcX2gAtnsQ35Vs1HbSddt9m6IWdqYsktLjgue8I46hZvt6WrA+IuOvwGHt/U5TzSvyx+6jqEFJJ8ASrKrECmRjXXINlph4BXZsi6hf6Di4D8sqN7mp5nUP23JOH
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:50:23.5265 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 54e2a4dd-ef58-4eb9-49a8-08df56a302cc
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF00050A01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7115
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

Isolate IO sync code using STM32MP2XX flags as this feature is
only available on STM32MP2 SoCs family.
It allows to keep STM32F769 SPL code under the 0x9000 bytes limit.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/pinctrl/pinctrl_stm32.c | 130 ++++++++++++++++++++++------------------
 1 file changed, 71 insertions(+), 59 deletions(-)

diff --git a/drivers/pinctrl/pinctrl_stm32.c b/drivers/pinctrl/pinctrl_stm32.c
index ee213c26654..d5411204670 100644
--- a/drivers/pinctrl/pinctrl_stm32.c
+++ b/drivers/pinctrl/pinctrl_stm32.c
@@ -29,6 +29,7 @@
 #define OTYPE_MSK			1
 #define AFR_MASK			0xF
 #define SECCFG_MSK			1
+
 #define ADVCFGR_MASK			0xF
 #define DELAYR_MASK			0xF
 #define ADVCFGR_DLYPATH_POS		0
@@ -333,13 +334,16 @@ static int stm32_gpio_config(ofnode node,
 	    ctl->pupd > 2 || ctl->speed > 3)
 		return -EINVAL;
 
-	io_sync = dev_get_driver_data(desc->dev) & STM32_GPIO_FLAG_IO_SYNC_CTRL;
-	if (io_sync && (ctl->delay_path > STM32_GPIO_DELAY_PATH_IN ||
-			ctl->clk_edge > STM32_GPIO_CLK_EDGE_DOUBLE ||
-			ctl->clk_type > STM32_GPIO_CLK_TYPE_INVERT ||
-			ctl->retime > STM32_GPIO_RETIME_ENABLED ||
-			ctl->delay > STM32_GPIO_DELAY_3_25))
-		return -EINVAL;
+	if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
+	    IS_ENABLED(CONFIG_STM32MP25X)) {
+		io_sync = dev_get_driver_data(desc->dev) & STM32_GPIO_FLAG_IO_SYNC_CTRL;
+		if (io_sync && (ctl->delay_path > STM32_GPIO_DELAY_PATH_IN ||
+				ctl->clk_edge > STM32_GPIO_CLK_EDGE_DOUBLE ||
+				ctl->clk_type > STM32_GPIO_CLK_TYPE_INVERT ||
+				ctl->retime > STM32_GPIO_RETIME_ENABLED ||
+				ctl->delay > STM32_GPIO_DELAY_3_25))
+			return -EINVAL;
+	}
 
 	ctrl_priv = dev_get_priv(dev_get_parent(desc->dev));
 	ret = hwspinlock_lock_timeout(&ctrl_priv->hws, 10);
@@ -362,20 +366,22 @@ static int stm32_gpio_config(ofnode node,
 	index = desc->offset;
 	clrsetbits_le32(&regs->otyper, OTYPE_MSK << index, ctl->otype << index);
 
-	if (io_sync) {
-		index = (desc->offset & 0x07) * 4;
-		advcfg = (ctl->delay_path << ADVCFGR_DLYPATH_POS) |
-			 (ctl->clk_edge << ADVCFGR_DE_POS) |
-			 (ctl->clk_type << ADVCFGR_INVCLK_POS) |
-			 (ctl->retime << ADVCFGR_RET_POS);
+	if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
+	    IS_ENABLED(CONFIG_STM32MP25X)) {
+		if (io_sync) {
+			index = (desc->offset & 0x07) * 4;
+			advcfg = (ctl->delay_path << ADVCFGR_DLYPATH_POS) |
+				 (ctl->clk_edge << ADVCFGR_DE_POS) |
+				 (ctl->clk_type << ADVCFGR_INVCLK_POS) |
+				 (ctl->retime << ADVCFGR_RET_POS);
 
-		clrsetbits_le32(&regs->advcfgr[desc->offset >> 3],
-				ADVCFGR_MASK << index, advcfg << index);
+			clrsetbits_le32(&regs->advcfgr[desc->offset >> 3],
+					ADVCFGR_MASK << index, advcfg << index);
 
-		clrsetbits_le32(&regs->delayr[desc->offset >> 3],
-				DELAYR_MASK << index, ctl->delay << index);
+			clrsetbits_le32(&regs->delayr[desc->offset >> 3],
+					DELAYR_MASK << index, ctl->delay << index);
+		}
 	}
-
 	uc_priv->name[desc->offset] = strdup(ofnode_get_name(node));
 
 	hwspinlock_unlock(&ctrl_priv->hws);
@@ -431,54 +437,60 @@ static int prep_gpio_ctl(struct stm32_gpio_ctl *gpio_ctl, u32 gpio_fn,
 	else
 		gpio_ctl->pupd = STM32_GPIO_PUPD_NO;
 
-	s = ofnode_read_string(node, "st,io-sync");
-	if (!s || !strcmp(s, "pass-through")) {
-		gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_SINGLE;
-		gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_NOT_INVERT;
-		gpio_ctl->retime = STM32_GPIO_RETIME_DISABLED;
-	} else if (!strcmp(s, "clock inverted")) {
-		gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_SINGLE;
-		gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_INVERT;
-		gpio_ctl->retime = STM32_GPIO_RETIME_DISABLED;
-	} else if (!strcmp(s, "data on rising edge")) {
-		gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_SINGLE;
-		gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_NOT_INVERT;
-		gpio_ctl->retime = STM32_GPIO_RETIME_ENABLED;
-	} else if (!strcmp(s, "data on falling edge")) {
-		gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_SINGLE;
-		gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_INVERT;
-		gpio_ctl->retime = STM32_GPIO_RETIME_ENABLED;
-	} else if (!strcmp(s, "data on both edges")) {
-		gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_DOUBLE;
-		gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_NOT_INVERT;
-		gpio_ctl->retime = STM32_GPIO_RETIME_ENABLED;
-	} else {
-		return -EINVAL;
-	}
+	if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
+	    IS_ENABLED(CONFIG_STM32MP25X)) {
+		s = ofnode_read_string(node, "st,io-sync");
+		if (!s || !strcmp(s, "pass-through")) {
+			gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_SINGLE;
+			gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_NOT_INVERT;
+			gpio_ctl->retime = STM32_GPIO_RETIME_DISABLED;
+		} else if (!strcmp(s, "clock inverted")) {
+			gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_SINGLE;
+			gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_INVERT;
+			gpio_ctl->retime = STM32_GPIO_RETIME_DISABLED;
+		} else if (!strcmp(s, "data on rising edge")) {
+			gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_SINGLE;
+			gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_NOT_INVERT;
+			gpio_ctl->retime = STM32_GPIO_RETIME_ENABLED;
+		} else if (!strcmp(s, "data on falling edge")) {
+			gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_SINGLE;
+			gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_INVERT;
+			gpio_ctl->retime = STM32_GPIO_RETIME_ENABLED;
+		} else if (!strcmp(s, "data on both edges")) {
+			gpio_ctl->clk_edge = STM32_GPIO_CLK_EDGE_DOUBLE;
+			gpio_ctl->clk_type = STM32_GPIO_CLK_TYPE_NOT_INVERT;
+			gpio_ctl->retime = STM32_GPIO_RETIME_ENABLED;
+		} else {
+			return -EINVAL;
+		}
 
-	if (!ofnode_read_u32(node, "skew-delay-input-ps", &delay)) {
-		gpio_ctl->delay = delay / DELAYRL_UNITS_PS;
-		gpio_ctl->delay_path = STM32_GPIO_DELAY_PATH_IN;
-	} else if (!ofnode_read_u32(node, "skew-delay-output-ps", &delay)) {
-		gpio_ctl->delay = delay / DELAYRL_UNITS_PS;
-		gpio_ctl->delay_path = STM32_GPIO_DELAY_PATH_OUT;
-	} else {
-		gpio_ctl->delay = STM32_GPIO_DELAY_NONE;
-		gpio_ctl->delay_path = STM32_GPIO_DELAY_PATH_OUT;
+		if (!ofnode_read_u32(node, "skew-delay-input-ps", &delay)) {
+			gpio_ctl->delay = delay / DELAYRL_UNITS_PS;
+			gpio_ctl->delay_path = STM32_GPIO_DELAY_PATH_IN;
+		} else if (!ofnode_read_u32(node, "skew-delay-output-ps", &delay)) {
+			gpio_ctl->delay = delay / DELAYRL_UNITS_PS;
+			gpio_ctl->delay_path = STM32_GPIO_DELAY_PATH_OUT;
+		} else {
+			gpio_ctl->delay = STM32_GPIO_DELAY_NONE;
+			gpio_ctl->delay_path = STM32_GPIO_DELAY_PATH_OUT;
+		}
 	}
 
 	log_debug("gpio fn= %d, slew-rate= %x, op type= %x, pull-upd is = %x\n",
 		  gpio_fn, gpio_ctl->speed, gpio_ctl->otype,
 		  gpio_ctl->pupd);
 
-	if (gpio_ctl->retime || gpio_ctl->clk_type || gpio_ctl->clk_edge || gpio_ctl->delay_path ||
-	    gpio_ctl->delay)
-		log_debug("	Retime:%d InvClk:%d DblEdge:%d DelayIn:%d\n",
-			  gpio_ctl->retime, gpio_ctl->clk_type, gpio_ctl->clk_edge,
-			  gpio_ctl->delay_path);
-	if (gpio_ctl->delay)
-		log_debug("	Delay: %d (%d ps)\n", gpio_ctl->delay,
-			  gpio_ctl->delay * DELAYRL_UNITS_PS);
+	if (IS_ENABLED(CONFIG_STM32MP21X) || IS_ENABLED(CONFIG_STM32MP23X) ||
+	    IS_ENABLED(CONFIG_STM32MP25X)) {
+		if (gpio_ctl->retime || gpio_ctl->clk_type || gpio_ctl->clk_edge ||
+		    gpio_ctl->delay_path || gpio_ctl->delay)
+			log_debug("	Retime:%d InvClk:%d DblEdge:%d DelayIn:%d\n",
+				  gpio_ctl->retime, gpio_ctl->clk_type, gpio_ctl->clk_edge,
+				  gpio_ctl->delay_path);
+		if (gpio_ctl->delay)
+			log_debug("	Delay: %d (%d ps)\n", gpio_ctl->delay,
+				  gpio_ctl->delay * DELAYRL_UNITS_PS);
+	}
 
 	return 0;
 }

-- 
2.43.0

