Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CC1606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BsusItmT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni0jhe0K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A1BC8229B;
	Thu, 17 Dec 2026 13:34:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H8GnU3W3ukas; Thu, 17 Dec 2026 13:33:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A46898227B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514439;
	b=SZ+K5uIojBVMQsyNpwk62qN1oTdwc1o4juU7pDi1BVFlA55UAThrnalptyc0z1goPcKg
	 i1QR/bKMAJJg2UB9Zkn0tr+i6Otjv8owQ9/qj94Eclx2dTVWyWKk4nzs4yBxovY/guFDR
	 T18JMAarjge2exGAE/iW2NJIMJNTjNRhKmIIVYiCmGx8vStWbyTk4XQqc/6IEaXFIznfk
	 WGjSjworZCcUBbCN90sNwRBOl2U26f7BRBa0kuIBABRCz0JSs3jPNfvm90YuqOaS4oRES
	 HhNUB362bkrNgwf76hh2rd2+MUAzPGfuF4PgVLx9ylw5cW6LfbiO2uBNg/WJU8iPG1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=zgl5YcI9anXJBUZwCFmpv24jsyjDxNsY7ulVs5jSHbA=;
	b=gxkgKBPugihbzXNM3cqWTnjLkb/ffnjvP8ysXXL8+ZAQkYjRK/PAhDLxT9GGqU8f5u0Q
	 xWabTccdQcqmECu10zdFMWRlR5XiKy1WyShdgL8xI0PNf9vggd+klccqFMh+42wjAjDxS
	 xuBusRDIbHLlMzJDSnvc76VDrhoI7NNXlEk5LIDqHqsXKmIDMN4VqpcN59/EvBh0xChff
	 VEKOFM4TKA9tUOxvTSfgo3SuBoDKHdAsDB2op2pP0yhUSy/q5IgnPbVSVC9Z+K7a6ocLR
	 I5oXUVhPoPfrLcv4+SQoTqKRWzXxW+dp/QYw/m/xhz2/UOfdsX1M52SOcNUBwkAd96A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni0jhe0K;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514439;
	bh=zgl5YcI9anXJBUZwCFmpv24jsyjDxNsY7ulVs5jSHbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=BsusItmTK9552boBihhf18LaG34yfG/dnMqLqWWkDaSEqd2xwzDwedDi5GuE++DNa
	 ISLfJPVRQ9SsdLvhbFtoTgamQkGl6Z8JOXNkdqLcM7qFyhfA9AY61v8YbLrx5tHQQ8
	 u3JkXQ0v/bdvqGUOAnkMYyMoqaWkJVfswWPWizfRFkDuhUjAasD2CbVH4QeU9WBSo5
	 kfcnRmf9m0YDiTWIVNdGU/xLx+rZnvuS5ypOOwLK9fZkIl0Gh/049MRo/kd/I0nmLe
	 GGFgR2x8DxXTA55TEoAuKgnnQ4QTgi4bFInUmz1qQ2qKQyx+Bw1+t574UTbRS0OrQ1
	 o82E9zxT4MjXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A46898227B;
	Thu, 17 Dec 2026 13:33:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3FCF81BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1E6FE81FF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zordI8PCkGw9 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:02:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2F6F182048
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ni0jhe0K
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2F6F182048
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5CFC540D68;
 Thu, 17 Dec 2026 13:02:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 28BE81F01567;
 Thu, 17 Dec 2026 13:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797512568;
 bh=zgl5YcI9anXJBUZwCFmpv24jsyjDxNsY7ulVs5jSHbA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ni0jhe0KC9IZVSEe8punO2Rhz59JjCVWgJFh1Gw4LkVMMPrJ6U+QTAPnUhlhQ/hb1
 EWqjOvQZx25iPhNkRk+RNtMFffEEKXbHzn/MKN7NRH/cliKa45JXGiyBxyMZN3zR3U
 +pTtRtwOpHonY+RhHJOIUQLqWrze3q3KHjBOT7QzFYTk1lrKdhR9FEvYZB9viuOYIq
 1V5aVGAnSNSP01kYEUubOwgvzBAhYw7/nNq4cvkC06czKMl8Xc9ky7ZL9GDI3w76KT
 CQ9EjWYoCX+jiUqu2KDgBU/OpTINnklMaKO80h/Rj53M5ytfI57cKSxDg35lYpEP17
 YqvbzYI6D3zOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A707B54C87;
 Thu, 17 Dec 2026 13:02:46 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 14:02:40 +0100
Subject: [PATCH v2 5/8] phy: qcom: add SM8750 M31 eUSB2 HS-PHY driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-qcom-sm8750-support-v2-5-c3270d36bfa4@gmail.com>
References: <20261217-qcom-sm8750-support-v2-0-c3270d36bfa4@gmail.com>
In-Reply-To: <20261217-qcom-sm8750-support-v2-0-c3270d36bfa4@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512562; l=8215;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=B6kz5NgwBhPWtIWlgNp0YhxqI+904c2XigncNZu599s=;
 b=tWT5rEteXvlLeBo7UzsOWhRv+swBhBQj3svv8T0zseir9FoMwfcRZUsVNVGO9cvVzej9MlO1x
 6XEglP+R0hFBeyaKDA/q3HrtZ5dmJjTen1B410c7h4b4h8JEzuq7Yhi
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Port the Qualcomm M31 eUSB2 High-Speed PHY driver from mainline Linux
drivers/phy/qualcomm/phy-qcom-m31-eusb2.c for DWC3 USB operation on
Snapdragon SM8750.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
---
Changes in v2:
- No code changes. Add Sumit Garg's Reviewed-by.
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


