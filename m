Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E85560A5BDE
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aUTa8dtU;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=URG6iG1C
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5ECD80FB0;
	Tue, 15 Dec 2026 13:28:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FwNK8-j3_NCk; Tue, 15 Dec 2026 13:28:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 17F7A80FB9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797341316;
	b=XpDb3bPDdzYmou8eaBpkCTQPUMV+GZKrFTxUqxiHEYl9uj3H2uRIjvCpGp9uaCXAUeHp
	 frsGHeK/jeuUu2z27oNgqb1lwKJQ+vDnKkb3uTVQm/lTevV6eJl5VVC+oWe4hDEqUfqct
	 daSbBhv1GZOgfetwUxHjGMqt+DD4NH5GB61oq4toM+SgwlTNuCz0J1vU1Me+Ee4g4zmZr
	 XZutB+s2CWaMxcdof2z7Op34hIjBoisdYu/rA7zjxWDz4RE+//IlzEU3NiCzlfhN6zS5O
	 wY/TlhHP1/eDZEbvkQlKa4uwtatYwGsPTPvPS3AxNErVmeNBLwVZwfW8TbtzN9l7MpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797341316;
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
	bh=eGg/E0dLnmmYIHDWm60kmsMvqNWRTvxxVnz0iNxVFkc=;
	b=ChUG3xH1ZWh69r+tXpmzI44Z004ZWFyEy80RTaOQblcRDEFBVeVz+P/E1RnPg/WW6a8h
	 hax5qUFEo3rQNBUgwzPh17oQHt4bqVSYEc4On0Y0Af/R0zl/uh+WpNPTSKH7bGfE17P1h
	 x7mHnTrkT4LDQXcQD66Zb8ZxSCh2BAYkVWbyAyDpJ471GU03rdX6cxmCj0GW1yyXXeHLN
	 JvqcEYrKfv05roJfZbO3FAWYQjD89s5w3KaoeqxzqhKadt5n/WgqksWmvsLoWTdwV1lFW
	 wd9Lv3HeVD9OdzaC6HDBDN1LlRB6vnf4S1+f1iXW3PM8foh0gg9FdavwmYas6eKiHXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=URG6iG1C;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797341316;
	bh=eGg/E0dLnmmYIHDWm60kmsMvqNWRTvxxVnz0iNxVFkc=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aUTa8dtULAiVNbU9AFycnR2j5Xjk1oHULX9GjaMObyCEeqehnVF/eJ0vfdsphn5Ie
	 +3mbg0h3iM96X4YW04gfoq9LBzPNNqUu9Y87qJpEgz2rA4wbORdVCoFEStLPridrjP
	 cycWFPW2ByH3aXqr2xBn20iKq0yZHm5TzGQaB3ysI8nSKROEDAHt3Kv2ZKe60/g/Zz
	 de1rSsf4jMnUt1Qd2q26SlC00a1HiDljZIqAZ9GzHoCGGFRY0dAjNsKiLLaOQkS3un
	 ExtDaVSMKDJ5iCOuJnrFgPU2mwaF1IEU+CrNruLs4wX95rDnyYA4jOrmcdQ5Ot1HRX
	 lppijRvMps92g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17F7A80FB9;
	Tue, 15 Dec 2026 13:28:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B38A364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:28:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 406DC80F85
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:28:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I05TxDK84xUq for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:28:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 292F380F7F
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
 header.s=selector2 header.b=URG6iG1C
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 292F380F7F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eGg/E0dLnmmYIHDWm60kmsMvqNWRTvxxVnz0iNxVFkc=;
 b=URG6iG1CuPgLi11r3SkQxrj+TxbaAKTPKUX580QInIo64dxwf25MOTugn+0Xg0js91JJOm/WzKv1RMUzAe/owhfHcvqArQFop2n8TTulDxFrK6sxEfcxw++GrN8sknbbYLByb774CEZr3vLeL8uWus8jZhBJcWM9fco6pxrGjjc7LG0rqhFnr0psWnzQTiLJuhmujXvkMlLTt5mVNGVLyf1htKHPC731wxUGp5CfmFe0v50m+kz5mL0tM4qsocqfHlCz4ADzxhMezSQys6QjvtAbinstslukX9RCio0eOjCSM1tPGKZUFv/HFnzlOBquvDvVS+agYCLp7sfyqUWBKg==
Received: from VIUP296CA0120.AUTP296.PROD.OUTLOOK.COM (2603:10a6:800:350::16)
 by DBAPR10MB4123.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:1c8::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 13:28:23 +0000
