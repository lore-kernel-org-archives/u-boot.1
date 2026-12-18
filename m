Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF6B606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z531RW0e;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MlM6Pn6g
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3348482324;
	Fri, 18 Dec 2026 14:23:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id agDMnWufxHMU; Fri, 18 Dec 2026 14:23:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 585E58231C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603832;
	b=ITyn7+6nt2FaWqZtC+73JqlLQ0zmiVT6kg1Qe9PF2qfAFndBYS/ka0AX/4tRnEb3xeSB
	 eEh//f5aEpfCZsacnZ1oRxr7+g2FNTJFGpZs9t5iDSUCyCsCaiMEJjB9q9VYlwBJWxirC
	 aQxVQJ4ViyZX4oNsVruQTkz005D6a5Fmu5WF0Lr+ZyLWiH60kGEPmZSbDbaJsEiPhIN5T
	 VMySm2Zt+3Dvg3o8Ey3+FoFu6HK120GD/7wyr+faSe/ov+IPa/LPAIrq/CCLAPx36ADxw
	 4w6vfzSGrM9AES26drwq3BPGjNSwsaMf7q3udjMZgnj6L+WFD4NsKe+Qx0gdX0+8hlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603832;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jo6/JIapOkCzkqcRHG1OCejXzhxnUauOEg2CLPvjokQ=;
	b=M6UZJ0UAn8w9h6kz1GrUSBOP3RPStAamDgUwZGeAQ4sCYhG2xGgi4U47OLqwXVoPqkfV
	 qPc45haxrlku1mrrFSeaeN2DLqZORHxPRufhJPwqx9IPBqIFwAmiSyNKHc/3YW6ptUZT2
	 nG7KYkkEvlOj7rUXGsk1m973iltE9R2spxFvOzCL6skJnicRLgvuxDucS8BPmEswWYgK5
	 VCbOKaA5yNSKxWO0kn2yqo2Z7cSGGg/yLa7Lae1476oPY8JmcGQ8vcunvouZEj01eVVK4
	 Oh4+NmNQHkxpRyVIlNN0n6BeDY1HoReG9FR9k17Bs+7bybhwF5IuvfD4wSRRFtGpwYw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603832;
	bh=jo6/JIapOkCzkqcRHG1OCejXzhxnUauOEg2CLPvjokQ=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=z531RW0eF2z4KvOBhe6VLPAlRGxiJdbzCmwDgu3QVsZpaRALVjX5VV0vwrKfaILAq
	 b5l/ZHVShvbDpsRv5FfyXUOCc4IVeTNi+4pjWZhVbL3bUSbctu9MqXVjX4JLCdna1K
	 dqMA5MKGycUjbo4pvbHV2WO/VrF8VJg4vaQ7/icz4gacQL7AkZE89Irzk2se7B4GHc
	 v4FBPooktb0WwcEkua8B/EhMcPtthT05DxThw99j7Aw2vQbiifSAwahT6gGeKQnxiK
	 5gLJh/C4T+ojGd9tpqsYu2i8KtnqKNb2mxol0BPi1Rh6s3lPxLnuxmqCxX9IjDEz3R
	 ZURsLvmrjhjig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 585E58231C;
	Fri, 18 Dec 2026 14:23:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C4DDF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:23:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 120C440C9A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:23:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UKk8DjAm6KY1 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 14:23:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D97A40C92
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=MlM6Pn6g
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0D97A40C92
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797603826;
 bh=U+4BTTV/du3zglhE/nsHo3nDb56b63nbGVpPqpuUZ0M=;
 h=From:Date:Subject:To:Cc:From;
 b=MlM6Pn6gV8UFSRusKcGa5q/XRt1QxOPBH0dMDVKMrTfFsUzhCdGLJlwjQ4sD59KHS
 QucmKo01WRr5gGe/jVQRO4DibeOIW2ysKHeIJUhgH+rt5sxmsTVfuQquerN9m2EeZF
 pnxLkepZJmSfQqvdzlITz+8P+xVL1tUirt29tSEAoyctlGmOvywGYmhRumPt5B0pS0
 UGgA9wY22ZbYPtnETIaE9++wqaSePxUgt4SeaR/nDQey4XSq2SesGlHF0KjEx+LfjZ
 0zRR93uCU2j0QV2S+Cl+rdMVOJVp1u/G85d5uxfkOPAemHGJy3H6DMWH8JgLTwDLES
 FvD4UbkqHdSBg==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 3B5A617E0A68;
 Fri, 18 Dec 2026 15:23:46 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Fri, 18 Dec 2026 15:23:45 +0100
