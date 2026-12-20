Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA649606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 22:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eQhjvFAA;
	dkim=pass (2048-bit key, unprotected) header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=Miv3lMZv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D64D405C4;
	Sun, 20 Dec 2026 22:52:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c8Hy7alugAYe; Sun, 20 Dec 2026 22:52:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D0C4B40613
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797807147;
	b=WImNiaMPIKW82w46OGAFFjBfugWmAASFsrLiPyi9tOL3Kc4XmZaw+aVqmsJJfZ54yVV+
	 lXQBcixmK8BKt5Nbp7cB+LbaA+ijq8QMMd76wZUS4d0HkWbYHYk+SlSuujolREDGa69eT
	 f8AOzFEaejF1a44hVZNCL9gKiGhX+g01fu4uuNvoQ+OjH7xb9i5sVQXwW4QAclb2RRZe4
	 L+BMRo5Vv+VQ4oBpsr0kzAAxYOZvyJ+jQLMXuz3/iaicbYHxJouURya8X9nRdJ/cSXqEc
	 w7n/frCcohQR2TE6rKZCDPMhX96Pxtq2ThALL2dcqiDevFUamXZ7SXdpAvXki6LD1mQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797807147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Rspamd-Queue-Id:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=w/bYW/UW56nn9OGnvrlrGO0bfiaYWAqiN96//46H4I8=;
	b=huClcaKnHAZxbrpJXeS7m7XhRczxpeDz6Zjfwx0Y+Z3l/GEUXPmkT6VsPQUuWqc2Ja0p
	 qd489Lf0s/Oldv3YIYiGYl4GMfN3S6onyN3NkoYytVmAgor7v+48Mezlxv26qOp5FP52z
	 IgVhLQxw9Tr4UZbKtuYf9Nc9nIn2JYgRfz2U04vRE4HzSube3APqfzAPQ14gTEkP8s4t1
	 b/xuqFwWHYsoQP4nbveFDO6cvKqZYGThRIIIgb932X7rCEGppiaoKRpSlcwcPSAWr3D2Z
	 TCnmdbIo3WVcLLl+ZNyvtq/Y2WyXIRS4HKAEzZKJm4puS6Mb+Xw1a+zevZiV6k+htHg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797807146;
	bh=w/bYW/UW56nn9OGnvrlrGO0bfiaYWAqiN96//46H4I8=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=eQhjvFAAOFYuItYdDsW9kiCWL3vozvfCcZrb/1ZFFUpHEBdvvb5/5jLiwUombWNMk
	 tso4qh5K8hE4LVvxtspQicKdjfs8Uaz7ay5RnxCP2xm6pEHcVtVtvjuc3UDCLCaMbH
	 2p9oiyP18BERnkWL6XErMmvs4dM8QGvJJ0ovDpSU9RNkM2cRDSFjGv32RgJf73EoF6
	 Zx3l2jZuMI93bMuuWhB8cxQXg9Dy9DD3KZrnBOjdLobGFYn6Ma+6ZByeGtBaisKS4Q
	 14dtPCsfvd0ok8PkinWzW4O/tzogmncEjbOXrM4Z9fbv/OKcVW7GclkSnOekof/6iP
	 mBksaHWCfIApw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D0C4B40613;
	Sun, 20 Dec 2026 22:52:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A163B105
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 22:52:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9282180972
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 22:52:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rkyfqothU1yz for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 22:52:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 574F18096A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::202"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::202; helo=mout-p-202.mailbox.org;
 envelope-from=foss@timmermann.space; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=timmermann.space
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=timmermann.space header.i=@timmermann.space
 header.a=rsa-sha256 header.s=MBO0001 header.b=Miv3lMZv
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org
 [IPv6:2001:67c:2050:0:465::202])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 574F18096A
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 22:52:22 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jsxVC0KxKzMlw2;
 Sun, 20 Dec 2026 23:52:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timmermann.space;
 s=MBO0001; t=1797807139;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=w/bYW/UW56nn9OGnvrlrGO0bfiaYWAqiN96//46H4I8=;
 b=Miv3lMZveLctFqwblBYASU66CypTxf0EWjSM06N8Nj0+MUEKKCkw2EZt0tf4xIUmj0q4UQ
 fx2Yj6kKSL3w9LcB2m6mr1KG7sqCyq2GejqSUIva3SSIa5r8Gbi9NBGfbiDDuvnXSa7E7W
 7t7FzhU+FAzNxz8z4FP3slYte/Srkn8GCSkO2Vv9EoYSpWrngINPmOhstNHwCOY/MkWReA
 ywJlBEJYBS2rQzq+tjp/lT7CYiFKvxh1AlXiINC1L4jNqrDuMDk3CTkBDmIgL/NkrfcJtC
 Ug48mvlG0+PEFJJAhB4BGzbM1Xf1r3DbdphHn+4KG7hbLFK6EtexwqXLmUheEA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of foss@timmermann.space designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=foss@timmermann.space
