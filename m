Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E743606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PIHB2B1q;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QwMF5T3Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 408CC40754;
	Tue,  1 Dec 2026 13:58:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nzcj_Xde4o0g; Tue,  1 Dec 2026 13:58:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65DD14074A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796133480;
	b=tUdKClNuA0Y2XufYa4H6Jlho8zQk224YpcONnEgABQJljhJx1oe2lU2HBnGpdIDslP16
	 oYSsjKODl++ABI48EWaQTf0F82cJ/lWz/92gaIMRbys5FRKcR2wNFA01irYNFew16Yeca
	 Juzyb5vChsn9DikRqMd3rbgtya5IH8ezjkHbg6AdwPm+n1jPRJ2m0wP8pXz7O7Rhy5S5P
	 wTXIvt8I6CWy2oWW3YnxVY4gD8e4maCozKLmBa5AtR8dNlakz3BWgzk7R9zoj8bODu2Fk
	 IYCvPukzZnOM/vEUaFHOJ8iJWXFVyu0IiR1EE5+vJRGI+GTgjQkCt5TIz/WgV3IKwMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796133480;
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
	bh=1NSwWs9sfIcwfL+aeVLDKt0wWJfIpmv2lKgjTE0JCsE=;
	b=J7sQKCRA2nbI/aAuxc33KeAApvHQJoDQY3uO0JgdwCx/lXeysMWa2+3cWNL9hycNv0Dy
	 DQPCwdNS/naL1cCwPX9ejoM3J5Qn3XDxmdFt9FruZSMCLDKLiYxd/5bA6dk3xIyI0UAcP
	 1Fd+dlBNMoYMfesfa+9SFtlSNbnbuogkPWW1Wd/KzUIFsdKgI3iPBIShsoMIKQw83wicA
	 WI8SVi0e+ChbHjV7xFQCYR3/8wBQ8kQ/9jn9G2SrmFXBchRT6ACqBDgZEfiI1brZQsti8
	 l6P32y9Wlqr+eLRLwiM0+JPSIcY3eY+tQPYH4gUBFt6ws/wK+hEDW92uhXpsxev9snQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QwMF5T3Z;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796133480;
	bh=1NSwWs9sfIcwfL+aeVLDKt0wWJfIpmv2lKgjTE0JCsE=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PIHB2B1qpPMCV1X21o/xi3FVpIaLwTiYEdnIoRu0ve6XpiZ18R9EU2GHoLqVY13HO
	 NnsVuRCA/rhDIfDt1O/Vy/gv52gFTGF2+NHFnE0cD4hrKTI5PnqK0hl69ewk5/J9iG
	 8xzDbciKdxWBlkAiM14+02bZOgAth+gs+Yx+D3DtC1zx3xzqqga0jcpYQBH8dyjmJe
	 t6DuxRVcxLT1hj8T8zkeIdmteA7RTr4uUdQQujCVWm9lolzYobeU5uZvx0M2ryydT5
	 jjfJKgQWEYCq9KUwlefhXsWrMem4IwfROEnPhC5bGZOWf6dI12HGHkdGjRGBxFbIhY
	 F6oM8qbwxA4yw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 65DD14074A;
	Tue,  1 Dec 2026 13:58:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5017B2BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3F7BB40746
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vaF1_UBcnMK7 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 13:57:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 33663406FA
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=QwMF5T3Z
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 33663406FA
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1NSwWs9sfIcwfL+aeVLDKt0wWJfIpmv2lKgjTE0JCsE=;
 b=QwMF5T3ZY2URX0Gb4hGwfFL/IKjAEKjsaJY7G+LNS450LUR01RkxEO9flwJ8r++vJFvKjDr8F54AK1A/qOSTN0TidLzutVRJY5O/H6xCNf5W+xF2wjz/bsw+bWVeIl/ESclZn4BZ5G6Tur/Ng90nybmZ41v7MMllmBDHXS+IR9o/kQhRvsoxC73O+f90qHiOw7kNmhNXbMOmQY1gc0YakAjTRIoJ6st2pislYqMcMU03QyrARyXMhyJie6ep5id+0tU2H9pNDcxblcC9QlsclTfv69rdmX5S9YYPtajDhbBrmUSWlZsoeXQ3DBOP3FHgk/v+S/sawlrbtMbLN+RQ2g==
