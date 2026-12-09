Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91122606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nNpv7akn;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=BGtMO8NH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69A0381121;
	Wed,  9 Dec 2026 16:23:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s4QLZJ4RCsQ5; Wed,  9 Dec 2026 16:23:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F75180E25
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833385;
	b=XLTu134pCV+YRsEp8K1ds4ffut5NWgbRE7yBJIjGrpmIjqSO+KZR/uotqencEQJBdjZ2
	 LoldfWRm9mpM2neazkEHA4KQhtojgb7+cwLzmc9VCk22xR8zwnmTQb//+AhsRpq7jYR7O
	 tBphim5busqLfGqBjVGWjN3MJvsEEFm33GumjWuQ9TRfTWvKyrecXvPcWyU+orDrlHrG/
	 br/M0DQKcAgY72n8glH+S42igNAyVUdPyASBXwnQaPZjS6xK4RcAUionVBl+jNn2AtEjV
	 iaLFtIYXGQ8Kv32q+s2ooY/C96NkLfewX6XfxLoeuy6QqVnOn0Z1RS1+slWTR7iGMTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833385;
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
	bh=aOaC9B3PvGD+/90Ih8fbBxX7i3ZR/41VUO5D+BpHYUM=;
	b=I28Cv0NMO3a/VzXlAyB3w+YoZ/LEgehHZEmlMTImpHW8+oajo7sxwQEtOXcR3qcGryx9
	 cX2dYZ1CG25/4rrXpLf4Ap0f+IZctqk+J1SBdnFzrectarJg1V6DWRFwOdFoh0iEoKW37
	 qOe/Q5NQ6e9r3qasE8LAmv4gYfSxw/ezo2x6BFolsFf7THJvDv/p2ae39m6qQ8BOLnwVb
	 YT0HN5EES/R3TpjhG+OyMKnezmhem2JqvY+8Skzv+70uflV8Cc0G1uZiaeOMjGWfuPogc
	 KvCJeyPMAWaQ5cfJ0wqwa3bdpkXr2H/5REHA1Q2BlY+epqJgiZzTw6rqRqE8I233oLQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833385;
	bh=aOaC9B3PvGD+/90Ih8fbBxX7i3ZR/41VUO5D+BpHYUM=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nNpv7akn8BgYQUCvQxxfEKTmhDoJljSJ6eV3hskBvQJ6UBxZivEefn2JHN5eJPSPw
	 9AWbVvzvJHgSyEFsXYrewH//K8yB/R/wgZSiqAmsR/x4rxfL2FytSYpOZgZbWbufNz
	 0rsjPwCJWutNKyYdlRmm6xSDJ6e+j/xjoYgx+HNvX++R6UN9inC8m80o/TroE0bFMu
	 A4fzwfCwFfzVC0sBRqPV+wUQ9rTyBo+SBvq64ssVIytvaS5C4EFXiUmmmzhoUhwZ83
	 kSgGUBh9tL7lz4TP6EhSuglwTo4wlNhJkAlKWDdMlLhs6jtP88aO8MTD0oNenZEqax
	 qPHDcefgchpCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F75180E25;
	Wed,  9 Dec 2026 16:23:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B8A1B4DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AAA3360A8F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9W7SsvHIG4wH for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E882D60A50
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
 header.s=selector2 header.b=BGtMO8NH
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E882D60A50
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aOaC9B3PvGD+/90Ih8fbBxX7i3ZR/41VUO5D+BpHYUM=;
 b=BGtMO8NH4VzySoR6AkQ4jYgMhCtbCNtVxbiWxgCsrNm0mDVBU9fO496fwL658rt+EklCaodYGvkULTTbSg4kCaeYAxWZHasAN33A49+8bRb2WFEE7Jy7iV4IcLvrNbqsVuB5S6IL5L51nGqXkvve20qJwR4+jZ80mBSZLjoAQ0faOGSgbpC18doeS0RtmJO1GKf2VMBbRWAYHmec5EZ+o8mBtsDfn+NsLKir3VbLDfpIDo2+WNfnn+kbk85zq94QGWk+4ttrzDV5cZedxOUC/Xhx7S66QxQt3Xs4Rvj4vuFTcDLXQC75F6H98i5aTn/mQhFhjXrufX2cvcZD+nwzmQ==
Received: from PA1P189CA0006.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:4d2::37)
 by AS4PR10MB5696.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4f3::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:22:54 +0000
