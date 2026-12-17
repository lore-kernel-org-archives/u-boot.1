Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4993606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tXe+VpEL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5300A60F96;
	Thu, 17 Dec 2026 18:52:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2QjyUF0NzqxR; Thu, 17 Dec 2026 18:52:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0F90960F3E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533549;
	b=Fy0AA++W7MDfQeZg3HqGdy5vF/bkl8I17XScg4X/fxCWL7Jfz78piPvwFV3XI/ja02ZJ
	 OJ9EW3qUwX8qJwCadfdqDyCKFIH27uaAq9HF9NbDVm+nbJ6O1cMbec/qduUu9hiJZjcc5
	 kceDytpvpqtQI2LS/HGwNgoJA5JdXOOcmttKphuyit+ZcaFeaAOneyvt/qC5/HdxjJjob
	 oTk+eYvDOpWY5hDJxZaY7eRJxxhH3ujAfI1zNiHe7Xbsidxj0npClyX1jy3n4TbrfF5ue
	 Zpv2OO9KrwD2H0Up9LY7EmpJRQcLCcC1HGAZCoR4qtArWazJbl+0UaD1BxtHqHPfRWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533549;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=92f6B1r1JE500FO05GxMDcJnkhbYHcba9j/lo+ntJ80=;
	b=YKifedkGwEi95WmppXsR4bRMxOQLnr211SyoZPlV915VK2MWvA9XwBSoiPg3wskQHJDO
	 7csBKVBYayQk6O3Jtpf0wp8BzF0whw8yLAsgjwQth1uZx9XG/HHJpdRjnRhlrS3N7BV0f
	 cSoTA8zHP1lujC3lFJ3SkYRh+y7XicRMHQ7BRsHAzjpHCFxS1dXzB7bqjn8UU3LFZ0hW/
	 5uka15OHhh5dxDcDzbXlYm36nmfPTJFbSv6uKufST7k2S0WuDsPHqLhAyj9VNuy8xceXo
	 ftyC07YSKflvNOhFe4CnfLSvmuPWFJA6BCw4pgLTWD4W4GHgbArl1o1kh2qGGlS6qAw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533549;
	bh=92f6B1r1JE500FO05GxMDcJnkhbYHcba9j/lo+ntJ80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tXe+VpEL1Xm0KJ8W2ryMYYxK29PSG/bNJs8mrSg+o4QIJK/IYzHu6XIBQHCWl4ejU
	 cLnJroq+ifHXqDou8OFbA2Dx0ui21JF4v7EzABFTJxwnDylZnsjuflndmnuaCWTR8t
	 rxPh97vKzzNJ6QuXK0NuaZGdCGm94Q3Z2LxTM0o9htTqdmynG62PJVurewkmTZPst1
	 CFKdUCqF3mqqopIb3qNEres+NEW2Wzf7U1PqOzomIeNu5+p1xv2VDs39P2+dwEE6Me
	 AXPLgkLA/5tFoylC332mRHd95tk/qaw2d9Hm/Vioz/90NT4S+skVjQurNPnSgtd2ce
	 k3QWlW4svwLuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F90960F3E;
	Thu, 17 Dec 2026 18:52:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2515343D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1569840D5E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eDqi1lAhex1Q for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:52:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1BBC440D5C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1BBC440D5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:23 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0695.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Thu, 17 Dec
 2026 18:52:08 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:52:08 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/3] scsi: Service the cyclic tasks in the block loops
