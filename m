Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD97606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 07:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=duarljAw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbQaiKK0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0155F606A6;
	Sun, 13 Dec 2026 07:35:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FVrsz1TylV26; Sun, 13 Dec 2026 07:35:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E91EE6065E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797147323;
	b=G/J8cflNbAMjggxUeGMPFywvRQ8ATigIRm9gRdxiS4l2MUNENuzzt92u4csX7sZrc0Dy
	 Jt6LsaUgN9kN/aOtB9x/ed/WS5PYBm2KPCah18jJsazclp0tiXkFC6Pah1N0i1sYS0omP
	 D5EWKKJ+J7qwiM9QwxQpHT70a2QPxEZb0RAtE06TXSP092IQ0Od7BpDAwNEQq8dS08Cm6
	 uyo22QiY1LbKhO2y8MwzXUe/RpnMdKuONPUxh/aaPHSH67dFJQEyqC8HS6wJRIJjmMhnM
	 ecq7TsqEvBh69SATgnTWEFJZbcQaOVjPTmM6eK161RaooPTIYzkz7cWMqto4M9DnTgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797147323;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yGfZRTIPF7SnknZWe7CIVobBtmvqkP4+lINu08SnwkQ=;
	b=JeMO3NrD3iRTym4Yogx5MwClnVd5+I3VTTq8J8PBC8G4tjd616ixWeV98Tt6YDriGLsh
	 K4en7BXWmQpgQeQZXQHi+r8DycGImV22NEY9qecn33hiGZLB8oOs8WUV1YqNX0IE2xB/I
	 bxM4m9xAHxVwq1XWGZ6yB9+JoGV9uaAqHgdYmBOKuL4NqMwfrAmDCuASHFkV6ri+5TXeQ
	 FlbXtEArERlVmdrp3sACVrY821lHyxlQvNDXPsWt6uWksAo6VfWMoUQCUn9jMLCy7H9F5
	 VBXx1aeRLJ7Flf6vLC96qQXMlbMSGHIO6GjNTyjCmJFMplaIKlYS6wGL9zBALD3Hc8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797147323;
	bh=yGfZRTIPF7SnknZWe7CIVobBtmvqkP4+lINu08SnwkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=duarljAw66RJZ+PxaMbDDo7ek73ZIw1Bl7Ty0kI7p3Px3Fqfa6QYNGUdHz/o3yOYK
	 wRtEH78Y+Py5t2ZLDsEMjclbhA7nfw+LY9TydcuGBuO8+JSlxbqZuqeSaocqAO/KYm
	 x94mdfND70YkhokPUUJ8T5EE4oQRIFmKcHUuFWzEh2gdCUQqN5GThqjJ5KdqMxC0Pe
	 Zso+a8M0O7A9ShK8gZdVGq/dAYWiyuPyLZfJO07OCzUNdyr6xGCUresIVP5EPBC2On
	 gUT5g3KZDhV9i+gLLt81hMsJRlKZGJ7HuTC+ynXTqdZt0V/WqvOLFwGNLLF3mT7Yh4
	 T/aslqO6ibk7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E91EE6065E;
	Sun, 13 Dec 2026 07:35:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BEA3A92E
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A43F580F55
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RecpMo7xo7lh for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 07:35:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 67C0F80F50
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=prasanth.padarthi10@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=wbQaiKK0
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 67C0F80F50
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:19 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 513D283FEE; Sun, 13 Dec 2026 08:35:18 +0100 (CET)
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 0E0E782FC7
 for <u-boot@lists.denx.de>; Sun, 13 Dec 2026 08:35:11 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=prasanth.padarthi10@gmail.com
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38431138772so3187220eec.1
 for <u-boot@lists.denx.de>; Sat, 12 Dec 2026 23:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797147309; x=1797752109; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yGfZRTIPF7SnknZWe7CIVobBtmvqkP4+lINu08SnwkQ=;
 b=wbQaiKK0eStdehRlxm6FN4P3TANXfdvNEY/NQs0Fn0ZGOK4u4q1SkT/Oy3r+m5Uchc
 jWpIpXtIddipFkt8+xAr5zxJPiBm2uZSu3XpQ6GHO36Vciw22M5I2I0xLIYEkRaP0hm2
 5oExYC+TdYQ4bRAzOLN8Agu9qx0/ZpURgATUxsWnQVm7/qdhJYJqdQOvAuY6hzS97aFr
 jGirfNnK/5QHK6Ek3WQXdDWn8u849dDe38VBLH1V2bHgdskNjRLbLjURAAEWh1+VHPaC
 yDbvcN8jpyKXI1WRwU99iH7tyWq+eptZGvGuyHLEGYj5sntXMxK3U8pwcnL6m/3yPtXv
 CifQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797147309; x=1797752109;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yGfZRTIPF7SnknZWe7CIVobBtmvqkP4+lINu08SnwkQ=;
 b=swBN4a6Ggj8vnhVMbNpRCxcJfc67T03VE+fL8vluFSePKO3FIUIzLAOs4qn6dSqKBo
 diF/NrQRYDwxnsTDAEfXGX2DfiCmWhWbHi9L3TxxIva0EOP4xkxLwoSE/KOnvAL8nzns
 wWqFyTaPYK2KfnWOIA5g6NdLWdL+nEpiUn4YV9jIOZ+5M5k5uU9p/1251RYV1bmOsl+r
 04LtEs17GmOYXagVKx4tkbmIqCVRurDOzAEgZt/L9Nu1/l45jqOX7cSmcJpCbM+z33px
 L7Urw+q1hpnaoRjUKSbpQ0hJBiuyD6cga0V5h7HU6WFhn2XUMWsaG3+t4rjmPBH35VRo
 yabw==
