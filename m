Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BCE606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ILEIOzXk;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jNRCMBpJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0EED640AAD;
	Tue, 15 Dec 2026 13:06:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vcjg4z77OpFw; Tue, 15 Dec 2026 13:06:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 50CFB40AB8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797339966;
	b=q6EoEiTWFwMGhaRyBSP2dHcvg+4zvHeB1YFLOfla6HHg8LHCb5FxzbUfMZZzuX4kenU9
	 QPAEk316/yfjXD4ccP3hiwhGydUyrYsrkaY61ZGLI/1gAaonu7W3fcpwOPuVsxrSoojfk
	 5KYbEDtMN+CseL2XfTQ5CII6zuvFdOcWjzc7DDdNTwWifkC4vsapy8pdC8zJCm0Q6NGaO
	 QjRjm4clFTd2DBALF8H6IUu/iAuMW2KaYJ62dhPIir2b1r+f7TDouZofo52Jhocy/q5Ym
	 pEFMYld+0ZsMeD4WVntM6UBUWTeiUpSSEBjWKAe/jB+vOGpT9zD7Ss0NWN711XLIW9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797339966;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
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
	bh=29BbKsU48l/+rvclUeleuZ2n0OVCc8hMpt0pjMk1iAI=;
	b=ZjnPHI1esi3AFY/FuQeXWwoc9O16xKZlBzkvcMT8S46BF4MIMphlP/hH82f7TNnM3u8V
	 0wMFSZl9tGmLIS0vXinYvy4cTTpIR0P4onLzKzcKL9Wppp+RQuYhKSo6r0C12nl2RJf0q
	 lafsX6b3Z/oQ/36EROExsRuGmga0Ea2EtaZqj/Nom0sOdDzCgAN+xiQ1bmCXSz9ZAo1U5
	 lRmjfhcJ+bzrwfLi0qYesm35DLr5VGVW9MfG7YfWkJcjE7VK+I/lgeY75vdpTu2CtavQk
	 LOijAAz/sC+2Ar/iVzjmWF/1K8fgts1N9p0CODYiCd9f/NqslSD8tPr1G8YmsOJb3KQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jNRCMBpJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797339966;
	bh=29BbKsU48l/+rvclUeleuZ2n0OVCc8hMpt0pjMk1iAI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ILEIOzXk4yHlyleZwI2rIE1pvOKTEaAwwuItPkzd0lWRTc71C8LThGuYi9KQtYKQ/
	 d0pOL5QLfjFBaDwcpo5FcltOz2fVMepd9fecRrHcEBvdDNdamBqljO57tM3n3j/6Iy
	 92jP4XFsqYkuS/lfhIJ2auccL71yRUa5TKNA48Sm860zeMe/HZKmu+VNNTfYQJk1rf
	 wK4PRlqEg0y7HkEWmwLkfXpUrk+ypceQ25j1Tlx7IpYajLtzqvWy+kLJU+HJxgO1Uu
	 dgfqNUpd4wGPRw487ew6KfTYEGJZa2rKcJpbQK5Wwvh0BQTVbxx65d7MXut70QafRs
	 E1RH6g0z+DzKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 50CFB40AB8;
	Tue, 15 Dec 2026 13:06:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 82F71364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:06:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 68D6B40AB8
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:06:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GbiUgHrkKl1V for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:06:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F32C340AAD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=jNRCMBpJ
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F32C340AAD
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=29BbKsU48l/+rvclUeleuZ2n0OVCc8hMpt0pjMk1iAI=;
 b=jNRCMBpJj2wnBza9srt7taxFSLTavSDitInsaUCL1zoR8MA03SN5WuLYklyp0GOEY800Yy48BWPJ+dJvtwpqXOTdUBRUaT7M5TFeb3jO0uJ0THJV4K44rREUd9kvCTbrfzUNzTrZQgjOgiiX/A7zFWmAq/5N5a/WK7eiCXpUvbmKl12ptENf+eZSrIoXqwgXgzZVaKGbJW8DiRV7crnaa7tu/kpOioMK9wRyQZQhbq+GwuavpG+prcruHfVkE0rdSVyVLnY0sA7jtDXEjhKzD1IeIrVF8dhnuilZy79TMdV+Ja697mMRMpVC+fdBP/gTfO78r7MatpBz4c44Nvk8Cw==
Received: from AS9PR06CA0171.eurprd06.prod.outlook.com (2603:10a6:20b:45c::29)
 by AM6PR10MB9206.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6d1::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Tue, 15 Dec
 2026 13:05:56 +0000
