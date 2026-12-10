Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4442C606A692
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XYBEHkBU;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GtcDdEee
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20912605D3;
	Thu, 10 Dec 2026 10:03:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oG8uQBo1r7hA; Thu, 10 Dec 2026 10:03:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 68C6760809
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897026;
	b=PwfxSyB16niCCRWve4jzpOGwMCayaVbCrhCZh/4/2nv7dk+hdHBZCYzF+3DtaJUONCIO
	 pV1kxOnxE9NErgjvbpXNPLB3b/IQuVvMfkQnVhk2JBTH6XDdJpepQQv0RGbkDE8SJhR7g
	 driMOB3hlvl28LkhQ8ge3WYO1j3qcQ+X92mbZ9lxihW4AyVnm9tcykd/D0jiYYrf7OI3j
	 1cetxPgmt3TWn0gJE3/NkIeEgt0225xUbNHZDzxQlSRV3XyWuv6HVfz3/MYwT+glM9Tb0
	 g1OXD7F2bTXlfk8jKyyGUAZM2ZdfgkUQiUwaXD/yi/zFuwjxMqL8Ye6brWWG6u3OKwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897026;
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
	bh=ZkutJl+0zt+WZutCtFXftVVRixrwWrIy4uVv6ayoY+Y=;
	b=oUr+XVOOJpwxQn98H3QkgMjjg6BeZD5khLDNUfpHqwfzhH9C8zPinQKw8OMqIGqDIdeT
	 Xm7q89ir27mQiEavpYM/UuI3rE5MIEZFYGhBCyZBBiZ/WpHbGFobFcSxJ8A3Pq+xNU8BD
	 gJW8AMPXiHXXhUdh3JVZPG5dbLNKUmpBDwfrg8IKyar4vxfun4kKhA+5E9gRqe1+UnVtq
	 q1ueDeDzWNGeTcDkSfc6AinF1wiXjgHLPArlj/v6N73ivZGmAw9rBhLOpdlH6AH5DC99u
	 gj8Ww37HtTWiYT1361+DvLzHGzPc3+jbFIl22jJlJwIUKLvHSle/ZO/qn0TxO+FgYeQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796897026;
	bh=ZkutJl+0zt+WZutCtFXftVVRixrwWrIy4uVv6ayoY+Y=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XYBEHkBUNl11HzEgXcUqn6Xr5zeoz36L5S5XGROKQJHRY/mxE72bAnWd6kfuOrtN0
	 BMaQYXBAbqAHNW4Op7wRl5wlte7PLYDwbT4kdfvoH/8zzZlzFhvS+JD/qT1anwlbOE
	 NMpgfCY+9hLbBh8s6mWR+GjIJuol8msBqYBSqFrJR52x9PQUsZ+IhsmlirPboNcxob
	 d1D8OMoFG25CYkOsdx/Ih344JlpxKx80mK2tX65ci87HZHpmIIRS/4qVjwxFgPcDBz
	 yCrFfJzbbO0mGoDSH69k9bfE40Omha6epX7IpK0uWDYwExTp7jLMT78xzZQaVLj6R0
	 OQCeID/EOk+Jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 68C6760809;
	Thu, 10 Dec 2026 10:03:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D3558317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B953B81F1A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBeOiKrCP1g7 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:03:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2466481F74
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c112::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c112::7;
 helo=cy3pr05cu001.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=GtcDdEee
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c112::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2466481F74
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZkutJl+0zt+WZutCtFXftVVRixrwWrIy4uVv6ayoY+Y=;
 b=GtcDdEeeQsb8uLF1yPsGNtW9DT2+P0Q+Jqi9fv2pmk5OSPGVT7GG4o3r+SmO0C5C564/R7tHDuaf9Bye37fi+fDBhZq0ABhpBnfKtJILxAgMCM/V8Fs5dIwWM/21aSbm7HJrZde1PvabpWFYIe0QwVOb5aMu8CpCuJXyv13FpNk=