From: Lukas Timmermann <foss@timmermann.space>
Date: Sun, 20 Dec 2026 23:52:10 +0100
Subject: [PATCH] power: Implement a simple smb347 to enable vbus on USB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-smb347-powerdomain-v1-1-c06398fbcbc1@timmermann.space>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrA0kE6mlVykujJm0UzCRjNqCe
 HdjXb7F/xsIZSaBR7VBppWFUywwdQXDu48vUuyLATXeDKJWMjrbtGpKX8o+jT1HFQzaVt+dDxa
 hhFOmwL//9NldlsV9aJjPE+z7AQlWt6t2AAAA
X-Change-ID: 20261220-smb347-powerdomain-f123708bdf32
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Johan Jonker <jbx6244@gmail.com>, Joy Zou <joy.zou@nxp.com>, 
 Ye Li <ye.li@nxp.com>, Raymond Mao <raymondmaoca@gmail.com>, 
 Vincent Jardin <vjardin@free.fr>, Lukas Timmermann <foss@timmermann.space>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9971; i=foss@timmermann.space; 
 h=from:subject:message-id;
 bh=tFvXC/khmUj1uBEjLrz8b7Kf9U5p8n/7o/xCAoYR6Zg=; 
 b=owEBbQGS/pANAwAKAeiy1r1WrHiBAcsmYgBrKFwfynfnPiUSmmmTfySL7lmlmN1inW1FhMr3Y
 6DZOqYVNgqJATMEAAEKAB0WIQRGWVPipeXkICq1AVDosta9Vqx4gQUCayhcHwAKCRDosta9Vqx4
 gW7NB/9P5ft/MS8/Q639lvGVJ3rld4bmtOn4sokakHFRU3nuWt0vYCqualZf4zlRZvYmhYk1AzK
 1egf5eaxX54ewPbiU+FkjxFt7d49sX2dNLnFaRQDEuMuXXIPma2Pk7ClcNYCGXCpzeSYXt+/PgS
 /JMqtGhhfrGNoJEWYscjObxV23FMpasIKYkc8ZWSFTb6Gm/vkJl65XkjH9PGkEXjHcpJZ0TGF5k
 jsbKqR7h9G0321XIxqKUE1TjLR3urCkiF0DbyWRSJjRlycLnyh/CNSgTuhGpa406ynogn1nFtts
 rDP29/na7nWk1bd4jB1yLNhAchzZbMPEd+rMg4JBHj3dk1ad
X-Developer-Key: i=foss@timmermann.space; a=openpgp;
 fpr=A267F0223349FE0B5D55608867BB55B87B4A6740
X-Rspamd-Queue-Id: 4jsxVC0KxKzMlw2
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

Implement the pmic and regulator parts of the smb347 charger ic in a
very minimalistic way just to get VBUS out for usb-host mode on related
devices. Further features in regards to charging are omitted.

The pmic part of the driver is needed for basic register access.
smb347_regulator uses this to implement just one regulator for the
mentioned VBUS rail on exynos5250-manta.

