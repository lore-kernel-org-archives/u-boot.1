Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB67B606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 15:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nVCD8l+f;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=VzhVSzD6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E4AD80D81;
	Mon, 30 Nov 2026 15:07:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8BANLmesKEZQ; Mon, 30 Nov 2026 15:07:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 149BC80E0C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796051253;
	b=UChWcXrygwGd7ibYb2O7mK5lj26nCSQG83T8ZVzfG9FucNxmMHYemZ3kcM0vZbW4BoGn
	 +FnNSXpNKXcDESB0oQ+NHBPAg4bhDbyACFNUsZbvGW7HkD+sNUmwo3cuFtoVDnDGnG4vo
	 ReHxT3FT4LIdX5IiejK5u9IyZ0RJ41aT6Wg2FAAj5RIz48Qv98FtG47T8atQE3fkCsF6J
	 doOmn0LXBaE+RrpBUR1EpzUzYLHUVtMw/Otq/kLeICE27c4aL4p7DHdDGk99zOSDFRETJ
	 IkPCkH1TeIdrJZ4VS7Ac8SmXVJiw4Xh2iQOEClmsbWujmEZTd6th5gvCS9Wg+H6EgiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796051253;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=83b8ZsK6PjU4uU2WvgAbeQTnes8RmIdBlfMi1x7eGxU=;
	b=fYKdV2r+iihHVfmMLpYfIJqLzyh1PIS1JatFAN6loNp+alOes8V4tVIlB4ekP/RUJLG8
	 Sd+ceNFP7r5ZR3mqn4Ooql/q1PiExVYh+Vd3IT3DQ0gv4biJFi4j2+0SypRtDty+o1zib
	 8MvXXfh7LuoOCsECbZ0OqP5Km3d4ZmqRXIDQ5OWn7U/z3YxlvswaHpix/n8X8u6Alt6CE
	 qMUBfPPcjGRtAtMQQE/lbajnWBHDeXzvXcyhyfA9g7nXBf7NmA4+bF3hd8jA5iuHa20fD
	 G0dboq5xOfXe+FpPgdMRVcJaM6xCGmm6h5wCRGVQHdimLNLLZv9rLQDUUzyLHAcsC6Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796051253;
	bh=83b8ZsK6PjU4uU2WvgAbeQTnes8RmIdBlfMi1x7eGxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nVCD8l+fNxNPc44XFdPMskQv9b8ruiqNli1gxSI/U6GUaYzNUie+8wm/8wjpdnVUu
	 J/E3zazgNgZu3rbFaVlJZJZRcywOpDwEnOzUgnYUdmxQs5d0Ounhg1bkJxwi+ddBFh
	 b4sSjq6bpb1kStkCrTmKWxtOog71TF/wwAnLkQc1OhUYCxGMxu59decxppcK68qD8K
	 liIHCV8FQMg9z7GN/qBFCzAv+aAhmQ+XRYbVndaOsYHu0esYB/nWyUAJRxvc9lxCoJ
	 Lo+PKzGvohHdp5k3F7bpp4G8b11IpM7suZzYAZeeOQIzv9iH6Lnwa6lJ3DZVYf3U76
	 QDPzNoYh7t1Lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 149BC80E0C;
	Mon, 30 Nov 2026 15:07:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 990C43C0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:07:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8B6744026F
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:07:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wPlOBdxGowKn for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 15:07:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0B8934026D
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=marex@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=VzhVSzD6
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0B8934026D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:07:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A9FF810D72C; Mon, 30 Nov 2026 16:07:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796051243; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=83b8ZsK6PjU4uU2WvgAbeQTnes8RmIdBlfMi1x7eGxU=;
 b=VzhVSzD6zLMMavY4/zphk8QtuZK4WRBzd5sxa8hrjx2ikiOiIWWOvDofRP3zwCcV0RfE40
 4a/4OLWe+efhDhU/O9RkyT/4CRGzOryHF/Z25Y7FNFOH4aLSsIsWKPrWOVoM0W9y4yG234
 faaD5eJ5tCYN+CBw2e7TO5HRxco3HDUsz7v/T7q21y/MCmLRSsZDWzkT4sxcdMeRrveTkk
 cly6lM0iUN/DTEQYvjZMY+ovuK2UwpdOxRqBwBga2Tt6h65Cefqp62Papp/bJOX5tw+idL
 0y5peE4PdyAeIrWJetjUqBlZd+GGqD2JzKaKK/a3PjYYOhXOwFv2gd6JQWgojA==
