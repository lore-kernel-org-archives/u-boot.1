Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A1F606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FJSWR7HX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE7EF82419;
	Fri, 18 Dec 2026 14:19:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GT_6BzQeFjTU; Fri, 18 Dec 2026 14:19:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C98482377
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603593;
	b=DzaTOObiEYx1AE5Cc+TDua2hkcyc19Y03/yuTcQOeqAxTcgEoydleWIU0Z9zGJ3kIjal
	 g0i5r3C0rFpp/cLUzfKegUons9D4TN9DLSnJYZow84PSXB9msD11M7J1KoSAcnZdbB/bl
	 X/80oreWPEI/9IVBCuX2qe32TrS0/YVtcE5tRrlTaFbLecsUf0neVpCGO1uv5ZiLqEiNK
	 NhRvjZKZyCyHl4l5/OHCk69oSB/gN8S58MQlYPFxYSQkNw04X5jLvzA6p/msvMi/rh5Vl
	 +W+KBvqRRFdNqSgtXPlcPfGKCU9Fcz6OX89lxTYPVzC6XG3oBQE4GiCVgZNwmNFJLBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603593;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fPZJEZlaQltqhcKBkuCAbGEQWIJcQTcS92lteW4sAsA=;
	b=skVVy/vtGnUQuCr94u4kv7mUvUgJP+uVZXf3SkOLFKCHL5XWp9p81a+Z/Uc5Pyd3QVMM
	 NdZGc0y2vdxkmZI8JUJ4pEfD8/1qD/KvIfbMetw589teFvW9864/rwiuHgRLftR+cZqQU
	 /StIfp0lrJxeBQItbZtFc++mAxyGecIB6e4X+nNgYvIacbVa+zBYGAgX4EUvOq7bxLjKJ
	 sg33IOT4lAoDL85VXXqukuitu5bNtppqt870zlUebfnhMojVVr1LTSjVHABifL1tG0Y4D
	 5fO0SoPYDhC3cWEnXUjaoPD8zPO03vZbhRaGgdJQaVjVNBwiuJ/4rm46+ZoH1NftRVg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603593;
	bh=fPZJEZlaQltqhcKBkuCAbGEQWIJcQTcS92lteW4sAsA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FJSWR7HX5RJcCLBS5bzqbHa19Zlz9LcrUrZYuL6RlFAV8M+USASLwb9XMbR+A4uMo
	 7LG42g0iyqsj9kiNygYcQUrhOLWUiiDdZ+gQNsNO+aHDSy0bF4vN3uslEAEaYBUEsC
	 vuq76m0cYqHtR74CljNM4tTsorRGLdABw4g0pHLW7064qDk1MzCa/MwqdjVCXMQcGR
	 DrqFb49x1LKiTIcWPJmpBxd4j7zvBzBGw2e868mJcDSuVDR+qW+nfVitoKDnCLeIYR
	 Alx003hOrZiJnliwzi+R3ejb5V1qrpouuWwO+Pp1n9c1ld74+3x10DVcSiy+gI0NvD
	 NZjKPu1O53gvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2C98482377;
	Fri, 18 Dec 2026 14:19:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 65CBAF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6077840F8A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a5Hj8yym1VjM for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 924DA40E53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 924DA40E53
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:34 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1G-00ASNf-39;
 Fri, 18 Dec 2026 14:29:11 +0100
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
Subject: [PATCH 07/16] sysreset: add a driver for the DSP Group DVF99
Date: Fri, 18 Dec 2026 14:28:50 +0100
Message-Id: <20261218132859.1113365-8-john@phrozen.org>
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

The clock management unit of the DVF99 restarts the system when
software writes two keys to its software reset register.

The clock driver binds this driver to the node of the unit.

Signed-off-by: John Crispin <john@phrozen.org>
---
 drivers/sysreset/Kconfig          |  7 ++++
 drivers/sysreset/Makefile         |  1 +
 drivers/sysreset/sysreset_dvf99.c | 62 +++++++++++++++++++++++++++++++
 3 files changed, 70 insertions(+)
 create mode 100644 drivers/sysreset/sysreset_dvf99.c

