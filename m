Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F698606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 22:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jaH4IgFu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A891560A68;
	Tue, 22 Dec 2026 22:20:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 03IJAfQZdONV; Tue, 22 Dec 2026 22:20:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BE218605D0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797978051;
	b=gg2F5tKKS9SoerTYihI4XXG/xKHgEEafcmC1hjwJKa/Tctj832EF+unoWgxCCBOC8iDK
	 kAFuMQK4pWanlI9i/DPVhmbrs/pRBgfPS7W9xT5eouxqmm1g1/T1PxY41ylWu84n2uUwF
	 2qpm6DPrkKfzBgx2XQbx01SEypswhpRkFFrKwMfmNfcR+r5S3mUXL92yvnS1+CqkEHegc
	 xqWbgeazR4yQwch5AxFCoXKbgkFEDosz1JC6wd8qqHjh6nYVZ1nAflS3PtwGHGiQ1raUx
	 0UMFjpCoDQaAXodBIezTp591UDBLMpNM2dvPUJitmoKfVdmiZs9Xrb9bcysylSyorkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797978051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sSf7P4jijydzL7lpEskwoz3ztRbxPnCGZFaTEvqQRUw=;
	b=ZJw2KXD0/gnED0XbLRFQQB5duEyD5sVGb0VRD3qmKa/154G1GgqYSvpGZ5QrCLx57ifV
	 dvZSjZH/6B5YmaTKJSinaus/ChjcfAt6ksd88LbUT3dGTvS/pUxIqNO+jIyXliAqVAiGs
	 F0G1UMVxSJ8tStNSOa2v0bbATF17m7oA6KAFMnad8cZ32EBMj5EGNHhRjEZKD9KZBAOda
	 xAMOlg5d8lAKe1Mcq1vYUJ3AXAMSxbHY6b0aAmFTtZw7VZ0uONV8NzBAdhMF8Femsb77x
	 UtEYwRWdvRkyBS10MesIztN/KtJiRDKXqRVeiwsY5L2n4JdV0CE1yfXxXz6UY2fkhyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797978051;
	bh=sSf7P4jijydzL7lpEskwoz3ztRbxPnCGZFaTEvqQRUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jaH4IgFu/eqfuNqjlYkuJ/aS1Tomb7OcxZByrnyEDm7D68XUzOxLLjOFTdPo+YWlL
	 XEhAHnm0p66nOu1csIbfoDelFL2UQacoFTIpLY/NIbizB51Flkk3gH9icr3lK/PDkS
	 q0tyFdsMKyOoJzq0KcPYTwtI3jTSrdUwMOFNQmlDvLRYhXBXNbjEWOZtoqWoKsOHSk
	 WM6BCUa58r9/NPHNjT6KEbS8n0AXIztd2/7PZLtwvxq/W+kffGw+iWkq5vLYU2AGMz
	 T1waumzGU9NEI+yF+eOX7W8LoodMxPTpjdzzWQoRBItWsc43Pxo8PbyoHPyjcEcN+u
	 Cc/NYKHPSFf5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BE218605D0;
	Tue, 22 Dec 2026 22:20:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 347413F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 172A880AE6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mB7busU9vdOA for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 22:20:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0BC5680AD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=209.85.128.52
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.52;
 helo=mail-wm1-f52.google.com; envelope-from=tanurelinux@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=linux.com
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0BC5680AD1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:46 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so11599415e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:20:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797978045; x=1798582845;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sSf7P4jijydzL7lpEskwoz3ztRbxPnCGZFaTEvqQRUw=;
 b=IBjhGGnHxbby3317P7mTKzES5uE9uhS3Mm/UIW2UOItCAsLNW6STigm6MaV6jiW08g
 lwhmn7tE14E1hoKNZzIk8Cz47kJi9UrYXZ13K1167teEjw6g/bClfpiK4fyF7q3FB+UG
 oTjB+olFdCPOavdbnb3DFnD21WLbktNagnqz8ysH/sWNG7qiOaVafRkjkK20tdxGCkVV
 OV4K+oIBedCV8BcK1ucaextPgUuUtGpdpH9x010o6p9SK/uEnMYXQAfb/TF7zcs5mqLU
 riuX9QEg5nxR/zQ2qPqfwBsGutaobGPoNJOGsowUbVOkok0iU50MWPViyVRJR8LaZ3L0
 m4ng==
