Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5918606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Avalzmtr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urPicE0A
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0A9B40CB3;
	Thu, 10 Dec 2026 18:13:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IxUHZKEVnqly; Thu, 10 Dec 2026 18:13:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 894F440CB0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926431;
	b=OBpKV2yPydROGSS5BIy9a7tneGQSKuxOdk/HK8Y2xrkJYTw3UZ2n8zgLP15J9hy9yXNW
	 1iozVBT4gk9R0TfUX0ZRThabQ173nGTmHqbFYVQ5ROod0lfujwhiFvT4HgQ16HaNWMipy
	 w06aN/9KRM6kaP7ekVKFpqlfZQ9Frwq25Fvp6hUNkzHkgqVXqfVcyiQklJU+12MGXeFPu
	 r5k3FQpUdvQAdrD2f4P1QbU2CrjRO/PXPKCAKRFFjCPttsn1pqbfe6NYyxtkp7JYqaYE0
	 c4hsFxKIGmcXw/CkidUASf7BWO9LcAJmLqXXJqlHmksBWru2ofL5fAoDZHPlj8SLHew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926431;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Fmf1cVqAUpbRCDuIERWKfBeagiVKbG4YiItrEeNr2fc=;
	b=XLoRVE9VaSWhBs9GO1xcGGPWieFMGzHb37VOyOH1iF3BLhkmBh8IMiFqRtB7wuNfKlMm
	 DOaOGZfz30grcOhkkHr6VBD4VLkSmCDP839xOb+XDTYawhP0vROSDNh0y83watrQv0Yv6
	 V1DBMFRQGrGVgjQetl6fVgQ6VX8XI7ZOksiKCIXTxynKS5oTacQFTBY3tiAREpBczFb+K
	 ILwCI+UVGc1BbNfdzQzcXoRI5G/KcP4kIuUR4e6z5ViTY8dOzcJdzP6QYMoDzBRZz6TcS
	 +pp9HUJFBG/O+waxapa5Lg9Ct+VhP7FhNMu1xeMuG62dgVqmsaqtjd1FGE5Ih/U/gMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926431;
	bh=Fmf1cVqAUpbRCDuIERWKfBeagiVKbG4YiItrEeNr2fc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Avalzmtr36XWXGBQs9botfNK5DWpg87Q04xmGBzTAEPr7USnb1JaI4cgVVVeEHIQq
	 icR+kW8kBLvmo/PanrY353d0dIB9GvwoH+oJa0eU5+zKexRH8CXPVT/JWEbo6Ivy7/
	 OzXRCFRjyTAJD4W9hYuz2raNZ7LoH4Ujgd5/lsQKDuU3B2hCNa8mKoxB74ALDttdzi
	 1giOMFR887TugKViw3+r434QXUWjXMHyAQcC9Oipyb61W96zZpId2urb3xun6AGWNd
	 4qq03+q06UJqbb/H7k/4ydUk7Mb2ige8+9EVEEYqG3NMDTPYSM1Fxvxp2dNxIGMQ1B
	 rCAO6XS8+zeuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 894F440CB0;
	Thu, 10 Dec 2026 18:13:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E436325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 84A0960B0F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ndZW07Mi3tY5 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 18:13:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BBF5860671
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42f; helo=mail-pf1-x42f.google.com;
 envelope-from=visitorckw@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=urPicE0A