Received: from AM2PEPF00070CF4.eurprd02.prod.outlook.com
 (2603:10a6:20b:45c:cafe::27) by AS9PR06CA0171.outlook.office365.com
 (2603:10a6:20b:45c::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 13:05:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF4.mail.protection.outlook.com (10.167.242.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 13:05:56 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 14:07:17 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 14:05:53 +0100
Message-ID: <3aeaf774-2edd-49f3-8f03-86818bf5ea06@foss.st.com>
Date: Tue, 15 Dec 2026 14:05:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/10] configs: stm32: Enable SYSCON flag for STM32 MCUs
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF4:EE_|AM6PR10MB9206:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b2b4d75-da88-4aac-4a2b-08df5aac2845
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: gQ9DkxW9vmNxJ4/LlVUqadEgIB6fkUFq+s4lFkM57dC65XAuvW31wAZZ1hujfxQpwtZLKuU6RX9l77SRl2kDqcD254wS04TMb6lA6hrJoPjIWMJt3+tCfX0/rgRc1zsqGaE3ujtf1MrS9rgVSzGe6erM0ktIQoiDUfDc1SssSNptWF7QdSsIrK5SKJWGcHvIkxM8yBxn+hXyTvhy82TJJRufQm48vySCF/QK3lyq3D2/29fQWISGVTzaL9sxI2Pmcb0Tg/WhfXqygXY+px2dvwBuMNB9T+al4p15FtxqtnYlzWmhCWXavlHWSDPozg7dEHTywochtorlrK8whkIwozFFQ0KPMvGbTRgrcTfgmiv/vdnlqtAUdyKo4Mvd60agrJhP/twF1PPy4czlg+XkEYgvzefXeRhXUAGhdRjthDMrlm9wqhEovbWZM49WRJFCdNfgfgK9jLv4XiTyOjqroADz8l55ucdll+sSbmmbEGsGrhWLoAi9A/LFK2UVDC8zw2RAcz1e7vCLyVgjLaDyJF5QXpscZ1l2DepJCpf2BBNcQ4dHc5vs6YiybfDe16LfhQM8RSLVWnRkuwmBN/3ZnBahdLn3dVwXNWHYLnHV0GyDabsP36EL0vsOGBJdcSqB+aU3F/XyEXZkYexmP4+zxXsTHQKWSvRyV/F5n/wasz+7qCSkYHtz7tiL0KLPLeVt06TJIalojSNnsD0vDvcrOA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qSebO2HA7Ct83ZRG/RCTeK40gRDYm5Q9GW9CT6hS6ghQtF7tObciA724TSi23OwgO9yRkSYp7/KtXgmrjlUD83xCK3BwB/6S2LEAkbkpE+N2tiPA9aD0pAh7w3W36DfLyiviP7TprnwWD4WONjKUr8SZoqzRxQ+REmyZnf90HJq6WTpYS4l1PdbnMI+XQg4i1EYrEtT++dLoU2KKbgFhBD2pM6vqTHtY44zsVCJt1zpLXZlrs21rziP4t3PidMBeOa5FEKXj62RnbSSLZkqfvJKyIYt57Adg94jYxgmKNwTCCycngYSlAXTNVX9XrPzDmpxLxu/PdshvI7eWjuAa49vKxafWPs8zdFxy2stBSVMDseNZpyRb0nm18vvd9LGEFZaflJ+FDk4JhGg1pe4uCFGy4deH/p1iNTzjx+nRL60laM4zvnoJGQPMVUHnc8+p
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:05:56.5580 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b2b4d75-da88-4aac-4a2b-08df5aac2845
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PR10MB9206
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 17:22, Patrice Chotard wrote:
> To preserve STM32 MCUs board compilation after stm32_ltdc.c update
> for pixel clock selection, enable SYSCON flag for all STM32 MCUs 
> defconfig.
> 
> Run make savedefconfig on stm32746g-eval_spl_defconfig, 
> stm32f746-disco_spl_defconfig and stm32f769-disco_spl_defconfig.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
> Patrice Chotard (10):
>       configs: stm32: enable SYSCON for stm32f469-disco
>       configs: stm32: enable SYSCON for stm32f769-disco
>       configs: stm32: enable SYSCON for stm32f769-disco_spl
>       configs: stm32: enable SYSCON for stm32f746-disco
>       configs: stm32: enable SYSCON for stm32f746-disco_spl
>       configs: stm32: enable SYSCON for stm32746g-eval
>       configs: stm32: enable SYSCON for stm32746g-eval_spl
>       configs: stm32: resync stm32746g-eval_spl_defconfig
>       configs: stm32: resync stm32f746-disco_spl_defconfig
>       configs: stm32: resync stm32f769-disco_spl_defconfig
> 
>  configs/stm32746g-eval_defconfig      | 1 +
>  configs/stm32746g-eval_spl_defconfig  | 3 ++-
>  configs/stm32f469-discovery_defconfig | 1 +
>  configs/stm32f746-disco_defconfig     | 1 +
>  configs/stm32f746-disco_spl_defconfig | 3 ++-
>  configs/stm32f769-disco_defconfig     | 1 +
>  configs/stm32f769-disco_spl_defconfig | 3 ++-
>  7 files changed, 10 insertions(+), 3 deletions(-)
> ---
> base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
> change-id: 20261209-upstream_enable_syscon_for_mcus-9e2c9271c25e
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>

For the whole series

Applied to u-boot-stm32/next

Thanks
Patrice
