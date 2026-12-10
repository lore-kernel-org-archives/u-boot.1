Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED366606A682
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OS52AcMW;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lZswFX+I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE2F240B48;
	Thu, 10 Dec 2026 15:35:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AGxkVTer4QIC; Thu, 10 Dec 2026 15:35:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9DEA640AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916927;
	b=HFjvYrcRgLb8JyYuY08/ENBRvwCivHsyLhOiIQuSMoNPTrgoPMzNi1OD0M70eo3VgKJ9
	 P6Hz/MUqOODfNUm3W7DuBa6olw99U+i7rm3DUhDwF30Pa2O9uSiLQJkKd0olYvtJl9ln8
	 IcqGituN/tbcjdvPj3xbFvNTcj6vYPZoDGWR43y9MNewoMR09zk1hh8G7JesxhIvZtUeM
	 1uDh3qrPbLy8dAKoRkVLJf/xSLKWoF+NT24k7l2a9uxWnnOklAP7w3LOexy7AfKx+f0Wd
	 GJd0DZO2tlTGw5thFIuRZJTtDw96ad7VXszLi13tHGQxRV7I6LLqpFMRI/lHFAHmyzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916927;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GqNkFg2EY7L1tv/DXr2vkblEvLYHjZCqzJTBTRFH8n8=;
	b=FQ4C104U6LiceUFPfjxlKyyPyi5DnyexPceemC1EyRKbQ5ATk3erV4YQ/7FRdAUMbRIc
	 OAbqQdWFNjsRV7zoW22ILxJMmiRPdwXZ05NObuOCNlxjkYFtzb+Q3H+o78V/bvNJPrd+i
	 Ob4B3P04JsRbzuzgxruGvHR652Tieyl04f1m4wsVXv3ICFcoaCxFLYLRoM+5DlTe0cfpg
	 jZJCiMuc1kOKZlvkZWyYatfbULKCOjCS9tjL45jpxHS6ij3GBl/n8cM+byOMy9iXwEC46
	 BH96ja+k/p4pqtOEMMuf2xsk0DO8SdaqMzwxYwB0hC/sUbcwBwZyk+1UJ0FjRqI5O2w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796916927;
	bh=GqNkFg2EY7L1tv/DXr2vkblEvLYHjZCqzJTBTRFH8n8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OS52AcMWUxza/ZZSZl7oaSQPJMtlXx6XnbkZfsnlF3uHp2S9NORCKVRBc3+Y76FyF
	 XuqRoLO40WPisIsll7RZOZ+QV/F38644M8U/201qFudIFC/Q+Gr/D84U0jl3oV50+e
	 BynGeX1XmDaJFMUdPB54zfELRipWFdmQRXcc2KsV/Yj935yPWHnK3i5fDMqG4kPT1M
	 k4h3NcQPgGrh6yOBcZ4Db43XBb7zmWcGVDeo2N8l80qmrXZHpU4pNWkOaxfHvmshtF
	 nR4jRcz57iDR340/pJMF7K2VKGflInB5kvRdo7DOw+mFijpK1l9enTnc+RUPHDlSen
	 YfhC+7qx90hOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9DEA640AFD;
	Thu, 10 Dec 2026 15:35:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 81008478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:35:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 729C8400E4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:35:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JT5QwBQLgupI for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:35:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0F4A5400C4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=lZswFX+I
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0F4A5400C4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796916920;
 bh=EWKTp2uhlZGVF4mo3hSAa/CWV0bQiUJz3cv2vA3Vq4M=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=lZswFX+IvxD6T26LLgQFGDcRslnuoojTBdgbOH7oZatm0FmQLHqKuYRrZkfjG2Ya1
 9j2jGr6nFtU1WSXSyQyf6twXn0+s9zJ/m6I0JiKsTYy9gLTdep/JExng9b+Qjgpclo
 +EbJjlXr94uhCwfSjzj0Wz4Gjvy9ULprYYKx7mt7DJYt668X06KwQ5hTdIgBmcAlRZ
 DKNbmUYGZIIJ6b6lcTs6j1E7bmbiCoKdxqZcIwU0PmJ2IgxnIWp7pqXGFJVdHmM6h0
 f9cwBlKHI+4p1nG60AsUiKGE0kXZqvtd/Oq5WVUXzIU/6A1LpDKO6Kskv3LR2QCUVg
 BdKLeI3TWLvxA==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 267D217E0223;
 Thu, 10 Dec 2026 16:35:20 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 10 Dec 2026 16:35:10 +0100
