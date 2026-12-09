Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF70606A335
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q1eR0J2k;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UxeNJZOt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04B6E81154;
	Wed,  9 Dec 2026 16:23:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id juFEmCTzVP5Y; Wed,  9 Dec 2026 16:23:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7D70681131
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833388;
	b=smrpCS9EeRflCw78A54tb9bJd19azAgfODqcT/4UvAdjSfSt2BUphIcAizYkZAzThkvH
	 RSGAC00LXhbOScwWajAGsqC0OW08ZGdVYQIrg5kIUmGxcv+OZceI1O+hDw6UgILEsLuoc
	 XyHwRJm8Nt+PYGSgGvOGZfxbI+IKjgWoRP3vhASRq+sf/0X5dwQWY2qKaXUwTGPcsAGT9
	 XYJeHpcsqqZZ0vmdrdar8Lyvw35m9MlDuI7AFGm/aOgLuhryETgSYaPh7ZDgHc1X3KRQB
	 JPCGV+0EvU52k7IMLYPuD/PSc4U0kj/Vc9DQEITe2QUBiz+2nTwHw6r5I9mxVpck3eA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833388;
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
	bh=jUy3i4yfT8FGzBiBjODvLv2HNICoXCUSxHPg1j942PE=;
	b=GCTQyzuHz6kiVzC7q4/jxJfpqmCIr6syIGgbOEkP64SkIxx2iWcTSdCaUFvRqrNbpaD7
	 RK1plkRMvJmti+BaTVAV0KHsQHSFheF1Mdygs8ZRi6qyhzsB/i8CaH2FwkMlrelLK4vFk
	 aXoSXgYKvalrUUyFeF5OWIK84YiscuN49Nic0CCzTrU/0Pj94aazkNpzwv5k9KpROtVe0
	 dFegwoy6jp1OeuikwAscnhyhdDH75PrKEx1/uyqZHa+ja1eU+/Is/Bh4jhMfVcVY4dPAq
	 9vtY7Ki+tfpGZhiGk4hPjrKDhLAeBT81wYHEXBVhM4yJ61/wLAbkHtyj48ayc+PhXMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833387;
	bh=jUy3i4yfT8FGzBiBjODvLv2HNICoXCUSxHPg1j942PE=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q1eR0J2kyD6qJ3mr70dLO7YzJbDimH/Z8U+w0BN2DRQpdLhG5uiI4H/LPWYp7hmEc
	 0PDjjMFMdEFX5MbD7Z+80U9cr+0hbBbezseJdB27U6/FgaKYDBYFbKOBb2z/u5fS3x
	 RM6ICM/oAlbeFQLV71gLE8v2AHBAsL3bQTIK0tCUsY51yE84XcgfVrGhjR8NeeqBnj
	 0p/Icd8z17widjiwJG6Ihd+5nmZXxBJ91Tb70f5T4nqS43x738EHcnN/oL8hlweK9y
	 na1IveDhxNnQX5grwtf5W7DtT/HxjWSmpWEWeTTxdMlLdyTvlTvsJNJxdWo0+udRXh
	 QIALG+M7l/6mg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D70681131;
	Wed,  9 Dec 2026 16:23:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E826C4DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CDAC560A50
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CoLKILXPpiQ9 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A0A5E60685
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=UxeNJZOt
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A0A5E60685
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jUy3i4yfT8FGzBiBjODvLv2HNICoXCUSxHPg1j942PE=;
 b=UxeNJZOtb2dmTVcTzcn6Ttyp4LiT4RT7H8T3L0997g4V9So6wgFQHMFbs1jG0ss3r7SoNSbL+8htldifjQkSD+xM0zBsZiajXFNUD+o8kEAguzM5dGRuuhlvQwGTnCSS6tsyi+NxgSI12KoxYb4a/d+sUEL1RdDZUJEUvhhWeJxCEFdtlhRDqtnODqydnJCxOT9OBfRLUqdVOHbYlnL4oiT9+mI4yLabkFCDy2vcVUIotKviYHroPJ8l0sKvAgy6oWeJNJhcBSmURH0jaJl15vheDBlM7OuaIVf+cYSGv+pRco0k5nf0yv0oF3EiRjengZKsU0rh62YnP93ZzllBfg==