From: Marek Vasut <marex@nabladev.com>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marex@nabladev.com>, David Lechner <dlechner@baylibre.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Julien Stephan <jstephan@baylibre.com>,
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>
Subject: [PATCH 2/2] net: add support for KSZ8794/KSZ8795/KSZ8765 switch
Date: Mon, 30 Nov 2026 16:07:05 +0100
Message-ID: <20261130150713.137315-2-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130150713.137315-1-marex@nabladev.com>
References: <20261130150713.137315-1-marex@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Microchip KSZ8794/KSZ8795/KSZ8765 3/4-Port Ethernet Switches support
RGMII/MII/RMII with register access via SPI, I2C, or MDIO.

This driver currently supports I2C and SPI register access.

Tagging is not implemented and instead the active port is tracked to
avoid needing a tag to store port information.

Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: David Lechner <dlechner@baylibre.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>
Cc: Johan Jonker <jbx6244@gmail.com>
Cc: Julien Stephan <jstephan@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Yixun Lan <dlan@kernel.org>
Cc: u-boot@lists.u-boot-project.org
---
 drivers/net/Kconfig   |   7 +
 drivers/net/Makefile  |   1 +
 drivers/net/ksz8795.c | 569 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 577 insertions(+)
 create mode 100644 drivers/net/ksz8795.c

diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
index 72b77064638..23d5b392405 100644
--- a/drivers/net/Kconfig
+++ b/drivers/net/Kconfig
@@ -552,6 +552,13 @@ config KS8851_MLL
 	help
 	  The Microchip KS8851 parallel bus external ethernet interface chip.
 
+config KSZ8795
+	bool "Microchip KSZ8795 controller driver"
+	depends on DM_DSA && (DM_I2C || DM_SPI)
+	help
+	  This driver implements a DSA switch driver for the KSZ8794 family
+	  of Fast Ethernet switches using the I2C or SPI interface.
+
 config KSZ9477
 	bool "Microchip KSZ9477 controller driver"
 	depends on DM_DSA && (DM_I2C || DM_SPI)
diff --git a/drivers/net/Makefile b/drivers/net/Makefile
index b4076206e34..ea0f5f98080 100644
--- a/drivers/net/Makefile
+++ b/drivers/net/Makefile
@@ -61,6 +61,7 @@ obj-$(CONFIG_HIFEMAC_ETH) += hifemac.o
 obj-$(CONFIG_HIFEMAC_MDIO) += hifemac_mdio.o
 obj-$(CONFIG_HIGMACV300_ETH) += higmacv300.o
 obj-$(CONFIG_KS8851_MLL) += ks8851_mll.o
+obj-$(CONFIG_KSZ8795) += ksz8795.o
 obj-$(CONFIG_KSZ9477) += ksz9477.o
 obj-$(CONFIG_LITEETH) += liteeth.o
 obj-$(CONFIG_MACB) += macb.o
