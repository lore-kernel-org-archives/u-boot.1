Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBC7606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 07:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kjBr5yIg;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Zy7Izwug
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B14981F20;
	Thu, 10 Dec 2026 07:58:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YHCaMP949wJ5; Thu, 10 Dec 2026 07:58:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9917181E7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796889520;
	b=S+nlf27/ZPpQcjtdWy3N9kAsR0L+s5olz1TPKi1OVASj60XdbtXSO0ITInz0G0Uk1i9v
	 wAD1REdCm8B0kjgp73UCpmCoc7Axfq8R/qQ0LQL6BGMDN2rRQW95SRTRmWz8OU5vkY2dE
	 wlWPPI5yiY6757iQiZz7m/JrH6jMtItZzk5aZI0/UUdJMZ06AdSzmk8Z7/H58iyqcJjHE
	 hVEUqlgVeNbcYgYqcg26KcswI4KpHWk0n/25U/yPiPXHWFo/8QIyvdD8+XgYLhj1BNga+
	 PAyDAoZTPpF5/htCS1jgEGr1alZafIS8TFh1hG2eOTZVReAtpb2C3TjgLRLpfCNzFjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889520;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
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
	bh=0MAupi8kjYQioMR71xcxyk4PiZfHNXksT4yyDHzk5+Y=;
	b=WtbPOkANFz3Lg8AD2OjHpAP95DqrofBUmWc7CWO6zJbFcviFYUJw//7Dnbw+JVcpmv60
	 4xufSs1xKMz+mEgLmfWpSe+gCkP7o8uGx6413pnfQictDBof+a0rB9LrtpTfGNWkL9YON
	 AxPYC5a+cQyPBq4uHu90TyIA9MhZP5gLJvwefKWRriu2AQekWG9MlrFCaB750FXrBGqjS
	 DEIYJ2zW2fDydaSA9J8DShPyiDWQFqMfbI3HueyTsWZZRR9XklI7bF0Xw/D+GrDK4/OLA
	 OZTeX1jO7PfQpjhxXdF2MjgiX4QQfqfD3qM6rHkfuAOsfV/jckWkdzVAem5H4lmMD0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796889520;
	bh=0MAupi8kjYQioMR71xcxyk4PiZfHNXksT4yyDHzk5+Y=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kjBr5yIgfzb3qWz4o2APqBP+5w2bHbezcQ+mpy0xuskpYChLCn2PqxIbkaKnGaIuR
	 ER7f1E+UCsGX+/cQbcNIL51+NqN5E2Vhlg27jwNK7vEoqL9fN82lh/UPOQpSUM1tRt
	 kiHAyOgic0yNHpVkkXWLULQsawDRkdB5R06+YLmnejVuUE/yh83TotE8FzhQKD7Xo0
	 PFPWDRCl6s+a1qtv0vAK+8vNPLzEPrqldMhIi14gZyl1IfGXu5fp1J6JrqBSQz4ENi
	 p2QeIAgNhaxrg94dYHBFoBA/zWRF8886Pv75hSvlBhSsB7pM2mU4D+1ha91V3KzCQB
	 oFH058rqpo7Rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9917181E7D;
	Thu, 10 Dec 2026 07:58:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0247725E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DC88840384
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u2Icear9SLn1 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 07:58:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 16466400FF
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c105::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c105::1;
 helo=ch1pr05cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=Zy7Izwug
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c105::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 16466400FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0MAupi8kjYQioMR71xcxyk4PiZfHNXksT4yyDHzk5+Y=;
 b=Zy7IzwugyoTIcNsM+ikARgOLaSGuSBOzD4BH8kHSGSuo0Y7gMZ61pWeko8o30iiAXuSYDIjdd5Qe1tRMhrK7bHJUNwSEKh9t656wbmlVLv6niltYXLKNfxHAWE8XdMWABHV5S2mtxdSx+QcG4VFsOgqQgubMra5jpnohJOCeh+o=
