Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7027B606A334
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lVYoobbd;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fzNI+mxx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F36D405AC;
	Mon, 14 Dec 2026 12:21:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MczHhTpVoIiC; Mon, 14 Dec 2026 12:21:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D42A406BC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797250915;
	b=FrIHesWYUplevDf8vEt0BygVSMmU4QLJyuTYM0CedVdxRrLwtR/+Q0pTBKxbQXUnqhbh
	 TMmtyOHm4K444swT+/3goIDlJvzRlTyqcsaZ9mXTfFicBsEzDZAlSRRVoxEQCSWFOlOUe
	 JRx9LZNQo2xBoOm6zbV+nTjPMW6HhuGUGBLmFeZXe9lGATvjmG705T9Lprdp6b9M19NwI
	 EMK9AGRnj2dBBMrCMp4cU0Yk+M24DS9atfIErZWQmd/WSreuHougSh68O94KF1blFNMCY
	 ahwXYB9etcnCpDl6DU4ALxbCgtkx6HGjHrXsN2aljsRyErW48C1RRxBbZNZ82afkWtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250915;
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
	bh=yqcM3mNjQquzxc54obD6UlKHYivKgpOS43FX4L66wYo=;
	b=B9iFfPwD0MSpRuNmOyfpVUxB11KP47Q798wqBsE6uYXYDTgUlToDUJOxHYty3ni8ln/I
	 nOZxmOZhPOi+aZnQ2/EZ4NvfdlmuLwRleqxMR19vqd3SyINdc37EIqSx6KQQO+8dPrZo0
	 4IeRIiRGGcb5Xpzp+b91RdGt2WML7LOL5L/+y9vcpT7xWsg8wuixjAWEB0fyGr6KntX5T
	 WK6TtR4NmjejRDCVSfozmzvE83vvquSMVorVr5CoztMxoL3MTS4xF9FqUAEPnaLNgeULi
	 7ozdw1NcOCL2zl7k370o+pL7vIKpKSnkCSz3MIbJCVWCTnMeuJtU1/QgaQ07zWNzN7A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797250915;
	bh=yqcM3mNjQquzxc54obD6UlKHYivKgpOS43FX4L66wYo=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lVYoobbdQPjdthZeJCDBAV1MxUUzfJsK/MAyhDH4Mj9VHwkeM18EqMM0cxejMRFf8
	 +s5hiu1u1bEIfDEjiA3ENGV6k6bqk3DDqYF7MyAIgizEdQa1XbUUxbY1wbm0Wgfa0D
	 rhNReZMyFJgOPKZBnQB++GqHm8/pgK3E5qO8Gv2cA3KP8ETNkwL/kSqkbA0rqEzfzD
	 1PpyuL+4/+7GqBI2brZqXaqMBK81YkIPcAO5NjBNpRBSkHFYMUEojNRVBD9z9t77Ep
	 zx2i3llPvRreNdc4f9irXur1Xc0hmQbGe2QiHfP6Kswkm60514wTqZL7e69rx7yJ1S
	 N1IJvDAlASZhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D42A406BC;
	Mon, 14 Dec 2026 12:21:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C2A61BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:21:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1D3A94012E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:21:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rBFNIymFu0Hx for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:21:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1C718400E2
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c110::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c110::3;
 helo=bn8pr05cu002.outbound.protection.outlook.com;
 envelope-from=pranav.vinaytilak@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=fzNI+mxx
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c110::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1C718400E2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yqcM3mNjQquzxc54obD6UlKHYivKgpOS43FX4L66wYo=;
 b=fzNI+mxxFazM6LXlMsNcMTEFyGTx5VxW4VuzA/zffXV8JQ39sQRS9XZmg51+NbGbMVGesBdoTN98MqdFaEPXYy4NOd/bCE/nvLuJx9hCbGxSNhTERiatK9zX6SGxafxtveWjQDhcfcNTMxkYAuG/tsrexqXAKb0BhDwalLgwU2U=
Received: from DS4PEPF000001CE.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:f:fc00::591) by CYYPR12MB9015.namprd12.prod.outlook.com
 (2603:10b6:930:c8::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 12:21:44 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:f:fc00::208) by DS4PEPF000001CE.outlook.office365.com
 (2603:10b6:f:fc00::591) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 12:21:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DSM2EPF0000000E.mail.protection.outlook.com (10.167.23.8) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 12:21:44 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 06:21:24 -0600
