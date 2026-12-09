Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208AD606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D6XyuYuV;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=hReGk7p9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D11FC81EC9;
	Wed,  9 Dec 2026 20:51:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ox60Xm8VTQiU; Wed,  9 Dec 2026 20:51:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AE13A812E4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796849503;
	b=JdXx5GX363IudafjHYSJFlnFzH3ev9gJnt2Ib81+e0RcoIgsR6YeQ9vlpvMDAHMZauQ3
	 1E0GqHmeDVtl+egas1GGqoCYaWhZ7j1Pc0kMv5v28ghLyftwsseAr1tF2EPNqUVgyH/V2
	 hcDtUQDS1fPF7Mn+h7DwQdwO3nYXZZI0NcMXi9YYrRH3dJC7ijRXEF2/rs8DP98/QysoH
	 30WWbDoI9ONi8BvrmQzs6f0zczaQGcmiCq2Y+xsrY3YoBsT5kneOBfDaK1suoWSFVCVF/
	 Gr4ZXzkUP93bwk2IVrPgjTHVFFhDl9qQP5QEThDsIfcMZrX+DIOle56z0qG8mLvR/gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796849503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=korLc0+8Gn8/wLtB9/FkGsBK3PXiscyMUTVOLcsBi+g=;
	b=I7J/QktbmatLEHVb31BCV4+jeWEyWjIZ3siQtMLiDdUryTuipOLvMlAM4T4qzHkTw5zp
	 DW/su91F6P9n0n8UZzJiqVFMTIJfqSzgHImb475Ro/Oqf6IUXzY1j7HGi1FucLb2OiFWJ
	 HcZxiXISK9/RcRevp0Fr8w3HcSBP7puKMZf0wLNfwtE81tA2nbcwo3P/7Bc6C2rZLzZZ4
	 i3Dv6JZnFOZstyW6etEiteA8qvDMq0iLyVf5tPZ5y2LwUQvtNcU9IbR0CcyLLb+Avdane
	 t0aq7ofQPIRvSJ6WuCzCMhly+DTuIGlQbNnzGAun6htP1ou2ulji4LQOjKo6w2d2NqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796849503;
	bh=korLc0+8Gn8/wLtB9/FkGsBK3PXiscyMUTVOLcsBi+g=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=D6XyuYuVvmRO5gjvocBOA3cVvun/NDQIzjpH/sisdZekaOGbarw5d6LFfFatfbVZf
	 JOetE4dQpKFcxfgQiHY53fkoo+6HEbqNMXydMqOLn2q609ftVWguiM1ObMSUq6H9G3
	 4sFH8FGfu79g5HgFrNkX6d1ySu92+cZ+uWOZZdLlSRMWP22LLTz8BomudN37wOM3Ia
	 3NQjuucIBEQwSvrlUtW7n5btpcHWhPeNVnK+sfRjKxySyhd3JeSJKKPnChsRnyK6cn
	 qmer6gHMlShvG0OksKhMx1+Vtp3MNhlJLiePelu0/bffsjM33iYDccIIgW5W49PjHS
	 vdQsqrlbWX8LQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE13A812E4;
	Wed,  9 Dec 2026 20:51:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CE53372
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:51:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 72589400E9
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:51:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LCRxoyjaMqRC for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:51:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5C831400C8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=hReGk7p9
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5C831400C8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:51:40 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-716b58a4365so750379eaf.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796849500; x=1797454300;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=korLc0+8Gn8/wLtB9/FkGsBK3PXiscyMUTVOLcsBi+g=;
 b=hReGk7p9gRjSbSuXf2hEs+duI4I+Dl1pDiHQh+jUaz1lBAEChL0rsUrUNHb+Q38v5j
 +6lyrs1IRlR9egEa0jUMgL/o7rhwCgRsmH6b2B8+MGdtR/l9ZkZaG1CvUVX1Sl3drmzp
 bwshFuQHVoIe9fR6D9pqfuqdwY+J+IRGChCDY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849500; x=1797454300;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=korLc0+8Gn8/wLtB9/FkGsBK3PXiscyMUTVOLcsBi+g=;
 b=0xoki1BvMJ8zuuYFR6BvyEvDtKj4TZLFvEvvapot1VOc4Rbxz76EzVXEo1TDbOZrwX
 2F0DZieXRRGHzznn/2zwBf01fSsOrqK+kW3HwcV3fHuKYIxQrhTVHUBEKoQorgFLWHEz
 98h9xnHBl2qYdKaU9FzZ6VJoULeEzPn28OBxVPuqg6oHZ79cQyPzow/m832oXvK0ddSI
 kQ1dqrJqzjG/CmSDxRaUup+qg3i6dFFpuQuujHtuXCG6tZpQeOaGFKUEQDddJc6JrJ8o
 S3jNAIGO5wDLpT8hU5qfLM+ljYXjBabLfXkDBpiBx0kMmM2EuWk+osqRpA4LERKuDYIO
 TtNg==
