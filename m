Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FE1606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nUA1xkES;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KpwSzfPj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 018A64057A;
	Wed,  9 Dec 2026 16:23:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bmMtQt0IBcWG; Wed,  9 Dec 2026 16:23:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 51AC64057D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833391;
	b=ArEvhM8XUBkxUZ6Teyb/VTi6IK3ZnVQU64NSYXHyKB3CXRVrz9gMFwuWAzXnrpK3G6Hw
	 ufI6uE6BAo7WVuciDrxupdZmDT3xvS6FKHlPz1x2uw3f+COVyaF/SfxbbYqTJLyhorK1i
	 opeb29NyTewzH/Qi8RhKuhHywD6OUrVQdVZfS1So9Ya73lO63HWAF37sf8+9kzGwRp6Nu
	 +fI8PEue5aWetfN5OnuS5OxstCPL509GLcQhMzo5JiaRC4xMKRIgqmhmrqTvulUCHDUaL
	 2ftIdxuTmpc58Xd9743zI34DxeVRi1xg/WE7UG67jsI6yH4ov9+EAiOYME4WMos5gJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833391;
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
	bh=7R9BZELIDVRgOH1WVWU2MlFSujNDz8r5AyZQbol5C4g=;
	b=RYWdF4uWm8H97enXZQcRCLzA5mrzr/VacvYrfrQ1L5PoK4k6IN8I/YsaPvHzgs8R4jxg
	 11B5hdIiSKTUAG3cTTgE0BfcU0BibFC9QJt1GI7c8+p00GByLSIWbeHRSElnUzLxoJnZk
	 fcF2LG1l80UNE/rRNlXw/nQIbGv/dULa0gHG8artyJp2g0+kW6K861z8iV7wzBPQT9ESm
	 wud4v5ZloXZbUtcnThsohaQanv6NtQHdLDBanNFmI4RVrGh5inO6PS8s7ivQbU1aSTtwj
	 16wOxOee9drX8NBfU6aHuBcGO9m88JsW4NmX9lzFvgns8exUIc8NRvBx0COmHSy7nJQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833391;
	bh=7R9BZELIDVRgOH1WVWU2MlFSujNDz8r5AyZQbol5C4g=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nUA1xkESfjs02g9B1bGAGQ5iV3f9B2ykVHW3B+gjjledwqZRYLLKjx96VDxjh7kVG
	 IvM+DDdhdQeD8OcCmE+BgCfMBa1fjIGiJWwlBn1SvcT7BOXYUCUp8AZPjbAp1yebCz
	 bf32d/Dh1E6BKSjXMHfcAgtWWTmwrNYmlz9orTOyQKWeV164IlTPZZkgUKn5Ry1ErO
	 gEbdPI4anL/gCkNVsSD5qWP8ec5jj63xIvscy7siCbr+Jov4lmIkojiGT2bGXRAyLI
	 ITBUWTqsR1ULjy95P1Fi7xI1IxoTbdZdEXFPoPFFXk8pjAASCupdlum4nZpmIiwrv4
	 Qu1uBI28PBrrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51AC64057D;
	Wed,  9 Dec 2026 16:23:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 771E21C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6322880E7D
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ozscUyx0AY1u for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7EFF781119
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=KpwSzfPj
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7EFF781119
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7R9BZELIDVRgOH1WVWU2MlFSujNDz8r5AyZQbol5C4g=;
 b=KpwSzfPjHzQ8bqa7QWmqduRDqn82/I/BLxKCs37AeHxlqOcdhpXKybScfofHx/VMjt8Wx3bQnIOVPuJAEpA6v86G9KypQe1QrQehTh4WyHWAmnuGQImZVDHKdkHw0R0QyzbzTagoYBPDSN9npebPWhTAN16BDzIGFIYL+eKOosJ4gDdRyyAapObOYvvsToN4BA8/maVjr6QG3Xt2pYGE3E6ol8ZjcX6VZSVAF26/hMcZ5AUGsiFdwvGytg7t0a9EyGM45MeB9d4x1JPJyl4+aIoTpik4FVKxv/uFB4iZOlexhBhTb9V81/CDdXjIqhSZaE615xMD3ewZ7klHsAbtrw==
Received: from FR2P281CA0096.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:9b::19)
 by GV2PR10MB9723.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:359::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 16:22:57 +0000