X-Gm-Message-State: AB4q+uHuP1NT+SwiiD3qj32wFJNCD3HH0P9jQblb2ZWL2gHQppDeU3Y8
 hPS5UNybjjPs/CgrnPPwfmvZtEbf4tPNNWi3HvTFX4LyLrH61FAuQWPKX+oRG2uQ
X-Gm-Gg: AZFdTZeMh68Z1i7dkCN6vkKgclUv+DCAcPIFi5+0yyllD5j7JjWqi6yweTIWoQ9oDl5
 OAlYoBef3T80J/wyZKltxZHDYPFetEgch6Kof7mVDX8dHAaP0vl5FFUxbbTnivazPsQGoLer86S
 zS33wjhShKiGP0c6+gVSczt5oDFkRy3Jx1eAwb+aCyGCWT3Z/SFC1DaBiYyDNuIGAlEb4RD3jRG
 qjra9XTi8ZVtZVOnmToVFeyzkI5a6Zc0WfOBWxijXaNWI/dfMh7xJZkl05NlYVLs8s973Vg8/+b
 2BcxHwB745LyY/PHJ6387oBEmo11/SSyOcCx4bAE55VlWRiOHlQW5KZF7dxknSMgOPTV03pUyRD
 Ful72EVzKfNGsXVA9z2mw98muiP+R+bye7yGEq4k93ZFKEtA1AKwA+BZNyPYqP6ybemCXZnxQkk
 sN2W7tgJLa45yb4JVDgKmv96xsbb3Gz68i49GnqhUH9uE7efZazsswatDN4ur/npd+VdH8OD4oO
 ZaUoRqxhmBYyjLJngJum41Lft/wUIST6La0vK1sbQhzFVzNRwfXckUv8lopkcdARaQHZgd8Umw8
 9jS7AbU8gr3m4sxf42WqtLZCQzUXC1hGsoDFIFZDxA0SDe8wvDXMz5V9V6RVcS9LwjpXgnAOYyD
 0kkl9gBL8ykAcWMqGL0QxRMg3ykS7ybpNUQundG/zG9yhAik=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id
 5b1f17b1804b1-4bdcf8b9125mr63423025e9.28.1797978044851; 
 Tue, 22 Dec 2026 14:20:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm289335375e9.4.2026.12.22.14.20.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:20:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: u-boot@lists.u-boot-project.org
Cc: neil.armstrong@linaro.org, sanderson@brivo.com, trini@konsulko.com,
 ilias.apalodimas@linaro.org, funderscore@postmarketos.org,
 u-boot-amlogic@groups.io
Subject: [PATCH v3 1/4] serial: meson: add Amlogic T7 UART support
Date: Tue, 22 Dec 2026 22:20:39 +0000
Message-ID: <20261222222042.142681-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222222042.142681-1-tanure@linux.com>
References: <20261222222042.142681-1-tanure@linux.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver divides the 24 MHz crystal by 3 to make the baud rate. The
Khadas VIM4 console runs at 921600, where the closest rate is then
888888 baud, 3.5% too low, and the console shows garbage.

