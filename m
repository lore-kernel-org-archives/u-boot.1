Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D306606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F+uYpB6B;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ul8nxdlH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3DF668220B;
	Wed, 16 Dec 2026 11:48:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bzhel7ehGEvI; Wed, 16 Dec 2026 11:48:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1DE0C82203
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797421724;
	b=HiOTWE2SUwn8YXsiQ6gjTwJgVvDYR+4jX12Ik83mLihQm1kjhMU6weG0E9T4/RZJVNTH
	 5dgbMyyYdhR0vfjb620VHm31qZTftPhf8xKRo5a+0d/S4dOkrtF3SJLdKnvWTum2Re9qO
	 LgEKtv+IVZsI9wUsh7cJhDQHZGl6yFVi8x0D1L6hdefvx2WekLtLQCPcydhATJinphZvI
	 8TlA85xS940x7OYBHI/1HkqrCkQG6cWc3QDUNUSu/XmEMYo2vb//81pIUwHBk2QzfA8Ng
	 R53PumwDwfWgL+v2KKJ+qxkGcd+3TKwoLRbINve2/V8xgOiuaFLQoGN2EeLtrIrvHug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797421724;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=at2bA+N4qFKwmbUzgn5gAo5B4fVob8BLH7lbRYRKiCw=;
	b=I7TjSs8joIM5vR7Ds4KgEk52RCfOt+maxUeMesyUC4MB09FA7+RLvbhFyXmCpA5zhP6l
	 Kz+CsZLKruKgtyx9aKCMKGDPa0TCReXInP6AV5ORi+89NdNs8i8wgdxrSuQt71M7TizVW
	 TsuwwAiAHhxx1E64BOj+kW56fZunfM5kVfLvBkZC/4Nj3lb6+vkVX5PtpZohxHQdSDUHS
	 PndT4inegJuVLyfoldSFBKPNNuMOpYH/OVubfVbis1W2EFb67w3gr0Q4BxUfIFJWMg4zd
	 /v6DDalh/K72fBm8Ys5YoXTdWDcHKOWJ879o2OzePWotJ/Wr3nlBvEx7Qv1EigGpuSA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797421724;
	bh=at2bA+N4qFKwmbUzgn5gAo5B4fVob8BLH7lbRYRKiCw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F+uYpB6BHBbqpuyjNJoE+56ECxVwLALDAXiaXwSr2OpKYDmPMdLcWHcm5HlNuTdQM
	 UD44uhiotX3UCFiamqaSF5VcfQ1kb64KM8rV2zDHDn+0mMlkpqWryAxwgE14HovxkP
	 rI7vsHO/PDWS+WxhnlxJnuc2WdFVIqP8ooqijrt8tKY9mxYKdb/TYe895umgxbpb2n
	 El4fL0tq0jfBKbncSpGN/dZRG2JOPPHRlz/ZMkb0VA47X9LIfN1JiC13T65iS99hMg
	 1gG0A3ACLeENqS5TuyEGgIu1o1aMafiAUWqBrUrMbiInQbS5+p11Ris6Oir4t6Z/zv
	 X0TUQzARxKmXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1DE0C82203;
	Wed, 16 Dec 2026 11:48:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 92BEE372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:48:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8F55B401CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:48:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8fN4d_FM64tj for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 11:48:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7C9C840103
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=Ul8nxdlH
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7C9C840103
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797421718;
 bh=S5wo6f7yY4E4uieg5zEbzdtS0QKn9gC9NyvFVNo+UkI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Ul8nxdlHdMTlvGRtA+LL6AmVsHv9YfeUwqW9Nq2fypE3Dt5qk+zbCss+Yz4UN6N+h
 sJZxg6Qq5xeab/V5ZUza8LAy0+fQaFfo12MRiovHtXuEX6rhYA83fn/dbLqgwdhY94
 ZMHsWNhlbVh2kPwdpVhEkAlJzBHDGLRgXI9j//m+ZbszniJ8HZHXzCI7OcHbLrfGH2
 ni7aSH+xsfvzHAHCySxtnFHd8//SkXXqwxQmYZwOi47kbd+iU1uaVDdYCp+fR8UpUX
 3/spzX8GB3FzY7nNbcernLG4H8EjLt0iksVdWkmeIJ2jFB7n4Us9WjaaTA5J5oPbun
 v98MZQP3Qtfhw==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id F146817E079B;
 Wed, 16 Dec 2026 12:48:37 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Wed, 16 Dec 2026 12:48:29 +0100
