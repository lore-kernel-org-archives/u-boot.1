Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBA4606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vnGpw9Qw;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZlMkSQMU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4503A406DA;
	Tue,  1 Dec 2026 13:57:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MJDkrIiMXuiZ; Tue,  1 Dec 2026 13:57:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8CB73406D5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796133474;
	b=o19B9IG3TCQIW+5m0Vl+RxMBUX0rIx5slyqlWOLxy105kPMSmOZYEJZnS8z8rQdjtwxT
	 kg1ugNE+zZKy1yrRIZAN/Qs/aH+jalALsnVBnVkDUldHEqYEBF3cQBISTFSTVnRFSahbN
	 QolzVmR6wVhuYXil37BSnTk6IQF/rdYPsrOX1PUKQ9HqZxgvK64nCBBm1j6fYCerIg6UO
	 swdIUu5ZH7BYOIzSwfWTrxowBhfKoTSt3BZowGo8hvc2BNK5NoxnOp9sVFd+Gq0muwvsP
	 PnHbqnEdhniGiIJgxGJz+wPHtzUMIh8YE/aCceq3671pg/QJN2kKPYueqjskQE4xMfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796133474;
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
	bh=61SW+KPT3xb/Zpd9rsHXLlYU8D6Ugbm2/wy/dZDCQGg=;
	b=VJPsuSvFtsVv+2RL1/ZuCBpHBPhBZmq9S3wH3ik67pX2xWa6+D7Km/6k2CR8IYtFxm63
	 5Z8t5O3EB1iooWeEkiZ10f1XDyc1PebORYAIs3gH6U2N1zqeDhPPAccUNre2lZY7MzdQF
	 5Q0oy02sfOi6d35s8HZ6vUEMpKpAFftbtj/Sp7ivYTsnf4SQ/r6T0HsyOrAbnSPrpxnAF
	 vLBl6NWN88EUpUA+3BGwUx2VNYgJzs6GQbMRSeL4DHLsPpmbVOhBln4VPApMiZgRmQxAF
	 +6FNnRS3t/XMjoEp7qdCC/5RRSFbA+cAAZfXyEi47B8mwcHaH8Qo7sm4HOs3joM7mxg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZlMkSQMU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796133474;
	bh=61SW+KPT3xb/Zpd9rsHXLlYU8D6Ugbm2/wy/dZDCQGg=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vnGpw9QwsgIs/UrjiuUx2ztUs+rjLI3O2j7MG5GAfGZu0RyFP8az9czhYVDxFHP5O
	 Z2meCthPWXqaiLXp+MkeJzKby0htvZEFac9/qevmagVw+lzD8Q4cTFqRgIFV89XTDR
	 nvzrEE4K3oMAHWI4vZx3D7v4HCFIctnZIY+1Gs4Z6UAJGBE4P4//eGZTDOaJphhGuX
	 1jD8fxgOJMB1bOgpG34Z07NFm0y4CN8uQ0W0n3HpcAyLmFUKA0ABdd+1mk+KnXYG2q
	 1qhCiFHT5S/YIZ6wQWDn1iI+w6EUukxU9g69GLWcfu6CfLWhI2uKZPq/InPxcFEMFQ
	 fKiS8pEehOeew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CB73406D5;
	Tue,  1 Dec 2026 13:57:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 118FB325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0EFB2406DA
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uHH_xwUEd8zU for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 13:57:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6A2B3406D9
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
 header.s=selector2 header.b=ZlMkSQMU
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6A2B3406D9
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=61SW+KPT3xb/Zpd9rsHXLlYU8D6Ugbm2/wy/dZDCQGg=;
 b=ZlMkSQMUs0OWdNni48lphIFDZlmHfE4PqYGxAGfQ/52qrECYAc7SM0QWM2tcOUWDUSBw2EeBfcCzS1zi7UA2/feyMKrynKW6PAhj1j6f4ihzYbYDrVmedsrLZbExaV5nPTX+0T+glCtkSKndCnZoUwTtzD4cDbPS7eWpkfPCN82iAHf7zz1i5NZSPKgeiSDGcU5hs8hud8eFVIGOl95geB87ZAbuyqiJ8U7OPQHG6xa7psNzby1aigrXJPQVaamsCMSQE7o1vO2b6ChPRsSCdWgGS3UWIcQqyNOX8Fm8lw42rdZmbRAwMEuJpfSeH81JtINAvA0upX94sRcIHbDeFA==
Received: from DUZP195CA0016.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:5bb::19)
 by PAXPR10MB5351.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:282::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:57:40 +0000
