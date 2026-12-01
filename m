Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061F3606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uUYzoQZ4;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ourVkvOY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D058B80E7F;
	Tue,  1 Dec 2026 14:43:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BimQmniOwi1k; Tue,  1 Dec 2026 14:43:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 24D1880E8C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136237;
	b=JdEPTL9+oX/aa6n3b+AZVjA9lcJeR/zCjxSON5o3d3foCT5p4zr3QigOQ+ciD+i/EDkh
	 WPOg//QCvVgNo9pc132lNYvsQTGnQPEVLwjlGWPnuGM92YLQNC+uRpvLjVtfmAnYb/QFB
	 CwF6tMw/UwTjQDTZcQg5cy0lW5SK68OgS2g4uZQjMGR4hawZhAtMQNZJuGD4sPAUdisAE
	 2dH0yGK8+yBFF87kVNJ4lWXexTXMqkAFrr6jw2ixs+fcjw8fs6cBWvu8Tl8uougMQyLv1
	 INioaA6qvZ7bbem4tU0SGSqKIcxONzfnMjs0q7OV9Om1D6ddYUX+IvOvNQz6LUmrhaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136237;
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
	bh=DXdJjIC+U01k9RBVJhcOC9s39KmzYqVN1W0woF/n9ss=;
	b=UOarfc1AiRh/O3p7oFKtD2wFPj7k0v/cKJx30dN87tGfCnWKB5B0MiJhHKsb/C4KgF2F
	 wqB1hmnApMSyxKndoRRmHBNnTnt3hGqDnrI3o5ClA/eUwzfN+4I5G15IEALJeTcasJyl+
	 Apgr7FjPZx9gYQ9jsADtST8jWMlplYLWlaJGPh6ocQILj9qfHmejyah/uFvlPnIxyiad3
	 Itb2cOaJdr04c7fAI1MsJ5qWbduYqnKPIpODvTTQgeuSXgBdWjeEw2H/1jThogGpt2+m9
	 KsgEJrrfvk///9mrFHc5k6PlamFX060LXy1eU+deaLp+uf2BS9XHJZ+IyiKZh639kgw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ourVkvOY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796136237;
	bh=DXdJjIC+U01k9RBVJhcOC9s39KmzYqVN1W0woF/n9ss=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=uUYzoQZ41YRsxKO96DfBLpLnQ8A7PURkv+F5eUoOQKh1caznaQJLxW2QNIWaSx9ek
	 oQU8PFJCrD9NTzg0ytMoAwR+qnKBKjzsYCa+Kw2MD3LLz+bE8JTtRRhIT3P+xmc3qs
	 laDO+qRanMBmU3GykRqE5quhAd75YTJ5+Q0ergelMzFgX2XdzieDsknSs1JuKeY/PM
	 MP9m7k7CgFjYMjWQHJxQ9Ycwx313wuLSblWkDmPMwoAfF/5VU4aVrrSTN1ANcB93A0
	 fCrbzvNqAvEcj+Clj/KV67N895q6LjpV3AiW5f+A4Apt9fa/N7TkfrFQxrqcHMelWa
	 LjQhdITMetw2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 24D1880E8C;
	Tue,  1 Dec 2026 14:43:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D32C3472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:43:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B929680E8C
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:43:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FlFIWCetT6Nh for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:43:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6AB6580E7F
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
 header.s=selector2 header.b=ourVkvOY
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6AB6580E7F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DXdJjIC+U01k9RBVJhcOC9s39KmzYqVN1W0woF/n9ss=;
 b=ourVkvOYBMi0xvlncleVOxikQwND+kM2i69VJBLAgVTh9OMy0uq0kU+wsOFdoJ6QIpPimr+OebS1WfLtl5L/ac5FA6jBbJtTJX9PKKW0JnEZjZQROpeZz4zN7Uvmyq9xszjhPAG+EkIDvfk2fhPXkUqydMq7pr6i8tRgGY3xqkXq1yoa8WQD4mIvasoIaqF70nyqFtRbhmYP8XafHGVA5/U67i51wIqJBfn6IW1hO3aBeYX3dzeDgKjXTwcy2ToYm6kiwcLZ/oUBVMlZpfhdvUrR3aDUXsF/hRgBuk49a+xKSN0rLuZusruaXDCxVM2/FJiQdcqTKChJJd1fZrUHrg==
Received: from AM9P192CA0016.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:21d::21)
 by DB8PR10MB3497.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:134::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.4; Tue, 1 Dec 2026
 14:43:49 +0000
