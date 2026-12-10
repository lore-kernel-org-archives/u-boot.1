Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE84606A686
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MPixUSIY;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T0BzGYzt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CE1581EA5;
	Thu, 10 Dec 2026 10:14:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ATLsSa3CNMKL; Thu, 10 Dec 2026 10:14:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6CEC81F89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897667;
	b=dlkkNlaLyeteFR3FlWHj8f59o3kGZlg30BuSsgFdQqY3rx8ME/PaVFiVEQwBA00Ktnst
	 aSO9QixvQliODeRb3HV1TPkEZLGWw5OeFYMP1KBdMK4gY8ftSxNHL3XhbRg5bOI7skhGW
	 xyGR5DbHMEwlxWmrEIBWP1wEizBZa1Pni1JMmX2uhU17yqjIR9HbfWPGut421czd2hFmI
	 ijd6reml8UPNgJHa19ZgqEEid/m91R8OnBK4t1OOJiYGh7wVqdU1kbagabsbxsBWH79+j
	 gYACFBye9hf2JXCCahrXH6XSyXrBky6YLYRqnv/YdX/QPlr0k0Qgc0EIi2hN6DdlL5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897667;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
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
	bh=3QPxKZEug1PzSTNfH19NsGNUV4HqYVPwaW9LKRq0N9Y=;
	b=ndq58MsdfUbSxKOPssgKMi66gnjhSAo8C0Rze/wxo6hVMQjCioFNtFvcoDX1Vv5zR7WB
	 q3LDrgWW7fcQTHz47r5sS/tsF845mkRP1yiUVvUZoc0gul0g390NLl61iwDM+pBY7GilE
	 MUkPvvrISmU+VNnL+9W87zaI17CNrKIxZ3a+Sf/VDEY6yLlx26Zd5x+oSSZVLFWuRNOhm
	 /1HFpiVuBj2QvTZ+Ciq8dlvCSRV8SOHBiot1x3Mii2clK7W9OmUNTC6vGawfd8ZRZr4st
	 5Po+FWeM1MOEq9ZOJHo40eFHkLKHc8UXBtK0BmDRqsgOK9jq+w5cfdA9JBBt3Zw/yOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T0BzGYzt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796897667;
	bh=3QPxKZEug1PzSTNfH19NsGNUV4HqYVPwaW9LKRq0N9Y=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MPixUSIYXKLA173YprxWEMI61pWCZIkmjwFllfqeNusZPUe5Bcy78ZPsvu3pswix/
	 b6LKCkgA+tTBlDEhWHATTJQJDruqOA/SbRNIMk/bZRQICsF7MjZXNRKh089oo+KLdL
	 QOVxPWU4W1oHQKllhtuhDgj+RKNo0BqdS8KqPoKz/+k/PoUqj8pxCa6rtbV7cg7Z7g
	 fLJ6JUOjDtMdjAmgmTPwQdZ1DAVtHS9GpNqEIxRsdAaq67FjH1VlNeOu9SD+D14Xbq
	 DEsjdo7eVl53Fldz+2GF0K2KZ/neRnBwrB1HrEtU2h5HEpz6E/B9Ns3H06Z9FMiMxP
	 b2ux52m6zcriA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B6CEC81F89;
	Thu, 10 Dec 2026 10:14:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 90977111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D53E81F89
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rNJ7Ktsccf2w for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:14:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A4B4781EA5
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=pranav.vinaytilak@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=T0BzGYzt
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A4B4781EA5
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3QPxKZEug1PzSTNfH19NsGNUV4HqYVPwaW9LKRq0N9Y=;
 b=T0BzGYztwFl6t0nb/tWsLodtArFYM2nzK+ispQtl1V6nbXe3gpNOLF9S5uj0dRTUyO/t5h9EKJjPj5aTciCzsJnaZfpocOG10PIQotSTXjIhYisAiLrdcMgj+GmSSRZhJPFad+FiW0lriwmhAxaMtO1WgIgN60ND6bJTCoE2q00=
