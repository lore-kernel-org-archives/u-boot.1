Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3CD606A335
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xVNij9aO;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=D0XE4Ds2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CADA811D3;
	Wed,  9 Dec 2026 16:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5PwXpHk2RURC; Wed,  9 Dec 2026 16:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF27181199
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833395;
	b=b+AbcOu8SuqldHHc6FNJ5XOyOSYcN1QBg8bnr0jg4uI+UjgSf6fvQ5EJXMNSHlPE30B6
	 R/nGjzeueZrr9WviBpUXnGV9R6XgahunxPEFm5ffqgxZeUXozTav3BSu2jfkhDVAu6XLk
	 KKPDw86NgeCMtNb4ynS3+LZ6vuAJ6X/6lSJsSJgzlzysh1McOkxkawj+FcMusDZmQQ4Nr
	 faiFo6VrvAOjU3Mt4Ige6as8mYKe0AUlfPeRboKOUKAT7dsJNzgxV3REh3FaKtMs0leM/
	 15VWlfgCvnUj080s9Ot203x88INze48mnspHwVWGPzwa9oIwY5SChot1h6wHAwYM2OA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833395;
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
	bh=HS25fC34eAS4FJm6n0Vw1qqIJhdbOXq1urPRxZG1pw0=;
	b=R4Mi0WlpzkR3PIRXeZqKivCgHGDRAqowD/lnIlfGfbZsL3/qcvdLZNfFx+xeXwjBnyom
	 jZrjmmUSDdtfBJm86ZVQFwKDsNCZUFChrsWcI3ytvsENpr/E2XPwkmGvga2Ir9byb8e9C
	 zGmWkNVMVSNeD3JfUo6OxX1veK1mOhh6ZviO2ACHkiMOdgCUdK0A8+kbDtUFDEGb9AZty
	 MZUfYiM4Q4rtmBynhLmz0vtVi/UTkXTHrtqcvMvV9b1/Rnf3PNbfFLa31AowBuXgewUks
	 IhDVe74QX6lxk4/6DRQGbvDfXSfixHhOC49ZeIuU8PhmmtVJp9iDrXwlt4f1ZuChWxA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833395;
	bh=HS25fC34eAS4FJm6n0Vw1qqIJhdbOXq1urPRxZG1pw0=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xVNij9aO7aJpLgRzJYDswAxAc5xEz2cEvBgRQqvlB3wsHLWdUOz+DQS7StLmPsq8h
	 vL+ESVw1MtGcekj4PSuSvVXmPv8x+etH282Qc7C33mXDwnVpdp2DrzTzC9BbMpuvJU
	 wD/3cBdZOIwAM2YnMWIfeTEgV2k0HSXuytoKFU6wv1/hQD4G4UX3XBCFZBYqGLZ/9I
	 8OgIt4NG+yUw5frHOXYjQoSbI2oW4NqUPws7ajkvuGioTXch6rlpYDDCjd1UcvKDI8
	 sQQVthxF+TdocrQ4pN4l9U0rBZGDSMilvwCezpvupc9PwhUAvIusGD3kOaLLEXdnTW
	 9GXxgAv0+PSrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF27181199;
	Wed,  9 Dec 2026 16:23:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5AE671C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5842C60A95
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DO2QjnMl_-W5 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7D98260A50
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=D0XE4Ds2
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7D98260A50
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HS25fC34eAS4FJm6n0Vw1qqIJhdbOXq1urPRxZG1pw0=;
 b=D0XE4Ds2S+w8VTpdBIPF8yXtxhldld3AGCyxTIHzBA72KsY/V2Kxt6y+0ZVbUwPduNiHO6mj6Mp0HLCIPrSSPmJqvPfzlV+rQirHHpcsojL4kSgdKPGwNsz9F2jEhKk2viuFtThuJqqP9lT/r9hS845g1VMZRRVIhp6BRT8Uw+q5/6S5rOMnfksnxHbr3tTRUQ/yiPddftlbK6CmdQy9DDn2rddOtLdEKTSqfny2YJivkCLT5iYRNHCk55R2lkLnH5L45DH4rO0joLlBr80gNQMJZjAe5qtkDNYAQY1lJLgAfzXeJ0gdnOHZDyuqimep5zkbBWIPOlINfCcaIoNSxA==
Received: from PAZP264CA0015.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:21::20)
 by VE1PR10MB110162.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1f3::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:23:00 +0000
