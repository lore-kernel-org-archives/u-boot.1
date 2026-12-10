Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25966606A331
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=te60W5nW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooexmRLt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 897CD40BDE;
	Thu, 10 Dec 2026 11:14:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vTDGHgcqHtVH; Thu, 10 Dec 2026 11:14:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8458740BC5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901249;
	b=kybq50+vHubpdooRLHe6a9s7GsGBkuKWlrkZB0UQDrBMVG+6bd1zCXubZca9RN7JDHVu
	 /hrMYmW1nnQu6uV/yo0KxSPngP8pyaInAWfdHqTf+npX3GAcb1Sd7IF8ifu65GzfBNQFQ
	 svNOXAZKoEdLfQfIFJ864CE4gk5SSTqRXX1GM7mrQB60+/dOxIdWcADWPGclJgmrNvcl6
	 JcwTMjaJyVFaWoSt22CTAfHvDe4thRUTjxWz6bgWf+IKklAT0/fxH3ESrFcYxQbh3RJtx
	 TwQRUjxoKofJuaVbLcNEuALvqtz49OU9d6YlcgOCPIoW5aDHW0ybPcZ1+Ule/Nnvm8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901249;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=frDoSp/iz5mqNRmM4M3fdSlMwUOy7AuhBy8mFKbQkLM=;
	b=erjHVh42aDvko/Ueh0CmGWIo7VVsl86V0lwpCm3TcvbfNKpaxoHDIRNT7DXfz/4ZtCM0
	 zpRJ8/gA7pGNk4v9MGwiSNxeZKFYkhfJ2tBr0Kl7zJZU1W88AslcKxlS7Rzhl3L7gWZ+X
	 0e4R8YG22nrJ2CozP9xnIgJabw/QbL6E2wRSPccuG7vlBRm3MS2lfKuldYAoWK9ZcXCtC
	 H5OuF7Cmyqot/pyhR7vOF8rPIbVhH2fswAj3HbpOOyR8zaXiBq4NcnV99Cch5dpnQQ/Vd
	 x1qRIxoGbjYX7hjlwOqaK4AYD+xZjp9rXhmYS0QcZcQEyNl4eUBSb7+ziepKjEFDFug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796901249;
	bh=frDoSp/iz5mqNRmM4M3fdSlMwUOy7AuhBy8mFKbQkLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=te60W5nW/MdgFeyZuXQYjXzX303bLK2CEdyYYJVLPb8iI+7CZidE4CorO6qFlwDCr
	 b3P3VSnNwllAJZDjOiQaskENhK4lOd53yrXKtNUufpn1OGHzBxYmt5BGJsyAgnPXYL
	 /CbCCCg77dDWymHHkiQNj7c5j8VslgcpCVH5302+UaVuqhqdbkoJivkPyytheJZDTK
	 O4fgenDwltSJQAYICMYAkhOuV/1Wyk/s1BGi+Zukcy+qvoHY/s1p3ahN+Nr7bYz+Qj
	 ljBsInKJR1TpehGgSKmE9ie44iF+CvDOTo4uDq7oxdsCHjd9SaWwbKbEBxASKGKVP7
	 L04gBFmz/vVIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8458740BC5;
	Thu, 10 Dec 2026 11:14:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BE4FF111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B7E47400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9OKwZ173aTIZ for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:14:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 92B1740071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ooexmRLt
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 92B1740071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:05 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4a358881793so1315426f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901243; x=1797506043;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=frDoSp/iz5mqNRmM4M3fdSlMwUOy7AuhBy8mFKbQkLM=;
 b=ooexmRLtCebmX6tCaZszByqtBQTXRj2YrFjC6Ze2EhuR3oP5I4vv1oLPuFDMTddB8v
 Z+j+yrnL5VLffjnC+N/WuTqoHHEl7cZlZNBrrhEDQ6X1nyOo+qTSz9/DnMU7ZNs8dTGn
 ujIN+GWe0vs0E/RGMQyD+VqFuwZxtsZLzqj6RsiQn393oD045v7896GSg5HXlFmfK0nt
 wlBl4SQiW8I/Q4W8E8F0PNEY+5R8iRFpV6Mar346XXs9yw7BQGojBw+MnsY5h4zud5wu
 oumssuekHNb0I5ClfWN1YwnUsifACRCMCstVvk9JQKs4STGaQ7dPeo5ifLYwU/cs1kjZ
 nn7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901243; x=1797506043;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=frDoSp/iz5mqNRmM4M3fdSlMwUOy7AuhBy8mFKbQkLM=;
 b=rsPqNAKDylsvQu0pwZ5knKD04PsfrFnIL5C6sAsXHFKPscNPuLecDBhk34q2U+aQNZ
 edILG19Bo70uj/hKpskIB0VeYfYi/HqfhEJiGTdUIWvXwyBwQG+z9T+o00fBe5PoafA1
 emnMq11ytA3Hf7X8i1U8P1NJhTG/dKEMkV86xfZlz66gnKhEKIAos4xgVpdgt+Ccuu2M
 vOHmVB1lGlY9DgWt7JL1R5bxo0+QmCm+49Q7NVHJ8BN/OtOEgozAfwbnTZS7F1Gunpt8
 36X6u3O9/ZbxwIH3t3yH1j+maTykWhLVE7VnJKzD8dHC2tXlf8AjfWjzcSrBiNujdmb4
 lINA==