X-Gm-Message-State: APuU4Z9uZEHdUfJYJkskMC860zhAiUggT7ANCCziIHpdVTn7DrSK80WL
 0tWDtr5R8aSnS22FcbcI6HJT+HzL27uHOl96S+kjQ6QSeZvIR/cF3dihdPTf0YRKHongUSYKcBa
 Tdtqnb1H60bz8
X-Gm-Gg: AZFdTZc1Frj/2hklL7gu80rGbWYMvbaIjIbfTtx1X2qhF+0vYBjeIQSA4OksFtzw5fh
 OdVN1UgSyWSd7j/aBbCHBARTn/r9ExpeEUBiBW6lVR31V+spWCAxmlGIwv78JGieyVLrMkH3UsB
 wAuucVeaIUebIb3NAuBwthsxFlhXdMwxcFRLwAW7A3zmpPWuiBj6SGkUwERmGsg63OGW8+SLvry
 fdXMnRjjRD6QzjPcEaaBvDLo7d1Zf66GtZ50Cfe1k3pOfjVr2pF9tkLcHze53YY9F25z/O58qob
 5jxe0uk0sZy5trvp7FBXq18rL/7fHxcN97HtZ5i4mzNyP7UnnUaTWlYVGerbf/eCbzCvUR95jb3
 +6Oy5KWVKhAaXGXQeawcX7h/WwZRjepxHQftggOmhtjf1/ydxQeVJZV9UCnRaIQ6D9yMINvVLaq
 MHblaWD79vzmsS3bWYFzSLFBGzCHj+g5UyHOC1sKLPAF7LCTXi2DL7PMXA9Zb2Q2/rhyCkvy7At
 scqffSQE1X1I/RMuSQRKMVKzKuY9OvtK39g0t7GN3t0l2rgDYs8jCT2T7tHmXhZ0tG7PAeiBT3K
 tF4XODw2MVcRe5sYWbMrQc1vJgtwgI21WPLKSJkoqPHXvp9C4Q0/TGW+18w5swexiBiqrahj7tc
 co1c1VT8Hx8DNE4rujY1YCgtWkPow2LDnAc7nl+HAwJGFcT4KLOqHkjuxyAkvPKlzd/pXWq6WZD
 DOA9gi5hTuKmhC0csmFS1lKPBw/StbK6q1xd3F17W+rxy/6ndbi0QDmsYF
X-Received: by 2002:a05:6820:a288:20b0:71b:d0b0:4d54 with SMTP id
 006d021491bc7-71c29a2f2ffmr2372372eaf.69.1796849499932; 
 Wed, 09 Dec 2026 12:51:39 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d9987f6sm3443409a34.25.2026.12.09.12.51.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:51:39 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Max Merchel <Max.Merchel@ew.tq-group.com>,
 Fabio Estevam <festevam@nabladev.com>
Subject: [PATCH] Revert "board: tqma6: add support for variants with
 i.MX6DP/QP CPU"
Date: Wed,  9 Dec 2026 14:51:38 -0600
Message-ID: <20261209205138.2707674-1-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch references, but does not include configs/tqma6qp_mba6_uuu.config
which leads to intermittent CI failures. While the CI failure itself
should be constant, fixing that is outside the scope of this commit.

This reverts commit 654a4823ee798a30f2f252c3f4ee63f301e8acd6.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
This is only an issue in the next branch, so I'm happy instead to get a
patch to add the missing file.

Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Cc: Max Merchel <Max.Merchel@ew.tq-group.com>
Cc: Fabio Estevam <festevam@nabladev.com>
---
 arch/arm/dts/imx6qp-mba6b-u-boot.dtsi |   8 --
 board/tq/tqma6/Kconfig                |   9 +-
 board/tq/tqma6/Makefile               |   1 -
 board/tq/tqma6/spl_tqma6qp_ram.c      | 148 --------------------------
 board/tq/tqma6/tqma6.c                |   6 --
 board/tq/tqma6/tqma6_mba6.c           |   2 +-
 configs/tqma6qp_mba6_defconfig        |   5 -
 configs/tqma6qp_mba6_uuu_defconfig    |   2 -
 8 files changed, 2 insertions(+), 179 deletions(-)
 delete mode 100644 arch/arm/dts/imx6qp-mba6b-u-boot.dtsi
 delete mode 100644 board/tq/tqma6/spl_tqma6qp_ram.c
 delete mode 100644 configs/tqma6qp_mba6_defconfig
 delete mode 100644 configs/tqma6qp_mba6_uuu_defconfig

