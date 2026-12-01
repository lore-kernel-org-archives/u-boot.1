Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060FA606A335
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KIiJHgtM;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IfvYXMJT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C97FA605FF;
	Tue,  1 Dec 2026 14:50:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oxAzyLEl9M-e; Tue,  1 Dec 2026 14:50:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2123460730
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136601;
	b=kFTDMMDxN/RtN84XQVd2uLQKI7tkHor4Nrl0I9Rvb1E98KjvW3UscfKUdknaDk5rR2OI
	 1Cl5jamZF43cx1JEJykiQQn+HPO4x/E2zMibp6zFjcKcKgHH9HtId/7L3g9f1RG18y/1d
	 3w4AfVg3+N11uUdbpoeZYYroZQLp9eQtMoz4UqZv2e6ReOUuQTRsu3dnE47AKzE7YeQy2
	 z7a1G28QJt+5PsTd4exsNrgBlhr8vNmx5b84c/Se7/9UiMiZKvfnqVZTSzL8xGk8O2XED
	 yxIvnlCGFWB5OZvBkx6NZ+o+i/PBoMjZfRJyoTkv6NVGYOf9kaG+9/etGtZZGi2kuYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136601;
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
	bh=BSuVNDqmPbRIkgc+U1jXg0eIrf1Q0R1yX1zzy13qpgI=;
	b=KEG60qv/neE1EpDCoO8AM8QBMnW2tCZxb0x395MrWm8Hae9LNPbJCdgSM56Xo+Xse5Ju
	 SYklpj6uvdMs3R4sAXBH9qx1DzGS75zMF6AbvKdqOpCEUrW1odqPC+lybVIjxT4nuXWML
	 vmJX670bbk6MwKhzV4xhwhnspt+RYRtOE6ZcFDGEB9pwD24lqGMTtGOIhu6S0r6Htp+xs
	 /4S84eSdlRuoBhIxlsk9EJe57i5Am9R/68Qhxj/kfjQQ0GWnGwfK0YrKQzXFjQpMbj6Z+
	 sJnPqUNYniLXVdjiT6Bj2CpG2x7R+/wUs7GlRdS4JAqxgGXQI3Zs0KONbk21Mxzm2Qw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IfvYXMJT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796136601;
	bh=BSuVNDqmPbRIkgc+U1jXg0eIrf1Q0R1yX1zzy13qpgI=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KIiJHgtMW60xEOSmMP90a8rRYNWO1bpsU3c/mEYpJjEfgnvJRC8JqnQ8Hjo43bHnq
	 Y7vXbN8NDo3UNPy+hv3kWmI1NutLEaDrtlftbjeYlZ5BeF71EdGE0V9MFG+LgqwN91
	 8FhC/FThrhIvqdYz/XhWi0tYKzbbwhJrN6uhXupmOJgi8ovL2LgxlVcv4luiviv1k4
	 b96k0/UDsw/rk6z7QagO666aYHe5LJtCQ2PiWNYLy6hUB2p+sWX6RQyUVxJbCbo6Xj
	 3jIGjGRnoi9AyORc2AMIW4vivgOZczPqKujguCErYd3CWRpHSBrXDEXsFUAs6Zse/i
	 Vm1zP/Iwr+g1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2123460730;
	Tue,  1 Dec 2026 14:50:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 233BF49E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 09E5060730
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id InjKb8WejCgV for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:49:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EDD81605FF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=IfvYXMJT
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EDD81605FF
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BSuVNDqmPbRIkgc+U1jXg0eIrf1Q0R1yX1zzy13qpgI=;
 b=IfvYXMJTxqyzQWihIZTzIlTxwRsvepXXsYW/Hj+oShVgJSbPkcoZSSh+hyywkos/oAqH76yAwMqfiqBjcVAssxU0lhLf0VeKKdTWGRDOaEURi0m9jyCAB2fS/ikPH/HZMU8WAaJ/LenYNKtzXhLdLty0IXlJWKnuSP8XN2Y/fHDC2C15xonY/kxuvltOvq4GeFZq823evyfBrc7KgQzuKG34amTREAdP8J5fbC4I9bd5pzCtAsoN2bO8XugigbTDXaENPyItaRNON74th57mXo7e0e6NmDh0CsUJVdOqpi3NSHtuBqrmIpBXNNyDPAJaqRr6nqHuDzBUvBZwRRnC1w==