X-Gm-Message-State: AB4q+uGsTmjGfQDomwLZgEmTMZBoCCqCW5gc9DYFkGzxWVV1Tn0d5d3s
 jwW3CdNs6vSrsijP8mVRegPHWg9suI45WpbljZimsHQBLeSJS9fxrbfA/4wKqw==
X-Gm-Gg: AZFdTZe/GCSH1MojGse5zs7SvQPD1yJW0/vp2Hiwr3zhYTDr1wLDFejOrnrSaEAjhiX
 V3Lsz5zpHmgCeRlLC8xBdOgBXLSxzWAFsQTcoZS6btiepLoDvQSvb88SG1GVmaLY3knn/I1SOBe
 QLOGWLjVlPgrinQj9pBQ/VpnBqzlLeFzG0jzniiGr/b8reK6ZlUavdDMheXszx+GDOZCTUGVnrh
 JkNLUf9PFf9P/M0jpNMmRY+0caahetlOav7xBz6HSAeWxsQ1D1Ik1yjJCLVZ4jJRdgMosBQm2uA
 wAJUq20qW8YA28nVJFNf21D2zTDmXIl+1wrdJycFecYs05MpTfZw6fjBGQ7L6o2ux0wp4sjhTDe
 I9fhMAqONZ0+iZuslbEFh5KnE/XeWInNVv3VjLWWnicydoM/WIb2PYAtbAOySmvO3Ay2m6DUvaV
 CgQkeA2BYlKSKUtLy++HVcuh3+T8t3o46ngReHdNKEuCDICESqL4NtcbY0ctAkw+OKBfvck+a9J
 5BqMbYgzCus78MVCB3Pq9hQhr7LICEAHLtf4ZZF6WbrFnFompcz2glfqQ2fgx0Vf2MBBzefT/Dp
 d4cBmUKosRh6KSruszSuRjwwPAsfzhZMp/TPD1g0I9rCf+Q=
X-Received: by 2002:a05:7300:4349:b0:386:cffd:bda6 with SMTP id
 5a478bee46e88-389f61eea55mr4512515eec.5.1797147309040; 
 Sat, 12 Dec 2026 23:35:09 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758e914sm18335636eec.4.2026.12.12.23.35.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 23:35:08 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.denx.de