Signed-off-by: Lukas Timmermann <foss@timmermann.space>
---
This patch implements a very simplistic driver for the smb347 charger IC
to switch on and off vbus for USB-OTG. This was tested and used on the
exynos5250-manta board which I intend to upstream soon. USB-host mode is
working with this IC providing its VBUS.

I kept it quite simple and do not touch any other functions of the chip
as this wasn't necessary for what I needed to do. I'm not sure if this
is intended behaviour for U-Boot drivers.

Currently still missing for the exynos5250-manta board are multiple
patches which are partly already in the U-Boot mailing list. A USB phy
driver is still living in my forked tree and needs more clean up before
I can upstream it. Until that happens, this driver isn't used in
upstream U-Boot.

I had no usable documentation for the chip available. This is developed
after its linux counterpart. To my knowledge the USB-OTG power
functionality is the only power rail this chip controls.
---
 MAINTAINERS                                |  7 +++
 drivers/power/pmic/Kconfig                 |  7 +++
 drivers/power/pmic/Makefile                |  1 +
 drivers/power/pmic/smb347.c                | 82 ++++++++++++++++++++++++++++++
 drivers/power/regulator/Kconfig            |  7 +++
 drivers/power/regulator/Makefile           |  1 +
 drivers/power/regulator/smb347_regulator.c | 70 +++++++++++++++++++++++++
 include/power/smb347.h                     | 18 +++++++
 8 files changed, 193 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 08da8a965ae..c44c8ee6d6f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1639,6 +1639,13 @@ F:	drivers/sysinfo/smbios.c
 F:	include/smbios*
 F:	lib/smbios.c
 
+SMB347
+M:	Lukas Timmermann <foss@timmermann.space>
+S:	Maintained
+F:	drivers/power/pmic/smb347.c
+F:	drivers/power/regulator/smb347_regulator.c
+F:	include/power/smb347.h
+
 SMCCC TRNG
 M:	Etienne Carriere <etienne.carriere@linaro.org>
 S:	Maintained
diff --git a/drivers/power/pmic/Kconfig b/drivers/power/pmic/Kconfig
index 95687d0bdfd..1a3b742297f 100644
--- a/drivers/power/pmic/Kconfig
+++ b/drivers/power/pmic/Kconfig
@@ -337,6 +337,13 @@ config PMIC_S5M8767
 	  driver provides basic register access and sets up the attached
 	  regulators if regulator support is enabled.
 
+config PMIC_SMB347
+	bool "Enable Driver Model for the Summit Microelectronics SMB347 PMIC"
+	help
+	  The SMB347 is a battery charger which also has a boost switch for VBUS
+	  in OTG-mode. This driver provides just the VBUS control and no further
+	  functions are implemented.
+
 config PMIC_RN5T567
 	bool "Enable driver for Ricoh RN5T567 PMIC"
 	help
diff --git a/drivers/power/pmic/Makefile b/drivers/power/pmic/Makefile
index da9b810de90..9e574458f44 100644
--- a/drivers/power/pmic/Makefile
+++ b/drivers/power/pmic/Makefile
@@ -28,6 +28,7 @@ obj-$(CONFIG_$(PHASE_)PMIC_RK8XX) += rk8xx.o
 obj-$(CONFIG_$(PHASE_)PMIC_RN5T567) += rn5t567.o
 obj-$(CONFIG_PMIC_TPS65090) += tps65090.o
 obj-$(CONFIG_PMIC_S5M8767) += s5m8767.o
+obj-$(CONFIG_PMIC_SMB347) += smb347.o
 obj-$(CONFIG_DM_PMIC_TPS65910) += pmic_tps65910_dm.o
 obj-$(CONFIG_$(PHASE_)DM_PMIC_TPS80031) += tps80031.o
 obj-$(CONFIG_$(PHASE_)PMIC_PALMAS) += palmas.o
