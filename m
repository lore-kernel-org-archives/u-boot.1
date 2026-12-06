Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BBF606A33B
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oxwFZNnY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lerquCSR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2923D40738;
	Mon,  7 Dec 2026 13:15:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KMBgbIDBQohq; Mon,  7 Dec 2026 13:15:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 85B9C406DD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649315;
	b=f94/wWKYyg7yifK9i2cMgJz0gvOgkoljscz95oZZX9208v9VFI1wyKcY4AOkpYob96iF
	 Ohah5UpGVbZ7pHu6KD69GfZeqN7DU8z3aiFlrBRgIvQqpLrRmlZz0zoONWvkSPiR5EdxD
	 cMS3+EdAyCUTUNq5IgpwjFbB19lznkLFst5sukIBGbzq33JcFCeEEp+r2ge70PqElQkMG
	 MLRGPRzNcQFF3fXMemIBz0mwlkBqAG6TbBAj76wE2krgfenrrafG9T3h+zTNNcHAOQnmc
	 XTQ0ORezFyk9yR2ZlFQIlE+6w7bxzanC/zKEVJFr62rnUw32GGPoZIwUbwsmxsixxMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649315;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=KPsuuEC9O2f/HG4/r5OqMI0mDOPLpKPLvCkIcxNIozg=;
	b=C/ubdhDbHvL8bL55D8ZxFFIIMJHTwKLX1o0dVNESM7KDv2kVzMwD4nvCrKtvcK+AiZXQ
	 96U6O1PBxia1CPgXZ8aKIKybY3s0smZVZQB6W3RTIEDS/Y9IbPKXSdJSjnj4kF+a+iqhM
	 gQzpaIHxy/Qyr9CT8YiXnViIfBpNMUAcdW0XLVT9Pr849ilidiCx6nRIPlRcKa3AV0diW
	 J0J9qYd2qq/8hKoniPpC/Bg9YSBI+Sq/z2Lg8Eybyzj/aJN4JhJikzzs36D5UwcCC3Zys
	 3bKWFPci/N8ase7h5+k32vQBjbbA52fBkUopaQch6H0Lp5THOnxkAIM35Yv3BK58XRw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649315;
	bh=KPsuuEC9O2f/HG4/r5OqMI0mDOPLpKPLvCkIcxNIozg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=oxwFZNnYwY97svGGvUdGnF7ho1baRYM/MagGmd30nT1nSeK9hZKWZ7ckEH2jz4MkE
	 EFGK8twY9vnqCUY9fVCJi56JYMJ+82qnalc3bL6HYQmfuC/f8Mz7y2vTbvcvhQdZFt
	 fmTePEazOZrNnNsBWvodbBbCq+3WwLTjcvggs/ztV7uJx3+aP45M7Tj55wHmb4iAvU
	 IohUx4HN4ajzqMNdJ6GRMyaGa/ywgghRVryHI+XsOIj7tD8xi32fnksWK+QQcSBwxc
	 bQG29WIJRjURQtktroesiKJWtR10A1I49B15vzA70U0Dl0GZlsaSibD0Qxa1B0FwCJ
	 Qtj8AXXORYj2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 85B9C406DD;
	Mon,  7 Dec 2026 13:15:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 874F8472
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 664C940198
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LNDakJe46RSg for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 19:29:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7BD2340116
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=lerquCSR
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7BD2340116
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B3BF044DAD;
 Sun,  6 Dec 2026 19:29:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 18E011F0092B;
 Sun,  6 Dec 2026 19:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796585341;
 bh=KPsuuEC9O2f/HG4/r5OqMI0mDOPLpKPLvCkIcxNIozg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=lerquCSRHXjeLdWedvEheZ1vkELDBK6igQ1mspbY61lpfeeFdtzQCmZSKOav8l5ix
 pnSAyqqurKsfokXxKXyD97bUS159I9bKZNaQZLnlIuYbbnrNIAdwvJjzF+R546bcCa
 +mUCZCszV/HbRy4PelaXvICaySajfRySYvy2bTgait4uEN7Tm4NiLe5AAqXU94jZuM
 hz5wm4FXmWyeVXWZwvu9SHb5FVEB0lIMmrOMjbuNxgMTXkil0XiKLutY5Hq5SNzzT/
 c+tyAN33gXOkEVe6AHfAlk8GW+8H6UPyGJxCw6ORpxglEXZayoGhFG29/50L8ROGLf
 Cg4tY5egD2IMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9D95C50893;
 Sun,  6 Dec 2026 19:28:59 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:18:09 +0100