Received: from PA1P190CA0013.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4d1::20)
 by PRAPR10MB5345.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:297::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Wed, 9 Dec 2026
 16:22:55 +0000
Received: from MI3PEPF00008550.eurprd05.prod.outlook.com
 (2603:10a6:102:4d1:cafe::4c) by PA1P190CA0013.outlook.office365.com
 (2603:10a6:102:4d1::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:22:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008550.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:55 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:05 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:54 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:51 +0100
Subject: [PATCH 04/10] configs: stm32: enable SYSCON for stm32f746-disco
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-4-f0c23b9902ec@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008550:EE_|PRAPR10MB5345:EE_
X-MS-Office365-Filtering-Correlation-Id: c71e0cce-61a9-44fe-612f-08df5610ae75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: /VWD4vfJPy4lRFSd8dhzKKq53+rZx0DbvX4fGnCGky6wQpyrQecxXpgq+XlLaJ9MyuZR6IEPniOEHnw6noxJQ8ysi1SB86eOPZ0TM/GJQ1YanGfRbudt9hmV6VfDbnSurFSurziSUGBD1j4B5NjxXcBUKVTxmYfDRHe34u9whQnXYfmcRfsywvijUUbn0BkssBHBWO5p18AFOnUbHRMN0AJi6fi50akwMf7HKqT5Bu/FkoDKSUASLSBRno2KFj/AY3tfIuAeZAbZD9WvQUI2SLHViKWc4Smng9gSO1SBRAVq0MwQ8HTa98DMb2XJy7YozHNElTgESlh/LgpbZqTZTchjS56D5k1UgKtPoGTOXcUPZxnYRo28cj4NCGuqDUOtza40VMM/ppETBFPHORIDok8Z66n4HgD0r1EH+XNgLJ6DnhmLh2KhPa1fEYaX8pxP7LHKhIROLoAMwTYbHEop3RtDt/8+ULm1xjtfPoaPfantnKR1RqXE5TcFtsq4t6+QCABho0bWM3g1bE8VYMvcVEwIZNQEEqXJF6aEGzTXkZBJa/jXQu/hqt/FBCSS97GW3+KWJr+uipTp9NGZk/sxJaBvHEP83V8FuyfmUU/sL3BRi/Zkz/LFPkmxoP1Nc3De6GiyfJ7oFUInbiLlAypbcKGJa1+MAlkVZH4+wlX3C+QQbppHySp9QT9XW8tMZWMTYtsU2cAyMmzatO2JRXfqTQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4thuggj7EGGI8e+nbzD8TZPm1bqmFvm/K7XAqW38rHHKbUKfC3S7JccImK9St7McwGXEIIdhKcoL35lOO3xpXhsXwsw5hHNQIx8OF0OrR9Q2218F5rl5lGMrWuWTdG/x1p8SK+0v+0juJEGHCbCMzaUn7Ul5spjXCbaEXx5TqftV/WWGmGxdvv0aqapOa+touAYkgYz1D5CFy6KBkGCF9LkvdznRZOpBsciB3JVC/WlvIkKPUvvicrLs8tjV9EtqhIyXFmLTDMT3xNjPrDjgKdoC42BVouJvOA1Zd7F9X17ziIlVeXWZ/XZVtJ+PxcszHIjVfo5pZePRcg+wdvKi1gHsVC3vqLnkYp5KkvpHV4r1sMTGnqy+LB20/SMwKds/JryRP3Sv7LntE5z1yxOUeKBRP7ZueVb5R/+4/lhMuvOd6jNe/r6EaPaMBTiJLAVz
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:55.5874 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c71e0cce-61a9-44fe-612f-08df5610ae75
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008550.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PRAPR10MB5345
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
 configs/stm32f746-disco_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stm32f746-disco_defconfig b/configs/stm32f746-disco_defconfig
index 5501226a3ea..59b3d299484 100644
--- a/configs/stm32f746-disco_defconfig
+++ b/configs/stm32f746-disco_defconfig
@@ -37,6 +37,7 @@ CONFIG_OF_CONTROL=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_NETCONSOLE=y
 CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_SYSCON=y
 CONFIG_LED=y
 CONFIG_LED_BOOT=y
 CONFIG_LED_GPIO=y

-- 
2.43.0