diff --git a/arch/arm/dts/imx6qp-mba6b-u-boot.dtsi b/arch/arm/dts/imx6qp-mba6b-u-boot.dtsi
deleted file mode 100644
index d484a5dda005..000000000000
--- a/arch/arm/dts/imx6qp-mba6b-u-boot.dtsi
+++ /dev/null
@@ -1,8 +0,0 @@
-// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
-/*
- * Copyright (c) 2023-2026 TQ-Systems GmbH <u-boot@ew.tq-group.com>,
- * D-82229 Seefeld, Germany.
- * Author: Markus Niebel
- */
-
-#include "imx6qdl-mba6-u-boot.dtsi"
diff --git a/board/tq/tqma6/Kconfig b/board/tq/tqma6/Kconfig
index 4a86d54b4f9d..ab327c747302 100644
--- a/board/tq/tqma6/Kconfig
+++ b/board/tq/tqma6/Kconfig
@@ -26,13 +26,6 @@ config TQMA6Q
 	  select TQMa6Q / TQMa6D variant with i.MX6Q resp. i.MX6D
 	  with 1GiB or 2GiB DRAM
 
-config TQMA6QP
-	bool "TQMaQP / TQMaDP"
-	depends on MX6Q
-	help
-	  select TQMa6QP / TQMa6DP with i.MX6QP/DP
-	  with 1GiB DRAM
-
 config TQMA6DL
 	bool "TQMa6DL"
 	depends on MX6DL
@@ -89,7 +82,7 @@ endchoice
 
 config TEXT_BASE
 	default 0x2fc00000 if TQMA6S
-	default 0x4fc00000 if TQMA6Q || TQMA6QP || TQMA6DL
+	default 0x4fc00000 if TQMA6Q || TQMA6DL
 
 config SPL_TEXT_BASE
 	default 0x00908000
diff --git a/board/tq/tqma6/Makefile b/board/tq/tqma6/Makefile
index 73c56b7fb2c7..c29720341ff8 100644
--- a/board/tq/tqma6/Makefile
+++ b/board/tq/tqma6/Makefile
@@ -12,7 +12,6 @@ ifdef CONFIG_SPL_BUILD
 obj-y += spl_tqma6.o
 obj-$(CONFIG_TQMA6DL) += spl_tqma6dl_ram.o
 obj-$(CONFIG_TQMA6Q) += spl_tqma6q_ram.o
-obj-$(CONFIG_TQMA6QP) += spl_tqma6qp_ram.o
 obj-$(CONFIG_TQMA6S) += spl_tqma6s_ram.o
 obj-$(CONFIG_MBA6) += spl_mba6.o
 endif
