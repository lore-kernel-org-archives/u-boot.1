Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1C8606A33B
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=041X/sj4;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X3dhtV0j
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFF13406B2;
	Thu, 10 Dec 2026 10:13:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TEl4CQqczdVl; Thu, 10 Dec 2026 10:13:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0BDFF404E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897625;
	b=hH2qfV1oXLC6aPs2fWBxXJpuHofXW3deaHdn7SjhDxbtEL0h7dy+mb/7qAWr0mwHCOg8
	 O9p0jt7OhUWJYsAbNLmUfAAWlXcvTo08RbND65oNQuw1EGA6v3Gxuf02/XMGeTjgmOi+K
	 6sz/ggAzHOyC31QjwlME2qereln/Q1Jtda/SApFeU2L7zTKMDBaeZkku3KTS6mzJlznTA
	 tFmRbMeOmvGMpp5zmc6yaqMNyfoOpbHoJZBQKEk2+NMeC08ZkXFy+tE9mQdOd3moD2DKF
	 qUSu8dU1zZb/wQUXEvkFeqXm8duqBKL2HacqTiPk9qWznihz58wSdURGLBe9OJ+wTqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897625;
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
	bh=lPC8IxNL2dv+Mc73GC25G8vac+uVi16H71/YKGUUz2M=;
	b=r/bInmY70nr4jgNQyYxwb1YciJojNH0cntov56oq7QsUvh15ilr+23djQ8kLt0Yw1IK0
	 coiLflUGEeMLUFT1B9zK3DCt6/dktbBIOxhYMvhuNH46riXPHPtJ+E2l4B56TGlcH9nvL
	 rbrEkkUyc9Cmt5fn7Jie86e9NCf2yYfCj2P0uDx25bQQKU5GebXNeOZCrTbGuZMa6riEs
	 b8MgH4pvcb05xXyIuNCNQfv25H0u+D5wb9hnyv61GcUgVxZinGFfpABUgHXxvSBoXzx/a
	 ThmkBp2Lj6TKEE7hyPw+lIrmylRguM0hatrDP77lidJWpR6QQjKPm4uCBFhLZkvZMbQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796897625;
	bh=lPC8IxNL2dv+Mc73GC25G8vac+uVi16H71/YKGUUz2M=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=041X/sj4owgCuIKLXV884d7oep3dVzN3axHemPV+dv7fM85S09XqEWZt9+pwXs5c7
	 CojjRjDIRyRM59bkHZ81PsZLj9Txd48BCObHCd1zgOmzUZcoKg6SXxrj/4F/CzuAi3
	 NNnX0o1Ua8fv5mBjaudlUY/i4k3xuFFQb9TFC+QPn1YoD5fIj2It12uDuSZZqxUQ7Y
	 BBv17qnUdURdQIoEdPzyIy8jP4mGg7g8gtfvZAcn4IPPIvmZYHdkMHrn8qs8bKo8Gl
	 eAC7XUGqJ8IRig+wBGacfLepmEzlWOmQRgEpq2bnS4eyugsZzhWs03s18iyan9nW5u
	 XChfGxXyJ1sqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0BDFF404E8;
	Thu, 10 Dec 2026 10:13:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 58B7F426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:13:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3EA9A60809
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:13:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hr-fRSR80g6Y for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:13:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3B495605B1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=pranav.vinaytilak@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=X3dhtV0j
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3B495605B1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lPC8IxNL2dv+Mc73GC25G8vac+uVi16H71/YKGUUz2M=;
 b=X3dhtV0jFGvdUD7Gj/ZvVygAV8tdvw9q284o1BcJuNP2ntjR0+Z4GktVo0JXw6gJXnq2lsqSc+Zdn8YrXHpJETUQVX4Ts8IzONxspIFqauozKcNpq2qaBk0CIH08PVRW0YthSxA94kxKH5bMW+9V5ZfB198QxT+Ptq1Qe0yze88=
