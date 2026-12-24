Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FE7606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ynGb8D4o;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=t1HKc9CI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C47BA8124F;
	Thu, 24 Dec 2026 12:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kdvJifPNd4zE; Thu, 24 Dec 2026 12:10:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A435C8123E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114245;
	b=MHVUrlwZPuIuAmb9jt8mOYpyAkzoouUlzfSmtd1AgBRS5q3NH+8UCz46UrHf7Xfjx9Pi
	 riF8KPMQSY40JFX9sWisk7AfjqS/Bv6IsTC/nTiQRpvdOqJKIKTiYvMA3fTfoPB7bLVx0
	 Tms04qh2DhWIC8i5tPF/QWmarwQrEqSKBxPMIdABfWvBVtkIIQshTyDmozLNaUPL2bGCr
	 S3UIG7qh/d+nc4GQhWETeNJgonyIq+1+gJTtxNlKOgZuim9EngRKrRrtX4MC9rr2UAfZB
	 Wwqt7iquRjnX03e2l1EPyWKU2JJaY82F6DH+aEfZtjUP/1f0K5by5xub/I4/zPNat7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114245;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=W68qdna5StKSzAbxzgXAKI6WH/e8k3QX6pf0i8jpQkQ=;
	b=iaQKu8qrRFH3EA2MPk8bBjoKH5fSBlfAEv9Hy7DkwZTuAbapGCHsZuo96c33Fj7gHxeQ
	 rDDNCFU273VHa6MSQ3bAe9yexGnp8vMHwx3cSjoNLC5kPT7U0+z926y3jHfFgZuBuJebW
	 zAMwpKK0eCGx1u4Xj1/m8AihDGGr2YCrHdOsh5OWX0dhaYUJoT9GfhFehdnjMzPQfUYig
	 ZmvMGPE1+i2F1VSpgBs+U8uFof7bcIbnDNNPqcnO5NUDaDVjJRE6VDisEb6+DRsmKDG1E
	 mTrUzARqIafjTYRixv60Rs1taFfAolq4x9qZGeYvGL6aYJRR7yhIueHoCZe/y+8F/4w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114245;
	bh=W68qdna5StKSzAbxzgXAKI6WH/e8k3QX6pf0i8jpQkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ynGb8D4o/TmUuN3ea/uZ9NSgb642eujxcW9sUpKlanBVf2hyseNSZnB8GRxidt26c
	 UgBHLWSyiCNQe+ZpZdNZWjkUcGWeEKd11JHBx2EQ9v6RjzMNtjaoRNMx7Ct/WttNIa
	 621SlMXY6oCrEYH89J/NKK501XjObKuDh5ZtG7wyCY+VSyg222Jehq8+Ecw4l5ZkPA
	 CED+eC7En6tUW3RrD8kVPPg/osTyXJ9ZDLJKTSamC6NiuTPRR2ESMVRwc4sdiLH3u1
	 hx4bvBZkLEPhzw2tShG7qLCKNaLRxBpFT0JVw3hImuMkoYRnr5b3uQi77douibV7or
	 17Protl9OAnSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A435C8123E;
	Thu, 24 Dec 2026 12:10:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 11A89DA4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E8DED405C5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T7i-SkWKlNGr for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EF9764008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=t1HKc9CI
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EF9764008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:23 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4f154008758so98606f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114222; x=1798719022;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W68qdna5StKSzAbxzgXAKI6WH/e8k3QX6pf0i8jpQkQ=;
 b=t1HKc9CILrk1ALGkZO3Uij7IsKbRqtxUhKSoq+aNTo6AI26j+UJpmlVAf75b5oBE1V
 4bB460JzlP01UNELR7mOfdb+haMPoNJFarCE4Rsi+BhXwB5mBbCYzhHg2IGssuxj5OBq
 jhl/NEgdXLyjHYNF6MsgFEcXXYZIKV/tGjOa154HXsmSQpz0eD7ByiR9+D4tKCiQdhpw
 0Z1xeIJs4T7WTVD7TK9We9dQQ1KiVqdfIMsNP0dzOcuuLWiX8HoWDgitHbQlRzJMPJXz
 hrh3hqNptRtA+RHKS40q0Qwtej2bFIv88tUkZa0BkhET8JpiudBE4LhgN+YbXQ+CPaRo
 Yk+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114222; x=1798719022;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=W68qdna5StKSzAbxzgXAKI6WH/e8k3QX6pf0i8jpQkQ=;
 b=ufEsporMSgxrOgJ2UXhJfPM71xFVn15a6m3S6lnAaORtmQgJw/YbzJ5+oyNuMW90g0
 AQztf3Ux4Lo4nEr1AovAqgrp+jaz3vCV1MpbsE2HNOv32F70FEydHmFaUa6pQFixiX1j
 xFjRs2wRWvUf1CxUIDDbKK2dUnWEd1uAMj5pNUqFBA6Lyitlb3RnfltQqWHVAE8SoAYr
 egnobk/h/XsnmWnvX9bOqUWXcU2qQmHwX5KWK1D6MV7Ub2yyyM76qkA5pKCwRTUayspC
 SEOuwvVaJFlk9qwkq+FrNwaY60lxhLkyQAPKV5UAh/6iqRh8qE+RT04tkUEVEYAhShzl
 YVkw==
