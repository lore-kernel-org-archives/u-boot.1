Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD82606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 07:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MxXHMPLQ;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FSNZ2/59
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0CAFF868B7;
	Thu,  3 Dec 2026 07:11:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fyUKkwjzlH1y; Thu,  3 Dec 2026 07:11:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 52885868C9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796281904;
	b=mTh+MYWgm0f2KxDqDZP9dtEsNM7DjVwX1c/FlR75kddJ1mhxzSpo04Ub2G59JzNgvreR
	 5KPUcWrdVJa38CsYuKpYxlCiGRfKh8XH0njzHxA6g/4wOJLuwwjikLnZRbFS54bd43zJF
	 Ph8oCokmni+qWxaoDDzfGxOPP/MgVFuio9ecU18X+aKOMLx4MsJy6VeRZ4nvXmY6efjOY
	 aiZ508FBdRU+VR1Z2UdpxBy6ht98ripEUPiqF2x81edF9FIdlA7yMAc3/XXPOubFgMzJf
	 1wIsXyfqzMJRsRjM7NXODGESoE2dOyjp2mOISVE1XCdt5RgS8+OKseX/Yf95SsqV04Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796281904;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=y3021bQKP02YtmZ29n+oSUOCSVVNRYSDKE3F53/8HA4=;
	b=oVaXBcZ5sSpTgFB+ERfx1BM6i/l1LUtCXjVLuLZklRJTH+C+UwS8zRsOM/FngvFDBO5o
	 WIVs3TU3lY6p/VrrOU1Kyef/PkN3MTMieOugCgIzVnHnkaoSlIzx08D/AocI96N6TZ9w6
	 1Ienr0ngyzFmsRzJzEH+nA93YrXeRi3BQbcvmuOhq4jcLFOLtNmI2M+Tw5a1zY7KJB5f/
	 WCDD98goh6LmuyUtdNQU7FFZdFqEttfsYbr1icY99zdeIlVbREQ0FDFcq6WB8ddC/vsow
	 LZK8r5VEssgTqTYC/w7S5xty6eV9rWNNmRdU41gyQtOReE8to7fXL1WMBKazK4EntmA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796281904;
	bh=y3021bQKP02YtmZ29n+oSUOCSVVNRYSDKE3F53/8HA4=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MxXHMPLQt1bcZSjE/VjGXwHjAHx33zkte55Zo/Oj1WiaapatvWUEH9maPAtpk+nwp
	 jH5Qgm4wC5ClxgLwcnGF99UdGvafrmJhZ40Fj52NVnyR2djmKLYAn38A1S7xH7f0rg
	 xIwKdOwt3WnziO9K1ulL0jrDamQlAGKRdrU1+nQJWyBh0Snc/7Kk2l512ZdMl/Oamq
	 v44+AyH5t0zUpaZZJuxSuk5c3d6d4ogyW52dh0bNl5ec2jCP6njgc/3kVLTapUYRlk
	 cOQiyOeW2ZDtDWAdVx1QkXMsEaPuUcFrCoLVUmY2UVgfVWd01oEllo7v+9/1iJmx1g
	 ZYmDGujr3NgfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 52885868C9;
	Thu,  3 Dec 2026 07:11:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D9FEF3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 07:11:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D707661ACA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 07:11:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BNFcQfvGFmdQ for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 07:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 190AD61ABB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=pranav.sanwal@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=FSNZ2/59
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 190AD61ABB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 07:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y3021bQKP02YtmZ29n+oSUOCSVVNRYSDKE3F53/8HA4=;
 b=FSNZ2/59/Ra9s5FV++HIcZjIKH5ktiuYa/vWK1IDUwF/CXmgS5dSaaozVPwq1z3Ahylc9eU0BmPbRWj99N+9I/wVsmWynsK3HLYL9TAGsqO0pvz2KZWTJo0ZGOKEc36W2IJBbc8hbqsanKkKISdF+jueXms+ct0DbeDrlgCLat8=