Received: from MI3PEPF00008557.eurprd05.prod.outlook.com
 (2603:10a6:102:4d2:cafe::35) by PA1P189CA0006.outlook.office365.com
 (2603:10a6:102:4d2::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:22:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008557.mail.protection.outlook.com (10.167.240.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:54 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:04 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:53 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:49 +0100
Subject: [PATCH 02/10] configs: stm32: enable SYSCON for stm32f769-disco
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-2-f0c23b9902ec@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008557:EE_|AS4PR10MB5696:EE_
X-MS-Office365-Filtering-Correlation-Id: 0866cbb1-4d7f-4c61-68c3-08df5610ad9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|261102123227099003|261021121427099003|261026121527099003|11063799006|56012099006|10067099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 6/Lf/VOtWOH3QWnB5LBl/PuRmQVEA9E57g0oeI93TzWbH9WdvXG1y+b/ILsZbHTpwALlTUgVufBNOrNIzjjq4774DfbuoKdgmLEvrMWZrjahldWGu6fAnJPwwInHiiMxUEIyy+sErrPToGsb0wprw4bLoAffDxt+sCQiTf3GVz0nFR1nnACtkObxc0qE3rCmcy5ZXkP1xXGtxDUv+g0tWUo9GtsUKClvr/wURTU6uLVCwsZUtEsjceebD+PKgNDDufJPM8URaHHSa3o96fuGDSA8GxNNhaUT7oYmyXMC8stWgmbp/pEAI1IaJE8CE82Ss9zs2/gwQjKZrsOkmhz3D8brrzljpjV6SYGW58I7NiF5XBLvV7b3HTAwIZm0AZ2c+4oy7/j+tYVD8B3toPN7T7JvE90ZVWZOGJc40xNDihWLuWjtLfL+M2KopDUHmUCTAhKc8Ga/P+uj6OvUQ3DRWX25I849zYxMRfIr+HYZQJtirMdimKBkXy6XLOhWtgGvsFuh5dfrPgCkI0aTbPG41F6EboNd9HY/LrU9b7hOKbmTc6G3RoTy2X05dUpiAK4+UiCdND9iLoLwjoSJ8asJiTh++KTIICXjtZz9jfGHqsAX0FGkCo6/FehYmgKhKHMqTk/olxK9+R3NVTQbUfqeo+2p/VJ5K2ltJYu4o+2h3R90/aHrVp0V0e6L3S+KYUEiOnDM2a1de2olVUND4TTYRQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(261102123227099003)(261021121427099003)(261026121527099003)(11063799006)(56012099006)(10067099003)(261009223027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wgDhXwT93m/9+gKR3a1Y/e+qunlS5gGXoKM3CxKLgi1bJcDVTzN2lS2ccyXKq7W/vOolp0yPcjCTwSaN3Vp8pcJ8GkLTGYOkfo72UwhkjU8/zFrkZ61OlkGGSykVHa/HBSwEwOV3f+6LBddHb5e/s12YZkYqhY/IN6BLHWQlIYhWTKfYD7Pi4m1YAPCHVWmMCEdQGnnSwx2OEukExIlfZ0EN7aXgEEcImLmOsvtwKjiIYF+5oIt4yLj4H2o2+9pCNd8tcUll3FzD+Ys69DQv06SYbEE+O8otDwEvA8x0ADzOf5FJyAd1YM81sxjlKdAf1zjaQL2yQAxxRlwnC3KdSm+6ntkGBGSh9KXWOdAQN/tcgJZFNObc5rUPQZJtT8cwo7/Ai4iuDEz873xoaYqgVOZGF2XNfkI0LdK/6YzacWeebiFkp4YVlLW42fPCnmBM
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:54.1768 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0866cbb1-4d7f-4c61-68c3-08df5610ad9c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008557.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5696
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

Enable SYSCON flag to prepare the ground before pixel clock source
selection update in stm32_ltdc.c.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 configs/stm32f769-disco_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stm32f769-disco_defconfig b/configs/stm32f769-disco_defconfig
index 3dbbcf5320a..9ebed9e8a64 100644
--- a/configs/stm32f769-disco_defconfig
+++ b/configs/stm32f769-disco_defconfig
@@ -38,6 +38,7 @@ CONFIG_OF_CONTROL=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_NETCONSOLE=y
 CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_SYSCON=y
 CONFIG_LED=y
 CONFIG_LED_BOOT=y
 CONFIG_LED_GPIO=y

-- 
2.43.0

