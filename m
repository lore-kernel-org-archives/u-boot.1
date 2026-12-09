Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99951606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0anwXzVY;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QQWSqGUf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 735D340659;
	Wed,  9 Dec 2026 16:23:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SPkeET_Bz854; Wed,  9 Dec 2026 16:23:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B239C409CC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833403;
	b=QUIcQo1hvHb4mrh5HT5wCpZRrI4J/5ivVOmqy8KkjaLgv0TGZPLNkKQCg+aRPd1OCwYt
	 nLrh0e1IlKc3cM86FbXOhrtVNkXHR+I6n5ZKHJGfCa0tl6IItMn7/1D+YvgEuVw8ZeG8Y
	 VporSTY+SGTQsxewe6/c4OvuNoq/uoMWLWl/ntDaRyEDjxlNN8/PdurFu/S80mdNyPwKV
	 4JEpamuGOvz1cxWgNM4iZyZP7hMVUjVy8gWRI/SQPaKX1vm3NzE+WGmUiEud2h2wDsTcC
	 KzOBToFQbN7GKptpjQcEEON/geQSTH3z1Qj4Lyui0cDRYo9HxGd9ECuSQFCWYHMbq+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833403;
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
	bh=g3w3vihwAJJyoiVG/lhhfn3ywunHBGkAiKJa8ydf2FI=;
	b=Dq1UB7mHAmsPpplyqIMOLPgLxuJiybqKVUaGLnhGKKix6Ss/lM6QoMrYQntd/x3fOGyS
	 YV883p7+slgDBQRVeqvdW7aXCMeggK+aHP41FmPd/ojNnuI47hBwSN5LnOInO4Dyckj4l
	 gzyrB/pTvyv8NvbsWXpfe1x60KGw6pn7LmXWnzY0FeGi/eQ+DdsGxLGm85ysGkk/tHiRe
	 OmmD7pI0a7cgqqElQcXexCQSpV9r2H47YR7csWqvXaxjid3zaAPsF3ikhpfzFt6VAeBXV
	 8iYA1GtqknpALCOR0mYVgu6J8sTfRumVum8cK6u7JPc7oMxXP0gsHNX5Ys7Kfi74ZxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833403;
	bh=g3w3vihwAJJyoiVG/lhhfn3ywunHBGkAiKJa8ydf2FI=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0anwXzVYzbRKJFNEatO3h/Fw5jEwN+LEkRZeU8RRT7Br4LT2ksN0vCf1rziu3PG+4
	 vCuiWBlwTgNkC2fVZVCShpxV/zt1jpKs5Yb30MbXThKJLkO+b4hlsXpza+GD0+GJh3
	 7Wxw5HDKl44/ukmlzoTGqjNuPUf9Cso5dLbk0SUprCZB6Vf2mqvpHjNWNNPc4BgDFo
	 Vk1oXdxWI4gisRbsXpUuMjRoqacGvJ/nwE9yBrXkGqwkC417axxQmChyjlR2RLCGmo
	 T+fTBQqY2pOaSFOJvW5fJXOsZ9W+OiOcqM4jUdMA7BYHOq0v2vndze9SO3ya5W7L72
	 bTPTIu1+G9mhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B239C409CC;
	Wed,  9 Dec 2026 16:23:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 270F04DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1762360A6A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZlJwfdDzvKk1 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 507E76084E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=QQWSqGUf
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 507E76084E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g3w3vihwAJJyoiVG/lhhfn3ywunHBGkAiKJa8ydf2FI=;
 b=QQWSqGUfabBpAvfNCIXe5sK++HLMCw4nysQ8TI7+CY1IUtligc5XoDrQWLP7/qqoaNIVR/DDE9isVBfcLBawGtMnF1Z33QXVa1gUZvtbH9DMRPcsWER4tz0obgaK0wv+Ia9BRyU9vctFAkybff6cGz3KxHdFryQFi6uxyIEsktbhJ+MujtlRoK2yjwsvBhhQCRmbMO73gb0f5w3t1WFWnzYez4T98QfFVGsEAJCfO69Da6enbpAugFSRS9k9q+4zp4iFq+tgSCzPhepYgsZeiBdZaP3wwns8azrj9tcoLjJwms+oxtp8t+3G2xL/CSDQQ2q/JNBmtl+Siy9t2ofbGw==
