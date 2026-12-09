Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A31606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VsoTJ7uN;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=B1Nu1FXN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A16081235;
	Wed,  9 Dec 2026 16:23:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uC8aDaVDoo68; Wed,  9 Dec 2026 16:23:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8158A81220
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833401;
	b=Ihk3XwwRGOa87Nfa/nRjx4pZiO/JNhe12tH8j817fJUKwZbfBlxEHvXOGW81VA8Ia9sA
	 lZAm/5YlDEWahdZQk2iG6kZRj7I7o4jjNzUYo8eWKtUNnvgjnBdHTd1y6camO0vxffVqQ
	 kZJrTSxNX1++hBslhBceoNb43lbleGIkuWUMATTQazQEGFZ73VZAqWktmb67jLmdwGxOp
	 jnq/2CoqwFLSH58E/rvUPtN/W88LEQLWAc9FmjeoyF4Zyf8+YhTGDY7Xi5pF8nI1nVOnv
	 osrWkThPENTK1oDLHNyi8eCs6A7UsTNxs/bly23d6o9d3R/15cRtaYVL697Jy+1cqRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833401;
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
	bh=TYz8Cr0ERS4fzhPjzMQxR8g05PVSlcx/nl3sBYY7mI8=;
	b=Qt4g2O7m26IHoARK+9XfcnTpidBbm+le6XU+nX8Dn62l9Ia8gBo95VYyfbJtmTnIJVhA
	 0ilXJvy2FtYF6vM2VfPOXTMDS5cdXRZZeE5rWLfvIIGS8tu5U175ZD17RgqGrWssq5FGh
	 pbkhtYNbdMnPDLGtjnLs2AaC0oLWL39UCRvf/XdlNkHS+jvz8VDhLUbMIwaX+3BU8juwq
	 kiOXMXgy1o2z6nZ5qLi7ZtUY/qb45ZNNCbaAOIMzhOIIbA7kihSH1XuFIL8TaUCGOv24r
	 +qoPKwynIBeTffWxhrQYsfNsZRjRdXKeHN8OH9wH9fhgj4+lbyrwpGRNEs2C3fGaPZQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833401;
	bh=TYz8Cr0ERS4fzhPjzMQxR8g05PVSlcx/nl3sBYY7mI8=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VsoTJ7uNN8xrrV+4I3ADxvI/iNT6bdiga7sWF8dJn+N+ErHnlBOVHoJpER8CvZqUS
	 F161xfuAZ/B7DXf46JwQWWoVdhFNdqtX/t8L7JIjpdFH7lxQ0z12vzZHGuwzcI0R8j
	 doZ2A+WVgZ9LJCQwQfozeXPTv7Yld5OSHZ8vVnvOiU3GXlCTz0v98+Vl0hfXJNc5mC
	 Plpyd9KrICW0iIozDP0Pt30x9oyaxLqYbKyFMkvPZzwuTRqmuG3hh1ggojCMb8zR6i
	 2/24y3beFL3WapixFPH1j3ukBp5D/iq8gu/nZDZhtvk4C2l2DZP4bhz8id2IRTvwqC
	 3zdX2Rku3utUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8158A81220;
	Wed,  9 Dec 2026 16:23:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 086582FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E2BEA40147
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GXN9WXynoLQz for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 25A6F4011D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=B1Nu1FXN
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 25A6F4011D
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TYz8Cr0ERS4fzhPjzMQxR8g05PVSlcx/nl3sBYY7mI8=;
 b=B1Nu1FXNGmm67Cv3UtANtNGKcjCfbiMpssU87pFMboSl5hg/q5SCfGGIsYYBUy8BVq0fkmoVX12DKD5xWCrjjgLms80A5xCiVwv5by0eJBYEiVzFnHXCysVFH9QjcgIp3x8WrZfJbi8F/CtSTTo/uft/BpEPTPrScR5gN/EG4Oh+ocB3dXU6Q8eBtLQ0VgJu9z6w31GZJGKsy0iBKSgYLsSthwDG2t+882sNMlvzozYYC47c6Otq9gs/cC4oi0e/rv3iyB749rOmX8RIgaQpeUyzxY5PtQOsR4J6C2PUABYClfRJqmsqmYqKoc069Zeh9hwvGkSRFVc2NyL16eO3vQ==
Received: from AS4P189CA0013.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5d7::16)
 by PAWPR10MB8162.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:390::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 16:23:04 +0000
