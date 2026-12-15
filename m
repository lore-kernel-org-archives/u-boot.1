Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C72606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 17:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VLNzIPWZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ7IPcJ8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5721260B10;
	Tue, 15 Dec 2026 17:16:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dRuXG0Jcga3F; Tue, 15 Dec 2026 17:16:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0599F60B1D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797354994;
	b=E2yWJxqG43qhXziYkROFyL5gmyEWtfR5x3Zi8d1mM53janrOroOVRJnbKp/7PvKC78Zr
	 TGtzqsvq1DKoOZL3Dc5TIZIp6UC5bSRDUwlDDbElKRSuRW53dwdzFCdpZJKY+ramHN9/K
	 6jJykMQUY6sL/hFnrxqVCdYpHTdWyeRkXFsazSTe+rEgIIdCY8U4wJ4s55acSs0Ue46GP
	 wGXyBo7FbMCa1XdUbVjFKQiTAtd3o8wPpz7txSN3vjhu7QKsugNcI4srmSRV6c+T5ZAhb
	 /KhNFSXbEm0QSLotrVXbcf27omqeAWkifaaQ3BRFflstm0jk/6PR7CJhG0opRYjvbYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797354994;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ujuFTZOXEbutXOu/6ORscCt2vxJFZdnONZbDwOoUY2A=;
	b=dENqoG/3XGdQ6f8eXWBFiuXAuQIik34USMhbOJOmxLTo9u04L4mqI0qkvvC6ZyGYMjkO
	 mu14x6HwXz01z3IJF110guYvFcm/3RZ0TPXIOq94iDPU8oWXay//GPBwTTIE337OOy4Lb
	 hw7pIo58V3cXVl3T8viHKiQ9Nh+sq5JJJxCLBF1RN2uPh99kXzdu0rQBVGk+kayQtR04X
	 Ak7Jwz2JcA5RiJ4JmF3qp183Lj9z38iEdOVPn6O2sV1F/V+gKYA3jXkfurU2A+j4JkI7v
	 YI0voUDanpERaG4ZuII/QPkwNrDbwFYMpLDzcGN0waYCO1fAJh2KXfsNYge4HE69ehA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797354994;
	bh=ujuFTZOXEbutXOu/6ORscCt2vxJFZdnONZbDwOoUY2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VLNzIPWZ6WTDuJkAYmQLQ5gxgR35rw2Eym+8pBy8yU3Et4MKWJSKr2Bi+xOMzMQSp
	 /Hag582MNki5PnM6LBGkYtNh8uADhAbBR2WAzeT4Iwh5kNxrVydSNrSIe2F8r6Ovp5
	 SQMG9VLlnI5heRjvFMbtBfFRn8hVPfAp/LsSLKp/CiCCLTZqhl5vFb2IRe8quVaVnB
	 /Q6f0ddys1JKI9tUiC2WWoocqKYGRlos7OETWO8VDvgcf3Ydi+sN13G2eW6szCq8Oi
	 eSk1AaatCZ1Bwak3VMU5YEjCbFvy971nhI8tl6xhVCzUCdXw6z+cqp1uiNCXhfZdQ6
	 u0M7xRZm9YkBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0599F60B1D;
	Tue, 15 Dec 2026 17:16:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EED8BF3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E010E40580
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mNP2ejcd9ivS for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 17:16:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB6E940B79
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=SZ7IPcJ8
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EB6E940B79
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5B1D1625BE;
 Tue, 15 Dec 2026 17:16:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F1B1F00936;
 Tue, 15 Dec 2026 17:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354986;
 bh=ujuFTZOXEbutXOu/6ORscCt2vxJFZdnONZbDwOoUY2A=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=SZ7IPcJ8Fkjk+gBQXOJAPEbdIDzmSMbiATkuZ4ALDjyOpfSJGbh28EgWxK3fpRlCA
 AvbHMGhw+UgSAWRNgnKdeaXhmd07XQWREujBAEZkioFiBqHgQSzgMc3i9XQl+pjoGe
 V9o4zdyqkRH+ApyDdI2DNI2EPeUJfUjJHD3ibKmh5eZ8qR9KqBxq5n2JfcClxzaMuZ
 e5PtLh9ckNaqC8zqoaNf7rMaXz1K9Em+CTrsnRjlNHda8p8tozduDHF4x1GYxaX8yK
 u5s3m28BeawQ+L8NEnpQWsU+909O0QqQ8WpRy44/3Oi8usaiR4T0WHNPGVOeWR+0nb
 Hh6k8te2FTpCg==
