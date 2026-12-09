Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088F2606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OuLGD1nS;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=lHnK4qho
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3B5B8113E;
	Wed,  9 Dec 2026 16:23:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A6dKIHLNd52X; Wed,  9 Dec 2026 16:23:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1947381142
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833393;
	b=Qsy1FfhOhnLDW/vBNSgatxXhrzaxD5ZkxWMjvQSeL06MkDNfwLramngfUIahSyId9F4+
	 ZFz25iy2Mf06G9UHYD/LcRghb75Hd3azLDxCC39Hxf/4TaA7w5yrBnp/SsTUrA8tkk4HM
	 hdvSdVKh3Auj9t8Uu8g6E85+1HfOyAM6rbYgB88895FCvBQOsfQhuYZz5ldjpukNYaVmq
	 BHlR9mHOHvQAFrn3v9dceBfGViWWOjbVXo3T3CK0npOVg6dlZs+pXptgCaF/fsOyp4W6v
	 bQ4PH/PYvn2I3nqKD1xJ19rRK1M/X6pILX8mvXvvNo5wrGKGvZAc4W7CKmZP82/8Z7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833393;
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
	bh=Ri5R66EKLOuB/aCX2MA6sivJuO8gKFxnzsjE7EdWlqo=;
	b=QBjfzlYllTtdb/2eYJ5hXZ7QwFBDRwlTn7mby8tKHJKJIS5UY8bjyLQcxK7ewiqJuEN8
	 YyfjyrUoRRqxVEbrkR60ZEpgr9YMZkfzpw4TVpJNyBjoQhh4bmnc2nWB4EvPUVE0Xd31z
	 1h5V2eti3Ofz5hd0qqCK5hpCJd75Zcdi0MR5TvXqj3wV7IloW/neTriqkT2sQzumD4YdN
	 nNtJWIF7eBWstNBfnmeyYg2OkLhAZivgadqLaDvSMUufDKe93BS8B1U7ZEopm7n7YEN0q
	 +UsgPzcQ31oJ4551m5x6R7wP2ifcrAeY5GZhrM2R1eXvZ1Wlci8GIdLu8SP5NB3hRUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833393;
	bh=Ri5R66EKLOuB/aCX2MA6sivJuO8gKFxnzsjE7EdWlqo=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OuLGD1nSnGNCCmFbA/+fr5OUFGLkvcdlgUbEzQ0qBdFglzh9cdcJpiWBoV5tu/mS/
	 xYri+dxbF53GDifokg8VvpolhTXVoSCP2i95zC13ushODUrSooUKc5kd0O3ubLc2jW
	 1kM+c5Qoq2XyiqDr8win/4kLmMrsfQZJAVcuxCO6Q5X0lv8aewB/G4FUZK+I8l4aFk
	 mvsqo+gJfFw7T/f+QLqtwo05Z2cMzrAoLfxNspVa3/dKPlWY2zP6Sv98KFqMiidE/k
	 SODHVnG53JSMEV2XFvOYhEeEKMNwg6tfXQBOUNkLSwImH6U9STtTjJvCOaMW5jG6tm
	 NYjjzk7uEReBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1947381142;
	Wed,  9 Dec 2026 16:23:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B8AB39E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7BCBC40637
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hOsBfetJcfDL for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 66A3C4052D
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=lHnK4qho
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 66A3C4052D
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ri5R66EKLOuB/aCX2MA6sivJuO8gKFxnzsjE7EdWlqo=;
 b=lHnK4qho1Il/bTz+9PS3EzFEsK2V0aSn0j080+c5rcbaelRCiHZC8OYtOPzXhrTmZ1ieMqBeg0PvORV8F8fBkbXVgAtx2ftJ0K1BGEDzz82nntYGLlvrr4tw2mGFcDSbrNvGGhqIMh7+tkiL8qLO43wn7c+2GonkEhYhDJA8I83xeygh3HADfmYYLUOS9OjZvpTiMuAmCbdndnmXkzNw51eJLNnhOOesRcxLUx6BuJRIzpKpLCGF/fNIQBb/3uGsehFEGwkd/8Yyhu8l4W5YTVuGMhJjrgQ+kTd2yi++lCe0XX7nrj+r9xEmWFUuLJz0+yEBMvVIxzh+66tA+ddSPw==
