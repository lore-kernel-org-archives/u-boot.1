Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29D6606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nY/qUB81;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gwNy4kth
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB04C40525;
	Wed,  9 Dec 2026 16:23:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EI858xZib44e; Wed,  9 Dec 2026 16:23:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DA19F4052D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833384;
	b=DP5Is4EvgNHu+r0hcRtBpYZQ25QgCg7G0uk4HXjCNpYmhgarzZKA2UuS0nl8dfAwEQiD
	 FVKTYNYkcCv8Tr3qWSShfMA2ROdvsXB5YLeD0yJQewTc7IWgXljIkrX8PLRKS5FCpfq8B
	 SGrmgS5Uf8zQ2ZB1bFj9+GLJiDlAmmom2xwyFTAQo8Som0gB5Ujtnw9C5YJXF3vzvJcvX
	 BP/sbN/fXjdV5PbX83xfemnaknvZ2Dll5ts5znyOKb8t/PLE0zTv2WCCb9BxVownGAYgJ
	 pZA9tpiWCeCybmi8dgRAYbXiePOo5qaTcnc4gL7zfVmbJ8HCCijUz9Zkj3wj0rVh+tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833384;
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
	bh=cPFxAaXHHdErm/N/RDYjFQ3vA+gZCIh+tRoRGGEGB9Y=;
	b=BdAZZe9HmZ66UrvuNU3BdYeK3keOXzr+J0lqGOTyBO/KMDvycnYFs8Sn4GL31S7/8UG1
	 0gJ4HlpmufGru9K2JhfU5YNlh99WyaJ8VR4Jl2WpPRn63S3Nxr4I0T3bMTo/LmHcy3Oel
	 bKeQ4kh7Rf8pzCMDpI/1qEceEFi4e56Pq3xS+fYWVtUBzG/mQMht1PNaBZXxYdxAzXTv6
	 GcbtercqST+qQ09l3V6ErMzpq8/e5xrZu9Xo0BMZOGYLI7RREPXfe7V0AwePSKOBC2NC0
	 5i4Ok8jXKAd0CGwKNTlqK1b50mXaV/rtLL94KuvMy2gcd+zFJjDl+vKydX+AceJuv/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833384;
	bh=cPFxAaXHHdErm/N/RDYjFQ3vA+gZCIh+tRoRGGEGB9Y=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nY/qUB81flEXiwUljtG/lElyRe5eQ4qgeEJbbCyoDryhYmXMw4BIT3cmCd0+7b8gR
	 MpOXGDOur6nmANs9e7rpLnELBthb4WJRZ/K6VE0drtxz2HaNLc6RPEtCOJnq/cloDe
	 LLtfOzPz69Vqtpi9YkYTkCGbyVz9GoaD4vCJT9OZxAVPoCL0MUpM8Tvie7PZAb6Z2t
	 NgwkJ054n8K7IHvBf5aR53TWMFpx21Xeb7y4jO+lXAXgUqGoj500DX3rPLmmwfeT6n
	 eq2MIyA6lLZ9foMycsUACz046EHprrJM2sykzQuGXPGJnZBSnK3mBcmJKUVJZySifl
	 imZEfvKUUVQlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA19F4052D;
	Wed,  9 Dec 2026 16:23:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 48012A14
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 393458110B
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BmVRZCLjdMGw for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1FD6C80E63
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=gwNy4kth
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1FD6C80E63
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cPFxAaXHHdErm/N/RDYjFQ3vA+gZCIh+tRoRGGEGB9Y=;
 b=gwNy4kthB0BTrRqt6+5oiPmXTDZFEclcyw2SRiQVjeNqp2Il9KkE3+r3omL+Nq69ixGJ8/Jc48hMMBLyiOEKstA2OrpbwREcReXfQBcjESQxOZcUfOcjJmagUE/LkVVIJ1t8333lqR8if0XawRdJ8EA6UrWpF4JMz8I+HMoNj51eRTK3PZVDb3UXlB5FMjJWrGAGD3XGpHfetCbb70Z2EgmbjrVcCutr5SOaRJID4NPVjcIhMiBqvgG2ALZspEhaM7FeTA6GzFvIuFeQs/1mZnkShWdVqbA/496yNvMJMr/LsFffYJ1zCuXs/AcRCz+VUS19kUBcz0aOMozLgnNsMg==