Subject: [PATCH v3 1/2] drivers: spmi: add driver for MediaTek's SPMI PMIF
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mt8196-spmi-v3-1-6d8c38ae3c6b@collabora.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10132;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=S5wo6f7yY4E4uieg5zEbzdtS0QKn9gC9NyvFVNo+UkI=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrInqUEp7Gr/pYLD3FztN7OU+o+TbErveSBWB09
 1TS91JfxpyJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayJ6lAAKCRDT67WWa7mR
 lkPNEADB2mYggtrQDrhJfiRmzOs5YaZzVJmzEgcNIpx1hS0AYoO2RA0FBSWweVvSPKwsiBscizW
 +c+IdJP71Amw9/kXCQG1g7ADFUWVo1jGJtHooy4gu+/L07rK7YZ+5/Me6AceWO0KsO/YDS1YjLx
 ls2VyeGNnYrkhM/4ERiQeXLD9EjS+o1zEErM+FlktZWSb8eZKPEvb785ANMj9vMX2qzLGO2mLsU
 RoZIcVAHXyjerfCMNvozivTt74f+mi0cfKXujJmRP55Y2qxo3aNqkRQanvxzlfnV7BpHMsdbqlW
 hnV4PczTtRZIXsZQq9c0iMJtsn21xFnY30U2wqdqRP5Najxz/kqLjUypN/Fl7WmJ18WM5hw6Fht
 vzBRHI1J/ocd/gtaUlXOq+iBYHYpaBbJQRt+0N7m7L9n2Cma2AWe+c9zJigVd3nxMnaj1bkMK9p
 4f3H09FRGFtM1TRByQ7uXiOipjk2JlY0Kr9Go2w4z2GvrHPc/rnux9UGL/mQCTFFHwCP1psWMB8
 xYYaviOqU1cXkb6C/HEHoQ/xTq4xHDW7lmPXiKb3+xXkKsftemtIlBirKp1FiYDTfi9hDKWQyLk
 6/zgDcJ/dFk2aDGZbkGd84YRRxQmymPb66+HTMkrnb8I8z+84P6XtvlATO3DsXPHH5PgtmygfC6
 5WPBp8tml3Hkhhw==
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

This driver (ported from the Linux kernel) implements 1-byte wide read
and write operations for the SPMI-PMIF bus found on MediaTek SoCs. It
currently supports MT8195 and MT8196.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/spmi/Kconfig         |   9 ++
 drivers/spmi/Makefile        |   1 +
 drivers/spmi/spmi-mtk-pmif.c | 324 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 334 insertions(+)

diff --git a/drivers/spmi/Kconfig b/drivers/spmi/Kconfig
index f8972371150..c0374a21961 100644
--- a/drivers/spmi/Kconfig
+++ b/drivers/spmi/Kconfig
@@ -27,6 +27,15 @@ config SPL_SPMI_MSM
 	  Support SPMI bus implementation found on Qualcomm Snapdragon SoCs
 	  in SPL.
 
+config SPMI_MTK_PMIF
+	bool "Support MediaTek SPMI-PMIF bus"
+	depends on SPMI
+	help
+	  Support SPMI bus implementation found on MediaTek SoCs. This
+	  driver currently supports the following SoCs:
+	    * MT8195
+	    * MT8196
+
 config SPMI_SANDBOX
 	bool "Support for Sandbox SPMI bus"
 	depends on SPMI
diff --git a/drivers/spmi/Makefile b/drivers/spmi/Makefile
index 8cb93c820e0..016a8e6b734 100644
--- a/drivers/spmi/Makefile
+++ b/drivers/spmi/Makefile
@@ -4,4 +4,5 @@
 
 obj-$(CONFIG_$(PHASE_)SPMI)  += spmi-uclass.o
 obj-$(CONFIG_$(PHASE_)SPMI_MSM) += spmi-msm.o
