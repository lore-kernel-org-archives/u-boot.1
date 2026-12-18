Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C727606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pVFo1Kti
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B40F8232D;
	Fri, 18 Dec 2026 14:19:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NWgmVOU-deIp; Fri, 18 Dec 2026 14:19:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B89458232E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603570;
	b=ZJ5th6g2bWb9UR0f+Ae8Yy15Hdw074k5GbbAuLkeDcpxT8WE3enO/6Ubd+IP+pDfjsLU
	 XrXZ5EWD89r8PrwKJOfKfLuzZvwDNRfD7SClOCiy9emQSV/0G/9Fbb59zIUNCzjnxBZEx
	 76DHTBmUb2n5p5BXxuJBGQh/jv87Ul8DOuukd6CoesFq1R2QK3WwmFhyANT1zt85T+JNA
	 IXIVVepI93yCt2HTeEmXYNdYVrj5ypvDPK/Wq+TZ9ETyBevA1HAwPo4O4YLsM6VZ/s27d
	 xY/pJRmV4hMgCbvVvpCRLZLxpZTng5Z3g70FtZfnKgrAXDdEu723Lsmb6llB3+AhfOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603570;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eZKIipvgXFzafpe0wD/68E5FPkPXeKPYuFLShYcywoE=;
	b=Bq5FtCgnxfJjtsW9naHSI8mrp41vpiOni9ghspJA+hUYPKjrtLA1d7H2Vw9mwOtrrMRH
	 8I6eNWA38sTmltFwUmzuZaSQ+ogEZ4xmyfcCQO3xCr6G4nNkrRj7vy7rxm3b+mcx5o+Z1
	 uyL80yoib1fQVCBaZbzTb0E+PPpFJ4Or+RlG+5+0Pw1Cqyd0AUMFGhHgmDAhXyPWTc9Cq
	 bNKXTA+ifE2/Ep2X3lDsmWNInwT9ODfQpkb/lPlm6RqOxtAoSGrNXriijBf0MB5tCHEHq
	 23oX2yrXxyGEvteUx5Y58tBSIP8JpRkOd8FMYMwRVYFlLRSM+/fV0eK6ayey7JcrAxA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603570;
	bh=eZKIipvgXFzafpe0wD/68E5FPkPXeKPYuFLShYcywoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pVFo1KtiBCRjEVDk0kQzBTE+8oNF7DGV2mbtk6krVyfKvNsSSx6OIyak75dFXe/JU
	 FgqmU649BO3PKh8Kwk7noTIOEvy6uuQBLpFxYD0X+vWiLUCqph+iCs8/RXoYQSq0pN
	 X/griLP9pVvw9CWCu/HXYDD9y3fqh1c1lpjHN/4W7OLEFNcF7oxUWR1M0Ox6zQrNQQ
	 CSblYoGTvV1e18umt2HbquonCQPrfRQGlIUZgEgKfzEOhma+UGgQSmnqe2umcNQ3ip
	 0wem0GmkYFgpl6m4foAc7kKM2TYVkKFGuiaiWENlu5wcczn4n4oKwxy0HC62oQ6pkW
	 PFs247Oo/4Maw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B89458232E;
	Fri, 18 Dec 2026 14:19:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 93CC11A6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9186040E89
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 06BOrOPACYV4 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CF4C640F8A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CF4C640F8A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:13 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1H-00ASNf-2B;
 Fri, 18 Dec 2026 14:29:11 +0100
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
Subject: [PATCH 08/16] serial: add a driver for the DSP Group DVF99 UART
Date: Fri, 18 Dec 2026 14:28:51 +0100
Message-Id: <20261218132859.1113365-9-john@phrozen.org>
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

Add a driver for the UART of the DSP Group DVF99. The UART has a
128 byte FIFO in each direction and a baud rate divider with a
fraction of four bits.