diff --git a/drivers/sysreset/Kconfig b/drivers/sysreset/Kconfig
index bc34bc60177..700d5eac9d4 100644
--- a/drivers/sysreset/Kconfig
+++ b/drivers/sysreset/Kconfig
@@ -80,6 +80,13 @@ config SYSRESET_CV1800B
 	  Enable system reset and power control through the RTC subsystem
 	  found on Sophgo CV1800 series SoCs.
 
+config SYSRESET_DVF99
+	bool "Enable support for DSP Group DVF99 system reset"
+	default ARCH_DVF99
+	help
+	  Enable the software reset of the system through the clock
+	  management unit of the DSP Group DVF99 SoCs.
+
 config POWEROFF_GPIO
 	bool "Enable support for GPIO poweroff driver"
 	depends on DM_GPIO
diff --git a/drivers/sysreset/Makefile b/drivers/sysreset/Makefile
index d18a5d52360..23bcf174d64 100644
--- a/drivers/sysreset/Makefile
+++ b/drivers/sysreset/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_ARCH_ROCKCHIP) += sysreset_rockchip.o
 obj-$(CONFIG_ARCH_STI) += sysreset_sti.o
 obj-$(CONFIG_SANDBOX) += sysreset_sandbox.o
 obj-$(CONFIG_SYSRESET_CV1800B) += sysreset_cv1800b.o
+obj-$(CONFIG_SYSRESET_DVF99) += sysreset_dvf99.o
 obj-$(CONFIG_$(PHASE_)POWEROFF_GPIO) += poweroff_gpio.o
 obj-$(CONFIG_$(PHASE_)SYSRESET_GPIO) += sysreset_gpio.o
 obj-$(CONFIG_$(PHASE_)SYSRESET_MAX77663) += sysreset_max77663.o
diff --git a/drivers/sysreset/sysreset_dvf99.c b/drivers/sysreset/sysreset_dvf99.c
new file mode 100644
index 00000000000..a65a71cacbd
--- /dev/null
+++ b/drivers/sysreset/sysreset_dvf99.c
@@ -0,0 +1,62 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <dm.h>
+#include <errno.h>
+#include <sysreset.h>
+#include <asm/io.h>
+#include <linux/bitops.h>
+
+#define CMU_SWSYSRST		0x40
+#define CMU_SWSYSRST_KEY1	0x7496398b
+#define CMU_SWSYSRST_KEY2	0xb5c9c674
+#define CMU_RSTSR		0x48
+#define CMU_RSTSR_RST_FLAGS	GENMASK(5, 3)
+
+struct dvf99_sysreset_priv {
+	void __iomem *base;
+};
+
+static int dvf99_sysreset_request(struct udevice *dev, enum sysreset_t type)
+{
+	struct dvf99_sysreset_priv *priv = dev_get_priv(dev);
+
+	switch (type) {
+	case SYSRESET_WARM:
+	case SYSRESET_COLD:
+		break;
+	default:
+		return -EPROTONOSUPPORT;
+	}
+
+	setbits_le32(priv->base + CMU_RSTSR, CMU_RSTSR_RST_FLAGS);
+	writel(CMU_SWSYSRST_KEY1, priv->base + CMU_SWSYSRST);
+	writel(CMU_SWSYSRST_KEY2, priv->base + CMU_SWSYSRST);
+
+	return -EINPROGRESS;
+}
+
+static int dvf99_sysreset_probe(struct udevice *dev)
+{
+	struct dvf99_sysreset_priv *priv = dev_get_priv(dev);
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	return 0;
+}
+
+static struct sysreset_ops dvf99_sysreset_ops = {
+	.request = dvf99_sysreset_request,
+};
+
+U_BOOT_DRIVER(dvf99_sysreset) = {
+	.name = "dvf99_sysreset",
+	.id = UCLASS_SYSRESET,
+	.probe = dvf99_sysreset_probe,
+	.ops = &dvf99_sysreset_ops,
+	.priv_auto = sizeof(struct dvf99_sysreset_priv),
+};
-- 
2.34.1