Received: from MN2PR13CA0007.namprd13.prod.outlook.com (2603:10b6:208:160::39)
 by DS7PR12MB6359.namprd12.prod.outlook.com (2603:10b6:8:94::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:14:17 +0000
Received: from MN1PEPF000793FB.namprd05.prod.outlook.com
 (2603:10b6:208:160:cafe::9) by MN2PR13CA0007.outlook.office365.com
 (2603:10b6:208:160::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Thu, 10
 Dec 2026 10:14:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN1PEPF000793FB.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:14:16 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:14:16 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:14:15 -0600
Received: from xhdpvinayti50x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:14:13 -0600
From: Pranav Tilak <pranav.vinaytilak@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Pranav Tilak
 <pranav.vinaytilak@amd.com>, Jerome Forissier <jerome.forissier@arm.com>, Tom
 Rini <trini@konsulko.com>
Subject: [PATCH 2/3] net: zynq_gem: Make broadcast filtering configurable via
 net flags
Date: Thu, 10 Dec 2026 15:42:26 +0530
Message-ID: <20261210101314.2917153-3-pranav.vinaytilak@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210101314.2917153-1-pranav.vinaytilak@amd.com>
References: <20261210101314.2917153-1-pranav.vinaytilak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FB:EE_|DS7PR12MB6359:EE_
X-MS-Office365-Filtering-Correlation-Id: 10b037e0-b0af-49f2-e165-08df56a658ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021123027099003|261026121527099003|261022075727099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: mLXDn7dOaZSfkL3P+q272BWBamhqaODLfu0r/r+9Qv9hY1Z/SoQrmEIyuQAuVX/GQdJOYye+TEn0euR6Eml7otqRRIJouv+5hOCocu7e2jnzqQTPJGHBmdhXRDNJTPfvOuhcSo85miZDE09jzKtVGpfcDkUJBhmH1AuDegCAuD9GxyOemDq0p9OrkzPFUTCknfDy9UpvaifODZbIPgUP7vtEnhX+fdgnDD1UYXdL6Pcbyia4OqkjaOO7D2tJ049GbBF398sdZTQ6pE2YCfLnhb5VJfZb4wCRMnZTI90UprovLVTML4uS3AADZAnKeBk8oVx0x2VskkKVuYNk2X+8CYXlI9QI2BnU/ned0ILbxPxyYRZ6Zmg202gpwwvgm3pKCaH8EXZLwkLqW9FsrhoDRyMRPO+jm0StbSKzgydo9AAWBJwkSVP0Vis8DTcaA79cP4/Euz6UT762ie88wjC9wosFtjLcM1ButTuSC4NFu35AjBwLhcAtku7AZi5NIgwU/TgPzWCnPz9+oU/45vlCk1E1k0fB7eIpAhDBg+8IfODt+9UMiEgZyn6XtGKl3LsLNggr1QA9+i/NNMFIqNUcjBx9V5Rg7w5yuX60gSHtEFgRTIssPTSr2SKmUkGVsP38/OfVi1nMl0i/mEAGo2zhqRcgdkgZtkVsmdhi2/giib39O06NtsucEi1TvLNVXGHwyxMuHzhM45VYmFUK5sZDgg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PGNkZCkke9MUQfA0QC7bPNFbAKN95D+xTra6fMFTG9cSDIYKdEj33D5i9DWV/aP/YPdFvm+C0a2/+ziu5aejDszXiV2aMDFpgc6zBkVXVzfV8wSNBDY1IxebfnSjTTfCcrrroPMSA2hwGCPUzXXrPtJHC4olzIQ63PufbZGlwrV8JQIkspOws8kMEKYiHfm5BHhWR+HLTJ0MrC1BbKT5CXW/0vrBFOBphL6aypPiUDxV68ERKWhKwDue6UvVJA5Syg3PufOmjlOm4on83Pah2JfW8a25g1EwucopEUdH3AKiOzBCIzSqd2ZExc/gcxnMfz4OH4zZ3Usx1Nap49TFdzQn8sACPQEUUHaDFzd3oAcXhHkG9NkLBGs7Of9KMPNCbQCeCREh440jlvJbjVBuOHAnLKaAyQYrtRVZVG+70kV8VzcPtsibZNRr9I1zZzMZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:14:16.6066 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 10b037e0-b0af-49f2-e165-08df56a658ee
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6359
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

Commit 3371da09c570 ("net: zynq_gem: Disable broadcast packets")
unconditionally sets the no-broadcast bit in the network configuration
register. That improves performance and stability on real hardware but
breaks setups which depend on broadcast frames, like QEMU slirp.

Use the RX filter flags from the Ethernet uclass instead of hard-coding
the bit. Broadcast is accepted by default, and can be dropped at runtime
with "net flags <dev> broadcast off", which is applied immediately if the
device is already running. Also support promiscuous mode by mapping it to
the copy all frames bit.

The NBC and CAF bits are now cleared on every start so that a value from
a previous run does not stay in the register.

Fixes: 3371da09c570 ("net: zynq_gem: Disable broadcast packets")
Signed-off-by: Michal Simek <michal.simek@amd.com>
Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
---
 drivers/net/zynq_gem.c | 34 +++++++++++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/net/zynq_gem.c b/drivers/net/zynq_gem.c
index f7f5a995938..5328c504e1a 100644
--- a/drivers/net/zynq_gem.c
+++ b/drivers/net/zynq_gem.c
@@ -64,6 +64,7 @@
 #define ZYNQ_GEM_NWCFG_SPEED100		0x00000001 /* 100 Mbps operation */
 #define ZYNQ_GEM_NWCFG_SPEED1000	0x00000400 /* 1Gbps operation */
 #define ZYNQ_GEM_NWCFG_FDEN		0x00000002 /* Full Duplex mode */
+#define ZYNQ_GEM_NWCFG_CAF		0x00000010 /* Copy all frames */
 #define ZYNQ_GEM_NWCFG_NBC		0x00000020 /* No broadcast */
 #define ZYNQ_GEM_NWCFG_FSREM		0x00020000 /* FCS removal */
 #define ZYNQ_GEM_NWCFG_SGMII_ENBL	0x08000000 /* SGMII Enable */
@@ -80,7 +81,6 @@
 
 #define ZYNQ_GEM_NWCFG_INIT		(ZYNQ_GEM_DBUS_WIDTH | \
 					ZYNQ_GEM_NWCFG_FDEN | \
-					ZYNQ_GEM_NWCFG_NBC | \
 					ZYNQ_GEM_NWCFG_FSREM)
 
 #define ZYNQ_GEM_NWSR_MDIOIDLE_MASK	0x00000004 /* PHY management idle */
@@ -269,6 +269,30 @@ struct zynq_gem_priv {
 	struct reset_ctl_bulk resets;
 };
 
+/* Translate ETH_RXF_* flags to the RX filter bits of the network config reg */
+static u32 zynq_gem_rx_flags_to_nwcfg(u32 flags)
+{
+	u32 nwcfg = 0;
+
+	if (!(flags & ETH_RXF_BROADCAST))
+		nwcfg |= ZYNQ_GEM_NWCFG_NBC;
+	if (flags & ETH_RXF_PROMISC)
+		nwcfg |= ZYNQ_GEM_NWCFG_CAF;
+
+	return nwcfg;
+}
+
+static int zynq_gem_set_rx_flags(struct udevice *dev, u32 flags)
+{
+	struct zynq_gem_priv *priv = dev_get_priv(dev);
+	struct zynq_gem_regs *regs = priv->iobase;
+
+	clrsetbits_le32(&regs->nwcfg, ZYNQ_GEM_NWCFG_NBC | ZYNQ_GEM_NWCFG_CAF,
+			zynq_gem_rx_flags_to_nwcfg(flags));
+
+	return 0;
+}
+
 static int phy_setup_op(struct zynq_gem_priv *priv, u32 phy_addr, u32 regnum,
 			u32 op, u16 *data)
 {
@@ -542,7 +566,8 @@ static int zynq_gem_init(struct udevice *dev)
 		return -1;
 	}
 
-	nwconfig = ZYNQ_GEM_NWCFG_INIT;
+	nwconfig = ZYNQ_GEM_NWCFG_INIT |
+		   zynq_gem_rx_flags_to_nwcfg(eth_get_rx_flags(dev));
 
 	if (device_is_compatible(dev, "amd,versal2-10gbe")) {
 		nwconfig &= ~ZYNQ_GEM_DBUS_WIDTH_MASK;
@@ -633,7 +658,8 @@ static int zynq_gem_init(struct udevice *dev)
 		break;
 	}
 	nwcfg = readl(&regs->nwcfg);
-	nwcfg &= ~(ZYNQ_GEM_NWCFG_SPEED100 | ZYNQ_GEM_NWCFG_SPEED1000);
+	nwcfg &= ~(ZYNQ_GEM_NWCFG_SPEED100 | ZYNQ_GEM_NWCFG_SPEED1000 |
+		   ZYNQ_GEM_NWCFG_NBC | ZYNQ_GEM_NWCFG_CAF);
 	nwcfg |= nwconfig;
 	if (nwcfg)
 		writel(nwcfg, &regs->nwcfg);
@@ -1090,6 +1116,8 @@ static const struct eth_ops zynq_gem_ops = {
 	.free_pkt		= zynq_gem_free_pkt,
 	.stop			= zynq_gem_halt,
 	.write_hwaddr		= zynq_gem_setup_mac,
+	.set_rx_flags		= zynq_gem_set_rx_flags,
+	.rx_flags_supported	= ETH_RXF_BROADCAST | ETH_RXF_PROMISC,
 };
 
 static int zynq_gem_of_to_plat(struct udevice *dev)
-- 
2.43.0