Subject: [PATCH 3/6] phy: qcom: add SM8750 M31 eUSB2 HS-PHY driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-qcom-sm8750-support-v1-3-097c8842f1c5@gmail.com>
References: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
In-Reply-To: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585337; l=8089;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=JoB0yH08hRypJzDNMGAuN0MqmF9nEGDXML7T0obJNtI=;
 b=LuB8stR7Xkve3Lnsltd6siPBj98NOsQxjYWvn/Kcjter8fv7d0dyy6msgg+EvjhLHIk+/nt+Q
 FU5aFiavSRnD9vc4ii5GlbjLcT3CQmZdEIdSDVZcvHdxFOyUOdTlVib
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Port the Qualcomm M31 eUSB2 High-Speed PHY driver from mainline Linux
drivers/phy/qualcomm/phy-qcom-m31-eusb2.c for DWC3 USB operation on
Snapdragon SM8750.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/phy/qcom/Kconfig              |   7 ++
 drivers/phy/qcom/Makefile             |   1 +
 drivers/phy/qcom/phy-qcom-m31-eusb2.c | 229 ++++++++++++++++++++++++++++++++++
 3 files changed, 237 insertions(+)

diff --git a/drivers/phy/qcom/Kconfig b/drivers/phy/qcom/Kconfig
index 1fdadacc..93cdc358 100644
--- a/drivers/phy/qcom/Kconfig
+++ b/drivers/phy/qcom/Kconfig
@@ -55,6 +55,13 @@ config PHY_QCOM_SNPS_EUSB2
 	  High-Speed PHY driver. This driver supports the Hi-Speed PHY which
 	  is usually paired with Synopsys DWC3 USB IPs on MSM SOCs.
 
+config PHY_QCOM_M31_EUSB2
+	bool "Qualcomm M31 eUSB2 High-Speed PHY"
+	depends on PHY && ARCH_SNAPDRAGON
+	help
+	  Enable this to support the Qualcomm M31 eUSB2 High-Speed PHY driver
+	  found on Snapdragon SM8750 and newer SoCs.
+
 config PHY_QCOM_USB_HS_28NM
 	bool "Qualcomm 28nm High-Speed PHY"
 	depends on PHY && ARCH_SNAPDRAGON
diff --git a/drivers/phy/qcom/Makefile b/drivers/phy/qcom/Makefile
index 714013dc..3c659133 100644
--- a/drivers/phy/qcom/Makefile
+++ b/drivers/phy/qcom/Makefile
@@ -6,5 +6,6 @@ obj-$(CONFIG_PHY_QCOM_QMP_UFS) += phy-qcom-qmp-ufs.o
 obj-$(CONFIG_PHY_QCOM_QUSB2) += phy-qcom-qusb2.o
 obj-$(CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2) += phy-qcom-snps-femto-v2.o
 obj-$(CONFIG_PHY_QCOM_SNPS_EUSB2) += phy-qcom-snps-eusb2.o
+obj-$(CONFIG_PHY_QCOM_M31_EUSB2) += phy-qcom-m31-eusb2.o
 obj-$(CONFIG_PHY_QCOM_USB_HS_28NM) += phy-qcom-usb-hs-28nm.o
 obj-$(CONFIG_PHY_QCOM_USB_SS) += phy-qcom-usb-ss.o