Received: from CH0PR04CA0015.namprd04.prod.outlook.com (2603:10b6:610:76::20)
 by DS2PR12MB127457.namprd12.prod.outlook.com (2603:10b6:8:4df::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:13:40 +0000
Received: from MN1PEPF000793FE.namprd05.prod.outlook.com
 (2603:10b6:610:76:cafe::b) by CH0PR04CA0015.outlook.office365.com
 (2603:10b6:610:76::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:13:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN1PEPF000793FE.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:13:39 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:13:38 -0600
Received: from xhdpvinayti50x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:13:36 -0600
From: Pranav Tilak <pranav.vinaytilak@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Pranav Tilak
 <pranav.vinaytilak@amd.com>
Subject: [PATCH 0/3] net: Add configurable Ethernet RX filtering
Date: Thu, 10 Dec 2026 15:42:24 +0530
Message-ID: <20261210101314.2917153-1-pranav.vinaytilak@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FE:EE_|DS2PR12MB127457:EE_
X-MS-Office365-Filtering-Correlation-Id: 7656d3db-dd6a-437f-db51-08df56a642b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|11063799006|18002099003|261022105027099003|10067099003|56012099006|261026121527099003|261021135927099003|261026140227099003|261021121427099003|261028144727099003|261009223027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: VOJSCXxtH+a3/FTzbbONXCjGvUFq/CYAIvz57nIgkMdrLECZkrjClqk4swE389WtWwKy0gxLdm1xiFaZh+SVmG83dxfyFtp99MTK6m2Cby3czGI/kUFkP0+9WWNgc1cxpTB1ZotxEIxuxsdb5RcXN93SFbURS/UubukM7KSXmoHACyeRY1Rq39/09lhLIgn19omy67YRe02uHmwJhBbTM57Ft+IGl8bjQnt+5ttiDYnctUioPX0rtQ/sYQATeV3PaSxHp0ELmJWHq4VzF1d/svdXzn1VLX72Lu1piBsghUCIa3oFFK5nUeVf/mecoSJnEmQWU98dknBNpjtRDVq+CmADqHpLdke6NwR91HnJz4SwHmbyUma7Y4uxfyj/T0gKwSqHKzLfKJCM+RUg3WndM9NIXMOxs8OfupWyWolGjA3ZBNMVuxlsMVakJSedy4guAV3rV6m9JQfwZrsIRM1+5Hm1OF3W4mWukjXgKEf4GfKxFH5MoSPgBdK9PZOA6X80dxbZBQD3+ggXO+PrLTxaOIC3A4AsItOvI6tO5EOKWg1h9SKPYYAZe/F7zs+47kMrsGT+1BFSyJ+RT67KOCU+6OUKPXxfX/QNNMC8CZ39gWfd2lcx+08dggtUiXdywh4HtGe+Nxp1yD6CqtSLmHg0T0ckvdNCmNBSNI+1jZ+qHE2h1wpHvzQDzAOb8+HeBZB/RZEhaUV+Ptudv840YY3uoA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(11063799006)(18002099003)(261022105027099003)(10067099003)(56012099006)(261026121527099003)(261021135927099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JNZwHj8aqyhrBVty5YLFaaCEMYTwR4++Eo8Vqtel4c+LmhNYjXegsMZs2NklqCjQxUrzvo/SoqoP6QChLO9U2h0kQqy2qQHxW7jXbqaLgjBjGZc9riGDVAPRT+/0wkKHzZDZQjRruueGux4cMTDD5e2ueK+65H3Ui1bWH6lPauevKdRMtUjU801oyoLOBfUvlX5d/NKHK33ymNdyQiXBsqtejPoEdE/cGdmqgYii2IfY61HyhFgxn4lUCoRBfwoudcl5UFsNfArxpCjXFXFh2yteVYtAD9mc51PozZpYLHcmh1qsfH5xCAtUJhJkxV6uqBj7GSYVVvPOKsq3zdDZzUqawS4LFwySpjmaVcOGBPmpBH78I9j5VzhVPrqgEQuGbHp8xWg6M7HD8EDdav4SxmYrsfaBwr0kci1BsaknVSx8Scwh6RnpW6aLvvJ9k4fh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:13:39.3293 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7656d3db-dd6a-437f-db51-08df56a642b6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB127457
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 3371da09c570 ("net: zynq_gem: Disable broadcast packets") and
commit 54bd858843c3 ("net: xilinx: Reject broadcast and multicast
packets in AXI Ethernet MAC") make the zynq_gem and xilinx_axi_emac
MACs drop broadcast frames (and multicast ones for AXI Ethernet without
IPv6) in hardware. That breaks dhcp in QEMU with slirp.

QEMU slirp always broadcasts the DHCP reply instead of unicasting it to the
client MAC address, although U-Boot leaves the broadcast flag of its
request cleared. RFC 2131 section 4.1 recommends unicast in that case,
which slirp does not follow. The MAC drops the broadcast reply, so the
DHCPOFFER never reaches U-Boot.

Patch 1 adds RX filter flags (broadcast, multicast, promisc) to the
Ethernet uclass and a net flags command to show or change them.
Patch 2 makes zynq_gem take the no-broadcast and copy-all-frames bits
from these flags. Patch 3 makes xilinx_axi_emac take its broadcast and
multicast reject bits from them. By default broadcast and multicast are
accepted, as before the two commits. "net flags <dev> broadcast off"
drops broadcast frames again.

Pranav Tilak (3):
  net: Add Ethernet RX filter flags and a net flags command
  net: zynq_gem: Make broadcast filtering configurable via net flags
  net: xilinx: axi_emac: Make RX filtering configurable via net flags

 cmd/net-common.c              | 71 ++++++++++++++++++++++++++++++++++-
 drivers/net/xilinx_axi_emac.c | 57 +++++++++++++++++++++-------
 drivers/net/zynq_gem.c        | 34 +++++++++++++++--
 include/net-common.h          | 42 +++++++++++++++++++++
 net/eth-uclass.c              | 33 ++++++++++++++++
 5 files changed, 218 insertions(+), 19 deletions(-)

-- 
2.43.0

