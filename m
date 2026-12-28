Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FECF606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=In/hvILn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F26E840598;
	Mon, 28 Dec 2026 18:55:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pea32YX_3CLi; Mon, 28 Dec 2026 18:55:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F3D0A40540
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798484100;
	b=gYIZf8Ly3Yj1+8Kcx3kfYz2olbygCM6csEhJR0eMe8T+wajDZr5B5Oj4R2Adx8gjU6mW
	 Ly2CKdU59PlHMwpap1rhczmzw30RUV5TTr1t42sFHkVrio35wKA6A/ZkFlZSXyWElo7n1
	 ns9Z7VFqR4Bs/EQYfCOx4KyGr0mcCDTmR4AiDCkw2Nlceql4VreWOFDnmPS4gf9PYf2Aa
	 5l4UHRPT8GbF77T52KEytaNlFhi0v6V3PU5HQ/Ys2Vg8CZy7TemwtNC54dtUtPA9Dvhvn
	 yPGuVKhtFa0VqSwSHVQPBrmiK+AYox1lLakfIv+3T8fwtG2ET4iGm8cTtb2owBSMPmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798484100;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sHjwE+fV0ZqAo0XahDsEY5khiKhjoz0aoMvx6XNXj60=;
	b=rR6nVPQ1IeOgDaxYV3ATE/E0urkH9d9f+Uvxtztr6iI/AEvQfmWBkla+3cm0/HhP6qdd
	 HFy6x1c8aLEpgLc8ObhIPndEz/Aza8Ke1XibdtJUM4qpt6xa/0mW6/XPgop5tLmm+siNy
	 +ZrwzMdjK8qwmGRY9ZpaqmqXd+w1EbKNd3rGN3YTNdRNN+N6b56HdSP0e89zg4oetjzfq
	 N2iMwsIObS2lVX/TN8EIXh3NoW6cR2G1fO4/lJWOr0seh+0EvpyjUOMK2HMpNQMZtNhkB
	 lG6x+zt84BtuL310KtdUXixRxd4Gkt5ktXrU5ZivPMM//adl7SK0/dh0tdfhl92n+pA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798484100;
	bh=sHjwE+fV0ZqAo0XahDsEY5khiKhjoz0aoMvx6XNXj60=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=In/hvILnrF7yyEH/cL6I0jA1hlKf/pQHA5m9bcHF5j5GLFPwtmhS56gudJc7eG59p
	 WBMwx7pdDIHOBGWPGgbmtt894HD/ldpB7krH1IN9HLXEUFqxy0twH64HJAcErGmiuv
	 cmUhVhH0IGgGB7y99GOetGqOlIpX5RvoAhvKI/mdlg3nOwY9pgf0MxK1m5BsGmUWQs
	 hfDJ5hpm8tNDcIOMljEag79+Q+63xQ36mMtJ5PQWI2R0Cg85T/O73IUfkhmZk05wPL
	 SUvLvQevff1hGLQ5Aw4PaoRvlTw+pZ/YyXTg+0f23O+veqUQMNurCk1KB1eCA4Fv5Q
	 m3Vd2ZL44eWaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3D0A40540;
	Mon, 28 Dec 2026 18:54:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F18C143
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:54:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D789640152
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:54:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rkOApyEvXU0t for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:54:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 110D640149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 110D640149
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:54:58 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.3)
 (envelope-from <daniel@makrotopia.org>) id 1xiFrs-000000004Ik-2pOC;
 Mon, 28 Dec 2026 18:54:48 +0000
Date: Mon, 28 Dec 2026 18:54:45 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Tom Rini <trini@konsulko.com>, Daniel Golle <daniel@makrotopia.org>,
 Sam Shih <sam.shih@mediatek.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Alexey Charkov <alchark@flipper.net>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, openwrt-devel@lists.openwrt.org
Subject: [PATCH v2 2/7] bootstd: openwrt: Add a bootmeth for OpenWrt FIT images
Message-ID: <7f7fb54f665ff8d9f981cda5743e1b845f0855fa.1798086514.git.daniel@makrotopia.org>
References: <cover.1798086514.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cover.1798086514.git.daniel@makrotopia.org>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OpenWrt firmware is a FIT written straight to a partition, with no
filesystem around it. The FIT holds the kernel and the devicetree and
usually also the root filesystem, as a loadable of type filesystem which
Linux maps from storage.

