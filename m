Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AD5606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E56tY3mz;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=n+Oks2te
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D288F40B46;
	Fri, 11 Dec 2026 13:38:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BuDiuCQYehlK; Fri, 11 Dec 2026 13:38:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9AEA740BB8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996294;
	b=fXyOUZwee1y+mxJ5/35gqWBiu2VyWNQ/23abIyKtks6UBSmXPPkMRCqnyk8yBdYZwt+i
	 KxtgCrN4zoewsVKKVBw72s+naVOYcmyoDQHJdTJ9b1JlLSS4IPnkG0BZg+fksuJy5iVlw
	 K73Hxc6jhOXgbiutE/f1wivSv4Prj29RdT8AuFKsioWuI91mSfDQK20liyclbthxwzIhE
	 9osJpkthSk/2+YVs9RDxxoL66JDc7GK+NVKsx/I2hF4iJt3F0JCixTZXISLj8DrjA6XeH
	 nGUXq/Gfjd60X1OHxayVdCHYAnVPpY8AOD3FJ4GpAnm5tAEM+AHMGCtCmdF6yadsGlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OzgaNnTzQ/Lutaf6J72/bfJQNXTyK6L22gf5ZweUoM8=;
	b=Hn/lBqj8pvqZ5nt0tWwFmrVTzMDOCIZIFNB19xkOU0uZDj6Zv4kqXJ/BMD4vZrbTRixw
	 8c7gEA8Dsgqw4fKDUOLeBJ54q6QOTdxo3zTxdOrd96qsMEN3LygciVGPYjvGMt1ksNFwI
	 SJVwAaRmti7iG5bdzsuJ3JvI3gmPzW6+tZEq4mZs43Bb2lH5t4ABTOLC9DP+0FzV4m/WI
	 IYDM9anHGwMt2IrQhV7sp6/bnD4B9PSJ1RT7v0YjB7KXRF6ILCPbkDF7fhflklgkfTFrW
	 nAg9Wf/fI+oHl1jQzk7zwxhc9r2T2J/YOW2sBvUzuth/AE6y4DwCFUrXt9IvDTQ5xkA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996294;
	bh=OzgaNnTzQ/Lutaf6J72/bfJQNXTyK6L22gf5ZweUoM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E56tY3mzAGNW0+lgCq64OFE45DRRHeC1KC9EXGgCpOdTCNndPN/2fX+CCSy3qL/qo
	 fsawT7N28dGvl3Cg9mxwT5u/c3ZdFa06IqsuLEP9x0vQSirdmzndhumdMf2pcDQzhL
	 yZQHj0YiyFo7dj8U+vtijKgp8/4WxCKGJDajlMv6nLFqcim1q7B3x7GIX1q+Go9+xw
	 1pZw0UUNu5Yeen7Y1XNUmyc8GJwJ3UndoY2Ny+En7YgSClTLfyOkt+a02UebC8TJen
	 SVEfeAUduTL2zl953/QlPYiBRGgFPuGCu5Buar51d73MA47JtAnMJOd352ZAd4pqTL
	 8kdFzj8CEHNHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9AEA740BB8;
	Fri, 11 Dec 2026 13:38:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D2A65325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:38:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B82B3406A9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:38:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GhH18uZ6thZw for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:38:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9300B406AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=n+Oks2te
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9300B406AD
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:38:02 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc29f6040eso5061035e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996280; x=1797601080;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OzgaNnTzQ/Lutaf6J72/bfJQNXTyK6L22gf5ZweUoM8=;
 b=n+Oks2teJ8lwq7rXZrjow9s7RFbjLHlpCc/L/JoQ6EIHzRKh5xxmo7rP8QC1TVB71b
 /DFtrIhIlBQKM2/l3PwkTNsHag2yXLiClqS6onUDN0AGAxgpUT2z9Mx34VEB3Z4NSbjU
 CcKtU3G40j4gCNsVUAhxw7UwWEmm7xmvtRJIivBnCEUrftQGR5RR4wfrUyVa3LtkPoCD
 m9q+5shNi+FVEmXTYcAi3zyCZs8n4scDxBDEhkMy9zJIrLcIUBZzB/9CsUtynRuYoBRs
 opqBX2upYS1LBraxTDOIAMa4Ws8VjmrtE+PtKUCWHjFgyeE9X/4iAGlSKmss9XEvRGK4
 cqnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996280; x=1797601080;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OzgaNnTzQ/Lutaf6J72/bfJQNXTyK6L22gf5ZweUoM8=;
 b=YFeXhsJOmRhI57YJyTPNNPLRFVYyYc871cvYCX/1jhwPhmvICaF7NYMnYruGbGz6S9
 dzFBtY6P/frQUvZ2goiJs7fenn//u9f56FkxGgJKukIVP7QUSn9f/D6EXeUN6WAawZtQ
 rtW0e/B52HvwZVSOc+Z9OQR7Eauf7myptnPynLppCGZYudUMKDuc0AHtKctXwdAwqdxp
 HoRQ1RV2dgEZWNrZ4GVtARZYLPnkgMacqDvtzpPFCT+LUnOQpfup031121qiaKuKwXOq
 O7myGZMonallwmYY6eet2IOd715sVLvcW7DZ3Udud5Tj6q3AVVKXTvULC22Z2mnzSf9+
 Gu3g==
