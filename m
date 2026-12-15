Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B6D606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 17:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1Kt++lKr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPmjsbVg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B295040CF8;
	Tue, 15 Dec 2026 17:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PVosYl26VA3t; Tue, 15 Dec 2026 17:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A2B240CC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797354991;
	b=ee8+Z2B7XvRo84FhVdAytkD6BiOiVf9v02SsWVgKwSPzZxkWaqoJdi5YEFuJe4JKZ+9v
	 vePlKXa0KDHBFH/uRqCQB1UMFJeVXut4XrSqTUSNF0uCT3GAAQedcXhh3tqNrj/1cV9Il
	 vLSzR6rUTu/aaF9zMdn5oNVgJOEQf9FmXHTTSO7f2p7SFNjMfyhl7fFOL4mpwoSGAdydv
	 qVRZMJjSL9h4kV6OUwzXITHPnOcoJC27p9TPlCHUMwNnwib9TJZYs6CPyYafecFMBBoQo
	 Xu6WwNhvP1Fi+U3O6bulLmWlnEC1eNXBsOu4++DdSeqS8TWvbIVqlDgoyBCMZKUNnzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797354991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6P65uuqKaLnGEo9yOFbK81/SwEBnEgFhos6xxwfNLQA=;
	b=QG7bUj8ijiCh6jETgzJDNRthf1KYnFxUHIwYnWZ+lFjMb6LcVUgDTLbRmi41sul4aq8P
	 FHLQAw4Fvy3Tw5ZPjpF1qtaFYRXJWRkJ5+JxrloG2NDXWcDPj3aZVmCfJ0oxb8VOAqSSA
	 YFMohBotddPOEw1RuE3yykneVfbuxibWPdPLh6vmN3sBOfGA4WRKFmUR2XWK9gG3bGomj
	 SgUhqQo8fklf5dyugixBMANR9TQtWCdFgN+JeY7IYF8ITA/cuqurc/odnDYqNnnkbI9vg
	 qAJgrb8C/0PtTqRY6U3UuT5S3ltQbfIz4BWgL0fcsCGGqWKpKQnopx+N4lzjcXRqsug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797354991;
	bh=6P65uuqKaLnGEo9yOFbK81/SwEBnEgFhos6xxwfNLQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1Kt++lKrCS9yklyGaJAyPUVF/LSfXERfbX1FB6RmHdN94sUdO9VnTT73U6pwBOs/u
	 EBQizlrHGZeGfEzbMb8oQLCVdatN8RIfC+WZyLIg3CTLB85mmmBb2nR+9Eq8oEp7N5
	 GTneSCi6OtAMpbfbvywK9TH/gLbdL/rPB6AGfz9DscZSRqkAFkhCwuKNiq8D2xC07q
	 Y3rV1gKi5TpGaNAX1R1cRUz9wa5D6U1KtVQ/5x0ofWiKJvEhW4yUHdj7enVKPhq76C
	 v1rIjt9ol40/wn9924/XOdw1S00A3njnwHiXk4RsxIdVtHCJaWUTLTp6ziGOEaOaku
	 MICy+zpjL9hrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A2B240CC7;
	Tue, 15 Dec 2026 17:16:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E6514AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0BDF840128
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id taQlZZO1jut0 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 17:16:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 11DDE400BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=conor@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dPmjsbVg
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 11DDE400BE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3FD1B44710;
 Tue, 15 Dec 2026 17:16:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD241F01564;
 Tue, 15 Dec 2026 17:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354988;
 bh=6P65uuqKaLnGEo9yOFbK81/SwEBnEgFhos6xxwfNLQA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dPmjsbVgo60FYtPRt0PI+eYm9KwImfW7+91Mf7MJHPmLdYdpst9X7pTN73f9V6tuK
 I9+60dhGUyOUQmJq5o9cZVUmnBToOA2WbyLAi11BsvpZeq8ClszVqcm6ekKITQ3Xho
 TOGToc4ZS/x7McpqarCRMfUXORq6PvjkfVMuwNSAgzpKeG4MzM+5KmDQVp437PuccL
 GExtpOBhxOdzgzjS3c5WCEmFdRkLbyzYa3lvSHfdLHxfYJ+yDbE3cCvSzsRKiMjlRv
 MIgeJSUbH1x9mmcWBMlfFdmuNtsmyf+JC6BDRgOFDEv95tl6MpqFdJ843+RYaURKtl
 Nrg/TMk9sZkGw==