Received: from DU2PEPF00028CFC.eurprd03.prod.outlook.com
 (2603:10a6:10:5bb:cafe::78) by DUZP195CA0016.outlook.office365.com
 (2603:10a6:10:5bb::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 13:57:39 +0000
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
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 13:57:39 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:58:39 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:57:33 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 14:57:32 +0100
Subject: [PATCH 3/4] configs: stm32mp23: enable RTC related flags
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_rtc_update-v1-3-c1c5c9f0a646@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028CFC:EE_|PAXPR10MB5351:EE_
X-MS-Office365-Filtering-Correlation-Id: dbb92bd1-f9c3-4c00-8855-08df4fb30fec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Nua+BrdIaqcA5XLKgKKbBepSz7R6Lmx25P7ypcX67+NmZrrWh12IXi3Y6TqVenvNwoQwxRvqTBvC1sHbvFLabTinHe29kbXpa8wproXCaKDIEPpOGaIRXf3EQbGJA+EwAfwhbwukPNpVqcwiW8YmXh4mvCVWW14TgL8x4Dsg1B/m7Sng5fDePWdRp1EkRFRJmYITFCL1Y7Blg+o+RSWoACLfinyphHiygaAJ8SLBnTozgpjmjrOuSFtHmrOyXLx5Pfpw/jGWeaWpaKTtcCVRBzyqUXgQ90eJlYg7M4hEj/b8zUrJBzzfNmtCkh5cD1c2Q3O9azwn7FC3T8Btk4QekhiHbTCDbPNmKXJki0I5sLspHF8MdAWEZZBXVi080tkls5s2ao3mt04vXOk++hOrYaGpREgEQiC0z2t5HtWTBAYR9Ovz10oLqD0/7uNnInd3TAHNk1B9z/YTGQfgQ98ViMppRYws6bzseP5SNo+xyy/7FydT5Mayqf/JAZmKlwM543NpxD3TLgK5oO8RB9qaK2qI6fzbNcikPaaSHHj9YZgK4fh2pvLPa3PGvJyDvYW8jtSD3EUUEEdd1ev0KwO9dbGQMMNxPZamrMbBSwq6FgZYi07L2eoPsQqbq2LiPF+foYQo+lljICvZMxHewU2wB54hxcombpW8fo3iDN0twtkp+IW8SZcXwp9xTwxCMdt2JvfScSzJ1v6QTY9tGVJ9JA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cMcLEV5OWDM7BUt5bjMZZ2SH0ytDbpwAdV32GPqaZSDzA/nYESNJOYMlTktd0TJhSmGLr8ewu4cHnRbzu3EexYHY8VKr7Gn3hQo36F+edte1P3BcvzBiynRt/WHA9tf5oBoe31tx4uq0+uBbukKlf81xl8Y0/LW44eeJBEOSqfoKE063kxmI9Xb9Y9VRT6OfqM/gDpI47BZ02lyer4NxgXTDBjiv92dGZBiTrss5mtY684TKuEgIz7vu7osPvgH3FOR1NRoCCbLIpTF6d3uuDstPIqFI33QW7oxfNo202rJFleVP/3IFpRpS16ohsrbrV3Ig04JQcbS61QrCzGSd/SmIHyLw1dtLvDITCRaekAS9RR3QZvjKMJnTgZkAoqvxY50d1M9/e3XMLdozLycuFAcK23IyX+tnZhvQ9uobeKg17r4HeE8qUgUbDSvObioO
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:57:39.3607 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dbb92bd1-f9c3-4c00-8855-08df4fb30fec
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5351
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

Enable CONFIG_RTC_STM32 and CONFIG_DM_RTC flags in stm2mp23_defconfig

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 configs/stm32mp23_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/configs/stm32mp23_defconfig b/configs/stm32mp23_defconfig
index 04aaa0f6b26..1a114f4ea0a 100644
--- a/configs/stm32mp23_defconfig
+++ b/configs/stm32mp23_defconfig
@@ -36,6 +36,7 @@ CONFIG_CMD_PWM=y
 CONFIG_CMD_MMC=y
 CONFIG_CMD_MTD=y
 CONFIG_CMD_CACHE=y
+# CONFIG_CMD_DATE is not set
 CONFIG_CMD_TIME=y
 CONFIG_CMD_RNG=y
 CONFIG_CMD_TIMER=y
@@ -89,6 +90,8 @@ CONFIG_PWM_STM32=y
 CONFIG_RAM=y
 # CONFIG_STM32MP1_DDR is not set
 CONFIG_DM_RNG=y
+CONFIG_DM_RTC=y
+CONFIG_RTC_STM32=y
 CONFIG_SERIAL_RX_BUFFER=y
 CONFIG_SPI=y
 CONFIG_DM_SPI=y

-- 
2.43.0