Received: from MI3PEPF00008489.eurprd02.prod.outlook.com
 (2603:10a6:800:350:cafe::8a) by VIUP296CA0120.outlook.office365.com
 (2603:10a6:800:350::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 13:28:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008489.mail.protection.outlook.com (10.167.240.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 13:28:22 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 14:29:56 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 14:28:22 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 15 Dec 2026 14:28:19 +0100
Subject: [PATCH v3] doc: add board documentation for stm32mp2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261215-upstream_stm32mp2_doc-v3-1-1b69900770ea@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAHJAIWsC/4WNzQ6CMBAGX4X0bEl/oFhPvocxBEqRmkBJtzQaw
 rvb4kUPxssmk3w7syLQzmhAp2xFTgcDxk4R+CFDamimm8ami4wYYYLGg5cZvNPNWIMfORtnVnd
 WYSJFUwihpJYKxd/Z6d48du/l+mZY2rtWPsnSYjDgrXvu4UDT7l8jUExxRY6yahWpqJDn3gLk4
 HNlR5QqgX14aPnLw6KnFVJxxgUhRfnt2bbtBQE6KCMWAQAA
X-Change-ID: 20261202-upstream_stm32mp2_doc-096a466c9e9c
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Kamil Lulko <kamil.lulko@gmail.com>, Dillon Min
 <dillon.minfei@gmail.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008489:EE_|DBAPR10MB4123:EE_
X-MS-Office365-Filtering-Correlation-Id: 6dcaa793-13ba-48fb-7d6f-08df5aaf4abc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|82310400026|36860700016|1800799024|11063799006|6133799003|261009223027099003|3023799007|13003099007|18002099003|56012099006|261021135927099003|261102130727099003|261102124527099003|261022075727099003|261022105027099003|261022115727099003|261022113327099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 741l6qgvikLQiC7E1Jyy30F02OYywQkwwCTxzn6lyGIgSgI/cKmwZ92VJU5LG6Jlj24FoBiCBciKM8QxS9QE06KZbSLZulCRoGnHoQ8Ar1d6a2UXCnxvI9P2P37nla6hjJuHlfOV4RugUJk4uDkXbt+CFn4gGVhit5an5MkeUnecpIkE4Hgu8ubcQ7Tg2mo07nfzJcttWzyldqMcCf23rM0MebEHaCfLz4dg0n16LnBKbkW1iIlAxfqikLZSxueFMT4BATfAFiLYJ2L1X7c9/DIa6O4zLEDerHIo6Pcf710TRLtmtFXqg6aB73QeymEsL1M5H+6ZLFRHeWXZKNOOvM4uAyV0/GzZ8On47uxGHlR4UeR2rRZWIGTpxOMPIEFeekNWhobd6mh2nN/9qvC8gz2NHXFnJc9XdVAuhVv9FpD7eQKgRutAnMeAyva7ObX3Q61XEqNFHu8sYZeLZ6Y7aHFyz3dezLiAsXP+pNKyXlT9fap99Z7FT/zwHhttp24r61e/pqIG2umeXfhU0g8LE8Rdy7pbwcHXm3sh4n9k0ZUbmoRAOKleh3cpvwstLI6ecbQnGd5zN5E3VepdteOY2R2l/Cc/SnsDx3B18Mo890VFrEUMJj1HZX6RqPloIWfVlgUvHrVWtxLsTI0GqzwatA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(82310400026)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(56012099006)(261021135927099003)(261102130727099003)(261102124527099003)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cyTh8GaIomUaxXFKD6HOs8UFcXdXa9mHLfPXKNADigBmFFOFeo5T1ZPAab4vinT5fO47drJt5wUaJK5hJ9sggj5r78a0LsMxgQSKIJ6NahyGGNjQrqRblUcdQhiT5yS75ls28WnwfP/Tda05inpf35SF7eQAQABYZ7EgClMJPU8/q8Q1rmU8W83VVK1uZibwtGmj93BcdJIxjwCblAKA7b0ox6xfpVmir1BbdIl7f/+MBaCxXYuN6GaUTyvjbA8ZNcdb+IBSoNAfAM/y47XdGB6VJwhrpg8ka5SNBTP1oH38RwQcqOMo3oEaQ8WoCMRT+bGTZi8S4Ja0deVyYbrzaEkbDEdjFH4WrR7+rkrc+ADK7llnhOaRz5KYigXA9VJt/L+NwcYdI/DEmVdAIA/H6eK+wVjfe9exwqNBzB/xbeXSbIoBJ4hYIIsveaJoMiU3
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:28:22.9152 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6dcaa793-13ba-48fb-7d6f-08df5aaf4abc
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008489.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR10MB4123
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add stm32mp2 board documentation

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Changes in v3:
- Update DFU alt settings list.
- Link to v2: https://patch.msgid.link/20261215-upstream_stm32mp2_doc-v2-1-b69c32360045@foss.st.com

Changes in v2:
- Set USB controller to OTG DWC3 instead of USB_STM32_USBH.
- Update toochain path
- Link to v1: https://patch.msgid.link/20261202-upstream_stm32mp2_doc-v1-1-70897bc07169@foss.st.com

To: uboot-stm32@st-md-mailman.stormreply.com
To: u-boot@lists.u-boot-project.org
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Kamil Lulko <kamil.lulko@gmail.com>
Cc: Dillon Min <dillon.minfei@gmail.com>
---
 board/st/stm32mp2/README  |   1 +
 doc/board/st/index.rst    |   1 +
 doc/board/st/stm32mp2.rst | 591 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 593 insertions(+)

diff --git a/board/st/stm32mp2/README b/board/st/stm32mp2/README
new file mode 100644
index 00000000000..b9ec3c965db
--- /dev/null
+++ b/board/st/stm32mp2/README
@@ -0,0 +1 @@
+see doc/board/st/stm32mp2.rst
diff --git a/doc/board/st/index.rst b/doc/board/st/index.rst
index 2a8a4ef3b84..4aece52a079 100644
--- a/doc/board/st/index.rst
+++ b/doc/board/st/index.rst
@@ -8,4 +8,5 @@ STMicroelectronics
 
    st-dt
    stm32mp1
+   stm32mp2
    stm32_MCU
diff --git a/doc/board/st/stm32mp2.rst b/doc/board/st/stm32mp2.rst
new file mode 100644
index 00000000000..7992580d30c
--- /dev/null
+++ b/doc/board/st/stm32mp2.rst
@@ -0,0 +1,591 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+.. sectionauthor:: Patrice Chotard <patrice.chotard@foss.st.com>
+
+STM32MP2xx boards
+=================
+
+This is a quick instruction for setup STMicroelectronics STM32MP2xx boards.
+
+Further information can be found in STMicroelectronics STM32 WIKI_.
+
+Supported devices
+-----------------
+
+U-Boot supports all the STMicroelectronics MPU with the associated boards
+
+ - STMP32MP25x SoCs:
+
+  - STM32MP257
+  - STM32MP255
+  - STM32MP253
+  - STM32MP251
+
+ - STMP32MP23x SoCs:
+
+  - STM32MP235
+  - STM32MP233
+  - STM32MP231
+
+ - STMP32MP21x SoCs:
+
+  - STM32MP215
+  - STM32MP213
+  - STM32MP211
+
+Everything is supported in Linux but U-Boot is limited to the boot device:
+
+ 1. UART
+ 2. SD card/MMC controller (SDMMC)
+ 3. NAND controller (FMC)
+ 4. NOR controller (OSPI)
+ 5. HyperFlash controller (OSPI)
+ 6. USB controller (OTG DWC3)
+ 7. Ethernet controller
+
+And the necessary drivers
+
+ 1. I2C
+ 2. Clock, Reset, Sysreset
+ 3. Fuse (BSEC)
+ 4. OP-TEE
+ 5. ETH
+ 6. USB host
+ 7. WATCHDOG
+ 8. RNG
+ 9. RTC
+
+STM32MP25x
+``````````
+The STM32MP25x is a Cortex-A35 MPU aimed at various applications.
+
+It features:
+
+ - Dual core Cortex-A35 application core (Single on STM32MP251)
+ - 2D/3D image composition with GPU (only on STM32MP255 and STM32MP257)
+ - Standard memories interface support
+ - Standard connectivity, widely inherited from the STM32 MCU family
+ - Comprehensive security support
+ - Cortex M33 coprocessor
+
+Each line comes with a security option (cryptography & secure boot) and
+a Cortex-A frequency option:
+
+ - A : Cortex-A35 @ 1.2 GHz
+ - C : Secure Boot + HW Crypto + Cortex-A35 @ 1.2 GHz
+ - D : Cortex-A35 @ 1.5 GHz
+ - F : Secure Boot + HW Crypto + Cortex-A35 @ 1.5 GHz
+
+Currently the following STMicroelectronics boards are supported:
+
+ + stm32mp257f-dk.dts
+ + stm32mp257f-ev1.dts
+
+The access to reset and clock resources are provided by OP-TEE and the associated SCMI
+services.
+
+More details can be found on WIKI_ dedicated page
+
+STM32MP23x
+``````````
+The STM32MP23x is identical to STM32MP25x but without Cortex M0+.
+
+Currently the following STMicroelectronics board is supported:
+
+ + stm32mp235f-dk.dts
+
+More details can be found on  WIKI_ dedicated page
+
+STM32MP21x
+``````````
+The STM32MP21x is a cost effective single core Cortex-A35 MPU.
+
+Currently the following STMicroelectronics board is supported:
+
+ + stm32mp215f-dk.dts
+
+More details can be found on  WIKI_ dedicated page
+
+Boot Sequences
+--------------
+
+The boot chain is :
+
+- FSBL = **TF-A BL2**
+- Secure monitor = **TF-A BL31**
+- Secure OS = **OP-TEE**
+- SSBL = **U-Boot**
+
+It is the only supported boot chain for STM32MP2xx family.
+
+defconfig_file :
+   + **stm32mp25_defconfig**
+   + **stm32mp23_defconfig**
+   + **stm32mp21_defconfig**
+
+
+TF-A_ and OP-TEE_ are 2 separate projects, with their git repository;
+they are compiled separately.
+
+TF-A_ (BL2) initialize the DDR and loads the next stage binaries from a FIP file:
+   + BL32: a secure monitor BL32 = OP-TEE, performs a full initialization of
+     Secure peripherals and provides service to normal world.
+   + BL33: a non-trusted firmware = U-Boot, running in normal world and uses
+     the secure monitor to access to secure resources.
+   + HW_CONFIG: The hardware configuration file = the U-Boot device tree
+
+Device Tree
+-----------
+
+All the STM32MP2xx boards supported by U-Boot use the same generic board stm32mp2
+which supports all the bootable devices.
+
+Each STMicroelectronics board is only configured with the associated device tree.
+
+STM32MP2xx device Tree Selection
+````````````````````````````````
+The supported device trees for STM32MP2xx are:
+
++ ev1: Evaluation board
+
+   + stm32mp257f-ev1
+
++ dk: Discovery board
+
+   + stm32mp257f-dk
+   + stm32mp235f-dk
+   + stm32mp215f-dk
+
+Build Procedure
+---------------
+
+1. Install the required tools for U-Boot
+
+  * install package needed in U-Boot makefile
+    (libssl-dev, swig, libpython-dev...)
+
+  * install ARMv8 toolchain for 64bit Cortex-A (from Linaro,
+    from SDK for STM32MP25x, or any crosstoolchains from your distribution)
+    (you can use any gcc cross compiler compatible with U-Boot)
+
+2. Set the cross compiler::
+
+   # export CROSS_COMPILE=<path/to/arm64/toolchain/bin/aarch64-none-linux-gnu-
+
+3. Select the output directory (optional)::
+
+   # export KBUILD_OUTPUT=/path/to/output
+
+   for example: use one output directory for each board::
+
+   # export KBUILD_OUTPUT=stm32mp257f-ev1
+   # export KBUILD_OUTPUT=stm32mp257f-dk
+
+   you can build outside of code directory::
+
+   # export KBUILD_OUTPUT=../build/stm32mp25
+
+4. Configure U-Boot::
+
+   # make <defconfig_file>
+
+   with <defconfig_file>: stm32mp25_defconfig
+
+5. Configure the device-tree and build the U-Boot image::
+
+   # make DEVICE_TREE=<name> all
+
+ 6. U-Boot Output files
+
+   In the output directory (selected by KBUILD_OUTPUT),
+   you can found the needed U-Boot files:
+
+     - stm32mp25_defconfig = **u-boot-nodtb.bin** and **u-boot.dtb**
+
+7. TF-A_ compilation
+
+   see OP-TEE_ and TF-A_ documentation for build commands.
+
+   - compile OP-TEE to generate the binary included in FIP
+
+   - after TF-A compilation, the used files are:
+
+     - TF-A_ BL2 => FSBL = **tf-a.stm32**
+
+     - FIP => **fip.bin**
+
+       FIP file includes the 2 files given in arguments of TF-A_ compilation:
+
+      - BL33=u-boot-nodtb.bin
+      - BL33_CFG=u-boot.dtb
+
+     You can also update an existing FIP after U-boot compilation with fiptool,
+     a tool provided by TF-A_::
+
+     # fiptool update --nt-fw u-boot-nodtb.bin --hw-config u-boot.dtb fip-stm32mp257f-ev1.bin
+
+8. The bootloaders files
+
++ The **ROM code** expects FSBL binaries with STM32 image header = tf-a.stm32
+
+According the FSBL / the boot mode:
+
++ **TF-A** expect a FIP binary = fip.bin, including the OS monitor (OP-TEE_) and the
+  U-Boot binary + device tree
+
+Switch Setting for Boot Mode
+----------------------------
+
+You can select the boot mode, on the board with one switch, to select
+the boot pin values = BOOT0, BOOT1, BOOT2, BOOT3
+
+  +-------------+---------+---------+---------+---------+
+  |*Boot Mode*  | *BOOT3* | *BOOT2* | *BOOT1* | *BOOT0* |
+  +=============+=========+=========+=========+=========+
+  | Recovery    |    0    |    0    |    0    |    0    |
+  +-------------+---------+---------+---------+---------+
+  | SD-Card     |    0    |    0    |    0    |    1    |
+  +-------------+---------+---------+---------+---------+
+  | eMMC        |    0    |    0    |    1    |    0    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    0    |    0    |    1    |    1    |
+  +-------------+---------+---------+---------+---------+
+  | SPI-NOR     |    0    |    1    |    0    |    0    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    0    |    1    |    0    |    1    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    0    |    1    |    1    |    0    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    0    |    1    |    1    |    1    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    1    |    0    |    0    |    0    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    1    |    0    |    0    |    1    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    1    |    0    |    1    |    0    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    1    |    0    |    1    |    1    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    1    |    1    |    0    |    0    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    1    |    1    |    0    |    1    |
+  +-------------+---------+---------+---------+---------+
+  | Reserved    |    1    |    1    |    1    |    0    |
+  +-------------+---------+---------+---------+---------+
+  | Recovery    |    1    |    1    |    1    |    1    |
+  +-------------+---------+---------+---------+---------+
+
+- on the STM32MP25x **evaluation board ev1 = MB1936** with the switch SW1
+  (BOOT0, BOOT1, BOOT2, BOOT3)
+- on the STM32MP25x **discovery board dk = MB1605** with the switch SW1
+  (BOOT0, BOOT1 only)
+
+Recovery is a boot from serial link (UART/USB) and it is used with
+STM32CubeProgrammer tool to load executable in RAM and to update the flash
+devices available on the board (HyperFlash/NOR/NAND/eMMC/SD card).
+
+The communication between HOST and board is based on
+
+  - for UARTs : the uart protocol used with all MCU STM32
+  - for USB : based on USB DFU 1.1 (without the ST extensions used on MCU STM32)
+
+Prepare a SD card
+-----------------
+
+The minimal requirements for STMP32MP2xx boot up to U-Boot are:
+
+- GPT partitioning (with gdisk or with sgdisk)
+- 2 fsbl partitions, named "fsbla1" and "fsbla2", size at least 256KiB (2 copies for
+  redundancy)
+- 2 metadata partitions for FIP update support, named "metadata1" and "metadata2",
+  size at least 256KiB (2 copies for redundancy)
+- 2 fip partitions named "fip-a" and "fip-b" for FIP binary
+- 1 environment partition named "u-boot-env"
+
+The 2 fsbl partitions have the same content and are present to guarantee a
+fail-safe update of FSBL; fsbl2 can be omitted if this ROM code feature is
+not required.
+
+Then the minimal GPT partition is:
+
+  +-------+------------+---------+------------------------+
+  | *Num* |   *Name*   | *Size*  | *Content*              |
+  +=======+============+=========+========================+
+  | 1     |   fsbla1   | 256 KiB | TF-A_ BL2 (tf-a.stm32) |
+  +-------+------------+---------+------------------------+
+  | 2     |   fsbla2   | 256 KiB | TF-A_ BL2 (tf-a.stm32) |
+  +-------+------------+---------+------------------------+
+  | 3     | metadata1  | 256 KiB |                        |
+  +-------+------------+---------+------------------------+
+  | 4     | metadata1  | 256 KiB |                        |
+  +-------+------------+---------+------------------------+
+  | 5     |   fip-a    |   4 MiB |       fip.bin          |
+  +-------+------------+---------+------------------------+
+  | 6     |   fip-b    |   4 MiB |       fip.bin          |
+  +-------+------------+---------+------------------------+
+  | 7     | u-boot-env |  512 KiB|                        |
+  +-------+------------+---------+------------------------+
+  | 8     |   <any>    |  <any>  | Rootfs                 |
+  +-------+------------+---------+------------------------+
+
+And the 8th partition (Rootfs) is marked bootable with a file extlinux.conf
+following the Generic Distribution feature (see :doc:`../../develop/distro` for
+use).
+
+The size of fip partition must be enough for the associated binary file,
+4MB is the default value.
+
+According the used card reader select the correct block device
+(for example /dev/sdx or /dev/mmcblk0), in the next example, it is /dev/mmcblk0
+
+For example:
+
+a) remove previous formatting::
+
+    # sgdisk -o /dev/<SD card dev>
+
+b) create minimal image for FIP
+
+   For FIP support in TF-A_::
+
+    # sgdisk --resize-table=128 -a 1 \
+    -n 1:34:545	                -c 1:fsbla1 \
+    -n 2:546:1057		-c 2:fsbla2 \
+    -n 3:1058:1569              -c 3:metadata1 \
+    -n 4:1570:2081		-c 4:metadata2 \
+    -n 5:2082:10273		-c 5:fip-a \
+    -n 6:10274:18465		-c 6:fip-b \
+    -n 7:18466:19489		-c 7:u-boot-env \
+    -n 8:19490:			-c 8:rootfs -A 4:set:2 \
+    -p /dev/<SD card dev>
+
+   With gpt table with 128 entries an the partition 4 marked bootable (bit 2).
+
+c) copy the FSBL (2 times) and SSBL file on the correct partition.
+   in this example in partition 1 to 6::
+
+    # dd if=tf-a.stm32 of=/dev/mmcblk0p1
+    # dd if=tf-a.stm32 of=/dev/mmcblk0p2
+    # dd if=fip.bin of=/dev/mmcblk0p5
+    # dd if=fip.bin of=/dev/mmcblk0p6
+
+To boot from SD card, select BootPinMode = 1 0 0 0 and reset.
+
+Prepare eMMC
+------------
+
+You can use U-Boot to copy binary in eMMC.
+
+In the next example, you need to boot from SD card and the images
+(tf-a.stm32, metadata, fip.bin, u-boot.img are presents on SD card
+(mmc 0) in ext4 partition 4 (bootfs)
+
+To boot from SD card, select BootPinMode = 1 0 0 0 and reset.
+
+Then you update the eMMC with the next U-Boot command :
+
+a) prepare GPT on eMMC,
+   example with 3 partitions, fip, bootfs and roots::
+
+    # setenv emmc_part "name==metadata1,size=256KiB;name=metada2,size=256KiB;name=fip-a,size=4MiB;name=fip-b,size=4MiB;name=bootfs,type=linux,bootable,size=64MiB;name=rootfs,type=linux,size=512"
+    # gpt write mmc 1 ${emmc_part}
+
+b) copy FSBL ( TF-A_ ) in first eMMC boot partition::
+
+    # ext4load mmc 0:4 0xC0000000 tf-a.stm32
+
+    # mmc dev 1
+    # mmc partconf 1 1 1 1
+    # mmc write ${fileaddr} 0 200
+    # mmc partconf 1 1 1 0
+
+c) copy SSBL ( FIP ) in fip-a GPT partition of eMMC::
+
+    # ext4load mmc 0:4 0xC0000000 fip.bin
+
+    # mmc dev 1
+    # part start mmc 1 fip-a partstart
+    # mmc write ${fileaddr} ${partstart} ${filesize}
+
+To boot from eMMC, select BootPinMode = 0 0 1 0 and reset.
+
+Coprocessor firmware on STM32MP2xx
+----------------------------------
+
+U-Boot can boot the coprocessor before the kernel (coprocessor early boot) by using rproc commands (update the bootcmd)
+
+   Configurations::
+
+	# env set name_copro "rproc-m33-fw_sign.bin"
+	# env set dev_copro 0
+	# env set loadaddr_copro ${kernel_addr_r}
+
+   Load binary from bootfs partition on SD card (mmc 0)::
+
+	# load mmc 0#bootfs ${loadaddr_copro} ${name_copro}
+
+   => ${filesize} variable is updated with the size of the loaded file.
+
+   Start M33 firmware with remote proc command::
+
+	# rproc init
+	# rproc load ${dev_copro} ${loadaddr_copro} ${filesize}
+	# rproc start ${dev_copro}"0
+
+DFU support
+-----------
+
+The DFU is supported on ST board.
+
+The env variable dfu_alt_info is automatically build, and all
+the memory present on the ST boards are exported.
+
+The dfu mode is started by the command::
+
+  STM32MP> dfu 0
+
+On EV1 board, booting from SD card::
+
+  STM32MP> dfu 0 list
+  DFU alt settings list:
+
+dev: RAM alt: 0 name: uImage layout: RAM_ADDR
+dev: RAM alt: 1 name: devicetree.dtb layout: RAM_ADDR
+dev: RAM alt: 2 name: uramdisk.image.gz layout: RAM_ADDR
+dev: eMMC alt: 3 name: mmc0_fsbla1 layout: RAW_ADDR
+dev: eMMC alt: 4 name: mmc0_fsbla2 layout: RAW_ADDR
+dev: eMMC alt: 5 name: mmc0_metadata1 layout: RAW_ADDR
+dev: eMMC alt: 6 name: mmc0_metadata2 layout: RAW_ADDR
+dev: eMMC alt: 7 name: mmc0_fip-a layout: RAW_ADDR
+dev: eMMC alt: 8 name: mmc0_fip-b layout: RAW_ADDR
+dev: eMMC alt: 9 name: mmc0_u-boot-env layout: RAW_ADDR
+dev: eMMC alt: 10 name: mmc0_bootfs layout: RAW_ADDR
+dev: eMMC alt: 11 name: mmc0_rootfs layout: RAW_ADDR
+dev: eMMC alt: 12 name: mmc0_shrink layout: RAW_ADDR
+dev: eMMC alt: 13 name: mmc1_boot1 layout: RAW_ADDR
+dev: eMMC alt: 14 name: mmc1_boot2 layout: RAW_ADDR
+dev: eMMC alt: 15 name: mmc1_metadata1 layout: RAW_ADDR
+dev: eMMC alt: 16 name: mmc1_metadata2 layout: RAW_ADDR
+dev: eMMC alt: 17 name: mmc1_fip-a layout: RAW_ADDR
+dev: eMMC alt: 18 name: mmc1_fip-b layout: RAW_ADDR
+dev: eMMC alt: 19 name: mmc1_u-boot-env layout: RAW_ADDR
+dev: eMMC alt: 20 name: mmc1_bootfs layout: RAW_ADDR
+dev: eMMC alt: 21 name: mmc1_vendorfs layout: RAW_ADDR
+dev: eMMC alt: 22 name: mmc1_rootfs layout: RAW_ADDR
+dev: eMMC alt: 23 name: mmc1_userfs layout: RAW_ADDR
+dev: MTD alt: 24 name: nor1 layout: RAW_ADDR
+dev: MTD alt: 25 name: nor1_fsbla1 layout: RAW_ADDR
+dev: MTD alt: 26 name: nor1_fsbla2 layout: RAW_ADDR
+dev: MTD alt: 27 name: nor1_metadata1 layout: RAW_ADDR
+dev: MTD alt: 28 name: nor1_metadata2 layout: RAW_ADDR
+dev: MTD alt: 29 name: nor1_fip-a layout: RAW_ADDR
+dev: MTD alt: 30 name: nor1_fip-b layout: RAW_ADDR
+dev: MTD alt: 31 name: nor1_u-boot-env layout: RAW_ADDR
+dev: MTD alt: 32 name: nor1_nor-user layout: RAW_ADDR
+dev: VIRT alt: 33 name: OTP layout: RAW_ADDR
+
+All the supported device are exported for dfu-util tool::
+
+  $> dfu-util -l
+
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=33, name="OTP", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=32, name="nor1_nor-user", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=31, name="nor1_u-boot-env", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=30, name="nor1_fip-b", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=29, name="nor1_fip-a", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=28, name="nor1_metadata2", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=27, name="nor1_metadata1", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=26, name="nor1_fsbla2", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=25, name="nor1_fsbla1", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=24, name="nor1", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=23, name="mmc1_userfs", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=22, name="mmc1_rootfs", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=21, name="mmc1_vendorfs", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=20, name="mmc1_bootfs", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=19, name="mmc1_u-boot-env", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=18, name="mmc1_fip-b", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=17, name="mmc1_fip-a", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=16, name="mmc1_metadata2", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=15, name="mmc1_metadata1", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=14, name="mmc1_boot2", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=13, name="mmc1_boot1", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=12, name="mmc0_shrink", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=11, name="mmc0_rootfs", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=10, name="mmc0_bootfs", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=9, name="mmc0_u-boot-env", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=8, name="mmc0_fip-b", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=7, name="mmc0_fip-a", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=6, name="mmc0_metadata2", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=5, name="mmc0_metadata1", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=4, name="mmc0_fsbla2", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=3, name="mmc0_fsbla1", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=2, name="uramdisk.image.gz", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=1, name="devicetree.dtb", serial="002E002F4636500600373253"
+  Found DFU: [0483:df11] ver=0200, devnum=40, cfg=1, intf=0, path="3-3.3.4.2", alt=0, name="uImage", serial="002E002F4636500600373253"
+
+You can update the boot device:
+
+- SD card (mmc0)::
+
+  $> dfu-util -d 0483:df11 -a 3 -D tf-a-stm32mp257f-ev1.stm32
+  $> dfu-util -d 0483:df11 -a 4 -D tf-a-stm32mp257f-ev1.stm32
+  $> dfu-util -d 0483:df11 -a 5 -D fip-stm32mp257f-ev1.bin
+  $> dfu-util -d 0483:df11 -a 10 -D st-image-bootfs-openstlinux-weston-stm32mp2.ext4
+  $> dfu-util -d 0483:df11 -a 11 -D st-image-vendorfs-openstlinux-weston-stm32mp2.ext4
+  $> dfu-util -d 0483:df11 -a 12 -D st-image-weston-openstlinux-weston-stm32mp2.ext4
+  $> dfu-util -d 0483:df11 -a 13 -D st-image-userfs-openstlinux-weston-stm32mp2.ext4
+
+- EMMC (mmc1)::
+
+  $> dfu-util -d 0483:df11 -a 14 -D tf-a-stm32mp257f-ev1.stm32
+  $> dfu-util -d 0483:df11 -a 15 -D tf-a-stm32mp257f-ev1.stm32
+  $> dfu-util -d 0483:df11 -a 16 -D fip-stm32mp257f-ev1.bin
+  $> dfu-util -d 0483:df11 -a 17 -D st-image-bootfs-openstlinux-weston-stm32mp2.ext4
+  $> dfu-util -d 0483:df11 -a 18 -D st-image-vendorfs-openstlinux-weston-stm32mp2.ext4
+  $> dfu-util -d 0483:df11 -a 19 -D st-image-weston-openstlinux-weston-stm32mp2.ext4
+  $> dfu-util -d 0483:df11 -a 20 -D st-image-userfs-openstlinux-weston-stm32mp2.ext4
+
+- you can also dump the OTP and the PMIC NVM with::
+
+  $> dfu-util -d 0483:df11 -a 31 -U otp.bin
+
+When the board is booting for nor1, only the MTD partition on the boot devices are available, for example:
+
+- NOR (nor1 = alt 15) :
+
+  $> dfu-util -d 0483:df11 -a 16 -D tf-a-stm32mp157c-ev1.stm32
+  $> dfu-util -d 0483:df11 -a 17 -D tf-a-stm32mp157c-ev1.stm32
+  $> dfu-util -d 0483:df11 -a 20 -D fip-stm32mp157c-ev1.bin
+  $> dfu-util -d 0483:df11 -a 23 -D st-image-weston-openstlinux-weston-stm32mp1_nand_4_256_multivolume.ubi
+
+References
+----------
+
+.. _WIKI:
+
+STM32 Arm® Cortex®-based MPUs user guide
+
+  + https://wiki.st.com/
+  + https://wiki.st.com/stm32mpu/wiki/Main_Page
+  + https://wiki.st.com/stm32mpu/wiki/STM32MP25_microprocessor
+  + https://wiki.st.com/stm32mpu/wiki/STM32MP23_microprocessor
+  + https://wiki.st.com/stm32mpu/wiki/STM32MP21_microprocessor
+
+.. _TF-A:
+
+TF-A = The Trusted Firmware-A project provides a reference implementation of
+secure world software for Armv7-A and Armv8-A class processors
+
+  + https://www.trustedfirmware.org/projects/tf-a/
+  + https://trustedfirmware-a.readthedocs.io/en/latest/
+  + https://trustedfirmware-a.readthedocs.io/en/latest/plat/stm32mp2.html
+  + https://git.trustedfirmware.org/TF-A/trusted-firmware-a.git/
+
+.. _OP-TEE:
+
+OP-TEE = an open source Trusted Execution Environment (TEE) implementing the
+Arm TrustZone technology
+
+  + https://www.op-tee.org/
+  + https://optee.readthedocs.io/en/latest/
+  + https://optee.readthedocs.io/en/latest/building/devices/stm32mp2.html
+  + https://github.com/OP-TEE/optee_os

---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261202-upstream_stm32mp2_doc-096a466c9e9c

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

