Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DD0606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=krl9dxny;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hXh9wnET
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2EAA81FBC;
	Thu, 10 Dec 2026 11:30:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d0MZoL76f0rq; Thu, 10 Dec 2026 11:30:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 581E481FB6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902248;
	b=Gs9z4aVs5q5aamxbUAs7GHzR5NG/rsOkTg2irkLf7V8bYN+ZeLXUHrHqCLqAwnPTXcxE
	 4BNEy7ab93HbJG6k0w896vvJil0ehCZ5YwxtWT6frvadg5vWvB1IBfbXxqpHANRN0/Vvr
	 5AZ0gupeKzXPhc/uM9GGWK4McVSBwbkZMrKUnDrAaM/RrzoICQy6wTO/m2kjykqb9sVZa
	 /yuq6glpd/xsPo+OISIESYdJCXZ8m6CjwXxvmHsDbQ7f1sMbsRxtA82TjiGaTsCmOINOZ
	 fSj8T3QmvWkNF8SgA+e+lTIGs5XPPKa1Ck2UpsL/0BYlG+TUtzCmnJv3KBLkTe8P1Fg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=uY6xxurrRVur+VLVn/z+g5ZR6SQ+LTB1Smhwx44bans=;
	b=g6CHy5DxyqujsbYGjhyg1+gqTOAGsdbWFSRNWloyD1AhMGTOZc8ljmA9mgP4iPD2MB4E
	 X5NwABKtHkPVi5Mb1gQd+pWChJ+lGgKynOnidnfxDp7eRo14lW+4eMFWCk91oiX7/8Clx
	 Avywj1xbSPx7Buafw0U4WOPkqJYoU/jJTvkWXmfwAe2qBzO0U7X2Kl8fFpu5OUANFsQAi
	 wDKJuXI5A7LKP/xggrZ25PV+AoIhIg0q2lKbFRTwH0YRm8SaQJ1pXYfLGABQf53hjANlT
	 itFj1yKXAdIB9ojcyR1t+El9xpg5WSHbicWrEk/2/jbRVZ0uRtQWrQRSe0tvRV215tw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902248;
	bh=uY6xxurrRVur+VLVn/z+g5ZR6SQ+LTB1Smhwx44bans=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=krl9dxnypV3lf7pQB1R9mRX4ikjqji1BbnNgN1S77rnEjrl0dCJAOZwGEnEqvbEnK
	 E0gk8M5oHvc+/UJKPDOdNxMzG8AzJSpxhSJN3KpS5qCIAra3oCzcLbA9MTQ81JmORf
	 mPKDtoq2bC2xUchnLJJB8HVt7Lrz3isGwbVhvrqfKgt7XFlkhECXSTfkpYLZJwlbnQ
	 bDzalPD7opGGhT+ofn3HMrYjlTBdYdksrZmxGtkN+S5zHT2R/lYOB7wn6ySn36/xti
	 DisH9pfhJLp5nR50E5RJDWlSnfU1CcVXP7Uuj2zOFC06fQ+eHHLvYnZgsoDRb8K0UC
	 dFQK8D9/jwpnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 581E481FB6;
	Thu, 10 Dec 2026 11:30:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A6862111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8CC1C40BDE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q986VMJUNcVj for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:30:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5964C40BD6
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c007::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c007::2;
 helo=mw6pr02cu001.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=hXh9wnET
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azlp170120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c007::2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5964C40BD6
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uY6xxurrRVur+VLVn/z+g5ZR6SQ+LTB1Smhwx44bans=;
 b=hXh9wnETO9ez3D7aQeC6DM+IoXWIx+LfttHGBKBQuPLUoeVx3tgbZNZKGfvrBBFDJL3P898PYtIrkA9qxeWShpqseLkI/MA8+e8HsDWAXwZy+hPg2ACbmbviqWuCisyQTHqAMtqSGuhROU2SnmRT/yO035GsrTK+v2mwa+N6BVY=