Received: from AS4P189CA0013.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5d7::16)
 by AS8PR10MB6152.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:22:59 +0000
Received: from AM2PEPF00070CF4.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d7:cafe::14) by AS4P189CA0013.outlook.office365.com
 (2603:10a6:20b:5d7::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:22:55 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:55 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:18 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:54 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:50 +0100
Subject: [PATCH 03/10] configs: stm32: enable SYSCON for
 stm32f769-disco_spl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-3-f0c23b9902ec@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF4:EE_|AS8PR10MB6152:EE_
X-MS-Office365-Filtering-Correlation-Id: a5189f86-ac9c-4159-8707-08df5610ae93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|261026121527099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: 1bHjEA33Xp+t8Iyg+Qoe8KXECemx2W0+KSDTvmRgSG68banKjUij+fp2hGDM33e6IHKBFE8pKC7W8TfvyuQKbxwbic2BEqjZrtmtbsnjfwRG55wPdBNfPib/KXQ4VtsxIJg8PCqpggKDGTUVeyTEhHviCgzHb6KSTRASmFo5t99HPyky/Mcf/+UWOCI9h6/6pOsdUnF2Fys9bBFkCF6UaEM/qn0ZQxCWvLM0CQt3FoeoVSVEGDWRRXdMBCKnZk7DZOLRnjeX7woZyoY7aIGxZ42fHIVAFjZeJVEJVPd4degqs+QKFbBscOhinbAeMULXTzUXSDTFkNq38OelBvZNwLSvBvyYBjVZUyXi4p0U/P9AWqC0DitVmMdtc70qT7uxL6RQMtNPPyXE10nBG9ZRGRnjmciIDbRbqjcOJDPI9V7Wk8qpBbFP26vkzs7H2UZmQfpOXi29tflgGowarKAVNRalatII+1lCMndt1DaEfw8G9INx0PShrLHB5R17Q/t2zPwKEJ+MjS6sb6Qy7jlMVtm83uOct094HhrMwDWgq0LHlklu2r5ped7YCSRFEZWtFDH5vY6K7H1PTJbeAICsxu20Aet4rpakFCfyLBJXK72uWYYRiIHfXGz/lw7p3hmrG9CB8XhmLGmeleUH9B1Gdz6j5bI0zNOSE2wTjqA4mhCFB+EzKiECeJ6fPmt0jy2pC4Zq+DiCo7bkZ7raWYew5w==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(261026121527099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wAmX6Q1SzG+wEs42N02HdiJeD4HM9jsdL17JEwvoOlQspWhLsDMowwvA2wAAr//AHrBs46IG+XmBXNqkKaHnKkLFTa+ivbrLmJSS5HzEb/AuPKGlPBSk0mIycKxZekrxlz7ey6Ra34qT0DAf372DM8ufmscVDlWYqwitx4jlq+XVPAdPGqsmkRsKsOjWI8tOX8RSrI0sekdjN5Vc+jC3cU+HXnIHw+JvYBVtMxNDkAcHI6Uni5DbuLMYP3HZ6kqwMBPTnHtHnHwi4GX2HsZAPZQZN4s+pacWQWM4fLjifRyhMRXCjfU3ktUiCuWb7HSEWM7zAoIbPyqn2jJFQqX3dTAAgelN+KEe0A7htxKZQhqCONw+TPU3pcEPnQJfmLz3XYHY1rzTK1bYDilJTuDilxHimYfrwAq4GDfDjnmE6TARXwRUViYvn+pi/h5dTdnC
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:55.7498 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a5189f86-ac9c-4159-8707-08df5610ae93
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6152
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
 configs/stm32f769-disco_spl_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stm32f769-disco_spl_defconfig b/configs/stm32f769-disco_spl_defconfig
index 0f350e7b1eb..11c22798aa1 100644
--- a/configs/stm32f769-disco_spl_defconfig
+++ b/configs/stm32f769-disco_spl_defconfig
@@ -58,6 +58,7 @@ CONFIG_NETCONSOLE=y
 CONFIG_NET_RANDOM_ETHADDR=y
 CONFIG_SPL_DM=y
 CONFIG_SPL_DM_SEQ_ALIAS=y
+CONFIG_SYSCON=y
 CONFIG_SPL_OF_TRANSLATE=y
 CONFIG_SPL_CLK=y
 CONFIG_ARM_PL180_MMCI=y

-- 
2.43.0

