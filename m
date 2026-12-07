Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05443606A695
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 15:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IMCI+EPu;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=hsNONqaf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9988B406E8;
	Mon,  7 Dec 2026 15:23:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HVy1g13C5w2c; Mon,  7 Dec 2026 15:23:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C433640655
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796656984;
	b=bPvO/Bjr1gZCghXwfiEmT+quvkWwfRK2Zm3fK+IhUaqA8ZbW6VRYWtc2lbcC+uXdjrLG
	 CNYsu/bxDI9NszMuM5vfmposTn/X2PjOd1bfYsUz6DA1ccPsZyJJUGr+Iu9/0Vgj/P/FV
	 8QhnC3ZGPcOz0zPER2ta8gEEVO7IokDDnffsm+O+8lsm1WT6bMtXb97BRGtL46wdoBSg2
	 FbVWqKJ5ov7L8vBHhagOsSB37phIV2hzHImjCjLwh7DI2cGrP0hboDWIW6SkTuztCkphd
	 UmX6zhxAp2ZvPZIR9LLWi5QOLI5HEyXh4O6yMhposwB+epuYij8cxwkJk5/HXXS0W5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656984;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=yyuf7Vkj0hSSAqr7tDi5pqU0iaqobdcCpETgXS8XD0k=;
	b=YsLc8vl3UxXN8VugkUL/hAqf/qMFz19YY7WLf+C40TIDZBVEYIscmdU1xRnbjZDsbQUM
	 5v42Q+IzQpg7Hbc/CN+B4o8iqYK1C0TktXB+JPjJDNY0zU4BbS5WUUNgv3RR18WqbvqiY
	 xIdDVbhILOeddXnu6PnSw47BKOporR23i9vH5vHDjvpJkb73PsDDK9aMLhDHCmrEFU0pb
	 lAytNfiiMRyGyi9AjlA2nPGZrE2oVqy1nZvEgc3Hqfr7sGkICHyvuwyvMaSptav6BFs6L
	 A4EuF9KqoGx+KzlI2V9N1T18jH2RhVbB6UmWgVuXw1cnE/+hlC2hO7mAINnPTgNHDoQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=phytec.de;
	dkim=pass header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=hsNONqaf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796656983;
	bh=yyuf7Vkj0hSSAqr7tDi5pqU0iaqobdcCpETgXS8XD0k=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IMCI+EPukXPZlzOEjOKWpS3TTxgRsDjx8osXPyDnE15yKY4iYF4bp6LY/6v9ZqPuj
	 kJHfuZfFvbfc+K+AEzognqsMx/tN3WpSQQgj+ty1SQRBKq70CeTKCYCXSrRuDqKO8v
	 bU5XwXf4Xr+aTO5/AGLFmW5oW1BziMftA38oqqfq11bkSamuUzH01NU33oech3jDgV
	 k7doolgpDzSs3A+ow/te+eC8Y5HAkLusDEnGK/0a10G+Hp6KuKoFz8twIyihL3CZTn
	 mDJKNHNMb7Go6TDgBPMmG5le1guFgiqnpFTbP84zDpcQ5EOtGbJvI+5TIkEijIisTn
	 hVKROWB4k0XPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C433640655;
	Mon,  7 Dec 2026 15:23:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 99F3A2FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:23:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7F7EC40655
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tVia0uCyyFW1 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 15:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5C96D4055C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=b.hahn@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=hsNONqaf
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5C96D4055C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yyuf7Vkj0hSSAqr7tDi5pqU0iaqobdcCpETgXS8XD0k=;
 b=hsNONqafsZcLFWe4claei5LXvTu0MmBuxbbxlDG+/qjsCcto4PsLdrjSnHI0ZGGdqHIgNSooBn577LZ4fGMx1/tK/gGutm+xuZyhQmlmNbePupP0enJCjDtjqBlLlErYBjechqZdEr9l8aYmoqa3NTCiAVqPpDbf0xQvnnnwyb6C62UEZGqrsDPH4PMHYfRRCwdGlkSXJVNj2ny63kB5BFMucNKi8gylzxXBqXr0bdn/RKI83eAE/WXE1H94CAtuzZmYFwLvczrrIipujzQ0uv4S4wchemBWJ+rovFaOWJQou/fnVeFgfY34M32B+jyaSI2/a5DSMZJDIuf+59xvUw==