Received: from AS4P189CA0008.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5d7::9)
 by AS4PR10MB5848.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:513::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 16:22:53 +0000
Received: from AM2PEPF00070CF4.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d7:cafe::31) by AS4P189CA0008.outlook.office365.com
 (2603:10a6:20b:5d7::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:22:53 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:53 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:16 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:52 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:48 +0100
Subject: [PATCH 01/10] configs: stm32: enable SYSCON for stm32f469-disco
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-1-f0c23b9902ec@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF4:EE_|AS4PR10MB5848:EE_
X-MS-Office365-Filtering-Correlation-Id: 44ad72f7-271d-4255-a64e-08df5610ad37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: mUKwXYSkqVLYaPjRzhlIaq2d6LZqBgqsj7oyws9h0+rtMlUv71/USsh0QfF15+EORqYxTMi5NPggcRMCQS6VEyLa1CwLB7xL9p0rdhUetOeDWhMtVBMKT/bNS8H5USHpxBHTzaxuKXeGbKrpNZNWvy+Lp7sgtJ5K70smPIU/8+yA02eQl6F+Ydkckf92a8ArK+dLGMzKs9Rt3rcPIpypeGhJol5sY6JWMIw0tG/7lPEXR0toGrcOw+AlC7kFDS03HemDazYsc+ZJQILmGE73oQEnZTILoeyCf7uttsS3jOPNgcYkeNS6eM11GFzqikHUupLPqBSrHn32QVtUxYWQq4YoWDY228N0itF+b/pejvEww1k4T6FAZlsAPhVNOgN8nwP2wP1u4lsbir9ZN6v89U9vFxtzEEQ0plK2KdiBefTDn3Uh4ww/QTg66Zz5BYzB+D3Vr0JFrg8nGA8Sg0qLDG1HH5VCWR/lse6HuLdHEWKGhe9wpWmVsqTwjUnYR+Z/tOs2HHmVpK+IFesAMOal4CxHRO6XnXQsYB/msfT2DKxiMhbHtH7mrOy8TEQtD1VLv+66Z7qK/s9+m9sMQS8WpTwLwqQxOfj83A2anhLS7Fn0K6y5qOGb96mjLJi4NTizNPk9/JHTlB+jmq1ZbguRQokZqYRjzutj3zWY77fzDG2puhKP2fKF0+/cX/QRZ4sewbRkvwynGexJRBAstG1M1Q==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uNrF5AX9fKEQSORXkWsQFD4bw6wqQxGLIpGf+mrEf9Pfaic+IjEa6q1mp09TEmz0kmv16lt1X++ixkoXOwiyoZ5mPkPQ6EDDiTiMho8ZwvPl4XP2zuWnYSRoRHcR9B5UeEV05Nzp/o0prs8COmyJkIDZ614AR/momIvk72uW+ftcniFH8ACGyvJbQdjNsQPklRRxB4LVfQvDmx47X228POt+2x7dKtLpY/qCswo/QjaYeK1ju0x/Z8yRj1MGo40Dk/BWEqpIBwsi7ClZ9hqJyRkW0rz4xRDKdI7UudCuLjLRBRYcnCX+3FsCgnAVzx7PFqr4G3Z+l1ov2sjdfBRGXCZmMChP2kc9YdIOU0kddkgLIUebn0XiejBAgB9tLY66HgJmQ2/A3f5CfxX71CKCl4h6ZTNaFChUHJXI/BhQILJvCZxMPMRL7CcMlzqpV2vi
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:53.4560 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 44ad72f7-271d-4255-a64e-08df5610ad37
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5848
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

Enable SYSCON flag to prepare the ground before pixel clock source
selection update in stm32_ltdc.c.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 configs/stm32f469-discovery_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stm32f469-discovery_defconfig b/configs/stm32f469-discovery_defconfig
index 37e48698123..97847e1c812 100644
--- a/configs/stm32f469-discovery_defconfig
+++ b/configs/stm32f469-discovery_defconfig
@@ -29,6 +29,7 @@ CONFIG_CMD_TIMER=y
 CONFIG_OF_CONTROL=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_NO_NET=y
+CONFIG_SYSCON=y
 CONFIG_LED=y
 CONFIG_LED_BOOT=y
 CONFIG_LED_GPIO=y

-- 
2.43.0

