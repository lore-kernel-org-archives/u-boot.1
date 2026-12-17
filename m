Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BE8606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MEiGCGGL;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fuOBppR0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A912F821CF;
	Thu, 17 Dec 2026 12:45:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id osKYbollNwcO; Thu, 17 Dec 2026 12:45:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E7113821B6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797511530;
	b=Yzg2VAvpLfOvlM/bSxWOtRPxJIZqZjLaIUiuiKUlqoVDnq1/WDVTQyzPQwnVhN2kREln
	 bNC+CiKlzYcWOBG++876NCGHoYYVxVH5Q+QdxuYIArupR0oIkoBs70Y8pWIbqmZkmBPF2
	 xOyNS7UstrG+0YiAV0gfgKvJIIrg27l99eWRk7fkwOZ5Rgepjz17wdWw1kWikeWXOE4zA
	 VAVPOfaVSHr2rwbic4m3aUTCwRLUj/fdb/Cybgi1G2UbVaJP5zVPksWeRBXjutlzeCzuL
	 um5o6MMKDXq3uguKGVR6R+ZFGtbzCsAx7slKMX34VSDcYGlMaJnpW+K3n2yGSzLF03A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797511530;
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
	bh=XT9CqcL7XyGf0pgadlCccwI8OU18w5PxPv37rcdoKl0=;
	b=ruhgO3juKRP5EG2oEdyoPgnlIRduVZq0AdCZn5USo05wlltWBgmxQFHb9bVDTn3wuR/l
	 hyLXXCnOT+0mTzajPRdyiIcXoZlB/h8JTl7JV+fRmnqRtn9K1XQ3z9lNXhq5Fxbcy7uRk
	 +32QT8i1EopZ15XEZdsO5KgDR0LDb4p9neu+szxm+ot1tYiQ1F1vyKx0kF7OkJ6M5EC94
	 JsVU5IC9XGkBSH3YokjwB2i7e1L/UPCYRUwfQggE3UTu7V+hWHmQu9RExQvRutE4nDTAQ
	 uUaaPf5qdc6R4kuKuM9dRSyq8uKB6toumB3JCMwcOA5HOrB9nn5abAomuDHLH9J48qw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fuOBppR0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797511530;
	bh=XT9CqcL7XyGf0pgadlCccwI8OU18w5PxPv37rcdoKl0=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MEiGCGGLUjuiwzuFZ4V/swVBz5b7mPnO2BEy8FnzVRObnzSMflPf5QvAX+rih+wfW
	 JBXszbn//pn1NgHFUzF2DUodP9KPNeEHPENwd5D5oqrCgz39+sskahu+AdzHNeK560
	 QkJa6yLuLXr4+IBa+w8HnnBbS2SrmdEgwZc+PyQiceDxM770QBiccxHR6IGDWG43oo
	 ZkkiJPMvrfXhdAA7OyxVpBph0f6IJ3SXkU45/uxkSXItT3LwL9iDfKjw1LCEqL+G7L
	 hTvb/Sf/qq6a3CoyTRJw3k6d98EXpubOOr9k3O7XPWtijIjtIAnUHPIqSkGIoJr5A/
	 RYyu2V13M/04w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7113821B6;
	Thu, 17 Dec 2026 12:45:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D548475E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:45:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BA9B1821B6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:45:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JBc1aufayM85 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:45:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4BD2581310
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=fuOBppR0
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4BD2581310
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XT9CqcL7XyGf0pgadlCccwI8OU18w5PxPv37rcdoKl0=;
 b=fuOBppR0ZPHHW4ppD8ZZ9oPXp2fd3YxRSOM4UQZDLCEAvXJIyOxGS4tSKtU7wlUr8T3rZ5GDMr6C5Hi+b6TgxbmC3foLpnE17YyqC6j5US3oLV3k9SRSrl1ziMtDeNSIT04CZmWNVVoR0pJV7PfkQyk8TIBBlCrsQsHGgJ3u+nlQTAo7v4mO4WJLV4Mv9ISuZmJq6pJrYAZFZnsge1u+a9WtSS8TGuAvGH3iNNKNHAV6W7dintcNig4pSvU5ThFuN5tDS3F+bu/hhgWRJvAB6JxkNHwkE0fb/UNFwiIzx5y5XpNfYucjQFb7CHU/oXxjKB9cCSH0Q2Eib7SJnYzcAQ==