Received: from AS4P189CA0006.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5d7::10)
 by DB3PR10MB6908.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:431::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:23:04 +0000
Received: from AM2PEPF00070CF4.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d7:cafe::98) by AS4P189CA0006.outlook.office365.com
 (2603:10a6:20b:5d7::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:23:04 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:23:04 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:22 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:58 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:56 +0100
Subject: [PATCH 09/10] configs: stm32: resync stm32f746-disco_spl_defconfig
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-9-f0c23b9902ec@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF4:EE_|DB3PR10MB6908:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b3fc212-2145-487b-69d5-08df5610b3ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021123027099003|10067099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: br0KjrnTr/+MyCqqIX7giI/cgYhPwwnMatda1fNUBYwa1Kg2MQUuCnTVNbCE6pcLpEa7Xasc2nrvbA9Ko1JWDnSQN/5UOJSfOC76E2++DFcheVidcb8eZDjyl1a9c8pEbEYtn1EKHeyZMP8vFcXpwG5OYZLmv6ZkQfsZzBvq3ghTK1ckxhcWxLg6yym8zRZ7fDMfO9p64WHSOokFLg0jcJG+r79z/gJuM2HEEaLooPqt0c8RxpN1viSZ8C49ev0RkLikUwQE8IoYEOYhqatBjvSOMbK2/1DwTOv3sV+mYy9K1Pyll6Xgug8MtxABhuGiAPKOTTyhU9ZucKHNI6/0T8r3e7rf+AdhkWzJtvo0oJ3RitO8whX7yfz52A9lULBG3IVUJSrYtR/AdkmW9ojbBM6rsjfad2FCBwJDEC96AuMiOoCTml/TQ1f7kN23Ggc09hMnKendlxbiQ1A10NnVGVYcYdlS+OYrpvIdhp5ufUTeuFHZOWOYExrSkPVNL3jAcJkPNTUj8fZ88u4ofYfUWCHzGNpoHuegP99Leha+7DvKpRc/T5fhIQ3hnrdzhsAUwbhFlqEyDpEeK/duzbiGlo2sRkF6T7SvNQM6WfBZIlz7qeWTma/B+Hex3AGBXlBdtOwKkNqt7eDoi3IIp3fGUU/NdhU7KMdb5CCByvSrS3XRir6vb7fVXwNFyxOj6vmBW9nUNFc980S5CGf1ZXXiPw==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(10067099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mc00FV3B6timOX92MfT8pTWdm5PbyevuEuOQod7HrfwoTROGyRIAPCZk76VlKqkW3s8wq61g+RiNE1jFEeGTCD4yFSS5Lnb8Iigoc6Bs8vCUQsqBl377uJug+1trM6ZXUZSKi55M6Z9DblV122/lFjmgBdBZh3/A0Ptt92I1w9d9Iew+kHqF0jU34g6BkUQIA1zD6EQWaeox1SqNvifaQS9Tus0shgoK49LBcYKdrwpuordd6X0nXy4vH73oZ9xnutuk4lmkIpXJBWSASgI0DXGcgidDIeIXELWOQYAS25mew1NOj3qtjwX98p6jdMdvYaN/3XpT4iXF+ZZUICLxx23vAF78BjwAwq+7i4tE/Oagg3ANnh2VR5uF8Smo7IyrSF39VMaAU/yUW76k7gBIMtYfAyPRGTHyS76LvQRWRjqSa+3LOgbG60TtBaFqS/TJ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:23:04.2924 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b3fc212-2145-487b-69d5-08df5610b3ab
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB3PR10MB6908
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

Run make savedefconfig on stm32f746-disco_spl_defconfig.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 configs/stm32f746-disco_spl_defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configs/stm32f746-disco_spl_defconfig b/configs/stm32f746-disco_spl_defconfig
index 6824c8ece61..0200a983f5c 100644
--- a/configs/stm32f746-disco_spl_defconfig
+++ b/configs/stm32f746-disco_spl_defconfig
@@ -9,12 +9,12 @@ CONFIG_NR_DRAM_BANKS=1
 CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
 CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x20050000
 CONFIG_ENV_SIZE=0x2000
+CONFIG_SPL_TEXT_BASE=0x8000000
 CONFIG_DEFAULT_DEVICE_TREE="st/stm32f746-disco"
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