Subject: [PATCH] drivers: phy: add driver for NXP PTN3222 eUSB2 to USB2
 redriver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-ptn3222-redriver-v1-1-9d1fb5e447c0@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBswv9DEXkW6qGbUcZHKxIog3
 t1ol9/ivZ0Sq3CiV7GT8ipJvjHDPgrqxk8c2EjIJpR4Wlhv5iVWAIxyUFlZjYOv67KF87CUs1m
 5l+1eNu+/06+duFuuDx3HCVyyb5d0AAAA
X-Change-ID: 20261218-ptn3222-redriver-728990b27821
To: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, Johan Jonker <jbx6244@gmail.com>, 
 Siu Ming Tong <smtong@axiado.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4804;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=U+4BTTV/du3zglhE/nsHo3nDb56b63nbGVpPqpuUZ0M=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrJUHy37MB5zoIXY8AvgIynT1f2NEFH8u6qLe6e
 I01y0BtTJyJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayVB8gAKCRDT67WWa7mR
 lusIEACIF/9IQXdkcuQFfU0Doo7hsd5Cl6ySSS96qaS4mp1TikIihNDP9fu5noMuQhIkd9z0UJ6
 /P1miPenZ2aQiUuZQw5i8NN88g9fmGbo6VK3BmY1ZvUHjqE+H4KMERnVTEtttSXMEYLlkvZh300
 6wsRDxeMOM+/bXl5x4Iomdm9/ZQhhM+0Z5gqqujLhYW59+iJqBtjkFXIklymtRVBbMWLrTDW2Gk
 9bI+/NUyE7jIyhebaoqt739zTM6KecUfu83ufAhDjPEfu8uj1xzniDypwfH98+SAIjrY3FBmzYu
 C4x4fCTE0gbolbq28q5KOw+dB9vExHsQZnZv5TfaG+udTZA5QZGNZS7vDVKOQjDW2MDkwUUo24u
 BJRZ61LcpMHDhVyO9Yuwf7lsDp6kb1OiVQNzMShvhYZ/2S2aCsVqTOj2Fl+43ohZdkA5B00lPmF
 6WOvHTcf9pZ3cgwzpfI2hMyxrppfoGBQfoW3RfAzSF3Cu2qT2I7h0bOe+E0oF1F4IGjVhQp9dLE
 MDFmmM9fVBuL5m6wgT2tLo2VKPKxlhxefSVWK6I0oDcGZ+SkJxyG18CHJDWBSjIeteKVlht7jOI
 s8UtqNUvTlrENCXno+cLJBxyaDpDDzp62KG6PoJeIuUyJsFeZ74xsrZjQxwDLD12ufFLtvGcZZ7
 Q56/ETRTPL7TUKA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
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

The NXP PTN3222 is a single-port eUSB2 to USB2 redriver that performs
translation between eUSB2 and USB2 signalling schemes. It supports all
three data rates: Low Speed, Full Speed and High Speed.

The reset state enables autonegotiation of the PHY role and of the data
rate, so no additional programming is required, the redriver only has to
be enabled through its reset GPIO (and/or regulators).

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/phy/Kconfig           |  10 ++++
 drivers/phy/Makefile          |   1 +
 drivers/phy/phy-nxp-ptn3222.c | 110 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 121 insertions(+)

diff --git a/drivers/phy/Kconfig b/drivers/phy/Kconfig
index c955c6f9953..ba3e3a33eee 100644
--- a/drivers/phy/Kconfig
+++ b/drivers/phy/Kconfig
@@ -285,6 +285,16 @@ config PHY_NPCM_USB
 	help
 	  Support the USB PHY in NPCM SoCs
 
+config PHY_NXP_PTN3222
+	bool "NXP PTN3222 1-port eUSB2 to USB2 redriver"
+	depends on PHY
+	depends on DM_GPIO || DM_REGULATOR
+	help
+	  Enable this to support NXP PTN3222 1-port eUSB2 to USB2 Redriver.
+	  This redriver performs translation between eUSB2 and USB2 signalling
+	  schemes. It supports all three USB 2.0 data rates: Low Speed, Full
+	  Speed and High Speed.
+
 config PHY_IMX8MQ_USB
 	bool "NXP i.MX8MQ/i.MX8MP/i.MX95/i.MX94 USB PHY Driver"
 	depends on PHY
