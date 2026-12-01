Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2AD606A325
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 10:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rz00SqN1;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IHhm5DGr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D118280E1D;
	Tue,  1 Dec 2026 10:52:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zqNzV9m1B6rY; Tue,  1 Dec 2026 10:52:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EAEA880D3E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796122368;
	b=sjo6FmfCjvSkqz96/xo5hZ9/9VT62PnWdJH4vWag4BYQqeLz4MzaGdOymed0Cmk4TsEg
	 ewc0K6H1sHtjY7MzgIkrdrqE1HI+Zf5GxUrv/dYBLh0iIjo2ccJ+1ELeC8rD1+K+rVxDm
	 T9TfUaC3AXt/bVk7hU80dZmYGtpxL8/lbPEbPUCXVoUMjQj75eM5Xbsz0AmPihy2dtcwO
	 7DT6aWOiznX9tuXZywpei5z6bcA3lzv8hDhj3lT5kw8rSRe3anCj2sj/4QN+/osDXLzo0
	 gXkLZaFL9cqsDs9DOxMuXTb+ZIBobrx6UJOBNRMVAYIYaAQXbLBsVW5GNzwBBzVKcmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122368;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=LWOQ1sDYaSoRq2tud7RR5UJdRVVnhFVQtHmHq/3RA/Q=;
	b=WE73tOJSmhF8vq4f21a+VYGVVfSDWUr7UqcZXSvqoR/CoaJ+G5nKmjUhADlM9EUzPdXp
	 W9AgDznQVrMrHGDVLe1pNLtS1pHGNLkB8492ySi2/ImbQLaZYN/x8PsEULijcXJy+baRF
	 XhjIWomLxO/ZeHuZHmAs1T2mcpn5t0Ts7BM4rN17SgyXrO6kBbq8QEBwb5LR+nWlDljR9
	 Em6qAO+tLk91C4lfFFZ7hXt4McDL2Zhi61Z72NB9hYKjGF/izJk5SsOgPLPW6WElOeezh
	 6nzrnPkgOZYUNnr1yeADMO2CJFKlgRwX6cZCrhQpNYOzguKQTVAngXKyoiYmv0y4mkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796122368;
	bh=LWOQ1sDYaSoRq2tud7RR5UJdRVVnhFVQtHmHq/3RA/Q=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rz00SqN165Ad/ZBDY6pGzfYqdIzPdcbwRF18ZPtxGheeDVEgUU9IoggGb6BUjbhB8
	 hP45q/RwILHcyTXVgy4QgltXbHVxLKMoTaiBP3IGRnr2Xpz8Ye4XZCaGWDx+PLz3UD
	 j/tCt+CiMcTPh65iYDs3ZnXK4gK55shuXDcEQNIK8ComCKursG0yqww2A4PuDtgN0U
	 aMwdHU8KKHX9sxTg6mDOCkoCNjvvwGKnoAihgyw1VVdbSOGyyb3riidGbYL8IBNRGF
	 zQoSl1r3SAI8IoZUWytkwMN/IZEhSUTa8tXaDuXKS9WAZ8uPDI+SG5OfnJ20axjdoG
	 kajTq7vTAgJHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EAEA880D3E;
	Tue,  1 Dec 2026 10:52:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DBF1C373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B14B9407C6
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YVew0XeDr89S for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 10:52:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E513407AD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=antonio.borneo@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=IHhm5DGr
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7E513407AD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LWOQ1sDYaSoRq2tud7RR5UJdRVVnhFVQtHmHq/3RA/Q=;
 b=IHhm5DGrk+buZZzuGP5841SXqYsLmHKvPotUKddJpFOo4RTtk08+Sycwrw01y1AMc4YOPjfvW7554tQXUXIJ5+8LyomuFQypSx+IDGpXi2EIzkAFaZcWFElfbI4S/onpvEPgThVTwUS9UrBL1MBj520ziRdFxeN99xZ1RLiq0YUbq2HEFh+t4t6UylTXtQ0pmynDuSUgm1fNBT7vv6BGrlGltVhJH1CSi3bRfw1MksU3F/GvtIQgAh8M+zIJihi5AaBKAOEyTdP27k+KIFe+4+Etr1QFCYwuyZFdSCksYP8JuG2nG0dkSVQaZks3bDjwods82LBAai+1kZicityTYg==
Received: from LO3P123CA0015.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:ba::20)
 by DUZPR10MB306319.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:5da::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.8; Tue, 1 Dec 2026
 10:52:31 +0000