X-Gm-Message-State: AB4q+uGrxUsp6qcpXcPQwEB90Q0r9jXmQb/HDROHKIdVXaOuKtxxCZ0C
 nSm6q/x4ItPYBatT1UFXZNoOWyaaDZEc/YQDvu2Bs7dnvZnPoZABwZyipgLvOEB8c3g=
X-Gm-Gg: AZFdTZcz1u5Xc5It+TJNOLuztwudq3KDWDOQSid+16YCOIl7vyknZPvQzWKOlnYhNAa
 qV0NvFywOgd9xnaqrpmIYMdX/EKawFTP1Ld4FalaskSAPxcSKBJgscqJ7zV2VJg/EN5NOgsquL2
 +1OSN5JJBMIOrlEMzqGckCGtwUiL8S7lwAuNBKr6VsQ7QmosAdw2dASjpgUpLzH10yOSS1CVaAp
 R9FLR4W+2T4kyDiVfBYB735RqZ7DdpHMnud0a1dcKTvJBrMnoC8uL6AK74umPOVvUsi22tM+vCd
 C7TglkkmhQ5r7QbzpzvfEZKuNTxBR5RVJpBW2pj/EDpfDE7Z6yL88he0NAMORYz70iVN8izmlbM
 GfxxktD2CPDr87QfecZp5qTNGfcZ/ve+IUAVAHWr634f05205JQ0cGOR2D2SRwmJod7nAY0ksX5
 sEwAc0SkZF+DSNEzpS5Wov/cjxDSPCYca/jpV4bPs/OixPqqtjkGVfmnDSfq89Prwl2KQ7mHVeO
 CpNMZGEJL7IL4vp69GL09WzFLjPqVkBxbdmuSuMSogzC/HNebdtCErZbgOD2/goLtHXsIbymVq5
 j7wadDRr7Xkm97iVEqOrHzVxlSwamZSHkAtSyefu+i0ZcPHm/ok=
X-Received: by 2002:a5d:5c84:0:b0:48b:1a0:5630 with SMTP id
 ffacd0b85a97d-4e04c9b4cfemr10164549f8f.41.1796901243284; 
 Thu, 10 Dec 2026 03:14:03 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm12676324f8f.52.2026.12.10.03.14.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:14:02 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Simon Glass <sjg@chromium.org>, Fabio Estevam <festevam@gmail.com>,
 Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [RFC PATCH v4 02/11] spl: Add SPI NAND support via MTD in SPL
Date: Thu, 10 Dec 2026 12:13:48 +0100
Message-ID: <456632edc35c4daf162d09fc9e7357de045e2f8b.1796900951.git.angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796900951.git.angelo.compagnucci@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fabio Estevam <festevam@nabladev.com>

Add support for booting U-Boot SPL from SPI NAND devices using the MTD
subsystem:

- Introduce CONFIG_SPL_SPI_NAND_LOAD to enable SPL loading from SPI
  NAND flash.
- Implement spl_spi_nand.c as a dedicated SPL loader that reads the
  FIT image from SPI NAND via MTD.
- Update common/spl/Kconfig and the Makefiles to include the new
  loader in SPL builds.
- Adjust drivers/mtd/Makefile and drivers/mtd/nand/Makefile to build
  the necessary SPI NAND MTD objects only when SPL_SPI_NAND_LOAD is
  enabled, avoiding a size impact on other boards.

This allows boards like the Omega4 RV1103B to boot SPL directly from
SPI NAND, keeping the SPL small and avoiding unnecessary inclusion of
SPI NOR code.

Signed-off-by: Fabio Estevam <festevam@nabladev.com>
Signed-off-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
(no changes since v1)

 common/spl/Kconfig        | 10 ++++-
 common/spl/Makefile       |  1 +
 common/spl/spl_spi_nand.c | 82 +++++++++++++++++++++++++++++++++++++++
 drivers/mtd/Makefile      |  1 +
 drivers/mtd/nand/Makefile | 13 ++++++-
 5 files changed, 105 insertions(+), 2 deletions(-)
 create mode 100644 common/spl/spl_spi_nand.c

diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index 4930ecb0861..1e433f5e9f0 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -1602,13 +1602,21 @@ config SPL_SPI_LOAD
 	  Enable support for loading next stage, U-Boot or otherwise, from
 	  SPI NOR in U-Boot SPL.
 
+config SPL_SPI_NAND_LOAD
+	bool "Support loading from SPI NAND flash"
+	depends on SPL
+	depends on MTD && DM_MTD
+	help
+	  Enable support for loading next stage, U-Boot or otherwise, from
+	  SPI NAND in U-Boot SPL.
+
 endif # SPL_SPI_FLASH_SUPPORT
 
 config SYS_SPI_U_BOOT_OFFS
 	hex "address of u-boot payload in SPI flash"
 	default 0x8000 if ARCH_SUNXI
 	default 0x0
-	depends on SPL_SPI_LOAD || SPL_SPI_SUNXI
+	depends on SPL_SPI_LOAD || SPL_SPI_NAND_LOAD || SPL_SPI_SUNXI
 	help
 	  Address within SPI-Flash from where the u-boot payload is fetched
 	  from.
diff --git a/common/spl/Makefile b/common/spl/Makefile
index 9c94e8f143e..e8365b69825 100644
--- a/common/spl/Makefile
+++ b/common/spl/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_$(PHASE_)NVME) += spl_nvme.o
 obj-$(CONFIG_$(PHASE_)SEMIHOSTING) += spl_semihosting.o
 obj-$(CONFIG_$(PHASE_)DFU) += spl_dfu.o
 obj-$(CONFIG_$(PHASE_)SPI_LOAD) += spl_spi.o
+obj-$(CONFIG_$(PHASE_)SPI_NAND_LOAD) += spl_spi_nand.o
 obj-$(CONFIG_$(PHASE_)RAM_SUPPORT) += spl_ram.o
 obj-$(CONFIG_$(PHASE_)USB_SDP_SUPPORT) += spl_sdp.o
 obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += spl_ufs.o
