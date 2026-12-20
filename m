Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58817606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FHlLTZgL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO6hGYW7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED1AE60674;
	Sun, 20 Dec 2026 16:50:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S3yjvkvjkrhY; Sun, 20 Dec 2026 16:50:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B5CB6606BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785427;
	b=BJtGU5dhLa1gbN9mITHU33j+kbs/VkSBbOMRQ2+hgod6t7BUZQ0B34JaFFcTHv30tuh1
	 ddy+m1whWk9oO3WL09RHNjwXVyzT57JmZFVFnDDTpikpe/9P9AlYOj5frcJg5j1xE4bO1
	 zQvxK7JBmVmEQmXGqMrQNTIhyLV3nebc5MmJMEPOW5eiz1QCmCmhDkrllWbPgK4cOkb/A
	 XJaR9++dUwYcLlHjETtwraKeQhM5bUMydFENvoWVuuJfdaJpCM7t04xSr6FAYFMZA1nXs
	 6ZfriYY+wv37G3QO3ormyPqN36xMtaY3fGg4QFT9SrSBnZ84UYJr2QFN6mUSF7LrHoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DT09qW/IRgLXxjD7kHVl5WSwzV+FO/88T5UP+kTYZAw=;
	b=RKT6e2Hois47ZKB9Z6kaNiDYzq959wHV3c+kUTKH5EfJXWR4xH2RfRoRB4MNnD4JJEmZ
	 /3XWRPfNmXRaIdbSlxN6q4x4Yszjcqs5sGyDBEvHfiL/eq1IMnHWDmC02Lg1FSc/JefF9
	 Bny4xpI1LRPjsTsgi5+bV2oc3yAbWWBp3xm7Ly0dged7TuXNkWonlvVymYAi6KqeB7WKm
	 N7VpMXMXK0lfIkheOHiDf6V3VTsL7JzWcclvfON+ubwOZwrfkP15c+WJeP8ol2N9X+BvG
	 wdsW8RdT3VNTP7yGNUyZ9Sp1L2GN3n0kK0C14O/rRwG9+GMhIIK7udCgjnAL2K1dGcQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785427;
	bh=DT09qW/IRgLXxjD7kHVl5WSwzV+FO/88T5UP+kTYZAw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FHlLTZgLzj2o8TUpv2L14NtmD43RghGkcHDF2j2aUjAOTPfN1ps0kaH7qWzdsZS4j
	 5GiwMSXlI5oX0mIMh48H2wUsm3VWmlsjbshz9zSdrAhspaHQJJkvIuRfiYRsTKNL8Y
	 Z/EIwj/ulJV0v6VxFE9ORpPsDx0Q2sgMWnTatBvIUCODNuIMEaiaEvWRzslEPLuWy8
	 V1r0NjyuzbrHftbsf/+QY0aePXXFhdEZ0qVOmqmcMkzaaDH2TYNhiJX4/UB92CZLQf
	 z0CHlaLybAuPhy2Oc+EmMeh39giRiBVxYf97I5eSvJLBhwqWVrKBdR5JL/ODWPbKER
	 DAHiROfEDgd5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B5CB6606BB;
	Sun, 20 Dec 2026 16:50:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 986326C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7E6BB4005F
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fjBp9kHMKqDE for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 11:43:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 765CC40042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::232; helo=mail-lj1-x232.google.com;
 envelope-from=illania22@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=MO6hGYW7