Cc: ryan_chen@aspeedtech.com, chiawei_wang@aspeedtech.com,
 BMC-SW@aspeedtech.com, joel@jms.id.au, trini@konsulko.com,
 sumit.garg@kernel.org, maintainers@aspeedtech.com,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH 1/3] misc: aspeed: add AST2600 BSRAM driver
Date: Sun, 13 Dec 2026 13:04:30 +0530
Message-ID: <20261213073432.118642-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213073432.118642-1-prasanth.padarthi10@gmail.com>
References: <20261213073432.118642-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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

Add a driver-model misc driver for the AST2600 battery-backed SRAM.

The driver obtains separate protection and payload resources from the
device tree, validates alignment and bounds, unlocks the protection
register for writes, verifies each word, and restores the locked state.

This patch provides the hardware access layer only. Board allocation,
boot-diagnostic records, and the Linux handoff are separate changes.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/misc/Kconfig        |   9 +++
 drivers/misc/Makefile       |   1 +
 drivers/misc/aspeed_bsram.c | 155 ++++++++++++++++++++++++++++++++++++
 3 files changed, 165 insertions(+)
 create mode 100644 drivers/misc/aspeed_bsram.c

diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index a0aa2904..d2dbf89a 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -13,6 +13,15 @@ config MISC
 	  set of generic read, write and ioctl methods may be used to
 	  access the device.
 
+config ASPEED_BSRAM
+	bool "ASPEED AST2600 BSRAM support"
+	depends on ASPEED_AST2600 && MISC
+	help
+	  Access an assigned AST2600 BSRAM payload through the misc uclass.
+	  The board device tree supplies the protection and payload resources.
+	  This option does not assign a payload region or authorize writes.
+	  Board ownership and protection semantics must be documented separately.
+
 config SPL_MISC
 	bool "Enable Driver Model for Misc drivers in SPL"
 	depends on SPL_DM
diff --git a/drivers/misc/Makefile b/drivers/misc/Makefile
index 1d950f7a..24931042 100644
--- a/drivers/misc/Makefile
+++ b/drivers/misc/Makefile
@@ -11,6 +11,7 @@ obj-$(CONFIG_$(PHASE_)CROS_EC_SANDBOX) += cros_ec_sandbox.o
 obj-$(CONFIG_$(PHASE_)CROS_EC_LPC) += cros_ec_lpc.o
 
 ifndef CONFIG_XPL_BUILD
+obj-$(CONFIG_ASPEED_BSRAM) += aspeed_bsram.o
 obj-$(CONFIG_SANDBOX) += sandbox_adder.o
 obj-$(CONFIG_CROS_EC_I2C) += cros_ec_i2c.o
 obj-$(CONFIG_CROS_EC_SPI) += cros_ec_spi.o