U-Boot proper uses the driver model variant. The SPL must fit in
16 KiB and has no driver model, so the driver also holds a minimal
serial device for that case, in the way serial_meson does. It takes
the base address and the clock rate from the mach header.

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/serial/Kconfig       |   7 +
 drivers/serial/Makefile      |   1 +
 drivers/serial/serial.c      |   2 +
 drivers/serial/serial_dspg.c | 252 +++++++++++++++++++++++++++++++++++
 4 files changed, 262 insertions(+)
 create mode 100644 drivers/serial/serial_dspg.c

diff --git a/drivers/serial/Kconfig b/drivers/serial/Kconfig
index d4cf6f87c9e..c4f9309d6ee 100644
--- a/drivers/serial/Kconfig
+++ b/drivers/serial/Kconfig
@@ -758,6 +758,13 @@ config CORTINA_UART
 	  Select this to enable UART support for Cortina-Access UART devices
 	  found on CAxxxx SoCs.
 
+config DSPG_SERIAL
+	bool "DSP Group DVF99 UART"
+	depends on DM_SERIAL && CLK
+	help
+	  Select this to enable the driver for the UART of the DSP Group
+	  DVF99 SoCs.
+
 config FSL_LPUART
 	bool "Freescale LPUART support"
 	depends on MACH_IMX || ARCH_LS1021A || ARCH_LS1028A
diff --git a/drivers/serial/Makefile b/drivers/serial/Makefile
index 44fb2170f9a..1fdd3b55c86 100644
--- a/drivers/serial/Makefile
+++ b/drivers/serial/Makefile
@@ -21,6 +21,7 @@ obj-$(CONFIG_BCM6345_SERIAL) += serial_bcm6345.o
 obj-$(CONFIG_COREBOOT_SERIAL) += serial_coreboot.o
 obj-$(CONFIG_CORTINA_UART) += serial_cortina.o
 obj-$(CONFIG_DEBUG_SBI_CONSOLE) += serial_sbi.o
+obj-$(CONFIG_DSPG_SERIAL) += serial_dspg.o
 obj-$(CONFIG_EFI_APP) += serial_efi.o
 obj-$(CONFIG_ESP32_SERIAL) += serial_esp32.o
 obj-$(CONFIG_MCFUART) += serial_mcf.o
diff --git a/drivers/serial/serial.c b/drivers/serial/serial.c
index c0b1eb30561..9be77421c64 100644
--- a/drivers/serial/serial.c
+++ b/drivers/serial/serial.c
@@ -130,6 +130,7 @@ serial_initfunc(smh_serial_initialize);
 serial_initfunc(sh_serial_initialize);
 serial_initfunc(mtk_serial_initialize);
 serial_initfunc(meson_serial_initialize);