+obj-$(CONFIG_SPMI_MTK_PMIF) += spmi-mtk-pmif.o
 obj-$(CONFIG_SPMI_SANDBOX) += spmi-sandbox.o
diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
new file mode 100644
index 00000000000..dc032202a14
--- /dev/null
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -0,0 +1,324 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Copyright (c) 2025-2026 Collabora Ltd
+ * Authors: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
+ *          Arnaud Ferraris <arnaud.ferraris@collabora.com>
+ */
+
+#include <asm/io.h>
+#include <clk.h>
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <dm/device-internal.h>
+#include <linux/bitops.h>
+#include <linux/errno.h>
+#include <linux/iopoll.h>
+#include <spmi/spmi.h>
+
+#define SWINF_IDLE		0x00
+#define SWINF_WFVLDCLR		0x06
+#define GET_SWINF(x)		(((x) >> 1) & 0x7)
+#define GET_SWINFERR(x)		(((x) >> 18) & 0x1)
+
+#define PMIF_CMD_EXT_REG_LONG	3
+
+#define PMIF_DELAY_US		2
+#define PMIF_TIMEOUT_US		(10 * 1000)
+
+#define PMIF_CHAN_OFFSET	0x5
+
+struct ch_reg {
+	u32 ch_sta;
+	u32 wdata;
+	u32 rdata;
+	u32 ch_send;
+	u32 ch_rdy;
+};
+
+struct pmif_data {
+	const u32 *regs;
+	u32 soc_chan;
+};
+
+struct pmif_bus {
+	void __iomem *base;
+	struct ch_reg chan;
+	const struct pmif_data *data;
+	struct clk_bulk clks;
+};
+
+enum pmif_regs {
+	PMIF_SWINF_0_STA,
+	PMIF_SWINF_0_WDATA_31_0,
+	PMIF_SWINF_0_RDATA_31_0,
+	PMIF_SWINF_0_ACC,
+	PMIF_SWINF_0_VLD_CLR,
+	PMIF_SWINF_1_STA,
+	PMIF_SWINF_1_WDATA_31_0,
+	PMIF_SWINF_1_RDATA_31_0,
+	PMIF_SWINF_1_ACC,
+	PMIF_SWINF_1_VLD_CLR,
+	PMIF_SWINF_2_STA,
+	PMIF_SWINF_2_WDATA_31_0,
+	PMIF_SWINF_2_RDATA_31_0,
+	PMIF_SWINF_2_ACC,
+	PMIF_SWINF_2_VLD_CLR,
+	PMIF_SWINF_3_STA,
+	PMIF_SWINF_3_WDATA_31_0,
+	PMIF_SWINF_3_RDATA_31_0,
+	PMIF_SWINF_3_ACC,
+	PMIF_SWINF_3_VLD_CLR,
+};
+
+static const u32 mt8195_regs[] = {
+	[PMIF_SWINF_0_ACC] = 0x0800,
+	[PMIF_SWINF_0_WDATA_31_0] = 0x0804,
+	[PMIF_SWINF_0_RDATA_31_0] = 0x0814,
+	[PMIF_SWINF_0_VLD_CLR] = 0x0824,
+	[PMIF_SWINF_0_STA] = 0x0828,
+	[PMIF_SWINF_1_ACC] = 0x0840,
+	[PMIF_SWINF_1_WDATA_31_0] = 0x0844,
+	[PMIF_SWINF_1_RDATA_31_0] = 0x0854,
+	[PMIF_SWINF_1_VLD_CLR] = 0x0864,
+	[PMIF_SWINF_1_STA] = 0x0868,
+	[PMIF_SWINF_2_ACC] = 0x0880,
+	[PMIF_SWINF_2_WDATA_31_0] = 0x0884,
+	[PMIF_SWINF_2_RDATA_31_0] = 0x0894,
+	[PMIF_SWINF_2_VLD_CLR] = 0x08A4,
+	[PMIF_SWINF_2_STA] = 0x08A8,
+	[PMIF_SWINF_3_ACC] = 0x08C0,
+	[PMIF_SWINF_3_WDATA_31_0] = 0x08C4,
+	[PMIF_SWINF_3_RDATA_31_0] = 0x08D4,
+	[PMIF_SWINF_3_VLD_CLR] = 0x08E4,
+	[PMIF_SWINF_3_STA] = 0x08E8,
+};
+
+static u32 pmif_readl(struct pmif_bus *pbus, enum pmif_regs reg)
+{
+	return readl(pbus->base + pbus->data->regs[reg]);
+}
+
+static void pmif_writel(struct pmif_bus *pbus, u32 val, enum pmif_regs reg)
+{
+	writel(val, pbus->base + pbus->data->regs[reg]);
+}
+
+static bool pmif_is_fsm_vldclr(struct pmif_bus *pbus)
+{
+	u32 reg_rdata = pmif_readl(pbus, pbus->chan.ch_sta);
+
+	return GET_SWINF(reg_rdata) == SWINF_WFVLDCLR;
+}
+
+static int pmif_wait_idle(struct udevice *dev, int sid, int reg)
+{
+	struct pmif_bus *pbus = dev_get_priv(dev);
+	struct ch_reg *inf_reg = &pbus->chan;
+	int ret, data;
+
+	if (sid > 0xf) {
+		dev_err(dev, "Invalid slave id 0x%x\n", sid);
+		return -EINVAL;
+	}
+
+	if (reg > 0xffff) {
+		dev_err(dev, "Invalid register address 0x%x\n", reg);
+		return -EINVAL;
+	}
+
+	/* Wait for Software Interface FSM state to be IDLE. */
+	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
+				       data, GET_SWINF(data) == SWINF_IDLE,
+				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
+	if (ret < 0) {
+		/* set channel ready if the data has transferred */
+		if (pmif_is_fsm_vldclr(pbus))
+			pmif_writel(pbus, 1, inf_reg->ch_rdy);
+		dev_err(dev, "Failed to wait for SWINF_IDLE\n");
+		return ret;
+	}
+
+	return 0;
+}
+
+static int mtk_spmi_bus_read(struct udevice *dev, int sid, int pid, int reg)
+{
+	struct pmif_bus *pbus = dev_get_priv(dev);
+	struct ch_reg *inf_reg = &pbus->chan;
+	int ret, data;
+	u8 retry = 0;
+	u32 cmd;
+
+	ret = pmif_wait_idle(dev, sid, reg);
+	if (ret < 0)
+		return ret;
+
+	cmd = (PMIF_CMD_EXT_REG_LONG << 30) | (sid << 24) | reg;
+	do {
+		/* Send the command. */
+		pmif_writel(pbus, cmd, inf_reg->ch_send);
+
+		/*
+		 * Wait for Software Interface FSM state to be WFVLDCLR or to
+		 * return an error.
+		 *
+		 * If this is WFVLDCLR, read the data and clear the valid flag;
+		 * If error or timeout, retry for a maximum of 3 times as a
+		 * workaround for an hardware issue.
+		 */
+		ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
+					       data,
+					       GET_SWINF(data) == SWINF_WFVLDCLR ||
+					       GET_SWINFERR(data),
+					       PMIF_DELAY_US, PMIF_TIMEOUT_US / 2);
+		if (ret < 0)
+			continue;
+
+		if (GET_SWINFERR(data)) {
+			ret = -EIO;
+			continue;
+		}
+
+		break;
+	} while (++retry < 3);
+
+	if (ret < 0) {
+		dev_err(dev, "Failed to wait for SWINF_WFVLDCLR\n");
+		return ret;
+	}
+
+	data = (int)(pmif_readl(pbus, inf_reg->rdata) & 0xff);
+	pmif_writel(pbus, 1, inf_reg->ch_rdy);
+
+	return data;
+}
+
+static int mtk_spmi_bus_write(struct udevice *dev, int sid, int pid, int reg, u8 val)
+{
+	struct pmif_bus *pbus = dev_get_priv(dev);
+	struct ch_reg *inf_reg = &pbus->chan;
+	int ret;
+	u32 cmd;
+
+	ret = pmif_wait_idle(dev, sid, reg);
+	if (ret < 0)
+		return ret;
+
+	pmif_writel(pbus, (u32)val, inf_reg->wdata);
+
+	/* Send the command. */
+	cmd = (PMIF_CMD_EXT_REG_LONG << 30) | BIT(29) | (sid << 24) | reg;
+	pmif_writel(pbus, cmd, inf_reg->ch_send);
+
+	return 0;
+}
+
+static const struct pmif_data mt8195_pmif_data = {
+	.regs = mt8195_regs,
+	.soc_chan = 2,
+};
+
+static int mtk_spmi_bus_probe(struct udevice *dev)
+{
+	struct pmif_data *drv_data = (struct pmif_data *)dev_get_driver_data(dev);
+	struct pmif_bus *pbus = dev_get_priv(dev);
+	u32 chan_offset;
+	int ret;
+
+	pbus->data = drv_data;
+	chan_offset = PMIF_CHAN_OFFSET * pbus->data->soc_chan;
+	pbus->chan.ch_sta = PMIF_SWINF_0_STA + chan_offset;
+	pbus->chan.wdata = PMIF_SWINF_0_WDATA_31_0 + chan_offset;
+	pbus->chan.rdata = PMIF_SWINF_0_RDATA_31_0 + chan_offset;
+	pbus->chan.ch_send = PMIF_SWINF_0_ACC + chan_offset;
+	pbus->chan.ch_rdy = PMIF_SWINF_0_VLD_CLR + chan_offset;
+
+	pbus->base = dev_remap_addr_name(dev, "pmif");
+	if (!pbus->base) {
+		dev_err(dev, "Failed to map PMIF address\n");
+		return -EINVAL;
+	}
+
+	ret = clk_get_bulk(dev, &pbus->clks);
+	if (ret < 0) {
+		dev_err(dev, "Failed to get clocks\n");
+		return ret;
+	}
+
+	ret = clk_enable_bulk(&pbus->clks);
+	if (ret) {
+		dev_err(dev, "Failed to enable clocks\n");
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct udevice_id mtk_spmi_bus_match_table[] = {
+	{
+		.compatible = "mediatek,mt8195-spmi",
+		.data = (unsigned long)&mt8195_pmif_data,
+	}, {
+		/* sentinel */
+	},
+};
+
+static const struct dm_spmi_ops mtk_spmi_bus_ops = {
+	.read = mtk_spmi_bus_read,
+	.write = mtk_spmi_bus_write,
+};
+
+U_BOOT_DRIVER(mtk_spmi_bus) = {
+	.name = "mtk-spmi-bus",
+	.id = UCLASS_SPMI,
+	.ops = &mtk_spmi_bus_ops,
+	.probe = mtk_spmi_bus_probe,
+	.of_match = mtk_spmi_bus_match_table,
+	.priv_auto = sizeof(struct pmif_bus),
+};
+
+/*
+ * Note: This driver doesn't implement nor make use of any feature of the SPMI
+ * arbiter. Instead it only processes the arbiter node in order to bind the
+ * child busses to the relevant driver.
+ */
+static int mtk_spmi_arb_bind(struct udevice *dev)
+{
+	struct pmif_data *drv_data = (struct pmif_data *)dev_get_driver_data(dev);
+	struct driver *drv = DM_DRIVER_GET(mtk_spmi_bus);
+	ofnode child, node = dev_ofnode(dev);
+	int ret;
+
+	ofnode_for_each_subnode(child, node) {
+		if (!ofnode_is_enabled(child) || !ofnode_name_eq(child, "spmi"))
+			continue;
+
+		/* Bind the subnode to the mtk-spmi-bus driver */
+		ret = device_bind_with_driver_data(dev, drv, ofnode_get_name(child),
+						   (ulong)drv_data, child, NULL);
+		if (ret) {
+			dev_err(dev, "Error binding '%s' to driver '%s': %d\n",
+				ofnode_get_name(child), drv->name, ret);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static const struct udevice_id mtk_spmi_arb_match_table[] = {
+	{
+		.compatible = "mediatek,mt8196-spmi",
+		.data = (unsigned long)&mt8195_pmif_data,
+	}, {
+		/* sentinel */
+	},
+};
+
+U_BOOT_DRIVER(mtk_spmi_arb) = {
+	.name = "mtk-spmi-arb",
+	.id = UCLASS_NOP,
+	.bind = mtk_spmi_arb_bind,
+	.of_match = mtk_spmi_arb_match_table,
+};

-- 
2.53.0