diff --git a/drivers/misc/aspeed_bsram.c b/drivers/misc/aspeed_bsram.c
new file mode 100644
index 00000000..f346ce4a
--- /dev/null
+++ b/drivers/misc/aspeed_bsram.c
@@ -0,0 +1,155 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * ASPEED AST2600 BSRAM access driver
+ *
+ * The payload window is read through the misc uclass. A write unlocks the
+ * protection register, writes and verifies every word, then locks the
+ * protection register again and checks that the lock took effect.
+ */
+
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <errno.h>
+#include <misc.h>
+#include <linux/string.h>
+#include <linux/delay.h>
+#include <asm/io.h>
+
+#define BSRAM_UNLOCK_KEY	0xdba078e2
+#define BSRAM_LOCKED		0
+#define BSRAM_UNLOCKED		3
+
+/* Payload window, relative to the protection register */
+#define BSRAM_WINDOW_START	0x100
+#define BSRAM_WINDOW_END	0x180
+
+struct aspeed_bsram_priv {
+	void __iomem *prot;
+	u32 __iomem *data;
+	size_t size;
+	bool lock_failed;
+};
+
+static int aspeed_bsram_check(struct aspeed_bsram_priv *priv, int offset,
+			      int size)
+{
+	if (offset < 0 || size < 0 || (offset | size) & 3)
+		return -EINVAL;
+	if ((size_t)offset > priv->size || (size_t)size > priv->size - offset)
+		return -ERANGE;
+
+	return 0;
+}
+
+static int aspeed_bsram_read(struct udevice *dev, int offset, void *buf,
+			     int size)
+{
+	struct aspeed_bsram_priv *priv = dev_get_priv(dev);
+	u8 *out = buf;
+	u32 word;
+	int i, ret;
+
+	ret = aspeed_bsram_check(priv, offset, size);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < size / 4; i++) {
+		word = readl(priv->data + offset / 4 + i);
+		memcpy(out + i * sizeof(word), &word, sizeof(word));
+	}
+
+	return size;
+}
+
+static int aspeed_bsram_write(struct udevice *dev, int offset, const void *buf,
+			      int size)
+{
+	struct aspeed_bsram_priv *priv = dev_get_priv(dev);
+	const u8 *in = buf;
+	u32 word;
+	int i, ret;
+
+	ret = aspeed_bsram_check(priv, offset, size);
+	if (ret || !size)
+		return ret;
+
+	/* Never write again after a failed re-lock, or if already unlocked */
+	if (priv->lock_failed || readl(priv->prot) != BSRAM_LOCKED)
+		return -EBUSY;
+
+	/* A3 v1.2, section 35.1: wait at least 1 us after reset. */
+	udelay(1);
+	writel(BSRAM_UNLOCK_KEY, priv->prot);
+	if (readl(priv->prot) != BSRAM_UNLOCKED) {
+		ret = -EIO;
+		goto lock;
+	}
+	for (i = 0; i < size / 4; i++) {
+		memcpy(&word, in + i * sizeof(word), sizeof(word));
+		writel(word, priv->data + offset / 4 + i);
+		if (readl(priv->data + offset / 4 + i) != word) {
+			ret = -EIO;
+			break;
+		}
+	}
+
+lock:
+	writel(BSRAM_LOCKED, priv->prot);
+	if (readl(priv->prot) != BSRAM_LOCKED) {
+		priv->lock_failed = true;
+		dev_err(dev, "failed to lock BSRAM, writes disabled\n");
+		return -EIO;
+	}
+
+	return ret ? ret : size;
+}
+
+static int aspeed_bsram_probe(struct udevice *dev)
+{
+	struct aspeed_bsram_priv *priv = dev_get_priv(dev);
+	fdt_size_t prot_size, data_size;
+	fdt_addr_t prot, data;
+
+	prot = dev_read_addr_size_name(dev, "protection", &prot_size);
+	data = dev_read_addr_size_name(dev, "payload", &data_size);
+	if (prot == FDT_ADDR_T_NONE || data == FDT_ADDR_T_NONE)
+		return -EINVAL;
+
+	if (prot_size != sizeof(u32) || !data_size ||
+	    (prot | data | data_size) & 3)
+		return -EINVAL;
+
+	if (data < prot || data - prot < BSRAM_WINDOW_START ||
+	    data - prot >= BSRAM_WINDOW_END ||
+	    data_size - 1 > (fdt_addr_t)~0 - data ||
+	    data_size > BSRAM_WINDOW_END - (data - prot))
+		return -EINVAL;
+
+	priv->prot = dev_remap_addr_name(dev, "protection");
+	priv->data = dev_remap_addr_name(dev, "payload");
+	if (!priv->prot || !priv->data)
+		return -ENOMEM;
+
+	priv->size = data_size;
+
+	return 0;
+}
+
+static const struct misc_ops aspeed_bsram_ops = {
+	.read = aspeed_bsram_read,
+	.write = aspeed_bsram_write,
+};
+
+static const struct udevice_id aspeed_bsram_ids[] = {
+	{ .compatible = "aspeed,ast2600-bsram" },
+	{ }
+};
+
+U_BOOT_DRIVER(aspeed_bsram) = {
+	.name = "aspeed_bsram",
+	.id = UCLASS_MISC,
+	.of_match = aspeed_bsram_ids,
+	.probe = aspeed_bsram_probe,
+	.ops = &aspeed_bsram_ops,
+	.priv_auto = sizeof(struct aspeed_bsram_priv),
+};
-- 
2.47.3

