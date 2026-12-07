Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED90F606A338
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 04:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PyEi4Suj;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A1wXLEGV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A483A6061A;
	Mon,  7 Dec 2026 04:33:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bg1Ped2rWABR; Mon,  7 Dec 2026 04:33:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C7A516069E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796618015;
	b=h//5iKpL0UggqJTUQ0CFk7bKKK1OU4b8nMdi8VulaNeGpFDwiB6dQX0HQDDQAi9MDxjO
	 8ZzmiG7MBpP4GA14v3qP9ZXktaLIHfqQc7k06HGbPWRbVzgx82xxdcKn4t/KODyLZpwXm
	 Hs7K9cN1h1xhmN0E5/10X6VEakiJUESfFNXSqam7/NL7GjuGcTuIog97z3FAKf+ipcBxu
	 GIdbteg5QBIV4InDrj2WUrRyRoXE9AlF4N7Ja1gELcKu5w1UuPD/RtCPCYdaZfNoCLUe7
	 H0v9wxw2J2AOw/JvdCb5M6m5bhgC3eNPNOiZrIF+39jxOkupVcT6Qyl+g+mgChgOERg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796618015;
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
	bh=SAOaWThJ9WsqPsXM7neDA6e8cECKgpM7mqNCp0ENtaA=;
	b=NbYVJmRCsoohue+4iDJXGC5EUM5SKQFowR8WD/QQgiaPhMYfpeaXNTPsIRsxzI59/jGt
	 pARv+YIRYnV0HdkisN1LBBU+FmUOtzOStr6Js7BKY8VhpL+b05PSOdUvzp8oxDCuUIkOt
	 kCFL3m3jJ2ru2Qq/rGF1iVlvshYfXuDnBPuBCdGMLwQMctCckgqUxAPOFIW+9NlrJsdxb
	 JZ9o/jUwKKAIjwq43joIVm7xQwFGV/k6frOLHtZF2WvSMsygdsoa3zDsvLnuYVHiroMxv
	 /IWyzrR2RUbJ+lgJiLbeR4wsICZjmuji1BZ+L1tYrMe8GkLExaNk5ZD1kyfznNsg/QA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A1wXLEGV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796618014;
	bh=SAOaWThJ9WsqPsXM7neDA6e8cECKgpM7mqNCp0ENtaA=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PyEi4SujCpaG5I3BP8PNPukNW6kkArin0eKaPq/2jRPTTgiu42i8VMnOakluDF94K
	 sZwBPMzKFHvxw6xg8R2CMrC7eUIPq9J2o3JSoxBC+jF61lONQtqGKEV0joavAP6DVj
	 NFinF1PQqwCQPkYKjZnYV9UalAh26r8hOPs6YuJO+mU8XrLcZKhE79mZZZHbCypZ5x
	 6Vc5TtCX2tCiXobH4v5R48LyVdW93VISfG9c9XC2LTsSQ/C/PXJt9W29mBTk1muXxk
	 H2VQGTtodlYk6krNCrsqGAZN4P5Z+H/kIorhbfcyh+T2VfyJdIVnPdSgq2TFwGrB31
	 9ZyURDrsfn2iA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7A516069E;
	Mon,  7 Dec 2026 04:33:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 72AEC2FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 04:33:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 664536069E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 04:33:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wS3EcuTPD8ol for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 04:33:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 783E36061A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c105::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c105::5;
 helo=ch5pr02cu005.outbound.protection.outlook.com;
 envelope-from=pranav.vinaytilak@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=A1wXLEGV
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c105::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 783E36061A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 04:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SAOaWThJ9WsqPsXM7neDA6e8cECKgpM7mqNCp0ENtaA=;
 b=A1wXLEGVCF1I2rSyTE1gbYngZROJliXkfntyykuhGFvK8xhFcpUsuw7bTTAuVg4T293iIYSs5fQZ4QRJ0gvfJ+d0lyXGG9qRsuBkCJqXSlLMoQKAl0xvZMhPE0bUK/c+h8nqcwEo15quAB4KV59DBDshKcUw2sIPlOKA8DNPXUQ=
