Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBBD606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 10:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YL3NmfoR;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oDJW5sZx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 218BF40BE9;
	Thu, 10 Dec 2026 10:42:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6j3MpcF0yBUf; Thu, 10 Dec 2026 10:42:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0760540BEA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796899331;
	b=kggDlEboVeccJ2Ar1/UXuT5i+EFghRjLPhmzzzjlXH5pRDTunLg6+HaNExQARs0rrhWB
	 jBFQksecEHYm6+y9/Pkk+9Jql1PdXpLBbx3fmTi1ft1+Jc34gU4q58ewp5oYEy80F57un
	 no2YK8bg4qgFNlrwkMOZigOiMyyLau+RWCFhOwDkr0wRb2vepyuI5nGDi0XjGv+kNeyK1
	 mMIx48KycR2P7ekjhQp3Ys63o0VyZ5St4+WZKhkU5itdvEmrdDIQqk5YZgqp2TjF9kJEu
	 kMODf5yiXfxPlXqjISVXQIIuL+GfEHbw+8nPbZuM6L+Oi8cOsTbgKkpsopWM8s3/bKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796899331;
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
	bh=cuLKRaBZc9EAQcTImoSIPRsrdWM1xcHRi7n7rk3QNGA=;
	b=VG39+0goQn5rEpDU6oarXu0+w9vb6GkZRoVN/EdHpw8RvCSGFBGWsNDIba32d6DC2x0Y
	 cN1R3BiWDuKBmru/76+kLzP3J0zRvtiSa+9RkYcOgxpdRNlf9wTLQw6B2Itpz+dfXBes4
	 KNYUvXkMq9skanRsA+hM7KboZ6sqCa4nyb1gQSy3L5Zfnl9jS3a0lBNxpPwYAakt6XnrO
	 UsWtU0wV4i4DUEdeDZKKOOtmN/Zgg/qKvoW9Gsw//0CmjLJ2HaE5BzrKgHPVbmhjjoPJb
	 9lgD2X/p6ycCQHTLB1RSutSwRcS2ZVeS+qU6fwi2B0KuYKZpp/5JppOQYNf4xyjAvvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796899331;
	bh=cuLKRaBZc9EAQcTImoSIPRsrdWM1xcHRi7n7rk3QNGA=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YL3NmfoR0cPjGDX/TZNAXfVAxVNGEomX23RLzoC1NsZ3BcMyoFBMC/xD/Xf0YVJZW
	 W2Q93B6j7rYLyeQRoTFm2xEK3Grxfc/7DbvSw7T9v+ObuixqwRzz5ny9HIMQLUFkzj
	 Zh52ZrGATWgS6EdzDlQkkjkrAVRxdP34gvl3t4XXODEqE0DUNkzl/0+9Wr7f2jP1jV
	 ddIh5DMrWj97lu10OGXkxY0AokIBpCNQBXsTwBAx2OxnA/NNZAK/TKmn62Xtbty+kh
	 F8hfKrImb8Y/o/ezdqnUqKUMTv4+cxiNJpRRfNkJGlCfvgYyNZsnjZTeSjrFb2mtFn
	 HaauPciGUWsig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0760540BEA;
	Thu, 10 Dec 2026 10:42:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4260036A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 33EC8400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AokWGUY72rHx for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:42:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 566AC40071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=padmarao.begari@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=oDJW5sZx
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 566AC40071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cuLKRaBZc9EAQcTImoSIPRsrdWM1xcHRi7n7rk3QNGA=;
 b=oDJW5sZxmfdKl0rS7wehgY6ZUQEiR9kHtXpKiKA5GFErlN6EHOol6C9Gq4yjOHqGQWLZLvit+WijdBhnVGrozUIjquRc6dLhiGtNoH7j9ks72zd11VDUpjpIO7KZxcWKTMlgLfzKcj9+xO9K7NsI3366KgT/hMu74DF2sNVDXB0=
