Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3C8606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F3XvJTrp;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Bt5bd7oQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0177B40D97;
	Wed, 16 Dec 2026 11:48:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xoPL4wDqYOrb; Wed, 16 Dec 2026 11:48:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 20F4A40DB1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797421728;
	b=ctk60xJI24uhnIOca+K5HwjmvKrbWmeMUSvJq8+8QKFZ6HU6G3mNI/SRPJmzuATt/3kz
	 SL4GRCMOksLZHXy0SYwJL5g6ZFy/bumAJOpbZYrdwzb0Y0f5MZHY8XP9S7igMkOm3YbXo
	 XyyS9PkFGZEdCaKwBICaS9/rdIcFkzal4OpB2FddqazqC+b1c0tZlJ0KHJ+hlzxTiQiNk
	 kZ8GM2B3U4tErUTxwz748IdTAZugwGlWin3wdvRXQZ6MYPlnwq4xWpuDbUOi0jp/HnGTd
	 oWxlFmolPnO+9+Yzx+vIbFgSrX9j+FdlMVk6vH8QQ3HZBFsOElyeHa9fMp/jigKQr5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797421728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=c6kt38tJcvYv3naKxkF+QFny6iGgTtN7BzEEFFDTDbg=;
	b=VaiwAjuQUhynm4snaDJZNPDiE6jFCVwFwc1Bu+8QIoIbp0By319WUQJrV2ZB/hDuLm/X
	 ZxCjbgEMKI4WJXP8l5NHTjT2O7NPeleH2RES2SpAK5+V4AbsICn0Ssixsnj8ITdCBWIw0
	 xbpsrLy7aSigLFQE1Pv+KramvgUe13XTkxOCYFLwAWPwefx1zyrHapVLDjFZHvEitFhWe
	 /69aLZOatIM6Jt5HlRFmqxAMXEiwybXkqPu5ZRbLeNy6+facP985AL7o0EqbTRovP+pnT
	 /GWMQu3QWF0Moe80K+SCvajS75eNtjhTSd4LlIFM8q7DKVXrzQ4YUqGEPorkKkA8MEw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797421728;
	bh=c6kt38tJcvYv3naKxkF+QFny6iGgTtN7BzEEFFDTDbg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F3XvJTrpxX6KBkp7qCBRg3GnC6Vjrs817rE7kgI9dos0NQ+a6EUd+rhg7L/++bDtF
	 ySEYqAI38JyDSGZ9iFTVfmRnbRW3YQvlUXg+xlW6oa2ibiFAMjV3B3nqTqUEjjDfbe
	 GXcbjpg9yTaYa9VDpZ9HlFXOxEFqllMe+xk1QoODjeXtJbz1LIIie76hbi/LmKAvL9
	 N8WMMnD1N1xOJJoKwc5Fojm2M8r5ihReUjnvdLg/5pe7RWXBO53+10FMW4MA4fgZtJ
	 2GHaOICUoYdz09F+S1GDWQLv5EkkrdbIDYz9/9VaV4gJd22mQcX2XOxenu2ylTqNMY
	 g8mljWOF38kxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 20F4A40DB1;
	Wed, 16 Dec 2026 11:48:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E7250364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:48:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 744A582206
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:48:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6HyTpetPnuin for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 11:48:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 71A98821D4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=Bt5bd7oQ
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 71A98821D4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797421719;
 bh=ZVDAADhs7mSMBvHlVZ60QEUqwEElFJZOaJ9/GjncJOg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Bt5bd7oQ4UJWGOtTtRI8Eo95PZcMqjRv+Br0HRYN4c5tifCyGyb6Ln+Z1bZ4pY5ru
 P1ae4kk82ZzVy+MeEahPB1C/HZkluuPhGGSW5aCG4LTmOD2eTZcanUdLalXvvQaouB
 SuhONuwZsBiGzgDkrf/lzOuAs/aL9PCH+L5pfRkkRtQcYwoiRWf8wYU8wrSu3L174T
 hh6AEssl97yymnz27ZryRT6VAcCD/wgdMGyHfGIWAcINxRjXRtO3QD45WjUWtkx+au
 dD8ZOWrqnwakk7z9GmlLPtP7fLJK2nBi2oA8lzijpW5DG/9AHJvcZYxJj5Qzgh9ucR
 pFnP98UQ85YEA==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id E62BB17E0A68;
 Wed, 16 Dec 2026 12:48:38 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Wed, 16 Dec 2026 12:48:30 +0100
Subject: [PATCH v3 2/2] drivers: power: pmic: add driver for MediaTek PMICs
 over SPMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mt8196-spmi-v3-2-6d8c38ae3c6b@collabora.com>
References: <20261216-mt8196-spmi-v3-0-6d8c38ae3c6b@collabora.com>
In-Reply-To: <20261216-mt8196-spmi-v3-0-6d8c38ae3c6b@collabora.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4210;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=ZVDAADhs7mSMBvHlVZ60QEUqwEElFJZOaJ9/GjncJOg=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrInqUwDWlNnOguIwl/CL6EXwJ39B8tQLATpE65
 HB7cyHUFDKJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayJ6lAAKCRDT67WWa7mR
 lsPmD/sGdAc54I43ykyDdpocq9F43uknhSSL4KFdV9Tycr+LJs1NDSFc+kwrrd8RDyo8TgvRvH2
 PBGYywxt4m//UvfM3XfwW4SLsVO4QCrLbP2oNU19aznOkZGw6CPt/FvChzzajyivGPfoGcjnN6z
 uVrboXn0b8ya5JKuGyEzqYCpSOeqptgj1ToJWZiFa4HU7ZPSdmcTPc5c05OqP8Yhs49MjNZA186
 R5eRTEM+r1kuJnXYnCegy+bYOjV+FRweMe4gRLDhGEhGAYizXFO9tXPXMLGuPmWSJOF99WCf/NF
 HwZjsOFtX9nJLxp6L7JxbpPR5+GZ2EcTPpJS6GajfG/4+qQvW4d2JDGnfkt8U2i+PjLaQllls2p
 vfRv89a68fvcgHVHM5olO+zTLKvm7BeX74+kZKbzfnPll+oNyzeZiAuHWkTD/YZd+fdwHu5YL78
 5XaoDsrwtnYo7PECMG1SEmits12GvwzQnFgZraxiJ0jGCcNTcnGRNm/iWlvmyfk3/vYHHXchtXz
 3HfSwaLVw+rfKvJmMlZ1IJ1IVPr/KGRqFNUP5c4z/d2wTr83ZbkT2ORyhbDXNr5xB/pVt1xY23a
 +XccAJc8I21qCXAU9+E8/F2Gu+scAAHcWyiU0p9gEt1Gj3v3bF+F2G6D8oHnzvG/2RYEJsFS1dg
 5GisKSrTH89WanA==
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
 drivers/power/pmic/mtk-spmi.c | 92 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 100 insertions(+)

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
index 00000000000..1290c5ace48
--- /dev/null
+++ b/drivers/power/pmic/mtk-spmi.c
@@ -0,0 +1,92 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * MediaTek generic PMIC driver
+ *
+ * (C) Copyright 2015 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>
+ * (C) Copyright 2026 Collabora Ltd
+ * Author: Arnaud Ferraris <arnaud.ferraris@collabora.com>
+ */
+#include <dm.h>
+#include <dm/device_compat.h>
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
+static const struct dm_pmic_ops pmic_mtk_spmi_ops = {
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
+		return ret;
+
+	dev_dbg(dev, "usid: %d\n", priv->usid);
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

