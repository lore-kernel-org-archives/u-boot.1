Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429FF606A323
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UUY5gRRe;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=biUePwDo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 210FE40BD8;
	Thu, 10 Dec 2026 10:14:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ulN93akTu3t4; Thu, 10 Dec 2026 10:14:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 133B140536
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897660;
	b=YKtpGxqCd04sJlw+oq3lolQbUVRheBlb6gWNx28vG2ebSh+0tXnXX4WWYplcFTbaKuf8
	 ezgF79nNq2xkIMg+QgqChb4sniQAJb+MRSlUbYJhWqAyOmNTDRwslYa8qlNOS78yBQXAT
	 xZOIJ3MLg5ypnaWp1HmQ7ydgx2d7aJ+DJRrv8//bG0CLsre/zdKfUegKL8sghPX/W63H6
	 X9xy1nQiEb6q+99pXA3MuTy4gNQ5g1/csNuUSOJJEc2O2PRyHYJoyrqyj5NWMaKcuxuHU
	 JlZPdlydPgJshXca5K0aG647mzZwz+cxmgabcpkPTz5LRSeJpTH+Jy66LK1cmhlBXLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897660;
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
	bh=UOOxDuOK3jVhJYFOLh8YCQXmb+HglWroIYLVIOhGhco=;
	b=HAz2JibKB1vuGcvLJewor75T2bSFL/DN2p9TQ5CUxznuntGSwGamPZ5de53DqpciyzDU
	 IjNiPQAB42dNWhEPzmdlRjl1lToEc6Ox59kQpzx03uQNLXkAdxrig7u3sj+A7ZYF2LjaA
	 8Oz24HIF28ZXaucbfYatGious8qBdQm40uN/AoG9vk+P8PSG1guVPTn9R67bhPdelbfFB
	 7QFIrzO4DEKNibjw88ArNbf1uyPZdtX+rCqbG3YIiORAxD4bjotsF/XOvmuohqN41aNpT
	 9Bqx7TLcR415gC9hUjLEVsgh25hgXST8ObSZ3IHckabHMOOy+Rt/Zha4qNwq50/sVpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796897660;
	bh=UOOxDuOK3jVhJYFOLh8YCQXmb+HglWroIYLVIOhGhco=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UUY5gRRe1DSYneD/v86ZOEbqOET5abcwZUVAjSgdHyyZitoI/DRu8lt5aHw0g3AF2
	 sIqVf9bC9yuAd/KxAtT2a3gdHSxwP1D2Z/cK5nEIbUMwgs2UucSZQOBaIfEOhkCNOV
	 t5M9QNs2yBAXMip8ZahrFIYutBEgvmbrbTjl01yDATaSgk/75ZOTQupm9lkNBDP6Iz
	 ADNfVRsNsAdZV0VJQ3K4/ot/ArPOZRHYSoF8qmhKPlCwbQSbiX8RwyvSHaXktyi91V
	 BjC6Fc/fBaMcae0yy4YF8X2MWnZYNeUdlWhW7XGs0mY98FDR13DlPWP5v9tcurG0YX
	 L/lptIGZSjR6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 133B140536;
	Thu, 10 Dec 2026 10:14:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B5DFE36A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B5BB40613
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iuOtH0vwd1ep for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:14:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7DCE540071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::9;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=pranav.vinaytilak@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=biUePwDo
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170100009.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::9])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7DCE540071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UOOxDuOK3jVhJYFOLh8YCQXmb+HglWroIYLVIOhGhco=;
 b=biUePwDoYm+1KESgLXEhZ/s/1DFWjU3w3+HZrrkoFzmx67jIyaYOHRIjo+ult/+waUiL4uFLSQ+CB3RsdfJhZ5EH5VXY9gOph88nvJO6mQCqZnQ//AsxQOZvSKpGjw2G8LwpEXwosUkFSC1n3Kb54csjifCAHtzSUGC0QWFCdtc=
