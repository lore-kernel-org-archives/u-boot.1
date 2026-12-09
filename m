Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C6B606A32F
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PR9XfVXI;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=WihU+4DD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3777180E71;
	Wed,  9 Dec 2026 16:23:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 69dGRXm8IE3P; Wed,  9 Dec 2026 16:23:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D59F5811B9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833400;
	b=ekHeHupOyfFhxcRN1EjGZ+Qw6aekK9RV3PsRhfvE/C0ql2oGuPiAUHXD/an6KCw5urxa
	 wgMTezoC9iGMB67ts5oXPpJXnjfKQX6sriu5TwPz9e1J+NWM0RpmjwQD234plUIKBmx3L
	 qQieF7rh40mCklYGLIaWXYvWjiKWahS7WwOkgn2BMQUc+Y7ekjD2d9HqHmjIDSFmtZj0T
	 Argwu2no8sh1a9PmVzDsne7sdQvorPxnKQ+33dtomQ/JgYQSSgMbBB1zY/q8FipDjn6mB
	 DuXUIQCrvjqZvptXbyIcDZ87LxhuHqePk3dPCMvjZdTkbfYxIE/NNpIb2KoJt3ePEEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833400;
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
	bh=WE+z0HZVQApTs6bV+FWSv+b4rAgpcKM/Oq0Op/0CHkU=;
	b=IL3hPw0bI0hVI8qoeQHZ7BOtWacwY9GpmKNT4nbPlBCjc4sA9I4orzCNFq4rAeuRjf21
	 aIlel84IO8Z6CfdM3bhUNsfBu5ixNO8YBYm6/+3yW+L/E/woJMuMPaDwu8TLyyJYQHXQI
	 784F1JemkjSXRcQsy8/v/biGZJ7iHw8FBaxjy0aIX1FNcUIKVNyQyyjXgs//mZVOBEJmc
	 c6Lvs8R+GIEAAqWsW5iQP9SXfp39DBzoQKRc4yKqQLzVNZkSknNJN3A4BBtvyLPgwHmj5
	 r8mVH4LqUfhkQ95V//fxnR9P3Fez7sXWOdfJxtEcYKNtJJyL4GrotQ8YT1R2h/DOo3w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796833400;
	bh=WE+z0HZVQApTs6bV+FWSv+b4rAgpcKM/Oq0Op/0CHkU=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PR9XfVXI7xrycuieg/i8KicrulzuaytPh3UBNkDANEYIwrdHCYdm2XO6sDVGrMhkO
	 XGIJzOIzJZp1wSYkm2TdsS5ZyCbeAeluHkNFSmJQL7MrMoq1KKUgRbvAiwiMNvYZqv
	 agGkT9fRRz6XVks7mGowbB2VMuwd0/TSF/4Kot/ukZMQu7DtoZg1Tid922rfyybZwA
	 joQaha5zPiTggidaJ6nr8JDweZX/52nzdcKqvOAH+bJ/OwfxKlufBaMSwD65i1TjtT
	 7343eaLz/cfWwFqNGTq80xOKko55UNnlZflm8AkzlaoSwGeMM6dbNCkK7dv/PA20Ud
	 y2wbhxIfoRlzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D59F5811B9;
	Wed,  9 Dec 2026 16:23:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2062BA14
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C27C160A50
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HuY34Q0Wxh4L for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:23:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C5DE960A79
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=WihU+4DD
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C5DE960A79
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WE+z0HZVQApTs6bV+FWSv+b4rAgpcKM/Oq0Op/0CHkU=;
 b=WihU+4DD3HeLrNai2gAOkZiiwfyf71XqD8lwu20yN3e0aw09DWF13uklLzln2IheaoesLoNZIXUES+FbXJwFtbWhOU0TizthWvNvrFK+O5Ex9pq07ylRMOwTPyreFx8quyK6Yx/9QTUZ1brEnJHMjJV1oEDsu6Yysmm2eY5VWDYur/Dt1KthgNVyN8QOLzJFK7AdwvOILHBnVJk/+7CEXAkmfSpEp7GcyfiwlP6370gAQxgxYaEvrIkPZ9JiqPW5GeBuyW/ZxBKmwyAQxWVg+APpLcbQSCHG3caM6TsboXeqXWdlBP36c8D+fXCTAfX0ap2DI9MiwyukK1hbeYavqA==
Received: from AS4P189CA0002.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5d7::11)
 by GV1PR10MB5793.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:60::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:23:00 +0000
