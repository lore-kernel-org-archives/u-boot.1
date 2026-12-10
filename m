Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCDE606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rf6RBNXj;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=iWESqVz5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5520940C6A;
	Thu, 10 Dec 2026 15:35:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eSFheRjCcG0c; Thu, 10 Dec 2026 15:35:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4168040B9F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916929;
	b=Pm5E+Ce6e/OnzeNQf+eLjG3RqjK8rRHD39OPC+AlxV12cxIOvMaByAiIfc6FXdeKnyn1
	 OMYcEhXrJeZL2IgjtI9fTuHYtKk5WMG+jDt44dXlzCnZOqKd67I9X7xFPmCvm6MxvOfRb
	 xp+H/MCNdUaItItnIC1x5dff1e9J7sRAAso6Y8bzt1qo/BeakrpI4y7Zs5ZoDN4FDe52Z
	 uxauQB4Mf9etIYIHF6ahIgy9IFrEwp6bidb/Lkvjp9zbYqDVs+cfD2+XyEjMYpgKGDqYI
	 /8SHyk1qf0PhilIVRFhG0LEEFT95OIJAHnJwMrv4IliJDOs0Du138UcxcvzIDnyhEzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916929;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=e3x2Tx1UP4FZ89xTzSzUzqfeBBqdchEDdVeTrbRN2oY=;
	b=ap8W2mhrZSh+uIcBPQs6SZ53mlS/vHvh7hkbsmc4+1ngqXzG/35vNwrZiboZtrvtyDoH
	 vB0loJ0yvZ4Bu4dvNMAMCDzJLZiPAsWtZkZdZHOI4EP2Y5kK2bU4AaxvSrzPflhih4tGf
	 psjuEHsWym3rk3bhu6CB+vTwQCPYi8sRdlz4UriD2wA307KPg96DLD3MNK729uF4Qo52/
	 0Qv45+6K1a2ip/Sm6HqqQvn8mD+C7bhR7nZPE65hNejvN3oqnhIZ5EgsJlXUuk+N2XF1a
	 76O7IewPSkPNBHhgcdm6ilikf6zkPa0hJ1IwF/CpxDP7aJKNiAOzS2MYL5IiPNcmw+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796916929;
	bh=e3x2Tx1UP4FZ89xTzSzUzqfeBBqdchEDdVeTrbRN2oY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rf6RBNXjOiVPrKVOH56MXTwO++MU6QzhuoUhbQxq8k0OiZb6mPfr6Aigh+QrQL4Jc
	 wF3TjHZQXHQFd8au6ko8Emg+0vLWCmKABMWjq+RDo27gijVAzWGzTAOmmGNzz3egUH
	 BCOEMrOK4PjZTGBrbVaiBm4lLRVZY3efcb1NFTO8aY61FbJfmGsaRunjTKNjLdDhfW
	 grKixHMEZyKCWwma27o8Txea57jn3pbU/4B9a+hQ7aYibvbjv/w5wEE6GVxdxTC4X7
	 Cl+YzIHsKhSIp74sDYGCHnu2aPVphVMQFzNgs5Tb81RmIS9uzvk3fGMS530MBPoyki
	 Mi/MnJuNmCvPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4168040B9F;
	Thu, 10 Dec 2026 15:35:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 07F9D36A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:35:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E1CB88201E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:35:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n1xhOixdhiIp for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E710482004
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=iWESqVz5
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E710482004
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796916921;
 bh=dClFxIXM6Acs96+DmuRdA4voDih21hSAapaRYOJUXR4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=iWESqVz5J7O4I1kC7Z0+j36iMzO7Lvy2RzE0VateERSFiRKSkUj8QefXR7E2Wq/b/
 kuCvSCldxL69f9JjTWXnIG3FfBdcOymu5GG0nwX//F+dp65iS3pFyUijVZPuQ+eaZh
 AiqYQkY13oDi7/sj0FpP7snHjmx4bGItONhEPmyG3puw0+NcsRPs8swf8wGMJysLso
 xfOebblk6hkJcCEgzOP02NujBIhEBYZBEdweq6vbJfvUdGeSnIJ40cL7YWj2tXwX9r
 +5bIsh0JD4hbbncVrpl8I9gKBH6vr0rMbuGCSVs6Kx3PxtTC7yQDxEqgnC2ieGjjp+
 uHn5bMjJq84qQ==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 0C8E417E0B72;
 Thu, 10 Dec 2026 16:35:21 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 10 Dec 2026 16:35:11 +0100