Received: from PR1P264CA0128.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2ce::14)
 by FRZPR10MB9889.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:d10:1ca::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:57:53 +0000
Received: from MI3PEPF0000849A.eurprd03.prod.outlook.com
 (2603:10a6:102:2ce:cafe::7d) by PR1P264CA0128.outlook.office365.com
 (2603:10a6:102:2ce::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 13:57:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000849A.mail.protection.outlook.com (10.167.240.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 13:57:51 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:58:53 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:57:34 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 14:57:33 +0100
Subject: [PATCH 4/4] configs: stm32mp25: enable RTC related flags
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_rtc_update-v1-4-c1c5c9f0a646@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF0000849A:EE_|FRZPR10MB9889:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b7ecfd5-cd59-46e0-4753-08df4fb316fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: fX+/JEdj6Mv+45T423zC32pn5BxtLDdVI/pn0FM+jrSEz+kEaqTYpWh/mfnfwjbsgjyLspcw5bXXgS7T+UlNKypFU3qga6mLzVwIWnHkzlRnoZARMh0PIRAYJ71BrBDOrTaBrg/JOtGQPsWcQ3O/ruDAYuR9YZjz03wmt/uzByNFVograOx2xS8yp45XYFhKz3GFSP/eaFMVmldtYyiRaXsl+EM+o5QLLg+RpcqbxwbaF2qs63fJo/1//MstisYrQQMmQ/r91IQSLQnELWZ93JdAu26PfY4L0OUrbVscJ+3FP1aJZJWONUSlxJb4dgpuX6Um8b54j14l8TwsNH8MhMPmZnybWBJRi+b/Y/jklJNUF5fdgtDJyQu9b1Yb5QLlPPdoi6HnM17b3JClaYlj1ocOKMQLuNusZQ4zPCiWft3ekAebY3utDcdMF7FpsEtx9pP9XCex0JDxSzrn2BRlmwPhx4WGhxd4Rqz+/v0TBolSecWTrxvRmt+mc9N4v4/xmShid1ybmQ4cQiGS5vcweNudEHYXysuQacv/cW72oNFSe3mMOLcarGAZVNSTlln98xn9LpUwwni+u16tn1APAw0/+l0nJ6fYjhd4PvgxHFvELUP9bv9uqJvC/j2AEUUgqx4QakJRR8GgjyCmZWDEXdn5ev/grHf+Ia/OZ2XvdlwGYRozgjcnNZTSGgTZP0I/xgEWB7W7DewXOgHTOILBGg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ufg1wN0PBWZZaQnrQaYfJ9Hj7qxRa6JCDe693vbryfggaPYGbMPK0NmyG0rD6TWyyIDdnheCTiFX2ZxKL/nVYgm/G0LLngHCa3X2gPO8K1S//XVKqHiU7utVdPiFvGsh7iFTUPmMdgEwwfNvs5rD7jclFg6QdWwkw/heJ+SCdpAcF6HGkxgNineplxBsGdw7of8W3DoGL3WdUoUEICABbMfmrBAFNhxxznF5/kLB2CUjx98Ay9vfm1OZJfu28FkeU6lF9IZJSZmB8QFYQZbfrVugImfIGiEmUeJkdbUzUYUj04Cb+ga9L7S4SAYU+ls5DqgpARS8HqCvlgozoQW+7OVgKgCnPk+XjKS1I6qPpfv7EKxgqQlDkMlQAFuCl3un/3K85g9fIihEr7zQn2YWbhT3qzDKNnm1jHlqvVW1YYHJpsqfKpUe/jaC5MeC0nBO
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:57:51.2855 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b7ecfd5-cd59-46e0-4753-08df4fb316fd
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000849A.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRZPR10MB9889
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

Enable CONFIG_RTC_STM32 and CONFIG_DM_RTC flags in stm2mp25_defconfig

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 configs/stm32mp25_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/configs/stm32mp25_defconfig b/configs/stm32mp25_defconfig
index e55ca2e3f0f..103d74f5794 100644
--- a/configs/stm32mp25_defconfig
+++ b/configs/stm32mp25_defconfig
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

