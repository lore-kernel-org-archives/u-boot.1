Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D239D606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mXSV2NSF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A237682499;
	Fri, 18 Dec 2026 14:20:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EF2r3AtsLQk6; Fri, 18 Dec 2026 14:20:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A901A82410
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603598;
	b=mLE9XamUdS5vSLYNa5Eo4f5ilBAUe/e/q65piOw7tdfMlhC9RECx3Ld82CTfnjbSewxH
	 Z/hsxTmwbmeUMePtcGMH+hD6WOF6o+uxo+VYhSqPk67CkO7UrwyvI8+RElCe7qeuS2tHt
	 BZcZPxxPyhF9qI/cufQhGeHiPdd6ejiLEF2hamMKJgtJMtGKebV0JHKWwWM/48OGxaZNh
	 5kHe8fgEYF/OCxTKuD8URRbqk4YciTETR+EVEs9FcxYKKvkm4IW2CEcL5rmV2/4BPNYNm
	 rGZcO+xPU3A+f4gaGXe9sWRcFz5LJ4ySY6gDYr42IM/l3aMK2yy1TC1tRdAaa+j3Rvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603598;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6ZgSVSfkzNu9gfkKf54om9uvJniwf/TTd+UC+aa5iug=;
	b=WWFQFFpZgwWQSfeHvm1ZMb18EqSVxdagRa0hTaR0Lxiib2GGn0YYw4KOP5c1R80854b8
	 GQbHuz45/kurcbRtJBiAauupXA/BWkQaCpbr2MNgKgQVqLuKe3llftvz9KsQwj74HJ56K
	 NvgbWpWdDHRpZE7i9RTs2imROjKeZ9Y8wUglvneCA8cAn9ASQcA5IYA5GFIMKvzTFYhhs
	 SmuKdbt0Nlv5wWTtzbh5RBeWYdqaGHMRH15x6/eTsapgElrI58321PZhvXyq98eq/o9oj
	 R1O9F8t/NkT7E62F83Gj3o44aaKMcUhXWYgNQylvpN90CcQMZXKwINf3Aouuk8jhPBA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603598;
	bh=6ZgSVSfkzNu9gfkKf54om9uvJniwf/TTd+UC+aa5iug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mXSV2NSFto721dHwojeHoN+qqcmiA0ZP9IKZf7D9zYDUV2mjKKGTjzZG5arm0B068
	 GouK6uvX4EjrdPyGF0Rd9zDE8bhrWAIkGOpwksNTcGBng1tmcxQbsTJEM4kQH58UYx
	 OiU1LrCNUSyRYrh+5rfQtHd+gRCc1V/lAmJAEmXTyNQaSUerTyuar6XMChYJH/gCGp
	 DyGNQnKIXuGAYaA8UOeB3bNVw36ZBn6azpxxX2M44rQss7azUyOwGwLKBhMFA6+O2+
	 6nhCugu4nucbPe3L32olPCi3GGgBDc1RvQiblga4sYx3zRVQ64+Tf0vVsJOahcUR2g
	 fET20WJc0lmpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A901A82410;
	Fri, 18 Dec 2026 14:19:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AF3EE25C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9561D40E89
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EHTY1K7AkaSu for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 46F7640E53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 46F7640E53
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:41 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1J-00ASNf-0F;
 Fri, 18 Dec 2026 14:29:13 +0100
From: John Crispin <john@phrozen.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vignesh R <vigneshr@ti.com>
Cc: Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 10/16] spi: add a driver for the DSP Group DVF99 QSPI
 controller
Date: Fri, 18 Dec 2026 14:28:53 +0100
Message-Id: <20261218132859.1113365-11-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218132859.1113365-1-john@phrozen.org>
References: <20261218132859.1113365-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 14:19:24 +0000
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The controller has a command engine for register access to the flash
and a memory window per chip select. A read from the window reads the
flash. A write of 32-bit words to the window programs a page, so the
driver copies the data to an aligned buffer first. Implement it as a
spi-mem driver.

