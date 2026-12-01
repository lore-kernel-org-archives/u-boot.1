Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102EA606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 10:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I9z9Dusl;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=AgnpBmpr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA2F640497;
	Tue,  1 Dec 2026 10:52:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TJOxZ5abhQBJ; Tue,  1 Dec 2026 10:52:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 329BD40587
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796122370;
	b=ctqCcZPdlW+cxMCtNUpZewRfkfVUv0L5i8sGez7wJS9smxnK0VMoB1vmB6mq8LG9H0N+
	 uhEaYElyoGQ7YPQBCph1iypKgSD5X9bOlm8WxOfrYu/BXVhk+vGnIry+yoqrGaoc251y/
	 xUR2gn2MDf6PMoXCIqf99aljmdqsYWR2vNyqK1USK8bciQpd3xaGc1hzW5Bab7X01gZZ/
	 Xye+DeCoFjDm0nMfckOCEYtKa8xjhN/TYphHMfmmpHm3nGrat3oZNCrmY7SQaRGk/o+IV
	 OfJv17bvx/c8HqYH6IPDgGRJ6vZ7jlgvfdPXAu+3YIrfSeRzcbfMPm/+MA3eq4Gyfkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122370;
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
	bh=9gHZTb72/+FhDzVL7Q94kNJsgAlEynX/g7n/umNes1I=;
	b=gUVy/MfbaUBwq++/VXOzpN+tqH8sORr5za6ECUEsJ4I9hdf42ltaBMs4itnba9w+xWte
	 AyCcTfpQcfujc2PKPUy7c+MXZk+DiESIeKn6rjnuJa7RIrBRwWAm7XdWEsWrjiTvU4xRa
	 nJXExe89wdtZ6n/e+OunGIrbDx0M87Y/vvtzKKW8UingafQjBaGSm4ssTGRb5FeS/m6v8
	 nKaBrOE5kN4unhYsUKQ84Ai+k12JX3j5AtzqhR8acSwsWUtj0Zzqe2bwyu+IhkkFjHK2J
	 RIAALTSeOfjMW/wBDjfl2SsO4NepCSSNY8RL9BZh55zliv6z5hRIuSfIqkhBhqzDVOg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796122370;
	bh=9gHZTb72/+FhDzVL7Q94kNJsgAlEynX/g7n/umNes1I=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I9z9DuslZypfvirI6h+gVm87PzdZB1w2Cc1lJmGxE2JQJ8iH3PGXcDSaaX6qrvJbB
	 G6DcfZ9s6wK26I+USL9NNMJ4nsU4ynp69+ZFsogeo1pxzTcZQNo6/dPoxVx8vCEncd
	 s4/ELUfa0ePzxn2ar0mW5vW51k3v0gn+9TdWZRjDFIfJ9w/tv/EyqpIuKEUgcL4sdq
	 cpC2v68ejHckGChUwdbBveanfngpmNRmVU6UksT7YRp9jbb/5yM0psge7lkfkGRj+E
	 wPjic0StHmDsZIYxsXc/8b+ejpQyBUgynxICEY4bZOo78LtFPJzk9p8Tz7wLGYbngt
	 ysBS+xdo8ODCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 329BD40587;
	Tue,  1 Dec 2026 10:52:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D0CA21184
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C2DB0400B5
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uiPeGGr4LbJD for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 10:52:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BA25D40024
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=antonio.borneo@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=AgnpBmpr
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BA25D40024
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9gHZTb72/+FhDzVL7Q94kNJsgAlEynX/g7n/umNes1I=;
 b=AgnpBmprTGKzLAYj+Nn9IOy0mOyBGRnUaTJHuaVgyOMRQf5m2aL/aS6BsRdoxUWW9JEdD2gw4PSn8CLffXaGXOfv/1gkoyq6GeTvBpddzHbYftRl0i33Ayp1MjBLSl4Wwm4Yfyt+kOsvhNnjSmh8RxQQh7tglBAI2S2Gjx83cKjvEGDdUZtuSV+FVjWbzKwa69psVFA9XqoTeWHOETfRgz5OntHjCCukCGxjZNmEJIgAbtgdqFfh63K2sJiY8MIj6AbwYzMrJAPMWN9nEHlPnxibHXdtW14PbSnPPxGKsyLm3pDz3w1iHONrm5NIChfUYDp+hlDa/WjyH15D232ppA==