Received: from CY8PR11CA0002.namprd11.prod.outlook.com (2603:10b6:930:48::9)
 by SJ1PR12MB6098.namprd12.prod.outlook.com (2603:10b6:a03:45f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:33:26 +0000
Received: from MWH0EPF000D8953.namprd05.prod.outlook.com
 (2603:10b6:930:48:cafe::a0) by CY8PR11CA0002.outlook.office365.com
 (2603:10b6:930:48::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 04:33:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MWH0EPF000D8953.mail.protection.outlook.com (10.167.249.219) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 04:33:25 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 22:33:21 -0600
Received: from xhdpvinayti50x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 22:33:19 -0600
From: Pranav Tilak <pranav.vinaytilak@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Pranav Tilak
 <pranav.vinaytilak@amd.com>, Tom Rini <trini@konsulko.com>, Randolph Sapp
 <rs@ti.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, David Lechner
 <dlechner@baylibre.com>, Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH] boot: image-fdt: Skip FDT regions that are already reserved
Date: Mon, 7 Dec 2026 10:02:31 +0530
Message-ID: <20261207043253.254780-1-pranav.vinaytilak@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8953:EE_|SJ1PR12MB6098:EE_
X-MS-Office365-Filtering-Correlation-Id: fa59c98f-2c86-4fbe-d3d9-08df541b3c2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 7uxayIgk7U7KOefLAneLUs7uJSrTBfmcKLtBXpYiD3TPJQ9MNBTAVyPeB4V8ZAXeNgfcMH9Jivx8i3r//UgdWHoOl1UVJ+gfxbPq/WKjdReRyZsEt8D0JU5qb2lu6bzWWJkmATsXS9RKIOuuSkgUKZNkKry+oLroLb5GJ7ztOOKzrrjF4K9/yvwGVJJrGBYMo0QXoZejVDVWtmHG6nxLdUtrBCRA3SGniZxFXmldUnHr6+Bg0f5Ldl8KD5F/dsu86v2f8Zacx0q5U9NH0a/FJtflIpmOSKQASh3g9i7XOxGlzESV3GoqLf4/2aAoiLpeJzk6P0GuC6dGfAKb9LmQGhrHkmxf6grwkVXMX7zPLwfpjcWHsuPa771LWNAWeRoFAHzqALdbR2+zNbAL7gYvLNn+t6sZb005czpRRPUx99T/uyq3xvW7CcA2c1i5B7qv5WcL5m2PzQW3iVga6nF0jDn9Y4S5UGjyOyf75cLy6a44aeYjm2Yl+9xr8KbCs/ZjL0aqE6PSdCvpMrU/3leE87f7TGZwSd4V229YXYmEy7Ese79vdaULFe9EJsQEgHCrLZxqRYICYKEyF5FiS1ejvONhcREhT8PbDqlmuKsqwCmPxWtx6uopilpc5HJkmIHlLSj8P9K9ABDFF2zm0al1JgYU+FO8Cfsyd2JbINbl2t2Ta+SYrBvf4Re1EG3+wd54/TEtKGbPSA6wpPg/spzD8g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V9zJD9hj91rRyTSIEyWPNojv7uTLR2WRMjHgSMP9MmnHXeVOAlNqG8/5FLTXGq1KMhK3gLKz/CJze/BbVHHimB79GcmzDURDaulfCxnMcapLeXtvlbaFzg1IXptDNb7Ur3IPQPzV1sMdqtB9/wyfSIUsOPjjtEL1g9eLHIHvP+QDiuJ/8jzFn4qmttRpW6yR1O1KlY9ik5IWWYFAjYqTOst6ud5PXpj07ygjO/OybSCEONMV5kJdgnhXvFtSw9eMjuut+oBfat4M24L0wRGBIgG4QmFhBmD5jTLvskgJFs2ODnxrKmV/Q0T8SQIAxH5iy17eOdizQ2uz5WwBv+41Hxyqc31fiOf2do7qt1fhKuE/nu/+Qi6rCQj35k5uADkaEsFsSXwd3y9Juz1sJl+g4UQbbbJnu7NavKwrEpRTbfw8jcRqb4YhxsjI6ztjpIDs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:33:25.9163 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa59c98f-2c86-4fbe-d3d9-08df541b3c2f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8953.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6098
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

lmb_init() already reserves the memory regions described by the control
FDT. When booti or bootm is invoked with $fdtcontroladdr, the same FDT
is processed again and its regions are reserved a second time. This
causes lmb_alloc_mem() to return -EEXIST, and an error is printed for
every region.

Add lmb_is_range_fully_reserved(), which returns true when one
reserved region covers the whole range and has exactly the given
flags, and use it to skip a region that is already reserved.
A different FDT still replaces the previous reservations, while
genuine reservation conflicts continue to be reported as errors.

Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
---
To reproduce, boot with the control FDT on a board whose device tree
has /reserved-memory nodes:

  => booti $kernel_addr_r $ramdisk_addr_r $fdtcontroladdr
  ...
  ERROR: reserving fdt memory region failed (addr=0 size=20000000 flags=2): -17
  ...
  Starting kernel ...

There is one such line for each reserved region.

 boot/image-fdt.c |  2 ++
 include/lmb.h    | 14 ++++++++++++++
 lib/lmb.c        | 19 +++++++++++++++++++
 3 files changed, 35 insertions(+)

diff --git a/boot/image-fdt.c b/boot/image-fdt.c
index 7098ab068db..7b3bd00cd45 100644
--- a/boot/image-fdt.c
+++ b/boot/image-fdt.c
@@ -108,6 +108,8 @@ static void boot_fdt_handle_region(u64 addr, u64 size, u32 flags, bool free)
 	rsv_addr = (phys_addr_t)addr;
 	if (free)
 		ret = lmb_free(rsv_addr, size, flags);
+	else if (lmb_is_range_fully_reserved(rsv_addr, size, flags))
+		ret = 0;
 	else
 		ret = lmb_alloc_mem(LMB_MEM_ALLOC_ADDR, 0, &rsv_addr, size,
 				    flags);
diff --git a/include/lmb.h b/include/lmb.h
index 157a24baf97..c108bc6d359 100644
--- a/include/lmb.h
+++ b/include/lmb.h
@@ -161,6 +161,20 @@ phys_size_t lmb_get_free_size(phys_addr_t addr);
  */
 int lmb_is_reserved_flags(phys_addr_t addr, int flags);
 
+/**
+ * lmb_is_range_fully_reserved() - Test if a range is reserved with given flags
+ * @base: Base address of the range
+ * @size: Size of the range
+ * @flags: Memory region attributes
+ *
+ * The function checks if a single reserved region covers the whole range and
+ * has exactly @flags. Adjacent reservations with the same flags are merged, so
+ * a range reserved in several parts is found as well.
+ *
+ * Return: true if such a reservation exists, false otherwise.
+ */
+bool lmb_is_range_fully_reserved(phys_addr_t base, phys_size_t size, u32 flags);
+
 /**
  * lmb_free() - Free up a region of memory
  * @base: Base Address of region to be freed
diff --git a/lib/lmb.c b/lib/lmb.c
index 8067f184f44..dbb9adf5548 100644
--- a/lib/lmb.c
+++ b/lib/lmb.c
@@ -834,6 +834,25 @@ int lmb_is_reserved_flags(phys_addr_t addr, int flags)
 	return 0;
 }
 
+bool lmb_is_range_fully_reserved(phys_addr_t base, phys_size_t size, u32 flags)
+{
+	struct lmb_region *lmb_used = lmb.used_mem.data;
+	phys_addr_t end = base + size - 1;
+	int i;
+
+	if (!size || end < base)
+		return false;
+
+	for (i = 0; i < lmb.used_mem.count; i++) {
+		phys_addr_t upper = lmb_used[i].base + lmb_used[i].size - 1;
+
+		if (base >= lmb_used[i].base && end <= upper)
+			return lmb_used[i].flags == flags;
+	}
+
+	return false;
+}
+
 static int lmb_setup(bool test)
 {
 	bool ret;
-- 
2.43.0