diff --git a/drivers/net/ksz8795.c b/drivers/net/ksz8795.c
new file mode 100644
index 00000000000..44f1ca6c3a6
--- /dev/null
+++ b/drivers/net/ksz8795.c
@@ -0,0 +1,569 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Marek Vasut
+ */
+
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <dm/device-internal.h>
+#include <dm/lists.h>
+#include <eth_phy.h>
+#include <linux/delay.h>
+#include <miiphy.h>
+#if CONFIG_IS_ENABLED(DM_I2C)
+# include <i2c.h>
+#endif
+#if CONFIG_IS_ENABLED(DM_SPI)
+# include <spi.h>
+#endif
+#include <net/dsa.h>
+
+#include <asm-generic/gpio.h>
+
+/* Global registers */
+
+/* Chip ID */
+#define REG_CHIP_ID0__1			0x0000
+
+/* Operation control */
+#define REG_SW_OPERATION		0x01
+#define SW_START			BIT(0)
+
+#define REG_PORT_1_CTRL_0		0x10
+#define REG_PORT_2_CTRL_0		0x20
+
+/* Port Specific Registers */
+#define PORT_CTRL_ADDR(port, addr)		\
+	((addr) + REG_PORT_1_CTRL_0 + (port) *	\
+		(REG_PORT_2_CTRL_0 - REG_PORT_1_CTRL_0))
+
+/* Port Control */
+#define REG_PORT_XMII_CTRL_1		0x06
+#define PORT_RGMII_ID_IG_ENABLE		BIT(4)
+#define PORT_RGMII_ID_EG_ENABLE		BIT(3)
+#define PORT_MII_SEL_M			0x3
+#define PORT_MII_1000MBIT_S1		BIT(6)
+#define PORT_MII_SEL_S1			0x0
+#define PORT_RMII_SEL_S1		0x1
+#define PORT_GMII_SEL_S1		0x2
+#define PORT_RGMII_SEL_S1		0x3
+
+/* Port MSTP State Register */
+#define REG_PORT_MSTP_STATE		0x02
+#define PORT_TX_ENABLE			BIT(2)
+#define PORT_RX_ENABLE			BIT(1)
+#define PORT_LEARN_DISABLE		BIT(0)
+
+/* Reset */
+#define REG_POWER_MANAGEMENT_1		0x0E
+#define SW_POWER_MANAGEMENT_MODE_S	3
+#define SW_SOFTWARE_POWER_DOWN		2
+
+/* SPI specific define (opcodes) */
+#define KSZ_SPI_OP_RD			3
+#define KSZ_SPI_OP_WR			2
+
+#define KSZ8795_SPI_ADDR_SHIFT		12
+#define KSZ8795_SPI_ADDR_ALIGN		3
+#define KSZ8795_SPI_TURNAROUND_SHIFT	1
+
+/**
+ * struct ksz_phy_ops - low-level KSZ bus operations
+ */
+struct ksz_phy_ops {
+	/* read() - Read bytes from the device
+	 *
+	 * @udev: bus device
+	 * @reg:  register offset
+	 * @val:  data read
+	 * @len:  Number of bytes to read
+	 *
+	 * @return: 0 on success, negative on failure
+	 */
+	int (*read)(struct udevice *udev, u32 reg, u8 *val, int len);
+
+	/* write() - Write bytes to the device
+	 *
+	 * @udev: bus device
+	 * @reg:  register offset
+	 * @val:  data to write
+	 * @len:  Number of bytes to write
+	 *
+	 * @return: 0 on success, negative on failure
+	 */
+	int (*write)(struct udevice *udev, u32 reg, u8 *val, int len);
+};
+
+struct ksz_dsa_priv {
+	struct udevice *dev;
+	struct ksz_phy_ops *phy_ops;
+
+	u32 features;			/* chip specific features */
+};
+
+#if CONFIG_IS_ENABLED(DM_I2C)
+static inline int ksz_i2c_read(struct udevice *dev, u32 reg, u8 *val, int len)
+{
+	return dm_i2c_read(dev, reg, val, len);
+}
+
+static inline int ksz_i2c_write(struct udevice *dev, u32 reg, u8 *val, int len)
+{
+	return dm_i2c_write(dev, reg, val, len);
+}
+
+static struct ksz_phy_ops phy_i2c_ops = {
+	.read = ksz_i2c_read,
+	.write = ksz_i2c_write,
+};
+#endif
+
+#if CONFIG_IS_ENABLED(DM_SPI)
+/**
+ * ksz_spi_xfer() - only used for 8/16/32 bits bus access
+ *
+ * @dev:	The SPI slave device which will be sending/receiving the data.
+ * @reg:	register address.
+ * @out:	Pointer to a string of bits to send out.  The bits are
+ *		held in a byte array and are sent MSB first.
+ * @in:		Pointer to a string of bits that will be filled in.
+ * @len:	number of bytes to read.
+ *
+ * Return: 0 on success, not 0 on failure
+ */
+static int ksz_spi_xfer(struct udevice *dev, u32 reg, const u8 *out,
+			u8 *in, u16 len)
+{
+	int ret;
+	u32 addr = 0;
+	u8 opcode;
+
+	if (in && out) {
+		printf("%s: can't do full duplex\n", __func__);
+		return -EINVAL;
+	}
+
+	if (len > 4 || len == 0) {
+		printf("%s: only 8/16/32 bits bus access supported\n",
+		       __func__);
+		return -EINVAL;
+	}
+
+	ret = dm_spi_claim_bus(dev);
+	if (ret < 0) {
+		printf("%s: could not claim bus\n", __func__);
+		return ret;
+	}
+
+	opcode = (in ? KSZ_SPI_OP_RD : KSZ_SPI_OP_WR);
+
+	addr |= opcode << (KSZ8795_SPI_ADDR_SHIFT + KSZ8795_SPI_TURNAROUND_SHIFT);
+	addr |= reg << KSZ8795_SPI_TURNAROUND_SHIFT;
+
+	addr = __swab16(addr);
+
+	ret = dm_spi_xfer(dev, 16, &addr, NULL, SPI_XFER_BEGIN);
+	if (ret) {
+		printf("%s ERROR: dm_spi_xfer addr (%u)\n", __func__, ret);
+		goto release_bus;
+	}
+
+	ret = dm_spi_xfer(dev, len * 8, out, in, SPI_XFER_END);
+	if (ret) {
+		printf("%s ERROR: dm_spi_xfer data (%u)\n", __func__, ret);
+		goto release_bus;
+	}
+
+release_bus:
+	/* If an error occurred, release the chip by deasserting the CS */
+	if (ret < 0)
+		dm_spi_xfer(dev, 0, NULL, NULL, SPI_XFER_END);
+
+	dm_spi_release_bus(dev);
+
+	return ret;
+}
+
+static inline int ksz_spi_read(struct udevice *dev, u32 reg, u8 *val, int len)
+{
+	return ksz_spi_xfer(dev, reg, NULL, val, len);
+}
+
+static inline int ksz_spi_write(struct udevice *dev, u32 reg, u8 *val, int len)
+{
+	return ksz_spi_xfer(dev, reg, val, NULL, len);
+}
+
+static struct ksz_phy_ops phy_spi_ops = {
+	.read = ksz_spi_read,
+	.write = ksz_spi_write,
+};
+#endif
+
+static inline int ksz_read8(struct udevice *dev, u32 reg, u8 *val)
+{
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	struct ksz_phy_ops *phy_ops = priv->phy_ops;
+
+	int ret = phy_ops->read(dev, reg, val, 1);
+
+	dev_dbg(dev, "%s 0x%04x<<0x%02x\n", __func__, reg, *val);
+
+	return ret;
+}
+
+static inline int ksz_pread8(struct udevice *dev, int port, int reg, u8 *val)
+{
+	return ksz_read8(dev, PORT_CTRL_ADDR(port, reg), val);
+}
+
+static inline int ksz_write8(struct udevice *dev, u32 reg, u8 val)
+{
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	struct ksz_phy_ops *phy_ops = priv->phy_ops;
+
+	dev_dbg(dev, "%s 0x%04x>>0x%02x\n", __func__, reg, val);
+	return phy_ops->write(dev, reg, &val, 1);
+}
+
+static inline int ksz_pwrite8(struct udevice *dev, int port, int reg, u8 val)
+{
+	return ksz_write8(dev, PORT_CTRL_ADDR(port, reg), val);
+}
+
+static inline int ksz_write16(struct udevice *dev, u32 reg, u16 val)
+{
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	struct ksz_phy_ops *phy_ops = priv->phy_ops;
+	u8 buf[2];
+
+	buf[1] = val & 0xff;
+	buf[0] = val >> 8;
+	dev_dbg(dev, "%s 0x%04x>>0x%04x\n", __func__, reg, val);
+
+	return phy_ops->write(dev, reg, buf, 2);
+}
+
+static inline int ksz_pwrite16(struct udevice *dev, int port, int reg, u16 val)
+{
+	return ksz_write16(dev, PORT_CTRL_ADDR(port, reg), val);
+}
+
+static inline int ksz_read16(struct udevice *dev, u32 reg, u16 *val)
+{
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	struct ksz_phy_ops *phy_ops = priv->phy_ops;
+	u8 buf[2];
+	int ret;
+
+	ret = phy_ops->read(dev, reg, buf, 2);
+	*val = (buf[0] << 8) | buf[1];
+	dev_dbg(dev, "%s 0x%04x<<0x%04x\n", __func__, reg, *val);
+
+	return ret;
+}
+
+static inline int ksz_pread16(struct udevice *dev, int port, int reg, u16 *val)
+{
+	return ksz_read16(dev, PORT_CTRL_ADDR(port, reg), val);
+}
+
+static inline int ksz_read32(struct udevice *dev, u32 reg, u32 *val)
+{
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	struct ksz_phy_ops *phy_ops = priv->phy_ops;
+
+	return phy_ops->read(dev, reg, (u8 *)val, 4);
+}
+
+static inline int ksz_pread32(struct udevice *dev, int port, int reg, u32 *val)
+{
+	return ksz_read32(dev, PORT_CTRL_ADDR(port, reg), val);
+}
+
+static inline int ksz_write32(struct udevice *dev, u32 reg, u32 val)
+{
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	struct ksz_phy_ops *phy_ops = priv->phy_ops;
+	u8 buf[4];
+
+	buf[3] = val & 0xff;
+	buf[2] = (val >> 24) & 0xff;
+	buf[1] = (val >> 16) & 0xff;
+	buf[0] = (val >> 8) & 0xff;
+	dev_dbg(dev, "%s 0x%04x>>0x%04x\n", __func__, reg, val);
+
+	return phy_ops->write(dev, reg, buf, 4);
+}
+
+static inline int ksz_pwrite32(struct udevice *dev, int port, int reg, u32 val)
+{
+	return ksz_write32(dev, PORT_CTRL_ADDR(port, reg), val);
+}
+
+static void ksz8795_set_gbit(struct ksz_dsa_priv *priv, bool gbit, u8 *data)
+{
+	if (gbit)
+		*data |= PORT_MII_1000MBIT_S1;
+	else
+		*data &= ~PORT_MII_1000MBIT_S1;
+}
+
+static void ksz8795_set_xmii(struct ksz_dsa_priv *priv, int mode, u8 *data)
+{
+	u8 xmii;
+
+	switch (mode) {
+	case 0:
+		xmii = PORT_MII_SEL_S1;
+		break;
+	case 1:
+		xmii = PORT_RMII_SEL_S1;
+		break;
+	case 2:
+		xmii = PORT_GMII_SEL_S1;
+		break;
+	default:
+		xmii = PORT_RGMII_SEL_S1;
+		break;
+	}
+
+	*data &= ~PORT_MII_SEL_M;
+	*data |= xmii;
+}
+
+static int ksz_port_setup(struct udevice *dev, int port,
+			  phy_interface_t interface)
+{
+	struct dsa_pdata *pdata = dev_get_uclass_plat(dev);
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	u8 data8;
+
+	dev_dbg(dev, "%s P%d %s\n", __func__, port + 1,
+		(port == pdata->cpu_port) ? "cpu" : "");
+
+	if (port != pdata->cpu_port)
+		return 0;
+
+	/* cpu port: configure MAC interface mode */
+	ksz_pread8(dev, port, REG_PORT_XMII_CTRL_1, &data8);
+	dev_dbg(dev, "%s P%d cpu interface %s\n", __func__, port + 1,
+		phy_string_for_interface(interface));
+	switch (interface) {
+	case PHY_INTERFACE_MODE_MII:
+		ksz8795_set_xmii(priv, 0, &data8);
+		ksz8795_set_gbit(priv, false, &data8);
+		break;
+	case PHY_INTERFACE_MODE_RMII:
+		ksz8795_set_xmii(priv, 1, &data8);
+		ksz8795_set_gbit(priv, false, &data8);
+		break;
+	case PHY_INTERFACE_MODE_GMII:
+		ksz8795_set_xmii(priv, 2, &data8);
+		ksz8795_set_gbit(priv, true, &data8);
+		break;
+	default:
+		ksz8795_set_xmii(priv, 3, &data8);
+		ksz8795_set_gbit(priv, true, &data8);
+		data8 &= ~PORT_RGMII_ID_IG_ENABLE;
+		data8 &= ~PORT_RGMII_ID_EG_ENABLE;
+		if (interface == PHY_INTERFACE_MODE_RGMII_ID ||
+		    interface == PHY_INTERFACE_MODE_RGMII_RXID)
+			data8 |= PORT_RGMII_ID_IG_ENABLE;
+		if (interface == PHY_INTERFACE_MODE_RGMII_ID ||
+		    interface == PHY_INTERFACE_MODE_RGMII_TXID)
+			data8 |= PORT_RGMII_ID_EG_ENABLE;
+		break;
+	}
+	ksz_write8(dev, PORT_CTRL_ADDR(port, REG_PORT_XMII_CTRL_1), data8);
+
+	return 0;
+}
+
+static int ksz_port_probe(struct udevice *dev, int port, struct phy_device *phy)
+{
+	int supported = PHY_GBIT_FEATURES;
+
+	/* configure phy */
+	phy->supported &= supported;
+	phy->advertising &= supported;
+
+	return phy_config(phy);
+}
+
+static int ksz_port_enable(struct udevice *dev, int port, struct phy_device *phy)
+{
+	struct dsa_pdata *pdata = dev_get_uclass_plat(dev);
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	u8 data8;
+	int ret;
+
+	dev_dbg(dev, "%s P%d 0x%x %s\n", __func__, port + 1, phy->phy_id,
+		phy_string_for_interface(phy->interface));
+
+	/* setup this port */
+	ret = ksz_port_setup(dev, port, phy->interface);
+	if (ret) {
+		dev_err(dev, "port setup failed: %d\n", ret);
+		return ret;
+	}
+
+	/* enable port forwarding for this port */
+	ksz_pread8(priv->dev, port, REG_PORT_MSTP_STATE, &data8);
+	data8 &= ~(PORT_TX_ENABLE | PORT_RX_ENABLE | PORT_LEARN_DISABLE);
+	data8 |= (PORT_TX_ENABLE | PORT_RX_ENABLE);
+	ksz_pwrite8(priv->dev, port, REG_PORT_MSTP_STATE, data8);
+
+	/* if cpu master we are done */
+	if (port == pdata->cpu_port)
+		return 0;
+
+	/* start switch */
+	ksz_read8(priv->dev, REG_SW_OPERATION, &data8);
+	data8 |= SW_START;
+	ksz_write8(priv->dev, REG_SW_OPERATION, data8);
+
+	return phy_startup(phy);
+}
+
+static void ksz_port_disable(struct udevice *dev, int port, struct phy_device *phy)
+{
+	struct dsa_pdata *pdata = dev_get_uclass_plat(dev);
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	u8 data8;
+
+	dev_dbg(dev, "%s P%d 0x%x\n", __func__, port + 1, phy->phy_id);
+
+	/* can't disable CPU port without re-configuring/re-starting switch */
+	if (port == pdata->cpu_port)
+		return;
+
+	/* disable port */
+	ksz_pread8(priv->dev, port, REG_PORT_MSTP_STATE, &data8);
+	data8 &= ~(PORT_TX_ENABLE | PORT_RX_ENABLE | PORT_LEARN_DISABLE);
+	data8 |= PORT_LEARN_DISABLE;
+	ksz_pwrite8(priv->dev, port, REG_PORT_MSTP_STATE, data8);
+
+	/*
+	 * we don't call phy_shutdown here to avoid waiting next time we use
+	 * the port, but the downside is that remote side will think we're
+	 * actively processing traffic although we are not.
+	 */
+}
+
+static const struct dsa_ops ksz_dsa_ops = {
+	.port_probe = ksz_port_probe,
+	.port_enable = ksz_port_enable,
+	.port_disable = ksz_port_disable,
+};
+
+static void ksz_ops_register(struct udevice *dev, struct ksz_phy_ops *ops)
+{
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+
+	priv->phy_ops = ops;
+}
+
+static bool dsa_ksz_check_ops(struct ksz_phy_ops *phy_ops)
+{
+	if (!phy_ops || !phy_ops->read || !phy_ops->write)
+		return false;
+
+	return true;
+}
+
+static int ksz_probe(struct udevice *dev)
+{
+	struct dsa_pdata *pdata = dev_get_uclass_plat(dev);
+	struct ksz_dsa_priv *priv = dev_get_priv(dev);
+	enum uclass_id parent_id = UCLASS_INVALID;
+	int i, ret;
+	u8 data8;
+	u16 id;
+
+	parent_id = device_get_uclass_id(dev_get_parent(dev));
+	switch (parent_id) {
+#if CONFIG_IS_ENABLED(DM_I2C)
+	case UCLASS_I2C: {
+		ksz_ops_register(dev, &phy_i2c_ops);
+
+		ret = i2c_set_chip_offset_len(dev, 2);
+		if (ret) {
+			printf("i2c_set_chip_offset_len failed: %d\n", ret);
+			return ret;
+		}
+		break;
+	}
+#endif
+#if CONFIG_IS_ENABLED(DM_SPI)
+	case UCLASS_SPI: {
+		ksz_ops_register(dev, &phy_spi_ops);
+		break;
+	}
+#endif
+	default:
+		dev_err(dev, "invalid parent bus (%s)\n",
+			uclass_get_name(parent_id));
+		return -EINVAL;
+	}
+
+	if (!dsa_ksz_check_ops(priv->phy_ops)) {
+		printf("Driver bug. No bus ops defined\n");
+		return -EINVAL;
+	}
+
+	/* default config */
+	priv->dev = dev;
+
+	/* chip level reset */
+	ksz_write8(priv->dev, REG_POWER_MANAGEMENT_1,
+		   SW_SOFTWARE_POWER_DOWN << SW_POWER_MANAGEMENT_MODE_S);
+	ksz_write8(dev, REG_POWER_MANAGEMENT_1, 0);
+
+	/* wait a bit for the switch to reset */
+	mdelay(1);
+
+	/* read chip id */
+	ret = ksz_read16(dev, REG_CHIP_ID0__1, &id);
+	if (ret)
+		return ret;
+
+	dev_dbg(dev, "%s id=0x%04x\n", __func__, id);
+
+	switch (id & 0xfff0) {
+	case 0x8760:
+		puts("KSZ8794: ");
+		break;
+	case 0x8790:
+		puts("KSZ8795/KSZ8765: ");
+		break;
+	default:
+		dev_err(dev, "invalid chip id: 0x%08x\n", id);
+		return -EINVAL;
+	}
+
+	/* disable ports by default */
+	for (i = 0; i < pdata->num_ports; i++) {
+		ksz_pread8(priv->dev, i, REG_PORT_MSTP_STATE, &data8);
+		data8 &= ~(PORT_TX_ENABLE | PORT_RX_ENABLE | PORT_LEARN_DISABLE);
+		ksz_pwrite8(priv->dev, i, REG_PORT_MSTP_STATE, data8);
+	}
+
+	return 0;
+};
+
+static const struct udevice_id ksz_ids[] = {
+	{ .compatible = "microchip,ksz8765" },
+	{ .compatible = "microchip,ksz8794" },
+	{ .compatible = "microchip,ksz8795" },
+	{ }
+};
+
+U_BOOT_DRIVER(ksz8) = {
+	.name		= "ksz8-switch",
+	.id		= UCLASS_DSA,
+	.of_match	= ksz_ids,
+	.probe		= ksz_probe,
+	.ops		= &ksz_dsa_ops,
+	.priv_auto	= sizeof(struct ksz_dsa_priv),
+};
-- 
2.53.0