Received: from DB8P191CA0006.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:130::16)
 by AS1PR10MB5142.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4ac::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Tue, 1 Dec 2026
 10:52:36 +0000
Received: from DU2PEPF00028D03.eurprd03.prod.outlook.com
 (2603:10a6:10:130:cafe::2e) by DB8P191CA0006.outlook.office365.com
 (2603:10a6:10:130::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 10:52:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D03.mail.protection.outlook.com (10.167.242.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 10:52:36 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 11:53:36 +0100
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
Subject: [PATCH v2 3/3] ARM: dts: stm32: set noautostart to iwdg2 in
 stm32mp157c-ed1-u-boot
Date: Tue, 1 Dec 2026 11:52:26 +0100
Message-ID: <20261201105226.1734697-4-antonio.borneo@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D03:EE_|AS1PR10MB5142:EE_
X-MS-Office365-Filtering-Correlation-Id: 8cd3265a-e77e-42b3-6820-08df4f9935ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|36860700016|1800799024|82310400026|56012099006|11063799006|10067099003|261009223027099003|261026121527099003|261102123227099003|261021121427099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: +kxwW3RFNgoLGpOYB8K6yFwHwQ1SuJBhjgrmKquBasDQIO9Uy2xtay9Z7gKgb3cCh0cSMyzIq4VtFDGoJggjOfxVSN84AcXI3jOY0eqNVELOv0SeRgZfXDjrGiNLOinSnZPHTZZtCpYUC6t3dq9Q4Fp77dZ1Uy/1ufR+SW/aYu7wwDdNfcH5S7unBB4m1UfwqTDXhw/ipRRwv3GXav1DZf6frfTpBH/G5Q9X4jpaw2aGGiD1ffXQUOxnFj90CYNEt/MsUfHvwJC0++5PGPz6zh27rqY1UPgUZSSoD76ih3+tcrHshhYt1VvIkgJHJe4H3FK+wObmmYwz/e1VpKPCLoSd3qYnfbFusUGocMTVVYkmtJv8eomGV+YJ2V6wXMOIWahkPNn4KOtWRhX5S5mxhfHeTCMtwo4cCM3OKCUrvFH0/tgxdi4TuBjA5GHpkb3MFdF5QrPI5qxhezbDKMybCnzBWELBBoOeXAkJeFmEH2lykdZudlD6S8vGjtqixMgf0AMoZKpOYxNLtxfIzlDoj773gZyG31YBNomlHw12PkDID+qhjnyPQ//hYv+1I7ULHAxMmJ2LKnfU7RBhEhCdYB3YPCWd8B5hUAvMwPnr+wrtIJTP0vJgxYlajsWrQrq5kR4Y6810vXajgX6It7UqELMU20ausyMBXHt4a6j2PSoFOAgeM/9GHQHOULK6BOmUKk8wuNKY20PPrdqdx9Oawg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(36860700016)(1800799024)(82310400026)(56012099006)(11063799006)(10067099003)(261009223027099003)(261026121527099003)(261102123227099003)(261021121427099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4KBRlbU5aTjr329rCcbFEVfD12yPqub6PfMV7hvipGVVDOjA1T2vLYh1sAZdDziund/JQ//PX6i7JhsdRcI7C/jasutz/Fa6B0RhcSNsH/YvA1ozx1XWmhCWBmUXrClZTZQxNKC5/zH9Cx4bOAbO1CeZpAUGsNFY40YQsvqA+zEZQMf1Apw6257LuePUx5ui12+Y04A+QwlVQu+E1B51HqPAeF+evhTv/7uJ5UpeVcnHjomKHJ1jIJQirHoKbepWrU7Af3WOqJNskG6XRw6UytU+/ytto2/RxTzsBFMZ6e490urptznJhtfr9xiAmaacqsmJcYZSc+T3qPkkA21/vzS3i2KPlSmLU801D/N+f7Bhs+6IozUQkeNTj+HXbBypxAUQCtRk4YKz/e1ttlTlLteLOPKOSP7V9Yzzf8TmUiUgfA48td/KnpxE7u/6ryVR
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:52:36.2228 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cd3265a-e77e-42b3-6820-08df4f9935ee
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5142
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
 arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi b/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi
index ef97a1184a9..c9f2b2e8d9c 100644
--- a/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi
+++ b/arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi
@@ -72,6 +72,10 @@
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

