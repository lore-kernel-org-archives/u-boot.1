Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C704D606A33C
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tOSdfLn4;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Y0axxDZI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2812821CE;
	Thu, 17 Dec 2026 12:45:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2s-XBtHuO433; Thu, 17 Dec 2026 12:45:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC0C6821DF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797511532;
	b=cvuEKHQF15TAyckCsgKg65K1n8hP13PcX0uzA+SRWpt3bz8/JQHVTIypfw6Z1dOjc2B9
	 Wbl0l9l2PWU4yYC9vPe9uSwIy5y8K5fslTlvUuxsrxFNNOVG0FmbE8NO3Qa5xY/ee+awD
	 RD/3BO2cdMPCyoFKJNrzWz38xn+HKcTrrf3pNI4BSMeT+GgsWv38o8qERm39uAMGnPVAL
	 g+DLK9yMZCAqyw5XthTOz4fv5ff3TAPbmFRGcmACZs2hoFkwnG0mITgxYh1D/f3aQKkU2
	 1QnXxf8LC7M5ckcrjl0D9h31NSFp+hbLg1WiA1Y9Ro7oz8qwI8/eFTPIsNzOKvpJPnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797511532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=9t2Vo2ifBN7ifirNTVZO8fyW9CHDkCxTRdScnB7on9A=;
	b=kibAresFiUQkfK15Np5c8gBru5cEVxUuWljfzO62D//QqHBTVbfmmT1eMhrHh1C1QQ18
	 3VFcD3SK9xs3Lom0bddAfIZLoWR3H9Q/f1ReHVELHreXDOaFL9AKYHy3Dgt81zFh0QbH9
	 Px54A3iuikLJG3rXdlYLY2Qblzi0nyslWR6Q6hYqyjKzWqCjE0AjPdr82Fgvx3ySFVwB2
	 AC7KrHJPqxlmg+0FMZv2KEUBJ6lJ1PaoL99+npEnsiGtuWBM8ThhhiQmS9L9teLafxHDq
	 xAPwtSMgkS3BadSEraRmxyFpYMNw3qEd9W/vnCyS6gwooe6uJoEajCr8Jh0wSCqRo2g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797511532;
	bh=9t2Vo2ifBN7ifirNTVZO8fyW9CHDkCxTRdScnB7on9A=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=tOSdfLn4x1OmWYCG5m3paYaUnk9Nv3OPJT/gVGvFluoFGbiN4r1ASWO3FnirUVdFw
	 12G9IWE2wLvodT++ODwYczRNH2k+y7tuVL+mKeiqetJIa4spNiJkhDu5fYCDXRQA39
	 OH2NNY2I8UvF7naPwa072jq4ZksOG36RXdHNovEVwRjASTjO5P3TLJG4bDUbMtsTWG
	 2NqtPBHXnFdQrWD4lekWgtgTbRu844nieu4WzKC/f+blMj81HWG9BbUe3vqGducvp4
	 x4c2wtr3cuDwwSUPx8+8hf3Y3umNQj5uJhYGEoINnT2TXThyNEYWhEwz9LlbNAJIP6
	 IvSEYNaYrx3bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC0C6821DF;
	Thu, 17 Dec 2026 12:45:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BDEAE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:45:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3DCB76068F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:45:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XsMoYIgJWDvU for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:45:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4429760ED8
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
 header.s=selector2 header.b=Y0axxDZI
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4429760ED8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9t2Vo2ifBN7ifirNTVZO8fyW9CHDkCxTRdScnB7on9A=;
 b=Y0axxDZI+dgQOjpjHeNmeG0Ldvy0WC5hYVW546YPfyj91xXIgvfmAWTSisTESwSKsuWMuOd6+nA9nrWGc580vPCDiQBSW0P6WuSO6uNphuy02K1thaNeeASsp6wnmvXEPTov0B+PVo9w6ZxpWKrFaYybOzlaLasNaj4tu1EsVAS3ixiyxS++Zf5TtrB9dsIm/SAIzp5htnvNMGi9/q3l9KHfPFDFxw11IlOpcs/7PbcnMPXAyoXZayixMQB+MsJusB1xoqlxVkjKvUDGarJyN+XIdCoenN8YZbWvOhbn1194/eUw9j/akdokG2dn3UlQZJ/ou4YanZsW0/diXC2u9Q==
Received: from PAZP264CA0118.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1ef::23)
 by AS4PR10MB5821.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:510::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:45:18 +0000
Received: from AM7PEPF00000054.EURPRD83.prod.outlook.com
 (2603:10a6:102:1ef:cafe::3b) by PAZP264CA0118.outlook.office365.com
 (2603:10a6:102:1ef::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:45:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM7PEPF00000054.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 12:45:17 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 13:46:51 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 13:45:16 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH 0/2] Update partitions in flash0 and nand for FWU on
 stm32mp157c-ev1-u-boot