Subject: [PATCH v2 1/2] drivers: spmi: add driver for MediaTek's SPMI PMIF
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-mt8196-spmi-v2-1-430268fa8342@collabora.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9969;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=EWKTp2uhlZGVF4mo3hSAa/CWV0bQiUJz3cv2vA3Vq4M=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrGsa2O7uhAecvXiKVGuXhAaGljcQqVtIjJ+CYL
 hpfdT5sUrKJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxrGtgAKCRDT67WWa7mR
 lmP0EACBSNtLyNFPMMACYvxqzXAxALKZJ2yc9mgUZN75Ngdb6HVF9LhcjNQBMG7WdwCnJfJtBpT
 i1e6Nj+HtELNkMm5KIIt8TNZ1irn+5FQMWoxyPvfDEfeFmptMwrtDVzc8qWwVSrqenktUYR2Zqz
 tDiH3kkbZgcQ3N+Q4mESOlqqDtAUl52D1tP4s01e+nnNmKWbvc33tn4j1ZFw3tzCwIYDIfTz006
 tNvQs/neJY36G2TrRMcrYtLhIDjvYQhZn69XWGJ4LFY0ji0CZ1rKvY9BEK6E7G9DWPg5wKiK8jM
 Zd7p3yhNBSI0SCMGZkFocJya7CcflR3vOZCrZuFBwR5YLjtSBWVwPLPvxILITwrlJRfl8ysLMzS
 kBcj6+BlHAdt47TcQ2ztLhs8T6LYqPztmfWr3Z141legHf5Bon4nTAmijK5v6jWLiPymbdvLvEh
 I2friuX+OSx3x1AYiYHtp9F6MiVjHO+b0Gc1cBUDpeRx1dtKMpz/eHcJBZeeIdEVJJtoWYJ/t4B
 dFupTzO/j2eIaJ6plr3HTpbZlM5n7CaTOKIgQj0JKBIxCoSj1Px+fzEq8a5SdYAtG44ZXPTk5FK
 3c/k0/GZsvZOAXf4dqpVS2M2lJ1EMhGO8zviZpBFxv5eS3sfVlvHyMsfTkyZMadOvtk4pWlQvQg
 eopMK89PUWfdaxg==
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
 drivers/spmi/Kconfig         |   7 +
 drivers/spmi/Makefile        |   1 +
 drivers/spmi/spmi-mtk-pmif.c | 309 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 317 insertions(+)

diff --git a/drivers/spmi/Kconfig b/drivers/spmi/Kconfig
index f8972371150..cab82e83c24 100644
--- a/drivers/spmi/Kconfig
+++ b/drivers/spmi/Kconfig
@@ -27,6 +27,13 @@ config SPL_SPMI_MSM
 	  Support SPMI bus implementation found on Qualcomm Snapdragon SoCs
 	  in SPL.
 
+config SPMI_MTK_PMIF
+	bool "Support MediaTek SPMI-PMIF bus"
+	depends on SPMI
+	help
+	  Support SPMI bus implementation found on MediaTek SoCs. This
+	  driver currently support the MT8195 and MT8196 SoCs.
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
index 00000000000..603efd8ee86
--- /dev/null
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -0,0 +1,309 @@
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
+#include <linux/iopoll.h>
+#include <spmi/spmi.h>
+
+#define SWINF_IDLE		0x00
+#define SWINF_WFVLDCLR		0x06
+#define GET_SWINF(x)		(((x) >> 1) & 0x7)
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
+	u8 spmi_ver;
+	u32 num_spmi_buses;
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
+	PMIF_SWINF_3_VLD_CLR,};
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
+static int mtk_spmi_bus_read(struct udevice *dev, int sid, int pid, int reg)
+{
+	struct pmif_bus *pbus = dev_get_priv(dev);
+	struct ch_reg *inf_reg;
+	int ret, data;
+	u32 cmd;
+
+	/* Check for argument validation. */
+	if (sid & ~0xf) {
+		dev_err(dev, "exceed the max slv id\n");
+		return -EINVAL;
+	}
+
+	/* Wait for Software Interface FSM state to be IDLE. */
+	inf_reg = &pbus->chan;
+	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
+				       data, GET_SWINF(data) == SWINF_IDLE,
+				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
+	if (ret < 0) {
+		/* set channel ready if the data has transferred */
+		if (pmif_is_fsm_vldclr(pbus))
+			pmif_writel(pbus, 1, inf_reg->ch_rdy);
+		dev_err(dev, "failed to wait for SWINF_IDLE\n");
+		return ret;
+	}
+
+	/* Send the command. */
+	cmd = (PMIF_CMD_EXT_REG_LONG << 30) | (sid << 24) | reg;
+	pmif_writel(pbus, cmd, inf_reg->ch_send);
+
+	/*
+	 * Wait for Software Interface FSM state to be WFVLDCLR,
+	 * read the data and clear the valid flag.
+	 */
+	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
+				       data, GET_SWINF(data) == SWINF_WFVLDCLR,
+				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
+	if (ret < 0) {
+		dev_err(dev, "failed to wait for SWINF_WFVLDCLR\n");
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
+	struct ch_reg *inf_reg;
+	int ret;
+	u32 data, cmd;
+
+	/* Check for argument validation. */
+	if (unlikely(sid & ~0xf)) {
+		dev_err(dev, "exceed the max slv id\n");
+		return -EINVAL;
+	}
+
+	/* Wait for Software Interface FSM state to be IDLE. */
+	inf_reg = &pbus->chan;
+	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
+				       data, GET_SWINF(data) == SWINF_IDLE,
+				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
+	if (ret < 0) {
+		/* set channel ready if the data has transferred */
+		if (pmif_is_fsm_vldclr(pbus))
+			pmif_writel(pbus, 1, inf_reg->ch_rdy);
+		dev_err(dev, "failed to wait for SWINF_IDLE\n");
+		return ret;
+	}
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
+static const struct pmif_data mt8196_pmif_data = {
+	.regs = mt8195_regs,
+	.soc_chan = 2,
+	.spmi_ver = 2,
+	.num_spmi_buses = 2,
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
+	pbus->base = devfdt_remap_addr_name(dev, "pmif");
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
+struct dm_spmi_ops mtk_spmi_bus_ops = {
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
+		if (!ofnode_name_eq(child, "spmi"))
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
+		.data = (unsigned long)&mt8196_pmif_data,
+	}, {
+		/* sentinel */
+	},
+};
+
+U_BOOT_DRIVER(mtk_spmi_arb) = {
+	.name = "mtk-spmi-arb",
+	.id = UCLASS_SPMI,
+	.bind = mtk_spmi_arb_bind,
+	.of_match = mtk_spmi_arb_match_table,
+};

-- 
2.53.0