From: Conor Dooley <conor@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: conor@kernel.org, Conor Dooley <conor.dooley@microchip.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>
Subject: [PATCH v1 2/5] pinctrl: add pic64gx "gpio2" pinmux driver
Date: Tue, 15 Dec 2026 17:16:02 +0000
Message-ID: <20261215171608.2884526-3-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215171608.2884526-1-conor@kernel.org>
References: <20261215171608.2884526-1-conor@kernel.org>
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

The pic64gx has a second pinmux "downstream" of the iomux0 pinmux. The
documentation for the SoC provides no name for this device, but it is
used to swap pins between either GPIO controller #2 or select other
functions, hence the "gpio2" name. Add a driver for it.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/Kconfig                       |   1 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/microchip/Kconfig             |  17 +
 drivers/pinctrl/microchip/Makefile            |   3 +
 .../pinctrl/microchip/pinctrl-pic64gx-gpio2.c | 309 ++++++++++++++++++
 5 files changed, 331 insertions(+)
 create mode 100644 drivers/pinctrl/microchip/Kconfig
 create mode 100644 drivers/pinctrl/microchip/Makefile
 create mode 100644 drivers/pinctrl/microchip/pinctrl-pic64gx-gpio2.c

diff --git a/drivers/pinctrl/Kconfig b/drivers/pinctrl/Kconfig
index 04785a927fe..d3b545627a8 100644
--- a/drivers/pinctrl/Kconfig
+++ b/drivers/pinctrl/Kconfig
@@ -438,6 +438,7 @@ source "drivers/pinctrl/exynos/Kconfig"
 source "drivers/pinctrl/intel/Kconfig"
 source "drivers/pinctrl/mediatek/Kconfig"
 source "drivers/pinctrl/meson/Kconfig"
+source "drivers/pinctrl/microchip/Kconfig"
 source "drivers/pinctrl/mscc/Kconfig"
 source "drivers/pinctrl/mtmips/Kconfig"
 source "drivers/pinctrl/mvebu/Kconfig"
diff --git a/drivers/pinctrl/Makefile b/drivers/pinctrl/Makefile
index 23219626e39..2ebdfb11621 100644
--- a/drivers/pinctrl/Makefile
+++ b/drivers/pinctrl/Makefile
@@ -23,6 +23,7 @@ obj-$(CONFIG_PINCTRL_EXYNOS)		+= exynos/
 obj-$(CONFIG_PINCTRL_INTEL)		+= intel/
 obj-$(CONFIG_PINCTRL_K210)		+= pinctrl-k210.o
 obj-$(CONFIG_PINCTRL_MESON)		+= meson/
+obj-$(CONFIG_PINCTRL_MICROCHIP)		+= microchip/
 obj-$(CONFIG_PINCTRL_MSCC)		+= mscc/
 obj-$(CONFIG_PINCTRL_MTK)		+= mediatek/
 obj-$(CONFIG_PINCTRL_NOMADIK)		+= pinctrl-nomadik.o