Received: from MAD0EPF000008C2.eurprd05.prod.outlook.com
 (2603:10a6:600:ba:cafe::32) by LO3P123CA0015.outlook.office365.com
 (2603:10a6:600:ba::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 10:52:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C2.mail.protection.outlook.com (10.167.241.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 10:52:31 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 11:53:49 +0100
Received: from localhost (10.48.87.124) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 11:52:30 +0100
From: Antonio Borneo <antonio.borneo@foss.st.com>
To: Patrick Delaunay <patrick.delaunay@foss.st.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: Antonio Borneo <antonio.borneo@foss.st.com>, Thomas Bourgoin
 <thomas.bourgoin@foss.st.com>, <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
Subject: [PATCH v2 2/3] ARM: dts: stm32: set noautostart to iwdg2 in
 stm32mp157a-dk1-u-boot
Date: Tue, 1 Dec 2026 11:52:25 +0100
Message-ID: <20261201105226.1734697-3-antonio.borneo@foss.st.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
References: <20261201105226.1734697-1-antonio.borneo@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C2:EE_|DUZPR10MB306319:EE_
X-MS-Office365-Filtering-Correlation-Id: c0874e7f-2aa7-41ce-753e-08df4f9932d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|56012099006|10067099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: SPZwrsHxGKh5xFJVYo58k/DsRZpBvlJjL/VTyIgzQXE1Yy6Nj88rR52Hvr27gZXQQdkCoZIedcfSeWxEpvcRG7e6SK/5jXjA6EfAzs2gLCaz5mEEdDBuyRhF9wSMKm0e5XHvUrSMD6LkJ3Lnzwwtnfwq/dq/+1CkFiNduaP5dM1/WYTBeEECpKr0Li3j80qCWxOq84u4zpoklFNJBMCv/Uy1qePtJEcTg3CEeudZBDq3rGWJpWZmY9y97Ld+j7HcwKE3wlC3JLsf8VP+yvPXN1/uvugFD85woHV0p44TD8QqqTcr4Fk0IJryY/v0fVLKSXaDgzuOXLq0RGLLvc/zdSSyZjcKkdVv43ps3qFsY7mdPU6wZo0H/HiktjO8m71pAKZ4L3sANAXEd74kICFKuKd4iq7Ch8qJazV49qP8wjzusokbX1imGqzQ7UUfNB5cBzo8FBxuVYrMbYoFrW+IkfhBpdlXMk5bO1GJ5gYFtx4bYppEj6U04QzbPUm0EibQh9UDeFMUdA+ehE0EokLIf+DE+NK41VxPBjtjORHDJx4PQsU2iUtN7TsBFfydYmgqKAH4WKgpJ6mE1VVC2g3JFLcDSDsaqRxAfpLa0aL59CrDI7m0QPbm6tH210LzAHtfdvZeA9CknUxQrt8JX0d0RwJhTIG8E3Sz/MhO/31g6fRgZ4EJnI63NbHifFdFmbpePdJhdfGbAx8giblqJRxc3g==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0b9ZTEFrVuQTz75LAnxpsqr30KqOT9wnlgF4Jn6OqIZMiQV9HJyykIgx7qI0a94pTbLqgMviUhoT+l8YtpuLluoymXYwZLm0jVdbX4rj+v+tjB3b85eNp+7HVJXgsiLZ/oUGRKR0VpUtUWTRHHiIwmvxi2gnzC5BKr+unwIsVRZPmjOUuUEFEJ6IJNkM6DD25kuuoYSZ+XToQKn4ArHVc1W2nyuRW7WQcU/YaCPc7eo9vOns7XDL8BhAKPCsB2Lz3C00q0C9z6UGxsWT2aTmZYXByVmvdezQYefOu5IfdwPow/0jO2yTsbBy4IAcdn3M75MGPsi4pilCU0OePWLI1RVNtxjzwPyasKADHgwCbTnxVnPhgDYqP8sXV3+rLndWN1GKP8cufrGl0RA5nmzJJWxWdzyKoMT6BeDaabG9LyzCWIjXpgLgWYkfaLb8T4Y7
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:52:31.0116 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c0874e7f-2aa7-41ce-753e-08df4f9932d4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C2.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR10MB306319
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

IWDG2 is not used by U-Boot, but its node is enabled in the device
tree inherited from the upstream Linux kernel.

Set noautostart on watchdog IWDG2 to prevent U-Boot from starting
it when
	CONFIG_WATCHDOG_AUTOSTART=y
as in stm32mp15_basic_defconfig.

Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
---
 arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi b/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
index 78ebc3d3ea3..29e11fa7d2e 100644
--- a/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
+++ b/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
@@ -88,6 +88,10 @@
 	};
 };
 
+&iwdg2 {
+	u-boot,noautostart;
+};
+
 &pmic {
 	bootph-all;
 };
-- 
2.34.1

