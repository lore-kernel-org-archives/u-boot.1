Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53FB606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CbjrCNOn;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=YnxWuuBT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 657CB411C3;
	Thu, 17 Dec 2026 13:34:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W38eMMH26wSX; Thu, 17 Dec 2026 13:34:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7705B4125C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514472;
	b=qosAdI3IdlcAAFXoIP/ESx3yZk32WFUKfBvlAImfBbgcgP75Sqx+GPEljgdjgAJ9EWUM
	 nxVeIYegLLmXWXt6ZKF06L8RBMgC0EjSKOgcs2dA9VjYbuZhAEjYLN4hzCoszjLU6DCwI
	 WVgS81Z2HX3xQ/SRqu1adkWkFrwE7WgmezV3XqL4NpBXNqE1s8LRQ51wpZGoGOTLxfoY2
	 SQRPeukGiSXQOh8FWahTBKDyJ1ySpzs0cct1CnKdppZuoQR4/IAivB/1YG7M0osKXFD/v
	 Qb38TtRzYjHVHSOCmyi7104JGkHplfjK6ehFfnJrim9kNkRRZaYx/5izY6e2DQeyvyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EHsuVwBGxtPvq0Ti8EUWGpR0mU9CMPDXooKQPSF3vMo=;
	b=lsq4Z/SR16Rq9QEXa087rUvdLR8amM/lecNrxo09WIqnsfcfLZT12wLHqP7bDAzlepXv
	 Df3eXWmj0/I386Fgy5YYpOlnogvJ0ZfMIwvNI4TQZxi0bCSChAj3ADnL1jJgG4vuPMVwf
	 GBEt+WdbESBJNdNpBkofz8hVjYTh7Rcagfrn7Lt5DoCHO7hWjaP0HXVL+sfPyckgaZhQa
	 gnkTphjL7NcsuLKoXI1C2PPDWJjSlcc+y/NTJFRyQZha7JUgYJMwzGLB94c2Xv/tmgQOS
	 t7OMNAuawpS1029jWdWF0zYFdBTP3dZxNfGSCWtj7ulmMyH3eyo53R2cYXPt0Ki8yBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=YnxWuuBT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514472;
	bh=EHsuVwBGxtPvq0Ti8EUWGpR0mU9CMPDXooKQPSF3vMo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CbjrCNOnXs8ctkkTpnZTvmXZunnzuGnJZGejrO5/y6nhrqrNHpUXtGthiOo9chcTP
	 w+yUaWuj13lczoOLj0MO0a0/Zunz0rul4nZnt8PyAjovkvKf0mi+Cc7QV/X7zt7AZg
	 wMoiLhCty4Ce0uXF9C1YdW+scI5JgHER1sEOJjCsRqMB0aPSAX2RrPqG2OgHuieLSq
	 PJ+bCZwR74OoT/wTtiLg4IJgN173Pqes5Nrp0Am8sEmAM4x3j7s5qPPji7X2sogzbz
	 qETxY8/smzUiZ9Ubg2N6fNlvt1N5x/urkVMt7y9uAPwvx4GAoVXxn3jr4PscVVhhly
	 ZyQ7rdCVI3P5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7705B4125C;
	Thu, 17 Dec 2026 13:34:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 403A875E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:02:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 324F440CE7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:02:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Ed6Aik9GLEz for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:02:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F07540C3D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=54.204.34.129
X-Greylist: delayed 76 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 17 Dec 2026 03:02:11 UTC
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=linux.spacemit.com
 header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412
 header.b=YnxWuuBT
Received-SPF: Pass (sender SPF authorized) identity=helo;
 client-ip=54.204.34.129; helo=smtpbguseast1.qq.com;
 envelope-from=goumin@linux.spacemit.com; receiver=<UNKNOWN> 
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0F07540C3D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797476391;
 bh=EHsuVwBGxtPvq0Ti8EUWGpR0mU9CMPDXooKQPSF3vMo=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=YnxWuuBTAmvCKNSrHeJkpI0IXprN52A/RkxFwCWay8eQsA3DAG7EcQd5m4iW1Vol0
 VFPB2bgPTMxwWUfzW3Eod7j2IW4ahj13aJw6AMcucFDgh64tRQHX5/47Cr2S/GGbwE
 elesw/FHdX2/BaHcTHQWlgBYJSQIbA/TTGgfrPGg=
