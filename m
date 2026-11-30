Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859C7606A335
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 09:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qhgI9G+H;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZG8t5uEW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0877605DA;
	Mon, 30 Nov 2026 09:34:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tLU8SBvfMF08; Mon, 30 Nov 2026 09:34:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0799060670
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796031263;
	b=EgceNwiRaepy19araJiLRdV2DklFMXwt+TEsRxGVy4YNT3+JmTmC2ZsByRTMo/OT4R1u
	 c3ReJp/6wtEeoF1eeXPKVte8vHhAZiRF9d5htjfFcFaCBp4dlXIrWer7KsE1kH8d0oxY1
	 qFW24SDTVXDP5YKxq4bqWmRCjJf6GEixOucxGEdVAYAzkSGqxfGswEnDIIw646OYlHMDp
	 Y8076XVoYn/0JSro+a6F5/e2tjl4pvejWMIZhzgLhZKeFu58q203lZ0pspCECyR8VTZqG
	 rNpVus8NQ3sopTsFnJwR4mOzgkOd8JlsiBmJagQdnppRXNFZvX3ObTor1audZSL/ILQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031263;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:Content-Type:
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
	bh=yLJHSEhcCPEeI9X38aDR3rA2y86DgaUEewlOuftXunY=;
	b=AQq1NBIg/i8npDaKu0wGMl0/DUTAXs94mw5rBk6W9T7/hVLomehP5FBVGipKgzIrfxn/
	 AvqmaN/7BVQ2MGZDT30k9h92vyYPEoTodXPBRiDdStRXUqVANOM9ROr/btXMs5zcDWqbF
	 1pYswooP1J+bk772ldecEkYX4/cEVtWtX5GWRdChaQ5lEunOMUa2N9I/v6VfKqLJnsW1Q
	 7ll2u+9bq20wL7m3kXwGvWcFTZ6JbtX/olhMwcz/0CNC6vYlsvvga4qQovEa1petTTAle
	 HY91ZauXvtGe/bTvCLFfzI3uOMFrTFaTJ781dAVjwgTRtt8JDlXAQQj1CGq2nvGMXQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796031263;
	bh=yLJHSEhcCPEeI9X38aDR3rA2y86DgaUEewlOuftXunY=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qhgI9G+He+O5y0/o2VusOnk8y9TCDIbTW9mRvyHPmdKGqUAulU05lnZFSu5k90KA0
	 LVEGQSDbN2FSzgQWKKd/hUsl4edXHTMGm8SZP3p4sCr4Ub162Jthy+9A43IvBStIh7
	 ejmmUztaUXkNA4aYZ3WliedOd2uQq18aHn6a2mtFFMvgs9cJtl86b3wVkM/N9GVEpT
	 FsOCD4OtacKJLIBkBPkhDV9H8EbwzwWbqIuWWyOyqi8DHUXSw9sX4IMl3Yc9edAROm
	 BCe/7kCIA4suzKUjS7lIg77TSkk2pR5VcnlL4zWcpzhgKu15hkhExCJksWtn5qnTJR
	 grw9OKwWuhR+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0799060670;
	Mon, 30 Nov 2026 09:34:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 263C1D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:34:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0C25D404E7
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:34:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dS7KJNH_lQ6y for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 09:34:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C37C340268
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c110::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c110::3;
 helo=bn8pr05cu002.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=ZG8t5uEW
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c110::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C37C340268
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yLJHSEhcCPEeI9X38aDR3rA2y86DgaUEewlOuftXunY=;
 b=ZG8t5uEWDcVN41nGHylQFBZ/GHr9UOrke0DuJsqm9gKP4XKhhWH1a6OrR52C+EFMcxE2oIC5YUVKib8u9VSEHbuTeTi+Tbqqcbr+vwB+unt2vzM82H9Oz1K+TrJ0MKoQH8SMofdSWrY3gPCSVoOUidRJaI7oyjzPPHxiO45MHhw=