diff --git a/board/tq/tqma6/spl_tqma6qp_ram.c b/board/tq/tqma6/spl_tqma6qp_ram.c
deleted file mode 100644
index 8dd1bf58ef35..000000000000
--- a/board/tq/tqma6/spl_tqma6qp_ram.c
+++ /dev/null
@@ -1,148 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * Copyright (c) 2016-2026 TQ-Systems GmbH <u-boot@ew.tq-group.com>,
- * D-82229 Seefeld, Germany.
- * Author: Markus Niebel, Max Merchel
- */
-
-#include <config.h>
-#include <hang.h>
-#include <asm/arch/mx6-ddr.h>
-#include <asm/arch/mx6q-ddr.h>
-#include <asm/arch/sys_proto.h>
-#include <linux/delay.h>
-
-#include "../common/tq_som.h"
-
-static void tqma6qp_init_ddr_controller(void)
-{
-	debug("SPL: tqma6qp ddr iom ....\n");
-	/* TQMa6QP DDR config Rev. 0300D */
-	/* IOMUX configuration */
-	tq_som_init_write_reg(MX6_IOM_GRP_DDR_TYPE, 0x000C0000);
-	tq_som_init_write_reg(MX6_IOM_GRP_DDRPKE, 0x00000000);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDCLK_0, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDCLK_1, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_CAS, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_RAS, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_GRP_ADDDS, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_RESET, 0x00003030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDCKE0, 0x00003000);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDCKE1, 0x00003000);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDBA2, 0x0000B000);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDODT0, 0x00003030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDODT1, 0x00003030);
-	tq_som_init_write_reg(MX6_IOM_GRP_CTLDS, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_DDRMODE_CTL, 0x00020000);
-
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDQS0, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDQS1, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDQS2, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDQS3, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDQS4, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDQS5, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDQS6, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_SDQS7, 0x00000030);
-
-	tq_som_init_write_reg(MX6_IOM_GRP_DDRMODE, 0x00020000);
-
-	tq_som_init_write_reg(MX6_IOM_GRP_B0DS, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_GRP_B1DS, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_GRP_B2DS, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_GRP_B3DS, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_GRP_B4DS, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_GRP_B5DS, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_GRP_B6DS, 0x00000030);
-	tq_som_init_write_reg(MX6_IOM_GRP_B7DS, 0x00000030);
-
-	tq_som_init_write_reg(MX6_IOM_DRAM_DQM0, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_DQM1, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_DQM2, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_DQM3, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_DQM4, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_DQM5, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_DQM6, 0x00008030);
-	tq_som_init_write_reg(MX6_IOM_DRAM_DQM7, 0x00008030);
-
-	debug("SPL: tqma6qp ddr calibration ....\n");
-	/* memory interface calibration values */
-	tq_som_init_write_reg(MX6_MMDC_P0_MPZQHWCTRL, 0xA1390003);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPZQHWCTRL, 0xA1390003);
-
-	tq_som_init_write_reg(MX6_MMDC_P0_MPWLDECTRL0, 0x00180016);
-	tq_som_init_write_reg(MX6_MMDC_P0_MPWLDECTRL1, 0x001F0018);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPWLDECTRL0, 0x00130023);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPWLDECTRL1, 0x00040018);
-
-	tq_som_init_write_reg(MX6_MMDC_P0_MPDGCTRL0, 0x43500364);
-	tq_som_init_write_reg(MX6_MMDC_P0_MPDGCTRL1, 0x034C0344);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPDGCTRL0, 0x43580364);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPDGCTRL1, 0x033C031C);
-
-	tq_som_init_write_reg(MX6_MMDC_P0_MPRDDLCTL, 0x3C323438);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPRDDLCTL, 0x383A3040);
-	tq_som_init_write_reg(MX6_MMDC_P0_MPWRDLCTL, 0x3A3E4440);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPWRDLCTL, 0x4834483A);
-	tq_som_init_write_reg(MX6_MMDC_P0_MPRDDQBY0DL, 0x33333333);
-	tq_som_init_write_reg(MX6_MMDC_P0_MPRDDQBY1DL, 0x33333333);
-	tq_som_init_write_reg(MX6_MMDC_P0_MPRDDQBY2DL, 0x33333333);
-	tq_som_init_write_reg(MX6_MMDC_P0_MPRDDQBY3DL, 0x33333333);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPRDDQBY0DL, 0x33333333);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPRDDQBY1DL, 0x33333333);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPRDDQBY2DL, 0x33333333);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPRDDQBY3DL, 0x33333333);
-	tq_som_init_write_reg(MX6_MMDC_P0_MPMUR0, 0x00000800);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPMUR0, 0x00000800);
-
-	debug("SPL: tqma6qp ddr config ....\n");
-	/* configure memory interface */
-	tq_som_init_write_reg(MX6_MMDC_P0_MDPDC, 0x00020036);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDOTC, 0x09444040);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDCFG0, 0x545A79B4);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDCFG1, 0xDB538F64);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDCFG2, 0x01FF00DB);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDMISC, 0x00011740);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDSCR, 0x00008000);
-
-	debug("SPL: tqma6qp MX6_MMDC_P0_MDSCR %x ....\n", __raw_readl(MX6_MMDC_P0_MDSCR));
-
-	tq_som_init_write_reg(MX6_MMDC_P0_MDRWD, 0x000026D2);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDOR, 0x005A1023);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDASP, 0x00000027);
-
-	debug("SPL: tqma6qp ddr mdctl - leave reset\n");
-	tq_som_init_write_reg(MX6_MMDC_P0_MDCTL, 0x831A0000);
-
-	tq_som_init_write_reg(MX6_MMDC_P0_MDSCR, 0x00488032);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDSCR, 0x00008033);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDSCR, 0x00048031);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDSCR, 0x19308030);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDSCR, 0x04008040);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDREF, 0x00007800);
-	tq_som_init_write_reg(MX6_MMDC_P0_MPODTCTRL, 0x00022222);
-	tq_som_init_write_reg(MX6_MMDC_P1_MPODTCTRL, 0x00022222);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDPDC, 0x00025536);
-	tq_som_init_write_reg(MX6_MMDC_P0_MAPSR, 0x00001006);
-	tq_som_init_write_reg(MX6_MMDC_P0_MDSCR, 0x00000000);
-
-	/* wait for auto-ZQ calibration to complete */
-	mdelay(1);
-	debug("SPL: tqma6qp ddr init done ...\n");
-}
-
-void tq_som_ram_init(void)
-{
-	if (!is_mx6dqp()) {
-		printf("Not running on TQMa6DP/QP\n");
-		hang();
-	}
-
-	tqma6qp_init_ddr_controller();
-
-	if (tq_som_ram_check_size(SZ_1G)) {
-		debug("SPL: TQMa6DP/QP ddr init done ...\n");
-	} else {
-		pr_err("ERROR: Invalid DDR RAM size\n");
-		hang();
-	}
-}
diff --git a/board/tq/tqma6/tqma6.c b/board/tq/tqma6/tqma6.c
index dc43674e835d..f0f2ddfe48a6 100644
--- a/board/tq/tqma6/tqma6.c
+++ b/board/tq/tqma6/tqma6.c
@@ -97,8 +97,6 @@ const char *tqma6_get_fdt_configuration(void)
 
 	if (is_mx6dq())
 		return !tqma6_has_enet_workaround() ? "imx6q-mba6b" : "imx6q-mba6a";
