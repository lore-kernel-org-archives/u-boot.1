Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821D5606A681
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XT6+bxab;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pp/MPOYS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 559AD40BBC;
	Thu, 10 Dec 2026 10:14:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CN4zHHbXbNeG; Thu, 10 Dec 2026 10:14:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6FCF2406B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897672;
	b=SlZQqmgTLVkKPz6Il1tCNs45BUalk+1hOJyTCSiZeVBdMur5yisorYSGjbumPoxVO8Aw
	 pWtxkMysy3Uuvw0x7pQp+Rt6VzBo5jE2vQVn3/zF0WzbEkN0bM/+dfOEesyvniGygu39S
	 FzXap18WDD1MIRd/c8m6AyuBuxG4IsCA6+Me5I/w5h8RA49RxhcBX61FyEwBDHDtL0+QD
	 LtFBFlqRqYIWSCtIwcf+cL0ozCzKOhaUjulOCcxiojL2CFAOcmH6UcH1h+qo79YF3xx5N
	 zOgWQpEdI1SdOE55tI1mboSkx1Ys6YpXj78HBDKBaOmTsiykdFRuyiKB17bqxw/QyyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897672;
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
	bh=dRb0rFoXin8ubgluTUryhNyjgv85YtsVZe+2EC62n6I=;
	b=OYOAcnfvFJHImaziSoux3nAEeUF0EKW0fT/6pRarcLrm9k77kLN9797KzK8HsXso2stE
	 TwvqCvClr9sZHMicBLWAUo96gOuA1rJ0eS/Yak5/VTzWAXwMv70jW2KE27ftZq18z27Ja
	 o2c2Rry+M5W2I0CZpPKoz1B2i/PttcPvBcirKPfnh5sX0jxsD0j2VLI5IVm3eJ/Yn7SMD
	 XAgkAbfKxMN2c4UXb601PLvUBCoMF1RF8TRSM0bgiYK5q0x8xrfTc3zxe/IayFQ3vs62R
	 mIb83ixH7bleaT6uU3B+mBVYgILaayLcW4gj61/UxhJGgFPYMNJUzJGrhlYEFYngT6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Pp/MPOYS";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796897672;
	bh=dRb0rFoXin8ubgluTUryhNyjgv85YtsVZe+2EC62n6I=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XT6+bxablhmaHsvmS+pQyfeyqeh9Ok3zbQLNGI0K3+syuq1DvHF02PuUFhOc1Rd1P
	 9XV72Mdll2B/VJF3RmGhezfsLdsAQ+DmbYMgJPfB9kbsJn0BwwTZeXKvwYilFpjEq4
	 q82yLJTAwF/MPRFd3JOja4Bou3MZrI+U/A7ZZfWB/7J1lVZabemNzixM+1CtjwXkXM
	 x8g0FOgVALSjSW+s3Na4NR6UuKV7VGJUaVZ4mXCyQ1zBo5Uq579w4WsKflXaxM0zCO
	 ENErG3WxQMAUrm78+XTutwnI7ZLiRflbPQ4bihVu32dNmf/VWazDSlwzTCD/N/ibnL
	 B1irSegeNwCUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FCF2406B2;
	Thu, 10 Dec 2026 10:14:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 49912426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2F055406B2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jLfZLe2KNMMY for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:14:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4CFAD40411
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=pranav.vinaytilak@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=Pp/MPOYS
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4CFAD40411
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dRb0rFoXin8ubgluTUryhNyjgv85YtsVZe+2EC62n6I=;
 b=Pp/MPOYS97HUPrgVsbpc62geDoIMWhIR9zDsaxHRPyrz6CMOc7f4s3Me6QV1iPkMkJhradxvytrqMeI5ZoUyvziWV9ePy0WXbWN29/HJiaKI5EgUqy0ZZL+PnRENNMTwLrtagOT3T1LIIxQiJ3JEk9eDa3SwiIt1E5Q8o3Db6G8=