Received: from xhdpvinayti50x.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 14 Dec 2026 06:21:22 -0600
From: Pranav Tilak <pranav.vinaytilak@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, <akshay.belsare@amd.com>,
 "Pranav Tilak" <pranav.vinaytilak@amd.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH] xilinx: Enable wget command on Zynq
Date: Mon, 14 Dec 2026 17:50:32 +0530
Message-ID: <20261214122105.1490182-1-pranav.vinaytilak@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|CYYPR12MB9015:EE_
X-MS-Office365-Filtering-Correlation-Id: 36bbaa42-e6b7-4522-fdd9-08df59dcd0f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|18002099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 50BUWSJ/mgiqmSGb3BUBlD8HdFfLLgaz37DY7uEK53NA/4X3K2l1DcjPU2MwmFIGmLWrReFoo4ZcuONzzMM0clFEwmtSEM7jok5FXpIZBS4d5o/CQQVWpzG9+aSnYCSN3PDUK+kAol2hv/fbVsC+hvhsFjVnkBFHP7Ov6RmMGA5RGgcfdulu6JQrCSHYqyAa12dJUtwfgY49rRibMIa8wdBppDWzWl60A42d9VX1MKPwW+NZtIQH2NH7C+UGkWaZQKtU6n7ze8AhUXhQ5Fua4k7bweLRXVEK93e980ldNPwUlYqnAeVO2hcUC9xTqiw5d9VbyNErTMzJ/YRvyUIX5hij5JZCe4voJw/eeqrnFug2rTNJm/XO36V/mBTvLHVcAzYBQMbr/pr1QSyTDJ1I6S1Uw6DFlkcrB9SOA9mYASg2hUgIrHIoa72aT83CNNfswDL0+iqcyO0cvlCKIZ0NUBifmrZK2PbcqyizJxfm/bGyn4OBDPtZR3VEGOx70VLSEWayvm53Y1fvpLuXxapmrBOXjTkTkuPUNSt8I6uBideYcohc19lASOI3kXUDozyvdAUTsyeI1pnbCn76BtyZh1ILtxyWmPazBzz+IsYJrzIAcwk3FmYw2p0NI5sJYogq81bI39LzDvkJ5tO0gZU2aLLSmXEd/qEpcNtlf8jJN/6KqvMrA02lGPIEZ26Kkdtp2vDPPLR5VOzJ6oa0nsR1vA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(18002099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zneSp/GpPe/ZxMX2rZjIPz1x3j7f8vmPzll0FWM1shsPOFmExg77Dlf+XM8e674bgQV8ed3mft6PPS4xsgRqetftiRuChTXPM8ZiZFf9A2a/GJQd7L7Vvd5M8hKLbWiGP5g0N7DIo3w/V3SQFkG6mkDbKcBYg+DOWzdzWBFm9ftt4R8smzGvnIYsdfRvqXvON+qjGW+RpK/NkzbWP1XbIRYkbWTOU/biInLOk/0zjsATINDVNfEQzUCy8Wd8au+8H9eOvhb+Lbox2runtoZFOoBjRGC1V5nnOQDWNWB94jB+CvKQJD6MJP6XJnDqUsrWsCxsiY45O48WjE7j5/XBZ7E9XV4QCPHWd03cWo/KS91rxfEO4QEGJNHpRUIliiqvyPU7In56nanGe60lguBEZYFNRZe6DTTL0c5wQ2S7u/CwWYiKOm+EIUgW2ifpGDt5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:21:44.2609 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36bbaa42-e6b7-4522-fdd9-08df59dcd0f5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB9015
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the wget command on Zynq. It loads a file from an HTTP server
into memory.

Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
---
 configs/xilinx_zynq_virt_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/xilinx_zynq_virt_defconfig b/configs/xilinx_zynq_virt_defconfig
index 6ae6dec55a0..94489838125 100644
--- a/configs/xilinx_zynq_virt_defconfig
+++ b/configs/xilinx_zynq_virt_defconfig
@@ -70,6 +70,7 @@ CONFIG_CMD_NAND_LOCK_UNLOCK=y
 CONFIG_CMD_SF_TEST=y
 CONFIG_CMD_USB=y
 CONFIG_CMD_SNTP=y
+CONFIG_CMD_WGET=y
 CONFIG_CMD_CACHE=y
 CONFIG_CMD_EFIDEBUG=y
 CONFIG_CMD_TIME=y
-- 
2.43.0