Received: from MI3PEPF00008554.eurprd05.prod.outlook.com
 (2603:10a6:d10:9b:cafe::23) by FR2P281CA0096.outlook.office365.com
 (2603:10a6:d10:9b::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 16:22:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008554.mail.protection.outlook.com (10.167.240.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:57 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:07 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:56 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:53 +0100
Subject: [PATCH 06/10] configs: stm32: enable SYSCON for stm32746g-eval
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-6-f0c23b9902ec@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008554:EE_|GV2PR10MB9723:EE_
X-MS-Office365-Filtering-Correlation-Id: 81e1e185-35a8-4411-a0ec-08df5610af50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|260925021911599003|260925021311599003|10067099003|260925022911599003|56012099006|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: GdZPdK3pnAutLEihGjwdfCYW6W/rMbzKs24trSVWiN0EVGiA3iWnmDoN8/vSS3lFrvquv1qcMfvpOVRX3nJcxg2eus2pwP0wiDWKiKXGWdxrPL+O4oEPDzXKZ24hsM4WF+4X8kEOJkat0hsaOnHcbXl8GvAv9YTxF/puoT0o4ONXb0q2G23vuzFrY5ezXS1qxdzgAZ0XosTWFVcS+7V5j7XnONtAHw/ZR/K5FsEPRx+IBbhX+UK7ImgCYsq2BThKQUpuKFFafngvCyN3dFrhokoOQscDT0uXgEUPskwQIR62ooGrOMQ/4FsuT0H0m2Ut7z4Tz0hnOZDalOffzHN748yGYLfUqjaffizAoeLVj3+rfA5VptN1hBJLEsCEzpFsqMLAhV4PuPgkKFRbIA6/JG907Hm56xr4rAbpY4Didg7kKkrYhq2Mw9YywcH1394nGk7Z9SecFkn+wIsHs3ZeMd7pq7svcjpRwgx4OefKvCPOyQaVfhHuQfeUozK01wg4vYobhmVrDGPvrv67NJBM1j393gd79ctvl5elAMadSJAL58Qw6qLS6kGomqKeKBBTIQDGEbEYIMEnfgKPXpOuBV0egP7nu3+tMbKgOcCqU8OZChXRQXRKXOeBqgPvk8KyDQ3a2zAFkNXNFyCl+xyLTH0dr/CZaK8thyx5qMsBo9oxN/mtcROLhlOY0STqqOsOLbTGDxBqZGhsAIh45bHVUA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(10067099003)(260925022911599003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NyGGrByR1QeMPERwYC+xN0l0/uxq0YbXBLU3KRYrkklQAFlpAgrbbpJbW5GYlW0ION4zUJjIkNYb3WI2yWZMWdvvGjr8YJ6nI5Hc+ODxig0V0tUm40MuQUs5JxJaNnF2VKVCHmSv3zccDwRuIv3R7/WGa5YNNjdFiBT96Y4uYCjXqQEgU3u8rGbt2c8Em5QnNP8l/e5TesPBRUbzQ6Kokp17zhN1ifEdkjbO0VTXU5quH23YPOhqNQE5lEus/ZwjHP8dhCXy15RUkHNj77ZhzQOh3eMetCycGgjHohK4uZw/MkU/yCPqwaLLEKX7nZTGFLLsU6GXFovWNtnvBQqROklyYEgy6pQ8ApGMnoyW3gD5D4lrH7UXloNWcS4Qa0ADov3OP9U7/g6in2cfeaAyTI5pLGMpxdAyfTzRdW+SiXb4/vAvBLLlabKMFqlZsvNa
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:57.0202 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 81e1e185-35a8-4411-a0ec-08df5610af50
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008554.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9723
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
 configs/stm32746g-eval_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stm32746g-eval_defconfig b/configs/stm32746g-eval_defconfig
index 8810525086f..1dad8296fc5 100644
--- a/configs/stm32746g-eval_defconfig
+++ b/configs/stm32746g-eval_defconfig
@@ -37,6 +37,7 @@ CONFIG_OF_CONTROL=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_NETCONSOLE=y
 CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_SYSCON=y
 CONFIG_ARM_PL180_MMCI=y
 CONFIG_MTD=y
 CONFIG_DM_MTD=y

-- 
2.43.0

