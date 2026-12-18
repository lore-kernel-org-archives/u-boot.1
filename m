Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323BA606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=APcUsl3w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E298B82345;
	Fri, 18 Dec 2026 14:19:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a7JJwupfJyfN; Fri, 18 Dec 2026 14:19:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 53BE782362
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603591;
	b=q27u84Za/xMP+zlh1/n+AQj1yOuewUXOvi2iwKdAL2zZpKzojg0Qf2PINENeBuvnc0Kf
	 /+EEGz6PxnoEz3qtZhJv/yQQt6eZzDlDBEAWfdb3lypGwCSZCYoWg+ThvBnOltjymGKZl
	 ehcYZV4CgK2xgQiJJYAkJwicauWdSdgqU8HWZ4Cbei4NJBaOAwxSo59bI0j1GaASf2yUB
	 9xwu9U86gpvQKog9Pcyt3suYAb1kr8SCcB0oVUfkmFQrH01T3Zu7cParDbAUPrODTv9ra
	 WzuuyMdtj91DAdotrLa/HMoEd7K1YZ8w3A/0+iAuCuHSCUV5s9jMGaHqzg89LflRsNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603591;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OOxIx/S9ixXiJ9sMJ1i2HFtlkSDE0K8RBqTrvP87qvA=;
	b=I6g024Agi6yEIZpz/5h72e0E9a1E6hTi2D26zxummv9IU8GkLECarhMN/ZyujSVQNy3Y
	 H8MmibcNuxydzssRvv0Hf0ec9KF7yFpaF7xmR31KAhBL9Q4pPk6qbJMjztxp/xPXrAy5t
	 buLGVRqK1vkD86mLcCsjOoybXz+ogezkPiOaDGNQh8WRTDlSTxqsGg3a8pFSbQs8ZgK7a
	 VbPlf9yqC6SywGOlUTz4ZejCd0nTuXCMYRmqm0Yvlp9i+I07lqrRoho7A8ooaPcXq9Ybg
	 JUHxYFWnfYTPZWOqrpiOJyvQngmohpTw8KN5ra5+Az9+XHJD2bz722PC67/IiQWosqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603591;
	bh=OOxIx/S9ixXiJ9sMJ1i2HFtlkSDE0K8RBqTrvP87qvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=APcUsl3wncahkvrG46u8GmfdPZpvRNHR/zEihEX10wXhuvIKXQxLC8DXqfQ06weMg
	 a5/l3l2gp5ioovmvAKsRcjln9JixUunzIAeY70DhOmgQhASmeN/PhuJo6PHYr0eCRn
	 +rQzq5MrgVhk9jzR2iB+IgOljK7FnhWYpLDeRHYTNQULXkWaAbsMQy0l4rU0uss599
	 jkEA0uLEXEUpjA4VUQP9us/WQrlYh24ZGXAxgFJw/lZFxkddmJR6g/omm5PjpTn1cL
	 pt7GLW0thss9ZQCEo1zh+FhiPm22xAOYxB8r1lCReP8cQEMBFUamjoI7XSQ+CVnqcX
	 knS9cMhtImoEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53BE782362;
	Fri, 18 Dec 2026 14:19:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F07ED475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D6B5840E53
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m73navUXcbIS for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1C35A40E89
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1C35A40E89
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:31 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1G-00ASNf-0r;
 Fri, 18 Dec 2026 14:29:10 +0100
From: John Crispin <john@phrozen.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vignesh R <vigneshr@ti.com>
Cc: Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 06/16] reset: add a driver for the DSP Group DVF99
Date: Fri, 18 Dec 2026 14:28:49 +0100
Message-Id: <20261218132859.1113365-7-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218132859.1113365-1-john@phrozen.org>
References: <20261218132859.1113365-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 14:19:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock management unit of the DVF99 holds 64 reset lines in two
registers. A set bit keeps the block in reset.