X-Forwarded-Encrypted: i=1;
 AL+hErF9TXoSGk33tTGNRCM/GWCrCjmB48NBhzU0kml7XOE9zazJ+Q4bjaIS59OtAV+dxlDSNF+5yEE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8eR6MJr/CG4iJN7JrpFjeJMuLatX4PwD/dvE5v589iAy1rd6BF
 YPckFalkqkjCycBRwDv9bjACxFBy/4wmu+EvW8clRDGF9kbJaFqb+1SaP4JWghLTuRs=
X-Gm-Gg: AZFdTZdBH/iBkitZe+4UecplzB6DKeS4/8+OjtceOEALIjJPMna8dcZQX/l+0gsTjp0
 5/WaE8xqzZPjicc13w1iZ7VIJFRB4JxnNQGn6N9zSjw9icsNlwr6vRhkjkDCIgjbiYztdpN7OCH
 mMadPMqG3bsJE3c9aL7vKfUm/3DFrBkmENX2H6qfmcSBz8cDM8jzdqIGlMJoUXYEmm+6rlpWRd1
 0mnXdZD7CroW40F9OdQaEZDtx3db9xISDHkcefV55YPPM9YRmpjwSyyUcqc1185+7ovzjAv4ABE
 CD5hAgE+JTGiIseMpcs1VDFFyMqBpsjWMAIfMBAWuGMevEvIrnGzGY8ShLXLL3aqqvs2roVXbcL
 QI6rrp+rtN6E6L3l4tb2wzLYo56EnIYYfnR4LO51rMbXbI5WkZumyYh5JwRVaNQtmLhQAxDbORn
 NPFFw0JRfDRwfkldOpdYvwwTWF5ht78VzIr9gBKyHrKiF6hqX5bC0M86SINfCL8I0atqe/BEzck
 Cu9BRSROLw9tZp/96OkmbaL5IacsCwpXvmrIvP4t0tFytfSr+XoxEBvPdeUHo42SIWDPHqI3fuH
 0v0K6BdF0D2f3DYoSu4XbIAH2Htxc1owglV3yv0QGUfrNP9RNSQrx+r1t2S8zbOqcbOEzlW01qy
 E/44jrQDNFPn4Sq1PH0PmcKcVlq6ptWgdw5o+X2tHBeYEwPj22edGFYrjhG41qcEBVobqMfk/7b
 H+spDFkY4CEJpIKSXV77Qpcxk=
X-Received: by 2002:a05:600c:4e44:b0:4bc:26e4:b910 with SMTP id
 5b1f17b1804b1-4bc27a3d8c9mr49245265e9.28.1796996275869; 
 Fri, 11 Dec 2026 05:37:55 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:55 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 13/15] gpio: Add Microchip LAN969x SGPIO support
Date: Fri, 11 Dec 2026 14:36:31 +0100
Message-ID: <20261211133730.975206-14-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a GPIO driver for the LAN969x serial GPIO controller. Bind its
input and output banks from the device tree and translate port and bit
GPIO specifiers to bank offsets.