Date: Thu, 17 Dec 2026 13:45:12 +0100
Message-ID: <20261217-ostub-1906-v1-0-5604f12c9584@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFjZI2sC/yXMQQqAIBBA0avErBNUKLGrRAu1saZFhVMRRHfPa
 vkW/1/AmAgZmuKChAcxLXOGKgsIo5sHFNRng5a6VloZsfC2e6GsrEWw2lkXqmhkDzlYE0Y6v1n
 b/ebdTxi29wD3/QBgPebwbgAAAA==
X-Change-ID: 20261217-ostub-1906-c92a9ac5f70d
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, "Kamil
 Lulko" <kamil.lulko@gmail.com>, Dillon Min <dillon.minfei@gmail.com>, "Marek
 Vasut" <marek.vasut+renesas@mailbox.org>, Patrice Chotard
 <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000054:EE_|AS4PR10MB5821:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ab1526e-1cd0-4307-d3b9-08df5c3b9ac8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|11063799006|56012099006|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6RjTPUJsMrKVd+9OobOuT336nTDTJpcqJeS90BC2YLXeWFdB5pVyGoSxoVDTdfq/rPKKXOaXMHXbOtSD1+htqJNP0mF19JzxNgUNZyif3mmnev4GLpffY+bqaf0/Bnj0G5xQBFuYSqzyQy1AFfhc7BMmmkXMbE65kf4vnto+jOD3HCIOeFvS4Mne5vXR/VIwK59VMujxbCPTiWwtX0ioemyyueMujQxrMQxyWkpky7ZASYdkEbwzJGXQpAP6YVg44JT66oHKAbIMSyRSSuKO3PW41mjHs0Y2wqJPuGpqjDbtI8KtswApi3F4Sp2DFLQJofDzl+g5wdKNxlcWC2t3blMiguLFtj6ubW14smTWLx9L+JC54mnJlGVFUwu3+88soyFux+Mx/22yPVWMN/4NGzQh+cC668B5x7LUR5y3X/RN3kmi5W1s89+t9cKkpc5pIePIKjH852a4J0uUCGC2IyCgokLDcKNqf6rwlepAK2k+1+7ydLuPxssiiF6Lyy6qLhBc78mFEtDvddpnW3gePHUOi+cHx0SpUTystdDCNblYlaIvdc6W19zJ9sYHYALqc25tLIkjeY0ci+/IJyuOaJLvdiVcHqAMk4FYrzdAT5D66I9WC8CcYMWYoxW0JcFH+l1ay6G9TlILIbBitBBbktjadQ2JGrwvrtMarP1BqRj4+oQEhbwr/m0I0PpHa1px7gnW2JLQ0oPwEEvmLgXYUA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(11063799006)(56012099006)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +Mj/SOwKDkzx4agXDitO+t1/AySaSlnzR8/USnxXpDyeruIN0AyFD3sAnTI4BO343xliBMWyDnuzkWSARSj9jlUmXNlmPtDhOXdxRb6qNiO+vrGagClkf/J70jbkIcgGRer2bo6JgUEl2ukFEYljeX0qwiw9W9M8uBniT7nHcaxsO/JhsUFsfolvkQoJO8CF3hgt24FNkPzv0uzWoXw/IhWkILAKiqwb7YkpPmpa/6vXAsPKzNRgmBxXzPD62MLLPwZqpbyHf4/2gt4KkX5z8BBEgrtfQyie9O7tT7QK2TpHyIY3RFgenFR5EEeouSUWXSA9fRJGL5n107QF1OqbD//w64DPDvLCh652oM8zQ5feqke4XaMyDmB56fYJvGqQEYOZ/epif8Q46sNBP5Wx0O2sTGEnSpx7nuyFHM0pS09wB7FumLVGEl/nXBR3rBY9
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:45:17.8754 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ab1526e-1cd0-4307-d3b9-08df5c3b9ac8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM7PEPF00000054.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5821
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

- Add metadata1/metadata2 partitions in flash0 and nand partitions
for stm32mp157c-ev1-u-boot in order to support FWU.
- Update stm32mp1 doc board accordingly.	

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Patrice Chotard (2):
      arm: dts: stm32: Update partitions in flash0 and nand for stm32mp157c-ev1-u-boot
      doc: Update stm32mp1 board documentation for FWU partition

 arch/arm/dts/stm32mp157c-ev1-u-boot.dtsi | 54 +++++++++++++++++++++++++-------
 doc/board/st/stm32mp1.rst                | 25 ++++++++++++++-
 2 files changed, 67 insertions(+), 12 deletions(-)
---
base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
change-id: 20261217-ostub-1906-c92a9ac5f70d

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