The controller sends one or two data lanes. The command engine has
a type field for the erase and the status commands; every other
opcode goes out with the generic type.

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/spi/Kconfig      |   9 +
 drivers/spi/Makefile     |   1 +
 drivers/spi/dvf99_qspi.c | 487 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 497 insertions(+)
 create mode 100644 drivers/spi/dvf99_qspi.c

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 8d87167199a..7fa752b18b4 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -228,6 +228,15 @@ config DESIGNWARE_SPI
 	  access the SPI NOR flash on platforms embedding this Designware
 	  IP core.
 
+config DVF99_QSPI
+	bool "DSP Group DVF99 QSPI driver"
+	depends on ARCH_DVF99
+	select SPI_MEM
+	help
+	  Enable the driver for the QSPI flash controller of the DSP Group
+	  DVF99 SoCs. The controller reads and programs a serial NOR flash
+	  through a memory window.
+
 config EXYNOS_SPI
 	bool "Samsung Exynos SPI driver"
 	depends on ARCH_EXYNOS
diff --git a/drivers/spi/Makefile b/drivers/spi/Makefile
index 13d9c5dce80..ac0f5852b7e 100644
--- a/drivers/spi/Makefile
+++ b/drivers/spi/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_CORTINA_SFLASH) += ca_sflash.o
 obj-$(CONFIG_CV1800B_SPIF) += cv1800b_spif.o
 obj-$(CONFIG_DAVINCI_SPI) += davinci_spi.o
 obj-$(CONFIG_$(PHASE_)DESIGNWARE_SPI) += designware_spi.o
+obj-$(CONFIG_DVF99_QSPI) += dvf99_qspi.o
 obj-$(CONFIG_EXYNOS_SPI) += exynos_spi.o
 obj-$(CONFIG_FSL_DSPI) += fsl_dspi.o
 obj-$(CONFIG_FSL_ESPI) += fsl_espi.o
