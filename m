Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEA2606A325
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jxmq2Ae8;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fPqf7oZu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A899780DE1;
	Tue,  1 Dec 2026 14:49:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YAPwg4KuHsce; Tue,  1 Dec 2026 14:49:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F1E0A80D01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136597;
	b=mHYYc9gYq/hyVR4/B9LI38tbGHS2bzYopCbE7IugMxjsiCQs2ZSaRMXjt93KoMwtbxUY
	 AMbW/8NigffEXKF5kw08cyeoxjzySKgzOaWbRVwz6QyLOtZOtoAVRYdY3xD6VqLQNyN/h
	 6G60Yl44E9V0w8I406/m7VB5IVO7d4OlbmeIiBrAfWnG4en90W4VHoA3S/La8r3ocAafW
	 ATgJgJXttGGPfIhvFF+Ju6pQg2XVBjzsDmJqZ5mi+qtfE2S+nZcjJBOg65inqEhCihMOz
	 kiGDuYg4cCo+avuLJR5RUYeYbWrYHOGvlw/QYIbwu5xlMmttx4MY709rdj7nVFgBLmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136597;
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
	bh=UkiU3SNChNDRBLcPzCZBdMXFqLfTIcPkcUutDzfb2qE=;
	b=UCP5eLo3Djgx+vDbGAiSfBrUFPYhFIiAtYKjDc/ZHVihImvbkMXVH+GH/RulswfOYHg4
	 lHGCBH3Hf9HDkcl1lhqB7GlGQ8iuRMqSqSLN9spiyRQKTCyiAcZCKtX2ZEZYwTB0w7sEt
	 D2eylxuGX4vcjPwsWfJtWeYVBBmaKHwXhOP8pJQ+mcF1cd6niji13KUG1/C0WXI6ZKDlN
	 YUCeyf0VqqvpJpjnTuDwwmJvL/eGOgueMe5Fyvy0nf/q9Y2cvaZZo7JJzddJZ7fZwoCrB
	 F6L1OaOiLSxBndvEIiP9Y8odd1oqHnN6QhzvzMIClPF4nFGsOsBKVkA3fjvXCFnCVpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796136597;
	bh=UkiU3SNChNDRBLcPzCZBdMXFqLfTIcPkcUutDzfb2qE=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jxmq2Ae8WAog4wPErPPY4P5JatJ2mJYwHooOl/fllIAn1y/Tr9IG4cRtB2bARUeXR
	 62Ab7jhZZu+3M/xu4ORwSvi4ZU34+E00ufqTR/JdY0cHkofItoyuNWpHhl40mSxIlA
	 XX0SypMVo65WFJDsrtT2vn8s5JzbZrNosRryQTu0JsDswW16OcBADVFPSzkSFfm59l
	 2RKffHtYkivk45jgpwIu1D+A8x8T93fjzArfgO0Z4wQO4IBm2sWichRECqwfRHtZKs
	 kxK7cjv4HvVKKEY4sm4l7YFhwB7tZ86Pm0hWNyrB5YRUTerWpjM1ZBV0qA73DNKjjl
	 VwBJ239exFWww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F1E0A80D01;
	Tue,  1 Dec 2026 14:49:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AE04472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0C1F240111
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CgMl_c5IKEf5 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:49:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5D49740079
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=fPqf7oZu
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5D49740079
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UkiU3SNChNDRBLcPzCZBdMXFqLfTIcPkcUutDzfb2qE=;
 b=fPqf7oZu3NODJn7KuMUOsHnys/kKaOTwAqTivTf5E+8v09AGrlNBSZXe2doN+p/xPZ8jeG3N5zzFaxgZR6uF6trWGDS5aju9UR21mv70ouV6un6/IzuJL9ggZvizw9K8qX2e3AMlggyxKx7ksXiD6TAjvi/oMPKas6Pzn7kyPt7cqtYX4Z+KK+EkxqDXI+MA4qroqKCmRicINOKclrutyzkRf+32BYyivCzeke54y9uJoBPVtirbshgialaj+V66qyK6iQgOr0Hn7R/DuuEp4j7XTPnxCcDJHgispaf+vAW05nuPBrFCrLYyuyFD+bDl0a6omx4t2jhtKvnxlBQHPg==
Received: from DU2PR04CA0311.eurprd04.prod.outlook.com (2603:10a6:10:2b5::16)
 by DB9PR10MB9911.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:614::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:49:48 +0000