Received: from AM2PEPF00070CF4.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d7:cafe::22) by AS4P189CA0013.outlook.office365.com
 (2603:10a6:20b:5d7::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:23:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM2PEPF00070CF4.mail.protection.outlook.com (10.167.242.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:23:01 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:20 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:56 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:54 +0100
Subject: [PATCH 07/10] configs: stm32: enable SYSCON for stm32746g-eval_spl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-7-f0c23b9902ec@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF4:EE_|PAWPR10MB8162:EE_
X-MS-Office365-Filtering-Correlation-Id: 45a4c5ea-8af5-4169-bb44-08df5610b22b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021121427099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: wKDWeP4lcdaqbUD+5q61Y60JWcEnunyc3SBF8DHbfGqrXpmfK5XzI303t45ewTghablQ9THdbDDg+wp151MY2im4V8OwXaGwlTMwEoJS28+a3eclsr/tDEdcHGPJYW4/fyKtP5k3rBVeVXd1qG+cCtlxwlM44Ep5WSuls94jh7QWfBgIeylAaA7EEYn82WDrD7gyQX+o0O4tMpVgjaBp4slUHb9ITuepg7lsjME6nUjDgZ/vuji0qLP5oAxe9wcFX+3KaotAESDDRFrFx5cQRug1H8tbP2aQssLgxb1HBCeNP2eF52ZyBIpCXQ3LZGtU5oVsWkZ+tW9fUtBCMfJNtEfW63QXrqnh5e82R9YvfjA+CYyIkWUyg8HwBnSsmzTsDsYa1xJH8k21LSGVpfu+qPrlRui9p2BUJnURwJnXA+wOaijWDcxVBOVIwZRL9toqnsMFqAFlbWAnS+O87KrbQQ1TBsrXy4WmpkJDGx6gM3B5raePEg2E/oQQQzJlRiYfVFBkCZ2xqdbvm+wIPvlAYanoa/TYEUa/nZoB/L5t2ONo9ybeX8AWNjTBXZiygfVWENKw/uK6cJe47WyRVbUIaGhhMARY1JBg/ENf9W/b0JbUxvOgVojhMnWOdvBX/fPPOhLYf7Mwu4pUK+4u74GCAOSliSj2GD61idvJnQ/5HwYdBnDgu/F+MmRS9sLlUUpNpInOQ1XR0wMijtMUiPNX4w==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uA5+LJTj4mtRSXY0/zk1COwaRWpzkWo0QLiHDJ0oUnvzhxAVgtRA4JAXdiR3HVsitQUDBw+/euUWdzFvr9VD28JwvmjSu+Qj+kXlfvNabC8l+QIYIzd1SGe5zj0ydkxt5zd032jsCpg0Hw3ScWdb/cHFW7HxFlw3BME3QO7qsa/eMt3eKGcZR4OAg5HkgJikrLxklkQQfBqrVthwXIJk5CEJH+y1WONX0sChWZ8GQwlBwj0Cj6BTdBdCwQ/iD13uzLrFw57IOKxs4p3zrahI7vYVE858YDflQmQw+W0xcEWq+e88GTYPv5SFlUAfUZDA3Jr7YFnW3KSAZbD8ssZPGhUpjDBsaDJnLHMAbN7cA4gD5nFdDChGr00LVfCTdlsJXtW7RyRrcgG+r1IdRsyrTydKVOs07JY7EPwqMh5b6JQJZSK7UtQb4kc6E0VCgw2x
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:23:01.7712 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 45a4c5ea-8af5-4169-bb44-08df5610b22b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB8162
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
 configs/stm32746g-eval_spl_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stm32746g-eval_spl_defconfig b/configs/stm32746g-eval_spl_defconfig
index 02688c40409..7a187e9c022 100644
--- a/configs/stm32746g-eval_spl_defconfig
+++ b/configs/stm32746g-eval_spl_defconfig
@@ -57,6 +57,7 @@ CONFIG_NETCONSOLE=y
 CONFIG_NET_RANDOM_ETHADDR=y
 CONFIG_SPL_DM=y
 CONFIG_SPL_DM_SEQ_ALIAS=y
+CONFIG_SYSCON=y
 CONFIG_SPL_OF_TRANSLATE=y
 CONFIG_SPL_CLK=y
 CONFIG_ARM_PL180_MMCI=y

-- 
2.43.0