Received: from DS0PR17CA0009.namprd17.prod.outlook.com (2603:10b6:8:191::9) by
 IA0PR12MB7555.namprd12.prod.outlook.com (2603:10b6:208:43d::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Thu, 10 Dec 2026 11:30:40 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:8:191:cafe::2a) by DS0PR17CA0009.outlook.office365.com
 (2603:10b6:8:191::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 11:30:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 11:30:39 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 05:30:34 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 05:30:32 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>
Subject: [PATCH 0/4] mtd: spi-nor: S25/S28 dual-parallel fixes
Date: Thu, 10 Dec 2026 16:59:41 +0530
Message-ID: <20261210113026.1288481-1-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|IA0PR12MB7555:EE_
X-MS-Office365-Filtering-Correlation-Id: 86f69f70-2b77-46cf-c9e4-08df56b1045a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223327099003|261009220027099003|261009221227099003|261009221727099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: RJyhyy0uV6ShZbBKjUHmc5AKr6+YZImSc8ssr74yJMngSJzcul6itCmHfyegXRJeqFvql79qW95QnbgmFcvTDxHdWedC6zZEN6MVC4s5IbEseo5DKuVNBlQ48/u2KbZGw532/GzaW5AsYNgQ1O5YZAXeG7YBFEkO7l2JR5KiPGiaPgK0wY5awHLH4qPGJgiBUG29vx8b+ZEKWYy4JwoflcV2vkZSi4O6AR3SQ7O/gFPcJvEPJ77NZuFGtTlbQUsnSo93f+OWMv2LSZIUNEO/6Gwl/8PnOoqhOCwo0+GVWHzLpkU25wyO0H933KB/RHhZnAR4N/BjsFvqqeKY9KhLOfmDF+2Xg3ISWmF05FcMAgD3sHnxYdQLxgH68DNgjBSsj6PNgvEbKkebQWfSOHJdsvPyg3G5b3yrqUUQdmyEVBJrKnHPn9TYjHBwvSglUofbXjkhuRY98ywAlTr665rl8X9Elq+wnXR2ppxMSnPn9nQ1b9uQO+jofJyHTIN43hdLYzW6Hcg2yVOCPpTXhxS6tpfl/2IM47KnPx3pm+3vBsade4wAez4iByhEMp0xdoAQYicQoM3WMmuO/a39KbKeaS6NT1TCEc8rM/X9B3CtrSJ74qtO4666hgG51/k0VHiRYUS/WvbjaJEdqLu0Wf5HO0Kns2QQA8DoycdAKVNAg1EJmJvQd+U+wFRHSvJFGz5Bhs71q9KT76DRQdBPPpC7Dg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223327099003)(261009220027099003)(261009221227099003)(261009221727099003)(261009223027099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XwxyWFiiYkFSHqXh/mqCeABTAb93h9MQX5qNyPG2ata0uU6xuy+ntR5lYzOsbPnQEiPyj5NkB6bsY98iEhsboJ5nLzNXiJDewad68sxBNiriM2I5bz7v/dUmMIxdFTRTraKsoBa6jUewMGR7TzvnyiIh6sFR1X0v0AmTivoS469+KQdt/LJvzsu0zBpIoVY+9+BwyP/bDnL2ya9d/z9/Bg9OgBoczq4OK5y+2Go83g6vbyanKRtif/FSVBTK9fVqP4/h7g/YffTwL08qV/jnoo9CQURoAcidFjwzIVfgaAR6ySEcibOn9kVeOxBM6QV8olS6XB+pjIRs4vHr8qIxhUhfrJhj/5KX5VKTwtakizVodgDSF5khyyIXtQXAvfTgqSecXjxgalN3WkaZGT5pcOcMzgEtkq4z0lcFO1umqs4JPW/8qaX7RDjvfu4c7Ebs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:30:39.1612 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86f69f70-2b77-46cf-c9e4-08df56b1045a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7555
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes Infineon S25/S28 flashes in dual-parallel mode,
where two flashes are accessed together and data is striped across
them.

Patch 1 reads the register value from both flashes, so a status bit is
only seen as set when it is set on both.

Patch 2 iterates the dies of a multi-die package using the size of one
flash instead of the combined size.

Patch 3 switches S25/S28 flashes to 4-byte addressing and drives both
chip selects together in dual-parallel mode.

Patch 4 sends Write Any Register commands to both flashes in the ZynqMP
GQSPI driver.

U-Boot Branch: next

Padmarao Begari (4):
  mtd: spi-nor: Read both flashes in dual-parallel mode
  mtd: spi-nor: Correct S25/S28 die size in parallel mode
  mtd: spi-nor: Enable 4-byte mode and multi-CS for S25/S28
  spi: zynqmp_gqspi: Add WR_ANY_REG to non-striped list

 drivers/mtd/spi/spansion.c | 37 ++++++++++++++++++++++++++++++++++---
 drivers/spi/zynqmp_gqspi.c |  1 +
 2 files changed, 35 insertions(+), 3 deletions(-)

-- 
2.34.1