Subject: [PATCH v2 2/2] drivers: power: pmic: add driver for MediaTek PMICs
 over SPMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-mt8196-spmi-v2-2-430268fa8342@collabora.com>
References: <20261210-mt8196-spmi-v2-0-430268fa8342@collabora.com>
In-Reply-To: <20261210-mt8196-spmi-v2-0-430268fa8342@collabora.com>
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org
Cc: Arnaud Ferraris <arnaud.ferraris@collabora.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Michael Srba <Michael.Srba@seznam.cz>, Johan Jonker <jbx6244@gmail.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 Joy Zou <joy.zou@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4168;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=dClFxIXM6Acs96+DmuRdA4voDih21hSAapaRYOJUXR4=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrGsa3KKTvLKhMh3Xrc6WXyw59Wj9KR//9l2mhJ
 K9KzslxIsuJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxrGtwAKCRDT67WWa7mR
 lgEXEADBhLhMX1lKEOn1SluKxtuSxGN9TlAsD22VTFOtuPSlilBsy5OlbvsJBREmwIqUTWMNdrX
 3QHIKLFgY8XJI9OjxN8Fyr2r/FLyHBnmCZEoar40228222x9G5r4ngob80GJ39y8SrHx26JZDwW
 Xmm9l+0y+7iPN0ngt96EwQBSRuhEz5ko3yad5wRJTVpZTfT81PWPVdtFGf4pyQ5q7aij0pagZUK
 h36CG/neTxKjPvB8YReW9ZVwrEO/UJDY+6zXhy/UQVQ/ko08tcKaN24x5K62ysqFW1ceHXTnaJu
 YQQ/h9PiIctQy40aLbDQ9qTwZaZpRlRLdMcCxx5zFrYylji80d8rsCnkbaTJg5KyU9tr9imXeC+
 k8lhcQAkTp8o+DQTOMFFMQtXWxl0E4ziFn/7MA8KHaAIX4i5rmjqZtueepAhwUC9NJmNE8UWsKL
 MBdz2ZcPHf5fGD3Q2im8fvJmpYJMwLbDM28apPcvdzFE4Woslls7HbDgReQSDlAg3vRo9fTgAAf
 ncGhpJKbcAH2MuzSD05cT6Rwt+FBm0d4uADngzVxXhfBJOaLj7YDQPaaI59Uj4LppVkqc+8ypsy
 9T6Yl+GH3VL3elfNxENBVYvBQPet0DB7tMAKxPdWtbYntl5c3Hp3sYbRv9PwQcmOcKgfDVRcPEY
 C/uGTMq3dYc2FOw==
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This driver acts mostly as an interface between PMIC/regulator devices
connected to MediaTek SoCs over SPMI, providing read/write functions to
those devices.

It has been successfully tested with the MT6373 and MT6363 PMICs but
should work just as well with other PMICs as long as the corresponding
compatible string is added to the driver.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/power/pmic/Kconfig    |  7 ++++
 drivers/power/pmic/Makefile   |  1 +
 drivers/power/pmic/mtk-spmi.c | 91 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 99 insertions(+)

diff --git a/drivers/power/pmic/Kconfig b/drivers/power/pmic/Kconfig
index 95687d0bdfd..65df851fbc8 100644
--- a/drivers/power/pmic/Kconfig
+++ b/drivers/power/pmic/Kconfig
@@ -464,6 +464,13 @@ config DM_PMIC_MTK_PWRAP
 	  on different MediaTek SoCs. The PMIC wrapper is a proprietary
 	  hardware to connect the PMIC.
 
+config DM_PMIC_MTK_SPMI
+	bool "Enable driver for MediaTek PMIC Support over SPMI"
+	depends on SPMI
+	help
+	  Say yes here to add support for controlling MediaTek PMICs using the
+	  SPMI bus.
+
 endif
 
 config PMIC_TPS65217