Divide by 2 on the T7, like Linux and the vendor firmware: the rate
becomes 923076 baud, 0.2% off. Wait for the transmitter to finish before
changing the rate, so the last characters are not lost.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/serial/serial_meson.c | 40 +++++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/drivers/serial/serial_meson.c b/drivers/serial/serial_meson.c
index 336ca552ead..d0fcef018e5 100644
--- a/drivers/serial/serial_meson.c
+++ b/drivers/serial/serial_meson.c
@@ -62,26 +62,43 @@ struct meson_serial_plat {
 #define AML_UART_REG5_USE_NEW_BAUD	BIT(23) /* default 1 (use new baud rate register) */
 #define AML_UART_REG5_BAUD_MASK		0x7fffff
 
+#define MESON_UART_XTAL_DIV2	BIT(0)
+
 #if CONFIG_IS_ENABLED(DM_SERIAL)
-static u32 meson_calc_baud_divisor(ulong src_rate, u32 baud)
+static u32 meson_uart_xtal_div(struct udevice *dev)
+{
+	return (dev_get_driver_data(dev) & MESON_UART_XTAL_DIV2) ? 2 : 3;
+}
+
+static u32 meson_calc_baud_divisor(struct udevice *dev, ulong src_rate, u32 baud)
 {
 	/*
 	 * Usually src_rate is 24 MHz (from crystal) as clock source for serial
 	 * device. Since 8 Mb/s is the maximum supported baud rate, use div by 3
-	 * to derive baud rate. This choice is used also in meson_serial_setbrg.
+	 * (div by 2 on T7) to derive baud rate. This choice is used
+	 * also in meson_serial_setbrg.
 	 */
-	return DIV_ROUND_CLOSEST(src_rate / 3, baud) - 1;
+	return DIV_ROUND_CLOSEST(src_rate / meson_uart_xtal_div(dev), baud) - 1;
 }
 
-static void meson_serial_set_baud(struct meson_uart *uart, ulong src_rate, u32 baud)
+static void meson_serial_set_baud(struct udevice *dev, struct meson_uart *uart,
+				  ulong src_rate, u32 baud)
 {
 	/*
-	 * Set crystal divided by 3 (regardless of device tree clock property)
+	 * Set the divided crystal (regardless of device tree clock property)
 	 * as clock source and the corresponding divisor to approximate baud
 	 */
-	u32 divisor = meson_calc_baud_divisor(src_rate, baud);
+	u32 divisor = meson_calc_baud_divisor(dev, src_rate, baud);
 	u32 val = AML_UART_REG5_USE_XTAL_CLK | AML_UART_REG5_USE_NEW_BAUD |
 		(divisor & AML_UART_REG5_BAUD_MASK);
+
+	if (meson_uart_xtal_div(dev) == 2)
+		val |= AML_UART_REG5_XTAL_DIV2;
+
+	while ((readl(&uart->status) & (AML_UART_TX_EMPTY | AML_UART_XMIT_BUSY))
+	       != AML_UART_TX_EMPTY)
+		;
+
 	writel(val, &uart->reg5);
 }
 
@@ -109,7 +126,7 @@ static int meson_serial_probe(struct udevice *dev)
 		return ret;
 	ulong rate = clk_get_rate(&per_clk);
 
-	meson_serial_set_baud(uart, rate, CONFIG_BAUDRATE);
+	meson_serial_set_baud(dev, uart, rate, CONFIG_BAUDRATE);
 	meson_serial_init(uart);
 
 	return 0;
@@ -165,7 +182,7 @@ static int meson_serial_setbrg(struct udevice *dev, const int baud)
 {
 	/*
 	 * Change device baud rate if baud is reasonable (considering a 23 bit
-	 * counter with an 8 MHz clock input) and the actual baud
+	 * counter with an 8 MHz or 12 MHz clock input) and the actual baud
 	 * rate is within 2% of the requested value (2% is arbitrary).
 	 */
 	if (baud < 1 || baud > 8000000)
@@ -179,14 +196,14 @@ static int meson_serial_setbrg(struct udevice *dev, const int baud)
 	if (ret)
 		return ret;
 	ulong rate = clk_get_rate(&per_clk);
-	u32 divisor = meson_calc_baud_divisor(rate, baud);
-	u32 calc_baud = (rate / 3) / (divisor + 1);
+	u32 divisor = meson_calc_baud_divisor(dev, rate, baud);
+	u32 calc_baud = (rate / meson_uart_xtal_div(dev)) / (divisor + 1);
 	u32 calc_err = baud > calc_baud ? baud - calc_baud : calc_baud - baud;
 
 	if (((calc_err * 100) / baud) > 2)
 		return -EINVAL;
 
-	meson_serial_set_baud(uart, rate, baud);
+	meson_serial_set_baud(dev, uart, rate, baud);
 
 	return 0;
 }
@@ -245,6 +262,7 @@ static const struct udevice_id meson_serial_ids[] = {
 	{ .compatible = "amlogic,meson-gx-uart" },
 	{ .compatible = "amlogic,meson-a1-uart" },
 	{ .compatible = "amlogic,meson-s4-uart" },
+	{ .compatible = "amlogic,t7-uart", .data = MESON_UART_XTAL_DIV2 },
 	{ }
 };
 

base-commit: 401312d45ab18790d5b97ebaa1ea754cf004a1c5
-- 
2.56.1