Received: from BL0PR05CA0005.namprd05.prod.outlook.com (2603:10b6:208:91::15)
 by CY5PR12MB6108.namprd12.prod.outlook.com (2603:10b6:930:27::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 07:58:29 +0000
Received: from MN7PEPF00000151.namprd04.prod.outlook.com
 (2603:10b6:208:91:cafe::65) by BL0PR05CA0005.outlook.office365.com
 (2603:10b6:208:91::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Thu, 10
 Dec 2026 07:58:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN7PEPF00000151.mail.protection.outlook.com (10.167.254.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 07:58:29 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:58:27 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:58:26 -0600
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 01:58:26 -0600
From: Michal Simek <michal.simek@amd.com>
To: <u-boot@lists.u-boot-project.org>, <git@amd.com>
CC: Ilias Apalodimas <ilias.apalodimas@linaro.org>, Shaikh Mohammed Suhan
 <suhan.sm@amd.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH 3/3] arm64: zynqmp: zynqmp-sm-k26-revA: Request 200 MHz for SD
 and eMMC clocks
Date: Thu, 10 Dec 2026 08:57:51 +0100
Message-ID: <302d59e364665b8a27d7ffde58873b85049a5c0e.1796889466.git.michal.simek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796889466.git.michal.simek@amd.com>
References: <cover.1796889466.git.michal.simek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3007; i=michal.simek@amd.com;
 h=from:subject:message-id; bh=9uNIHfJDw1yow/FZbcwCIpcw24E08pYyeNR4YFgs0tA=;
 b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWRLRU9Uzwo8cmVqxR5TtbZlQU3rfj/dW1JUuUiA+UTjl
 4WcbIZmHaUsDGIcDLJiiizTmXQc1ny7tlRseWQ+zBxWJpAhDFycAjCRb9sZGabypmWoPjY+uaY0
 ZJ7FzpLYe3Z57wM1mgReL/zTIbWkIIeR4WzGNFnFlZt8G3nlrvLrvvgVfN1TQOz5nQ3903PmSWi
 c4AIA
X-Developer-Key: i=michal.simek@amd.com; a=openpgp;
 fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF00000151:EE_|CY5PR12MB6108:EE_
X-MS-Office365-Filtering-Correlation-Id: 6185799f-c512-4b57-da94-08df569360bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|22082099003|18002099003|260925021311599003|260925021911599003|10067099003|260925022911599003|261022105027099003|261022075727099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|56012099006|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: p5kHBL39jwDsAWBsHQtl/DGIfBoOcUWq8sQeC9enWcko85VjZkhwj5YRF+LVhUkB++7/joppdKx+F+PPJesvGrztdsUdkLWJiOjOkd6KG2He5MVRqPOaQHoRBKMihxjPRUT2z7Ygl8c7jgCknR+N01Qj2AjFld061UfLqXNtGhO29q7kNQZgQNqxUMLPcmJnB9QtNLqoj9Ql7KIyWwRYKfOzLMmZzUjhuF/QY/UkmqxsfEfRKZimf0Pcnpe1k+26RA6oOk4KwI8Y39iW5YTrVWGHwvyyHm1hMaOvhxo6cXA9cWWkbLBL1d7Gp+L2tV7muDZqiZ4qBQrWEaguqrOzAr3Nx3+iMTwkpx4D61dxX98N5ta9gcsvl1s/Sf369TQEs4CUzYJmMN5Uj0upG9ZxpyEromZ2qIkDuIb7YdytKQkL4XerdTBpRISQjnRP1ipDv/H04C+BVk9gXBAZIsjCaZXj4dU8m+OZTRrY1yKGMfBQwzirEudQ5fVeoayN2qOyEWrAc/HnQnxrVUxQhOG6VcLUyvSw8HkDGAAkfEBs1wqqKtn/zqgme70lR6SwAip39VWGogmUPpeQzEHu43g3zgBr1L+osrkm1Y20ImrbTMjor89rs6C0mZzVnjoAngoCxG+dQNPjEqxoaT2MB5Slv4FoS3JwvsrZGNK3RP7BEBZiPQVvwpx8BBU77G/8jdYR
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(10067099003)(260925022911599003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5I7I/ry9Vpv8zROEc6SC3iE70aTqCuniOAQ9bcKsHzl5xSHfZ6pTckdEE20PMNSQ+i4L6GAAGHARWWqUIiyGftUGn3N3kKYnTe8J9cBuHyMCWkKQgawMMJDjY971jAFf47Hf/nrxx2krCPShpDn2Am3Rcdaaz67tghZBIAFa2vBerkZo6eZElS3FaXjc8lge/XxU63lWeFNj+YlYl7XlzZekvLvFZkh+xdkj4ja2F6Q+1rMq5Vy5t+OXKp7Tk6EalOwD7l9tLqE/1URVwfz3yAank807yJezvHKSNx8HxfppLz8TwIgmHPlv842/ZA3T4YSpd5Kr3u29GrblqcVcEhDnsW+w9RaTNPQ6UzD+B3mz7LdNBQiYdzmkLn/iZ1lFrBqunuVtAK6OsA1Mzrw4d3UuqRScXORSsZjArluqNC99AO6M0sYY5TxeoJ/Cg9PB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:58:29.2835 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6185799f-c512-4b57-da94-08df569360bf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF00000151.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6108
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

Request 200000000 Hz instead of 187498123 Hz for the SD controller
(sdhci1, carrier card) in zynqmp-sck-kv-g-revA.dtso and
zynqmp-sck-kv-g-revB.dtso, and for the eMMC controller (sdhci0, SOM)
in zynqmp-sm-k26-revA.dts. Update the kv-g-revB copyright year.

The intention is to run the SDIO clock at the IOPLL divided by 8, which
is 187498125 Hz with the IOPLL at 1.5 GHz (1499985000 Hz). The assigned
rate 187498123 Hz is 2 Hz below that. Linux rounds a requested rate
down (clk_divider_bestdiv() in drivers/clk/clk-divider.c accepts only
rates not above the request), so divide by 8 is rejected and divide by
9 is used, which is 166.665 MHz. That differs from the 187.498 MHz in
use, and sdio0_ref/sdio1_ref have CLK_SET_RATE_GATE, so
clk_core_set_rate_nolock() fails with -EBUSY:

  clk: couldn't set sdio1_ref clk rate to 187498123 (-16)

With 200 MHz the largest rate not above the request is the divider
already in use, so nothing has to change and there is no error:

  IOPLL 1.5 GHz: divide by 8 -> 187.498 MHz (divide by 7 is 214 MHz)
  IOPLL 1.0 GHz: divide by 5 -> 199.998 MHz

This way one value covers both firmware configurations.

Signed-off-by: Michal Simek <michal.simek@amd.com>
---

 arch/arm/dts/zynqmp-sck-kv-g-revA.dtso | 2 +-
 arch/arm/dts/zynqmp-sck-kv-g-revB.dtso | 4 ++--
 arch/arm/dts/zynqmp-sm-k26-revA.dts    | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm/dts/zynqmp-sck-kv-g-revA.dtso b/arch/arm/dts/zynqmp-sck-kv-g-revA.dtso
index 7cce0906dfc3..5f83645b814a 100644
--- a/arch/arm/dts/zynqmp-sck-kv-g-revA.dtso
+++ b/arch/arm/dts/zynqmp-sck-kv-g-revA.dtso
@@ -217,7 +217,7 @@
 	no-1-8-v;
 	disable-wp;
 	xlnx,mio-bank = <1>;
-	assigned-clock-rates = <187498123>;
+	assigned-clock-rates = <200000000>;
 	bus-width = <4>;
 };
 
diff --git a/arch/arm/dts/zynqmp-sck-kv-g-revB.dtso b/arch/arm/dts/zynqmp-sck-kv-g-revB.dtso
index 63328b3e224a..8f15f206b72f 100644
--- a/arch/arm/dts/zynqmp-sck-kv-g-revB.dtso
+++ b/arch/arm/dts/zynqmp-sck-kv-g-revB.dtso
@@ -3,7 +3,7 @@
  * dts file for KV260 revB Carrier Card
  *
  * (C) Copyright 2020 - 2022, Xilinx, Inc.
- * (C) Copyright 2022 - 2025, Advanced Micro Devices, Inc.
+ * (C) Copyright 2022 - 2026, Advanced Micro Devices, Inc.
  *
  * Michal Simek <michal.simek@amd.com>
  */
@@ -208,7 +208,7 @@
 	clk-phase-sd-hs = <126>, <60>;
 	clk-phase-uhs-sdr25 = <120>, <60>;
 	clk-phase-uhs-ddr50 = <126>, <48>;
-	assigned-clock-rates = <187498123>;
+	assigned-clock-rates = <200000000>;
 	bus-width = <4>;
 };
 
diff --git a/arch/arm/dts/zynqmp-sm-k26-revA.dts b/arch/arm/dts/zynqmp-sm-k26-revA.dts
index c7fe253244f6..2eb5117ee432 100644
--- a/arch/arm/dts/zynqmp-sm-k26-revA.dts
+++ b/arch/arm/dts/zynqmp-sm-k26-revA.dts
@@ -251,7 +251,7 @@
 	cap-mmc-hw-reset;
 	bus-width = <8>;
 	xlnx,mio-bank = <0>;
-	assigned-clock-rates = <187498123>;
+	assigned-clock-rates = <200000000>;
 };
 
 &spi1 { /* MIO6, 9-11 */
-- 
2.43.0