Date: Fri, 18 Dec 2026 02:51:51 +0800
Message-ID: <20261217185153.973929-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
References: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0009.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510::19) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0695:EE_
X-MS-Office365-Filtering-Correlation-Id: 8144ce9a-5e1e-4ae2-d161-08df5c6ed9e4
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|5023799004;
X-Microsoft-Antispam-Message-Info: yfuGXPTKhPpfLPUIHF7SejG91B0NqgvtINlOuIv2IQfrT0Ju6AM0jRDsV0hyY9EVHc/f7aq84LNtztbnAzg4pkbpKjOTLc+obPUePRoCGQ1ii/jTnBeYDjsLCZ46EVLxl0DyhV8sZ4Nrw/vMXTRZrBl49OClTd1H6pqp91gbLdDA4iwpr61Ae3FN2DuJdnuPgxVz/RUFkTd3ACeTCzvsk22uaZw4iPdr5n5yghF/YTuIMOxhlD1ojpm3ddovAuS1p75w7lxib4RSgKCnAjMfkZhEFlaGpiBVEkdUn0Rp/bBJ+JHpx6dVpNXkZDkSRu23TmG6EfB+umdxgbWKBqKy5cVZTNd9ppVLelTJ0WQ0mj1kkowwwcxi51kHPXU9p0cz1qGTg/UGRbyh/QvdGdc/TFcAGV1ycMyCtIA9JVv8gF96gnJZb3eeqjRcmsZmtn1wYtqTPXfxiCD+TabFnct4UTWtYuGKwNZ/HhZ/PJf7g2fp7p5o5amYVI+c5xAUAxUnrqJ7Vcagpvuq78mvmfPBWRkSeVuSsuMHwg9Pxw8PuFUkMciHXvirw4kbC9kSGp7N
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(5023799004);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZirpxPlm0MBhMnowkk30BlsjSNrCQi8THG1AW0YLVp/ETFBt4cT0PJrdgeI8?=
 =?us-ascii?Q?h+5aYRs8RxynbzVxo5crM7bi76NAzFz0FAnYHnXNrEqyiTHxlJOFLmB9AkrL?=
 =?us-ascii?Q?bLpfRCdF9FlJYi144tJOb24xYYmLwajHkZH0K6qfuL7MXOoFjO5/1i60FWY3?=
 =?us-ascii?Q?kr3mYmcppG4QHHG+6uPiufApyia8/PM/DLax63pXfkaACPzTnQn0et7BWaaH?=
 =?us-ascii?Q?fkKgHG7dGA2Vj43t+22RroNorHQ+V+ZyQRBlLmif1zF0atQrcDYY1mVi/Z+b?=
 =?us-ascii?Q?Q+qkwER+7zrquJH5DvD+oaRKlRyPIbWLSmOiU5BCBV97kJqv6NKHdps0zxwT?=
 =?us-ascii?Q?//+fVJZaezKo7Ls3d9mfcqOHoxuORj2ZmX86BnWkytv5etjsa1Elknzd+jSH?=
 =?us-ascii?Q?HeiiTglpbZFSS/OKPZh6LHII1e+RBqSpRqY0QZ9Tlbsychq4T2fG5szrIxQg?=
 =?us-ascii?Q?Ju9Hf1SEto7s7JltsA4dCaFXUWa8dattOLJNVG13x/E8UC3cUjeA/ZAxuEML?=
 =?us-ascii?Q?eHJRQwiDEmvDndN7lp/K72z3NlB7I1GghIcoEoY7emz2KSxhJaehgg8/kI3l?=
 =?us-ascii?Q?6s+3EZK7kdclLXxxNL2iJm+hS4Po0Vsbk1uq5BqOZi83+nnpTDLpt/UpKW/m?=
 =?us-ascii?Q?Z3JafPAz9lLaVwK5hLCprFAFDNvDr1usvaQCc1XE7tXwlmW6KYCUa8KijKyo?=
 =?us-ascii?Q?s7NucqXUzO1e6qpxaTcHpuhCiJKt5/us72TzS11yCaLO25lqeNYOqS65RvJa?=
 =?us-ascii?Q?dRbTcCqDz2cTxnj8OWXJzC8Yn8Sd5Z0s9DPBBhT4hYGx05wJLrcxt32Jjzgc?=
 =?us-ascii?Q?tPE49oAHp1/GAtTnh80gyGvx6XYTQJXCFzgRXHJg/Z5AiDkj0HZjTpSAt99T?=
 =?us-ascii?Q?F31+yblLwqpDSdJiwRvXQdweXIfEIFHNCKtsaQLIC1S0YhQVKPNwTpF4idro?=
 =?us-ascii?Q?pFbw/jMU4xSnP6I1Y2xl3BdrhdK9XYbhs7W9papCRyskCBQ0Orl1DRiUZw5B?=
 =?us-ascii?Q?RT/o4QuGBTaTEkqKnYZi+pxh2RyCUWr14/HNNlBjFaItyNE7MXzFV+TuHVdN?=
 =?us-ascii?Q?j9O8FA53hiv8K8jC9aQf/SWMZkNNqD1f6UnaiJMVHP/nAVZ3tV5xxbCm4Pnx?=
 =?us-ascii?Q?fyLwX2SkETVc+mjyKZaAC0zJE5UuHo0BYv3baYVTd50axVVSR9iIitsbxXYL?=
 =?us-ascii?Q?8LcUkNWonp0d2lEPU3Sa487TnbmCEvrJ1ADI4PAFHuRCpq/Sl8nO+enYCHJP?=
 =?us-ascii?Q?qwQGamu+gihSaTE0WbOf6OC52rayUzVpQNRHingP/H0BdwFlcYO9H4tZOZHD?=
 =?us-ascii?Q?zuwaSJw1fF4wDBw6cGseIlowXK2EIKw87FjzdmSN214izS+fsq8S6XY7RSNx?=
 =?us-ascii?Q?mMx/gMGwEwtC93n0Gvs7Q01wx7MmTXnY059XyKOSmim31RY70rhphTB5qPVz?=
 =?us-ascii?Q?G3hZpZ2aHJb/lZ4M+5P+3A6xB0EB9HT8rzoF3ahYPT20hjvivi9AiAxcgXW0?=
 =?us-ascii?Q?Qc8iXCO8xD/b+3uIPcHdyf+WtbDUw+LscFRLFVE/5Ce+VkvYGrcvGboU/liV?=
 =?us-ascii?Q?PqjcicCnvZlaibizEQm33dx9PWMe8O0LWaC1yXLohxL49bGq68mUdnU8XYOs?=
 =?us-ascii?Q?qud9P3LrikzGwh7L3yiCO9CSfiJJD8ckjgO5L2Ogto94eXeIjSBcpdSGnoM0?=
 =?us-ascii?Q?p/XZin5d7Ji9/1JBgRj2py84ynRQaQpGoPKmZQUtGHRpxYUKMuP0zWJ/X706?=
 =?us-ascii?Q?z++VjgTDmyb8BDcBYSHGYp8GnvNulhs=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8144ce9a-5e1e-4ae2-d161-08df5c6ed9e4
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:52:08.3320 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BmJcOPxVQF/dzgwWtFx7RY8HSfyXJMbQx9823GlBarcG6C4Bb9BoUh+ZQjG25+1UkHrfifktx7vWcwhhkQH+1jgW5fGJC40o9njKMEzzV8U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0695
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

