Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67A9606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TvtMSI1k;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=kMYQODvE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C154660869;
	Tue,  1 Dec 2026 13:58:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ytwu1RGZac4E; Tue,  1 Dec 2026 13:58:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 18C7A60872
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796133483;
	b=idBaGpsAfKdP92aOZXBEaHZfA42r+sOmM65XMT7h6H9wnNY8BlW2JuPTpFlT4xEwXvFU
	 Y+UrL2wvPKmkn/4U5WkXLg8AgROyv49nL0OAwc3vgVd338lUHHgcCBUtvQlzMN2qxA9ni
	 hJCqoY+KiiV3jPPpuOlVzHwGowmeOYKEdfHs8NRQXotlIRcdvq6C1+kTiY5No82bvc8Sx
	 1uGOK0g105HaVtiaVvWpXLyoDy0hx8mIRRBYeL0TIxFg8p7Ktm83etYmd8Pn6VtVpOIzL
	 SNWiWdyMkIK5Ca2zAxkEw0CDnl1hfiTOaPMZnilmMocJtsSWaminesz+ToudsZ34ecg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796133483;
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
	bh=jlcYxH5QOfHiXs7oKaVMOgULZvf5jcH9cyEaL5dTccM=;
	b=hcISDG3QuVbal34rMivEuVnhAnwiz1Kh5Ylm5PqFCACiybAleIol9TZRYEPPSu7W0RyW
	 AHC56/0Xds8iwDOGzfzdpV8Tthkl/SQYG49z91fKhYwevVZ4lGjtPpdIFYx58eS5FvvHk
	 RwQ76SnrB0uDRJcB1nR5qoXqq73z5rs8frn47Y95WKezdDZ4CpeBdmDwpT10ARdrVIbfi
	 avAIOC7kkKki73ILaIu1LN7zDReCX9rR9ftbI2XV/GLeus1TIjc0SpMiX2HjsU92fbE0p
	 jx+FiXLzIyFeQ6CAr62JQqfK5pn2jGVDnbSitqfPxtIrqs09Rga2sRma9zjne6gdQyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=kMYQODvE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796133483;
	bh=jlcYxH5QOfHiXs7oKaVMOgULZvf5jcH9cyEaL5dTccM=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TvtMSI1kgzVWprlSy4xzwnlQcY/ZjoQRgidCoeDhUiWMlpfFLhFasrotI1aLDtHQZ
	 FIEFQ4qzgYDACRMUFGpFaVbnh9TK752UQQXDysfUDlYNyx+6bisXCYDcMbwC1cUe2N
	 y9kbvNt0U0Hfci3b3zHKcZGRE64gXONzr0y4CKpA8M9sXv98x0xF42Tg0zTC7rRlvY
	 fShZqTmfzHYt9CtcgP4kzPy5VD64W6c+ERjkf2ufcLV3xU7/W0RYRMzbPatUA8mVuB
	 XPKHwYTaz3RQ6ClVYMDnxnyty6fWaS8mrp4i/QXOhJ+e3gPjeeN76R3hWlExRlnTOz
	 ObUCaAfk93CZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 18C7A60872;
	Tue,  1 Dec 2026 13:58:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 08857325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:58:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E0C9E608FF
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:58:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d2omdA4Q0GCD for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 13:58:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1594D608FC
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=kMYQODvE
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1594D608FC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jlcYxH5QOfHiXs7oKaVMOgULZvf5jcH9cyEaL5dTccM=;
 b=kMYQODvEp3YK+F0uiLQdFgLIgLHzdpVOcjs7qhfBAjtIAz7llEMWjYxTCAn5qsOCbFngHXn3HBRtOrMtbx0uyJCpznPmZ9+CIndRyW0s4T7uFXyzuGeFG6c6xw9GgviKqpnDPfuCxu99xzTKd0JgX3IW8517PUzmSff3quTNzrur12ixvuZZ9+iIYXae49rgR6nquANvk5tlZwbLGWLo1afil0LBfRze7qnOZLzYVsxptEy3RQfHdB5SVtGpGaNY2jcneiU+JqdGZe7J9XSUEZ6xeYqf6Vqc4nB+LI0o/UtWv+GTdpeMeCXsCaXi8acq/mTxD+ltRPVv4b3LHRsw7w==
Received: from PR1P264CA0127.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2ce::13)
 by AS2PR10MB7069.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:597::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:57:50 +0000