Received: from mail-pf1-x42f.google.com (mail-pf1-x42f.google.com
 [IPv6:2607:f8b0:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BBF5860671
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:48 +0000 (UTC)
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so2003050b3a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796926428; x=1797531228;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fmf1cVqAUpbRCDuIERWKfBeagiVKbG4YiItrEeNr2fc=;
 b=urPicE0AOoRKCGbKOo4Ehd6kPCR8XC8/2DykhxtuDLgbJOV6t6ahiRPmRm9IKVd/x2
 fOWJvooMVFzEg2UTrR+iimWRSiHo2ic5F3J0rWRkmxjVtJ6S1Bu/0X7KLWu0HGslia58
 HWGx+vBtu/+epitTE88liwknJV+3FHSVmg872IjhqV0rVcm5OxNHSgvuIVxGOz4Kpg9p
 t3ait9gTlvo7a5a5ds6qJqfC32SVVuapMzO8GyQx1bJFY7rCCxST7X/1Ez2eFvgZiCbY
 LGeRcLKvEWzLjtfwJtZQYmI8ZFTHAspRLa7M1iWpUb54XKyGxaItfJ+XDy9TnneaG2RF
 axwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796926428; x=1797531228;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Fmf1cVqAUpbRCDuIERWKfBeagiVKbG4YiItrEeNr2fc=;
 b=1LaYRTdGF/uvW8EnHYfNXEyX5Kd7l/pP/yCLzLuoI7a/IkqlDpmG8audbL7Z5f3A5N
 Y0AAKyIQtXDqGyLOnlWeUuwT1F8unEn70cEeU/CwtNnQKy3JkqhoohjviXkF6PLhXUSd
 cWG+qWQdEqoUVtrJkosIhSUCEAQ0QFKUtD67/ShyLdowlkBf8qNKyEWiy93HDHqpGRxT
 8Nb7WOi0E2lJFcjaNorotxr+z20Vt7jlXEb5EjzlsBZYHhpHvTUi41+OQdtGumbfJZmr
 TmrzCgARM3hqSkqwYnodE8uZu3kDLv4Qjk0S52Fa+ngB0azkpakC7+O9vE425XL5JhAM
 HnEw==
X-Forwarded-Encrypted: i=1;
 AL+hErF6MzUc1BJkRhjB2RUblAtknRpmYqMNB8rAvsc8dGH5YCf9lXmd0YL7xs2XIaNsv0yJqTnZItM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGXpfoIPyH75k44BzDv+5a0Tjiut3Peqq86x21OCbeWhDbAE2ZJ
 TZv8OOc0KE3Dsg0Yn8Ed9WleMAOnWtvSkjQ1ul0alaBe5SbshQsE6k68
X-Gm-Gg: AZFdTZeUq8b+zjinF1mWocx9oAuDr+gAhmMOo4xAyeYv4zv0e0enoJXAd3DifkGUw2V
 Ltp6JxI+4tl06eOIFznsMmy0vW/NDbfTH6d7uX4Kkdk03D0RSio2XTx38Ydy+jtFgRYBqPYArQ9
 ITzIi3RHegHhvAgXTRaqk6+dBnZPYnm4m8HD3r2YfgXc0DsByAVHtcMJphfxwJpQ0/u6ytoC2+u
 PvJIS6YFFUqPekbJ06HPAJYHiu9fxjpH/I0Bbfq7YrXNuqKHLZ9yR1uNGfxwa62NSg4Lnl0sW+S
 b20aXFf9kMDMtukHG00rRpXHXym9iJd12UWUEbe4UniTCVdoCXcBpAl5lrOuWQRF0NecYrwVZ/G
 WOTcb8PARXtv8FaDZj1F+LgfTQx4+6H5kcphWHqZEc/wgZ7OomR8qtvj6jMkqOMCru9XEgVFqf4
 GzBHO7uPC66OcRUbAfSRypkl1ADu4Cp0ujJVojJgY9AoZSq9LHIEqT8cpu0cntVD6L8N22mfBoq
 1ThGLTy2ae/GU7dgNLkcyvrOzi0PZoqn+xwVzMHLxsrbCTj1fAnglgHTjIITZZVYRoqisuR1z+S
 +A0QoQPVZXVr8m56N57HTRE/fI6kJUsQsCUdCACj7vWCzL5J61NJAR5peMRDDGD16KQMUWY++Ja
 i29AjjGf1QgoH0M6tJb8hdrT8QilH8FdDuRtx15YCqDr+
X-Received: by 2002:a17:90a:c2c6:b0:3b4:625:3d2f with SMTP id
 98e67ed59e1d1-3b86f4f2d80mr6901278a91.55.1796926427584; 
 Thu, 10 Dec 2026 10:13:47 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fcb54a48sm4363619b3a.53.2026.12.10.10.13.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:13:47 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: trini@konsulko.com, bmeng.cn@gmail.com, sjg@chromium.org,
 tuomas.tynkkynen@iki.fi
Cc: marscheng@google.com, jserv@ccns.ncku.edu.tw, eleanor15x@gmail.com,
 u-boot@lists.u-boot-project.org, Kuan-Wei Chiu <visitorckw@gmail.com>
Subject: [PATCH 1/5] virtio: console: Add virtio-console driver
Date: Thu, 10 Dec 2026 18:13:28 +0000
Message-ID: <20261210181332.2899671-2-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210181332.2899671-1-visitorckw@gmail.com>
References: <20261210181332.2899671-1-visitorckw@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a serial driver for virtio-console devices using the port 0
receive and transmit virtqueues. Multiport is not negotiated so each
virtio-console device exposes a single console port via stdio.

Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 MAINTAINERS                     |   5 +
 drivers/virtio/Kconfig          |   8 ++
 drivers/virtio/Makefile         |   1 +
 drivers/virtio/virtio-uclass.c  |   1 +
 drivers/virtio/virtio_console.c | 173 ++++++++++++++++++++++++++++++++
 include/virtio.h                |   2 +
 6 files changed, 190 insertions(+)
 create mode 100644 drivers/virtio/virtio_console.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 9cac4e2e687..ddf4623849a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1886,6 +1886,11 @@ F:	include/virtio*.h
 F:	test/dm/virtio*.c
 F:	doc/develop/driver-model/virtio.rst
 
+VIRTIO CONSOLE
+M:	Kuan-Wei Chiu <visitorckw@gmail.com>
+S:	Maintained
+F:	drivers/virtio/virtio_console.c
+
 VIRTIO RTC
 M:	Hung-Chun Tseng <alan.tseng.cs@gmail.com>
 S:	Maintained
diff --git a/drivers/virtio/Kconfig b/drivers/virtio/Kconfig
index 48ab669f382..39a1feb23b6 100644
--- a/drivers/virtio/Kconfig
+++ b/drivers/virtio/Kconfig
@@ -95,4 +95,12 @@ config VIRTIO_RTC
 	  exposed by a virtio RTC device. QEMU v11.1.0 or later provides
 	  it as virtio-rtc-pci and virtio-rtc-device. The clocks are
 	  read-only, so the time cannot be set.
+
+config VIRTIO_CONSOLE
+	bool "virtio console driver"
+	depends on DM_SERIAL
+	depends on VIRTIO
+	help
+	  This is the virtual console/serial driver for virtio. It can be
+	  used with QEMU based targets.
 endmenu
diff --git a/drivers/virtio/Makefile b/drivers/virtio/Makefile
index ddb5ce4eb5a..bec025e917d 100644
--- a/drivers/virtio/Makefile
+++ b/drivers/virtio/Makefile
@@ -13,3 +13,4 @@ obj-$(CONFIG_VIRTIO_BLK) += virtio_blk.o
 obj-$(CONFIG_VIRTIO_RNG) += virtio_rng.o
 obj-$(CONFIG_VIRTIO_9P) += virtio_9p.o
 obj-$(CONFIG_VIRTIO_RTC) += virtio_rtc.o
+obj-$(CONFIG_VIRTIO_CONSOLE) += virtio_console.o
diff --git a/drivers/virtio/virtio-uclass.c b/drivers/virtio/virtio-uclass.c
index 4a693ea0c68..495c20c35b8 100644
--- a/drivers/virtio/virtio-uclass.c
+++ b/drivers/virtio/virtio-uclass.c
@@ -30,6 +30,7 @@
 static const char *const virtio_drv_name[VIRTIO_ID_MAX_NUM] = {
 	[VIRTIO_ID_NET]		= VIRTIO_NET_DRV_NAME,
 	[VIRTIO_ID_BLOCK]	= VIRTIO_BLK_DRV_NAME,
+	[VIRTIO_ID_CONSOLE]	= VIRTIO_CONSOLE_DRV_NAME,
 	[VIRTIO_ID_RNG]		= VIRTIO_RNG_DRV_NAME,
 	[VIRTIO_ID_9P]		= VIRTIO_9P_DRV_NAME,
 	[VIRTIO_ID_CLOCK]	= VIRTIO_RTC_DRV_NAME,
diff --git a/drivers/virtio/virtio_console.c b/drivers/virtio/virtio_console.c
new file mode 100644
index 00000000000..af4807276b2
--- /dev/null
+++ b/drivers/virtio/virtio_console.c
@@ -0,0 +1,173 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Kuan-Wei Chiu <visitorckw@gmail.com>
+ *
+ * VirtIO Console driver
+ */
+
+#define LOG_CATEGORY UCLASS_SERIAL
+
+#include <dm.h>
+#include <log.h>
+#include <serial.h>
+#include <time.h>
+#include <virtio_types.h>
+#include <virtio.h>
+#include <virtio_ring.h>
+#include <linux/kernel.h>
+
+#define VIRTIO_CONSOLE_BUF_SIZE		128
+#define VIRTIO_CONSOLE_TIMEOUT_MS	1000
+
+struct virtio_console_priv {
+	struct virtqueue *in_vq;
+	struct virtqueue *out_vq;
+	char rx_buf[VIRTIO_CONSOLE_BUF_SIZE];
+	char tx_buf[VIRTIO_CONSOLE_BUF_SIZE];
+	unsigned int rx_pos;
+	unsigned int rx_len;
+	bool rx_queued;
+};
+
+static int virtio_console_pending(struct udevice *dev, bool input)
+{
+	struct virtio_console_priv *priv = dev_get_priv(dev);
+	unsigned int len;
+
+	if (!input)
+		return 0;
+
+	if (priv->rx_pos < priv->rx_len)
+		return priv->rx_len - priv->rx_pos;
+
+	if (!priv->rx_queued) {
+		struct virtio_sg sg = {
+			.addr = priv->rx_buf,
+			.length = sizeof(priv->rx_buf),
+		};
+		struct virtio_sg *sgs[1] = { &sg };
+
+		if (virtqueue_add(priv->in_vq, sgs, 0, 1))
+			return 0;
+
+		virtqueue_kick(priv->in_vq);
+		priv->rx_queued = true;
+	}
+
+	if (virtqueue_get_buf(priv->in_vq, &len)) {
+		if (len > sizeof(priv->rx_buf))
+			len = sizeof(priv->rx_buf);
+		priv->rx_len = len;
+		priv->rx_pos = 0;
+		priv->rx_queued = false;
+		return priv->rx_len;
+	}
+
+	return 0;
+}
+
+static int virtio_console_getc(struct udevice *dev)
+{
+	struct virtio_console_priv *priv = dev_get_priv(dev);
+
+	if (virtio_console_pending(dev, true) <= 0)
+		return -EAGAIN;
+
+	return (u8)priv->rx_buf[priv->rx_pos++];
+}
+
+static ssize_t virtio_console_write(struct virtio_console_priv *priv,
+				    const char *s, size_t len)
+{
+	size_t chunk = min(len, sizeof(priv->tx_buf));
+	struct virtio_sg sg = {
+		.addr = priv->tx_buf,
+		.length = chunk,
+	};
+	struct virtio_sg *sgs[1] = { &sg };
+	unsigned int rlen;
+	ulong start;
+	int ret;
+
+	if (!chunk)
+		return 0;
+
+	memcpy(priv->tx_buf, s, chunk);
+
+	ret = virtqueue_add(priv->out_vq, sgs, 1, 0);
+	if (ret)
+		return ret;
+
+	virtqueue_kick(priv->out_vq);
+
+	start = get_timer(0);
+	while (!virtqueue_get_buf(priv->out_vq, &rlen)) {
+		if (get_timer(start) > VIRTIO_CONSOLE_TIMEOUT_MS)
+			return -ETIMEDOUT;
+	}
+
+	return chunk;
+}
+
+static int virtio_console_putc(struct udevice *dev, const char ch)
+{
+	struct virtio_console_priv *priv = dev_get_priv(dev);
+	ssize_t ret;
+
+	ret = virtio_console_write(priv, &ch, 1);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static ssize_t virtio_console_puts(struct udevice *dev, const char *s,
+				   size_t len)
+{
+	struct virtio_console_priv *priv = dev_get_priv(dev);
+
+	return virtio_console_write(priv, s, len);
+}
+
+static int virtio_console_bind(struct udevice *dev)
+{
+	struct virtio_dev_priv *uc_priv = dev_get_uclass_priv(dev->parent);
+
+	virtio_driver_features_init(uc_priv, NULL, 0, NULL, 0);
+
+	return 0;
+}
+
+static int virtio_console_probe(struct udevice *dev)
+{
+	struct virtio_console_priv *priv = dev_get_priv(dev);
+	struct virtqueue *vqs[2];
+	int ret;
+
+	ret = virtio_find_vqs(dev, 2, vqs);
+	if (ret)
+		return ret;
+
+	priv->in_vq = vqs[0];
+	priv->out_vq = vqs[1];
+
+	return 0;
+}
+
+static const struct dm_serial_ops virtio_console_ops = {
+	.getc	= virtio_console_getc,
+	.putc	= virtio_console_putc,
+	.puts	= virtio_console_puts,
+	.pending = virtio_console_pending,
+};
+
+U_BOOT_DRIVER(virtio_console) = {
+	.name	= VIRTIO_CONSOLE_DRV_NAME,
+	.id	= UCLASS_SERIAL,
+	.bind	= virtio_console_bind,
+	.probe	= virtio_console_probe,
+	.remove	= virtio_reset,
+	.ops	= &virtio_console_ops,
+	.priv_auto = sizeof(struct virtio_console_priv),
+	.flags	= DM_FLAG_ACTIVE_DMA,
+};
diff --git a/include/virtio.h b/include/virtio.h
index fb8b396d8fd..9dd36191584 100644
--- a/include/virtio.h
+++ b/include/virtio.h
@@ -30,6 +30,7 @@
 
 #define VIRTIO_ID_NET		1 /* virtio net */
 #define VIRTIO_ID_BLOCK		2 /* virtio block */
+#define VIRTIO_ID_CONSOLE	3 /* virtio console */
 #define VIRTIO_ID_RNG		4 /* virtio rng */
 #define VIRTIO_ID_9P		9 /* virtio 9p */
 #define VIRTIO_ID_CLOCK		17 /* virtio clock/timer (rtc) */
@@ -37,6 +38,7 @@
 
 #define VIRTIO_NET_DRV_NAME	"virtio-net"
 #define VIRTIO_BLK_DRV_NAME	"virtio-blk"
+#define VIRTIO_CONSOLE_DRV_NAME	"virtio-console"
 #define VIRTIO_RNG_DRV_NAME	"virtio-rng"
 #define VIRTIO_9P_DRV_NAME	"virtio-9p"
 #define VIRTIO_RTC_DRV_NAME	"virtio-rtc"
-- 
2.56.1.987.g2ec0ab4260-goog