Received: from AM2PEPF00070CF4.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d7:cafe::78) by AS4P189CA0002.outlook.office365.com
 (2603:10a6:20b:5d7::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:22:59 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:22:59 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:24:19 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:22:55 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Wed, 9 Dec 2026 17:22:52 +0100
Subject: [PATCH 05/10] configs: stm32: enable SYSCON for
 stm32f746-disco_spl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-upstream_enable_syscon_for_mcus-v1-5-f0c23b9902ec@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF4:EE_|GV1PR10MB5793:EE_
X-MS-Office365-Filtering-Correlation-Id: b5ef05f7-e571-44f0-278e-08df5610b0a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|18002099003|22082099003|56012099006|261026121527099003|261102123227099003|10067099003|261021121427099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: /kC4dZsXYgGa9x2/PxbSLK6TjHR+RchimdqGP1/kEq+D1+xB+BkGHxTUB8C2POlo2TalsIMMcjYq6R/gjmMzf0hOaQmdS0Zy9SVw0MntSpMVNDTvzRhRMHfdxtacWrpMgJZjsnarQ1ed8Lue4FtyQCnqd7txYzCLkOnXwTOBL5SITROG/XYdo5ngDsSvGN5r3iZzkzdpSU0WfBdE+OouovRA7YPhCk3mwiLXbTXEGUejhdt6O48uBD/r/8nMWMU4hoPtaa6TqwQJj1lStfh1cduVY8WzJOo31WfAQQbXUKoO0MiERqREAYux6o88qTKoH8YX43M5HWtAhX3nANjEpgPXb5iCNcyN//Pot09wOOjTwcWzb/XOfh8E2KxhzKMCWPctEouxPIuaB/4vHZfmXBVTAWjEW1iEs1KIxOqJAvLGiER978IOKq1ZrixecR5qf5iQx0IvB5YlZU8EZ92nLM7qGckbaWGRQvlGctpk3tVXgc//x4JH/meNg9+Okmyj10Sa0BcCsiIHjaf6xyLbFBxyOjuEARw0wQl2oo+APkOFnjuTnEDQeKfI0py0JQsGNmMAnm7Eh/9/YFIsi3jt9l87kOmZ++Yer9H5O73XL5fNtIHrJPQCgIL9cPVUI5Ol2Ax9TCwphUNpt/uKT5g0T1uP0uFhkw/u1pHcB7Wp4CeD8CcsDqSfSOQlTyd/2RY7D/IVjcKu8EpsgZRI4Ir3DA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(22082099003)(56012099006)(261026121527099003)(261102123227099003)(10067099003)(261021121427099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9cQsCzSVMyEJLSiRXoQbulfpA4orzOGuXB9UjosSdV2JNPZd5WawHYgNUpACLd9AH9NOJC9hcYBfNZOUoT+zImOvBgzpKzzS55jKm4DwdzzWfccSMSwLIKVdquXj+hOkK1d6PIV8SEw14hQf6KqrRWxEOk+LfwnjT9wtYFI0Vdr8Uyb6ba6q4m0DRkkTlwD+Z7xXClTsKxdLQtLe8uoGpo3tUpV6OSOe0lGkGN5/ZG5rl1RclCmb0DV1zjUO5G7V/s9Zebt4Ke/rqSScm5bl/Lzoc29E7rhf8oEaR+9ubF/DJEfjIPzNfA/jEvmqG8I+jFxstnPdZuz2b+wbboUXRhy+Q+HYI1fYTtgQQZnyx8ywwLLr/OtFS8uQIixVaoUOj4UlihlfSxzRd1amUmxj7gRQ3QxgBDQk7Q0uN/dp3R2bQEgcIpo+TjECrgXAgQsU
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:22:59.2219 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b5ef05f7-e571-44f0-278e-08df5610b0a7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB5793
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable SYSCON flag to prepare the ground before pixel clock source
selection update in stm32_ltdc.c.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 configs/stm32f746-disco_spl_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stm32f746-disco_spl_defconfig b/configs/stm32f746-disco_spl_defconfig
index 74bee2e54f6..6824c8ece61 100644
--- a/configs/stm32f746-disco_spl_defconfig
+++ b/configs/stm32f746-disco_spl_defconfig
@@ -57,6 +57,7 @@ CONFIG_NETCONSOLE=y
 CONFIG_NET_RANDOM_ETHADDR=y
 CONFIG_SPL_DM=y
 CONFIG_SPL_DM_SEQ_ALIAS=y
+CONFIG_SYSCON=y
 CONFIG_SPL_OF_TRANSLATE=y
 CONFIG_SPL_CLK=y
 CONFIG_ARM_PL180_MMCI=y

-- 
2.43.0