Received: from PR1P264CA0053.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2ca::10)
 by DU0P195MB2147.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:407::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:22:50 +0000
Received: from MAD0EPF000008BA.eurprd04.prod.outlook.com
 (2603:10a6:102:2ca:cafe::89) by PR1P264CA0053.outlook.office365.com
 (2603:10a6:102:2ca::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:22:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 MAD0EPF000008BA.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 7 Dec 2026 15:22:50 +0000
Received: from llp-hahn.hahn.test (172.25.39.126) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 16:22:46 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Date: Mon, 7 Dec 2026 16:22:37 +0100
Subject: [PATCH 3/3] board: imx95-phyflex-libra-rdk: Get RAM size over SCMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-imx95-libra-upstreaming-v1-3-ae0b61c9e75b@phytec.de>
References: <20261207-imx95-libra-upstreaming-v1-0-ae0b61c9e75b@phytec.de>
In-Reply-To: <20261207-imx95-libra-upstreaming-v1-0-ae0b61c9e75b@phytec.de>
To: NXP i.MX U-Boot Team <uboot-imx@nxp.com>,
 <u-boot@lists.u-boot-project.org>, <upstream@lists.phytec.de>
CC: Tom Rini <trini@konsulko.com>, Stefano Babic <sbabic@nabladev.com>, "Fabio
 Estevam" <festevam@gmail.com>, Johan Jonker <jbx6244@gmail.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Joseph Guo <qijian.guo@nxp.com>,
 Peng Fan <peng.fan@nxp.com>, Alice Guo <alice.guo@nxp.com>, Ye Li
 <ye.li@nxp.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, Yannic Moog
 <y.moog@phytec.de>, Benjamin Hahn <B.Hahn@phytec.de>
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656958; l=3022;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=60xbGiNz8mTcJoPDzCJQ/QSJQIBczckt6MV2aOSyAMM=;
 b=b0MS3RVXbKdiqtFpt1kkN3B/ZsolxWW6RGNJK+gX2rULiMRhMoYSqHRBnZjybrHLZR47L6G/B
 cmW8AFwtaYwDUdE6WJQYat2QZCvpdvjBATGSdCHIMhJtRbRY//DAnY4
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BA:EE_|DU0P195MB2147:EE_
X-MS-Office365-Filtering-Correlation-Id: ab8618aa-d1be-4b5e-03d3-08df5475f4da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: hstiMFSVRtX4oCzmgfCthMnrVJ0At24qRj7vFaQaJCQxIN46d4+qIUTAFcAZlJQsQkfuYrGG3z7c1sau/cEFju9+lTVOngAq1INuKJN+8EomdOHl1gsqrqFnDBAOys3oCrlkqK5P7QLiapQRlMnLqgfevgovJaL+wsh4PBeeQxMRCiKsFJ+USU/rxFuuaXkV/gClMgs5iQApNhcib1Q9fZdYDgpd+f5RuXbG1ZEIYe7DtOP0AZghbzbXnVYZVQxrZXmEmcheNVArs6VVTdfbV99Sf+x4Xip+asPrV4eVsPVTOn5dVLAy6J+lQtQn+VEhCm8BWGuh5EVlXr6TSUNsxblK0oIGApZvRK1Hdh6o54rxSbGFxNinm3nHT8b+cuixBMi8RTvEM0gXu5uSyogOtNz9DdP2TpP5DCxLOdWqLcZPe5WpoChhoZWUOTvFmPctQ06ves0aUS/dTT6UWiTvLv/rqPe/PUD2Q2P1kR8tPTV0n4028nK0nUD+uPO/5yA0VnZjbQapAQK4R2DeSfaHcDJGQ0foUHycoKQNweZuE8+EXrQjYkqft7pqgHBLVgQcg6T/muzsvKdfBJxETqx4bykwtq/tcG93T+k087fE0zoncGByOEPo2YMpXQfL2eEKOglWyfxqdz1yKBgqsTceGc7q/tX7Wk40McTsBu20Gwvimi33EzSbqp18r3Xs/SCe
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: e+3aQjAWdqF3ykn0TEL/nsz1/oR29U3q8dxCl+QYjZYMCiRZWHQzcZChHSgQrL4da76GnirkNa6gQJ+9aJ2JMXPywh03YcPiEZfOSYPjLehvoKthLQeRoIBxoWWgJDgnxKuUflHgZxszwxx4GVptdvc2F5Fc67TH4kL85MHe+at16HXMi5AxyAHoJBQsSLYUqI6dpeIZSwiLPhfSdeqryITB9IanqV9VLwGLZOFKObGldqItrykjB/Qpti6h8lYHlW/4ai9wkt1ZzbiNqg3tjpqXL5SE7c92obH7lHNifxqa28dx00i0BQg7STpD2pGrFh6dO1oQeJ31oueaRoGDQTECgEuY+i4FizksfhRTum3yh8uw245eetOWjNidf1piCo5VrJCwOKoNKFhzYcdbqWibfPLnGtbreLRVoVqvFYJa3e/1SwA2drALtsQ2C8VJ
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:22:50.4894 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab8618aa-d1be-4b5e-03d3-08df5475f4da
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BA.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P195MB2147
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

Get RAM size over SCMI. 8GB RAM size is the default, but the populated
DRAM size might vary and for U-Boot would otherwise fail to boot for
smaller RAM configurations.

Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
 arch/arm/include/asm/mach-imx/sys_proto.h          |  1 +
 .../imx95-phyflex-libra-rdk.c                      | 34 ++++++++++++++++++++++
 include/configs/imx95-phyflex-libra-rdk.h          |  7 ++++-
 3 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/arch/arm/include/asm/mach-imx/sys_proto.h b/arch/arm/include/asm/mach-imx/sys_proto.h
index 06b5636c7a01..3c4c3deec568 100644
--- a/arch/arm/include/asm/mach-imx/sys_proto.h
+++ b/arch/arm/include/asm/mach-imx/sys_proto.h
@@ -296,6 +296,7 @@ struct scmi_ddr_info_out {
 	u32 endhigh;
 };
 
+int scmi_misc_ddrinfo(u32 ddrc_id, struct scmi_ddr_info_out *out);
 #endif
 
 /* For i.MX ULP */
diff --git a/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.c b/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.c
index 87b201ecd86a..f99dc8811f1b 100644
--- a/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.c
+++ b/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.c
@@ -91,6 +91,40 @@ int board_late_init(void)
 
 int board_phys_sdram_size(phys_size_t *size)
 {
+	struct scmi_ddr_info_out ddr_info;
+	phys_size_t start, end;
+	int ret;
+
+	if (!size)
+		return -EINVAL;
+
+	/*
+	 * Query the actual DRAM configuration from the System Manager.
+	 * The i.MX95 has a single DDR controller, so one query is enough.
+	 */
+	ret = scmi_misc_ddrinfo(0, &ddr_info);
+	if (!ret) {
+		start = (phys_size_t)ddr_info.starthigh << 32;
+		start += ddr_info.startlow;
+
+		end = (phys_size_t)ddr_info.endhigh << 32;
+		end += ddr_info.endlow;
+
+		/*
+		 * The SM reports the whole DDR span starting at 0x80000000, but
+		 * U-Boot only sees the usable range above PHYS_SDRAM. Remove the
+		 * reserved area in between.
+		 */
+		*size = end + 1 - start;
+		*size -= PHYS_SDRAM - 0x80000000;
+
+		return 0;
+	}
+
+	/*
+	 * SCMI query failed: fall back to the static configuration which
+	 * matches the 8GiB SDRAM variant.
+	 */
 	*size = PHYS_SDRAM_SIZE + PHYS_SDRAM_2_SIZE;
 
 	return 0;
diff --git a/include/configs/imx95-phyflex-libra-rdk.h b/include/configs/imx95-phyflex-libra-rdk.h
index 0ac1284b85e5..24285532a16b 100644
--- a/include/configs/imx95-phyflex-libra-rdk.h
+++ b/include/configs/imx95-phyflex-libra-rdk.h
@@ -18,7 +18,12 @@
 
 #define CFG_SYS_SDRAM_BASE	0x90000000
 #define PHYS_SDRAM		0x90000000
-/* 8GiB SDRAM */
+/*
+ * The runtime DRAM size is queried from the System Manager via SCMI
+ * (see board_phys_sdram_size in board/phytec/imx95-phyflex-libra-rdk/).
+ * The values below are only used as fallback if the SCMI query fails and
+ * reflect the 8GiB variant.
+ */
 #define PHYS_SDRAM_SIZE		0x70000000	/* 2GiB  - 256MiB DDR */
 #define PHYS_SDRAM_2_SIZE	0x180000000	/* 6GiB */
 

-- 
2.53.0