Received: from DB1PEPF000509FE.eurprd03.prod.outlook.com
 (2603:10a6:10:2b5:cafe::49) by DU2PR04CA0311.outlook.office365.com
 (2603:10a6:10:2b5::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:49:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509FE.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:49:48 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:51:07 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:49:48 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 15:49:45 +0100
Subject: [PATCH 1/3] clk: stm32mp25: remove PCIE bus clock from the clock
 configuration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_clock_update-v1-1-a81cd2bfbb77@foss.st.com>
References: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
In-Reply-To: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Gatien
 Chevallier" <gatien.chevallier@foss.st.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509FE:EE_|DB9PR10MB9911:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ec41571-b725-4031-3d49-08df4fba5920
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|56012099006|10067099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: AWjGuT/K0mLH+NOEXUgKkXjVMJHL9ouZk6nQ1QPpUnlMS03ZLdYMF8Huss65J4Drr7uW9abHqu7kpZjytTTFClLmJzj7e8F1crzXVhiEkONij8dKWD7m2xITyxXnWCngQrz+LRNlwqpXZw99Cs07cDBZRof3+2EA8Oj7t6jgh91cwlopRe/Xao+KlPDyFhcTzCGPy9Wnl/WdRYoBSpv2HKdYk14sFfe0anwCICkceC/IQLkgt3A6V25uciXPsUY/OIGBEKVD6uNhF9s71DKu+hlskAL/erZ1rK0LVCe3Ii7T01sok1Kx09djLEZQjs5/ZvC2QXCv8Yf8iPb4jTrE1YUr7UqNwAmvBc94/nTBFOH/EeUPwGiKOnpr7k3wO6jThyN9AAqO6ibSNSZYSLXd4vCUGHBErl9XOpXuUTjRRJRjMBl3m0l8MCMEqPIAgRfoeVoEWWbotslqlXg9fCVHEIJIqFJz6XtDXV/jf2r+FLSo8xCb4pxvu78JsHCI+cJ1X3lp6ruGPRYqjgYk6o0AhNqLkYKfMDy6x0GxTM2aqpruijsNXm8CUdDF4ITa6WMmbViKKQkln8kTx1mivOgdGKJltSqh9jyCAh4Uxx1L+CAgQtBHR+CEcMSswgyTWbIXhx5SH61kKx31mHqRB64n/Edt7MQe1lq+ZJlSyebxBATYtgYfGGHw0lvdVeQUyOGY/MBVGGd+/wb/iqpd3YguXA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ir7xQARZBcIW9Hig/9s3m7zzvDzVFt5i146H8MWMWdHFw/8ddA/MZsKFVKSGR2sxRbDTAScaAADU7qywXg93XJxVsPerEVDEaHQIEYw6neq6+IB+KBeLZOaWBQF0nTVvzA/l6j1LP0XjYO+dTsaJM+b6e/ODyPkNPz4j8ZsR9qxqU4piXSadlS6A6RBloSWZz3aXC3AXgNhPv1sL/Ca7o5P3qG+2fjPpkKc7V1n8rKi1ko8Nj3uWkW7EPZzhqrZmYiweatpbgnBsWei2fApylgWjughSYXUfQKv18UOSRdwgkZj0N56C4gxIYD4fKtzn4V4GLf0K4HJL54azlSna8MYOK/6sbYnDZNaXowdNpxhG+tsKBjr//9ngsjbTDfiY0xCgaLC3JihnMdAzgZhCwj7frWUSxIydONMx7Ts/Prv6Dzp6kvVGwgYqgIbk65uA
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:49:48.6528 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ec41571-b725-4031-3d49-08df4fba5920
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509FE.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB9911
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gatien Chevallier <gatien.chevallier@foss.st.com>

PCIE bus clock is now managed by SCMI, remove the clock from the clock
configuration.

Signed-off-by: Gatien Chevallier <gatien.chevallier@foss.st.com>
---
 drivers/clk/stm32/clk-stm32mp25.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/clk/stm32/clk-stm32mp25.c b/drivers/clk/stm32/clk-stm32mp25.c
index 93ee38ed59e..720ec214f25 100644
--- a/drivers/clk/stm32/clk-stm32mp25.c
+++ b/drivers/clk/stm32/clk-stm32mp25.c
@@ -700,9 +700,6 @@ static const struct clock_config stm32mp25_clock_cfg[] = {
 	STM32_GATE(CK_BUS_OSPIIOM, "ck_icn_p_ospiiom", IDX_ICN_LS_MCU, 0, GATE_OSPIIOM,
 		   SEC_RIFSC(111)),
 
-	/* PCIE */
-	STM32_GATE(CK_BUS_PCIE, "ck_icn_p_pcie", IDX_ICN_LS_MCU, 0, GATE_PCIE, SEC_RIFSC(68)),
-
 	/* PKA */
 	STM32_GATE(CK_BUS_PKA, "ck_icn_p_pka", IDX_ICN_LS_MCU, 0, GATE_PKA, SEC_RIFSC(93)),
 

-- 
2.43.0

