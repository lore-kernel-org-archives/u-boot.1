Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443CC606A332
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 08:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IrcbieE6;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=n9ldkJUG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19E9D822D8;
	Fri, 18 Dec 2026 08:45:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CkfGg0da9_4K; Fri, 18 Dec 2026 08:45:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43003822CF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797583525;
	b=jxaTFLzbjciBlgeVmAWnP4HLhWMZK/16YBJGkJePymPVv9Ein5DJyk90qcWbXgQxH9sA
	 /8mMy29PNRJ7xProzDe4H5VhkP9iLMs1F5lYapHh/EJrG0fcJAtN0qnT9O63X/fyPHeOo
	 FPZ+e6cLG9pNR0STq52QFSLC3kT/NRPu5U9437N+MyRoCLjnRHGy4xdkzxurl9xN3uWu9
	 tiRv8AjaqeA7GHqqO84C4DfHtzBJ+er//G+fD5nPshdrf95jHoDfzvMPHSuSh+4KT1MHk
	 VLczGx53IO+xyDauxk95eS8lYsv/HUaZhw5IIl4Ql+7ZYD9xfu+e2oddNcNLtNPF47A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797583525;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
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
	bh=AnAQJwriJs/tKVEljtLWK/YNHEOFkBWfwt+sETzsCn4=;
	b=qes7IUfPc50UYJBfF/q3ln0GuOKDtckzvqW/+xOTvGSs4nQm7S0CrhwPa3yyK8FLfZzl
	 x+hX2CM19CO0vTXm8OTG86eT2fhgqY7x3x+CHygVkyF+Sp3KJ9q3vNuK4K4Z+VAKKV4NT
	 T1bd+DW8lJ7LCBEMD9dOcTj4FYxDCu4KqQXnM5aNXPABHDe+xTc8Ehac5A6UWxE/DcLQQ
	 IN4n6Cn8Z0/UfGTrAg3fu3qlRSkBttHIVDytPaYacUhSP+vDFuVqevbC7Dr4pf/paPWJW
	 vipa5jIZBFoBzfVg3VdJEhBfqk2Lq+RKzze9Hzv9hk1m8gWsAFt9sDGAdIkqYHuhw1g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=n9ldkJUG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797583525;
	bh=AnAQJwriJs/tKVEljtLWK/YNHEOFkBWfwt+sETzsCn4=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=IrcbieE6RJtX04v1wwoyakOAfUYyax8GMWcdDA8O9QAN3bDHvsRVwzMgtSbXZpJ2u
	 l6fLeu/wvYM1nUwMKSKgfi5+hYE9TBJH7/kauDly1Eb37ZbLys4J8G9uuPlFUr7NCu
	 6yc0FRtDfQSP16GvVb3Ysvzfi9j1LkS/t2a/PVEKKtUBr4o4yktghfnJWhWD7AJkqE
	 hB397su8LVPcaYtg8EIdfFEXBOBRkAE6+mF6PEfprcoZNBsFiX6Zfd043x+esp+oh0
	 2GcUykqK75qez9ydfv1hSH6Dl7bwHF1pC5cB15dlIzDzSrV3PFo9cMC5Gceg2tk1Pu
	 Snzi07eicW3gA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43003822CF;
	Fri, 18 Dec 2026 08:45:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 18779C6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:45:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F1BEE822E1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:45:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QPDyw9bP3VSO for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 08:45:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 37B92822D8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=n9ldkJUG
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 37B92822D8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AnAQJwriJs/tKVEljtLWK/YNHEOFkBWfwt+sETzsCn4=;
 b=n9ldkJUGzpnSnlDVFJCFwGxpFpQSF67uR4JKt5TDBYivsYNTKihrP8xK29rKuS3pvPwO+p3DBKzOu6YMVIcmv0VknTuCkwtNc08U9DFA0liOJj7ndWCP2enNoHf0HlGyszkd158XXyeLqNjkwA8RxSB8GEY2pd0VyMama6I/c7vuw0T4JDwngEAz0icea2bfcaS1KCU9rJ343nSG5MnW0JvUx1YXPSxiUcRkgXzXpI9uUdaqlA55/cIYyyxlNMhn2SVeo+e4wZIZtrwWXyTVVaAaMvzESW/cImBPJzor1kEP8EGSIWnCWubyvvf7JiZy5m7ObEdgMpAcL9UQQFGxRA==
Received: from BE1P281CA0337.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:7d::14)
 by AMBPR10MB9884.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:760::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 08:45:16 +0000