diff --git a/common/spl/spl_spi_nand.c b/common/spl/spl_spi_nand.c
new file mode 100644
index 00000000000..20b877f75a0
--- /dev/null
+++ b/common/spl/spl_spi_nand.c
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/*
+ * SPL loader for SPI NAND devices using the MTD subsystem.
+ *
+ * Based on spl_spi.c, which is:
+ *
+ * Copyright (C) 2011 OMICRON electronics GmbH
+ *
+ * based on drivers/mtd/nand/raw/nand_spl_load.c
+ *
+ * Copyright (C) 2011
+ * Heiko Schocher, DENX Software Engineering, hs@denx.de.
+ */
+
+#include <config.h>
+#include <image.h>
+#include <log.h>
+#include <errno.h>
+#include <spl.h>
+#include <spl_load.h>
+#include <asm/io.h>
+#include <dm/device_compat.h>
+#include <dm/ofnode.h>
+#include <dm/uclass.h>
+#include <mtd.h>
+
+static struct mtd_info *spl_spi_nand_get_mtd(void)
+{
+	struct udevice *dev;
+	int ret;
+
+	for (ret = uclass_first_device_err(UCLASS_MTD, &dev);
+	     dev;
+	     ret = uclass_next_device_err(&dev)) {
+		if (ret)
+			continue;
+		if (device_is_compatible(dev, "spi-nand"))
+			return dev_get_uclass_priv(dev);
+	}
+
+	return NULL;
+}
+
+static ulong spl_spinand_fit_read(struct spl_load_info *load, ulong offs,
+				  ulong size, void *buf)
+{
+	struct mtd_info *mtd = load->priv;
+	size_t retlen = 0;
+	int ret;
+
+	ret = mtd_read(mtd, offs, size, &retlen, buf);
+	if (ret && ret != -EUCLEAN) {
+		printf("SPI NAND read failed offs=0x%lx size=0x%lx ret=%d\n",
+		       offs, size, ret);
+		return 0;
+	}
+	if (retlen != size)
+		return 0;
+
+	return retlen;
+}
+
+static int spl_spinand_load_image(struct spl_image_info *spl_image,
+				  struct spl_boot_device *bootdev)
+{
+	struct spl_load_info load;
+	struct mtd_info *mtd;
+
+	mtd = spl_spi_nand_get_mtd();
+	if (!mtd) {
+		puts("SPI NAND probe failed.\n");
+		return -ENODEV;
+	}
+
+	spl_load_init(&load, spl_spinand_fit_read, mtd, 1);
+
+	return spl_load(spl_image, bootdev, &load, 0, CONFIG_SYS_SPI_U_BOOT_OFFS);
+}
+
+/* Use priority 1 so that boards can override this */
+SPL_LOAD_IMAGE_METHOD("SPI NAND", 1, BOOT_DEVICE_SPI, spl_spinand_load_image);
diff --git a/drivers/mtd/Makefile b/drivers/mtd/Makefile
index ce05e206073..a12d880a9e9 100644
--- a/drivers/mtd/Makefile
+++ b/drivers/mtd/Makefile
@@ -34,6 +34,7 @@ else
 ifneq ($(mtd-y),)
 obj-$(CONFIG_SPL_MTD) += mtd.o
 endif
+obj-$(CONFIG_SPL_SPI_NAND_LOAD) += nand/
 obj-$(CONFIG_$(PHASE_)NAND_SUPPORT) += nand/
 obj-$(CONFIG_SPL_ONENAND_SUPPORT) += onenand/
 obj-$(CONFIG_$(PHASE_)SPI_FLASH_SUPPORT) += spi/
diff --git a/drivers/mtd/nand/Makefile b/drivers/mtd/nand/Makefile
index c8169cf7390..7cd2a5f1af9 100644
--- a/drivers/mtd/nand/Makefile
+++ b/drivers/mtd/nand/Makefile
@@ -1,10 +1,21 @@
 # SPDX-License-Identifier: GPL-2.0+
 
-ifeq ($(CONFIG_XPL_BUILD)$(CONFIG_TPL_BUILD),)
 nandcore-objs := core.o bbt.o
+
+ifeq ($(CONFIG_XPL_BUILD)$(CONFIG_TPL_BUILD),)
+
+# U-Boot proper
 obj-$(CONFIG_MTD_NAND_CORE) += nandcore.o
 obj-$(CONFIG_MTD_RAW_NAND) += raw/
 obj-$(CONFIG_MTD_SPI_NAND) += spi/
+
 else
+
+# SPL / XPL / TPL
+# SPL has no MTD_NAND_CORE symbol, so we must key off SPI NAND usage
+obj-$(CONFIG_SPL_SPI_NAND_LOAD) += nandcore.o
+obj-$(CONFIG_SPL_SPI_NAND_LOAD) += spi/
+
+# raw NAND still follows the normal SPL rule
 obj-$(CONFIG_$(PHASE_)NAND_SUPPORT) += raw/
 endif
-- 
2.53.0