X-Forwarded-Encrypted: i=1;
 AL+hErEI7Z7woyuSydz2eT26FliX7SOj3nI7DEGZWdYysW7K3ymcablRAJOPHmivEE1fBkkHgXfaPOw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH+QtuV8bZvj/WDSh8ZrKKvT3oPA9rGtP4BCQy0eGP0UraNZ3Cc
 7T8E5ba6MbMEm4KCs6YdpC5R7heKblQhLoWHvr+3p64Hc8k7XR9nop/mDCWRr+XMhUA=
X-Gm-Gg: AZFdTZcPwnwRIEu/l3InTnaEodE/VAY6GsZL4wE4PhCYv3EZNwo3hSKjb9W0/xHmz0O
 +h8qTRy69L+pVgh1chUGqL5YP/dEJd82QVO9Vxr7F1PhhlRyLBFFPtTmNOeeUA4FS/wYN/3/Uys
 dw531bsYh9xNWK17aTD3QqnhIawWCbI2LTrqabriyn62942rfjDeJusiPj4p41YcwFX/tz4Wg/5
 am5w6rEa7J5PVVsgJ1iA2Kl482QX6gPwiXu/nKpmso0euAevXZ2xo1KUkqc74XJ82YP6/rR8v0r
 gi66fh43JICepjH/aNn6UPXNvDawQVlukPDraaTNOTkrQMlO2VC5i6c5eQXJuLYYY3w4FMlkoAM
 9nDSjOVjtCGsg9qdtNOpmKOjS2o7YRP5yojOqVxWx5lGqtIKX5YBWZi9aTJ7IjDeGW7M+pcKsS1
 HToQLqSyXQvQoDL6g5EPEpgqw0DBAn/DU6dNMpoUgE5jbA2iCOc49xwO4ispgREx8qEhEF5n6nx
 OYpkTbMoXKq43FaUERUW9QRUW9QyF/IWkDKjAdmqu2rBHSbFgDxPzh18LTsZvKl/u8gCN9O54cH
 oVSbL8HTjFqZi0eWffMFIcHUB0KFSrcF0NIy08sc5AcIQiXPvHHWGFJqF9/3oDDLdDJk9wh4cxk
 B0lCS2UKpMg2ZCSQaqK6uA6tkE9QMghJ8P9bX8hELJw9XyRNCFIzIMTSBhiuYwD68k8Bc/cHV2H
 DUu7BO8PJwOlFYXF3ZxnuE9XhhPwzcg8IMhBF1T9aP378j0yIKVM72dE+K2iXC
X-Received: by 2002:a05:6000:2904:b0:4e7:6093:3f33 with SMTP id
 ffacd0b85a97d-4effb7ab4cdmr15227414f8f.8.1798114221548; 
 Thu, 24 Dec 2026 04:10:21 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:21 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 11/13] gpio: Add Microchip LAN969x SGPIO support
Date: Thu, 24 Dec 2026 13:08:34 +0100
Message-ID: <20261224121002.254921-12-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224121002.254921-1-robert.marko@sartura.hr>
References: <20261224121002.254921-1-robert.marko@sartura.hr>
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

Changes in v3:
- Align wrapped function parameters.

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
index 00000000000..fa8e9612e33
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
+				    u32 *port, u32 *bit)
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
+				   const char *label)
+{
+	u32 port, bit;
+
+	return microchip_sgpio_port_bit(dev, offset, &port, &bit);
+}
+
+static int microchip_sgpio_set_output(struct udevice *dev,
+				      unsigned int offset, int value)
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
+					   unsigned int offset)
+{
+	return dev_read_u32_default(dev, "reg", 0) == 0 ? 0 : -EINVAL;
+}
+
+static int microchip_sgpio_direction_output(struct udevice *dev,
+					    unsigned int offset, int value)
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
+				     int value)
+{
+	return microchip_sgpio_set_output(dev, offset, value);
+}
+
+static int microchip_sgpio_get_function(struct udevice *dev,
+					unsigned int offset)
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

