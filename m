Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B8B606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 23:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n0GEkTLG;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=dEbkM+LF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C523080C76;
	Mon, 14 Dec 2026 23:19:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ohUj-H_dF0EY; Mon, 14 Dec 2026 23:19:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4DEA280D47
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797290378;
	b=b6Sq20BgqDMeQd/lIRjv9c3G7O6qqnADwjkh7ZrTmjc2+pedzOp01YMy+k574QCySvZ1
	 WJQ6jSGhiVAJOokKZqbbeus27nnArxNaEIvS1f1Z9+eBQ0xY0NDkBVQ8sShU89j2crkA0
	 iu75gju5yxK+nyMWPcmOI6WGiQufNTazFoKWDzeGO9z5NSkADj2h4WQV3IOrtKOFGK1v7
	 J7u+7WXLs7D6G7jcP6QvKZ+L4g4GY6oLmlJ9lyy6v5LCl2Mbfzu94GTqB0KG+hXhkjG+R
	 cjo4keAryXrIA+e5i9qjLcJ835ww4bkv4H85d4skaHJHDOblJnw11nFaDpZ5rqIGkXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797290378;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9LBWFg6DGOElYxr7oeDfYWQgLg+GbzMrfbSFuSSewrI=;
	b=jp3KJSNRCX0zdZvfIAne+Hu0qG1nbWJUlI+Dcp1tXDZBIQV2jc9KTydOOxG5yeiU5hwZ
	 mwWwl0C289OPouwS1xDgth7wD+nSN7UEtweGzQiVUU6F1683ExMgaWWU2cd4d9W1UWWPF
	 C62foZ7fksDX0GiNA3qtAwXwD0GBf7Qmvhf4Bb4PjiGrbQ8dKxSCq5tFOE6u2xodfVtZA
	 p46c87fkiSrc/WdFVZztdC3/csdGxDFxbmnK4pcE/Yec0a9xxaybisDWhFIDmm9gw7AVI
	 GZSVuJQd2MEgMk90s+02o4MNzYLtzyOBJoDbHLNSBCSvDtLfLaK+MSwzGHLLLYbXI4g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=dEbkM+LF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797290378;
	bh=9LBWFg6DGOElYxr7oeDfYWQgLg+GbzMrfbSFuSSewrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n0GEkTLGFGgSnOio8BAd/uXcTJYd4LWYqWzmg7choJKJ4UjqrEAoAiLNNKy3GLEKy
	 Z+2DZQanm7ocBs8Rcxh0qjunJGaCG72C+ZNvP5HRJNrZoIG2P7TfbZ7Tkbh5Eu1dQZ
	 ccgFgE5AjzvAxe1vJNhEey5J7Dhsj2pB8XxP8/wo4Z0IV5/Ol0u/gfuWoCUtLNsqrs
	 Nr1FzCFqFJBiHaQXtDCi5hQ1WclrXKfkFQrOPPCMU3tsSBHz/JVm5kxuuNHdE5vaE7
	 5siuY/lCyaQ/1lWT5ZEIIVjCGhBCjlM/sTWvTvV+R5noxxsehESvKX6xapBdWXY/cG
	 3YNVuET4ZZIdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DEA280D47;
	Mon, 14 Dec 2026 23:19:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B6C5625C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:19:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A886C80D47
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:19:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T4_j_omV0y-Q for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 23:19:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0C39080C76
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::10"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr
 header.a=rsa-sha256 header.s=smtp-20201208 header.b=dEbkM+LF
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0C39080C76
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:19:34 +0000 (UTC)
Received: from localhost.localdomain (unknown [91.160.0.144])
 (Authenticated sender: vjardin@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPSA id 60DCDB00565;
 Tue, 15 Dec 2026 00:19:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797290373;
 bh=z/U9FlX57XOh8pyqeR581uBxYWdenDDMTimG7w5kUhc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=dEbkM+LFxXXbL4zXTiqFv8DS+YsQPN1c/IF59T30PH48CaiDCllNY98MuHb9vP/ND
 3etCQwqXArGVXd0WKxU2EazQhzp+dOUd908UqRcvaNQ4pjiqhHhVMGNfD/R9uxJSR7
 phbsy+5waGmqlOVR5insXxq3B8TK2A4RqhzA/8keIZXwZSVYbVAqgrWCwmtTZ6WPfJ
 ZgVADK8pI4BHf4TXTHuATEMrrqjQux9soHZLkBLMoIQ9dHedAGGyemCNJbWFsNqTzK
 Iyfqa6D0c1CY81R79uAnIxZ94M7rVW9w2q3KVRvuujq0LIaxx7Q4xUcv0TuWqUFgCK
 1RvpCJLxiv8bQ==
From: Vincent Jardin <vjardin@free.fr>
To: u-boot@lists.u-boot-project.org
Cc: "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Fabio Estevam <festevam@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Quentin Schulz <quentin.schulz@cherry.de>
Subject: [PATCH v2 2/2] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Date: Tue, 15 Dec 2026 00:18:18 +0100
Message-ID: <20261214231819.4099429-3-vjardin@free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214231819.4099429-1-vjardin@free.fr>
References: <20261214231819.4099429-1-vjardin@free.fr>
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

Signed-off-by: Vincent Jardin <vjardin@free.fr>
Link: https://lore.kernel.org/all/20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr/
Link: https://lore.kernel.org/all/CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com/

---

Changes in v2:
- Drop pad-mux field masks and the check of the override: it is
  only called from this driver (Vladimir)
- Build by default on LX2160A and LX2162A (Vladimir)

 MAINTAINERS                                  |   5 +
 drivers/pinctrl/nxp/Kconfig                  |  11 +
 drivers/pinctrl/nxp/Makefile                 |   1 +
 drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c | 424 +++++++++++++++++++
 4 files changed, 441 insertions(+)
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
index b2a19557a27..33ae1887486 100644
--- a/drivers/pinctrl/nxp/Kconfig
+++ b/drivers/pinctrl/nxp/Kconfig
@@ -165,3 +165,14 @@ config PINCTRL_VYBRID
 	  configuration. This driver is different from the linux one,
 	  this is a simple implementation, only parses the 'fsl,pins'
 	  property and configure related registers.
+
+config PINCTRL_LAYERSCAPE_RCW
+	bool "NXP Layerscape RCW pad-mux driver"
+	depends on FSL_LAYERSCAPE && PINMUX
+	default y if ARCH_LX2160A || ARCH_LX2162A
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
index 00000000000..9f3fb7f28b6
--- /dev/null
+++ b/drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c
@@ -0,0 +1,424 @@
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
+/* The pad-mux groups of a SoC, one per field of its RCW */
+struct rcw_pmux_soc {
+	const struct rcw_pmux_group *groups;
+	unsigned int ngroups;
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
+static const struct rcw_pmux_soc lx2160a_soc = {
+	.groups = lx2160a_groups,
+	.ngroups = ARRAY_SIZE(lx2160a_groups),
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
+/*
+ * Override fields of the RCW, as fsl_guts_pmux_override() does in Linux.
+ * The fields outside @mask keep the value the status register shows: the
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
+			readl(pmux->rcwsr + rcw_pmux_offset(group->rcwsr)));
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
-- 
2.43.0