Received: from mail-lj1-x232.google.com (mail-lj1-x232.google.com
 [IPv6:2a00:1450:4864:20::232])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 765CC40042
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:16 +0000 (UTC)
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3bc6a51ef9cso22061181fa.3
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 03:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797766995; x=1798371795;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DT09qW/IRgLXxjD7kHVl5WSwzV+FO/88T5UP+kTYZAw=;
 b=MO6hGYW7BMWIx2bo7NanCcvu7MNU0bSKqeabWIQHLR6m1Rz4OgW/AJT1e6g/CGpvsg
 jK3ADgwWnJ2sJjVF8q5NCjd447GX842gfrXx3OBQVSmibh5eMVTSc5HiRaaaBkE0cdGs
 /Z9MOEbsyMXOTrWevzVCz8HLGORhMlBUnGo42sVj27HHFeRHuwzw/3Wc3TieoumHuGc7
 5RQg02+5M0TVUe1+7l9oOkKumpjekFu6kdj6dJHnfpRkUxRyslo+JuXj6TKZVJjB2tDp
 tzQNUcyv3hcBB10yrU+mG1kUwOeya26eJDqqtV1j395s2szcmt3NWJGU/TV5+gicCxzI
 5l7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797766995; x=1798371795;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DT09qW/IRgLXxjD7kHVl5WSwzV+FO/88T5UP+kTYZAw=;
 b=rpTPh/lhk+bdK+gjNqQKMWA/FB6MV1yPGLdy5NVJnGRr0x+Rnp0GTQX0GDytX9ar0/
 gP/zHH9AK39LkPHPQGaSgWl+0E8351/AF7S3CGiXXMiG6vQAB3vfQekde7Zg1uEjsGU4
 ybamz4AlyO9lWc2xVJPQlm6hxwnyOffaVIAA6fu2nPpxWBzAck+G6GIj3QEF3344WZs3
 OuPdbxTaV9HMZmmvATl0ZH6iWbdLFfWjPxEi59JpNKcLaKwzcYro2YgGA3z5Vi1X1m0w
 HEgzhAmn0fCNMVmd6qKlC8/C4Xy+QnRWzZFn+qqVnxoq5U8Ostjxz+BKeAOGJjOznT4Z
 1L0A==
X-Gm-Message-State: AB4q+uFNbg8/C8rCcVRQnChMfRiRFtD5uJvGOBJn7gbTTT5w9YSYb/96
 zxZBBIKVjXZNQSOplY7hreIga7OIzE1DSHP0E9nvzfNGRuUmFRo9IYFFua5ajbKV4V8=
X-Gm-Gg: AZFdTZfBCML1SDt+1nX0vsjufouT93hIe8VlxCX506EsjzCRpZ0UHaViSUZVWgLywvc
 CkBco0sgxFHe3tKDrShKgtl7rYHopGiDLYrFzkw2ndGRgDrhOtD4det9nEuVjQA/UmqrBAf1xY2
 SZFdTbNiOmCnOHw50DNxZPem/e25zGbVTalH32DyHq7yYUGjw3e/frCLFp6sUIXmii/nn+ORPDn
 QnFKW75/7Z+BeYwZsoxEdVOocmk1cKWNg0NUb1g/4a4vXpMlL2rRABaKi/UmyO28o0bgMJUKTAw
 qhnyjfGHnaqzLcKjyqv+qhBGDfDG6jeES1ucMdhvAMcksddnPEDCOBcTaXNbL1eU8L3YtSlwtJr
 IQg8ikfAVoVzzvebafdCaC+Tqvmg2gcespn+YiAJ5Je4KXG1lkPRtCSBlMclp4/ZDj1EXHPTu6H
 ZYuxh+EQg/SnDy5YWjWRvXKLhN69WTGJ+liKP155DRlnJebzHEk4ZV09cNnJZOVEbsAIinOs/T3
 e5Ij3oeESLasm82J+oe6tbRdxlCL9qJmlQdcB+tNJbxMkW4SFReEbnqGxKXzTMDx5n3/XbXlBeX
 NTOkzWyTJl01BWHCO50KXYALBQazWpU=
X-Received: by 2002:a05:651c:a101:20b0:3ac:e304:65 with SMTP id
 38308e7fff4ca-3be74955659mr5039581fa.29.1797766994404; 
 Sun, 20 Dec 2026 03:43:14 -0800 (PST)
Received: from illania.lan ([2a09:87c0:13:122b::29b])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4ada2e91sm11405041fa.12.2026.12.20.03.43.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 03:43:13 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, michal.simek@amd.com,
 dario.binacchi@amarulasolutions.com, michael@amarulasolutions.com,
 jbx6244@gmail.com, aford173@gmail.com, Illia Novikov <illania22@gmail.com>
Subject: [PATCH 1/3] mtd: nand: raw: zynq_nand: add SPL NAND support
Date: Sun, 20 Dec 2026 11:42:35 +0000
Message-ID: <20261220114237.267034-2-illania22@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220114237.267034-1-illania22@gmail.com>
References: <20261220114237.267034-1-illania22@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 16:49:59 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the SPL NAND Kconfig dependencies and minimal SPL loader hooks
so Zynq boards can boot from raw NAND in SPL.

Signed-off-by: Illia Novikov <illania22@gmail.com>
Tested-by: Illia Novikov <illania22@gmail.com>
---
 drivers/mtd/nand/raw/Kconfig     |  9 +++++-
 drivers/mtd/nand/raw/zynq_nand.c | 47 ++++++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/Kconfig b/drivers/mtd/nand/raw/Kconfig