X-QQ-mid: esmtpsz19t1797476384t5f09b480
X-QQ-Originating-IP: /hn0gIME5JL3Og6xm+W0v5PeZFM2kkK5GIFDeyt9FfU=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 17 Dec 2026 10:59:41 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14072362268075542226
EX-QQ-RecipientCnt: 19
From: Gou Min <goumin@linux.spacemit.com>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>,
 Dave Klotz <DaveWK225@protonmail.com>, Inochi Amaoto <inochiama@gmail.com>,
 Jennifer Berringer <jberring@redhat.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Gou Min <goumin@linux.spacemit.com>
Subject: [PATCH 2/8] phy: spacemit: Add SpacemiT K3 Combo PHY driver
Date: Thu, 17 Dec 2026 10:59:31 +0800
Message-ID: <2E76E5DAF7D52220+20261217025937.2239726-2-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
References: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: NpwLs+EI9KdrfArJz87w3pKyNzdZuiPJ5liH7xS0MhN7rJhowYxLn41q
 z9B2yjlZ0RpMjitkyGzZ2KHyuHFfD7rOx7liLpNaai3R11boiuap+4IRbn0W4mNQ0dQTwVG
 FZ80F2d1ch1fDAwTQxywccZg1C/Cx8JMF3FdjsSHAZ5XD6VuhApFzCfH5mHs8r3HF5Umxd9
 ojO51lUq8GLqsVXEaxxkOXVeQqFcdTQNR5T4bQSunWh2E/ZiPDBqv7aUYpjH+YFudFj67vg
 /wXvKeMuvJKy1LptSDFnbSdenzMuuAwXPoAXIQZGqaF2xynOQDtFfdmF6zQgYv3oGrw7B0q
 2ZEytabb4VzRk6lx58UG3/NV2bhGnDHHwV1kl8v09J5/VjKdK6p6W+gLZEO91SaW578Cxk2
 IPp2twv4mlHpxDSsgj7hDxptS+gCwvZAlQwM0v5C21HCQoG5HzzbzspF2A163xuqw3kr4tH
 kFZS6om/MjPcTf6WPTGm/XtC0T5P3sdsWe5vKPkUxJWDVY43aHJDCo97cVSLczQGXqae6Rf
 aI7dxcWux/X3YLf+Z0LlR3U6qsJdvKi3oPdob36UaAnZl2CcycLXal8gl/mZ9WCXPmBl1ae
 is3EVHkxBREjmp3i1Drni9pZv+zkgFbiaV0fFUNCa4KD5cdq9qVm3yWLi6QxPwmxG5SBIQ6
 opCTjkdCglHphjinuDIReHLcuF0ExbufzcExbgzOhFn4RrYrHEWD4iWW2PG7hpHOiuMWGlF
 UJWvCwIjwFkcSunxZGpHpvY7PBnI+6KG0ASKK9xhlkTV6BHb03iCekJMsl+bwZuFa+MMvre
 O848/2tdvewtF3NmNX+vNiurb7C8f5cgulRhNPtITqRGKH101Og6bULtVB/JPt1gqcL714g
 W78LxQCoC2RS5XjDtAHh/+2btlHINRBalEbdZM4YiJVjyF3ZMPcgPCm5tqlD1CbuNOYshn6
 AEvqZRlLdeS9q/2YzTxwOFa9QclzivIHOoe8YiOPs9nq6Nf5qib+wuMe1ApoYSp/jcSvv5Q
 Erki7LTJeij0kh5gOAJ4FPDLtzr60PlnDYvBDpPw4Ab0neLYEN+2Z7gU+HDA6cw2JfDGz6/
 DV88tOPJNL4gcrs7kbDeUU9TGGF4na2JVVMZ7V8ZsviTKZiVxN+s/YvmspPBY/aqnkbZVja
 jwziJ8CL2i8ZNGqQhRjXyOS+SDWcH54yNUCX
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:33:11 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a generic PHY driver for the SpacemiT K3 PCIe/USB3 Combo PHY
("spacemit,k3-combo-phy"), ported from upstream Linux
drivers/phy/spacemit/phy-k3-combo.c and phy-k3-common.c [1].