-	if (is_mx6dqp())
-		return "imx6qp-mba6b";
 	if (is_mx6sdl())
 		return !tqma6_has_enet_workaround() ? "imx6dl-mba6b" : "imx6dl-mba6a";
 
@@ -146,12 +144,8 @@ static const char *tqma6_get_boardname(void)
 		return "TQMa6DL";
 	case MXC_CPU_MX6D:
 		return "TQMa6D";
-	case MXC_CPU_MX6DP:
-		return "TQMa6DP";
 	case MXC_CPU_MX6Q:
 		return "TQMa6Q";
-	case MXC_CPU_MX6QP:
-		return "TQMa6QP";
 	default:
 		return "??";
 	};
diff --git a/board/tq/tqma6/tqma6_mba6.c b/board/tq/tqma6/tqma6_mba6.c
index 136c75b6dc83..e8d166dfef1e 100644
--- a/board/tq/tqma6/tqma6_mba6.c
+++ b/board/tq/tqma6/tqma6_mba6.c
@@ -70,7 +70,7 @@ static void mba6_setup_iomuxc_enet(void)
 			     (void *)TQMA6DL_IOMUX_SW_PAD_CTRL_GRP_RGMII_TERM);
 		__raw_writel(IOMUX_SW_PAD_CTRL_GRP_DDR_TYPE_RGMII_1P5V,
 			     (void *)TQMA6DL_IOMUX_SW_PAD_CTRL_GRP_DDR_TYPE_RGMII);
-	} else if (is_mx6dq() || is_mx6dqp()) {
+	} else if (is_mx6dq()) {
 		__raw_writel(IOMUX_SW_PAD_CTRL_GRP_RGMII_TERM_DISABLE,
 			     (void *)TQMA6Q_IOMUX_SW_PAD_CTRL_GRP_RGMII_TERM);
 		__raw_writel(IOMUX_SW_PAD_CTRL_GRP_DDR_TYPE_RGMII_1P5V,
diff --git a/configs/tqma6qp_mba6_defconfig b/configs/tqma6qp_mba6_defconfig
deleted file mode 100644
index 0e19e0fb33b1..000000000000
--- a/configs/tqma6qp_mba6_defconfig
+++ /dev/null
@@ -1,5 +0,0 @@
-#include <configs/tqma6_mba6_common.config>
-
-CONFIG_MX6Q=y
-CONFIG_TQMA6QP=y
-CONFIG_DEFAULT_DEVICE_TREE="nxp/imx/imx6qp-mba6b"
diff --git a/configs/tqma6qp_mba6_uuu_defconfig b/configs/tqma6qp_mba6_uuu_defconfig
deleted file mode 100644
index e20d231cda2a..000000000000
--- a/configs/tqma6qp_mba6_uuu_defconfig
+++ /dev/null
@@ -1,2 +0,0 @@
-#include <configs/tqma6qp_mba6_defconfig>
-#include <configs/tqma6_mba6_uuu.config>
-- 
2.43.0