From: Conor Dooley <conor@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: conor@kernel.org, Conor Dooley <conor.dooley@microchip.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>
Subject: [PATCH v1 3/5] pinctrl: add polarfire soc iomux0 pinmux driver
Date: Tue, 15 Dec 2026 17:16:03 +0000
Message-ID: <20261215171608.2884526-4-conor@kernel.org>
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

On Polarfire SoC, iomux0 is responsible for routing functions to either
Multiprocessor Subsystem (MSS) IOs or to the FPGA fabric, where they
can either interface with custom RTL or be routed to the FPGA fabric's
IOs. Add a driver for it.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/Kconfig             |   9 +
 drivers/pinctrl/microchip/Makefile            |   1 +
 .../pinctrl/microchip/pinctrl-mpfs-iomux0.c   | 236 ++++++++++++++++++
 3 files changed, 246 insertions(+)
 create mode 100644 drivers/pinctrl/microchip/pinctrl-mpfs-iomux0.c

diff --git a/drivers/pinctrl/microchip/Kconfig b/drivers/pinctrl/microchip/Kconfig
index 2887f243ebc..989f24a861d 100644
--- a/drivers/pinctrl/microchip/Kconfig
+++ b/drivers/pinctrl/microchip/Kconfig
@@ -14,4 +14,13 @@ config PINCTRL_PIC64GX
 	help
 	  This selects the pinctrl driver for gpio2 on pic64gx.
 
+config PINCTRL_MPFS
+	bool "Polarfire SoC pinctrl drivers"
+	depends on PINCTRL_FULL
+	depends on PINCTRL_GENERIC
+	select REGMAP_MMIO
+	select PINCTRL_MICROCHIP
+	help
+	  This selects the pinctrl drivers for Microchip Polarfire SoC.
+
 endif