diff --git a/drivers/spi/dvf99_qspi.c b/drivers/spi/dvf99_qspi.c
new file mode 100644
index 00000000000..ee084aa0ddf
--- /dev/null
+++ b/drivers/spi/dvf99_qspi.c
@@ -0,0 +1,487 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <clk.h>
+#include <dm.h>
+#include <errno.h>
+#include <reset.h>
+#include <spi.h>
+#include <spi-mem.h>
+#include <asm/io.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+#include <linux/kernel.h>
+#include <linux/mtd/spi-nor.h>
+#include <linux/sizes.h>
+#include <linux/string.h>
+
+#define DVF99_QSPI_CFG			0x000
+#define DVF99_QSPI_STS			0x008
+#define DVF99_QSPI_ISR			0x00c
+#define DVF99_QSPI_ICR			0x014
+#define DVF99_QSPI_FWD			0x020
+#define DVF99_QSPI_FRD			0x040
+#define DVF99_QSPI_CS_BASE(cs)		(0x100 * ((cs) + 1))
+#define DVF99_QSPI_RDTRSTP		0x03c
+#define DVF99_QSPI_RDCMD		0x040
+#define DVF99_QSPI_PPTRSTP		0x044
+#define DVF99_QSPI_PPCMD		0x048
+#define DVF99_QSPI_MEMADD		0x054
+#define DVF99_QSPI_TRSTP		0x300
+#define DVF99_QSPI_CMD			0x304
+#define DVF99_QSPI_ADD			0x308
+#define DVF99_QSPI_CSTIMING		0x408
+
+#define DVF99_QSPI_STS_IDLE		BIT(0)
+#define DVF99_QSPI_STS_BUSY		BIT(31)
+
+#define DVF99_QSPI_INT_DONE		BIT(6)
+
+#define DVF99_QSPI_TR_OPCODE		GENMASK(1, 0)
+#define DVF99_QSPI_TR_ADDR		GENMASK(3, 2)
+#define DVF99_QSPI_TR_DUMMY		GENMASK(5, 4)
+#define DVF99_QSPI_TR_DOUT		GENMASK(7, 6)
+#define DVF99_QSPI_TR_DIN		GENMASK(9, 8)
+#define DVF99_QSPI_TR_ADDRMODE		GENMASK(11, 10)
+#define DVF99_QSPI_TR_DUMMY_SIZE	GENMASK(14, 12)
+#define DVF99_QSPI_TR_HAS_OPCODE	BIT(19)
+#define DVF99_QSPI_TR_SIZE		GENMASK(25, 20)
+
+#define DVF99_QSPI_CMD_OPCODE		GENMASK(7, 0)
+#define DVF99_QSPI_CMD_TYPE		GENMASK(11, 8)
+#define DVF99_QSPI_CMD_READ		BIT(13)
+#define DVF99_QSPI_CMD_WRITE		BIT(14)
+#define DVF99_QSPI_CMD_CS		BIT(30)
+#define DVF99_QSPI_CMD_START		BIT(31)
+
+#define DVF99_QSPI_CFG_INIT		0x10009
+#define DVF99_QSPI_CSTIMING_INIT	0x300
+#define DVF99_QSPI_MEMADD_INIT		0xffff0000
+
+#define DVF99_QSPI_FIFO_SIZE		32
+#define DVF99_QSPI_PAGE_SIZE		256
+#define DVF99_QSPI_MAX_WINDOW_READ	SZ_64K
+#define DVF99_QSPI_NUM_CS		2
+#define DVF99_QSPI_TIMEOUT_US		1000000
+#define DVF99_QSPI_IDLE_TIMEOUT_US	100000
+#define DVF99_QSPI_ACK_TIMEOUT_US	1000
+#define DVF99_QSPI_DUMMY_MAX		7
+
+enum {
+	DVF99_QSPI_TYPE_SECTOR_ERASE = 0,
+	DVF99_QSPI_TYPE_CHIP_ERASE = 1,
+	DVF99_QSPI_TYPE_READ_STATUS = 5,
+	DVF99_QSPI_TYPE_WRITE_STATUS = 6,
+	DVF99_QSPI_TYPE_OTHER = 9,
+};
+
+enum {
+	DVF99_QSPI_LANES_SINGLE,
+	DVF99_QSPI_LANES_DUAL,
+};
+
+enum {
+	DVF99_QSPI_ADDR_NONE,
+	DVF99_QSPI_ADDR_3B,
+	DVF99_QSPI_ADDR_4B,
+};
+
+struct dvf99_qspi_priv {
+	void __iomem *regs;
+	void __iomem *window[DVF99_QSPI_NUM_CS];
+	fdt_size_t window_size[DVF99_QSPI_NUM_CS];
+	struct clk clk;
+	struct reset_ctl_bulk resets;
+};
+
+static int dvf99_qspi_wait_idle(struct dvf99_qspi_priv *priv)
+{
+	u32 status;
+
+	return readl_poll_timeout(priv->regs + DVF99_QSPI_STS, status,
+				  (status & DVF99_QSPI_STS_IDLE) &&
+				  !(status & DVF99_QSPI_STS_BUSY),
+				  DVF99_QSPI_IDLE_TIMEOUT_US);
+}
+
+static int dvf99_qspi_done_clear(struct dvf99_qspi_priv *priv)
+{
+	u32 status;
+	int ret;
+
+	writel(DVF99_QSPI_INT_DONE, priv->regs + DVF99_QSPI_ICR);
+	ret = readl_poll_timeout(priv->regs + DVF99_QSPI_ISR, status,
+				 !(status & DVF99_QSPI_INT_DONE),
+				 DVF99_QSPI_ACK_TIMEOUT_US);
+	writel(0, priv->regs + DVF99_QSPI_ICR);
+
+	return ret;
+}
+
+static int dvf99_qspi_wait_done(struct dvf99_qspi_priv *priv)
+{
+	u32 status;
+	int ret;
+
+	ret = readl_poll_timeout(priv->regs + DVF99_QSPI_ISR, status,
+				 status & DVF99_QSPI_INT_DONE,
+				 DVF99_QSPI_TIMEOUT_US);
+	if (ret)
+		return ret;
+
+	return dvf99_qspi_done_clear(priv);
+}
+
+static u32 dvf99_qspi_lanes(u8 buswidth)
+{
+	return buswidth == 2 ? DVF99_QSPI_LANES_DUAL : DVF99_QSPI_LANES_SINGLE;
+}
+
+static u32 dvf99_qspi_addr_mode(u8 nbytes)
+{
+	if (nbytes == 4)
+		return DVF99_QSPI_ADDR_4B;
+	if (nbytes == 3)
+		return DVF99_QSPI_ADDR_3B;
+
+	return DVF99_QSPI_ADDR_NONE;
+}
+
+static u32 dvf99_qspi_cmd_type(u16 opcode)
+{
+	switch (opcode) {
+	case SPINOR_OP_BE_4K:
+		return DVF99_QSPI_TYPE_SECTOR_ERASE;
+	case SPINOR_OP_CHIP_ERASE:
+		return DVF99_QSPI_TYPE_CHIP_ERASE;
+	case SPINOR_OP_RDSR:
+		return DVF99_QSPI_TYPE_READ_STATUS;
+	case SPINOR_OP_WRSR:
+		return DVF99_QSPI_TYPE_WRITE_STATUS;
+	default:
+		return DVF99_QSPI_TYPE_OTHER;
+	}
+}
+
+static bool dvf99_qspi_op_is_window_read(const struct spi_mem_op *op)
+{
+	return op->addr.nbytes && op->data.dir == SPI_MEM_DATA_IN;
+}
+
+static bool dvf99_qspi_op_is_window_write(const struct spi_mem_op *op)
+{
+	return op->addr.nbytes && op->data.dir == SPI_MEM_DATA_OUT;
+}
+
+static bool dvf99_qspi_buswidth_ok(u8 buswidth)
+{
+	return buswidth <= 2;
+}
+
+static bool dvf99_qspi_window_fits(struct spi_slave *slave,
+				   const struct spi_mem_op *op)
+{
+	struct dvf99_qspi_priv *priv = dev_get_priv(dev_get_parent(slave->dev));
+	int cs = spi_chip_select(slave->dev);
+
+	if (cs < 0 || cs >= DVF99_QSPI_NUM_CS)
+		return false;
+
+	return op->addr.val < priv->window_size[cs] &&
+	       op->data.nbytes <= priv->window_size[cs] - op->addr.val;
+}
+
+static bool dvf99_qspi_supports_op(struct spi_slave *slave,
+				   const struct spi_mem_op *op)
+{
+	if (!spi_mem_default_supports_op(slave, op))
+		return false;
+
+	if (!dvf99_qspi_buswidth_ok(op->cmd.buswidth) ||
+	    !dvf99_qspi_buswidth_ok(op->addr.buswidth) ||
+	    !dvf99_qspi_buswidth_ok(op->dummy.buswidth) ||
+	    !dvf99_qspi_buswidth_ok(op->data.buswidth))
+		return false;
+
+	if (op->addr.nbytes && op->addr.nbytes != 3 && op->addr.nbytes != 4)
+		return false;
+
+	if (dvf99_qspi_op_is_window_read(op))
+		return op->dummy.nbytes <= DVF99_QSPI_DUMMY_MAX &&
+		       dvf99_qspi_window_fits(slave, op);
+
+	if (op->dummy.nbytes)
+		return false;
+
+	if (dvf99_qspi_op_is_window_write(op))
+		return dvf99_qspi_window_fits(slave, op);
+
+	return op->data.nbytes <= DVF99_QSPI_FIFO_SIZE;
+}
+
+static int dvf99_qspi_adjust_op_size(struct spi_slave *slave,
+				     struct spi_mem_op *op)
+{
+	unsigned int max = DVF99_QSPI_FIFO_SIZE;
+
+	if (dvf99_qspi_op_is_window_read(op))
+		max = DVF99_QSPI_MAX_WINDOW_READ;
+	else if (dvf99_qspi_op_is_window_write(op))
+		max = DVF99_QSPI_PAGE_SIZE -
+		      (op->addr.val & (DVF99_QSPI_PAGE_SIZE - 1));
+
+	op->data.nbytes = min(op->data.nbytes, max);
+
+	return 0;
+}
+
+static void dvf99_qspi_fifo_write(struct dvf99_qspi_priv *priv, const u8 *out,
+				  unsigned int len)
+{
+	unsigned int i;
+
+	for (i = 0; i < len; i++)
+		writeb(out[i], priv->regs + DVF99_QSPI_FWD +
+		       DVF99_QSPI_FIFO_SIZE - 1 - i);
+}
+
+static void dvf99_qspi_fifo_read(struct dvf99_qspi_priv *priv, u8 *in,
+				 unsigned int len)
+{
+	unsigned int i;
+
+	for (i = 0; i < len; i++)
+		in[i] = readb(priv->regs + DVF99_QSPI_FRD +
+			      DVF99_QSPI_FIFO_SIZE - 1 - i);
+}
+
+static int dvf99_qspi_exec_cmd(struct dvf99_qspi_priv *priv, unsigned int cs,
+			       const struct spi_mem_op *op)
+{
+	bool data_out = op->data.dir == SPI_MEM_DATA_OUT;
+	u32 trstp, cmd;
+	int ret;
+
+	trstp = FIELD_PREP(DVF99_QSPI_TR_OPCODE,
+			   dvf99_qspi_lanes(op->cmd.buswidth)) |
+		FIELD_PREP(DVF99_QSPI_TR_ADDR,
+			   dvf99_qspi_lanes(op->addr.buswidth)) |
+		FIELD_PREP(DVF99_QSPI_TR_DOUT,
+			   dvf99_qspi_lanes(op->data.buswidth)) |
+		FIELD_PREP(DVF99_QSPI_TR_DIN,
+			   dvf99_qspi_lanes(op->data.buswidth)) |
+		FIELD_PREP(DVF99_QSPI_TR_ADDRMODE,
+			   dvf99_qspi_addr_mode(op->addr.nbytes)) |
+		FIELD_PREP(DVF99_QSPI_TR_SIZE, op->data.nbytes) |
+		DVF99_QSPI_TR_HAS_OPCODE;
+
+	cmd = FIELD_PREP(DVF99_QSPI_CMD_OPCODE, op->cmd.opcode) |
+	      FIELD_PREP(DVF99_QSPI_CMD_TYPE,
+			 dvf99_qspi_cmd_type(op->cmd.opcode)) |
+	      (cs ? DVF99_QSPI_CMD_CS : 0) | DVF99_QSPI_CMD_START;
+	if (op->data.nbytes)
+		cmd |= data_out ? DVF99_QSPI_CMD_WRITE : DVF99_QSPI_CMD_READ;
+
+	if (data_out)
+		dvf99_qspi_fifo_write(priv, op->data.buf.out, op->data.nbytes);
+
+	if (op->addr.nbytes)
+		writel(op->addr.val, priv->regs + DVF99_QSPI_ADD);
+
+	writel(trstp, priv->regs + DVF99_QSPI_TRSTP);
+	writel(cmd, priv->regs + DVF99_QSPI_CMD);
+
+	ret = dvf99_qspi_wait_done(priv);
+	if (ret)
+		return ret;
+
+	if (!data_out)
+		dvf99_qspi_fifo_read(priv, op->data.buf.in, op->data.nbytes);
+
+	return 0;
+}
+
+static int dvf99_qspi_exec_window_read(struct dvf99_qspi_priv *priv,
+				       unsigned int cs,
+				       const struct spi_mem_op *op)
+{
+	void __iomem *base = priv->regs + DVF99_QSPI_CS_BASE(cs);
+	u32 trstp;
+
+	trstp = FIELD_PREP(DVF99_QSPI_TR_OPCODE,
+			   dvf99_qspi_lanes(op->cmd.buswidth)) |
+		FIELD_PREP(DVF99_QSPI_TR_ADDR,
+			   dvf99_qspi_lanes(op->addr.buswidth)) |
+		FIELD_PREP(DVF99_QSPI_TR_DUMMY,
+			   dvf99_qspi_lanes(op->dummy.buswidth)) |
+		FIELD_PREP(DVF99_QSPI_TR_DIN,
+			   dvf99_qspi_lanes(op->data.buswidth)) |
+		FIELD_PREP(DVF99_QSPI_TR_ADDRMODE,
+			   dvf99_qspi_addr_mode(op->addr.nbytes)) |
+		FIELD_PREP(DVF99_QSPI_TR_DUMMY_SIZE, op->dummy.nbytes) |
+		DVF99_QSPI_TR_HAS_OPCODE;
+
+	writel(trstp, base + DVF99_QSPI_RDTRSTP);
+	writel(op->cmd.opcode, base + DVF99_QSPI_RDCMD);
+
+	memcpy_fromio(op->data.buf.in, priv->window[cs] + op->addr.val,
+		      op->data.nbytes);
+
+	return 0;
+}
+
+static int dvf99_qspi_exec_window_write(struct dvf99_qspi_priv *priv,
+					unsigned int cs,
+					const struct spi_mem_op *op)
+{
+	void __iomem *base = priv->regs + DVF99_QSPI_CS_BASE(cs);
+	u32 start = round_down(op->addr.val, sizeof(u32));
+	u32 end = round_up(op->addr.val + op->data.nbytes, sizeof(u32));
+	void __iomem *window = priv->window[cs] + start;
+	u32 buf[DVF99_QSPI_PAGE_SIZE / sizeof(u32)];
+	u32 pptrstp;
+	u32 i;
+
+	pptrstp = FIELD_PREP(DVF99_QSPI_TR_OPCODE,
+			     dvf99_qspi_lanes(op->cmd.buswidth)) |
+		  FIELD_PREP(DVF99_QSPI_TR_ADDR,
+			     dvf99_qspi_lanes(op->addr.buswidth)) |
+		  FIELD_PREP(DVF99_QSPI_TR_DOUT,
+			     dvf99_qspi_lanes(op->data.buswidth)) |
+		  FIELD_PREP(DVF99_QSPI_TR_ADDRMODE,
+			     dvf99_qspi_addr_mode(op->addr.nbytes)) |
+		  DVF99_QSPI_TR_HAS_OPCODE;
+
+	writel(pptrstp, base + DVF99_QSPI_PPTRSTP);
+	writel(op->cmd.opcode, base + DVF99_QSPI_PPCMD);
+
+	memset(buf, 0xff, end - start);
+	memcpy((u8 *)buf + op->addr.val - start, op->data.buf.out,
+	       op->data.nbytes);
+
+	for (i = 0; i < end - start; i += sizeof(u32))
+		__raw_writel(buf[i / sizeof(u32)], window + i);
+
+	return 0;
+}
+
+static int dvf99_qspi_exec_op(struct spi_slave *slave,
+			      const struct spi_mem_op *op)
+{
+	struct dvf99_qspi_priv *priv = dev_get_priv(dev_get_parent(slave->dev));
+	int cs = spi_chip_select(slave->dev);
+	int ret;
+
+	if (cs < 0 || cs >= DVF99_QSPI_NUM_CS)
+		return -EINVAL;
+
+	ret = dvf99_qspi_wait_idle(priv);
+	if (ret)
+		return ret;
+
+	if (dvf99_qspi_op_is_window_read(op))
+		return dvf99_qspi_exec_window_read(priv, cs, op);
+
+	if (dvf99_qspi_op_is_window_write(op))
+		return dvf99_qspi_exec_window_write(priv, cs, op);
+
+	return dvf99_qspi_exec_cmd(priv, cs, op);
+}
+
+static int dvf99_qspi_set_speed(struct udevice *bus, uint speed)
+{
+	struct dvf99_qspi_priv *priv = dev_get_priv(bus);
+	ulong rate;
+
+	if (!speed)
+		return 0;
+
+	rate = clk_set_rate(&priv->clk, speed);
+
+	return IS_ERR_VALUE(rate) ? (int)rate : 0;
+}
+
+static int dvf99_qspi_set_mode(struct udevice *bus, uint mode)
+{
+	return 0;
+}
+
+static int dvf99_qspi_probe(struct udevice *bus)
+{
+	struct dvf99_qspi_priv *priv = dev_get_priv(bus);
+	unsigned int cs;
+	int ret;
+
+	priv->regs = dev_read_addr_name_ptr(bus, "qspi");
+	priv->window[0] = dev_read_addr_size_name_ptr(bus, "cs0",
+						      &priv->window_size[0]);
+	priv->window[1] = dev_read_addr_size_name_ptr(bus, "cs1",
+						      &priv->window_size[1]);
+	if (!priv->regs || !priv->window[0] || !priv->window[1])
+		return -EINVAL;
+
+	ret = clk_get_by_index(bus, 0, &priv->clk);
+	if (ret)
+		return ret;
+
+	ret = clk_enable(&priv->clk);
+	if (ret)
+		return ret;
+
+	ret = reset_get_bulk(bus, &priv->resets);
+	if (ret)
+		goto err_clk;
+
+	ret = reset_deassert_bulk(&priv->resets);
+	if (ret)
+		goto err_reset;
+
+	writel(DVF99_QSPI_CSTIMING_INIT, priv->regs + DVF99_QSPI_CSTIMING);
+	writel(DVF99_QSPI_CFG_INIT, priv->regs + DVF99_QSPI_CFG);
+	for (cs = 0; cs < DVF99_QSPI_NUM_CS; cs++)
+		writel(DVF99_QSPI_MEMADD_INIT,
+		       priv->regs + DVF99_QSPI_CS_BASE(cs) + DVF99_QSPI_MEMADD);
+
+	ret = dvf99_qspi_done_clear(priv);
+	if (ret)
+		goto err_reset;
+
+	return 0;
+
+err_reset:
+	reset_release_bulk(&priv->resets);
+err_clk:
+	clk_disable(&priv->clk);
+
+	return ret;
+}
+
+static const struct spi_controller_mem_ops dvf99_qspi_mem_ops = {
+	.adjust_op_size = dvf99_qspi_adjust_op_size,
+	.supports_op = dvf99_qspi_supports_op,
+	.exec_op = dvf99_qspi_exec_op,
+};
+
+static const struct dm_spi_ops dvf99_qspi_ops = {
+	.mem_ops = &dvf99_qspi_mem_ops,
+	.set_speed = dvf99_qspi_set_speed,
+	.set_mode = dvf99_qspi_set_mode,
+};
+
+static const struct udevice_id dvf99_qspi_ids[] = {
+	{ .compatible = "dspg,dvf99-qspi" },
+	{ }
+};
+
+U_BOOT_DRIVER(dvf99_qspi) = {
+	.name = "dvf99_qspi",
+	.id = UCLASS_SPI,
+	.of_match = dvf99_qspi_ids,
+	.ops = &dvf99_qspi_ops,
+	.priv_auto = sizeof(struct dvf99_qspi_priv),
+	.probe = dvf99_qspi_probe,
+};
-- 
2.34.1