Received: from DU6P191CA0045.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::26)
 by PA1PR10MB9734.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:569::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:45:18 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:53f:cafe::52) by DU6P191CA0045.outlook.office365.com
 (2603:10a6:10:53f::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:45:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509E3.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:45:17 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 13:46:41 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 13:45:16 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 13:45:13 +0100
Subject: [PATCH 1/2] arm: dts: stm32: Update partitions in flash0 and nand
 for stm32mp157c-ev1-u-boot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-ostub-1906-v1-1-5604f12c9584@foss.st.com>
References: <20261217-ostub-1906-v1-0-5604f12c9584@foss.st.com>
In-Reply-To: <20261217-ostub-1906-v1-0-5604f12c9584@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E3:EE_|PA1PR10MB9734:EE_
X-MS-Office365-Filtering-Correlation-Id: 3913a798-52a2-40dc-fa50-08df5c3b9ac8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|22082099003|18002099003|10067099003|261021123027099003|261009223027099003|261102123227099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: AHNF0Rd1PE9NmVV3KwNilZ8z09NpnI8PR+2eCI3XfOl+lXCHqqoXwnTuZoUenuGQ4jFqzJp6wliTF6WrzjkATPYqqHTb5m5gtcZridfdmNGsb0L7mTrNFgJiWHcOM4X3P7vVIaBgF6ImDHfKLXVITA3cEUakaivKHQ/GqdxwnrI1PbOxLNfyYrokIf2sSSz2HYLZTGqwNEVTbCT6UFyq4Xgog3uKUmMsWaeOs52YYmMdxynifNwXeGK8lv8E9x1sdxKqP0rNZspizyhDX4sy4/k3ZNMXSop7hfBr8T1E0ILdUioyT/kLbvj8ECobhWXjyufWAcETC8qaSzpRRadmIyLW4/pfcLJTVO96rZ12ZLqsIDJoJdvBfDWYie9DcmcZcxPq3JjPb+zWrSWscctIxAP9UdpM6AY7+3bWGZ13lp9H3HTzX3o6Bh9b7rX18sb1xFR3xaZqp8ReSPsvZnxDKgIVET5oyJcmHssANmOWGrsgE+/uHJotZYfA8P+H2bPJT92YvBR8mX7KDN40UkrM6igFy9ew9NOG4/6YyMp6vGIJmSdJsQZhV4cBtcJ8w8hXXGHFMZwrp2DMlThB2l41ccrJMwsPxudxL6ChYZBolTiLPG1sVtK72dOc1Q4QeV+bJ/YBqVBoqZPlubrjgULCtWweHfY/5V8QsM1zIvItmjbNRJORL2TNAWjfUjY/qpsVxS4mN8ZTvZ6njNg3sY92hQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(261021123027099003)(261009223027099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lO1Ostk04zrjC6qDRl1NywaKLJclgMYjWQlTjIt7V3kAXrD5RyBQhkkI/RA7U00e73yrKMlsqh0hXgqlVv62byWZ9vHi16O6byWG1WFyKfy8O18OccqIHjFZG9NYu92h494F+CGCY5OG7SLx4eXaJNhz2Abz//Sy+zzebKMGaHDjnWeqiPeRyDeG46MqNj0xdZ55mZykNjV+1o1mn4wVQb0X9I/z8OvTbdYClOKjPGtoHUDY6eDHiGBUNbt1zDa2iSVBIRGEuKzk5X/dJaBtDa155CfPTj9PKPl05lhBWhKp0ygppLjvsyvL5YqezZCFSuWREc4TFdxVPnatSqraR4LN4g7LbjBBX8X2uw2hGm1uKr4OPWJ13EtiVaY6858DnDHGaj51nRb9Y+V8O6AdpB+m4yVzM14HH/vm1xLiPw03NtZ5JAMfrAOHrGxpqzWS
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:45:17.8371 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3913a798-52a2-40dc-fa50-08df5c3b9ac8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9734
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

Update flash0 and nand partitions to support FWU by adding
metadata1/metadata2 and fip-a/fip-b partitions.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm/dts/stm32mp157c-ev1-u-boot.dtsi | 54 +++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 11 deletions(-)

diff --git a/arch/arm/dts/stm32mp157c-ev1-u-boot.dtsi b/arch/arm/dts/stm32mp157c-ev1-u-boot.dtsi
index 3515347e91d..7b967d380e4 100644
--- a/arch/arm/dts/stm32mp157c-ev1-u-boot.dtsi
+++ b/arch/arm/dts/stm32mp157c-ev1-u-boot.dtsi
@@ -59,16 +59,28 @@
 			reg = <0x00040000 0x00040000>;
 		};
 		partition@80000 {
-			label = "fip";
-			reg = <0x00080000 0x00400000>;
+			label = "metadata1";
+			reg = <0x00080000 0x00040000>;
 		};
-		partition@480000 {
-			label = "u-boot-env";
-			reg = <0x00480000 0x00080000>;
+		partition@c0000 {
+			label = "metadata2";
+			reg = <0x000c0000 0x00040000>;
+		};
+		partition@100000 {
+			label = "fip-a";
+			reg = <0x00100000 0x00400000>;
 		};
 		partition@500000 {
+			label = "fip-b";
+			reg = <0x00500000 0x00400000>;
+		};
+		partition@900000 {
+			label = "u-boot-env";
+			reg = <0x00900000 0x00080000>;
+		};
+		partition@980000 {
 			label = "nor-user";
-			reg = <0x00500000 0x03b00000>;
+			reg = <0x00980000 0x03680000>;
 		};
 #endif
 	};
@@ -101,20 +113,40 @@
 				};
 #else
 				partition@0 {
-					label = "fsbl";
-					reg = <0x00000000 0x00200000>;
+					label = "fsbl1";
+					reg = <0x00000000 0x00080000>;
+				};
+				partition@80000 {
+					label = "fsbl2";
+					reg = <0x00080000 0x00080000>;
+				};
+				partition@100000 {
+					label = "metadata1";
+					reg = <0x00100000 0x00080000>;
+				};
+				partition@180000 {
+					label = "metadata2";
+					reg = <0x00180000 0x00080000>;
 				};
 				partition@200000 {
-					label = "fip1";
+					label = "fip-a1";
 					reg = <0x00200000 0x00400000>;
 				};
 				partition@600000 {
-					label = "fip2";
+					label = "fip-a2";
 					reg = <0x00600000 0x00400000>;
 				};
 				partition@a00000 {
+					label = "fip-b1";
+					reg = <0x00a00000 0x00400000>;
+				};
+				partition@e00000 {
+					label = "fip-b2";
+					reg = <0x00e00000 0x00400000>;
+				};
+				partition@1200000 {
 					label = "UBI";
-					reg = <0x00a00000 0x3f600000>;
+					reg = <0x01200000 0x3ee00000>;
 				};
 #endif
 			};

-- 
2.43.0