Received: from CH0PR03CA0256.namprd03.prod.outlook.com (2603:10b6:610:e5::21)
 by DM6PR12MB4284.namprd12.prod.outlook.com (2603:10b6:5:21a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 10:03:37 +0000
Received: from CH1PEPF0005BD5E.namprd02.prod.outlook.com
 (2603:10b6:610:e5:cafe::1e) by CH0PR03CA0256.outlook.office365.com
 (2603:10b6:610:e5::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:03:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD5E.mail.protection.outlook.com (10.167.244.247) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:03:36 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:03:33 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:03:31 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Tejas Bhumkar
 <tejas.arvind.bhumkar@amd.com>, Vignesh R <vigneshr@ti.com>, Takahiro Kuwano
 <takahiro.kuwano@infineon.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v2 4/5] mtd: spi-nor: Add Macronix MX66UM2G45G flash
Date: Thu, 10 Dec 2026 15:32:30 +0530
Message-ID: <20261210100300.974419-5-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100300.974419-1-padmarao.begari@amd.com>
References: <20261210100300.974419-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5E:EE_|DM6PR12MB4284:EE_
X-MS-Office365-Filtering-Correlation-Id: 3220f4ea-e132-4160-f5bf-08df56a4dbb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|261102123227099003|261022075727099003|261021121427099003|261009223027099003|10067099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: YjsAVhNtbFO5tluXIKi5NjEo6wghB1zvuGRJJh9zoT7MnEL0yVZZbcNdZxysNuYUvm2F9Tv7n9TwggkVoo4vVQiaAN/8O+yR/DOoK4Pk6Ii9GOkEc/fn5/DpIR8JivkkGRtUDNfDkiYQtmYxjkA6T+q4JGw6RoPu58TUqInsGCCXpNa68bn4eGJIDJhDMtqTzgMi5tlNsL4l7RNvfVQzlYALvd3eEm1Q1NI/5hUAGemfvO2qRq3nWKzmLsHBw93yAHaJ4kcxSCIjjr5D7P0A2CQ22h/XwiXGF953wOVgwkecG5qZ7dt52XRvJcOYTyF81hU4qqP4skP9/UpJT3votg0a5wOn5OmNBRsPlWZC2MQOqCv+cDWVzJ4LnSu2XkH65QN1Z4K56r0OLE7CWB7BF64LOqo16lbkyN53MmE0AJCGHHbg3upG/FnTZLcIXmtm5Unbej04UKk4HVR+6s8yIe58KvWOsvn6F6oNh0Aa14oB4ozdNbxuPNxG92tYd97WFbTun4i8Uc7+/cef73J31W+hbAglw/zyfn93+oK8RlZoQNnP0+pxrbk0UV8SIdOUd1nVsNu3j6ng/6k+X8XGllZpBH1FZR2WxK2iw6mesBRn8V5ccRlA4ICVS8DytctO8Fb6rA6/DvTRzQ7BmNG2PIQH4MzdpbQkbcqtpc8piHjOTPlcpHWGDYr7I/ytFh1oHbjQd0OWgiiozq/BVgDp6g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003)(10067099003)(56012099006)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uDXJnhELbHPl/W+Lq2Fhwkd6zQ/ziSr08soFg6AB4Yo4B7Plv1Zs0K87HqJ63apC2YnkcCezcP6sWaTzIbX896h3OpUZLX7AXYdh3iRuFl1WvFMXft62DHu2jSpvB424I//qgPnJK31Rg8xXF2huqzUYzWtQr9akLeI7fQ+OK3fxsPOwulrW1xPDNHZDy9bBFFIylCQMUp3Tt5ecPtog76dSY7S8RNHo/bJ0kyG+qdDcSAcjiLPe39mcrMqc34HMfPagJE+eMFIf4wH+ci4bnrCzqoaSXeGg1V+mPkV/bNXq89Piwkm8WccuwEwzrkfby5jqXx9wdyxk+95Lpv2hg0zNw3g33E9lHE6x1r1pktVjLyPywgA3duULD/gimwpoBKCKfFmsO5SigwXDKaZb7ejLgrM78/OTYX9y6QeJu8UqGm0kHc78WXt0D0N51bmK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:03:36.9987 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3220f4ea-e132-4160-f5bf-08df56a4dbb0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD5E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4284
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tejas Bhumkar <tejas.arvind.bhumkar@amd.com>

Add the Macronix MX66UM2G45G octal flash. It has been tested in STR
mode with erase, write and read back.

Signed-off-by: Tejas Bhumkar <tejas.arvind.bhumkar@amd.com>
Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 drivers/mtd/spi/macronix.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/spi/macronix.c b/drivers/mtd/spi/macronix.c
index 9ca55fc4f99..8b3d23ed80d 100644
--- a/drivers/mtd/spi/macronix.c
+++ b/drivers/mtd/spi/macronix.c
@@ -40,6 +40,7 @@ static const struct flash_info macronix_nor_parts[] = {
 	{ INFO("mx66l2g45g",  0xc2201c, 0, 64 * 1024, 4096, SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | SPI_NOR_4B_OPCODES) },
 	{ INFO("mx25l1633e", 0xc22415, 0, 64 * 1024,   32, SPI_NOR_QUAD_READ | SPI_NOR_4B_OPCODES | SECT_4K) },
 	{ INFO("mx25r6435f", 0xc22817, 0, 64 * 1024,   128,  SECT_4K) },
+	{ INFO("mx66um2g45g",    0xc2803c, 0, 64 * 1024, 4096, SECT_4K | SPI_NOR_4B_OPCODES) },
 	{ INFO("mx66uw2g345gx0", 0xc2943c, 0, 64 * 1024, 4096, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES | SPI_NOR_OCTAL_READ) },
 	{ INFO("mx66lm1g45g",    0xc2853b, 0, 64 * 1024, 2048, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
 	{ INFO("mx25lm51245g",   0xc2853a, 0, 64 * 1024, 1024, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
-- 
2.34.1