Configure the scan clock and enabled ports from the device tree. Use a
single-shot update when changing outputs so GPIO-controlled I2C mux
selections take effect immediately.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- New patch. Add the LAN969x serial GPIO input and output banks and
  update outputs immediately for GPIO-controlled I2C muxes.

 drivers/gpio/Kconfig           |   8 +
 drivers/gpio/Makefile          |   1 +
 drivers/gpio/microchip_sgpio.c | 265 +++++++++++++++++++++++++++++++++
 3 files changed, 274 insertions(+)
 create mode 100644 drivers/gpio/microchip_sgpio.c

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 7f12e39dad8..391f3d0da9c 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -331,6 +331,14 @@ config MSCC_SGPIO
 	  SIO controller is to connect control signals from SFP
 	  modules and to act as an LED controller.
 
+config MICROCHIP_SGPIO
+	bool "Microchip LAN969x serial GPIO driver"
+	depends on DM_GPIO && ARCH_MICROCHIPSW
+	select CLK
+	help
+	  Support the input and output SGPIO banks on LAN969x switches.
+	  These GPIOs are used for I2C mux selection and board signals.
+
 config MSM_GPIO
 	bool "Qualcomm GPIO driver"
 	depends on DM_GPIO && ARCH_SNAPDRAGON
diff --git a/drivers/gpio/Makefile b/drivers/gpio/Makefile
index 020e23c7252..45dbbc9bf67 100644
--- a/drivers/gpio/Makefile
+++ b/drivers/gpio/Makefile
@@ -70,6 +70,7 @@ obj-$(CONFIG_$(PHASE_)SPACEMIT_GPIO)	+= spacemit_gpio.o
 obj-$(CONFIG_MT7620_GPIO)	+= mt7620_gpio.o
 obj-$(CONFIG_MT7621_GPIO)	+= mt7621_gpio.o
 obj-$(CONFIG_MSCC_SGPIO)	+= mscc_sgpio.o
+obj-$(CONFIG_MICROCHIP_SGPIO)	+= microchip_sgpio.o
 obj-$(CONFIG_NX_GPIO)		+= nx_gpio.o
 obj-$(CONFIG_SIFIVE_GPIO)	+= sifive-gpio.o
 obj-$(CONFIG_NOMADIK_GPIO)	+= nmk_gpio.o