diff --git a/drivers/pinctrl/microchip/Makefile b/drivers/pinctrl/microchip/Makefile
index ae39bb4e65f..3ae1b335934 100644
--- a/drivers/pinctrl/microchip/Makefile
+++ b/drivers/pinctrl/microchip/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 obj-$(CONFIG_PINCTRL_PIC64GX)	+= pinctrl-pic64gx-gpio2.o
+obj-$(CONFIG_PINCTRL_MPFS)	+= pinctrl-mpfs-iomux0.o
diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-iomux0.c b/drivers/pinctrl/microchip/pinctrl-mpfs-iomux0.c
new file mode 100644
index 00000000000..5b029c02cac
--- /dev/null
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-iomux0.c
@@ -0,0 +1,236 @@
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
+#define MPFS_IOMUX0_REG 0x200
+
+struct mpfs_iomux0_pinctrl {
+	struct regmap *regmap;
+};
+
+struct mpfs_iomux0_pin_group {
+	const char *name;
+	const unsigned int *pins;
+	u32 mask;
+	u32 setting;
+};
+
+struct mpfs_iomux0_function {
+	const char *name;
+	const char * const *groups;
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
+static const struct pinctrl_pin_desc mpfs_iomux0_pins[] = {
+	PINCTRL_PIN(0, "spi0"),
+	PINCTRL_PIN(1, "spi1"),
+	PINCTRL_PIN(2, "i2c0"),
+	PINCTRL_PIN(3, "i2c1"),
+	PINCTRL_PIN(4, "can0"),
+	PINCTRL_PIN(5, "can1"),
+	PINCTRL_PIN(6, "qspi"),
+	PINCTRL_PIN(7, "uart0"),
+	PINCTRL_PIN(8, "uart1"),
+	PINCTRL_PIN(9, "uart2"),
+	PINCTRL_PIN(10, "uart3"),
+	PINCTRL_PIN(11, "uart4"),
+	PINCTRL_PIN(12, "mdio0"),
+	PINCTRL_PIN(13, "mdio1"),
+};
+
+static const unsigned int mpfs_iomux0_spi0_pins[] = { 0 };
+static const unsigned int mpfs_iomux0_spi1_pins[] = { 1 };
+static const unsigned int mpfs_iomux0_i2c0_pins[] = { 2 };
+static const unsigned int mpfs_iomux0_i2c1_pins[] = { 3 };
+static const unsigned int mpfs_iomux0_can0_pins[] = { 4 };
+static const unsigned int mpfs_iomux0_can1_pins[] = { 5 };
+static const unsigned int mpfs_iomux0_qspi_pins[] = { 6 };
+static const unsigned int mpfs_iomux0_uart0_pins[] = { 7 };
+static const unsigned int mpfs_iomux0_uart1_pins[] = { 8 };
+static const unsigned int mpfs_iomux0_uart2_pins[] = { 9 };
+static const unsigned int mpfs_iomux0_uart3_pins[] = { 10 };
+static const unsigned int mpfs_iomux0_uart4_pins[] = { 11 };
+static const unsigned int mpfs_iomux0_mdio0_pins[] = { 12 };
+static const unsigned int mpfs_iomux0_mdio1_pins[] = { 13 };
+
+#define MPFS_IOMUX0_GROUP(_name, _mask) { \
+	.name = #_name "_mssio",	\
+	.pins = mpfs_iomux0_##_name##_pins,	\
+	.mask = _mask,	\
+	.setting = 0x0,	\
+}, { \
+	.name = #_name "_fabric",	\
+	.pins = mpfs_iomux0_##_name##_pins,	\
+	.mask = _mask,	\
+	.setting = _mask,	\
+}
+
+static const struct mpfs_iomux0_pin_group mpfs_iomux0_pin_groups[] = {
+	MPFS_IOMUX0_GROUP(spi0, BIT(0)),
+	MPFS_IOMUX0_GROUP(spi1, BIT(1)),
+	MPFS_IOMUX0_GROUP(i2c0, BIT(2)),
+	MPFS_IOMUX0_GROUP(i2c1, BIT(3)),
+	MPFS_IOMUX0_GROUP(can0, BIT(4)),
+	MPFS_IOMUX0_GROUP(can1, BIT(5)),
+	MPFS_IOMUX0_GROUP(qspi, BIT(6)),
+	MPFS_IOMUX0_GROUP(uart0, BIT(7)),
+	MPFS_IOMUX0_GROUP(uart1, BIT(8)),
+	MPFS_IOMUX0_GROUP(uart2, BIT(9)),
+	MPFS_IOMUX0_GROUP(uart3, BIT(10)),
+	MPFS_IOMUX0_GROUP(uart4, BIT(11)),
+	MPFS_IOMUX0_GROUP(mdio0, BIT(12)),
+	MPFS_IOMUX0_GROUP(mdio1, BIT(13)),
+};
+
+static const char * const mpfs_iomux0_spi0_groups[] = { "spi0_mssio", "spi0_fabric" };
+static const char * const mpfs_iomux0_spi1_groups[] = { "spi1_mssio", "spi1_fabric" };
+static const char * const mpfs_iomux0_i2c0_groups[] = { "i2c0_mssio", "i2c0_fabric" };
+static const char * const mpfs_iomux0_i2c1_groups[] = { "i2c1_mssio", "i2c1_fabric" };
+static const char * const mpfs_iomux0_can0_groups[] = { "can0_mssio", "can0_fabric" };
+static const char * const mpfs_iomux0_can1_groups[] = { "can1_mssio", "can1_fabric" };
+static const char * const mpfs_iomux0_qspi_groups[] = { "qspi_mssio", "qspi_fabric" };
+static const char * const mpfs_iomux0_uart0_groups[] = { "uart0_mssio", "uart0_fabric" };
+static const char * const mpfs_iomux0_uart1_groups[] = { "uart1_mssio", "uart1_fabric" };
+static const char * const mpfs_iomux0_uart2_groups[] = { "uart2_mssio", "uart2_fabric" };
+static const char * const mpfs_iomux0_uart3_groups[] = { "uart3_mssio", "uart3_fabric" };
+static const char * const mpfs_iomux0_uart4_groups[] = { "uart4_mssio", "uart4_fabric" };
+static const char * const mpfs_iomux0_mdio0_groups[] = { "mdio0_mssio", "mdio0_fabric" };
+static const char * const mpfs_iomux0_mdio1_groups[] = { "mdio1_mssio", "mdio1_fabric" };
+
+#define MPFS_IOMUX0_FUNCTION(_name) { \
+	.name = #_name,	\
+	.groups = mpfs_iomux0_##_name##_groups,	\
+}
+
+static const struct mpfs_iomux0_function mpfs_iomux0_functions[] = {
+	MPFS_IOMUX0_FUNCTION(spi0),
+	MPFS_IOMUX0_FUNCTION(spi1),
+	MPFS_IOMUX0_FUNCTION(i2c0),
+	MPFS_IOMUX0_FUNCTION(i2c1),
+	MPFS_IOMUX0_FUNCTION(can0),
+	MPFS_IOMUX0_FUNCTION(can1),
+	MPFS_IOMUX0_FUNCTION(qspi),
+	MPFS_IOMUX0_FUNCTION(uart0),
+	MPFS_IOMUX0_FUNCTION(uart1),
+	MPFS_IOMUX0_FUNCTION(uart2),
+	MPFS_IOMUX0_FUNCTION(uart3),
+	MPFS_IOMUX0_FUNCTION(uart4),
+	MPFS_IOMUX0_FUNCTION(mdio0),
+	MPFS_IOMUX0_FUNCTION(mdio1),
+};
+
+static int mpfs_iomux0_pins_count(struct udevice *dev)
+{
+	return ARRAY_SIZE(mpfs_iomux0_pins);
+}
+
+static const char *mpfs_iomux0_pin_name(struct udevice *dev, unsigned int selector)
+{
+	return mpfs_iomux0_pins[selector].name;
+}
+
+static int mpfs_iomux0_groups_count(struct udevice *dev)
+{
+	return ARRAY_SIZE(mpfs_iomux0_pin_groups);
+}
+
+static const char *mpfs_iomux0_group_name(struct udevice *dev, unsigned int selector)
+{
+	return mpfs_iomux0_pin_groups[selector].name;
+}
+
+static int mpfs_iomux0_pinmux_group_set_mux(struct udevice *dev, unsigned int gsel,
+					    unsigned int fsel)
+{
+	struct mpfs_iomux0_pinctrl *pctrl = dev_get_priv(dev);
+	const struct mpfs_iomux0_pin_group *group;
+	const struct mpfs_iomux0_function *function;
+
+	group = &mpfs_iomux0_pin_groups[gsel];
+	function = &mpfs_iomux0_functions[fsel];
+
+	dev_dbg(dev, "Setting func %s for group %s with mask 0x%x setting 0x%x\n",
+		function->name, group->name, group->mask, group->setting);
+	regmap_assign_bits(pctrl->regmap, MPFS_IOMUX0_REG, group->mask, group->setting);
+
+	return 0;
+}
+
+static int mpfs_iomux0_pinmux_get_funcs_count(struct udevice *udev)
+{
+	return ARRAY_SIZE(mpfs_iomux0_functions);
+}
+
+static const char *mpfs_iomux0_pinmux_get_func_name(struct udevice *udev, unsigned int selector)
+{
+	return mpfs_iomux0_functions[selector].name;
+}
+
+static int mpfs_iomux0_get_pin_muxing(struct udevice *dev, unsigned int pin,
+				      char *buf, int size)
+{
+	struct mpfs_iomux0_pinctrl *pctrl = dev_get_priv(dev);
+	u32 val;
+
+	regmap_read(pctrl->regmap, MPFS_IOMUX0_REG, &val);
+	val = (val & BIT(pin)) >> pin;
+
+	snprintf(buf, size, "pin: %u val: 0x%x\n", pin, val);
+
+	return 0;
+}
+
+static const struct pinctrl_ops mpfs_iomux0_pinctrl_ops = {
+	.get_pins_count = mpfs_iomux0_pins_count,
+	.get_pin_name = mpfs_iomux0_pin_name,
+	.get_groups_count = mpfs_iomux0_groups_count,
+	.get_group_name = mpfs_iomux0_group_name,
+	.get_functions_count = mpfs_iomux0_pinmux_get_funcs_count,
+	.get_function_name = mpfs_iomux0_pinmux_get_func_name,
+	.pinmux_group_set = mpfs_iomux0_pinmux_group_set_mux,
+	.set_state = pinctrl_generic_set_state,
+	.get_pin_muxing = mpfs_iomux0_get_pin_muxing,
+};
+
+static int mpfs_iomux0_probe(struct udevice *dev)
+{
+	struct mpfs_iomux0_pinctrl *pctrl = dev_get_priv(dev);
+
+	pctrl->regmap = syscon_node_to_regmap(dev_ofnode(dev->parent));
+	if (IS_ERR(pctrl->regmap)) {
+		dev_err(dev, "Failed to find syscon regmap\n");
+		return PTR_ERR(pctrl->regmap);
+	}
+
+	return 0;
+}
+
+static const struct udevice_id mpfs_iomux0_of_match[] = {
+	{ .compatible = "microchip,mpfs-pinctrl-iomux0" },
+	{ }
+};
+
+U_BOOT_DRIVER(mpfs_iomux0) = {
+	.name = "mpfs_iomux0",
+	.id = UCLASS_PINCTRL,
+	.of_match = mpfs_iomux0_of_match,
+	.ops = &mpfs_iomux0_pinctrl_ops,
+	.probe = mpfs_iomux0_probe,
+	.priv_auto = sizeof(struct mpfs_iomux0_pinctrl),
+};
-- 
2.53.0