Received: from WA1PEPF000099D3.eurprd04.prod.outlook.com
 (2603:10a6:b10:7d:cafe::2e) by BE1P281CA0337.outlook.office365.com
 (2603:10a6:b10:7d::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 18
 Dec 2026 08:45:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 WA1PEPF000099D3.mail.protection.outlook.com (10.167.242.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 08:45:16 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:46:50 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:45:14 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Fri, 18 Dec 2026 09:45:08 +0100
Subject: [PATCH v2] spi: stm32_qspi: Fix AARCH64 compilation warning
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261218-upstream_qspi_ospi_fixes-v2-1-acb9205e5545@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAJPyJGsC/42N0QqDMAxFf0XyvIpt2Zx72n8MEe3izEDrmiob0
 n9f635gBAKHnJu7AaMjZLhkGzhciclOEdQhAzO00wMF3SODKtRJKlmKZWbvsB2bF8/U2LR6eiO
 LaByxLLTG8gwxPjvcDzF9q3/MS/dE49O/ZAzE3rrP3r3K5P1Rs0oRR5lKFpXGrjXX3jLn7HNjR
 6hDCF89fTdw1AAAAA==
X-Change-ID: 20261217-upstream_qspi_ospi_fixes-2025e7033e78
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF000099D3:EE_|AMBPR10MB9884:EE_
X-MS-Office365-Filtering-Correlation-Id: 50105fb5-7b35-4c09-cba8-08df5ce33d45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|36860700016|82310400026|1800799024|11063799006|261009223027099003|13003099007|18002099003|261028144727099003|261021123027099003|261102123227099003|56012099006|261021121427099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Q7eFoLUNPLrOmKtj5srhRTV/67MiRnimSe14Boln3WLI4GVqpJ/Z1NMLzO18Puo3AnUVf7U1g51ebSIwvD7bf75B+JOToiO8qFN9hSRvtNcARYBIdPrZyUWhVM/qcHvhRImX8R+69Pn+d03ncOO7vMOtiStDXeqfmqnYXh1YQkeU7XP21mwG1lPBcb22NTn0KzNbz7+nv2eZso1Vi/jPy2vSBLdm6vvckCwLSveAZYHrB6SDob6EF4/pAM4Fv1Fb5IHhm0DxcPMFHKBGhJXDJS2ub4OMr5r1v3pIOJV3J6JuR9Abx4A8iUoWKh90JzwII6OPYoY+L8CZUeWYlQm7JoIOLEPbeBnPJJTuIqn4XavNgccX74Ny0tcYqbCis3dQraz2/UjVKujA0mwltjWkJA4AJIvG4wgGHAqqOh15eevMuvGPCjdSjGoPjWT4MwYrMQXZPUwlAmvaZj9We7j/kXD5AzRmkR/iQdd7s5s7UQzimYDzcagAnb0mZS7TFlv9WC7DJPdTfXzUSaiED4aOpL2y4hetn+6ztx76UdenhSSTQzcutt4hvpPcmD9S/OcCX70O+l+w2hCdhOtH/zj9Ckxzqw19BJkR7i1JEgPSqju8si1DEpZEW24kyEmYpEUvDvWcJ4HCuiH8wUxLyRwZMQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(36860700016)(82310400026)(1800799024)(11063799006)(261009223027099003)(13003099007)(18002099003)(261028144727099003)(261021123027099003)(261102123227099003)(56012099006)(261021121427099003)(261026140227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: C0gqA0fWvaAMXL9iHiMhw9b7U0xtW6/DqKh2lOF0cLqaAV/G7VlhsBYu7kgQVpnn3kpu6iD88nzDbpRXq1PbKwwwdtgVcGq3joMtjgeO7g+lRUp9k6OE6ZwFDU8Uz4h9s7S11dsbAXHyov8yi6qV7TpCUOqX+VBjKx5aOIu2hYyFFQMbKDYh7h3NwFteGdVsdMiKsRe4YwjEu/XqPMM0SznR1P3jQAuXThcZPp60NOVFmHHhzJ69EVuZuIC0sXtNmkYCI0Klv5D+GWJE+W/oX1xAwC00YWB/wpEU6PpM6HF6BhuBjPvQPRRkEnaWqgq0pd8DgZUxyf9OOG6ydF30iNn7Bt4fqt6KV1495TUglyfqqgkPkLSo+FiMFZPCCOcrSaGHBlW2A/olQn73pv0j4mH0VB3FosOnXX/J22b9HlgN5tjfBWcd382IZsP70mPH
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:45:16.4078 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 50105fb5-7b35-4c09-cba8-08df5ce33d45
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099D3.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB9884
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

Fix the following warning when building with AARCH64 defconfig :

../drivers/spi/stm32_qspi.c:387:22: warning: format ‘%lx’ expects
 argument of type ‘long unsigned int’, but argument 4 has type
‘resource_size_t’ {aka ‘long long unsigned int’} [-Wformat=]

  387 |    dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%lx>\n",
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  388 |            priv->regs, priv->mm_base, priv->mm_size);
      |                                       ~~~~~~~~~~~~~
      |                                           |
      |                                           resource_size_t
                                          {aka long long unsigned int}

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Changes in v2:
- Make usage of type specifier %pa.
- Link to v1: https://patch.msgid.link/20261217-upstream_qspi_ospi_fixes-v1-1-12c91093ebac@foss.st.com

To: uboot-stm32@st-md-mailman.stormreply.com
To: u-boot@lists.u-boot-project.org
Cc: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Tom Rini <trini@konsulko.com>
---
 drivers/spi/stm32_qspi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/stm32_qspi.c b/drivers/spi/stm32_qspi.c
index a02e0999ccb..547168be90d 100644
--- a/drivers/spi/stm32_qspi.c
+++ b/drivers/spi/stm32_qspi.c
@@ -384,8 +384,8 @@ static int stm32_qspi_probe(struct udevice *bus)
 	if (priv->mm_size > STM32_QSPI_MAX_MMAP_SZ)
 		return -EINVAL;
 
-	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%lx>\n",
-		priv->regs, priv->mm_base, priv->mm_size);
+	dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<%pa>\n",
+		priv->regs, priv->mm_base, &priv->mm_size);
 
 	ret = clk_get_by_index(bus, 0, &clk);
 	if (ret < 0)

---
base-commit: b77681c0951af464cdbeac0e6d9d77f6530dcbd0
change-id: 20261217-upstream_qspi_ospi_fixes-2025e7033e78

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