diff --git a/drivers/phy/qcom/phy-qcom-m31-eusb2.c b/drivers/phy/qcom/phy-qcom-m31-eusb2.c
new file mode 100644
index 00000000..30e1a3fe
--- /dev/null
+++ b/drivers/phy/qcom/phy-qcom-m31-eusb2.c
@@ -0,0 +1,229 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm M31 eUSB2 High-Speed PHY driver for U-Boot
+ *
+ * Based on Linux drivers/phy/qualcomm/phy-qcom-m31-eusb2.c
+ * Copyright (c) 2024-2025 Qualcomm Innovation Center, Inc.
+ */
+
+#include <clk.h>
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <generic-phy.h>
+#include <reset.h>
+#include <asm/io.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/delay.h>
+
+#define USB_PHY_UTMI_CTRL0		0x3c
+#define SLEEPM				BIT(0)
+
+#define USB_PHY_UTMI_CTRL5		0x50
+#define POR				BIT(1)
+
+#define USB_PHY_HS_PHY_CTRL_COMMON0	0x54
+#define PHY_ENABLE			BIT(0)
+#define SIDDQ_SEL			BIT(1)
+#define SIDDQ				BIT(2)
+#define FSEL				GENMASK(6, 4)
+#define FSEL_38_4_MHZ_VAL		0x6
+
+#define USB_PHY_HS_PHY_CTRL2		0x64
+#define USB2_SUSPEND_N			BIT(2)
+#define USB2_SUSPEND_N_SEL		BIT(3)
+
+#define USB_PHY_CFG0			0x94
+#define UTMI_PHY_CMN_CTRL_OVERRIDE_EN	BIT(1)
+
+#define USB_PHY_FSEL_SEL		0xb8
+#define FSEL_SEL			BIT(0)
+
+#define USB_PHY_CFG1			0x154
+#define PLL_EN				BIT(0)
+
+#define USB_PHY_XCFGI_7_0		0x15c
+#define PLL_LOCK_TIME			GENMASK(1, 0)
+
+#define USB_PHY_XCFGI_31_24		0x168
+#define HSTX_SLEW			GENMASK(2, 0)
+
+#define USB_PHY_XCFGI_39_32		0x16c
+#define HSTX_PE				GENMASK(3, 2)
+
+#define USB_PHY_XCFGI_71_64		0x17c
+#define HSTX_SWING			GENMASK(3, 0)
+
+struct m31_phy_tbl_entry {
+	u32 off;
+	u32 mask;
+	u32 val;
+};
+
+#define M31_EUSB_PHY_INIT_CFG(o, b, v)	{ .off = (o), .mask = (b), .val = (v) }
+
+static const struct m31_phy_tbl_entry m31_eusb2_setup_tbl[] = {
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_CFG0, UTMI_PHY_CMN_CTRL_OVERRIDE_EN, 1),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_UTMI_CTRL5, POR, 1),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_HS_PHY_CTRL_COMMON0, PHY_ENABLE, 1),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_CFG1, PLL_EN, 0),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_FSEL_SEL, FSEL_SEL, 1),
+};
+
+static const struct m31_phy_tbl_entry m31_eusb2_override_tbl[] = {
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_XCFGI_39_32, HSTX_PE, 0),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_XCFGI_71_64, HSTX_SWING, 7),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_XCFGI_31_24, HSTX_SLEW, 0),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_XCFGI_7_0, PLL_LOCK_TIME, 0),
+};
+
+static const struct m31_phy_tbl_entry m31_eusb2_reset_tbl[] = {
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_HS_PHY_CTRL2, USB2_SUSPEND_N_SEL, 1),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_HS_PHY_CTRL2, USB2_SUSPEND_N, 1),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_UTMI_CTRL0, SLEEPM, 1),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_HS_PHY_CTRL_COMMON0, SIDDQ_SEL, 1),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_HS_PHY_CTRL_COMMON0, SIDDQ, 0),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_UTMI_CTRL5, POR, 0),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_HS_PHY_CTRL2, USB2_SUSPEND_N_SEL, 0),
+	M31_EUSB_PHY_INIT_CFG(USB_PHY_CFG0, UTMI_PHY_CMN_CTRL_OVERRIDE_EN, 0),
+};
+
+struct qcom_m31_eusb2_priv {
+	void __iomem *base;
+	struct clk *ref_clk;
+	struct reset_ctl_bulk resets;
+};
+
+static int m31_eusb2_write_readback(void __iomem *base, u32 offset,
+				    u32 mask, u32 val)
+{
+	u32 tmp;
+
+	tmp = readl(base + offset);
+	tmp &= ~mask;
+	writel(tmp | val, base + offset);
+
+	tmp = readl(base + offset) & mask;
+	if (tmp != val) {
+		pr_err("m31-eusb2: write %#x to %#x failed (read %#x)\n",
+		       val, offset, tmp);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int m31_eusb2_write_seq(void __iomem *base,
+			       const struct m31_phy_tbl_entry *tbl,
+			       size_t num)
+{
+	size_t i;
+	int ret;
+
+	for (i = 0; i < num; i++, tbl++) {
+		ret = m31_eusb2_write_readback(base, tbl->off, tbl->mask,
+					       tbl->val << __ffs(tbl->mask));
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int qcom_m31_eusb2_power_on(struct phy *phy)
+{
+	struct qcom_m31_eusb2_priv *priv = dev_get_priv(phy->dev);
+	int ret;
+
+	ret = clk_prepare_enable(priv->ref_clk);
+	if (ret)
+		return ret;
+
+	ret = reset_assert_bulk(&priv->resets);
+	if (ret)
+		goto err_clk;
+	udelay(5);
+	ret = reset_deassert_bulk(&priv->resets);
+	if (ret)
+		goto err_clk;
+
+	ret = m31_eusb2_write_seq(priv->base, m31_eusb2_setup_tbl,
+				  ARRAY_SIZE(m31_eusb2_setup_tbl));
+	if (ret)
+		goto err_clk;
+
+	ret = m31_eusb2_write_readback(priv->base, USB_PHY_HS_PHY_CTRL_COMMON0,
+				       FSEL, FIELD_PREP(FSEL, FSEL_38_4_MHZ_VAL));
+	if (ret)
+		goto err_clk;
+
+	ret = m31_eusb2_write_seq(priv->base, m31_eusb2_override_tbl,
+				  ARRAY_SIZE(m31_eusb2_override_tbl));
+	if (ret)
+		goto err_clk;
+
+	ret = m31_eusb2_write_seq(priv->base, m31_eusb2_reset_tbl,
+				  ARRAY_SIZE(m31_eusb2_reset_tbl));
+	if (ret)
+		goto err_clk;
+
+	return 0;
+
+err_clk:
+	clk_disable_unprepare(priv->ref_clk);
+	return ret;
+}
+
+static int qcom_m31_eusb2_power_off(struct phy *phy)
+{
+	struct qcom_m31_eusb2_priv *priv = dev_get_priv(phy->dev);
+
+	reset_assert_bulk(&priv->resets);
+	clk_disable_unprepare(priv->ref_clk);
+
+	return 0;
+}
+
+static int qcom_m31_eusb2_probe(struct udevice *dev)
+{
+	struct qcom_m31_eusb2_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	priv->ref_clk = devm_clk_get(dev, "ref");
+	if (IS_ERR(priv->ref_clk)) {
+		ret = PTR_ERR(priv->ref_clk);
+		dev_err(dev, "failed to get ref clk (%d)\n", ret);
+		return ret;
+	}
+
+	ret = reset_get_bulk(dev, &priv->resets);
+	if (ret < 0) {
+		dev_err(dev, "failed to get resets (%d)\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct phy_ops qcom_m31_eusb2_ops = {
+	.power_on = qcom_m31_eusb2_power_on,
+	.power_off = qcom_m31_eusb2_power_off,
+};
+
+static const struct udevice_id qcom_m31_eusb2_ids[] = {
+	{ .compatible = "qcom,sm8750-m31-eusb2-phy" },
+	{ }
+};
+
+U_BOOT_DRIVER(qcom_m31_eusb2_phy) = {
+	.name = "qcom-m31-eusb2-hsphy",
+	.id = UCLASS_PHY,
+	.of_match = qcom_m31_eusb2_ids,
+	.ops = &qcom_m31_eusb2_ops,
+	.probe = qcom_m31_eusb2_probe,
+	.priv_auto = sizeof(struct qcom_m31_eusb2_priv),
+};

-- 
2.56.1