Received: from DUZPR01CA0238.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::9) by AS2PR10MB7394.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:605::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:49:50 +0000
Received: from DU2PEPF00028D01.eurprd03.prod.outlook.com
 (2603:10a6:10:4b5:cafe::95) by DUZPR01CA0238.outlook.office365.com
 (2603:10a6:10:4b5::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 14:49:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D01.mail.protection.outlook.com (10.167.242.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 14:49:48 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:50:53 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:49:47 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH 0/3] clk: stm32: fixes
Date: Tue, 1 Dec 2026 15:49:44 +0100
Message-ID: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIjeDmsC/yXMQQrCMBBA0auUWRtIIoS2VxEpyXRqp2obMokIp
 Xc36vIt/t9BKDEJ9M0OiV4svK0V5tQAzn69keKxGqy2zlhtVImSE/nngI8N70OJo8+kjGvDudM
 OA1qobUw08fv3vVz/lhIWwvydwXF8ALU3pUF5AAAA
X-Change-ID: 20261201-upstream_clock_update-168b3906cbc2
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Gatien
 Chevallier" <gatien.chevallier@foss.st.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D01:EE_|AS2PR10MB7394:EE_
X-MS-Office365-Filtering-Correlation-Id: 327bf197-b066-4575-cf61-08df4fba58c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|6133799003|18002099003|56012099006|11063799006|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 0fdjE2pRe3Qcpw/JplnCXrOaprXMadWVR+nMHBWx6VbvWnl90gcSnZp2vZN8BV9z/FWSlAZDsBvAjkpOAEhrBWGQArUgObhTlI40LlY+x3i7KVpfh7eEGCU1NJ72L/mCWFyihOviptRNyCmQuKjldmlfICM9uhPLtWXXOySkkY88tVZf2DJE92I63Y69iS9TCxxwBbHXSzrVCwN4rtU4hlBn3DGmxjTChq0G+hdv6W4lFE5xuAm5AG7+8TI9NvxNhsIJbrgvuEvcajVp958rNNnFjNvJmdm/8zABfPZc5brd+KJCAztycyLdt3H7KHrIkIU/T0Nurb8qxGM0RexmQrPlup1kIJaHkut52JAfSY/PRfVyr9b7OkeFL3tLWglS9GlDHK1B2NUb8qwL/D/sNl61ucNaE7+vr7b2Y3MaVgn3Y/XHZDM/mtODTipiSh+Zz/8vy6yt1x288tFYIZglXAhTqf/4OYIq9r4bx/J0tBcBbeUKz7+JYKAipJOgbuAZu3nZ8ptyd4dOH+rRQxUKa48I35Xp/g68O1+G8uT5HQeV31AWauiD5vz2gzq614iX3BGmnNRj1vidxhTgHqwdsbWFLsRGuFOoaNfc2H8Jzkn2iItX7r9KWkb248ccTHR8jPvM1slMavWyImfyFaKRQ3w5VHJY3c74NGp7s6C0elV9oCi2kPSPBFuzHVSPHo42+J9T0Wk6TUnjTcxoC+DMew==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(6133799003)(18002099003)(56012099006)(11063799006)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xT2OFtMn9xp9sszlnUt4aEHj6UXBzasQAr/ore+U9/FqUbe6EUp/SliMA0C66TI5VF+gz8DfaNR9xpkPc8mK6qfbdWhgMnr+6YcFftGFecBGMs9yNnu85jRIkNBZmvJwIcRlpPFHzosfafrywKatKKhUsUW7V9jwx2qMofgDIgBKMesBh0jqw8bjUNndbh70yFZT6Xx/KvyrbKHACsJsPReDMUclQbqW/Tq0QRvgq+xRx+0NcdhmTI6/BaXscaj/nO8AzjUkfY/ka8YSxchc/oQpl7yXGnAAtk4mCCulmA1PEZCPhIU24lwTGx3gvP1xlVkQfwS99X905refNrri2mrXy9XQHtpRn4BfvLVNCxMB395cghNTd9XLRraFhirJIvVyV5tJYiXbBKxzFwvzmdBMQtQLNX9YX5Z/SH11y/C5qcVuggD9yF1+EC5OjwIB
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:49:48.0561 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 327bf197-b066-4575-cf61-08df4fba58c4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7394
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

- Remove PCIe bus clock which managed by SCMI for STM32MP25
- Replace dev_err() message in clk_stm32_resolve_clk_name() to avoid 
  useless error message during clock registration
- Remove FLEXGEN_28 which is reserved for STM32MP21

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Gatien Chevallier (1):
      clk: stm32mp25: remove PCIE bus clock from the clock configuration

Patrice Chotard (2):
      clk: stm32: Replace dev_err() message in clk_stm32_resolve_clk_name()
      clk: stm32mp21: Remove FLEXGEN_28 which is reserved

 drivers/clk/stm32/clk-stm32-core.c | 4 ++--
 drivers/clk/stm32/clk-stm32mp21.c  | 1 -
 drivers/clk/stm32/clk-stm32mp25.c  | 3 ---
 3 files changed, 2 insertions(+), 6 deletions(-)
---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261201-upstream_clock_update-168b3906cbc2

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