diff --git a/drivers/power/pmic/Makefile b/drivers/power/pmic/Makefile
index da9b810de90..a6a16b90bc6 100644
--- a/drivers/power/pmic/Makefile
+++ b/drivers/power/pmic/Makefile
@@ -42,6 +42,7 @@ obj-$(CONFIG_PMIC_RAA215300) += raa215300.o
 obj-$(CONFIG_POWER_TPS65218) += pmic_tps65218.o
 obj-$(CONFIG_$(PHASE_)DM_PMIC_CPCAP) += cpcap.o
 obj-$(CONFIG_DM_PMIC_MTK_PWRAP) += mtk-pwrap.o
+obj-$(CONFIG_DM_PMIC_MTK_SPMI) += mtk-spmi.o
 
 ifeq ($(CONFIG_$(PHASE_)POWER_LEGACY),y)
 obj-$(CONFIG_POWER_LTC3676) += pmic_ltc3676.o
diff --git a/drivers/power/pmic/mtk-spmi.c b/drivers/power/pmic/mtk-spmi.c
new file mode 100644
index 00000000000..757efe25dc9
--- /dev/null
+++ b/drivers/power/pmic/mtk-spmi.c
@@ -0,0 +1,91 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * MediaTek generic PMIC driver
+ *
+ * (C) Copyright 2015 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>
+ * (C) Copyright 2026 Collabora Ltd
+ * Author: Arnaud Ferraris <arnaud.ferraris@collabora.com>
+ */
+#include <dm.h>
+#include <power/pmic.h>
+#include <spmi/spmi.h>
+
+#define PMIC_PID	0
+#define REG_MASK	0xFFFF
+
+struct pmic_mtk_spmi {
+	u32 usid; /* Slave ID on SPMI bus */
+};
+
+static int pmic_mtk_spmi_reg_count(struct udevice *dev)
+{
+	return 0x1FFF;
+}
+
+static int pmic_mtk_spmi_write(struct udevice *dev, uint reg, const u8 *buff, int len)
+{
+	struct pmic_mtk_spmi *priv = dev_get_priv(dev);
+
+	if (len != 1)
+		return -EINVAL;
+
+	return spmi_reg_write(dev->parent, priv->usid, PMIC_PID, reg & REG_MASK, *buff);
+}
+
+static int pmic_mtk_spmi_read(struct udevice *dev, uint reg, u8 *buff, int len)
+{
+	struct pmic_mtk_spmi *priv = dev_get_priv(dev);
+	int val;
+
+	if (len != 1)
+		return -EINVAL;
+
+	val = spmi_reg_read(dev->parent, priv->usid, PMIC_PID, reg & REG_MASK);
+	if (val < 0)
+		return val;
+
+	*buff = val;
+
+	return 0;
+}
+
+static struct dm_pmic_ops pmic_mtk_spmi_ops = {
+	.reg_count = pmic_mtk_spmi_reg_count,
+	.read = pmic_mtk_spmi_read,
+	.write = pmic_mtk_spmi_write,
+};
+
+static const struct udevice_id pmic_mtk_spmi_ids[] = {
+	{ .compatible = "mediatek,mt6363" },
+	{ .compatible = "mediatek,mt6373" },
+	{ }
+};
+
+static int pmic_mtk_spmi_probe(struct udevice *dev)
+{
+	struct pmic_mtk_spmi *priv = dev_get_priv(dev);
+	int ret;
+
+	/*
+	 * dev_read_addr() can't be used here because the reg property actually
+	 * contains two discrete values, not a single 64-bit address.
+	 * The address is the first value.
+	 */
+	ret = ofnode_read_u32_index(dev_ofnode(dev), "reg", 0, &priv->usid);
+	if (ret < 0)
+		return -EINVAL;
+
+	debug("usid: %d\n", priv->usid);
+
+	return 0;
+}
+
+U_BOOT_DRIVER(pmic_mtk_spmi) = {
+	.name = "pmic-mtk-spmi",
+	.id = UCLASS_PMIC,
+	.of_match = pmic_mtk_spmi_ids,
+	.bind = dm_scan_fdt_dev,
+	.probe = pmic_mtk_spmi_probe,
+	.ops = &pmic_mtk_spmi_ops,
+	.priv_auto = sizeof(struct pmic_mtk_spmi),
+};

-- 
2.53.0