scsi_read(), scsi_write() and scsi_erase() each split a request into
passes of at most max_bytes_per_req, and nothing in those loops calls
schedule(). The transport below waits only a bounded time per command
and never services the cyclic tasks itself, so with CONFIG_WATCHDOG a
large read, write or erase runs with the watchdog unserviced and the
board resets partway through.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/scsi/scsi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/scsi/scsi.c b/drivers/scsi/scsi.c
index 50e7d749921..31eb73d749f 100644
--- a/drivers/scsi/scsi.c
+++ b/drivers/scsi/scsi.c
@@ -9,6 +9,7 @@
 #include <blk.h>
 #include <bootdev.h>
 #include <bootstage.h>
+#include <cyclic.h>
 #include <dm.h>
 #include <env.h>
 #include <libata.h>
@@ -195,6 +196,8 @@ static ulong scsi_read(struct udevice *dev, lbaint_t blknr, lbaint_t blkcnt,
 	      ", blccnt " LBAF " buffer %lx\n",
 	      block_dev->devnum, start, blks, (unsigned long)buffer);
 	do {
+		schedule();
+
 		pccb->pdata = (unsigned char *)buf_addr;
 		pccb->dma_dir = DMA_FROM_DEVICE;
 #ifdef CONFIG_SYS_64BIT_LBA
@@ -260,6 +263,8 @@ static ulong scsi_write(struct udevice *dev, lbaint_t blknr, lbaint_t blkcnt,
 	debug("\n%s: dev %d startblk " LBAF ", blccnt " LBAF " buffer %lx\n",
 	      __func__, block_dev->devnum, start, blks, (unsigned long)buffer);
 	do {
+		schedule();
+
 		pccb->pdata = (unsigned char *)buf_addr;
 		pccb->dma_dir = DMA_TO_DEVICE;
 		if (blks > max_blks) {
@@ -313,6 +318,8 @@ static ulong scsi_erase(struct udevice *dev, lbaint_t blknr, lbaint_t blkcnt)
 	debug("\n%s: dev %d startblk " LBAF ", blccnt " LBAF "\n",
 	      __func__, block_dev->devnum, start, blks);
 	do {
+		schedule();
+
 		if (blks > max_blks) {
 			blocks = max_blks;
 			scsi_setup_erase_ext(pccb, start, max_blks);
-- 
2.43.0