Received: from MI3PEPF00008555.eurprd05.prod.outlook.com
 (2603:10a6:102:21:cafe::8a) by PAZP264CA0015.outlook.office365.com
 (2603:10a6:102:21::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:23:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008555.mail.protection.outlook.com (10.167.240.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:59 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:09 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:59 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:57 +0100
Subject: [PATCH 10/10] configs: stm32: resync stm32f769-disco_spl_defconfig
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-10-f0c23b9902ec@foss.st.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008555:EE_|VE1PR10MB110162:EE_
X-MS-Office365-Filtering-Correlation-Id: f370725a-efcd-49cd-2c65-08df5610b0e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|22082099003|18002099003|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: myC0cXDYpdhcEEEIIGQZRIPLcIuOQuuHmRkp5c0QV6TLpKMU7qVSrbtA75o8o0r6Cea4r0x0j12W9KONKerzs3QTIC94q6EUoeSZ9qhvgZ23BBsyUk9/j49xOrRyErQsdaJjVLLL0d5u1xLfUS0iCDWn/zMQHBiUjtU4+bovIfCMkiubAt7cCq6q1stVnuOKIoWVIPr5RXpSWNKk26iomnwhnOPlgtzK33WG97i459PWwNCLq62SLiyID88mtgFOtc1avd/RNwe0fD+ipriU1o51pD3Tz/BnB17FsYCc8Ch1IdsJQru+yvP6bEqp/7+Omay3550/dlH8EE3JyfFW1hSZw8WpaAnFZRQiwHeUDpzu35+oXy3Kza7dJjLS4OklU6AEK/hOuhO5vZ0v3q8hLz5/pAtaEzkS2S5mXaMCLt2LXvXbA0wCdQlL+9bkBHxFpenRJM+k2tPUg2mdC9Cjl8f8W+fvmemTPwWJsWefI+mNvAlLtzUlU7dbqWZY0jtDWrQlvofwd16r/Bf5L814XXx81ADZi2ePmRX1rnB82ofFNzVxf7jpT7Y8rp4CVtoraA9RvzzRexSaEicSzu/1whkRTAAMBiXUE/YFUk3Pg/FziVCI9+pCws6k+9/l4EkbM9xwVSnotuXIajidIdbUieyUOi15Yn40FKj2TfnpjcGALxFNCBmd3MjAHqlH/IdoMVxVmCMsy4tH+4JbcKfCeg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Hcw9v41PHPr5ctI5DLIrY+HSxZM5aTBnfTBZ1VyUw8KrolptZnHSFWe2EWHl+4cEQujXLfwXWB7HrLHZl6hC4rryPpYDSyZntqnSEptPWFS9NAO9VXhRLy7S97O46cM+REIgo48swVJj1mSbg2HuQESpugZCAEJC8OpTLIa85q71JehppFnck7Apg79LVPLyYVCbJI1pDKTnjRuxrlqKKFjF7uUvK1jPtfxmThauZQNKNOUtdBX5p/zBs1yJjZnne9NmT8sb/bWg4bZaiuw+asV1TEIy/oBoDqeBtBuaygvKXrldHjb5M/J4irz2ic5zFOeRI3xqM15meCUP5r05FISroH2O4QH12JcE7Em/J6yWzwIcsd3Aemtt4SuUo1X2RnqRyoSTrSFjNvkMOpC3OerEPHOnxS8cCxQF4o08fNiBL+bcID9Ocw5Ik0s/cG3C
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:59.6523 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f370725a-efcd-49cd-2c65-08df5610b0e1
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008555.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR10MB110162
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

Run make savedefconfig on stm32f769-disco_spl_defconfig.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 configs/stm32f769-disco_spl_defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configs/stm32f769-disco_spl_defconfig b/configs/stm32f769-disco_spl_defconfig
index 11c22798aa1..f7ed027b9bc 100644
--- a/configs/stm32f769-disco_spl_defconfig
+++ b/configs/stm32f769-disco_spl_defconfig
@@ -9,12 +9,12 @@ CONFIG_NR_DRAM_BANKS=1
 CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
 CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x20050000
 CONFIG_ENV_SIZE=0x2000
+CONFIG_SPL_TEXT_BASE=0x8000000
 CONFIG_DEFAULT_DEVICE_TREE="st/stm32f769-disco"
 CONFIG_OF_LIBFDT_OVERLAY=y
 CONFIG_SYS_MONITOR_LEN=524288
 CONFIG_SPL_SERIAL=y
 CONFIG_SPL_DRIVERS_MISC=y
-CONFIG_SPL_TEXT_BASE=0x8000000
 CONFIG_SYS_LOAD_ADDR=0x8009000
 CONFIG_SPL_SIZE_LIMIT=0x9000
 CONFIG_STM32F7=y

-- 
2.43.0

