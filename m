Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDFB606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 07:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xMSgv5DV;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NVLhOfNp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 79376404F8;
	Thu, 10 Dec 2026 07:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k69o15TGeh9p; Thu, 10 Dec 2026 07:58:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B8B3640501
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796889506;
	b=LW/lVEhuLVR3K8PO91Ytl58pve5jxQE7Y65gqHS1dzPjZMrwGdY4bFRT0Jq0KZC56H7B
	 p3jcyIr6D53lATd7Ly8ffmAl5hDqNyQn0SYxvlbe1sSuwX6ayMtwI66ef5i2uDmXYzt8Y
	 P2qiNJEoHdaEo3pHodSnpx0RYw2Qj0MbKatp4SONxHjTmYoWQlB4Vwd2Pl0Iy9RgWZ5qs
	 AFOwqdy/CFlDg05q9N5kjMUwfAJ/isQByrkuadGrzNiVT9YUFawdUexsb3D+OyWtMijNJ
	 G5iQdgArk2FwNHniiy0jhbZP58fuVNbprKyAwSfeVZtjbfbp/4v8RXOqZYGZAsCMUtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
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
	bh=j+TgO5jlSxpwvPfSW4y62/rtnzR6tD8OEa1hOviFy5E=;
	b=nNu1doyVPPW8aVh0Mj1F9yo1VFZhV9I9eOQzWrDUDEachkIJ8oaKVnXC5MG4+2SiqNAB
	 5RwTZDtBLOtxrYJ9GW6JtFu7SZR7QVlqfXtytAKfhT56EspYriu0diMQxbIvOAh1iw6bC
	 eM+8qnPz+AgZKfKYn0fELf9FKOWBrekjH7EXo0NOfvqelYqSluEaVqLjNhuMOnUPsAgik
	 z1ch0VOlXz/lvfex4DJK/vwj2sJewsCvMD2hLJqlUxm7w6znQkToxe/mrhomAcAeqkapA
	 K6U4EC370cgzJw9/uIRE0jTpE4+WnvFnBicwSvNoqnIl6CfS8m2DcDccAahlzloZIUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796889506;
	bh=j+TgO5jlSxpwvPfSW4y62/rtnzR6tD8OEa1hOviFy5E=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xMSgv5DVgC+zRSaF+LdKlKTyl+Sz6FbtRZvwuv+zPBYMB+obUs0jZcFhB5v5w9NLe
	 jXxh+MZ7r43ouaYKWijUby2Gr6Cd68fAHuObL4kA833O2+GLsObJgnUCvwwD6wDSsW
	 54q3kVMCJj9+I9xw8Qpu/sMXMnTeDc2r01JLk8997PIp4P2WUfoTnSHHZWNyURas/n
	 ZYMJzbac8miMGUoFRbypodt5qoA0TGYugn28BUkA+Jw8yv1W/yfrt+duPjNxLpmTQ4
	 DSMWN7i0O38WURJs2yP1fCsMNtiND9z99WVmFLkB1yROFny93qVO6Zkmc1pFU6Ht7s
	 MEgvyo/uJyJtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B8B3640501;
	Thu, 10 Dec 2026 07:58:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 426F91BF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 28DE881E98
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2tqC4DzlC7wR for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 07:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD94B80DC1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::2;
 helo=sj2pr03cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=NVLhOfNp
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazlp170120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CD94B80DC1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j+TgO5jlSxpwvPfSW4y62/rtnzR6tD8OEa1hOviFy5E=;
 b=NVLhOfNpfJNM9eunBvnbRMylZSvvzAKWTwpvxjAkZSTwGX8nXKRDxHuAJmsVr74HTN/+51hd8oxG5nlgFDj5VINwDzZPBMtegJpLU33siuBSc0fk0hc5vHGX1hhLHEY0OqLWJdRhizmvdCaljqjtn5IY/CNW+XPjnUOwOISQEfQ=