diff --git a/drivers/gpio/microchip_sgpio.c b/drivers/gpio/microchip_sgpio.c
new file mode 100644
index 00000000000..4ba7d81a49a
--- /dev/null
+++ b/drivers/gpio/microchip_sgpio.c
@@ -0,0 +1,265 @@
+// SPDX-License-Identifier: GPL-2.0+
+/* Microchip LAN969x serial GPIO controller */
+
+#include <asm/gpio.h>
+#include <asm/io.h>
+#include <clk.h>
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <linux/bitops.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+#include <linux/libfdt.h>
+
+#define SGPIO_PORTS		32
+#define SGPIO_BITS_PER_PORT	4
+
+#define SGPIO_INPUT_DATA(bit)	(0x00 + (bit) * 4)
+#define SGPIO_SIO_CONFIG	0x10
+#define SGPIO_SIO_CLOCK		0x14
+#define SGPIO_PORT_CONFIG(port)	(0x18 + (port) * 4)
+#define SGPIO_PORT_ENABLE	0x98
+
+#define SGPIO_AUTO_REPEAT	BIT(6)
+#define SGPIO_SINGLE_SHOT	BIT(7)
+#define SGPIO_PORT_WIDTH	GENMASK(4, 3)
+#define SGPIO_CLOCK_DIV		GENMASK(19, 8)
+#define SGPIO_SOURCE_SHIFT(bit)	(12 + 3 * (bit))
+
+struct microchip_sgpio_priv {
+	void __iomem *regs;
+	u32 ports;
+	u32 bits_per_port;
+};
+
+static int microchip_sgpio_port_bit(struct udevice *dev, unsigned int offset,
+				   u32 *port, u32 *bit)
+{
+	struct microchip_sgpio_priv *priv = dev_get_priv(dev_get_parent(dev));
+
+	*port = offset / priv->bits_per_port;
+	*bit = offset % priv->bits_per_port;
+	if (*port >= SGPIO_PORTS || !(priv->ports & BIT(*port)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int microchip_sgpio_xlate(struct udevice *dev, struct gpio_desc *desc,
+				 struct ofnode_phandle_args *args)
+{
+	struct microchip_sgpio_priv *priv = dev_get_priv(dev_get_parent(dev));
+	u32 port, bit;
+
+	if (args->args_count != 3)
+		return -EINVAL;
+
+	port = args->args[0];
+	bit = args->args[1];
+	if (port >= SGPIO_PORTS || bit >= priv->bits_per_port ||
+	    !(priv->ports & BIT(port)))
+		return -EINVAL;
+
+	desc->offset = port * priv->bits_per_port + bit;
+	desc->flags = gpio_flags_xlate(args->args[2]);
+
+	return 0;
+}
+
+static int microchip_sgpio_request(struct udevice *dev, unsigned int offset,
+				  const char *label)
+{
+	u32 port, bit;
+
+	return microchip_sgpio_port_bit(dev, offset, &port, &bit);
+}
+
+static int microchip_sgpio_set_output(struct udevice *dev,
+				     unsigned int offset, int value)
+{
+	struct microchip_sgpio_priv *priv = dev_get_priv(dev_get_parent(dev));
+	void __iomem *config = priv->regs + SGPIO_SIO_CONFIG;
+	u32 port, bit, mask, old, val;
+	int ret;
+
+	if (dev_read_u32_default(dev, "reg", 0) != 1)
+		return -EINVAL;
+	ret = microchip_sgpio_port_bit(dev, offset, &port, &bit);
+	if (ret)
+		return ret;
+
+	mask = BIT(SGPIO_SOURCE_SHIFT(bit));
+	old = readl(priv->regs + SGPIO_PORT_CONFIG(port));
+	val = (old & ~mask) | (value ? mask : 0);
+	if (val == old)
+		return 0;
+	writel(val, priv->regs + SGPIO_PORT_CONFIG(port));
+
+	/* Push the new value immediately rather than waiting for the next scan. */
+	val = readl(config);
+	writel((val & ~SGPIO_AUTO_REPEAT) | SGPIO_SINGLE_SHOT, config);
+	ret = readl_poll_timeout(config, old, !(old & SGPIO_SINGLE_SHOT),
+				 60000);
+	writel(readl(config) | SGPIO_AUTO_REPEAT, config);
+
+	return ret;
+}
+
+static int microchip_sgpio_direction_input(struct udevice *dev,
+					  unsigned int offset)
+{
+	return dev_read_u32_default(dev, "reg", 0) == 0 ? 0 : -EINVAL;
+}
+
+static int microchip_sgpio_direction_output(struct udevice *dev,
+					   unsigned int offset, int value)
+{
+	return microchip_sgpio_set_output(dev, offset, value);
+}
+
+static int microchip_sgpio_get_value(struct udevice *dev, unsigned int offset)
+{
+	struct microchip_sgpio_priv *priv = dev_get_priv(dev_get_parent(dev));
+	u32 port, bit, val;
+	int ret;
+
+	ret = microchip_sgpio_port_bit(dev, offset, &port, &bit);
+	if (ret)
+		return ret;
+
+	if (dev_read_u32_default(dev, "reg", 0) == 0)
+		val = readl(priv->regs + SGPIO_INPUT_DATA(bit)) & BIT(port);
+	else
+		val = readl(priv->regs + SGPIO_PORT_CONFIG(port)) &
+		      BIT(SGPIO_SOURCE_SHIFT(bit));
+
+	return !!val;
+}
+
+static int microchip_sgpio_set_value(struct udevice *dev, unsigned int offset,
+				    int value)
+{
+	return microchip_sgpio_set_output(dev, offset, value);
+}
+
+static int microchip_sgpio_get_function(struct udevice *dev,
+				       unsigned int offset)
+{
+	return dev_read_u32_default(dev, "reg", 0) == 0 ?
+		GPIOF_INPUT : GPIOF_OUTPUT;
+}
+
+static const struct dm_gpio_ops microchip_sgpio_ops = {
+	.request = microchip_sgpio_request,
+	.xlate = microchip_sgpio_xlate,
+	.direction_input = microchip_sgpio_direction_input,
+	.direction_output = microchip_sgpio_direction_output,
+	.get_value = microchip_sgpio_get_value,
+	.set_value = microchip_sgpio_set_value,
+	.get_function = microchip_sgpio_get_function,
+};
+
+static int microchip_sgpio_bank_probe(struct udevice *dev)
+{
+	struct microchip_sgpio_priv *priv = dev_get_priv(dev_get_parent(dev));
+	struct gpio_dev_priv *uc_priv = dev_get_uclass_priv(dev);
+	u32 bank = dev_read_u32_default(dev, "reg", 2);
+	u32 count = dev_read_u32_default(dev, "ngpios", 0);
+
+	if (bank > 1 || !count || count > SGPIO_PORTS * priv->bits_per_port)
+		return -EINVAL;
+
+	uc_priv->gpio_count = count;
+	uc_priv->bank_name = bank ? "sgpio-out" : "sgpio-in";
+
+	return 0;
+}
+
+static int microchip_sgpio_probe(struct udevice *dev)
+{
+	struct microchip_sgpio_priv *priv = dev_get_priv(dev);
+	const fdt32_t *ranges;
+	struct clk clk;
+	ulong rate;
+	u32 freq, count, config, div;
+	int len, i, port, ret;
+
+	priv->regs = dev_read_addr_ptr(dev);
+	if (!priv->regs)
+		return -EINVAL;
+
+	ranges = dev_read_prop(dev, "microchip,sgpio-port-ranges", &len);
+	if (!ranges || len < 2 * sizeof(*ranges) ||
+	    len % (2 * sizeof(*ranges)))
+		return -EINVAL;
+	for (i = 0; i < len / sizeof(*ranges); i += 2) {
+		u32 first = fdt32_to_cpu(ranges[i]);
+		u32 last = fdt32_to_cpu(ranges[i + 1]);
+
+		if (first > last || last >= SGPIO_PORTS)
+			return -EINVAL;
+		priv->ports |= GENMASK(last, first);
+	}
+
+	count = dev_read_u32_default(dev, "ngpios", 128);
+	priv->bits_per_port = DIV_ROUND_UP(count, SGPIO_PORTS);
+	if (!priv->bits_per_port || priv->bits_per_port > SGPIO_BITS_PER_PORT)
+		return -EINVAL;
+
+	ret = clk_get_by_index(dev, 0, &clk);
+	if (ret)
+		return ret;
+	rate = clk_get_rate(&clk);
+	if (IS_ERR_VALUE(rate))
+		return -EINVAL;
+	freq = dev_read_u32_default(dev, "bus-frequency", 12500000);
+	if (!freq || freq > rate / 2)
+		return -EINVAL;
+	div = max_t(u32, 2, rate / freq);
+	if (div > 0xfff)
+		return -EINVAL;
+
+	config = readl(priv->regs + SGPIO_SIO_CONFIG);
+	config &= ~SGPIO_PORT_WIDTH;
+	config |= (priv->bits_per_port - 1) << 3;
+	config |= SGPIO_AUTO_REPEAT;
+	writel(config, priv->regs + SGPIO_SIO_CONFIG);
+	config = readl(priv->regs + SGPIO_SIO_CLOCK);
+	config &= ~SGPIO_CLOCK_DIV;
+	config |= div << 8;
+	writel(config, priv->regs + SGPIO_SIO_CLOCK);
+
+	for (port = 0; port < SGPIO_PORTS; port++)
+		writel(0, priv->regs + SGPIO_PORT_CONFIG(port));
+	writel(priv->ports, priv->regs + SGPIO_PORT_ENABLE);
+
+	return 0;
+}
+
+static const struct udevice_id microchip_sgpio_ids[] = {
+	{ .compatible = "microchip,lan9691-sgpio" },
+	{ .compatible = "microchip,sparx5-sgpio" },
+	{ }
+};
+
+static const struct udevice_id microchip_sgpio_bank_ids[] = {
+	{ .compatible = "microchip,lan9691-sgpio-bank" },
+	{ .compatible = "microchip,sparx5-sgpio-bank" },
+	{ }
+};
+
+U_BOOT_DRIVER(microchip_sgpio) = {
+	.name = "microchip_sgpio",
+	.id = UCLASS_MISC,
+	.of_match = microchip_sgpio_ids,
+	.probe = microchip_sgpio_probe,
+	.priv_auto = sizeof(struct microchip_sgpio_priv),
+};
+
+U_BOOT_DRIVER(microchip_sgpio_bank) = {
+	.name = "microchip_sgpio_bank",
+	.id = UCLASS_GPIO,
+	.of_match = microchip_sgpio_bank_ids,
+	.ops = &microchip_sgpio_ops,
+	.probe = microchip_sgpio_bank_probe,
+};
-- 
2.56.1

