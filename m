Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50186606A6A3
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 09:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HhxCOcPF;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=F7/Katwr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 081A440781;
	Fri, 11 Dec 2026 09:57:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vBb5gpmEreIH; Fri, 11 Dec 2026 09:57:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D9F2540872
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983051;
	b=beS5RUrR0mUMoF+HhdNAtC3ka3oFiTj3PFFwFktdeOj2meWlhvsGnkPc2IQisvgCotVo
	 krQpfLP5BHVqgWS0MxHSedUzMs+FLRf3Xtz71L7QBhe99zmJWl+D4PmbS+IJtydYCZCSY
	 cBdGpcioJeDyVdVLwAUZ/zJiHbig15USBlkFk5Lx05ehr9n4gH7clqacLhJKDUF8VFAkg
	 vmw6khdQJXXZDepUSfc/ygkDqo5KnPBXBSEDqlf5Ud7bvkfO3lFIA9v3wpm+TnSp9TwhN
	 kd/il1dzjZ9iTWa8Lfwc0UYJek0spYkOIG11sz79QtiHnO9WzcQVkypm7mIf0XxXVRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5OCSo3pyO6DGZ2PxXGpEI+gnGqvl7F80C/7LQK0e6zg=;
	b=A3y/513ywR2w2YK7nr/cMGu45HMEBAE7CJUbgvYOsmVUG1bMLieYnx0hmzAbSneJIs5N
	 ZETCbI1lBu8CfLkaTUWhv+cVsSL6ygQBT+0z8YCmbnJ6d2qsy/8BwoNy7C+seX8KMOsZ7
	 HU4lTT5pqkc19lNDwIO5frtT1ri0WdFxFiRM1qHAUeEhPl8gVistHCFz5KV9YbjJP8/jZ
	 FfukTyXY69w3PcrzHcDtcbPmtMmybj0AXwR6t4zs0yN/TO/ZpyxVvNlLqbJwa9qyw2zUx
	 X2dufI6aFwzWepasMu5D8HC/pOjW519RMzjPT2ZzvQbhxHQRcaytSGMUYZIctUdzwyw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796983051;
	bh=5OCSo3pyO6DGZ2PxXGpEI+gnGqvl7F80C/7LQK0e6zg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HhxCOcPFvXTCWv6ZNQ9/DdyVgGmMjJzEhrX9xbsCI8NjgrVV99yr4XWklocWVQsrW
	 +fW5ceLdg8YQq+DOg1vN9sR/+Vo5RcPpUAXkytRLHcgvuzFvLHW2+P4a/Fk2gVpQh0
	 d096s+dBxzPEfZVM4tXHSRj+KuTKBj3R9xcRfRb3Qmm3GRFhl+kwOmIzpEQAgwRruc
	 trZBF8YHVnaW+WstbL0rr5/A/cwd0FpERN7cxYj2v8unqEoO70cN27QiO416vEAH9K
	 cYqEe4q1wpPt/XyzBDM0bILWorSewanDwZhrg2NZEVBG0hFYdmE0yWL9Z85X33ZZum
	 P5aA3UP6zELdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9F2540872;
	Fri, 11 Dec 2026 09:57:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F040AF2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:57:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 443EB40180
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:57:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w7RvCsHnspRr for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 09:57:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C175B400BD
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.27.42.1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256
 header.s=smtp-20201208 header.b=F7/Katwr
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C175B400BD
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:57:26 +0000 (UTC)
Received: from localhost.localdomain (unknown [91.160.0.144])
 (Authenticated sender: vjardin@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPSA id 85AC6B0057C;
 Fri, 11 Dec 2026 10:57:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796983044;
 bh=L0bDBG0MNGFv/jvrvRlfpvNKVl636EtxN0tsj9hPvuE=;
 h=From:To:Cc:Subject:Date:From;
 b=F7/KatwrJkdCRv4Fn9nHPQorQ5EG6tRYz947Wmdwpto4dKkaaerl4RCTT5GPKJaoe
 HzFpq0rcEKhqCYhaLloFFl5iyw02dl2AQm+9xjmG0lFPo0ton4c7buIys/Y7cDMvVi
 zqwRSEnLzUKguWFrHKhILPIUutqwsCh0D0OYjCs2OeSSwvbS8bdb5xwdow1Qcom5+f
 t/HiE3Ip9IaGDGmStrwbDT7kAyQive5kxkJByQyu2+O2HDI9wcP3Nw5EnagAr0SfX1
 EDRtFU49ZTUf8IYdfwuPYTv5x8H6WwLRiN8HEAlS+d7BH+KZdlHbNIdxxxtlItnNWH
 7K8RgATSs8n+Q==
From: Vincent Jardin <vjardin@free.fr>
To: u-boot@lists.u-boot-project.org
Cc: Fabio Estevam <festevam@gmail.com>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Vladimir Oltean <vladimir.oltean@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Vincent Jardin <vjardin@free.fr>
Subject: [PATCH] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Date: Fri, 11 Dec 2026 10:57:06 +0100
Message-ID: <20261211095706.3622640-1-vjardin@free.fr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LX2160A muxes its IIC, XSPI, SDHC, UART, IRQ, EVT, EC and USB pads
from fields of the RCW, read-only in RCWSR12..14 and RCWSR27 of DCFG
and changed at runtime through the same fields of the override
registers in its DCSR view, which read 0 until written.

The Linux DTS of the LX2160A, which U-Boot shares through dts/upstream,
drives them with pinctrl-single on the override registers since Linux
commit 8a1365c7bbc1 ("arm64: dts: lx2160a: add pinmux and i2c gpio to
support bus recovery"), so its first pin state clears every other field
of the word: a board whose RCW programs a non-zero pad mux loses those
pads at the first I2C probe.

Linux has now a generic Layerscape driver for these pads, a child of the
DCFG node with the fsl,lx2160a-rcw-pinmux binding, so let's align
with it.

In Linux every change goes through the RCW override of fsl-guts. U-Boot
has no such driver, so the override is done here, in the same way: read
the status register in the CCSR view of DCFG, write the override
register in its DCSR view and wait for the status register to follow.
As with fsl-guts, only the pad-mux fields of each RCWSR can be
overridden.

Signed-off-by: Vincent Jardin <vjardin@free.fr>
Link: https://lore.kernel.org/all/20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr/
Link: https://lore.kernel.org/all/CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com/

---
The Linux binding and driver are applied to the pinctrl tree for v7.5.
The two Linux DTS patches that put the node in fsl-lx216x.dtsi are
pending for the i.MX tree, as v9 of the series:
  https://lore.kernel.org/all/20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr/

U-Boot gets the node with the dts/upstream sync that carries them. Until
then no in-tree device tree has it and no defconfig enables the driver,
so this patch changes nothing for the in-tree boards.

Tested on a Nodebox v3 (LX2160A), with the Linux binding and DTS patches
applied to dts/upstream:
 - the driver binds to pinctrl@12c, and pinmux status decodes the 30
   fields of RCWSR12..14 and RCWSR27
 - the default pin states of the I2C controllers and of FlexSPI go
   through the override: RCWCR12 holds the RCWSR12 value, RCWSR13,
   RCWSR14 and RCWSR27 keep what the RCW selects

 MAINTAINERS                                  |   5 +
 drivers/pinctrl/nxp/Kconfig                  |  10 +
 drivers/pinctrl/nxp/Makefile                 |   1 +
 drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c | 475 +++++++++++++++++++
 4 files changed, 491 insertions(+)
 create mode 100644 drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0e099ab379b..0ce3242ad64 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1381,6 +1381,11 @@ M:	Radu Pirea <radu-nicolae.pirea@oss.nxp.com>
 S:	Maintained
 F:	drivers/net/phy/nxp-c45-tja11xx.c
 
+NXP LAYERSCAPE RCW PAD-MUX DRIVER
+M:	Vincent Jardin <vjardin@free.fr>
+S:	Maintained
+F:	drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c
+
 ONENAND
 #M:	Lukasz Majewski <l.majewski@majess.pl>
 S:	Orphan (Since 2017-01)
diff --git a/drivers/pinctrl/nxp/Kconfig b/drivers/pinctrl/nxp/Kconfig
index b2a19557a27..bcc53689313 100644
--- a/drivers/pinctrl/nxp/Kconfig
+++ b/drivers/pinctrl/nxp/Kconfig
@@ -165,3 +165,13 @@ config PINCTRL_VYBRID
 	  configuration. This driver is different from the linux one,
 	  this is a simple implementation, only parses the 'fsl,pins'
 	  property and configure related registers.
+
+config PINCTRL_LAYERSCAPE_RCW
+	bool "NXP Layerscape RCW pad-mux driver"
+	depends on FSL_LAYERSCAPE && PINMUX
+	help
+	  Say Y here to mux the pads of the Layerscape SoCs at runtime. The
+	  pads are muxed by fields of the RCW: the driver changes it in the
+	  DCSR view of DCFG, reading the fields from the status registers in
+	  its CCSR view. Only the LX2160A is described.
+	  The I2C bus recovery needs it to switch the pads of a bus to GPIO.
diff --git a/drivers/pinctrl/nxp/Makefile b/drivers/pinctrl/nxp/Makefile
index 7f1cc5a182f..50fe056da46 100644
--- a/drivers/pinctrl/nxp/Makefile
+++ b/drivers/pinctrl/nxp/Makefile
@@ -12,3 +12,4 @@ obj-$(CONFIG_PINCTRL_MXS)		+= pinctrl-mxs.o
 obj-$(CONFIG_PINCTRL_VYBRID)		+= pinctrl-vf610.o
 obj-$(CONFIG_PINCTRL_IMXRT)		+= pinctrl-imxrt.o
 obj-$(CONFIG_PINCTRL_IMX_SCMI)		+= pinctrl-imx-scmi.o
+obj-$(CONFIG_PINCTRL_LAYERSCAPE_RCW)	+= pinctrl-layerscape-rcw.o
diff --git a/drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c b/drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c
new file mode 100644
index 00000000000..e5b1f8a6282
--- /dev/null
+++ b/drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c
@@ -0,0 +1,475 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Layerscape pad muxes: fields of the RCW, changed at runtime.
+ *
+ * Same binding and same tables as the Linux driver,
+ * drivers/pinctrl/freescale/pinctrl-layerscape-rcw.c. There the RCW is
+ * overridden through fsl-guts: U-Boot has no such driver, so the override
+ * is done here, in the same way.
+ *
+ * Copyright 2026 Free Mobile - Vincent Jardin
+ */
+
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <dm/pinctrl.h>
+#include <mapmem.h>
+#include <asm/io.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/iopoll.h>
+#include <linux/string.h>
+
+/* RCWSRn and RCWCRn are at the same offset of the two views of DCFG */
+#define RCW_PMUX_RCWSR1		0x100
+#define RCW_PMUX_RCW_WORDS	32
+#define RCW_PMUX_TIMEOUT_US	20
+#define RCW_PMUX_MAX_FUNCS	32
+
+struct rcw_pmux_func {
+	const char *name;
+	u8 val;
+};
+
+struct rcw_pmux_group {
+	const char *name;
+	u8 rcwsr; /* one-based, as in RCWSR12 */
+	u8 shift;
+	u8 width;
+	const struct rcw_pmux_func *funcs;
+	u8 nfuncs;
+};
+
+/* Pad-mux fields of the one-based RCWSRn, the ones that may be overridden */
+struct rcw_pmux_mask {
+	u8 rcwsr;
+	u32 mask;
+};
+
+/*
+ * The pad-mux groups of a SoC, one per field of its RCW, and the pad-mux
+ * fields of each of its RCWSR, which fsl-guts holds in Linux
+ */
+struct rcw_pmux_soc {
+	const struct rcw_pmux_group *groups;
+	unsigned int ngroups;
+	const struct rcw_pmux_mask *masks;
+	unsigned int nmasks;
+};
+
+#define RCW_PMUX_FUNC(_name, _val)	{ .name = _name, .val = _val }
+#define RCW_PMUX_GROUP(_name, _rcwsr, _shift, _width, _funcs)		\
+	{								\
+		.name = _name, .rcwsr = _rcwsr,				\
+		.shift = _shift, .width = _width,			\
+		.funcs = _funcs, .nfuncs = ARRAY_SIZE(_funcs),		\
+	}
+
+/* LX2160A: RCWSR12..14 and RCWSR27 */
+static const struct rcw_pmux_func lx2160a_iic2_funcs[] = {
+	RCW_PMUX_FUNC("i2c", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("flextimer", 2), RCW_PMUX_FUNC("sdhc", 6),
+};
+
+static const struct rcw_pmux_func lx2160a_iic3_funcs[] = {
+	RCW_PMUX_FUNC("i2c", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("can", 2), RCW_PMUX_FUNC("evt", 6),
+};
+
+static const struct rcw_pmux_func lx2160a_iic5_funcs[] = {
+	RCW_PMUX_FUNC("i2c", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("sdhc-clk", 2), RCW_PMUX_FUNC("spi", 3),
+};
+
+static const struct rcw_pmux_func lx2160a_iic6_funcs[] = {
+	RCW_PMUX_FUNC("i2c", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("sdhc-clk", 2),
+};
+
+static const struct rcw_pmux_func lx2160a_xspi1_funcs[] = {
+	RCW_PMUX_FUNC("flexspi", 0), RCW_PMUX_FUNC("gpio", 1),
+};
+
+static const struct rcw_pmux_func lx2160a_sdhc1_base_funcs[] = {
+	RCW_PMUX_FUNC("sdhc", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("spi", 2), RCW_PMUX_FUNC("sdhc-spi", 3),
+	RCW_PMUX_FUNC("sdhc-data4", 4),
+};
+
+static const struct rcw_pmux_func lx2160a_sdhc1_dir_funcs[] = {
+	RCW_PMUX_FUNC("sdhc", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("spi", 3), RCW_PMUX_FUNC("sdhc-data", 4),
+};
+
+static const struct rcw_pmux_func lx2160a_sdhc2_data74_funcs[] = {
+	RCW_PMUX_FUNC("sdhc", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("i2c", 2), RCW_PMUX_FUNC("flexspi", 6),
+};
+
+static const struct rcw_pmux_func lx2160a_sdhc2_base_funcs[] = {
+	RCW_PMUX_FUNC("sdhc", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("spi", 2), RCW_PMUX_FUNC("flexspi", 6),
+};
+
+static const struct rcw_pmux_func lx2160a_uart_funcs[] = {
+	RCW_PMUX_FUNC("uart", 0), RCW_PMUX_FUNC("gpio", 1),
+};
+
+static const struct rcw_pmux_func lx2160a_uart1_rtscts_funcs[] = {
+	RCW_PMUX_FUNC("uart", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("uart3", 2),
+};
+
+static const struct rcw_pmux_func lx2160a_uart2_rtscts_funcs[] = {
+	RCW_PMUX_FUNC("uart", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("uart4", 2),
+};
+
+static const struct rcw_pmux_func lx2160a_irq_funcs[] = {
+	RCW_PMUX_FUNC("irq", 0), RCW_PMUX_FUNC("gpio", 1),
+};
+
+static const struct rcw_pmux_func lx2160a_irq_flextimer_funcs[] = {
+	RCW_PMUX_FUNC("irq", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("flextimer", 2),
+};
+
+static const struct rcw_pmux_func lx2160a_evt_funcs[] = {
+	RCW_PMUX_FUNC("evt", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("flextimer", 2),
+};
+
+static const struct rcw_pmux_func lx2160a_clk_out_funcs[] = {
+	RCW_PMUX_FUNC("clk-out", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("flextimer", 2),
+};
+
+static const struct rcw_pmux_func lx2160a_asleep_funcs[] = {
+	RCW_PMUX_FUNC("asleep", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("evt", 2),
+};
+
+static const struct rcw_pmux_func lx2160a_reset_req_funcs[] = {
+	RCW_PMUX_FUNC("reset-req", 0), RCW_PMUX_FUNC("gpio", 1),
+};
+
+static const struct rcw_pmux_func lx2160a_iic1_funcs[] = {
+	RCW_PMUX_FUNC("i2c", 0), RCW_PMUX_FUNC("gpio", 1),
+};
+
+static const struct rcw_pmux_func lx2160a_ec1_funcs[] = {
+	RCW_PMUX_FUNC("rgmii", 0), RCW_PMUX_FUNC("gpio", 1),
+};
+
+static const struct rcw_pmux_func lx2160a_ec2_funcs[] = {
+	RCW_PMUX_FUNC("rgmii", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("tsec-1588", 2),
+};
+
+static const struct rcw_pmux_func lx2160a_usb_ext_funcs[] = {
+	RCW_PMUX_FUNC("usb", 0), RCW_PMUX_FUNC("gpio", 1),
+};
+
+static const struct rcw_pmux_func lx2160a_gtx_clk_funcs[] = {
+	RCW_PMUX_FUNC("gtx-clk", 0), RCW_PMUX_FUNC("gpio", 1),
+};
+
+static const struct rcw_pmux_func lx2160a_sdhc1_ds_funcs[] = {
+	RCW_PMUX_FUNC("sdhc", 0), RCW_PMUX_FUNC("gpio", 1),
+	RCW_PMUX_FUNC("spi", 2),
+};
+
+static const struct rcw_pmux_group lx2160a_groups[] = {
+	/* RCWSR12 */
+	RCW_PMUX_GROUP("iic2", 12, 0, 3, lx2160a_iic2_funcs),
+	RCW_PMUX_GROUP("iic3", 12, 3, 3, lx2160a_iic3_funcs),
+	RCW_PMUX_GROUP("iic4", 12, 6, 3, lx2160a_iic3_funcs),
+	RCW_PMUX_GROUP("iic5", 12, 9, 3, lx2160a_iic5_funcs),
+	RCW_PMUX_GROUP("iic6", 12, 12, 3, lx2160a_iic6_funcs),
+	RCW_PMUX_GROUP("xspi1-data74", 12, 15, 3, lx2160a_xspi1_funcs),
+	RCW_PMUX_GROUP("xspi1-data30", 12, 18, 3, lx2160a_xspi1_funcs),
+	RCW_PMUX_GROUP("xspi1-base", 12, 21, 3, lx2160a_xspi1_funcs),
+	RCW_PMUX_GROUP("sdhc1-base", 12, 24, 3, lx2160a_sdhc1_base_funcs),
+	RCW_PMUX_GROUP("sdhc1-dir", 12, 27, 3, lx2160a_sdhc1_dir_funcs),
+	/* RCWSR13 */
+	RCW_PMUX_GROUP("sdhc2-data74", 13, 0, 3, lx2160a_sdhc2_data74_funcs),
+	RCW_PMUX_GROUP("sdhc2-base", 13, 3, 3, lx2160a_sdhc2_base_funcs),
+	RCW_PMUX_GROUP("uart1-soutsin", 13, 6, 3, lx2160a_uart_funcs),
+	RCW_PMUX_GROUP("uart1-rtscts", 13, 9, 3, lx2160a_uart1_rtscts_funcs),
+	RCW_PMUX_GROUP("uart2-soutsin", 13, 12, 3, lx2160a_uart_funcs),
+	RCW_PMUX_GROUP("uart2-rtscts", 13, 15, 3, lx2160a_uart2_rtscts_funcs),
+	RCW_PMUX_GROUP("irq11-8", 13, 18, 3, lx2160a_irq_funcs),
+	RCW_PMUX_GROUP("irq7-4", 13, 21, 3, lx2160a_irq_flextimer_funcs),
+	RCW_PMUX_GROUP("irq3-0", 13, 24, 3, lx2160a_irq_flextimer_funcs),
+	RCW_PMUX_GROUP("evt4-3", 13, 27, 3, lx2160a_evt_funcs),
+	/* RCWSR14 */
+	RCW_PMUX_GROUP("evt2-0", 14, 0, 3, lx2160a_evt_funcs),
+	RCW_PMUX_GROUP("clk-out", 14, 3, 3, lx2160a_clk_out_funcs),
+	RCW_PMUX_GROUP("asleep", 14, 6, 3, lx2160a_asleep_funcs),
+	RCW_PMUX_GROUP("reset-req", 14, 9, 1, lx2160a_reset_req_funcs),
+	RCW_PMUX_GROUP("iic1", 14, 10, 1, lx2160a_iic1_funcs),
+	/* RCWSR27 */
+	RCW_PMUX_GROUP("ec1", 27, 0, 2, lx2160a_ec1_funcs),
+	RCW_PMUX_GROUP("ec2", 27, 2, 2, lx2160a_ec2_funcs),
+	RCW_PMUX_GROUP("usb-ext", 27, 4, 1, lx2160a_usb_ext_funcs),
+	RCW_PMUX_GROUP("gtx-clk", 27, 5, 1, lx2160a_gtx_clk_funcs),
+	RCW_PMUX_GROUP("sdhc1-ds", 27, 6, 2, lx2160a_sdhc1_ds_funcs),
+};
+
+static const struct rcw_pmux_mask lx2160a_masks[] = {
+	/* IIC2..SDHC1_DIR */
+	{ .rcwsr = 12, .mask = GENMASK(29, 0) },
+	/* SDHC2_DAT74..EVT43 */
+	{ .rcwsr = 13, .mask = GENMASK(29, 0) },
+	/* EVT20..IIC1 */
+	{ .rcwsr = 14, .mask = GENMASK(10, 0) },
+	/* EC1, EC2, USB_EXT, GTX_CLK, SDHC1_DS */
+	{ .rcwsr = 27, .mask = GENMASK(7, 0) },
+};
+
+static const struct rcw_pmux_soc lx2160a_soc = {
+	.groups = lx2160a_groups,
+	.ngroups = ARRAY_SIZE(lx2160a_groups),
+	.masks = lx2160a_masks,
+	.nmasks = ARRAY_SIZE(lx2160a_masks),
+};
+
+struct rcw_pmux {
+	const struct rcw_pmux_soc *soc;
+	void __iomem *rcwsr; /* CCSR view of DCFG: the status registers */
+	void __iomem *rcwcr; /* DCSR view of DCFG: the override registers */
+	const char *funcs[RCW_PMUX_MAX_FUNCS];
+	unsigned int nfuncs;
+};
+
+static u32 rcw_pmux_group_mask(const struct rcw_pmux_group *group)
+{
+	return GENMASK(group->shift + group->width - 1, group->shift);
+}
+
+static const struct rcw_pmux_func *
+rcw_pmux_find_func(const struct rcw_pmux_group *group, const char *name)
+{
+	unsigned int i;
+
+	for (i = 0; i < group->nfuncs; i++) {
+		if (!strcmp(group->funcs[i].name, name))
+			return &group->funcs[i];
+	}
+
+	return NULL;
+}
+
+static u32 rcw_pmux_offset(unsigned int rcwsr)
+{
+	return RCW_PMUX_RCWSR1 + (rcwsr - 1) * 4;
+}
+
+/* The pad-mux fields of RCWSRn, 0 when it holds none on this SoC */
+static u32 rcw_pmux_fields(const struct rcw_pmux_soc *soc, unsigned int rcwsr)
+{
+	unsigned int i;
+
+	for (i = 0; i < soc->nmasks; i++) {
+		if (soc->masks[i].rcwsr == rcwsr)
+			return soc->masks[i].mask;
+	}
+
+	return 0;
+}
+
+/* The pad-mux fields of a RCW status register, as fsl_guts_pmux_read() */
+static u32 rcw_pmux_read(struct rcw_pmux *pmux, unsigned int rcwsr)
+{
+	return readl(pmux->rcwsr + rcw_pmux_offset(rcwsr)) &
+	       rcw_pmux_fields(pmux->soc, rcwsr);
+}
+
+/*
+ * Override pad-mux fields of the RCW, as fsl_guts_pmux_override() does in
+ * Linux. Only the pad-mux fields that the SoC lists can be changed. The
+ * fields outside @mask keep the value the status register shows: the
+ * override register reads 0 until written. It is written and the status
+ * register polled until it shows the result.
+ */
+static int rcw_pmux_override(struct udevice *dev, unsigned int rcwsr, u32 val,
+			     u32 mask)
+{
+	struct rcw_pmux *pmux = dev_get_priv(dev);
+	u32 off = rcw_pmux_offset(rcwsr);
+	u32 rcwcr, cur;
+	int ret;
+
+	if (!mask || (mask & ~rcw_pmux_fields(pmux->soc, rcwsr))) {
+		dev_err(dev, "RCWSR%u: 0x%08x is not made of pad-mux fields\n",
+			rcwsr, mask);
+		return -EINVAL;
+	}
+
+	rcwcr = readl(pmux->rcwsr + off) & ~mask;
+	rcwcr |= val & mask;
+	writel(rcwcr, pmux->rcwcr + off);
+
+	ret = readl_poll_timeout(pmux->rcwsr + off, cur, cur == rcwcr,
+				 RCW_PMUX_TIMEOUT_US);
+	if (ret)
+		dev_err(dev, "RCWSR%u reads 0x%08x after the override 0x%08x\n",
+			rcwsr, cur, rcwcr);
+
+	return ret;
+}
+
+/* A group is one field of the RCW: it is the pin of the pinctrl uclass */
+static int rcw_pmux_get_pins_count(struct udevice *dev)
+{
+	struct rcw_pmux *pmux = dev_get_priv(dev);
+
+	return pmux->soc->ngroups;
+}
+
+static const char *rcw_pmux_get_pin_name(struct udevice *dev,
+					 unsigned int selector)
+{
+	struct rcw_pmux *pmux = dev_get_priv(dev);
+
+	return pmux->soc->groups[selector].name;
+}
+
+static int rcw_pmux_get_functions_count(struct udevice *dev)
+{
+	struct rcw_pmux *pmux = dev_get_priv(dev);
+
+	return pmux->nfuncs;
+}
+
+static const char *rcw_pmux_get_function_name(struct udevice *dev,
+					      unsigned int selector)
+{
+	struct rcw_pmux *pmux = dev_get_priv(dev);
+
+	return pmux->funcs[selector];
+}
+
+static int rcw_pmux_group_set(struct udevice *dev, unsigned int gsel,
+			      unsigned int fsel)
+{
+	struct rcw_pmux *pmux = dev_get_priv(dev);
+	const struct rcw_pmux_group *group = &pmux->soc->groups[gsel];
+	const char *name = pmux->funcs[fsel];
+	const struct rcw_pmux_func *mux;
+	u32 mask;
+
+	mux = rcw_pmux_find_func(group, name);
+	if (!mux) {
+		dev_err(dev, "%s has no %s function\n", group->name, name);
+		return -EINVAL;
+	}
+
+	mask = rcw_pmux_group_mask(group);
+
+	return rcw_pmux_override(dev, group->rcwsr, field_prep(mask, mux->val),
+				 mask);
+}
+
+static int rcw_pmux_get_pin_muxing(struct udevice *dev, unsigned int selector,
+				   char *buf, int size)
+{
+	struct rcw_pmux *pmux = dev_get_priv(dev);
+	const struct rcw_pmux_group *group = &pmux->soc->groups[selector];
+	unsigned int i;
+	u32 val;
+
+	val = field_get(rcw_pmux_group_mask(group),
+			rcw_pmux_read(pmux, group->rcwsr));
+	for (i = 0; i < group->nfuncs; i++) {
+		if (group->funcs[i].val == val) {
+			snprintf(buf, size, "%s", group->funcs[i].name);
+			return 0;
+		}
+	}
+	snprintf(buf, size, "0x%x", val);
+
+	return 0;
+}
+
+static const struct pinctrl_ops rcw_pmux_ops = {
+	.get_pins_count = rcw_pmux_get_pins_count,
+	.get_pin_name = rcw_pmux_get_pin_name,
+	.get_groups_count = rcw_pmux_get_pins_count,
+	.get_group_name = rcw_pmux_get_pin_name,
+	.get_functions_count = rcw_pmux_get_functions_count,
+	.get_function_name = rcw_pmux_get_function_name,
+	.pinmux_group_set = rcw_pmux_group_set,
+	.get_pin_muxing = rcw_pmux_get_pin_muxing,
+	.set_state = pinctrl_generic_set_state,
+};
+
+/* The functions of the SoC, each one once, in the order of its groups */
+static int rcw_pmux_add_functions(struct rcw_pmux *pmux)
+{
+	const struct rcw_pmux_soc *soc = pmux->soc;
+	const struct rcw_pmux_group *group;
+	unsigned int i, j, k;
+
+	for (i = 0; i < soc->ngroups; i++) {
+		group = &soc->groups[i];
+		for (j = 0; j < group->nfuncs; j++) {
+			const char *name = group->funcs[j].name;
+
+			/* already added from an earlier group? */
+			for (k = 0; k < i; k++) {
+				if (rcw_pmux_find_func(&soc->groups[k], name))
+					break;
+			}
+			if (k < i)
+				continue;
+
+			if (pmux->nfuncs == RCW_PMUX_MAX_FUNCS)
+				return -ENOSPC;
+			pmux->funcs[pmux->nfuncs++] = name;
+		}
+	}
+
+	return 0;
+}
+
+static int rcw_pmux_probe(struct udevice *dev)
+{
+	struct rcw_pmux *pmux = dev_get_priv(dev);
+	struct udevice *dcfg = dev_get_parent(dev);
+	fdt_size_t len = RCW_PMUX_RCWSR1 + RCW_PMUX_RCW_WORDS * 4;
+	fdt_addr_t ccsr, dcsr;
+
+	pmux->soc = (const struct rcw_pmux_soc *)dev_get_driver_data(dev);
+	if (!pmux->soc)
+		return -ENODEV;
+
+	/* As for fsl-guts in Linux: the CCSR, then the DCSR view of DCFG */
+	ccsr = dev_read_addr_index(dcfg, 0);
+	dcsr = dev_read_addr_index(dcfg, 1);
+	if (ccsr == FDT_ADDR_T_NONE || dcsr == FDT_ADDR_T_NONE) {
+		dev_err(dev, "the dcfg node needs its DCSR reg\n");
+		return -ENODEV;
+	}
+
+	pmux->rcwsr = map_physmem(ccsr, len, MAP_NOCACHE);
+	pmux->rcwcr = map_physmem(dcsr, len, MAP_NOCACHE);
+	if (!pmux->rcwsr || !pmux->rcwcr)
+		return -ENOMEM;
+
+	return rcw_pmux_add_functions(pmux);
+}
+
+static const struct udevice_id rcw_pmux_ids[] = {
+	{ .compatible = "fsl,lx2160a-rcw-pinmux", .data = (ulong)&lx2160a_soc },
+	{ }
+};
+
+U_BOOT_DRIVER(layerscape_rcw_pinmux) = {
+	.name = "layerscape-rcw-pinmux",
+	.id = UCLASS_PINCTRL,
+	.of_match = rcw_pmux_ids,
+	.priv_auto = sizeof(struct rcw_pmux),
+	.ops = &rcw_pmux_ops,
+	.probe = rcw_pmux_probe,
+};
---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
branch: for-upstream/layerscape-rcw-pinmux-v1

-- 
2.43.0