Received: from BN9P223CA0011.NAMP223.PROD.OUTLOOK.COM (2603:10b6:408:10b::16)
 by CH2PR12MB4072.namprd12.prod.outlook.com (2603:10b6:610:7e::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:41:59 +0000
Received: from BN6PEPF00000072.namprd03.prod.outlook.com
 (2603:10b6:408:10b:cafe::a3) by BN9P223CA0011.outlook.office365.com
 (2603:10b6:408:10b::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 10:41:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN6PEPF00000072.mail.protection.outlook.com (10.167.248.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 10:41:59 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 04:41:58 -0600
Received: from xhdpabegari40x.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:41:57 -0600
From: Padmarao Begari <padmarao.begari@amd.com>
To: <u-boot@lists.u-boot-project.org>, <michal.simek@amd.com>
CC: <git@amd.com>, <padmarao.begari@amd.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH 1/3] configs: versal2: Enable xSPI soft reset
Date: Thu, 10 Dec 2026 16:11:19 +0530
Message-ID: <20261210104145.1107906-2-padmarao.begari@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210104145.1107906-1-padmarao.begari@amd.com>
References: <20261210104145.1107906-1-padmarao.begari@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000072:EE_|CH2PR12MB4072:EE_
X-MS-Office365-Filtering-Correlation-Id: 71b67e05-fa77-4526-f8f7-08df56aa382a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261021121427099003|261022075727099003|261009223027099003|261026121527099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info: odbvBOJxt54BlLf2PT3Nlkga2UhlVYPcjKyx58FbRnMogJCD79vBApbZiN0WWW9av91USMZpGLIxppi+z279YKoC85AQo0davdmL7zRDbqIKfUpVO0mDH+NHLKNbenpmPgYBD8+B1W+O0A6DjfiAXEqETwaCR3EdzM76NowPCblEzVF2Q2UEh1KkaQuvM7V74aB7ugU52sWxPRpK4x2/wmkxnuICyq8lQgc42SQnQRMxVjQ8LnkD3vcvzfbILmW/I8LVxzWfb0hEQB3b+sxjb+a3lpWKMkRa1JR5EqSZv8sr0Lu/QXtNcI5KPeKus6q8GUp1PdocWkC4ioWWuisLSpqQfNiop7GQkjiMwJPBb73wc+cxytFqcR1NDQSqrj20zNVE4tRMj52Nt6ivkASVwHwGGEgPG9MhTCPZd+5UxnF37Isw4URAhEEN+lk+BpWCLIrjxN3Bd/SapPAHNOT3K67C+wACcGA/msCIc4462DWZNHXAUHGIH/6+GOOfxUNb3FQ4zFnlZ+dJD1D48TDrPasGKwjIlnOdDzZSEovc5YZ1AxEc08nHICy1JHXDxAhRSBYe7mEtOE0P3HAL+vWSCtF+6opXlbRMW47KepPTaBFRI3n+VWj6gjYs8SyhI71jhaKmtgHChhlm8stS3tqV2WneMFPtpgjiFQzTACKVRbqX79+fb5xLzj9zZGYPqGmDP3Erz6YPNmJ4tbKct6TOsA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261009223027099003)(261026121527099003)(261102123227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: w9sSUjpjI89Zlb8KUBNQYH2X0sFCEhyNOGrwbgUNOo5cuARBI6Zus+uhbv2oe/9lq6YSbii3TdWxx6hJYnUVanAJs3eQNjG4xhr92uKk+JOLaEsqmP7n28DKn4TryUjmU4paHncXpZ5KojplyPltRMDeE2cgSSLnuwotaCRLgUmjIHSM2UmWI/vu47rVuU7JWNkNso/z/EvtloL9volPMzxqMtT9usGzSGPlzrrHa1YO5lnNQ2Nti9sC+MHK3cvclXPbAPELRORA3NCgLemp9BeXj2+6AqSc/lR0X5jQPg7fgn/zpaANtBCIBICMqPlKNS3z9uWTBhrgT55L9OUYS1Qdf/y7p2AYPW5TwNx2ARb0M7JKvnqmeLTrj2rR4f4QJwRjtAVzkokwbS0ZIs5HnBUQdUEaAjf0/csg4Qc/aN5IHUjDTg4Sbanh83dTBbTZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:41:59.6240 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71b67e05-fa77-4526-f8f7-08df56aa382a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000072.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4072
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Activate the xSPI Software Reset support, which will be
utilized to transition from octal DTR mode to legacy
mode during shutdown and boot (if enabled).

Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
---
 configs/amd_versal2_virt_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/amd_versal2_virt_defconfig b/configs/amd_versal2_virt_defconfig
index b138d58adea..b372a146f64 100644
--- a/configs/amd_versal2_virt_defconfig
+++ b/configs/amd_versal2_virt_defconfig
@@ -119,6 +119,8 @@ CONFIG_ZYNQ_SDHCI_MIN_FREQ=100000
 CONFIG_MTD=y
 CONFIG_DM_MTD=y
 CONFIG_DM_SPI_FLASH=y
+CONFIG_SPI_FLASH_SOFT_RESET=y
+CONFIG_SPI_FLASH_SOFT_RESET_ON_BOOT=y
 CONFIG_SPI_FLASH_GIGADEVICE=y
 CONFIG_SPI_FLASH_ISSI=y
 CONFIG_SPI_FLASH_MACRONIX=y
-- 
2.34.1