+serial_initfunc(dspg_serial_initialize);
 
 /**
  * serial_register() - Register serial driver with serial driver core
@@ -169,6 +170,7 @@ int serial_initialize(void)
 	sh_serial_initialize();
 	mtk_serial_initialize();
 	meson_serial_initialize();
+	dspg_serial_initialize();
 
 	serial_assign(default_serial_console()->name);
 
diff --git a/drivers/serial/serial_dspg.c b/drivers/serial/serial_dspg.c
new file mode 100644
index 00000000000..181319dd755
--- /dev/null
+++ b/drivers/serial/serial_dspg.c
@@ -0,0 +1,252 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <clk.h>
+#include <dm.h>
+#include <errno.h>
+#include <serial.h>
+#include <asm/io.h>
+#include <linux/bitops.h>
+#include <linux/err.h>
+#include <linux/kernel.h>
+#if !CONFIG_IS_ENABLED(DM_SERIAL)
+#include <mach/hardware.h>
+#include <mach/spl.h>
+#endif
+
+#define DSPG_UART_CTL			0x00
+#define DSPG_UART_CFG			0x04
+#define DSPG_UART_INT_DIV		0x08
+#define DSPG_UART_FRAC_DIV		0x0c
+#define DSPG_UART_TX_WM			0x10
+#define DSPG_UART_RX_WM			0x14
+#define DSPG_UART_FIFO_ICR		0x20
+#define DSPG_UART_TX_DATA		0x2c
+#define DSPG_UART_RX_DATA		0x30
+#define DSPG_UART_STAT			0x34
+
+#define DSPG_UART_CTL_EN		BIT(0)
+#define DSPG_UART_CFG_BREAK_EN		BIT(11)
+
+#define DSPG_UART_INT_CLR		(BIT(0) | BIT(8) | BIT(9) | BIT(12))
+
+#define DSPG_UART_RX_DATA_CHAR		GENMASK(7, 0)
+#define DSPG_UART_RX_DATA_ERR		(BIT(9) | BIT(10))
+
+#define DSPG_UART_STAT_TX_EMPTY		BIT(0)
+#define DSPG_UART_STAT_TX_FULL		BIT(1)
+#define DSPG_UART_STAT_RX_EMPTY		BIT(8)
+
+#define DSPG_UART_FIFO_SIZE		128
+#define DSPG_UART_DIV_FRAC_BITS		4
+#define DSPG_UART_DIV_FRAC_MASK		GENMASK(3, 0)
+#define DSPG_UART_DRAIN_LOOPS		1000000
+
+static void dspg_serial_setup(void __iomem *base, u32 quot)
+{
+	writel(0, base + DSPG_UART_CTL);
+	writel(DSPG_UART_CFG_BREAK_EN, base + DSPG_UART_CFG);
+	writel(quot >> DSPG_UART_DIV_FRAC_BITS, base + DSPG_UART_INT_DIV);
+	writel(quot & DSPG_UART_DIV_FRAC_MASK, base + DSPG_UART_FRAC_DIV);
+	writel(DSPG_UART_INT_CLR, base + DSPG_UART_FIFO_ICR);
+	writel(DSPG_UART_FIFO_SIZE / 2, base + DSPG_UART_TX_WM);
+	writel(DSPG_UART_FIFO_SIZE / 2, base + DSPG_UART_RX_WM);
+	writel(DSPG_UART_CTL_EN, base + DSPG_UART_CTL);
+}
+
+#if CONFIG_IS_ENABLED(DM_SERIAL)
+struct dspg_serial_priv {
+	void __iomem *base;
+	struct clk clk;
+};
+
+static int dspg_serial_drain(void __iomem *base)
+{
+	unsigned int loops = DSPG_UART_DRAIN_LOOPS;
+
+	if (!(readl(base + DSPG_UART_CTL) & DSPG_UART_CTL_EN))
+		return 0;
+
+	while (!(readl(base + DSPG_UART_STAT) & DSPG_UART_STAT_TX_EMPTY)) {
+		if (!--loops)
+			return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
+static int dspg_serial_setbrg(struct udevice *dev, int baudrate)
+{
+	struct dspg_serial_priv *priv = dev_get_priv(dev);
+	ulong rate = clk_get_rate(&priv->clk);
+	u32 quot;
+	int ret;
+
+	if (IS_ERR_VALUE(rate) || !rate || baudrate <= 0)
+		return -EINVAL;
+
+	quot = DIV_ROUND_CLOSEST(rate, baudrate);
+	if (!quot)
+		return -EINVAL;
+
+	ret = dspg_serial_drain(priv->base);
+	if (ret)
+		return ret;
+
+	dspg_serial_setup(priv->base, quot);
+
+	return 0;
+}
+
+static int dspg_serial_getc(struct udevice *dev)
+{
+	struct dspg_serial_priv *priv = dev_get_priv(dev);
+	u32 data;
+
+	if (readl(priv->base + DSPG_UART_STAT) & DSPG_UART_STAT_RX_EMPTY)
+		return -EAGAIN;
+
+	data = readl(priv->base + DSPG_UART_RX_DATA);
+	if (data & DSPG_UART_RX_DATA_ERR)
+		return -EAGAIN;
+
+	return data & DSPG_UART_RX_DATA_CHAR;
+}
+
+static int dspg_serial_putc(struct udevice *dev, const char ch)
+{
+	struct dspg_serial_priv *priv = dev_get_priv(dev);
+
+	if (readl(priv->base + DSPG_UART_STAT) & DSPG_UART_STAT_TX_FULL)
+		return -EAGAIN;
+
+	writel(ch, priv->base + DSPG_UART_TX_DATA);
+
+	return 0;
+}
+
+static int dspg_serial_pending(struct udevice *dev, bool input)
+{
+	struct dspg_serial_priv *priv = dev_get_priv(dev);
+	u32 stat = readl(priv->base + DSPG_UART_STAT);
+
+	if (input)
+		return !(stat & DSPG_UART_STAT_RX_EMPTY);
+
+	return !(stat & DSPG_UART_STAT_TX_EMPTY);
+}
+
+static int dspg_serial_probe(struct udevice *dev)
+{
+	struct dspg_serial_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	ret = clk_get_by_index(dev, 0, &priv->clk);
+	if (ret)
+		return ret;
+
+	return clk_enable(&priv->clk);
+}
+
+static const struct dm_serial_ops dspg_serial_ops = {
+	.setbrg = dspg_serial_setbrg,
+	.getc = dspg_serial_getc,
+	.putc = dspg_serial_putc,
+	.pending = dspg_serial_pending,
+};
+
+static const struct udevice_id dspg_serial_ids[] = {
+	{ .compatible = "dspg,dvf99-uart" },
+	{ }
+};
+
+U_BOOT_DRIVER(serial_dspg) = {
+	.name = "serial_dspg",
+	.id = UCLASS_SERIAL,
+	.of_match = dspg_serial_ids,
+	.priv_auto = sizeof(struct dspg_serial_priv),
+	.probe = dspg_serial_probe,
+	.ops = &dspg_serial_ops,
+};
+#else
+static void __iomem *const dspg_serial_base = (void __iomem *)DVF99_UART1_BASE;
+
+static int dspg_serial_start(void)
+{
+	dspg_serial_setup(dspg_serial_base,
+			  DIV_ROUND_CLOSEST(dvf99_spl_ahb_rate(),
+					    CONFIG_BAUDRATE));
+
+	return 0;
+}
+
+static int dspg_serial_stop(void)
+{
+	return 0;
+}
+
+static void dspg_serial_setbrg(void)
+{
+}
+
+static int dspg_serial_tstc(void)
+{
+	u32 stat = readl(dspg_serial_base + DSPG_UART_STAT);
+
+	return !(stat & DSPG_UART_STAT_RX_EMPTY);
+}
+
+static int dspg_serial_getc(void)
+{
+	while (!dspg_serial_tstc())
+		;
+
+	return readl(dspg_serial_base + DSPG_UART_RX_DATA) &
+	       DSPG_UART_RX_DATA_CHAR;
+}
+
+static void dspg_serial_putc(const char ch)
+{
+	if (ch == '\n')
+		dspg_serial_putc('\r');
+
+	while (readl(dspg_serial_base + DSPG_UART_STAT) &
+	       DSPG_UART_STAT_TX_FULL)
+		;
+
+	writel(ch, dspg_serial_base + DSPG_UART_TX_DATA);
+}
+
+static void dspg_serial_puts(const char *s)
+{
+	while (*s)
+		dspg_serial_putc(*s++);
+}
+
+static struct serial_device dspg_serial_device = {
+	.name = "dspg_serial",
+	.start = dspg_serial_start,
+	.stop = dspg_serial_stop,
+	.setbrg = dspg_serial_setbrg,
+	.getc = dspg_serial_getc,
+	.tstc = dspg_serial_tstc,
+	.putc = dspg_serial_putc,
+	.puts = dspg_serial_puts,
+};
+
+void dspg_serial_initialize(void)
+{
+	serial_register(&dspg_serial_device);
+}
+
+__weak struct serial_device *default_serial_console(void)
+{
+	return &dspg_serial_device;
+}
+#endif
-- 
2.34.1