The driver configures the APMU lane multiplexing matrix, performs shared
termination calibration via the APB SPARE syscon, validates consumer
phandle arguments against the configured lane matrix, and initializes
PCIe lane groups through PLL lock. USB3 lane initialization is left out
for now and returns -EOPNOTSUPP until a U-Boot K3 USB3 consumer uses the
combo PHY.

Link: https://git.kernel.org/torvalds/c/7a099760ea63 [1]
Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
 MAINTAINERS                         |   2 +-
 drivers/phy/spacemit/Kconfig        |   7 +
 drivers/phy/spacemit/Makefile       |   1 +
 drivers/phy/spacemit/phy-k3-combo.c | 397 ++++++++++++++++++++++++++++
 4 files changed, 406 insertions(+), 1 deletion(-)
 create mode 100644 drivers/phy/spacemit/phy-k3-combo.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 1c9f399528d..37ac1647042 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1557,7 +1557,7 @@ M:	Yixun Lan <dlan@kernel.org>
 S:	Maintained
 T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git
 F:	arch/riscv/dts/k1-*-u-boot.dtsi
-F:	drivers/phy/spacemit/phy-k1-usb2.c
+F:	drivers/phy/spacemit/
 N:	spacemit
 K:	spacemit
 
diff --git a/drivers/phy/spacemit/Kconfig b/drivers/phy/spacemit/Kconfig
index 16e9ece073e..6f03bb4050e 100644
--- a/drivers/phy/spacemit/Kconfig
+++ b/drivers/phy/spacemit/Kconfig
@@ -19,3 +19,10 @@ config PHY_SPACEMIT_K1_USB2
 	  configures the PLL for the 24 MHz reference clock, releases the
 	  internal resets and enables the PHY clocks before the controller
 	  is started.
+
+config PHY_SPACEMIT_K3_COMBO
+	bool "SpacemiT K3 PCIe/USB3 Combo PHY driver"
+	depends on PHY
+	help
+	  Enable support for the PCIe/USB3 Combo PHY integrated in the
+	  SpacemiT K3 SoC.
diff --git a/drivers/phy/spacemit/Makefile b/drivers/phy/spacemit/Makefile
index cad47d11bfa..84dd05f1db7 100644
--- a/drivers/phy/spacemit/Makefile
+++ b/drivers/phy/spacemit/Makefile
@@ -1,2 +1,3 @@
 obj-$(CONFIG_PHY_SPACEMIT_K1_PCIE) += phy-k1-pcie.o
 obj-$(CONFIG_PHY_SPACEMIT_K1_USB2) += phy-k1-usb2.o