index 6084b614358..162be8b4d8e 100644
--- a/drivers/mtd/nand/raw/Kconfig
+++ b/drivers/mtd/nand/raw/Kconfig
@@ -570,6 +570,12 @@ config NAND_ZYNQ
 	depends on ARCH_ZYNQ
 	select SPL_SYS_NAND_SELF_INIT
 	select SYS_NAND_SELF_INIT
+	select SPL_MTD if SPL_NAND_SUPPORT
+	select SPL_NAND_BASE if SPL_NAND_SUPPORT
+	select SPL_NAND_DRIVERS if SPL_NAND_SUPPORT
+	select SPL_NAND_IDENT if SPL_NAND_SUPPORT
+	select SPL_NAND_INIT if SPL_NAND_SUPPORT
+	select SPL_NAND_ECC if SPL_NAND_SUPPORT
 	select DM_MTD
 	imply CMD_NAND
 	help
@@ -676,7 +682,8 @@ config SYS_NAND_PAGE_SIZE
 		SPL_NAND_SIMPLE || (NAND_MXC && SPL_NAND_SUPPORT) || \
 		MVEBU_SPL_BOOT_DEVICE_NAND || \
 		(NAND_ATMEL && SPL_NAND_SUPPORT) || \
-		SPL_GENERATE_ATMEL_PMECC_HEADER || NAND_SANDBOX || NAND_CADENCE
+		SPL_GENERATE_ATMEL_PMECC_HEADER || NAND_SANDBOX || NAND_CADENCE || \
+		(NAND_ZYNQ && SPL_NAND_SUPPORT)
 	help
 	  Number of data bytes in one page for the NAND chip on the
 	  board, not including the OOB area.
diff --git a/drivers/mtd/nand/raw/zynq_nand.c b/drivers/mtd/nand/raw/zynq_nand.c
index ca1aff25a52..46f60d39a84 100644
--- a/drivers/mtd/nand/raw/zynq_nand.c
+++ b/drivers/mtd/nand/raw/zynq_nand.c
@@ -17,6 +17,7 @@
 #include <linux/mtd/rawnand.h>
 #include <linux/mtd/partitions.h>
 #include <linux/mtd/nand_ecc.h>
+#include <system-constants.h>
 #include <asm/arch/hardware.h>
 #include <asm/arch/sys_proto.h>
 #include <dm.h>
@@ -1299,3 +1300,49 @@ void board_nand_init(void)
 	if (ret && ret != -ENODEV)
 		pr_err("Failed to initialize %s. (error %d)\n", dev->name, ret);
 }
+
+#if IS_ENABLED(CONFIG_XPL_BUILD) && IS_ENABLED(CONFIG_SPL_NAND_INIT)
+void nand_deselect(void)
+{
+	struct mtd_info *mtd = get_nand_dev_by_index(nand_curr_device);
+	struct nand_chip *chip;
+
+	if (!mtd)
+		return;
+
+	chip = mtd_to_nand(mtd);
+	if (chip->select_chip)
+		chip->select_chip(mtd, -1);
+}
+
+static int nand_is_bad_block(int block)
+{
+	struct mtd_info *mtd = get_nand_dev_by_index(nand_curr_device);
+	loff_t ofs = (loff_t)block * CONFIG_SYS_NAND_BLOCK_SIZE;
+
+	if (!mtd)
+		return 1;
+
+	return mtd_to_nand(mtd)->block_bad(mtd, ofs);
+}
+
+static int nand_read_page(int block, int page, uchar *dst)
+{
+	struct mtd_info *mtd = get_nand_dev_by_index(nand_curr_device);
+	loff_t ofs = ((loff_t)block * SYS_NAND_BLOCK_PAGES + page) *
+		     CONFIG_SYS_NAND_PAGE_SIZE;
+	size_t len = CONFIG_SYS_NAND_PAGE_SIZE;
+	int ret;
+
+	if (!mtd)
+		return -ENODEV;
+
+	ret = nand_read(mtd, ofs, &len, dst);
+	if (ret)
+		printf("nand_read failed %d\n", ret);
+
+	return ret;
+}
+
+#include "nand_spl_loaders.c"
+#endif /* CONFIG_SPL_NAND_INIT */
-- 
2.56.1