Received: from CH0P220CA0022.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::24)
 by CH3PR12MB7642.namprd12.prod.outlook.com (2603:10b6:610:14a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:11:33 +0000
Received: from CH3PEPF00024580.namprd04.prod.outlook.com
 (2603:10b6:610:ef:cafe::76) by CH0P220CA0022.outlook.office365.com
 (2603:10b6:610:ef::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Thu, 3
 Dec 2026 07:11:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH3PEPF00024580.mail.protection.outlook.com (10.167.252.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:11:32 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:11:31 -0600
Received: from xhdamitn41.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 01:11:30 -0600
From: Pranav Sanwal <pranav.sanwal@amd.com>
To: <u-boot@lists.u-boot-project.org>
CC: <git@amd.com>, <michal.simek@amd.com>
Subject: [UBOOT PATCH 2/2] pci: dw_amd: Release CPM6 controller reset before
 link training
Date: Thu, 3 Dec 2026 12:41:20 +0530
Message-ID: <07820eb6163b677708c3e5ce33ce3a10211f5858.1793351784.git.pranav.sanwal@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1793351784.git.pranav.sanwal@amd.com>
References: <cover.1793351784.git.pranav.sanwal@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF00024580:EE_|CH3PR12MB7642:EE_
X-MS-Office365-Filtering-Correlation-Id: 97d1805c-6c0a-4ceb-621c-08df510ca8e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 0ZDg5883/jkOlL2z2CusAZBIb3tWtJOPXBV5p3KoY45Ym/ZLlVeJ3pS3ygq4zuV0nRuPL5+XcXJi8c7z5/hP4XU1jK7Oivxy8P+KCkPnIxy1G6+ab/dcyI6L1KMwiCKj0rK84reB/Tvlk4k3At399OHzDpyoha9vjHrP0ZhuIxqc46W5n1Zfbl0PGhhVIsToifsgx44kBKgGXSaDjPh376idGfiwch/FedVu0hnp/qs5JOBSomrkf3bvJKtEfeidPq1yv/kG9HZNnjMVowXumpO6D7Gpj+fvIT+nxyxao7asTTNuhHSHTB+FSWtGVaazR+poloGcgF6+5rK+kDQpkb6YAdwoYiIlRy13tYK7L1WCaA/W8tvz5uat51YUC+qXKCVAZ5gjE12R3unL+n5uFdvCsamv0KSXPOKevcG/10XdXbivGJDX4AaBzY3B+paoLiD4b4gXavh9qbFwsLeWP6GqfW5uYfVj081gV0R+ltzBRLlslvGur8QtUTWGAUoOGZqJVI12gaclmg/lFDMB/4IbEnwfV5Qt6TXVzL1efnfKNaNxZ3D7Y8770pnGi62fQcvkGtJgb1vKrRkQLDzMjcoomHNLCzbS4e8antfXlKFTp/MGEN55E1Tp778ybeGxE0u20rGnsdTRwM/XRIiQMXJaBKxMNwPghDj9DDF0vQkI7Xa5Tqysw0X4nS0DJoMZ7fgpxbgpB4rPqwXNcJwTfg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: y/8soPtJV5/X4EjYgcOwzxtZhMICYHblIIREYmCVC0Ca0R355tPsINOyXIZW6TKZANKXl1vzHh0g/rqGrAiA4mc9YIBKC+yfMbwOcFvSaXAKg+05p2e5NNWcmj9Od6ur8iTRiEobCptIoFeDBG9JIhXIFgu/PaNnfOSKKoZS7L2LyywoZZjwswWLW4l9ENqS/s8+ZfUsGx2/I7jEH5lkWXXpoXWahhz54qGQ7vgPZnhW/vO9m4Y+qkaG/t0/T6gWfyPTe+bfsfw/OLJ0qkAIQO2tDXJdQwoY8Cte/+ria76iUdqAQoyTTZfnOmg0bTDJw20VdsEKIXxGMuI9eodQrd24POzAk6y1+LET6x5mC7ujnDOAK7xv3VPpPpHwKo4nauYCpX2s4MQoUJx+ZHqkZuEL41LLixOWn/CPZ3ngIleCjZleXwsviRluC3frqaBS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:11:32.4372 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 97d1805c-6c0a-4ceb-621c-08df510ca8e1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF00024580.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7642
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

The CPM6 PCIe controller comes out of power-on in reset and must be
taken out of reset before the link can be trained.

Acquire the optional controller reset from the 'resets' property and
pulse it before host init on CPM6. A missing 'resets' property (or
reset support not being built) is not an error; any other failure to
get the reset fails the probe. MDB5 is brought up by firmware and is
not affected.

Signed-off-by: Pranav Sanwal <pranav.sanwal@amd.com>
---
 drivers/pci/pcie_dw_amd.c | 45 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/pci/pcie_dw_amd.c b/drivers/pci/pcie_dw_amd.c
index 9e545d6ec7e..9b06176bffb 100644
--- a/drivers/pci/pcie_dw_amd.c
+++ b/drivers/pci/pcie_dw_amd.c
@@ -9,6 +9,7 @@
 #include <dm.h>
 #include <log.h>
 #include <pci.h>
+#include <reset.h>
 #include <wait_bit.h>
 
 #include <asm/gpio.h>
@@ -68,6 +69,7 @@
 /* PCIe spec timing requirements */
 #define PCIE_RESET_CONFIG_WAIT_MS	100
 #define PCIE_T_PERST_WAIT_MS		1
+#define PCIE_T_PVPERL_WAIT_MS		100
 
 /**
  * enum amd_dw_pcie_version - AMD DesignWare PCIe controller variant
@@ -193,6 +195,42 @@ static void amd_dw_pcie_host_init(struct amd_dw_pcie *pcie)
 	pcie_dw_setup_host(pci);
 }
 
+static bool amd_dw_pcie_is_cpm6(const struct amd_dw_pcie *pcie)
+{
+	return pcie->version == AMD_DW_PCIE_CPM6_HOST0 ||
+	       pcie->version == AMD_DW_PCIE_CPM6_HOST1;
+}
+
+static int amd_dw_pcie_ctrl_reset(struct udevice *dev)
+{
+	struct reset_ctl ctrl_rst;
+	int ret;
+
+	ret = reset_get_by_index(dev, 0, &ctrl_rst);
+	if (ret == -ENOENT || ret == -ENOTSUPP) {
+		dev_dbg(dev, "no controller reset\n");
+		return 0;
+	}
+	if (ret) {
+		dev_err(dev, "failed to get controller reset: %d\n", ret);
+		return ret;
+	}
+
+	ret = reset_assert(&ctrl_rst);
+	if (!ret) {
+		mdelay(PCIE_T_PVPERL_WAIT_MS);
+		ret = reset_deassert(&ctrl_rst);
+	}
+	if (ret)
+		dev_err(dev, "failed to pulse controller reset: %d\n", ret);
+	else
+		mdelay(PCIE_RESET_CONFIG_WAIT_MS);
+
+	reset_free(&ctrl_rst);
+
+	return ret;
+}
+
 static void amd_dw_pcie_request_gpio(struct udevice *dev)
 {
 	struct gpio_desc perst_gpio;
@@ -278,10 +316,17 @@ static int amd_dw_pcie_probe(struct udevice *dev)
 {
 	struct amd_dw_pcie *pcie = dev_get_priv(dev);
 	struct pcie_dw *pci = &pcie->dw;
+	int ret;
 
 	/* Set first bus number */
 	pci->first_busno = dev_seq(dev);
 
+	if (amd_dw_pcie_is_cpm6(pcie)) {
+		ret = amd_dw_pcie_ctrl_reset(dev);
+		if (ret)
+			return ret;
+	}
+
 	amd_dw_pcie_request_gpio(dev);
 	amd_dw_pcie_host_init(pcie);
 	amd_dw_pcie_start_link(pcie);
-- 
2.43.7