Received: from AM1PEPF000C1AD6.eurprd02.prod.outlook.com
 (2603:10a6:20b:21d:cafe::1d) by AM9P192CA0016.outlook.office365.com
 (2603:10a6:20b:21d::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:43:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM1PEPF000C1AD6.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:43:46 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:45:04 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:43:45 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 15:43:44 +0100
Subject: [PATCH] clk: scmi: do not register clock without a name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_clk_scmi_update-v1-1-1958c7dba537@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAB/dDmsC/yXMQQrCMBBA0auUWRtoRiulVxEJMZnY0baGTCJC6
 d1NdfkW/68glJgEhmaFRG8Wfi0V+tCAG+1yJ8W+GrDFs8ZWqxIlJ7KzcdPTiJvZlOhtJnUi7L1
 HPHYhQM1josCf3/py/VvK7UEu7z/Yti+PXdnHfAAAAA==
X-Change-ID: 20261201-upstream_clk_scmi_update-4e28dd2235ff
To: <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>, "Tom
 Rini" <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD6:EE_|DB8PR10MB3497:EE_
X-MS-Office365-Filtering-Correlation-Id: 6addbeee-f58d-46fa-3f71-08df4fb98127
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|6133799003|18002099003|10067099003|56012099006|261021121427099003|261026121527099003|11063799006|261102123227099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 9Xs15Usct0F+13DJBARo88QglsM2MPfstGQQRv+Bus5md7hagn0zPOTHJAeLWyx8eJeC6lxasgzAzZVPmbt6vyntX9WOBePiGxIq6dRhEdVrVEL605p/LolYiCJkckg/dNws95Dxes2bsTiWTYpyceHON4EDEvSaTi9j23b2sA9jvCFx3gf1ue59MhW4q4uGkg3xulPQjG9NLTE+hfVSDql6CLmmvnP/yFgTGPFmLQSoxjMZGLCtVeqaQu5iMBBu/ArKq91RLAy+GSUC8eB12JvHCvGGIKyQWBl2786jNGRRNYo12A/leRVzlZ0x3byVq2vP2eNwBv4v3HqQ3lDy4WqHGHIv94QMFPjF5hcR3KiWSQCGvabqzV+JprQQjeRPw/t+jqVIt75rWyKoGOcbP18MabFVhNpiAqcoqBpwRV3fevXt0AKbNFsA0sHnz/lkOxU9s//JyUYPHE9LYy0M6JhV1C1zgdkR3804r6BloGmzLtaVvtYaUy6dOHW4CyqbtCcpaRCtHVv4+MajD4g3ejHqDKFEHq1NuYk5jNEfSCSxcXrXf7F4L6psibc3OZ2SaOshCjJqb4Dd+cOpTXac/F506jIXc9LOQU7x9vQcaHaRPw+tW1Z2Sa8OWlgfCcBC8MlXKxAStlorIQUPtr8EhY0ow92RTtPGM3MJYGHc8X0smI7MwOLDnUioWhP0ZpO5MKUEcuwFGgRKTHp0OFfNmA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(6133799003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(11063799006)(261102123227099003)(261022075727099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZPQjZA377VXPktrxhKg8CybTwSxs7e8qJzLRQEqZ4LliVpWc3J4HYBAglNvhPIMEudX5WVIf+uHo3GqkcAQxVAFcr5k0NERG+qNl1G6OTo3ioD/sUCL2FInEN/9ty9SIKBL94vrnn+g7BXIpZax23IGQ5pRMsm5/evm8ep2srb55VQrqu43fue4pGHbc9PQVsAQXs++6ZECeaJTGVA+zsezW89WyxNBi8Y2rgynpAAQ1he13zSvYPQbqKxg+/nKacfKJcMzcmUNsPQXLpSCB4J/0+UmnQnuzNZU3d9TFS9jvVTpJaj7qpa+6W/he5bT2DXOn/Tcum6dy6Xik34S4k0q565WLwzPzm1caNYHRbHbXZvBbjk+DVaPy8c/Qz6zP2MklMEhp6/rPSelw9JAUBgNv2+42dL1IXU0GlWR9N/Gvb5JeThrOZf6Akn1EFYeL
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:43:46.3415 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6addbeee-f58d-46fa-3f71-08df4fb98127
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD6.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3497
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Valentin Caron <valentin.caron@foss.st.com>

Avoid to register SCMI clocks with an empty name. Empty name
signifies that this clock hasn't been exposed to u-boot.

$> clk dump
 200000000      7000055         0        |-- ck_bus_bsec
 0              7000056         0        |--
 200000000      7000057         0        |-- ck_icn_p_etr

$> clk dump
 200000000      7000055         0        |-- ck_bus_bsec
 200000000      7000057         0        |-- ck_icn_p_etr

Signed-off-by: Valentin Caron <valentin.caron@foss.st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/clk/clk_scmi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/clk/clk_scmi.c b/drivers/clk/clk_scmi.c
index 12c7b1e8254..5fe05f2690a 100644
--- a/drivers/clk/clk_scmi.c
+++ b/drivers/clk/clk_scmi.c
@@ -111,6 +111,10 @@ static int scmi_clk_get_attribute(struct udevice *dev, int clkid, char *name,
 		if (ret)
 			return ret;
 
+		/* Do not register clk with empty name */
+		if (!out.clock_name[0])
+			return -ECANCELED;
+
 		strncpy(name, out.clock_name, SCMI_CLOCK_NAME_LENGTH_MAX);
 		*attr = out.attributes;
 	} else {
@@ -128,6 +132,10 @@ static int scmi_clk_get_attribute(struct udevice *dev, int clkid, char *name,
 		if (ret)
 			return ret;
 
+		/* Do not register clk with empty name */
+		if (!out.clock_name[0])
+			return -ECANCELED;
+
 		strncpy(name, out.clock_name, SCMI_CLOCK_NAME_LENGTH_MAX);
 		*attr = out.attributes;
 	}

---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261201-upstream_clk_scmi_update-4e28dd2235ff

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