Add a bootmeth which finds such images on the partitions of any block
device. It reads the FIT metadata through imagemap and accepts a
partition when fit_check_format() does. The partition label is shown as
the file name of the bootflow. Booting follows in a separate patch.

The bootmeth is enabled by default on sandbox, so that every sandbox
build with FIT and imagemap runs its tests.

The metadata of a FIT with embedded data cannot be told apart from its
data before it has been read, so such an image is read in full during
the scan. Images with external data avoid that.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2: enable the bootmeth by default on sandbox

 MAINTAINERS             |   6 ++
 boot/Kconfig            |  11 ++++
 boot/Makefile           |   1 +
 boot/bootmeth_openwrt.c | 132 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 150 insertions(+)
 create mode 100644 boot/bootmeth_openwrt.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 3fc67d4fc6d..3e8c2fa09a7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -876,6 +876,12 @@ F:	boot/bootmeth_android.c
 F:	boot/bootmeth_android.h
 F:	doc/develop/bootstd/android.rst
 
+BOOTMETH_OPENWRT
+M:	Daniel Golle <daniel@makrotopia.org>
+L:	openwrt-devel@lists.openwrt.org
+S:	Maintained
+F:	boot/bootmeth_openwrt.c
+
 BTRFS
 M:	Marek Behún <kabel@kernel.org>
 R:	Qu Wenruo <wqu@suse.com>
diff --git a/boot/Kconfig b/boot/Kconfig
index d188505ba02..ea8751f7606 100644
--- a/boot/Kconfig
+++ b/boot/Kconfig
@@ -730,6 +730,17 @@ config BOOTMETH_EFI_BOOTMGR
 	  the EFI binary to be launched is determined. To set the EFI variables
 	  use the eficonfig command.
 
+config BOOTMETH_OPENWRT
+	bool "Bootdev support for OpenWrt"
+	depends on FIT && IMAGEMAP
+	default y if SANDBOX
+	help
+	  Enables support for booting OpenWrt firmware images. Such an image
+	  is a FIT written directly to a partition of a block device, with no
+	  filesystem around it. Only the kernel and device tree are read from
+	  storage; a root filesystem contained in the FIT stays where it is
+	  and is mapped from there by Linux.
+
 config BOOTMETH_QFW
 	bool "Boot method using QEMU parameters"
 	depends on QFW
diff --git a/boot/Makefile b/boot/Makefile
index f2cbda176a0..b531872bbd5 100644
--- a/boot/Makefile
+++ b/boot/Makefile
@@ -34,6 +34,7 @@ obj-$(CONFIG_$(PHASE_)BOOTMETH_EXTLINUX_PXE) += bootmeth_pxe.o
 obj-$(CONFIG_$(PHASE_)BOOTMETH_BLS) += bootmeth_bls.o
 obj-$(CONFIG_$(PHASE_)BOOTMETH_EFILOADER) += bootmeth_efi.o
 obj-$(CONFIG_$(PHASE_)BOOTMETH_CROS) += bootm.o bootm_os.o bootmeth_cros.o
+obj-$(CONFIG_$(PHASE_)BOOTMETH_OPENWRT) += bootm.o bootm_os.o bootmeth_openwrt.o
 obj-$(CONFIG_$(PHASE_)BOOTMETH_QFW) += bootmeth_qfw.o
 obj-$(CONFIG_$(PHASE_)BOOTMETH_RAUC) += bootmeth_rauc.o
 obj-$(CONFIG_$(PHASE_)BOOTMETH_SANDBOX) += bootmeth_sandbox.o
