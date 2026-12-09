Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C95606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 05:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fb2FUeuT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjNteKL5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6AF824054D;
	Wed,  9 Dec 2026 05:18:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jmB44UmLwJL0; Wed,  9 Dec 2026 05:18:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D638405A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796793531;
	b=qtQAB6U87dqj2X4j/PW3U1IaLN/bel5/W10eBhi64A1RNS5hGDcbmgizm1xecWCl4xEy
	 AQSqp+YmjutnQJwSK9q+QQ0k9cBICLJ/OBkfJPdLldg7mNbPgc1Aao2QccJ89q1G/xajg
	 PKfxNhTH2iSsWgzDTWd1VWSdZVSqi6uwt5QT/lLSsnffvJpzHzajmtDAjV/3weT0inL/Q
	 atNj9tlYzPOJBNdmlgSLjUrvoNeui92ACBA+Gz1do8eLg96kT0S32nUBVHumE2+WQ8yjw
	 EdlYsndc2uFr3iuFXy+fOlEnI4ItpCev6gnZY0XyWdAZfwFGUUM1VP0KjWhXJU+x2dA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796793531;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jSLbRwIeKeKEHw5n4Qm2AhhLiBo1GG/C7dkFpr635lQ=;
	b=ICgmqmOLIf4JH3lsbBRLISkAPi/4qAtvFlb9RqFeebFWvFKl2bkhWljPtG7GrDWqTEyK
	 cB4cJMGwSvBtpQFUlVBucLyDVK7JW5QsCth9jUyNcvayQRYLwCVx017twZLsPDGH+RBAW
	 +QuM64pBc2NVxJXwGWixHA4MUkqeqeLth+tuptjl5DfiwcRQujCT93Qzug5teuY0/w71n
	 CDUDhOQahc6+6l/cKyhdiC8lRHbX7cpJzZZWxBy5ZtzpqMe0TlmUrHhG/IUlKM5ak8dk5
	 wNwN120gbuKjkguCY/A9tZfb0YDgmHk28BfTbjLQmDwSzLe/w3vDQWIoRg1ykP3N8JA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796793531;
	bh=jSLbRwIeKeKEHw5n4Qm2AhhLiBo1GG/C7dkFpr635lQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fb2FUeuTd0GW+aBXVv3HIfn5/ox49HtPf8gbBq/iOlCvxbo6XUX3iK/m9XP/oqTHN
	 RmHn/m37VOvQWQwnmiyn4VnzJJMtN0G0HIByqdc4edSw0Xgm6wFByVsBoAsoU9uj7k
	 o40VM+dKvlLvwoEFUpaF+6yth1z0yMynP1hpMW2+Rg9XAkY07jCybNhi4I32AJcIIY
	 hCO1lIXo916pAC8MGiYDth7PuXK1vq876ZbIk7s8gRsBDO1pPIvdgqvihfG/KN8uIF
	 xNwxXX6mWVYQbk9nsqv8osskt6sY3B1eU/M5jC1SC0NHC3AdkmOinGhU7+jmXjM03B
	 e32QsLz/yX7Sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D638405A1;
	Wed,  9 Dec 2026 05:18:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EB92595F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:18:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DD43D400E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:18:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pXV-sEwfXa1c for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 05:18:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BC24140076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com;
 envelope-from=jim.t90615@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cjNteKL5
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com
 [IPv6:2607:f8b0:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BC24140076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:18:48 +0000 (UTC)
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso325967b3a.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 21:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796793528; x=1797398328;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jSLbRwIeKeKEHw5n4Qm2AhhLiBo1GG/C7dkFpr635lQ=;
 b=cjNteKL5Ltl489c8bcSCj2N+PujBfmuy0K5PUl0IDJRgZjACDFsRO9qcqjbshZAv57
 sFYIrbH8ZMmor88UynUbrf3T+/zclvqLQycTTMFKrx1QAf1fqOx8aDcLuJj73aAvVcWR
 Einn43l52lkmwH0dzRLDGXHPHsy9OwjzuW07qYHB+81GH3fHRRKaDbyVXNe/Z/g6JpK6
 dBVorQHiBiB5tdYfZ6QFRxrBxs1GItjJEtGVZgHV8kvUOqOhzUmnxxdESuEt6tWmIpo9
 qJhTzE6x+AS/yr+wFYqITtRfZWaYUssmpKBRReDfyWNa76Smw9QUjM1P+Aao+x+LxK6x
 UJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796793528; x=1797398328;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jSLbRwIeKeKEHw5n4Qm2AhhLiBo1GG/C7dkFpr635lQ=;
 b=mK4Qq0ym1lz8jGysalMbszn7h8fOJHPWYt2ejcI/zSqtOzE1f/W7F2AHz/EuLrOuqQ
 xSh8x9kttiY0BRinKqtH3jRCuFVZ4/HBOsn9krzhloYOaawTzaJ23ECRG8itKqgzRTA6
 gxJ0UzXyCaPAlSCRUP3f03nalx4X7P2y9bQ1gp+PSuybhV5hvGds0FrxDR01OdAvncBV
 dXK3S1SrKNb2WFjgUDKDhM1RCeYIo2s4LPburdshuDTs0eRBW9wMw3vTKJYxoC3+c2OP
 7yle6XDfohtkZ9W+japlmRgYccwclC+/0L2CmhBwL58gfw/H1HiL+2hQRLpbuzqJQdT5
 9PZw==
X-Forwarded-Encrypted: i=1;
 AL+hErHwTVa0envBv35ADuJ6FdauyxqYLCyzGxMpIJt5iYO4GsadVJTP2RISKD/QKliXvJQirVXy16M=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGbBuNWPetIR8rd27LlwVgVMozQ3ZlWvAkUPMbtGmpA/fHTmhr/
 UPxubY9jCVrH3uvhV6MAj35pXs/J46PEqvdMhG223gLIqRll0STfsyfanajXtT4E
X-Gm-Gg: AZFdTZe0/Np9G/zSFChzQOUv+zzbbu49TjkZq7wo/Cjy2SABoHDIidBFm1/B9afRTsF
 rIqHtRmF8aZ51UCMw4EJEVLKWG8aptsRu0JK6yAeg5jra9abFOeWb7VVamMhttGkSw1mzsE4QHd
 gPUjyT8Ff5MzBx7CoNnLbl9gzG84vL55thXg8GiIy07bMYkIa1tCAOJCqPsEmV5sTyyffrxZe7v
 /KNVO/t3b61T/3yEaoxei0nOlQNjx2FBLZ/rWENPv83YNt8bsiOs0rMzUT0InWhy+nRuXaHW/ke
 gvlR2Bps3mNbKiPJ/OrZyJuT9pgXhf/BxRvK/1L9CAu5zH4mxi/iDVG6wuJ85TB0fAfDfxG3v+P
 Pqstg9hoiiPrAZlo71MTlKLpnQ6BggffEPsryVdULFj+vTQ0hUxFDpnoo/fw7R4j4Hv0fKRx3OO
 Y2/qR6yvDAQ/CKziYS6F1zfnV1BZExedlseUuLuhP7oMKwgyQYV1ljh16BhQqHvSHKTjidm47EM
 +loxvaLvVcguvdfp6K5msD08Nl/em9DhWORZuxdJJ71D9tFybddwLSJ1Qf4i5fr7gB5BfBrPpPT
 qSA11ymbGRRRFIj081yXyPaJzd+NzVDivqI=
X-Received: by 2002:a17:90a:6d8f:b0:3b4:fa58:73d4 with SMTP id
 98e67ed59e1d1-3b86f3c1860mr1430087a91.50.1796793527547; 
 Tue, 08 Dec 2026 21:18:47 -0800 (PST)
Received: from cs20-buildserver.. ([2402:7500:502:1f:3a41:debd:4113:989])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b88482198esm350965a91.1.2026.12.08.21.18.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 21:18:47 -0800 (PST)
From: Jim Liu <jim.t90615@gmail.com>
X-Google-Original-From: Jim Liu <JJLIU0@nuvoton.com>
To: JJLIU0@nuvoton.com, jim.t90615@gmail.com, trini@konsulko.com,
 neil.armstrong@linaro.org
Cc: u-boot@lists.denx.de,
	u-boot@lists.u-boot-project.org
Subject: [PATCH] pci: npcm: Add PCIe root complex driver for Nuvoton NPCM8xx
Date: Wed,  9 Dec 2026 13:18:37 +0800
Message-Id: <20261209051837.3428755-1-JJLIU0@nuvoton.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a driver for the PCIe root complex of the Nuvoton NPCM8xx BMC SoC.
The controller is a single-lane Gen2 root port. Configuration space is
reached indirectly: the target bus/devfn is written to RCCFGNUM and the
access goes through a 4 KB config window.

The driver:
- releases the RC core from reset through the GCR INTCR3 register
- programs the AXI-to-PCIe windows from "ranges" and the PCIe-to-AXI
  windows from "dma-ranges"
- drives the optional PERST# GPIO ("pci-ep-rst") before link training
- retrains the link to "max-link-speed" after link up, since the RC
  always trains at 2.5 GT/s first

Signed-off-by: Jim Liu <JJLIU0@nuvoton.com>
---
 drivers/pci/Kconfig     |   9 +
 drivers/pci/Makefile    |   1 +
 drivers/pci/pcie-npcm.c | 523 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 533 insertions(+)
 create mode 100644 drivers/pci/pcie-npcm.c

diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
index 86fafc5a3c7..3efbe9f091b 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -505,4 +505,13 @@ config PCIE_DW_SPACEMIT
 	  Say Y here if you want to enable PCIe controller support on
 	  K1 SoC.
 
+config PCIE_NPCM
+	bool "Nuvoton NPCM PCIe host controller support"
+	depends on ARCH_NPCM
+	select REGMAP
+	select SYSCON
+	help
+	  Say Y here if you want to enable PCIe Root Complex support on
+	  Nuvoton NPCM8xx (Arbel) SoCs.
+
 endif
diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
index f839ea1d396..91804ba83f5 100644
--- a/drivers/pci/Makefile
+++ b/drivers/pci/Makefile
@@ -61,3 +61,4 @@ obj-$(CONFIG_PCIE_STARFIVE_JH7110) += pcie_starfive_jh7110.o
 obj-$(CONFIG_PCIE_DW_AMD) += pcie_dw_amd.o
 obj-$(CONFIG_PCIE_DW_IMX) += pcie_dw_imx.o
 obj-$(CONFIG_PCIE_DW_SPACEMIT) += pcie_dw_spacemit.o
+obj-$(CONFIG_PCIE_NPCM) += pcie-npcm.o
diff --git a/drivers/pci/pcie-npcm.c b/drivers/pci/pcie-npcm.c
new file mode 100644
index 00000000000..af3fc0f9969
--- /dev/null
+++ b/drivers/pci/pcie-npcm.c
@@ -0,0 +1,523 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Nuvoton NPCM PCIe host controller driver.
+ */
+
+#include <dm.h>
+#include <pci.h>
+#include <pci_ids.h>
+#include <regmap.h>
+#include <reset.h>
+#include <syscon.h>
+#include <asm/gpio.h>
+#include <asm/io.h>
+#include <dm/device_compat.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+#include <linux/kernel.h>
+#include <linux/log2.h>
+#include <linux/sizes.h>
+
+/* PCIe Root Complex registers */
+#define RCCFGNUM			0x140
+#define  RCCFGNUM_FORCE_BE		BIT(20)
+#define  RCCFGNUM_BYTE_EN		GENMASK(19, 16)
+#define  RCCFGNUM_BUS			GENMASK(15, 8)
+#define  RCCFGNUM_DEVFN			GENMASK(7, 0)
+#define PCIERC_IMASK_LOCAL_ADDR		0x180
+#define PCIERC_ISTATUS_LOCAL_ADDR	0x184
+#define PCIERC_ISTATUS_MSI_ADDR		0x194
+#define PCIERC_AXI_ERROR_REPORT		0x3E0
+#define  PCIERC_CFG_NO_SLVERR		BIT(0)
+
+/* Address translation windows: PCIe-to-AXI 0 and 1, AXI-to-PCIe 1 to 5 */
+#define RCPA(n)				(0x600 + 0x100 * (n))
+#define RCAP(n)				(0x800 + 0x20 * (n))
+#define ATR_SAL				0x00
+#define  ATR_SAL_ADDR			GENMASK(31, 12)
+#define  ATR_SAL_SIZE			GENMASK(6, 1)	/* 2^(ATR_SIZE + 1) bytes */
+#define  ATR_SAL_EN			BIT(0)
+#define ATR_SAH				0x04
+#define ATR_TAL				0x08
+#define ATR_TAH				0x0C
+#define ATR_TP				0x10
+#define  ATR_TP_TRSF_PARAM		GENMASK(27, 16)
+#define  ATR_TP_TRSL_ID			GENMASK(3, 0)
+
+/* ATR_TP_TRSF_PARAM: transaction type */
+#define TRSF_PARAM_MEMORY		0
+#define TRSF_PARAM_CONFIG		1
+#define TRSF_PARAM_IO			2
+#define TRSF_PARAM_MESSAGE		4
+
+/* ATR_TP_TRSL_ID: transaction target, I/O goes through the config interface */
+#define TRSL_ID_PCIE_TX_RX		0
+#define TRSL_ID_PCIE_CONFIG		1
+#define TRSL_ID_AXI_MASTER		4
+
+/* RCAPnSAL and RCPAnSAL reset values: window enabled at address 0 */
+#define RCAP_SAL_RESET			0x17
+#define RCPA_SAL_RESET			0x27
+
+/* NPCM8xx translation window counts */
+#define NPCM_AXI_PCI_WIN_MAX		5
+#define NPCM_PCI_AXI_WIN_MAX		2
+
+/* GCR registers */
+#define INTCR3				0x9C
+#define  INTCR3_RCCORER			BIT(22)
+
+/* Root port PCIe capability structure, bus 0 device 0 function 0 */
+#define RC_PCIE_CAP			0x80
+#define RC_LNKCTL_STA			(RC_PCIE_CAP + PCI_EXP_LNKCTL)
+#define RC_LNKSTA(v)			((v) >> 16)
+#define RC_LNKCTL2			(RC_PCIE_CAP + PCI_EXP_LNKCTL2)
+
+/* PCIe CEM: PERST# hold time and post-deassert delay before the first cfg access */
+#define NPCM_PCIE_PERST_HOLD_MS		100
+#define NPCM_PCIE_PERST_TO_CFG_MS	100
+#define NPCM_PCIE_LINK_WAIT_MS		200
+#define NPCM_PCIE_LINK_RETRIES		4
+#define NPCM_PCIE_RETRAIN_MS		100
+
+struct npcm_pcie {
+	void __iomem *reg_base;
+	void __iomem *config_base;
+	phys_addr_t config_phys;
+	struct regmap *gcr_base;
+	struct reset_ctl reset;
+	struct gpio_desc ep_rst;
+	struct udevice *dev;
+	int max_link_speed;
+};
+
+/*
+ * Point the config window at bus/devfn.  The byte enables are always forced, so
+ * a sub-dword write only touches the bytes it is meant for.
+ */
+static void npcm_pcie_cfg_select(struct npcm_pcie *pcie, int busno, uint devfn,
+				 u32 byte_en)
+{
+	writel(RCCFGNUM_FORCE_BE | FIELD_PREP(RCCFGNUM_BYTE_EN, byte_en) |
+	       FIELD_PREP(RCCFGNUM_BUS, busno) |
+	       FIELD_PREP(RCCFGNUM_DEVFN, devfn),
+	       pcie->reg_base + RCCFGNUM);
+}
+
+static u32 npcm_pcie_rc_lnkctl_sta(struct npcm_pcie *pcie)
+{
+	npcm_pcie_cfg_select(pcie, 0, 0, 0xf);
+
+	return readl(pcie->config_base + RC_LNKCTL_STA);
+}
+
+static bool npcm_pcie_link_up(struct npcm_pcie *pcie)
+{
+	return RC_LNKSTA(npcm_pcie_rc_lnkctl_sta(pcie)) & PCI_EXP_LNKSTA_NLW;
+}
+
+static bool npcm_pcie_addr_valid(struct npcm_pcie *pcie, int busno, uint devfn)
+{
+	/* the root bus only holds the root port itself */
+	if (!busno)
+		return !devfn;
+
+	return npcm_pcie_link_up(pcie);
+}
+
+/* Configuration Space Read */
+static int npcm_config_read(const struct udevice *bus, pci_dev_t bdf,
+			    uint offset, ulong *valuep,
+			    enum pci_size_t size)
+{
+	struct npcm_pcie *pcie = dev_get_priv(bus);
+	int busno = PCI_BUS(bdf) - dev_seq(bus);
+	uint devfn = (PCI_DEV(bdf) << 3) | PCI_FUNC(bdf);
+	u32 val;
+
+	if (!npcm_pcie_addr_valid(pcie, busno, devfn)) {
+		*valuep = pci_get_ff(size);
+		return 0;
+	}
+
+	npcm_pcie_cfg_select(pcie, busno, devfn, 0xf);
+	val = readl(pcie->config_base + (offset & ~3));
+
+	/*
+	 * The root port reports class 0600h (host bridge) although it is a
+	 * PCI-to-PCI bridge to bus 1, and software is expected to fix that up.
+	 */
+	if (!busno && (offset & ~3) == PCI_CLASS_REVISION)
+		val = (PCI_CLASS_BRIDGE_PCI << 16) | (val & 0xff);
+
+	*valuep = pci_conv_32_to_size(val, offset, size);
+
+	return 0;
+}
+
+/* Configuration Space Write */
+static int npcm_config_write(struct udevice *bus, pci_dev_t bdf,
+			     uint offset, ulong value,
+			     enum pci_size_t size)
+{
+	struct npcm_pcie *pcie = dev_get_priv(bus);
+	int busno = PCI_BUS(bdf) - dev_seq(bus);
+	uint devfn = (PCI_DEV(bdf) << 3) | PCI_FUNC(bdf);
+	u32 byte_en;
+
+	if (!npcm_pcie_addr_valid(pcie, busno, devfn))
+		return 0;
+
+	/*
+	 * Write only the bytes asked for: a read-modify-write of the whole
+	 * dword would write back, and so clear, any RW1C status bit it shares
+	 * the dword with, PCI_STATUS next to PCI_COMMAND for one.
+	 */
+	switch (size) {
+	case PCI_SIZE_8:
+		byte_en = 0x1;
+		break;
+	case PCI_SIZE_16:
+		byte_en = 0x3;
+		break;
+	default:
+		byte_en = 0xf;
+		break;
+	}
+
+	npcm_pcie_cfg_select(pcie, busno, devfn, byte_en << (offset & 3));
+	writel(value << (8 * (offset & 3)), pcie->config_base + (offset & ~3));
+
+	return 0;
+}
+
+static const struct dm_pci_ops npcm_pcie_ops = {
+	.read_config  = npcm_config_read,
+	.write_config = npcm_config_write,
+};
+
+/*
+ * Only touch the target link speed when the board asks for one, otherwise leave
+ * the root complex at its power-on default.
+ */
+static void npcm_pcie_set_max_link_speed(struct npcm_pcie *pcie)
+{
+	u32 val;
+
+	if (pcie->max_link_speed <= 0)
+		return;
+
+	npcm_pcie_cfg_select(pcie, 0, 0, 0xf);
+	/*
+	 * The config space reads back 0 for a while after the core reset, and a
+	 * read-modify-write on that would clear the de-emphasis selection the
+	 * hardware defaults to, costing signal margin at 5 GT/s.
+	 */
+	if (readl_poll_timeout(pcie->config_base + RC_LNKCTL2, val,
+			       val & PCI_EXP_LNKCTL2_TLS, 100000))
+		dev_warn(pcie->dev, "LNKCTL2 stuck at %08x\n", val);
+
+	val = (val & ~PCI_EXP_LNKCTL2_TLS) | pcie->max_link_speed;
+	npcm_pcie_cfg_select(pcie, 0, 0, 0x3);
+	writel(val, pcie->config_base + RC_LNKCTL2);
+}
+
+/*
+ * The root complex settles at 2.5 GT/s and only moves to 5 GT/s once the
+ * Retrain bit is set, which the hardware ignores
+ * while the link is still down, so this has to run after link up.
+ */
+static void npcm_pcie_retrain_link(struct npcm_pcie *pcie)
+{
+	u32 lnk;
+
+	lnk = npcm_pcie_rc_lnkctl_sta(pcie);
+	if (pcie->max_link_speed <= 0 ||
+	    (RC_LNKSTA(lnk) & PCI_EXP_LNKSTA_CLS) >= pcie->max_link_speed)
+		return;
+
+	/* LNKCTL only, LNKSTA holds RW1C bits */
+	npcm_pcie_cfg_select(pcie, 0, 0, 0x3);
+	writel(lnk | PCI_EXP_LNKCTL_RL, pcie->config_base + RC_LNKCTL_STA);
+	npcm_pcie_cfg_select(pcie, 0, 0, 0xf);
+
+	if (readl_poll_sleep_timeout(pcie->config_base + RC_LNKCTL_STA, lnk,
+				     !(RC_LNKSTA(lnk) & PCI_EXP_LNKSTA_LT) &&
+				     (RC_LNKSTA(lnk) & PCI_EXP_LNKSTA_CLS) ==
+				     pcie->max_link_speed,
+				     1000, NPCM_PCIE_RETRAIN_MS * 1000))
+		dev_info(pcie->dev, "link stayed at gen%u, target gen%d\n",
+			 RC_LNKSTA(lnk) & PCI_EXP_LNKSTA_CLS,
+			 pcie->max_link_speed);
+}
+
+static void npcm_pcie_write_window(struct npcm_pcie *pcie, u32 win, u32 sal,
+				   u32 sah, u64 trsl_addr, u32 tp)
+{
+	void __iomem *base = pcie->reg_base + win;
+
+	writel(lower_32_bits(trsl_addr), base + ATR_TAL);
+	writel(upper_32_bits(trsl_addr), base + ATR_TAH);
+	writel(tp, base + ATR_TP);
+	writel(sah, base + ATR_SAH);
+	writel(sal, base + ATR_SAL);
+}
+
+/*
+ * The source and translation addresses must both be aligned to the window size,
+ * otherwise the window aliases over its neighbours and mistranslates.
+ */
+static int npcm_pcie_set_window(struct npcm_pcie *pcie, u32 win, u64 src_addr,
+				u64 trsl_addr, u64 size, u32 trsf_param,
+				u32 trsl_id)
+{
+	if (size < SZ_4K || !is_power_of_2(size) ||
+	    !IS_ALIGNED(src_addr, size) || !IS_ALIGNED(trsl_addr, size)) {
+		dev_err(pcie->dev,
+			"window 0x%llx -> 0x%llx size 0x%llx is not naturally aligned\n",
+			src_addr, trsl_addr, size);
+		writel(0, pcie->reg_base + win + ATR_SAL);
+		return -EINVAL;
+	}
+
+	npcm_pcie_write_window(pcie, win,
+			       (lower_32_bits(src_addr) & ATR_SAL_ADDR) |
+			       FIELD_PREP(ATR_SAL_SIZE, ilog2(size) - 1) |
+			       ATR_SAL_EN,
+			       upper_32_bits(src_addr), trsl_addr,
+			       FIELD_PREP(ATR_TP_TRSF_PARAM, trsf_param) |
+			       FIELD_PREP(ATR_TP_TRSL_ID, trsl_id));
+
+	return 0;
+}
+
+/*
+ * Put the translation windows and the local interrupt mask back to their reset
+ * values.  The module reset that would do this cannot be used: asserting it on a
+ * warm boot, while the RC still holds the state left behind by the previous
+ * boot stage, wedges the AXI slave port and the next register access never
+ * completes.
+ */
+static void npcm_reset_pcierc_regs(struct npcm_pcie *pcie)
+{
+	int i;
+
+	writel(0, pcie->reg_base + PCIERC_IMASK_LOCAL_ADDR);
+
+	for (i = 0; i < NPCM_PCI_AXI_WIN_MAX; i++)
+		npcm_pcie_write_window(pcie, RCPA(i), RCPA_SAL_RESET, 0, 0, 0);
+
+	for (i = 1; i < NPCM_AXI_PCI_WIN_MAX; i++)
+		npcm_pcie_write_window(pcie, RCAP(i), RCAP_SAL_RESET, 0, 0, 0);
+
+	/* the last window comes out of reset disabled and aimed at messages */
+	npcm_pcie_write_window(pcie, RCAP(NPCM_AXI_PCI_WIN_MAX), 0, 0, 0,
+			       FIELD_PREP(ATR_TP_TRSF_PARAM, TRSF_PARAM_MESSAGE));
+}
+
+/* Root Complex Initialization */
+static void npcm_initialize_as_root_complex(struct npcm_pcie *pcie)
+{
+	/* the AXI slave port must respond before the window registers are touched */
+	reset_deassert(&pcie->reset);
+
+	/* put RC core to reset (write 0 to enter reset and 1 to release) */
+	regmap_update_bits(pcie->gcr_base, INTCR3, INTCR3_RCCORER, 0);
+
+	npcm_reset_pcierc_regs(pcie);
+
+	/* release RC from reset */
+	regmap_update_bits(pcie->gcr_base, INTCR3, INTCR3_RCCORER,
+			   INTCR3_RCCORER);
+
+	writel(~0, pcie->reg_base + PCIERC_ISTATUS_MSI_ADDR);
+	writel(~0, pcie->reg_base + PCIERC_ISTATUS_LOCAL_ADDR);
+
+	/* Only for NPCM8XX set error report to no slave error */
+	writel(PCIERC_CFG_NO_SLVERR, pcie->reg_base + PCIERC_AXI_ERROR_REPORT);
+}
+
+static void npcm_pcie_rc_init_config_window(struct npcm_pcie *pcie)
+{
+	struct pci_controller *hose = dev_get_uclass_priv(pcie->dev);
+	struct pci_region dma_range;
+	u32 win_num = 2;
+	int i;
+
+	npcm_pcie_set_window(pcie, RCAP(1), pcie->config_phys,
+			     pcie->config_phys, SZ_4K, TRSF_PARAM_CONFIG,
+			     TRSL_ID_PCIE_CONFIG);
+
+	/* AXI-to-PCIe windows, a range is split into naturally aligned ones */
+	for (i = 0; i < hose->region_count; i++) {
+		struct pci_region *reg = &hose->regions[i];
+		u64 cpu_addr = reg->phys_start;
+		u64 pci_addr = reg->bus_start;
+		u64 size = reg->size;
+		u32 trsf_param, trsl_id;
+
+		if (reg->flags & PCI_REGION_SYS_MEMORY)
+			continue;
+
+		if ((reg->flags & PCI_REGION_TYPE) == PCI_REGION_IO) {
+			trsf_param = TRSF_PARAM_IO;
+			trsl_id = TRSL_ID_PCIE_CONFIG;
+		} else {
+			trsf_param = TRSF_PARAM_MEMORY;
+			trsl_id = TRSL_ID_PCIE_TX_RX;
+		}
+
+		while (size) {
+			u64 chunk = 1ULL << __ffs64(cpu_addr | pci_addr | size);
+
+			if (win_num > NPCM_AXI_PCI_WIN_MAX) {
+				dev_err(pcie->dev,
+					"no AXI window left for 0x%llx\n",
+					cpu_addr);
+				break;
+			}
+
+			if (npcm_pcie_set_window(pcie, RCAP(win_num++),
+						 cpu_addr, pci_addr, chunk,
+						 trsf_param, trsl_id))
+				break;
+
+			cpu_addr += chunk;
+			pci_addr += chunk;
+			size -= chunk;
+		}
+	}
+
+	/* the leftover windows come out of reset enabled at address 0 */
+	while (win_num <= NPCM_AXI_PCI_WIN_MAX)
+		writel(0, pcie->reg_base + RCAP(win_num++) + ATR_SAL);
+
+	/* PCIe-to-AXI windows, so an endpoint can reach main memory */
+	for (win_num = 0; win_num < NPCM_PCI_AXI_WIN_MAX; win_num++) {
+		if (pci_get_dma_regions(pcie->dev, &dma_range, win_num))
+			break;
+
+		/* source is the PCIe address, target the BMC one */
+		npcm_pcie_set_window(pcie, RCPA(win_num), dma_range.bus_start,
+				     dma_range.phys_start, dma_range.size,
+				     TRSF_PARAM_MEMORY, TRSL_ID_AXI_MASTER);
+	}
+
+	while (win_num < NPCM_PCI_AXI_WIN_MAX)
+		writel(0, pcie->reg_base + RCPA(win_num++) + ATR_SAL);
+}
+
+static int npcm_pcie_init(struct npcm_pcie *pcie)
+{
+	struct udevice *dev = pcie->dev;
+	int retry;
+	u32 lnk;
+
+	/* the endpoint must be out of reset before the RC starts link training */
+	if (dm_gpio_is_valid(&pcie->ep_rst)) {
+		dm_gpio_set_value(&pcie->ep_rst, 1);
+		mdelay(NPCM_PCIE_PERST_HOLD_MS);
+		dm_gpio_set_value(&pcie->ep_rst, 0);
+		mdelay(NPCM_PCIE_PERST_TO_CFG_MS);
+	}
+
+	/* the LTSSM can stall in polling, only a core restart gets it out */
+	for (retry = 0; retry <= NPCM_PCIE_LINK_RETRIES; retry++) {
+		npcm_initialize_as_root_complex(pcie);
+		npcm_pcie_rc_init_config_window(pcie);
+		npcm_pcie_set_max_link_speed(pcie);
+
+		npcm_pcie_cfg_select(pcie, 0, 0, 0xf);
+		if (!readl_poll_sleep_timeout(pcie->config_base + RC_LNKCTL_STA,
+					      lnk,
+					      RC_LNKSTA(lnk) & PCI_EXP_LNKSTA_NLW,
+					      20 * 1000,
+					      NPCM_PCIE_LINK_WAIT_MS * 1000))
+			break;
+	}
+
+	if (retry > NPCM_PCIE_LINK_RETRIES) {
+		dev_info(dev, "link is down, LNKCTL/LNKSTA %08x\n", lnk);
+		return 0;
+	}
+
+	npcm_pcie_retrain_link(pcie);
+	lnk = RC_LNKSTA(npcm_pcie_rc_lnkctl_sta(pcie));
+	dev_info(dev, "link up: x%u gen%u\n",
+		 FIELD_GET(PCI_EXP_LNKSTA_NLW, lnk),
+		 FIELD_GET(PCI_EXP_LNKSTA_CLS, lnk));
+
+	return 0;
+}
+
+static int npcm_pcie_of_to_plat(struct udevice *dev)
+{
+	struct npcm_pcie *pcie = dev_get_priv(dev);
+	fdt_size_t size;
+	fdt_addr_t addr;
+
+	pcie->dev = dev;
+
+	pcie->reg_base = dev_read_addr_ptr(dev);
+	if (!pcie->reg_base) {
+		dev_err(dev, "Failed to get address\n");
+		return -EINVAL;
+	}
+
+	addr = dev_read_addr_size_index(dev, 1, &size);
+	if (addr == FDT_ADDR_T_NONE) {
+		dev_err(dev, "Failed to get config space address\n");
+		return -EINVAL;
+	}
+	pcie->config_phys = addr;
+	pcie->config_base = map_physmem(addr, size, MAP_NOCACHE);
+
+	pcie->max_link_speed = dev_read_u32_default(dev, "max-link-speed", 0);
+
+	return 0;
+}
+
+static int npcm_pcie_probe(struct udevice *dev)
+{
+	struct npcm_pcie *pcie = dev_get_priv(dev);
+	int ret;
+
+	pcie->gcr_base = syscon_regmap_lookup_by_phandle(dev, "nuvoton,sysgcr");
+	if (IS_ERR(pcie->gcr_base)) {
+		dev_err(dev, "Failed to get nuvoton,sysgcr\n");
+		return PTR_ERR(pcie->gcr_base);
+	}
+
+	ret = reset_get_by_index(dev, 0, &pcie->reset);
+	if (ret) {
+		dev_err(dev, "Failed to get reset control\n");
+		return ret;
+	}
+
+	ret = gpio_request_by_name(dev, "pci-ep-rst", 0, &pcie->ep_rst,
+				   GPIOD_IS_OUT | GPIOD_ACTIVE_LOW);
+	if (ret && ret != -ENOENT) {
+		dev_err(dev, "Failed to get pci-ep-rst gpio: %d\n", ret);
+		return ret;
+	}
+
+	return npcm_pcie_init(pcie);
+}
+
+static const struct udevice_id npcm_pcie_ids[] = {
+	{ .compatible = "nuvoton,npcm845-pcie" },
+	{ }
+};
+
+U_BOOT_DRIVER(pcie_npcm) = {
+	.name		= "pcie_npcm",
+	.id		= UCLASS_PCI,
+	.of_match	= npcm_pcie_ids,
+	.ops		= &npcm_pcie_ops,
+	.of_to_plat	= npcm_pcie_of_to_plat,
+	.probe		= npcm_pcie_probe,
+	.priv_auto	= sizeof(struct npcm_pcie),
+};
-- 
2.34.1