Received: from SJ0PR05CA0002.namprd05.prod.outlook.com (2603:10b6:a03:33b::7)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:14:14 +0000
Received: from SJ5PEPF000001ED.namprd05.prod.outlook.com
 (2603:10b6:a03:33b:cafe::56) by SJ0PR05CA0002.outlook.office365.com
 (2603:10b6:a03:33b::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3 via Frontend Transport; Thu, 10
 Dec 2026 10:14:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001ED.mail.protection.outlook.com (10.167.242.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:14:13 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:14:10 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:14:09 -0600
Received: from xhdpvinayti50x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:14:07 -0600
From: Pranav Tilak <pranav.vinaytilak@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Pranav Tilak
 <pranav.vinaytilak@amd.com>, Tom Rini <trini@konsulko.com>, Jerome Forissier
 <jerome.forissier@arm.com>, James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 1/3] net: Add Ethernet RX filter flags and a net flags command
Date: Thu, 10 Dec 2026 15:42:25 +0530
Message-ID: <20261210101314.2917153-2-pranav.vinaytilak@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210101314.2917153-1-pranav.vinaytilak@amd.com>
References: <20261210101314.2917153-1-pranav.vinaytilak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001ED:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: efefb5f4-8a44-4fe7-9511-08df56a65736
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|11063799006|6133799003|56012099006|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261022113327099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: H9+hgqgZzdub2HLGkauJVvRewdGEoKT1IU0/jlIL6rmIRVS+Gv1P/u1r7QFfUfxTNNozTvMEdu5aeSa3UeosjxXbs6eNAXLSJcplRdDbC3s762nRk3NAkq+TvhYQyaJbOEFdgvxAPwJ6V3xDFLtpL+8HyxPocWDX616vv8CI8nJXAmCDAJbXvIm9IVZaiRKtGHK4bghk8SCMwbVeAfuJzNz2zSph+gmYF011Ok3L5egV6J6213bRg955MRzviu12F4ysUZ/XQfYwvVovwV3gZ3F5s0uyVjXkF82CyWZtKHiPi7gZjOz3mU8iqZ8CC6izBOz7sZqf0f9BOlOpQ5331z6vx9vGA104rsKDv1r2M4djfK1p7gMP3WNFuZdTeBBKVkIASHiZX4hXKHmAm3bLzMtf8H8eJeAEzE3zGxc09hgOJfsiJ28JeMdjraXZKq6n9PPZyP9xfOSM3lkxUYMh7rm3UfocRGKJi8hAkZiPwUHPqVNFKEEHf4pA+OTKgL5eJTnNcmJ3kv3bbBFZwbkzAd3vbRc+v9//ErP4g74tBgye3dRWrgCSBEJNdsRCL+AiIQYCQ4rvhhiYNIhXlJuQHJr+Lupg74OF2ZqnYtQD6qNnsI6mW1d87AW09QfMbiYPGKdsIlN+57aTfozjNa2ZSaixgNXIrLu5gQ9wGe0Fk8uIkraFA6EC99o41Habx7ftrm9VqAhEkWI2wxouIlektw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(11063799006)(6133799003)(56012099006)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261022113327099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: na4qaa4lCAwn2VKpFz9KIVER4khs+5eJ9lHCHtpuKNqHDy65mqX9gOhDmTW4KpvUySjqFopLlv77lTbZWoPiZB9K7DBtDxO1tiIpXieUO8t6UEZjtquAsX6uoOX10Sl909NOxfw/jqDZJk6bGIOvTUSsmZNL8OOWMyDujle0v3gOp13Ru7kVrHrvcSJIApaWB18B3BnKFrEpfrDo+1EB/AVKjQMkglrCboylmFo5deaSQZEUmU98zmYp8zKt8uiVBX710DtgvDxRDtn1J6Ef8CDRddsSRqC60DgA574X3x1QWU/bq/hAzoicsMtOnwuxL7IBKqsOgBjNhDHvUtmA49xriHt1zIghoOrFjqexKyEN991ph9F5aneL4c9VCVT9fYnn+XzA4t5M32lbpMuhV1i1BufvlWFSA4w9XjUw8yxn7SFSeQUM6FJMBWpRfIA6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:14:13.6943 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: efefb5f4-8a44-4fe7-9511-08df56a65736
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001ED.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF5A996E821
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

There is no generic way to configure the RX filtering of an Ethernet MAC.
Some drivers hard-code it, e.g. to drop broadcast frames, which then
breaks setups which need them, like ARP requests and DHCP offers coming
from QEMU slirp.

Add a small set of RX filter flags (ETH_RXF_BROADCAST, ETH_RXF_MULTICAST
and ETH_RXF_PROMISC) which are kept per device in the uclass. Drivers list
the flags they can honour in eth_ops::rx_flags_supported, read the current
value with eth_get_rx_flags() when they start and may implement the
optional eth_ops::set_rx_flags() to apply a change to a running device.
After probe, broadcast and multicast are enabled, limited to the flags the
driver supports.

Add "net flags <device> [broadcast|multicast|promisc on|off]" to show or
change the flags. The flags survive stopping and starting the device, so
it works the same way with the legacy and lwIP network stacks.

Signed-off-by: Michal Simek <michal.simek@amd.com>
Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
---
 cmd/net-common.c     | 71 ++++++++++++++++++++++++++++++++++++++++++--
 include/net-common.h | 42 ++++++++++++++++++++++++++
 net/eth-uclass.c     | 33 ++++++++++++++++++++
 3 files changed, 144 insertions(+), 2 deletions(-)

diff --git a/cmd/net-common.c b/cmd/net-common.c
index 6f33d15d695..7b1005d1ca1 100644
--- a/cmd/net-common.c
+++ b/cmd/net-common.c
@@ -78,9 +78,75 @@ err_free_strings:
 	return CMD_RET_FAILURE;
 }
 