Received: from PH7PR17CA0027.namprd17.prod.outlook.com (2603:10b6:510:323::13)
 by DS4PR12MB390639.namprd12.prod.outlook.com (2603:10b6:8:50f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:34:15 +0000
Received: from PH3PEPF0005961D.namprd05.prod.outlook.com
 (2603:10b6:510:323:cafe::46) by PH7PR17CA0027.outlook.office365.com
 (2603:10b6:510:323::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 09:34:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH3PEPF0005961D.mail.protection.outlook.com (10.167.243.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 09:34:14 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 03:34:10 -0600
Received: from localhost (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 03:34:09 -0600
From: Michal Simek <michal.simek@amd.com>
To: <u-boot@lists.u-boot-project.org>, <git@amd.com>, <hs@nabladev.com>
CC: Tom Rini <trini@konsulko.com>
Subject: [PATCH v2] i2c: mux: Inherit bus speed from parent when
 clock-frequency is missing
Date: Mon, 30 Nov 2026 10:33:54 +0100
Message-ID: <8b492db4abfec0da73d421c9e290a03629e7444c.1796031232.git.michal.simek@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3174; i=michal.simek@amd.com;
 h=from:subject:message-id; bh=MNylxAzKFWgR3PUghctH4kedN3crzevG8s7Z0cuTpG0=;
 b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWTzOnPX2cUfFDnNYHhg0Znv6y/ESnxadH/e9TuySxwD3
 W0YeJjEOkpZGMQ4GGTFFFmmM+k4rPl2banY8sh8mDmsTCBDGLg4BWAiofcZ/nsGlXIePd2ZEvza
 Lvm65A6H45a8Knst97bHNG26fUV5YQbDX/Gbv8rq4me2TDMwnHJnwdSV8Yc2HL7HFNMRNrk1dlL
 uXh4A
X-Developer-Key: i=michal.simek@amd.com; a=openpgp;
 fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF0005961D:EE_|DS4PR12MB390639:EE_
X-MS-Office365-Filtering-Correlation-Id: 052b4046-584f-453c-f177-08df4ec5193b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: TWUo9oFaOzrfOpd+MNKIDQwvaBkWyBZZ0yKUdtAbz0Jq5cDYq24z7IuWdkpuALoFNwIalvI5WtP83wqk//oDhDaBGzl9Ns4KzZ50a0I4K8MMNPXtKqlIqBcAz9WxYyTEMjmLuX+W4tS5PcoYazLBCXifhFe6WbEUJ7rh3CLHERKn6fliRn/JzRB1bShvW+XzFUrF+sOggOZ4MXeu4JAO9U5QJQjqFfl0fCansRyGyMMtDo/WYR8CX0TmFoYKZ3bAYUWje+u1McszugsTzQe8rEtCmUrPHlbN/WffeTcqekgtHTvWnK2xIXiB2j53qVDzG6DCVvL1X4P0ovN+gugckgKSdR8J/QQrB1QS3SnED8uT6SOJO8XIHAv3WTqIjII7SGqqQhCi2wfTAHfqM3URFG8+Y5qGO5/32Fn5BI2cvSd5Exo0DMZpjqm48JFoMpgC2DMkwZps66g5YHn7+JyGMkypM3pBQW/lz49oa6WKosxJarMxeJ2wz5u8sVyJ4RMt9ZIu86DQ7Syb8+dl5vQffqoWiD3goLfC+D8XSsqewszQJpPW8yPXX0UUdT6+A9OX+mwEuatPiXnR19Z4YLn9rCKpCIeVGh12AWZ/qrsnBxEB+pHCVT8AeybbbDw6DWSTcUlIIuPZLfYG6PJxjsXOwHAOmPPIB+N/DeZSe0+5EvnqHWKrGIdk+9U+pSYLY0VLPihZ8ve0wBKkCFDk1Fljag==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zfESbZSpJ4tojJ0wfUv+FiMdsNDhXLiLKzfiXHBAA6/sUQAQtVkt+nF1GSlGs+pzfxMHTJkH7sJIaYgtBXSeMMTk+EyEf9r3l3mXi0TAQ38gjnJ3GMoCCBopYig9vzZRmjbsJdE6LgxZ57JxHTWttH5is9NLG/XaT23CuXYwrJn6Fyw780lZjWpi0i3IhCpkKR2OjguJgC/63rX/DIlpccNKPodmcZu+rcH62MHu0RBoPZazOnIbMWaqQcuGcXcQcQl+h3ZBqTz88kkR7IGKJfqrcf3Z1XBdDb+1u0V7+dYVqkydoducb0zYuH/plSQG0AnfkGYkCIYzZWuQ0g5UOw6hLotHjlGVsxE/g2HQLoNYHhSWdsBRmSgBtjks6W2+7eOuQnfgESBTveae8znv+g/npKS2wPl/Iw7JIkmqj1ztUWJ0p7615bSOE3vEnF67
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:34:14.7662 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 052b4046-584f-453c-f177-08df4ec5193b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH3PEPF0005961D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB390639
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every i2c mux channel is a UCLASS_I2C device, so i2c_post_probe() reads
clock-frequency from the channel node. Channel nodes usually do not
describe it and the I2C_SPEED_STANDARD_RATE fallback is propagated via
i2c_mux_bus_set_bus_speed() to the upstream controller. That silently
lowers e.g. 400kHz configured on the controller to 100kHz as soon as
any device behind the mux is probed.

Keep using clock-frequency when it is present on the channel node but
otherwise take the speed from the upstream bus without reprogramming
the controller. Add get_bus_speed() to the mux bus to report the speed
of the upstream bus which also handles nested muxes.

Signed-off-by: Michal Simek <michal.simek@amd.com>
---

Changes in v2:
- Check parent (Heiko)

 drivers/i2c/i2c-uclass.c           | 28 +++++++++++++++++++++++-----
 drivers/i2c/muxes/i2c-mux-uclass.c |  9 +++++++++
 2 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/i2c-uclass.c b/drivers/i2c/i2c-uclass.c
index bb32ebd9981f..fa9eb5f258d1 100644
--- a/drivers/i2c/i2c-uclass.c
+++ b/drivers/i2c/i2c-uclass.c
@@ -729,14 +729,32 @@ static int i2c_pre_probe(struct udevice *dev)
 static int i2c_post_probe(struct udevice *dev)
 {
 	struct dm_i2c_bus *i2c = dev_get_uclass_priv(dev);
+	struct udevice *parent = dev_get_parent(dev);
+	u32 speed;
+	int ret;
 
-	if (dev_has_ofnode(dev)) {
-		i2c->speed_hz = dev_read_u32_default(dev, "clock-frequency",
-						     I2C_SPEED_STANDARD_RATE);
-	} else {
-		i2c->speed_hz = I2C_SPEED_STANDARD_RATE;
+	/* An explicit clock-frequency always wins */
+	if (dev_has_ofnode(dev) &&
+	    !dev_read_u32(dev, "clock-frequency", &speed)) {
+		i2c->speed_hz = speed;
+		return dm_i2c_set_bus_speed(dev, i2c->speed_hz);
 	}
 
+	/*
+	 * A mux channel without clock-frequency inherits the upstream
+	 * bus speed instead of forcing the default rate onto the controller.
+	 */
+	if (parent && device_get_uclass_id(parent) == UCLASS_I2C_MUX) {
+		ret = dm_i2c_get_bus_speed(dev);
+		if (ret < 0)
+			return ret;
+		i2c->speed_hz = ret;
+
+		return 0;
+	}
+
+	i2c->speed_hz = I2C_SPEED_STANDARD_RATE;
+
 	return dm_i2c_set_bus_speed(dev, i2c->speed_hz);
 }
 
diff --git a/drivers/i2c/muxes/i2c-mux-uclass.c b/drivers/i2c/muxes/i2c-mux-uclass.c
index 7f4eb914af2e..1a00f79764ef 100644
--- a/drivers/i2c/muxes/i2c-mux-uclass.c
+++ b/drivers/i2c/muxes/i2c-mux-uclass.c
@@ -169,6 +169,14 @@ static int i2c_mux_bus_set_bus_speed(struct udevice *dev, unsigned int speed)
 	return ret ? ret : ret2;
 }
 
+static int i2c_mux_bus_get_bus_speed(struct udevice *dev)
+{
+	struct udevice *mux = dev->parent;
+	struct i2c_mux *priv = dev_get_uclass_priv(mux);
+
+	return dm_i2c_get_bus_speed(priv->i2c_bus);
+}
+
 static int i2c_mux_bus_probe(struct udevice *dev, uint chip_addr,
 			     uint chip_flags)
 {
@@ -213,6 +221,7 @@ static const struct dm_i2c_ops i2c_mux_bus_ops = {
 	.xfer		= i2c_mux_bus_xfer,
 	.probe_chip	= i2c_mux_bus_probe,
 	.set_bus_speed	= i2c_mux_bus_set_bus_speed,
+	.get_bus_speed	= i2c_mux_bus_get_bus_speed,
 };
 
 U_BOOT_DRIVER(i2c_mux_bus) = {
---
-- 
2.43.0