diff --git a/drivers/pinctrl/microchip/Kconfig b/drivers/pinctrl/microchip/Kconfig
new file mode 100644
index 00000000000..2887f243ebc
--- /dev/null
+++ b/drivers/pinctrl/microchip/Kconfig
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+if MICROCHIP_MPFS
+
+config PINCTRL_MICROCHIP
+	bool
+
+config PINCTRL_PIC64GX
+	bool "pic64gx gpio2 pinctrl driver"
+	depends on PINCTRL_FULL
+	depends on PINCTRL_GENERIC
+	select REGMAP_MMIO
+	select PINCTRL_MICROCHIP
+	help
+	  This selects the pinctrl driver for gpio2 on pic64gx.
+
+endif
diff --git a/drivers/pinctrl/microchip/Makefile b/drivers/pinctrl/microchip/Makefile
new file mode 100644
index 00000000000..ae39bb4e65f
--- /dev/null
+++ b/drivers/pinctrl/microchip/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+obj-$(CONFIG_PINCTRL_PIC64GX)	+= pinctrl-pic64gx-gpio2.o
diff --git a/drivers/pinctrl/microchip/pinctrl-pic64gx-gpio2.c b/drivers/pinctrl/microchip/pinctrl-pic64gx-gpio2.c
new file mode 100644
index 00000000000..a46614edc57
--- /dev/null
+++ b/drivers/pinctrl/microchip/pinctrl-pic64gx-gpio2.c
@@ -0,0 +1,309 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <dm.h>
+#include <dm/device.h>
+#include <dm/device_compat.h>
+#include <dm/pinctrl.h>
+#include <syscon.h>
+
+#include <linux/bitfield.h>
+#include <linux/err.h>
+#include <linux/regmap.h>
+
+#define PIC64GX_PINMUX_REG 0x0
+
+struct pic64gx_gpio2_pinctrl {
+	struct regmap *regmap;
+};
+
+struct pic64gx_gpio2_pin_group {
+	const char *name;
+	const unsigned int *pins;
+	const unsigned int num_pins;
+	u32 mask;
+	u32 setting;
+};
+
+struct pic64gx_gpio2_function {
+	const char *name;
+	const char * const *groups;
+	const unsigned int num_groups;
+};
+
+/* Linux's pin data structure */
+struct pinctrl_pin_desc {
+	unsigned int number;
+	const char *name;
+};
+
+/* Linux's convenience macro to define a single named or anonymous pin descriptor */
+#define PINCTRL_PIN(a, b) { .number = a, .name = b }
+
+static const struct pinctrl_pin_desc pic64gx_gpio2_pins[] = {
+	PINCTRL_PIN(0, "E14"),
+	PINCTRL_PIN(1, "E15"),
+	PINCTRL_PIN(2, "F16"),
+	PINCTRL_PIN(3, "F17"),
+	PINCTRL_PIN(4, "D19"),
+	PINCTRL_PIN(5, "B18"),
+	PINCTRL_PIN(6, "B10"),
+	PINCTRL_PIN(7, "C14"),
+	PINCTRL_PIN(8, "E18"),
+	PINCTRL_PIN(9, "D18"),
+	PINCTRL_PIN(10, "E19"),
+	PINCTRL_PIN(11, "C7"),
+	PINCTRL_PIN(12, "D6"),
+	PINCTRL_PIN(13, "D7"),
+	PINCTRL_PIN(14, "C9"),
+	PINCTRL_PIN(15, "C10"),
+	PINCTRL_PIN(16, "A5"),
+	PINCTRL_PIN(17, "A6"),
+	PINCTRL_PIN(18, "D8"),
+	PINCTRL_PIN(19, "D9"),
+	PINCTRL_PIN(20, "B8"),
+	PINCTRL_PIN(21, "A8"),
+	PINCTRL_PIN(22, "C12"),
+	PINCTRL_PIN(23, "B12"),
+	PINCTRL_PIN(24, "A11"),
+	PINCTRL_PIN(25, "A10"),
+	PINCTRL_PIN(26, "D11"),
+	PINCTRL_PIN(27, "C11"),
+	PINCTRL_PIN(28, "B9"),
+};
+
+static const unsigned int pic64gx_gpio2_mdio0_pins[] = {
+	0, 1
+};
+
+static const unsigned int pic64gx_gpio2_mdio1_pins[] = {
+	2, 3
+};
+
+static const unsigned int pic64gx_gpio2_spi0_pins[] = {
+	4, 5, 10, 11
+};
+
+static const unsigned int pic64gx_gpio2_can0_pins[] = {
+	6, 24, 28
+};
+
+static const unsigned int pic64gx_gpio2_pcie_pins[] = {
+	7, 8, 9
+};
+
+static const unsigned int pic64gx_gpio2_qspi_pins[] = {
+	12, 13, 14, 15, 16, 17
+};
+
+static const unsigned int pic64gx_gpio2_uart3_pins[] = {
+	18, 19
+};
+
+static const unsigned int pic64gx_gpio2_uart4_pins[] = {
+	20, 21
+};
+
+static const unsigned int pic64gx_gpio2_can1_pins[] = {
+	22, 23, 25
+};
+
+static const unsigned int pic64gx_gpio2_uart2_pins[] = {
+	26, 27
+};
+
+#define PIC64GX_PINCTRL_GROUP(_name, _mask) { \
+	.name = "gpio_" #_name,	\
+	.pins = pic64gx_gpio2_##_name##_pins,	\
+	.num_pins = ARRAY_SIZE(pic64gx_gpio2_##_name##_pins), \
+	.mask = _mask,	\
+	.setting = 0x0,	\
+}, { \
+	.name = #_name,	\
+	.pins = pic64gx_gpio2_##_name##_pins,	\
+	.num_pins = ARRAY_SIZE(pic64gx_gpio2_##_name##_pins), \
+	.mask = _mask,	\
+	.setting = _mask,	\
+}
+
+static const struct pic64gx_gpio2_pin_group pic64gx_gpio2_pin_groups[] = {
+	PIC64GX_PINCTRL_GROUP(mdio0, BIT(0) | BIT(1)),
+	PIC64GX_PINCTRL_GROUP(mdio1, BIT(2) | BIT(3)),
+	PIC64GX_PINCTRL_GROUP(spi0, BIT(4) | BIT(5) | BIT(10) | BIT(11)),
+	PIC64GX_PINCTRL_GROUP(can0, BIT(6) | BIT(24) | BIT(28)),
+	PIC64GX_PINCTRL_GROUP(pcie, BIT(7) | BIT(8) | BIT(9)),
+	PIC64GX_PINCTRL_GROUP(qspi, GENMASK(17, 12)),
+	PIC64GX_PINCTRL_GROUP(uart3, BIT(18) | BIT(19)),
+	PIC64GX_PINCTRL_GROUP(uart4, BIT(20) | BIT(21)),
+	PIC64GX_PINCTRL_GROUP(can1, BIT(22) | BIT(23) | BIT(25)),
+	PIC64GX_PINCTRL_GROUP(uart2, BIT(26) | BIT(27)),
+};
+
+static const char * const pic64gx_gpio2_gpio_groups[] = {
+	"gpio_mdio0", "gpio_mdio1", "gpio_spi0", "gpio_can0", "gpio_pcie",
+	"gpio_qspi", "gpio_uart3", "gpio_uart4", "gpio_can1", "gpio_uart2"
+};
+
+static const char * const pic64gx_gpio2_mdio0_groups[] = {
+	"mdio0"
+};
+
+static const char * const pic64gx_gpio2_mdio1_groups[] = {
+	"mdio1"
+};
+
+static const char * const pic64gx_gpio2_spi0_groups[] = {
+	"spi0"
+};
+
+static const char * const pic64gx_gpio2_can0_groups[] = {
+	"can0"
+};
+
+static const char * const pic64gx_gpio2_pcie_groups[] = {
+	"pcie"
+};
+
+static const char * const pic64gx_gpio2_qspi_groups[] = {
+	"qspi"
+};
+
+static const char * const pic64gx_gpio2_uart3_groups[] = {
+	"uart3"
+};
+
+static const char * const pic64gx_gpio2_uart4_groups[] = {
+	"uart4"
+};
+
+static const char * const pic64gx_gpio2_can1_groups[] = {
+	"can1"
+};
+
+static const char * const pic64gx_gpio2_uart2_groups[] = {
+	"uart2"
+};
+
+#define PIC64GX_PINCTRL_FUNCTION(_name) { \
+	.name = #_name,	\
+	.groups = pic64gx_gpio2_##_name##_groups,	\
+	.num_groups = ARRAY_SIZE(pic64gx_gpio2_##_name##_groups), \
+}
+
+static const struct pic64gx_gpio2_function pic64gx_gpio2_functions[] = {
+	PIC64GX_PINCTRL_FUNCTION(gpio),
+	PIC64GX_PINCTRL_FUNCTION(mdio0),
+	PIC64GX_PINCTRL_FUNCTION(mdio1),
+	PIC64GX_PINCTRL_FUNCTION(spi0),
+	PIC64GX_PINCTRL_FUNCTION(can0),
+	PIC64GX_PINCTRL_FUNCTION(pcie),
+	PIC64GX_PINCTRL_FUNCTION(qspi),
+	PIC64GX_PINCTRL_FUNCTION(uart3),
+	PIC64GX_PINCTRL_FUNCTION(uart4),
+	PIC64GX_PINCTRL_FUNCTION(can1),
+	PIC64GX_PINCTRL_FUNCTION(uart2),
+};
+
+static int pic64gx_gpio2_pins_count(struct udevice *dev)
+{
+	return ARRAY_SIZE(pic64gx_gpio2_pins);
+}
+
+static const char *pic64gx_gpio2_pin_name(struct udevice *dev, unsigned int selector)
+{
+	return pic64gx_gpio2_pins[selector].name;
+}
+
+static int pic64gx_gpio2_groups_count(struct udevice *dev)
+{
+	return ARRAY_SIZE(pic64gx_gpio2_pin_groups);
+}
+
+static const char *pic64gx_gpio2_group_name(struct udevice *dev, unsigned int selector)
+{
+	return pic64gx_gpio2_pin_groups[selector].name;
+}
+
+static int pic64gx_gpio2_pinmux_get_funcs_count(struct udevice *dev)
+{
+	return ARRAY_SIZE(pic64gx_gpio2_functions);
+}
+
+static const char *pic64gx_gpio2_pinmux_get_func_name(struct udevice *dev,
+						      unsigned int selector)
+{
+	return pic64gx_gpio2_functions[selector].name;
+}
+
+static int pic64gx_gpio2_pinmux_group_set_mux(struct udevice *dev, unsigned int gsel,
+					      unsigned int fsel)
+{
+	struct pic64gx_gpio2_pinctrl *pctrl = dev_get_priv(dev);
+	const struct pic64gx_gpio2_pin_group *group;
+	const struct pic64gx_gpio2_function *function;
+
+	group = &pic64gx_gpio2_pin_groups[gsel];
+	function = &pic64gx_gpio2_functions[fsel];
+
+	dev_dbg(dev, "Setting func %s for group %s with mask 0x%x setting 0x%x\n",
+		function->name, group->name, group->mask, group->setting);
+	regmap_assign_bits(pctrl->regmap, PIC64GX_PINMUX_REG, group->mask, group->setting);
+
+	return 0;
+}
+
+static int pic64gx_gpio2_get_pin_muxing(struct udevice *dev, unsigned int pin,
+					char *buf, int size)
+{
+	struct pic64gx_gpio2_pinctrl *pctrl = dev_get_priv(dev);
+	u32 val;
+
+	regmap_read(pctrl->regmap, PIC64GX_PINMUX_REG, &val);
+	val = (val & BIT(pin)) >> pin;
+
+	snprintf(buf, size, "pin: %u val: 0x%x\n", pin, val);
+
+	return 0;
+}
+
+static const struct pinctrl_ops pic64gx_gpio2_pinctrl_ops = {
+	.get_pins_count = pic64gx_gpio2_pins_count,
+	.get_pin_name = pic64gx_gpio2_pin_name,
+	.get_groups_count = pic64gx_gpio2_groups_count,
+	.get_group_name = pic64gx_gpio2_group_name,
+	.get_functions_count = pic64gx_gpio2_pinmux_get_funcs_count,
+	.get_function_name = pic64gx_gpio2_pinmux_get_func_name,
+	.pinmux_group_set = pic64gx_gpio2_pinmux_group_set_mux,
+	.set_state = pinctrl_generic_set_state,
+	.get_pin_muxing = pic64gx_gpio2_get_pin_muxing,
+};
+
+static int pic64gx_gpio2_probe(struct udevice *dev)
+{
+	struct pic64gx_gpio2_pinctrl *pctrl = dev_get_priv(dev);
+	const struct regmap_config pic64gx_gpio2_regmap_config = {
+		.width = REGMAP_SIZE_32,
+		.r_size = 0x4,
+	};
+
+	pctrl->regmap = devm_regmap_init(dev, NULL, NULL, &pic64gx_gpio2_regmap_config);
+	if (IS_ERR(pctrl->regmap)) {
+		dev_err(dev, "Failed to map regmap\n");
+		return PTR_ERR(pctrl->regmap);
+	}
+
+	return 0;
+}
+
+static const struct udevice_id pic64gx_gpio2_of_match[] = {
+	{ .compatible = "microchip,pic64gx-pinctrl-gpio2" },
+	{ }
+};
+
+U_BOOT_DRIVER(pic64gx_gpio2) = {
+	.name = "pic64gx_gpio2",
+	.id = UCLASS_PINCTRL,
+	.of_match = pic64gx_gpio2_of_match,
+	.ops = &pic64gx_gpio2_pinctrl_ops,
+	.probe = pic64gx_gpio2_probe,
+	.priv_auto = sizeof(struct pic64gx_gpio2_pinctrl),
+};
-- 
2.53.0

