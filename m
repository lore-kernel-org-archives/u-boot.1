Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BD6606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IF4L97sf;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TIKJNzud
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D426640A4D;
	Wed,  9 Dec 2026 16:23:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wI05T6M8s9kU; Wed,  9 Dec 2026 16:23:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2449C40637
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833398;
	b=b5y6xhq8qAjjnYH5Ss4BF2K0PqKxXTf51b5UkC+jkcTERGSd3TMAjqXGGC+QOoYpJ0SL
	 ReBO9NeDJuRzdnO1VZ9Yrx8sIXXXhndUeLAPC26ZRerpYO+rQoo3feJcGLFdVpjTVX89I
	 1Ki/wMitA4RfjRQtJWVunkbRHTTQa2jajSVuQJ0M6vtSDICCGYa7K4zDtXfajFgDUnvjH
	 FrJwdZmHkHNXQ9ZpRVGXkA7ZZoUpVbJgHfgErlOG0weUp6fWFzcwepiQ4n046eGD+l+bW
	 hxhGSeevob4ZhjO3cnjQH57EFnCygBgd7IRFxQ/FjlJeDFFnvHtt4Bl3dhNi3ffW0OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833398;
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
	bh=uLFGzO85e/9aLiCx1+6WN9k05EzoUrJaqnJVf6p6+f4=;
	b=osLjU3HFyZiq8ilsIkcHHf+HPJggdLWcNimc5AK8Zs6Hewfmj443FfKnhHSn1yMEgLXw
	 qbKVhr77XOmxe8VxxXf7OoOtfSJvFrR19LlSuqcqPAnDXXTvUrjDngBvLI/iQ0UiY0DtD
	 NDk+iXGWVGfXwnlfrVYkUb8oNkyiNtLjAT9lAoX2uOpK0QL2nKeUCf/vh2gJtKUlaReEm
	 vyig0ibV6uvtQn9t54GyxyG1GbaeqUn3SmdsbUSNcr1XHprXIVPi2nEd5jT+4J4+p21RP
	 LgvxYuQQUvdd88wCCqALSa4LPtosh49N782asGFOqOU5F1AC9G2QSXLkjsXYx9ySykg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833398;
	bh=uLFGzO85e/9aLiCx1+6WN9k05EzoUrJaqnJVf6p6+f4=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IF4L97sfJaR4iQJRReszp7HgiUSbCbrGvn0+fRKkt5LjE26Tl6lXJSHC/zVanT1+d
	 0KfbSrZMCcLYdWipdDXwWaJfAyi0JzGPw4u7Zoeyia5EouozElh6XQNLmx9WnZx6rf
	 oKX+w0sb9dq2NV3MkrAUiqywB5qknt4MAClLUVT193EKgst6PWKYcxtmMPGZ17uW5h
	 crf2uA7j9qy6jI85kxcKLGYGXZymY0FKMFk3aolE9E/mbuiOKIiOMyp4p9CUsIl8g9
	 4IC2fHgkFJ5oWUMpk2y0sDoR30JhwAfjdL6zeZmFtYyHxpY2CDw6BmsEqkH8e6Ntui
	 mL4mEXPlR2G+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2449C40637;
	Wed,  9 Dec 2026 16:23:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9121BA14
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8275640147
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id urA5br9OPJ7l for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8F5514011D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=TIKJNzud
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8F5514011D
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uLFGzO85e/9aLiCx1+6WN9k05EzoUrJaqnJVf6p6+f4=;
 b=TIKJNzudZlD792meuTmPe6oNB9IzwH7zRyNwCjf8EzHF4Sc6nvwZqu+Wvp/6S3vIA1KAU0V9jS8ABkD03LLWS8HfD6S7amVeO54nAiSZKiCdzVlgAkh6ZZIruq4o4l2kUl3mMDbT9yILQS1FxQHd0GrPIu/U2FNl6vp/vmJMMrXIQYUuYsXwj7nkbbCUwU6eEk17F2pXUTz2tDXfVrZn9CTpWRRxRVaNfmh7YnrgPoHXqFhbEXTSMXI5wGavzkwsGcXEgxl6LzX0NzbsTfZ4m/VrW0RLjL6vdkJExSgxdib+NoDn3JolFnG1TP6Ok/KDpzsbcXIPuqRKHekVuMNMgg==
Received: from PA1P190CA0010.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4d1::36)
 by PAVPR10MB6911.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:326::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:22:58 +0000