diff --git a/drivers/power/pmic/smb347.c b/drivers/power/pmic/smb347.c
new file mode 100644
index 00000000000..0dcbf34b12f
--- /dev/null
+++ b/drivers/power/pmic/smb347.c
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * smb347 charger IC driver
+ *
+ * Copyright (c) 2026 Lukas Timmermann
+ *
+ * This driver only provides the bare minimum: I2C register access for the
+ * uclass, and binding the "usb-vbus" child node to the smb347_regulator
+ * driver. All actual charger configuration is left to whatever the
+ * bootloader/hardware already has set up.
+ */
+
+#include <dm.h>
+#include <i2c.h>
+#include <log.h>
+#include <dm/lists.h>
+#include <power/pmic.h>
+#include <power/smb347.h>
+
+static int smb347_read(struct udevice *dev, uint reg, uint8_t *buff, int len)
+{
+	if (dm_i2c_read(dev, reg, buff, len)) {
+		debug("%s: failed to read register 0x%x\n", __func__, reg);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int smb347_write(struct udevice *dev, uint reg, const uint8_t *buff,
+			int len)
+{
+	if (dm_i2c_write(dev, reg, buff, len)) {
+		debug("%s: failed to write register 0x%x\n", __func__, reg);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int smb347_bind(struct udevice *dev)
+{
+	struct udevice *regulator;
+	ofnode usb_vbus_node;
+	int ret;
+
+	usb_vbus_node = dev_read_subnode(dev, "usb-vbus");
+	if (!ofnode_valid(usb_vbus_node)) {
+		debug("%s: %s usb-vbus subnode not found!\n", __func__,
+		      dev->name);
+		return -ENXIO;
+	}
+
+	debug("%s: '%s' - found usb-vbus subnode\n", __func__, dev->name);
+
+	ret = device_bind_driver_to_node(dev, SMB347_REG_DRIVER, "usb-vbus",
+					 usb_vbus_node, &regulator);
+	if (ret) {
+		debug("%s: %s - no child found\n", __func__, dev->name);
+		return ret;
+	}
+
+	return 0;
+}
+
+static struct dm_pmic_ops smb347_ops = {
+	.read = smb347_read,
+	.write = smb347_write,
+};
+
+static const struct udevice_id smb347_ids[] = {
+	{ .compatible = "summit,smb347" },
+	{ }
+};
+
+U_BOOT_DRIVER(pmic_smb347) = {
+	.name = "smb347_pmic",
+	.id = UCLASS_PMIC,
+	.of_match = smb347_ids,
+	.bind = smb347_bind,
+	.ops = &smb347_ops,
+};
diff --git a/drivers/power/regulator/Kconfig b/drivers/power/regulator/Kconfig
index dbd24415cb5..19e4bd6b90d 100644
--- a/drivers/power/regulator/Kconfig
+++ b/drivers/power/regulator/Kconfig
@@ -315,6 +315,13 @@ config DM_REGULATOR_S2MPS11
 	  features for REGULATOR S2MPS11.
 	  The driver implements get/set api for: value and enable.
 
+config REGULATOR_SMB347
+	bool "Enable driver for SMB347 regulator"
+	depends on DM_REGULATOR && PMIC_SMB347
+	help
+	  This enables implementation of driver-model regulator uclass
+	  features for REGULATOR SMB347.
+
 config REGULATOR_S5M8767
 	bool "Enable support for S5M8767 regulator"
 	depends on DM_REGULATOR && PMIC_S5M8767
diff --git a/drivers/power/regulator/Makefile b/drivers/power/regulator/Makefile
index bfe3349e3e5..d2d9fc6c911 100644
--- a/drivers/power/regulator/Makefile
+++ b/drivers/power/regulator/Makefile
@@ -29,6 +29,7 @@ obj-$(CONFIG_DM_REGULATOR_QCOM_RPMH) += qcom-rpmh-regulator.o
 obj-$(CONFIG_DM_REGULATOR_QCOM_USB_VBUS) += qcom_usb_vbus_regulator.o
 obj-$(CONFIG_$(PHASE_)REGULATOR_RK8XX) += rk8xx.o
 obj-$(CONFIG_DM_REGULATOR_S2MPS11) += s2mps11_regulator.o
+obj-$(CONFIG_REGULATOR_SMB347) += smb347_regulator.o
 obj-$(CONFIG_REGULATOR_S5M8767) += s5m8767.o
 obj-$(CONFIG_DM_REGULATOR_SANDBOX) += sandbox.o
 obj-$(CONFIG_DM_REGULATOR_SPACEMIT_P1) += spacemit_p1_regulator.o
diff --git a/drivers/power/regulator/smb347_regulator.c b/drivers/power/regulator/smb347_regulator.c
new file mode 100644
index 00000000000..470d91e9f6a
--- /dev/null
+++ b/drivers/power/regulator/smb347_regulator.c
@@ -0,0 +1,70 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * smb347 charger IC regulator driver
+ *
+ * Copyright (c) 2026 Lukas Timmermann
+ *
+ * Models the smb347's OTG/boost switch (CMD_A bit 4) as a plain on/off
+ * regulator - nothing else. Enabling it is what turns on 5V on VBUS for
+ * USB host mode.
+ */
+
+#include <dm.h>
+#include <log.h>
+#include <power/pmic.h>
+#include <power/regulator.h>
+#include <power/smb347.h>
+
+static int smb347_reg_get_enable(struct udevice *dev)
+{
+	struct udevice *pmic = dev_get_parent(dev);
+	int reg;
+
+	reg = pmic_reg_read(pmic, SMB347_CMD_A);
+	if (reg < 0) {
+		debug("%s: failed to read CMD_A register\n", __func__);
+		return reg;
+	}
+
+	return (reg & SMB347_CMD_A_OTG_ENABLED) == SMB347_CMD_A_OTG_ENABLED;
+}
+
+static int smb347_reg_set_enable(struct udevice *dev, bool enable)
+{
+	struct udevice *pmic = dev_get_parent(dev);
+	int reg;
+
+	reg = pmic_reg_read(pmic, SMB347_CMD_A);
+	if (reg < 0) {
+		debug("%s: failed to read CMD_A register\n", __func__);
+		return reg;
+	}
+
+	if (enable)
+		reg |= SMB347_CMD_A_OTG_ENABLED;
+	else
+		reg &= ~SMB347_CMD_A_OTG_ENABLED;
+
+	return pmic_reg_write(pmic, SMB347_CMD_A, reg);
+}
+
+static int smb347_reg_probe(struct udevice *dev)
+{
+	struct dm_regulator_uclass_plat *uc_pdata = dev_get_uclass_plat(dev);
+
+	uc_pdata->type = REGULATOR_TYPE_OTHER;
+
+	return 0;
+}
+
+static struct dm_regulator_ops smb347_reg_ops = {
+	.get_enable = smb347_reg_get_enable,
+	.set_enable = smb347_reg_set_enable,
+};
+
+U_BOOT_DRIVER(pmic_smb347_regulator) = {
+	.name = SMB347_REG_DRIVER,
+	.id = UCLASS_REGULATOR,
+	.ops = &smb347_reg_ops,
+	.probe = smb347_reg_probe,
+};
diff --git a/include/power/smb347.h b/include/power/smb347.h
new file mode 100644
index 00000000000..85b206db073
--- /dev/null
+++ b/include/power/smb347.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * smb347 charger IC driver
+ *
+ * Copyright (c) 2026 Lukas Timmermann
+ */
+
+#ifndef __SMB347_CHARGER_H_
+#define __SMB347_CHARGER_H_
+
+#include <linux/bitops.h>
+
+#define SMB347_REG_DRIVER "smb347_regulator"
+
+#define SMB347_CMD_A			0x30
+#define SMB347_CMD_A_OTG_ENABLED	BIT(4)
+
+#endif /* __SMB347_CHARGER_H_ */

---
base-commit: 901903cd41243df6d3c0a724cfe50d504e87ec3b
change-id: 20261220-smb347-powerdomain-f123708bdf32

Best regards,
--  
Lukas Timmermann <foss@timmermann.space>