diff --git a/boot/bootmeth_openwrt.c b/boot/bootmeth_openwrt.c
new file mode 100644
index 00000000000..fc00dd3adfd
--- /dev/null
+++ b/boot/bootmeth_openwrt.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Bootmethod for OpenWrt
+ *
+ * Copyright (C) 2026 Daniel Golle <daniel@makrotopia.org>
+ */
+
+#define LOG_CATEGORY UCLASS_BOOTSTD
+
+#include <blk.h>
+#include <bootdev.h>
+#include <bootflow.h>
+#include <bootmeth.h>
+#include <dm.h>
+#include <image.h>
+#include <imagemap.h>
+#include <malloc.h>
+#include <part.h>
+#include <linux/err.h>
+#include <linux/libfdt.h>
+
+/**
+ * openwrt_map_fit() - Map the FIT metadata of a partition
+ *
+ * Maps the device tree structure of the FIT, without any external image
+ * data, and checks that it is a usable FIT.
+ *
+ * @imdev:	imagemap device covering the partition
+ * @fitp:	on success, the mapped FIT
+ * Return: 0 on success, -ENOENT if the partition holds no FIT, other
+ *	negative errno on a read failure
+ */
+static int openwrt_map_fit(struct udevice *imdev, const void **fitp)
+{
+	const void *fit;
+	ulong size;
+
+	fit = imagemap_map(imdev, 0, sizeof(struct fdt_header));
+	if (IS_ERR(fit))
+		return PTR_ERR(fit);
+	if (fdt_check_header(fit))
+		return -ENOENT;
+
+	size = fdt_totalsize(fit);
+	fit = imagemap_map(imdev, 0, size);
+	if (IS_ERR(fit))
+		return PTR_ERR(fit);
+	if (fit_check_format(fit, size))
+		return -ENOENT;
+
+	*fitp = fit;
+
+	return 0;
+}
+
+static int openwrt_check(struct udevice *dev, struct bootflow_iter *iter)
+{
+	if (bootflow_iter_check_blk(iter))
+		return log_msg_ret("blk", -EOPNOTSUPP);
+
+	return 0;
+}
+
+static int openwrt_read_bootflow(struct udevice *dev, struct bootflow *bflow)
+{
+	struct blk_desc *desc = dev_get_uclass_plat(bflow->blk);
+	struct disk_partition info;
+	struct udevice *imdev;
+	const void *fit;
+	int ret;
+
+	/* A FIT written to an unpartitioned device is not supported */
+	if (!bflow->part)
+		return -ENOENT;
+
+	ret = part_get_info(desc, bflow->part, &info);
+	if (ret)
+		return log_msg_ret("part", ret);
+
+	ret = imagemap_create(bflow->blk, NULL, bflow->part, &imdev);
+	if (ret)
+		return log_msg_ret("im", ret);
+
+	ret = openwrt_map_fit(imdev, &fit);
+	imagemap_cleanup(imdev);
+	if (ret)
+		return ret;
+
+	if (*info.name) {
+		bflow->fname = strdup((char *)info.name);
+		if (!bflow->fname)
+			return log_msg_ret("name", -ENOMEM);
+	}
+
+	bflow->state = BOOTFLOWST_READY;
+
+	return 0;
+}
+
+static int openwrt_boot(struct udevice *dev, struct bootflow *bflow)
+{
+	return -ENOSYS;
+}
+
+static int openwrt_bootmeth_bind(struct udevice *dev)
+{
+	struct bootmeth_uc_plat *plat = dev_get_uclass_plat(dev);
+
+	plat->desc = "OpenWrt";
+	plat->flags = BOOTMETHF_ANY_PART;
+
+	return 0;
+}
+
+static struct bootmeth_ops openwrt_bootmeth_ops = {
+	.check = openwrt_check,
+	.read_bootflow = openwrt_read_bootflow,
+	.boot = openwrt_boot,
+};
+
+static const struct udevice_id openwrt_bootmeth_ids[] = {
+	{ .compatible = "u-boot,openwrt" },
+	{}
+};
+
+U_BOOT_DRIVER(bootmeth_openwrt) = {
+	.name = "bootmeth_openwrt",
+	.id = UCLASS_BOOTMETH,
+	.of_match = openwrt_bootmeth_ids,
+	.ops = &openwrt_bootmeth_ops,
+	.bind = openwrt_bootmeth_bind,
+};
-- 
2.56.1