+static const struct {
+	const char *name;
+	u32 flag;
+} net_rx_flags[] = {
+	{ "broadcast", ETH_RXF_BROADCAST },
+	{ "multicast", ETH_RXF_MULTICAST },
+	{ "promisc", ETH_RXF_PROMISC },
+};
+
+static int do_net_flags(struct cmd_tbl *cmdtp, int flag, int argc,
+			char *const argv[])
+{
+	struct udevice *dev;
+	bool enable = false;
+	int i, ret;
+	u32 flags;
+
+	if (argc != 2 && argc != 4)
+		return CMD_RET_USAGE;
+
+	ret = uclass_get_device_by_name(UCLASS_ETH, argv[1], &dev);
+	if (ret) {
+		printf("Could not find device %s\n", argv[1]);
+		return CMD_RET_FAILURE;
+	}
+
+	if (!eth_get_ops(dev)->rx_flags_supported) {
+		printf("Driver does not implement RX flags!\n");
+		return CMD_RET_FAILURE;
+	}
+
+	if (argc == 4) {
+		if (!strcmp(argv[3], "on"))
+			enable = true;
+		else if (strcmp(argv[3], "off"))
+			return CMD_RET_USAGE;
+
+		for (i = 0; i < ARRAY_SIZE(net_rx_flags); i++)
+			if (!strcmp(argv[2], net_rx_flags[i].name))
+				break;
+		if (i == ARRAY_SIZE(net_rx_flags))
+			return CMD_RET_USAGE;
+
+		ret = eth_set_rx_flags(dev, net_rx_flags[i].flag,
+				       enable ? net_rx_flags[i].flag : 0);
+		if (ret == -EOPNOTSUPP)
+			printf("Driver does not support %s\n", argv[2]);
+		else if (ret)
+			printf("Failed to set %s: %d\n", argv[2], ret);
+		if (ret)
+			return CMD_RET_FAILURE;
+	}
+
+	flags = eth_get_rx_flags(dev);
+	for (i = 0; i < ARRAY_SIZE(net_rx_flags); i++) {
+		if (!(eth_get_ops(dev)->rx_flags_supported &
+		      net_rx_flags[i].flag))
+			continue;
+		printf("%s: %s\n", net_rx_flags[i].name,
+		       flags & net_rx_flags[i].flag ? "on" : "off");
+	}
+
+	return CMD_RET_SUCCESS;
+}
+
 static struct cmd_tbl cmd_net[] = {
 	U_BOOT_CMD_MKENT(list, 1, 0, do_net_list, "", ""),
 	U_BOOT_CMD_MKENT(stats, 2, 0, do_net_stats, "", ""),
+	U_BOOT_CMD_MKENT(flags, 4, 0, do_net_flags, "", ""),
 };
 
 static int do_net(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
@@ -101,6 +167,7 @@ static int do_net(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 	return cp->cmd(cmdtp, flag, argc, argv);
 }
 
-U_BOOT_CMD(net, 3, 1, do_net, "NET sub-system",
+U_BOOT_CMD(net, 5, 1, do_net, "NET sub-system",
 	   "list - list available devices\n"
-	   "net stats <device> - dump statistics for specified device\n");
+	   "net stats <device> - dump statistics for specified device\n"
+	   "net flags <device> [broadcast|multicast|promisc on|off] - show or set RX filter flags\n");
diff --git a/include/net-common.h b/include/net-common.h
index 844840ce59c..fb585d3c3b0 100644
--- a/include/net-common.h
+++ b/include/net-common.h
@@ -297,6 +297,12 @@ enum eth_recv_flags {
  *		    to the network stack. This function should fill in the
  *		    eth_pdata::enetaddr field - optional
  * set_promisc: Enable or Disable promiscuous mode
+ * set_rx_flags: Apply new RX filter flags (ETH_RXF_*) to a running device -
+ *		 optional. The flags are kept by the uclass and can be read by
+ *		 the driver with eth_get_rx_flags() when it starts, so this is
+ *		 only called to update a device which is already started.
+ * rx_flags_supported: ETH_RXF_* flags which the driver is able to honour.
+ *		       Leave 0 if the driver has no RX filter control
  * get_sset_count: Number of statistics counters
  * get_string: Names of the statistic counters
  * get_stats: The values of the statistic counters
@@ -311,6 +317,8 @@ struct eth_ops {
 	int (*write_hwaddr)(struct udevice *dev);
 	int (*read_rom_hwaddr)(struct udevice *dev);
 	int (*set_promisc)(struct udevice *dev, bool enable);
+	int (*set_rx_flags)(struct udevice *dev, u32 flags);
+	u32 rx_flags_supported;
 	int (*get_sset_count)(struct udevice *dev);
 	void (*get_strings)(struct udevice *dev, u8 *data);
 	void (*get_stats)(struct udevice *dev, u64 *data);
@@ -330,6 +338,40 @@ int eth_initialize(void);		/* Initialize network subsystem */
 void eth_try_another(int first_restart);	/* Change the device */
 void eth_set_current(void);		/* set nterface to ethcur var */
 
+/* RX filter flags, see eth_set_rx_flags() */
+#define ETH_RXF_BROADCAST	BIT(0)	/* receive broadcast frames */
+#define ETH_RXF_MULTICAST	BIT(1)	/* receive multicast frames */
+#define ETH_RXF_PROMISC		BIT(2)	/* receive all frames */
+
+/*
+ * Flags of every Ethernet device after probe, limited to the flags which
+ * the driver lists in eth_ops::rx_flags_supported
+ */
+#define ETH_RXF_DEFAULT		(ETH_RXF_BROADCAST | ETH_RXF_MULTICAST)
+
+/**
+ * eth_get_rx_flags() - get the RX filter flags of an Ethernet device
+ *
+ * @dev: Ethernet device
+ * Return: ETH_RXF_* flags
+ */
+u32 eth_get_rx_flags(struct udevice *dev);
+
+/**
+ * eth_set_rx_flags() - change RX filter flags of an Ethernet device
+ *
+ * The new flags are remembered and applied by the driver the next time it
+ * starts. If the device is already started and the driver supports it, they
+ * are applied immediately.
+ *
+ * @dev: Ethernet device
+ * @mask: ETH_RXF_* flags to change
+ * @val: new value of the flags selected by @mask
+ * Return: 0 if OK, -EOPNOTSUPP if the driver does not support one of the
+ *	   flags in @mask, other -ve on error
+ */
+int eth_set_rx_flags(struct udevice *dev, u32 mask, u32 val);
+
 enum eth_state_t {
 	ETH_STATE_INIT,
 	ETH_STATE_PASSIVE,
diff --git a/net/eth-uclass.c b/net/eth-uclass.c
index 18efbfeda71..f85118c100e 100644
--- a/net/eth-uclass.c
+++ b/net/eth-uclass.c
@@ -24,10 +24,13 @@
  * struct eth_device_priv - private structure for each Ethernet device
  *
  * @state: The state of the Ethernet MAC driver (defined by enum eth_state_t)
+ * @running: true if the driver has been started
+ * @rx_flags: RX filter flags, ETH_RXF_*
  */
 struct eth_device_priv {
 	enum eth_state_t state;
 	bool running;
+	u32 rx_flags;
 };
 
 /**
@@ -281,6 +284,34 @@ static int on_ethaddr(const char *name, const char *value, enum env_op op,
 }
 U_BOOT_ENV_CALLBACK(ethaddr, on_ethaddr);
 
+u32 eth_get_rx_flags(struct udevice *dev)
+{
+	struct eth_device_priv *priv = dev_get_uclass_priv(dev);
+
+	return priv->rx_flags;
+}
+
+int eth_set_rx_flags(struct udevice *dev, u32 mask, u32 val)
+{
+	struct eth_device_priv *priv = dev_get_uclass_priv(dev);
+	u32 flags = (priv->rx_flags & ~mask) | (val & mask);
+	const struct eth_ops *ops = eth_get_ops(dev);
+	int ret;
+
+	if (mask & ~ops->rx_flags_supported)
+		return -EOPNOTSUPP;
+
+	if (priv->running && ops->set_rx_flags) {
+		ret = ops->set_rx_flags(dev, flags);
+		if (ret)
+			return ret;
+	}
+
+	priv->rx_flags = flags;
+
+	return 0;
+}
+
 int eth_start_udev(struct udevice *dev)
 {
 	struct eth_device_priv *priv = dev_get_uclass_priv(dev);
@@ -592,6 +623,8 @@ static int eth_post_probe(struct udevice *dev)
 
 	priv->state = ETH_STATE_INIT;
 	priv->running = false;
+	priv->rx_flags = ETH_RXF_DEFAULT &
+			 eth_get_ops(dev)->rx_flags_supported;
 
 	/* Check if the device has a valid MAC address in device tree */
 	if (!eth_dev_get_mac_address(dev, pdata->enetaddr) ||
-- 
2.43.0