diff --git a/drivers/phy/Makefile b/drivers/phy/Makefile
index b777c522d01..e112c17868b 100644
--- a/drivers/phy/Makefile
+++ b/drivers/phy/Makefile
@@ -45,6 +45,7 @@ obj-$(CONFIG_PHY_AXIADO_EMMC) += phy-axiado-emmc.o
 obj-$(CONFIG_PHY_DA8XX_USB) += phy-da8xx-usb.o
 obj-$(CONFIG_PHY_EXYNOS_USBDRD) += phy-exynos-usbdrd.o
 obj-$(CONFIG_PHY_NPCM_USB) += phy-npcm-usb.o
+obj-$(CONFIG_PHY_NXP_PTN3222) += phy-nxp-ptn3222.o
 obj-$(CONFIG_$(PHASE_)PHY_IMX8MQ_USB) += phy-imx8mq-usb.o
 obj-$(CONFIG_PHY_IMX8M_PCIE) += phy-imx8m-pcie.o
 obj-$(CONFIG_PHY_XILINX_ZYNQMP) += phy-zynqmp.o
diff --git a/drivers/phy/phy-nxp-ptn3222.c b/drivers/phy/phy-nxp-ptn3222.c
new file mode 100644
index 00000000000..d13aa6065b1
--- /dev/null
+++ b/drivers/phy/phy-nxp-ptn3222.c
@@ -0,0 +1,110 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2024, Linaro Limited
+ * Copyright (C) 2026 Collabora Ltd
+ * Author: Arnaud Ferraris <arnaud.ferraris@collabora.com>
+ */
+
+#include <asm/gpio.h>
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <generic-phy.h>
+#include <power/regulator.h>
+
+#define NUM_SUPPLIES 2
+
+struct ptn3222 {
+	struct udevice *vdd18;
+	struct udevice *vdd33;
+	struct gpio_desc *reset_gpio;
+};
+
+static int ptn3222_init(struct phy *phy)
+{
+	struct ptn3222 *priv = dev_get_priv(phy->dev);
+	int ret = 0;
+
+	if (priv->vdd18) {
+		ret = regulator_enable(priv->vdd18);
+		if (ret)
+			return ret;
+	}
+
+	if (priv->vdd33) {
+		ret = regulator_enable(priv->vdd33);
+		if (ret)
+			return ret;
+	}
+
+	if (CONFIG_IS_ENABLED(DM_GPIO))
+		ret = dm_gpio_set_value(priv->reset_gpio, 0);
+
+	return ret;
+}
+
+static int ptn3222_exit(struct phy *phy)
+{
+	struct ptn3222 *priv = dev_get_priv(phy->dev);
+	int ret = 0;
+
+	if (CONFIG_IS_ENABLED(DM_GPIO)) {
+		ret = dm_gpio_set_value(priv->reset_gpio, 1);
+		if (ret)
+			return ret;
+	}
+
+	if (priv->vdd18) {
+		ret = regulator_disable(priv->vdd18);
+		if (ret)
+			return ret;
+	}
+
+	if (priv->vdd33)
+		ret = regulator_disable(priv->vdd33);
+
+	return ret;
+}
+
+static struct phy_ops ptn3222_ops = {
+	.init = ptn3222_init,
+	.exit = ptn3222_exit,
+};
+
+static int ptn3222_probe(struct udevice *dev)
+{
+	struct ptn3222 *priv = dev_get_priv(dev);
+	int ret;
+
+	if (CONFIG_IS_ENABLED(DM_GPIO))
+		priv->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_IS_OUT);
+
+	if (CONFIG_IS_ENABLED(DM_REGULATOR)) {
+		ret = device_get_supply_regulator(dev, "vdd1v8-supply", &priv->vdd18);
+		if (ret && ret != -ENODEV) {
+			dev_err(dev, "unable to get vdd1v8 regulator:%d\n", ret);
+			return ret;
+		}
+
+		ret = device_get_supply_regulator(dev, "vdd3v3-supply", &priv->vdd33);
+		if (ret && ret != -ENODEV) {
+			dev_err(dev, "unable to get vdd3v3 regulator:%d\n", ret);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static const struct udevice_id ptn3222_ids[] = {
+	{ .compatible = "nxp,ptn3222" },
+	{ }
+};
+
+U_BOOT_DRIVER(ptn3222) = {
+	.name = "ptn3222-usb-phy",
+	.id = UCLASS_PHY,
+	.of_match = ptn3222_ids,
+	.ops = &ptn3222_ops,
+	.probe = ptn3222_probe,
+	.priv_auto = sizeof(struct ptn3222),
+};

---
base-commit: 2b2a68fd2c84d9a75fa39025cb9168cf7f3def86
change-id: 20261218-ptn3222-redriver-728990b27821

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