The clock driver binds this driver to the node of the unit.

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/reset/Kconfig       |  8 ++++
 drivers/reset/Makefile      |  1 +
 drivers/reset/reset-dvf99.c | 73 +++++++++++++++++++++++++++++++++++++
 3 files changed, 82 insertions(+)
 create mode 100644 drivers/reset/reset-dvf99.c

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index 7dbd85c2baf..6bd48049921 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -116,6 +116,14 @@ config RESET_AST2700
 	  Say Y if you want to control reset signals of different peripherals
 	  through System Control Unit (SCU).
 
+config RESET_DVF99
+	bool "Reset controller driver for DSP Group DVF99"
+	depends on DM_RESET
+	default ARCH_DVF99
+	help
+	  Support for the reset lines in the clock management unit of the
+	  DSP Group DVF99 SoCs.
+
 config RESET_ROCKCHIP
 	bool "Reset controller driver for Rockchip SoCs"
 	depends on DM_RESET && ARCH_ROCKCHIP && CLK
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 959aafe4d70..69b97bcf237 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -19,6 +19,7 @@ obj-$(CONFIG_RESET_UNIPHIER) += reset-uniphier.o
 obj-$(CONFIG_RESET_AST2500) += reset-ast2500.o
 obj-$(CONFIG_RESET_AST2600) += reset-ast2600.o
 obj-$(CONFIG_RESET_AST2700) += reset-ast2700.o
+obj-$(CONFIG_RESET_DVF99) += reset-dvf99.o
 obj-$(CONFIG_$(PHASE_)RESET_ROCKCHIP) += reset-rockchip.o rst-rk3506.o rst-rk3528.o rst-rk3576.o rst-rk3588.o
 obj-$(CONFIG_RESET_MESON) += reset-meson.o
 obj-$(CONFIG_RESET_SOCFPGA) += reset-socfpga.o
diff --git a/drivers/reset/reset-dvf99.c b/drivers/reset/reset-dvf99.c
new file mode 100644
index 00000000000..b5e446e1b10
--- /dev/null
+++ b/drivers/reset/reset-dvf99.c
@@ -0,0 +1,73 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <dm.h>
+#include <errno.h>
+#include <reset-uclass.h>
+#include <asm/io.h>
+#include <linux/bitops.h>
+
+#define CMU_SWCHWRST1		0x50
+#define CMU_RST_PER_REG		32
+#define CMU_RST_NUM		64
+
+struct dvf99_reset_priv {
+	void __iomem *base;
+};
+
+static int dvf99_reset_update(struct reset_ctl *rst, bool assert)
+{
+	struct dvf99_reset_priv *priv = dev_get_priv(rst->dev);
+	void __iomem *reg;
+	u32 mask;
+
+	if (rst->id >= CMU_RST_NUM)
+		return -EINVAL;
+
+	reg = priv->base + CMU_SWCHWRST1 +
+	      rst->id / CMU_RST_PER_REG * sizeof(u32);
+	mask = BIT(rst->id % CMU_RST_PER_REG);
+
+	if (assert)
+		setbits_le32(reg, mask);
+	else
+		clrbits_le32(reg, mask);
+
+	return 0;
+}
+
+static int dvf99_reset_assert(struct reset_ctl *rst)
+{
+	return dvf99_reset_update(rst, true);
+}
+
+static int dvf99_reset_deassert(struct reset_ctl *rst)
+{
+	return dvf99_reset_update(rst, false);
+}
+
+static int dvf99_reset_probe(struct udevice *dev)
+{
+	struct dvf99_reset_priv *priv = dev_get_priv(dev);
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	return 0;
+}
+
+static const struct reset_ops dvf99_reset_ops = {
+	.rst_assert = dvf99_reset_assert,
+	.rst_deassert = dvf99_reset_deassert,
+};
+
+U_BOOT_DRIVER(dvf99_reset) = {
+	.name = "dvf99_reset",
+	.id = UCLASS_RESET,
+	.probe = dvf99_reset_probe,
+	.ops = &dvf99_reset_ops,
+	.priv_auto = sizeof(struct dvf99_reset_priv),
+};
-- 
2.34.1