+obj-$(CONFIG_PHY_SPACEMIT_K3_COMBO) += phy-k3-combo.o
diff --git a/drivers/phy/spacemit/phy-k3-combo.c b/drivers/phy/spacemit/phy-k3-combo.c
new file mode 100644
index 00000000000..1eef13254a1
--- /dev/null
+++ b/drivers/phy/spacemit/phy-k3-combo.c
@@ -0,0 +1,397 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SpacemiT K3 PCIe/USB3 Combo PHY driver
+ *
+ * Ported from the Linux SpacemiT K3 Combo PHY driver:
+ * Copyright (c) 2025-2026 SpacemiT Technology Co. Ltd
+ */
+
+#include <asm/io.h>
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <dm/ofnode.h>
+#include <errno.h>
+#include <generic-phy.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/iopoll.h>
+
+#include <dt-bindings/phy/phy.h>
+
+/* APMU lane matrix configuration */
+#define PMUA_PCIE_SUBSYS_MGMT		0x1d8
+#define PU_MATRIX_CONF_MASK		GENMASK(4, 0)
+
+/* APB_SPARE calibration registers */
+#define APB_SPARE_PU_CAL		0x178
+#define PU_CAL				BIT(17)
+
+#define APB_SPARE_RCAL_HSIO		0x17c
+#define APB_SPARE_PU_CAL_DONE		BIT(8)
+#define RCAL_OVRD_PTRIM			GENMASK(23, 20)
+#define RCAL_OVRD_NTRIM			GENMASK(27, 24)
+#define RCAL_OVRD_PTRIM_EN		BIT(28)
+#define RCAL_OVRD_NTRIM_EN		BIT(29)
+#define RCAL_OVRD_STABLE_VAL		BIT(30)
+#define RCAL_OVRD_STABLE_EN		BIT(31)
+
+#define RCAL_OVRD_TRIM_EN		(RCAL_OVRD_NTRIM_EN | RCAL_OVRD_PTRIM_EN)
+#define RCAL_OVRD_TRIM_MASK		(RCAL_OVRD_NTRIM | RCAL_OVRD_PTRIM)
+#define RCAL_OVRD_NTRIM_FALLBACK	0x6
+#define RCAL_OVRD_PTRIM_FALLBACK	0xa
+
+/* Per-lane PHY registers */
+#define PHY_RESET_CFG			0x0004
+#define PHY_RESET_EN_SD_AFTER_LOCK	BIT(6)
+
+#define PCIE_PU_ADDR_CLK_CFG		0x0008
+#define PHY_CLK_PLL_READY		BIT(0)
+#define CFG_SW_PHY_INIT_DONE		BIT(11)
+
+#define PHY_MODE_CFG			0x000c
+#define PHY_MODE_DYNAMIC_LOCK		BIT(2)
+
+#define PHY_PU_SEL			0x0040
+#define PHY_PU_TX_SEND_DUMMY_DATA	BIT(13)
+
+#define PCIE_RX_REG1			0x0050
+#define PCIE_RX_REFCLK_MODE		GENMASK(1, 0)
+#define PCIE_RX_REFCLK_MODE_DRIVER	1
+#define PCIE_RX_SEL_TRI_CODE		BIT(2)
+#define PCIE_RX_LEGACY			GENMASK(15, 8)
+#define PCIE_RX_LEGACY_DEFAULT		0x65
+
+#define PHY_PLL_REG1			0x0058
+#define PHY_PLL_FREF_MASK		GENMASK(15, 12)
+#define PHY_PLL_FREF_24M_PCIE		0x2
+#define PHY_PLL_SSC_DEP_SEL		GENMASK(27, 24)
+
+#define PHY_PLL_REG2			0x005c
+#define PHY_PLL_REFCLK_EN		BIT(20)
+#define PHY_PLL_SEL_REF100		BIT(21)
+
+/* PCIe RX analog tuning parameters */
+#define PHY_RX_REG_A			0x0060
+#define PHY_RX_REG0_MASK		GENMASK(7, 0)
+#define PHY_RX_REG1_MASK		GENMASK(15, 8)
+#define PHY_RX_REG2_MASK		GENMASK(23, 16)
+#define PHY_RX_REG3_MASK		GENMASK(31, 24)
+#define PHY_RX_PCIE_REG0_VAL		0x10
+#define PHY_RX_PCIE_REG1_VAL		0x78
+#define PHY_RX_PCIE_REG2_VAL		0x98
+#define PHY_RX_PCIE_REG3_VAL		0xdf
+
+#define PHY_RX_REG_B			0x0064
+#define PHY_RX_REG4_MASK		GENMASK(7, 0)
+#define PHY_RX_REG5_MASK		GENMASK(15, 8)
+#define PHY_RX_REG6_MASK		GENMASK(23, 16)
+#define PHY_RX_REGB_MASK		GENMASK(23, 0)
+#define PHY_RX_PCIE_REG4_VAL		0xb4
+#define PHY_RX_PCIE_REG5_VAL		0x88
+#define PHY_RX_PCIE_REG6_VAL		0x28
+
+#define PCIE_POLL_DELAY_US		500
+#define PCIE_PLL_TIMEOUT_US		500000
+#define PU_CAL_TIMEOUT_US		2000000
+
+#define COMBPHY_MAX_SUBPHYS		6
+#define COMBPHY_MAX_LANES		2
+
+struct k3_phy_lane_group_data {
+	u32 lanes;
+	u8 config;
+	u8 mask;
+	u32 offsets[COMBPHY_MAX_LANES];
+};
+
+struct k3_lane_group {
+	const struct k3_phy_lane_group_data *data;
+	bool is_pcie;
+};
+
+struct k3_combo_phy {
+	void __iomem *base;
+	void __iomem *apmu_base;
+	void __iomem *apb_spare;
+	struct k3_lane_group groups[COMBPHY_MAX_SUBPHYS];
+};
+
+/*
+ * Sub-PHYs 0, 1, and 5 are dedicated PCIe lanes (not USB3-muxable), so
+ * mask = 0x00 and config = 0xff ensure the USB3 match check is always false.
+ */
+static const struct k3_phy_lane_group_data k3_combphy_lane_datas[COMBPHY_MAX_SUBPHYS] = {
+	[0] = {
+		.lanes = 2,
+		.config = 0xff,
+		.mask = 0x00,
+		.offsets = { 0x0, 0x400 },
+	},
+	[1] = {
+		.lanes = 2,
+		.config = 0xff,
+		.mask = 0x00,
+		.offsets = { 0x100000, 0x100400 },
+	},
+	[2] = {
+		.lanes = 1,
+		.config = 0x14,
+		.mask = 0x14,
+		.offsets = { 0x200000 },
+	},
+	[3] = {
+		.lanes = 1,
+		.config = 0x12,
+		.mask = 0x12,
+		.offsets = { 0x300000 },
+	},
+	[4] = {
+		.lanes = 1,
+		.config = 0x11,
+		.mask = 0x11,
+		.offsets = { 0x400000 },
+	},
+	[5] = {
+		.lanes = 1,
+		.config = 0xff,
+		.mask = 0x00,
+		.offsets = { 0x500000 },
+	},
+};
+
+static void k3_phy_calibrate(struct udevice *dev, struct k3_combo_phy *priv)
+{
+	u32 val;
+	int ret;
+
+	val = readl(priv->apb_spare + APB_SPARE_RCAL_HSIO);
+	if (val & APB_SPARE_PU_CAL_DONE)
+		return;
+
+	setbits_le32(priv->apb_spare + APB_SPARE_PU_CAL, PU_CAL);
+
+	ret = readl_poll_sleep_timeout(priv->apb_spare + APB_SPARE_RCAL_HSIO,
+				       val, val & APB_SPARE_PU_CAL_DONE,
+				       PCIE_POLL_DELAY_US, PU_CAL_TIMEOUT_US);
+	if (ret) {
+		dev_warn(dev,
+			 "PHY calibration timed out, using fallback trim values\n");
+		clrsetbits_le32(priv->apb_spare + APB_SPARE_RCAL_HSIO,
+				RCAL_OVRD_TRIM_EN | RCAL_OVRD_STABLE_VAL |
+				RCAL_OVRD_TRIM_MASK | RCAL_OVRD_STABLE_EN,
+				RCAL_OVRD_TRIM_EN | RCAL_OVRD_STABLE_VAL |
+				FIELD_PREP(RCAL_OVRD_NTRIM,
+					   RCAL_OVRD_NTRIM_FALLBACK) |
+				FIELD_PREP(RCAL_OVRD_PTRIM,
+					   RCAL_OVRD_PTRIM_FALLBACK) |
+				RCAL_OVRD_STABLE_EN);
+	}
+}
+
+static int k3_pcie_phy_init(struct k3_combo_phy *priv, struct phy *phy)
+{
+	const struct k3_phy_lane_group_data *data = priv->groups[phy->id].data;
+	void __iomem *phy_base = priv->base + data->offsets[0];
+	u32 val;
+	int ret;
+	u32 i;
+
+	clrsetbits_le32(phy_base + PHY_PLL_REG1, PHY_PLL_FREF_MASK,
+			FIELD_PREP(PHY_PLL_FREF_MASK, PHY_PLL_FREF_24M_PCIE));
+
+	clrbits_le32(phy_base + PHY_PLL_REG2, PHY_PLL_SEL_REF100);
+
+	for (i = 0; i < data->lanes; i++) {
+		void __iomem *lane_base = priv->base + data->offsets[i];
+
+		clrbits_le32(lane_base + PCIE_RX_REG1, PCIE_RX_REFCLK_MODE);
+	}
+
+	setbits_le32(phy_base + PHY_PLL_REG2, PHY_PLL_REFCLK_EN);
+
+	/* Select internal refclk driver mode on lane 0 after enabling refclk */
+	val = FIELD_PREP(PCIE_RX_REFCLK_MODE, PCIE_RX_REFCLK_MODE_DRIVER) |
+	      PCIE_RX_SEL_TRI_CODE |
+	      FIELD_PREP(PCIE_RX_LEGACY, PCIE_RX_LEGACY_DEFAULT);
+	writel(val, phy_base + PCIE_RX_REG1);
+
+	/* Disable SSC on lane 0 */
+	clrbits_le32(phy_base + PHY_PLL_REG1, PHY_PLL_SSC_DEP_SEL);
+
+	for (i = 0; i < data->lanes; i++) {
+		void __iomem *lane_base = priv->base + data->offsets[i];
+
+		/* Send dummy data while idle to avoid unaligned TX output */
+		setbits_le32(lane_base + PHY_PU_SEL,
+			     PHY_PU_TX_SEND_DUMMY_DATA);
+
+		/* Disable sampling data after CDR lock */
+		clrbits_le32(lane_base + PHY_RESET_CFG,
+			     PHY_RESET_EN_SD_AFTER_LOCK);
+
+		/* Enable dynamic lock */
+		setbits_le32(lane_base + PHY_MODE_CFG, PHY_MODE_DYNAMIC_LOCK);
+
+		val = FIELD_PREP(PHY_RX_REG0_MASK, PHY_RX_PCIE_REG0_VAL) |
+		      FIELD_PREP(PHY_RX_REG1_MASK, PHY_RX_PCIE_REG1_VAL) |
+		      FIELD_PREP(PHY_RX_REG2_MASK, PHY_RX_PCIE_REG2_VAL) |
+		      FIELD_PREP(PHY_RX_REG3_MASK, PHY_RX_PCIE_REG3_VAL);
+		writel(val, lane_base + PHY_RX_REG_A);
+
+		clrsetbits_le32(lane_base + PHY_RX_REG_B, PHY_RX_REGB_MASK,
+				FIELD_PREP(PHY_RX_REG4_MASK,
+					   PHY_RX_PCIE_REG4_VAL) |
+				FIELD_PREP(PHY_RX_REG5_MASK,
+					   PHY_RX_PCIE_REG5_VAL) |
+				FIELD_PREP(PHY_RX_REG6_MASK,
+					   PHY_RX_PCIE_REG6_VAL));
+
+		setbits_le32(lane_base + PCIE_PU_ADDR_CLK_CFG,
+			     CFG_SW_PHY_INIT_DONE);
+	}
+
+	ret = readl_poll_sleep_timeout(phy_base + PCIE_PU_ADDR_CLK_CFG, val,
+				       val & PHY_CLK_PLL_READY,
+				       PCIE_POLL_DELAY_US, PCIE_PLL_TIMEOUT_US);
+	if (ret) {
+		dev_err(phy->dev, "PHY %lu PLL lock timeout\n", phy->id);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int k3_combo_phy_init(struct phy *phy)
+{
+	struct k3_combo_phy *priv = dev_get_priv(phy->dev);
+
+	if (phy->id >= COMBPHY_MAX_SUBPHYS)
+		return -EINVAL;
+
+	if (!priv->groups[phy->id].is_pcie)
+		return -EOPNOTSUPP;
+
+	return k3_pcie_phy_init(priv, phy);
+}
+
+static int k3_combo_phy_of_xlate(struct phy *phy,
+				 struct ofnode_phandle_args *args)
+{
+	struct k3_combo_phy *priv = dev_get_priv(phy->dev);
+	u32 phy_id, phy_type;
+	bool is_pcie;
+
+	if (args->args_count != 2) {
+		dev_err(phy->dev, "Invalid number of PHY arguments: %d\n",
+			args->args_count);
+		return -EINVAL;
+	}
+
+	phy_id = args->args[0];
+	phy_type = args->args[1];
+
+	if (phy_id >= COMBPHY_MAX_SUBPHYS) {
+		dev_err(phy->dev, "Invalid PHY id: %u\n", phy_id);
+		return -EINVAL;
+	}
+
+	is_pcie = priv->groups[phy_id].is_pcie;
+	if ((is_pcie && phy_type != PHY_TYPE_PCIE) ||
+	    (!is_pcie && phy_type != PHY_TYPE_USB3)) {
+		dev_err(phy->dev, "PHY %u mode mismatch (requested %u, configured %s)\n",
+			phy_id, phy_type, is_pcie ? "pcie" : "usb3");
+		return -EINVAL;
+	}
+
+	if (phy_type != PHY_TYPE_PCIE) {
+		dev_err(phy->dev, "PHY %u USB3 mode is not supported\n",
+			phy_id);
+		return -EOPNOTSUPP;
+	}
+
+	phy->id = phy_id;
+
+	return 0;
+}
+
+static const struct phy_ops k3_combo_phy_ops = {
+	.of_xlate	= k3_combo_phy_of_xlate,
+	.init		= k3_combo_phy_init,
+};
+
+static int k3_combo_phy_probe(struct udevice *dev)
+{
+	struct k3_combo_phy *priv = dev_get_priv(dev);
+	struct ofnode_phandle_args args;
+	fdt_addr_t addr;
+	u32 config;
+	int ret;
+	u32 i;
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	ret = dev_read_phandle_with_args(dev, "spacemit,apb-spare", NULL, 0, 0,
+					 &args);
+	if (ret) {
+		dev_err(dev, "Failed to find spacemit,apb-spare: %d\n", ret);
+		return ret;
+	}
+
+	addr = ofnode_get_addr(args.node);
+	if (addr == FDT_ADDR_T_NONE)
+		return -EINVAL;
+	priv->apb_spare = (void __iomem *)addr;
+
+	ret = dev_read_phandle_with_args(dev, "spacemit,apmu", NULL, 1, 0,
+					 &args);
+	if (ret) {
+		dev_err(dev, "Failed to find spacemit,apmu: %d\n", ret);
+		return ret;
+	}
+
+	if (args.args_count != 1)
+		return -EINVAL;
+
+	addr = ofnode_get_addr(args.node);
+	if (addr == FDT_ADDR_T_NONE)
+		return -EINVAL;
+	priv->apmu_base = (void __iomem *)addr;
+	config = args.args[0];
+
+	if (config & ~PU_MATRIX_CONF_MASK) {
+		dev_err(dev, "Invalid APMU lane config: 0x%x\n", config);
+		return -EINVAL;
+	}
+
+	clrsetbits_le32(priv->apmu_base + PMUA_PCIE_SUBSYS_MGMT,
+			PU_MATRIX_CONF_MASK, config);
+
+	k3_phy_calibrate(dev, priv);
+
+	for (i = 0; i < COMBPHY_MAX_SUBPHYS; i++) {
+		const struct k3_phy_lane_group_data *data =
+			&k3_combphy_lane_datas[i];
+		bool is_usb = (config & data->mask) == data->config;
+
+		priv->groups[i].data = data;
+		priv->groups[i].is_pcie = !is_usb;
+	}
+
+	return 0;
+}
+
+static const struct udevice_id k3_combo_phy_ids[] = {
+	{ .compatible = "spacemit,k3-combo-phy" },
+	{ }
+};
+
+U_BOOT_DRIVER(k3_combo_phy) = {
+	.name		= "k3_combo_phy",
+	.id		= UCLASS_PHY,
+	.of_match	= k3_combo_phy_ids,
+	.ops		= &k3_combo_phy_ops,
+	.probe		= k3_combo_phy_probe,
+	.priv_auto	= sizeof(struct k3_combo_phy),
+};
-- 
2.34.1