Received: from MI3PEPF0000849A.eurprd03.prod.outlook.com
 (2603:10a6:102:2ce:cafe::c) by PR1P264CA0127.outlook.office365.com
 (2603:10a6:102:2ce::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 13:57:50 +0000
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
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 13:57:46 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:58:52 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 14:57:32 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 14:57:31 +0100
Subject: [PATCH 2/4] configs: stm32mp21: enable RTC related flags
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_rtc_update-v1-2-c1c5c9f0a646@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF0000849A:EE_|AS2PR10MB7069:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ed0abab-4c4b-477c-e8b4-08df4fb3145d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|56012099006|10067099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: FSP7lUHPxhr76yS/BPf9my9lyYnyJz39HrQRm9iropHF558vbNfXg/A6RGDDjsvJg9zcVWwv6lkjei+M1lejC/SzEZ6mDJkRsn0Kgf4pm8tyU34uKE6f+h8xbVXWydgYH10K1AaU0N/nBfMs7Rtn+nMVYERrCT74XRvB6HLv/aePduCWItAzcNofDZFYaUztPYedxKHjShSZEmUUIe6cF9KYW/0LCxZdyBcq6y4QZYxvvh8R9nvJ531EpBJqNrh3wk366Tqg02xw4UxDRbO5TXUQhlNRqVRZUvsiRNzfZThGr/9/grH7n4QQPZqMwuFL7m4e1cL0s7Q0EF5QAe334rmSw96i7Dwtr/PJaGOq8ZKYpyzoXQCXZwnCPEqI7rV8hun7GqtUgBOxfsYhar849Eqzj0wPHbLVk2bOaOKCklQ35wVmdfXm6QvGN6tz1gYwT0mPJSdHpFXrHJ6tDa/n3Y4KkAjBHLoro6WZ5OebQlvDXbZCFyoTN8BX6s0j/e1uSUuWN1MRNrmqtQZYF/wvurkmEZKvRgm/qGVvJWD+cHy5BmOwqC5PK0GM8t5T9klc/RR2i7cL5OrkS4N6NQ6m3psfk8APJl8aigcodQVjIS+G6Y5ZpP9MpmmJb9Ema7HzYiua4WMFf9ECHrkKBN7gbc+FkoQCCAMZiTMZeBvdvIbTmbS21tunOh8c9NiAtVGg3ElsCNt8bnkMx2KIJqZhlg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6ScQg7n/lm0rw7+6AUD1yFRz6gBSgIQK+GRz2aJIMUee2d1LsFbaR/GwHtAntLQjsGDrJFMdtPzLaEU1U3Qy148yBoFG5rHfExHpBPCkiCFHyq8iE6edLmmwH9k0KAlV+WtkxjeaqQ1DOyEJ7lh2DaKuX3fke3kJrVSwN/E1jgPu4FWAKkF1iiijXpiVa9D5lDbCz0qUtSENnl4hoQGL6j3lzlsHUSOQm4eAWoVs1Yk/olNMYVBmonZnBPMif8NqVET31BerLNHq/dBiIoLQbo2DXKtq4HyAvedR1O1uL75RKy6581EK1umIDXylwGApzr2sc+0W3TLftD5bFVi3uyczVS3R35Z5PDwMUqAlgmynxAA6UUwSSqytkqTBU5gU8j42qmKm6rglkdoX8cTlcZDZ5ORFQfK7XZKEwGcZy0HyHSabpseHTB80uqtZNRjs
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:57:46.8972 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ed0abab-4c4b-477c-e8b4-08df4fb3145d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000849A.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7069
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

Enable CONFIG_RTC_STM32 and CONFIG_DM_RTC flags in stm2mp21_defconfig

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 configs/stm32mp21_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/configs/stm32mp21_defconfig b/configs/stm32mp21_defconfig
index 22077e1291b..a93e2c1bb74 100644
--- a/configs/stm32mp21_defconfig
+++ b/configs/stm32mp21_defconfig
@@ -32,6 +32,7 @@ CONFIG_CMD_GPIO=y
 # CONFIG_CMD_LOADB is not set
 CONFIG_CMD_MMC=y
 CONFIG_CMD_CACHE=y
+# CONFIG_CMD_DATE is not set
 CONFIG_CMD_TIME=y
 CONFIG_CMD_RNG=y
 CONFIG_CMD_TIMER=y
@@ -68,6 +69,8 @@ CONFIG_DM_REGULATOR_GPIO=y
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