Received: from MW4PR03CA0255.namprd03.prod.outlook.com (2603:10b6:303:b4::20)
 by IA1PR12MB8311.namprd12.prod.outlook.com (2603:10b6:208:3fa::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:14:23 +0000
Received: from SJ5PEPF000001E8.namprd05.prod.outlook.com
 (2603:10b6:303:b4:cafe::3c) by MW4PR03CA0255.outlook.office365.com
 (2603:10b6:303:b4::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:14:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001E8.mail.protection.outlook.com (10.167.242.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:14:22 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:14:21 -0600
Received: from xhdpvinayti50x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:14:19 -0600
From: Pranav Tilak <pranav.vinaytilak@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Pranav Tilak
 <pranav.vinaytilak@amd.com>, Jerome Forissier <jerome.forissier@arm.com>,
 "Tom Rini" <trini@konsulko.com>
Subject: [PATCH 3/3] net: xilinx: axi_emac: Make RX filtering configurable via
 net flags
Date: Thu, 10 Dec 2026 15:42:27 +0530
Message-ID: <20261210101314.2917153-4-pranav.vinaytilak@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210101314.2917153-1-pranav.vinaytilak@amd.com>
References: <20261210101314.2917153-1-pranav.vinaytilak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E8:EE_|IA1PR12MB8311:EE_
X-MS-Office365-Filtering-Correlation-Id: 8660abb7-e6e6-473a-251d-08df56a65c89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: E0Rj6nVB1SCRC1kTgTy6/RMPIVyub1B/HAMf5wSg8EEm2kdAF4C5BR/fCvygXv9nLp+/Wm24h/BTEDOlzg+XmpMKo7+WPcg0I9UEtvec83Zq+tkKUF17c9DpqAM2uI0A6vHMbKXnshxO2Z92IfOPQ8yUAovgAdqxe192ivR/kf4FOis8sWDXLtiR6Cq0/PdLukRVeqnr3iFq8rt2N5INCcWUdjuniZAbBpeLVev6NXVBB2556QpTFdSOaSaFc0kXir5iEDIUcP/vowSyeJchEiR3KuAD46lMQ9LoQt5aWiZfwsf3rebq3X7UIsbPWrL6JRnCcqp0wskmMoohqYnfvZ/DhJ2jMz+7zjNYGUZcKRScZ+MGljbAhTwy5M+aZTfR7IDak48InIbAbke3uOsSrFV2qzlTkd9dYWMzmNs5d82i6UWn6cMCQHXWR27+dyXvSPfVA99ZEfrcckZH+csOD3IKFO4iRF0HxcW4gdvITvGL/CNRIoYALoPTUQKmi4yjFZIElvMc6eNkCklSLozwWGTlCfOKZH09tT1uQtBJfN2jgRJKnOLrE60z86byzfuE0Rova4kgxaEximr3qjZYiED4ItabU8iIhbBIDM1GDuqj5uchMIUvIdlAMSktaEv5om5vBjY0dbxW3RdEv/NNoE/2Vq3ChQXXW2tq2Te1Rob6MZOiH//T+qAwMA++0EO7jFEIyPzWJRU5iOmZF04x9A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +A7CA8Czo7qbNynj3aWs6Uya7bC2OrcTasRXVCpzEbRad2MzrIpoExJbQXJWaLin+P31uEMLEtGcjhzzLIdygqAt0EYHkJqC4jsJhT/14ZXPIjCBF72hly5PzQRJuDCZzWBKMsMHe7ebvM+MGMkWxvJojg4E4bxEQXI5EJoM4ij+Z5nzASyPbQnkdt/jTXxSjN5C2U2O7+fm2YupcDiQshSztL9rtbN+cdGGqXnNUBIJFCdruUM/gvzQbnfLcXp6Zm/F7TnvNQPfdDEwKO0vmc6eC9AbzgK+TspTAmCxH8/aziMR3wf2ONMjr0HExW5yb3A08vLVK+YGIqywAygNd+RkXFx12q6r0F/uJ0v7PnL4UuJ5aIUS9GQSa3fnLa4fZtPEouDhPm4PsqP6X8Q7kCTlbRjK1E32pT5a/d6wAR1VBapSQQdp+IifJxmGF5Tt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:14:22.5947 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8660abb7-e6e6-473a-251d-08df56a65c89
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8311
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 54bd858843c3 ("net: xilinx: Reject broadcast and multicast packets
in AXI Ethernet MAC") unconditionally makes the MAC drop broadcast frames
and, without IPv6, multicast frames. This breaks setups which depend on
them, like QEMU slirp.

Use the RX filter flags from the Ethernet uclass to program the reject
bits of the RAF register instead of hard-coding them. Broadcast and
multicast are accepted by default, and can be dropped at runtime with
"net flags <dev> broadcast|multicast off", which is applied immediately if
the device is already running. The compile time CONFIG_IPV6 dependency is
not needed anymore.

The 10G/25G variant has no RAF register, so it warns when non-default
flags are requested.

Fixes: 54bd858843c3 ("net: xilinx: Reject broadcast and multicast packets in AXI Ethernet MAC")
Signed-off-by: Michal Simek <michal.simek@amd.com>
Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
---
 drivers/net/xilinx_axi_emac.c | 57 ++++++++++++++++++++++++++---------
 1 file changed, 43 insertions(+), 14 deletions(-)

diff --git a/drivers/net/xilinx_axi_emac.c b/drivers/net/xilinx_axi_emac.c
index 1ea81fe1830..c4d5566c11c 100644
--- a/drivers/net/xilinx_axi_emac.c
+++ b/drivers/net/xilinx_axi_emac.c
@@ -488,7 +488,42 @@ static int xxv_axi_ethernet_init(struct axidma_priv *priv)
 	return 0;
 }
 
-static int axi_ethernet_init(struct axidma_priv *priv)
+/* Translate ETH_RXF_* flags to the reject bits of the RAF register */
+static u32 axi_emac_rx_flags_to_raf(u32 flags)
+{
+	u32 raf = 0;
+
+	if (!(flags & ETH_RXF_BROADCAST))
+		raf |= XAE_RAF_BCSTREJ_MASK;
+	if (!(flags & ETH_RXF_MULTICAST))
+		raf |= XAE_RAF_MCSTREJ_MASK;
+
+	return raf;
+}
+
+static void axi_emac_apply_rx_flags(struct axidma_priv *priv, u32 flags)
+{
+	struct axi_regs *regs = priv->iobase;
+	u32 raf = readl(&regs->raf);
+
+	raf &= ~(XAE_RAF_BCSTREJ_MASK | XAE_RAF_MCSTREJ_MASK);
+	raf |= axi_emac_rx_flags_to_raf(flags);
+	writel(raf, &regs->raf);
+}
+
+static int axiemac_set_rx_flags(struct udevice *dev, u32 flags)
+{
+	struct axidma_priv *priv = dev_get_priv(dev);
+
+	if (priv->mactype != EMAC_1G)
+		return -EOPNOTSUPP;
+
+	axi_emac_apply_rx_flags(priv, flags);
+
+	return 0;
+}
+
+static int axi_ethernet_init(struct axidma_priv *priv, u32 rx_flags)
 {
 	struct axi_regs *regs = priv->iobase;
 	int err;
@@ -533,18 +568,8 @@ static int axi_ethernet_init(struct axidma_priv *priv)
 	/* Set default MDIO divisor */
 	writel(XAE_MDIO_DIV_DFT | XAE_MDIO_MC_MDIOEN_MASK, &regs->mdio_mc);
 
-	/*
-	 * Reject broadcast and multicast frames at MAC level to reduce
-	 * unnecessary traffic processing. Multicast rejection is only
-	 * enabled when IPv6 is not configured because IPv6 Neighbor
-	 * Discovery and DHCPv6 rely on multicast.
-	 */
-	if (!IS_ENABLED(CONFIG_IPV6))
-		writel(readl(&regs->raf) | XAE_RAF_MCSTREJ_MASK |
-		       XAE_RAF_BCSTREJ_MASK, &regs->raf);
-	else
-		writel(readl(&regs->raf) | XAE_RAF_BCSTREJ_MASK,
-		       &regs->raf);
+	/* Apply RX filter flags (see "net flags") */
+	axi_emac_apply_rx_flags(priv, rx_flags);
 
 	debug("axiemac: InitHw done\n");
 	return 0;
@@ -609,9 +634,11 @@ static int axiemac_start(struct udevice *dev)
 
 	/* Initialize AxiEthernet hardware. */
 	if (priv->mactype == EMAC_1G) {
-		if (axi_ethernet_init(priv))
+		if (axi_ethernet_init(priv, eth_get_rx_flags(dev)))
 			return -1;
 	} else {
+		if (eth_get_rx_flags(dev) != ETH_RXF_DEFAULT)
+			dev_warn(dev, "RX flags are not supported by this MAC\n");
 		if (xxv_axi_ethernet_init(priv))
 			return -1;
 	}
@@ -905,6 +932,8 @@ static const struct eth_ops axi_emac_ops = {
 	.free_pkt		= axiemac_free_pkt,
 	.stop			= axiemac_stop,
 	.write_hwaddr		= axiemac_write_hwaddr,
+	.set_rx_flags		= axiemac_set_rx_flags,
+	.rx_flags_supported	= ETH_RXF_BROADCAST | ETH_RXF_MULTICAST,
 };
 
 static int axi_emac_of_to_plat(struct udevice *dev)
-- 
2.43.0