Received: from BL0PR05CA0019.namprd05.prod.outlook.com (2603:10b6:208:91::29)
 by MW6PR12MB8900.namprd12.prod.outlook.com (2603:10b6:303:244::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 07:58:16 +0000
Received: from MN7PEPF00000151.namprd04.prod.outlook.com
 (2603:10b6:208:91:cafe::11) by BL0PR05CA0019.outlook.office365.com
 (2603:10b6:208:91::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Thu, 10
 Dec 2026 07:58:16 +0000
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
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 07:58:16 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:58:15 -0600
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 01:58:14 -0600
From: Michal Simek <michal.simek@amd.com>
To: <u-boot@lists.u-boot-project.org>, <git@amd.com>
CC: Tom Rini <trini@konsulko.com>
Subject: [PATCH 1/3] arm64: zynqmp: zynqmp-sm-k26-revA: Remove clock dividers
 for IPs not on SOM
Date: Thu, 10 Dec 2026 08:57:49 +0100
Message-ID: <0930df95fe02ee01ef9a8ea7d5fbc33afb4096f5.1796889466.git.michal.simek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796889466.git.michal.simek@amd.com>
References: <cover.1796889466.git.michal.simek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2087; i=michal.simek@amd.com;
 h=from:subject:message-id; bh=ijsrWTcr3XdZLAGw2XM0USnkzHcGI93rMubxEyxiKgI=;
 b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWRLRU+QYpzYzFViGyza8emRr4T5yirj3VNnLPFtSlJy2
 rxtSRZXRykLgxgHg6yYIst0Jh2HNd+uLRVbHpkPM4eVCWQIAxenAExk0wJGhgO31qxcuvz2l/Vx
 vwMWir/4v5Y9/n8Pz+zuLYuYOPeU+yowMlzh4UtMm3nMu0S7N36hbBPfV8/zcg+m3PYylDzcLDa
 niQcA
X-Developer-Key: i=michal.simek@amd.com; a=openpgp;
 fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF00000151:EE_|MW6PR12MB8900:EE_
X-MS-Office365-Filtering-Correlation-Id: 21c508d7-a26a-4b7a-ec1d-08df56935920
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|22082099003|18002099003|10067099003|261009223027099003|261021123027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: rGprm15xD0Hu3LrOGT7tkuVuIKCxaUQwxO8YKTDD/K4Xx1gVMxd8DJselTrzSvBtS5IdNImuDMEvLh5vtLzRGpSCj0He3FVyVlgCNoDbTjWZZanZZNwEd0rY1WdPSCpuNLZO6LY06v+N2Yy1Z1Z3Yxbx0cv3EfKtg3fCyqiroMGqY4NqT8aAkWvjEAYriUtYQvxcPImFpI7EuVhiDvOEEMfjWKXOIsGDpzyI2biCj+doBIeRFVg2ifskB8I1V949F+cVnGp1xyXUrq1hZJZkswbRtenmLYS12COHvc8LPzZzJoRYGsLUyBNwJGjU+4xPnCT2g3okW9UGf4bysFggYv0QybPDe7wIdnTqsbnSxc2r0lhwa3puLDD63bQkVfS+K8Fg6EhGcp2X5wEea5qposfY4R4PmKAEt21mbMMWdfdCYu0Y98+R6j5kABhRXMcJXIRJ4ukCKzHzdezXWwzipz0qizp3+wrspC1Q5piZRYJNJVfkHytxI38t45Wqkpp4y8Aaiyh86ERAA5TFwn80TTHAokw3lkYc/l/ALmzNHv4fUhl5L2YjxEk2FQt05WIQwjemVlFp3qdKA3kDUsKCY8hJrg4Zc+OVw+TcFJubo7Ql8BEf+fmE0StKORu2NsjcGJDlD7KSCSAi3a6BTVStdBkyIvkzQ5lW9Lt9rcz5/OXSB9NZ9l3Qmk6vRkdoyfW46MT6zAszpY1g2qEFKDT9fw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mwIIfbvC4U9BfiZHsjnnSkIBJhgIoCSGbCfLCqe+Tp4U5dz8APVSqnMsYudc7MvRL8OlPaOoJ2ohie2vk02dS2UAjiT/wWWrencKteKMwUglO/jTT2ifGWbtuJpY4g5QxSkffZS4fwekwuVHBE/ATnuYKRIwEuiV7us1ASuqaw0x+mAJs2XC/8UN+EfkIxREXySl6UWaQFx/tSbBpKZw9rgyvlYHN+1ynOXVWuI5MV5ev4+pKi7aoHL5N5Lr34UhDYrb7vUwvZeSbxppvoLPbZlu5HLe3SyqScHQwjtX5WBrrCEZHRkr6SfWM6AE0E2RJPlvYCNAdQtijiIV/qX3iPDlU/wr0UjcdZKesLlx68CdN0caky6ZCiPu9sqUz0uhWqXON37DVjLMu0ewn8qBG77KiZaXoa4OjV2VLPGQ07UkSEjAvv7l8ebKbqKCFqwV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:58:16.4968 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21c508d7-a26a-4b7a-ec1d-08df56935920
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF00000151.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8900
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

Remove the divider setup of clocks which are not used by the SOM from
psu_init_gpl.c. These registers keep their reset default values and
are set up by requester based on a carrier card presence.

Clock setup lines removed (old value written by psu_init):
  CRL_APB_ADMA_REF_CTRL       0x01000202   DIVISOR0 2
  CRL_APB_PL0_REF_CTRL        0x01010A00   DIVISOR0 10, DIVISOR1 1
  CRL_APB_PL1_REF_CTRL        0x01010A00   DIVISOR0 10, DIVISOR1 1
  CRF_APB_DP_AUDIO_REF_CTRL   0x01013C03   DIVISOR0 60, DIVISOR1 1
  CRF_APB_DP_STC_REF_CTRL     0x01013803   DIVISOR0 56, DIVISOR1 1

Signed-off-by: Michal Simek <michal.simek@amd.com>
---

 board/xilinx/zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/board/xilinx/zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c b/board/xilinx/zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c
index f8d7c8466f6f..09f0925b77b4 100644
--- a/board/xilinx/zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c
+++ b/board/xilinx/zynqmp/zynqmp-sm-k26-revA/psu_init_gpl.c
@@ -66,17 +66,12 @@ static unsigned long psu_clock_init_data(void)
 	psu_mask_write(0xFF5E00A8, 0x01003F07U, 0x01000202U);
 	psu_mask_write(0xFF5E00AC, 0x01003F07U, 0x01000A02U);
 	psu_mask_write(0xFF5E00B0, 0x01003F07U, 0x01000402U);
-	psu_mask_write(0xFF5E00B8, 0x01003F07U, 0x01000202U);
-	psu_mask_write(0xFF5E00C0, 0x013F3F07U, 0x01010A00U);
-	psu_mask_write(0xFF5E00C4, 0x013F3F07U, 0x01010A00U);
 	psu_mask_write(0xFF5E0108, 0x013F3F07U, 0x01011402U);
 	psu_mask_write(0xFF5E0104, 0x00000007U, 0x00000000U);
 	psu_mask_write(0xFF5E0128, 0x01003F07U, 0x01000A00U);
 	psu_mask_write(0xFD1A0060, 0x03003F07U, 0x03000100U);
 	psu_mask_write(0xFD1A0068, 0x01003F07U, 0x01000200U);
 	psu_mask_write(0xFD1A0070, 0x013F3F07U, 0x01010500U);
-	psu_mask_write(0xFD1A0074, 0x013F3F07U, 0x01013C03U);
-	psu_mask_write(0xFD1A007C, 0x013F3F07U, 0x01013803U);
 	psu_mask_write(0xFD1A0080, 0x00003F07U, 0x00000200U);
 	psu_mask_write(0xFD1A0084, 0x07003F07U, 0x07000100U);
 	psu_mask_write(0xFD1A00B8, 0x01003F07U, 0x01000203U);
-- 
2.43.0