Received: from MI3PEPF00008550.eurprd05.prod.outlook.com
 (2603:10a6:102:4d1:cafe::9b) by PA1P190CA0010.outlook.office365.com
 (2603:10a6:102:4d1::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:22:58 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:58 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:08 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:57 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:55 +0100
Subject: [PATCH 08/10] configs: stm32: resync stm32746g-eval_spl_defconfig
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-8-f0c23b9902ec@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008550:EE_|PAVPR10MB6911:EE_
X-MS-Office365-Filtering-Correlation-Id: b3e4f794-a500-4490-7cce-08df5610b017
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|18002099003|22082099003|261021123027099003|56012099006|261102123227099003|10067099003|261021121427099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: aI3ZlFX6EqNKjOxnLHsm4DsIGo6TV440XHw6iunwloRkLhQHZYl3vWd61eFSzyflVyYoGnBg1/VklBz7GpjyR2wdd24Qx8tQvUcwN+W2XWY4/uVQY7G/M4OH64g1i+tE7BnOltdcOZZ7K4Nn6vnPXa+PWXPBbtu/XUNUsLt6JJOi+Phq4Mv3KXA+rsoui9gxMJmzuLUGqwdsXRITqEVoLOlV7RHnow/MpJqYS3fVqI8MG//11lQ/CyRgXou4GA3mtq/UEDixFbeUJBDW+KYSVo0/qe9pqMbYpH6nhLiCWK0OAEMrG0muXqv/XRbHu0zDRLUYWv/vNJ7VN8HCR3ZS0nyaLnsWKZKNmQ0gNWLYPCasRJxLV9C22FoknC6IqESNR+XgLbAq1LgpWHtWX4V13DfhBWlpIuN4O88uY/7TP0wUMgPfGynFfbOl+kulhUkTDA9FJbnUA5tXH01apwGzDtenm2CTI8645//eAJlnp5IR9egzoCekJhhkMaql5/Gep8APetOPPZHPJ9TW1x2HvdxgWljTuPDZeDaDc6VufZgUzR/h+F6VX5Zf1pKIULqFmY1lHl/fWxGYNIJzyBb2RmEjJBG8oOng/Ggq6zVC9P8bkKoy70Vd7I3PipZ48aSFUUiTsN+7w+1cPpWyxtFfuL7aGmFmft3hNBPXlj0erMbPYUI7YQ7dGA+1lkccaEcQc99l/J6Dj3mGJJ8TqOf1kg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(22082099003)(261021123027099003)(56012099006)(261102123227099003)(10067099003)(261021121427099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: d/qeaw20QvRIR0zJbFcYYPxMhzA3mT3t5ihCZXKCsJoUT6QvRNbaaaNwm9IADIUUBvG3FncfWTTjrC+UZ45Dv+0AtMZM7dlrBK8A7LsfqncCXg++lu09iNsZu6UFSJaItESOugqcQN+DC73qommOp3FpgHUVZm+o7cxPHcYbjKEBAU+HnCx9YMWzF47R+OiiLuE4djNw5KlGCBX2MfK0yRjjxEc8vyjqxWm/oENUrdMoMTPEOboXvs1hqWqgSMy9nT3/M1a6M+T5pCWjK/OMpk5IhuWW2H4Sz9GQT0zUwqgtJ6lSRT1lRuhu6gtyshmz8Q/WCOvTAjWmrg9z16cRSDN7zza0MpGsAxkeTknBFAHCjuOo2U2IuHZRS2dHO3GwbZKwvD33I6G8lM1JAy23nxvyvGPmSppl4gS7G3WWWFsCzR/pcGn1/X5FDFSyV0Wl
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:58.2976 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b3e4f794-a500-4490-7cce-08df5610b017
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008550.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB6911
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

Run make savedefconfig on stm32746g-eval_spl_defconfig.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 configs/stm32746g-eval_spl_defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configs/stm32746g-eval_spl_defconfig b/configs/stm32746g-eval_spl_defconfig
index 7a187e9c022..a2b3a0b428a 100644
--- a/configs/stm32746g-eval_spl_defconfig
+++ b/configs/stm32746g-eval_spl_defconfig
@@ -9,12 +9,12 @@ CONFIG_NR_DRAM_BANKS=1
 CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
 CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x20050000
 CONFIG_ENV_SIZE=0x2000
+CONFIG_SPL_TEXT_BASE=0x8000000
 CONFIG_DEFAULT_DEVICE_TREE="st/stm32746g-eval"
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

