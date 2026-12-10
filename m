Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1969606A697
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CGZFVmtX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z9SzK1ih
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC79A60B3C;
	Thu, 10 Dec 2026 18:13:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fT2Axmw9gmCp; Thu, 10 Dec 2026 18:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CDAE860B0F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926434;
	b=miQezvabntyMenRq+gJ/g+8fp2u52oDfytdqkrBlHIHDxTUuiQbkh1vdZdIQ4oPv1/GD
	 9S5wEoVggX17qS3jYF3gLp7FoxO9Lh9Q8/POIdhrQ54IhxVK5i7dCf8yIYq7jG/XVM/UN
	 2xMmB9Jc+pNRXQkod+ExkgOIA7DpL7kk/GsQacRaf3Cdi6ETvRbtInQvqo2gGUhsJiTDd
	 SRU9YRT+l2wvm/a73tbgmAA5jDXatTRFoUcF1S+U//x4QPZQhk0TPi3UDEbqGKXhufyeL
	 LQXgU2ViMUbdrESehQA3ru1T8q/Wjpppn1McRcLx7f7VUzz1kPPUC6T2R5M1INfYgQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926434;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AZFf1k5IK0ZcrB1oPT5U5qXJfD6srePRTEgUZJdi/YA=;
	b=djmpixOcmDhtmegsq8K5dfr6bGKM81EuiIiPl9eOeZhx0C/gVmzhHM3EgD1l7sRf6Asz
	 4v12BNuKXDxW4yTfgfz8l7bG0YniiUCyN/AJbGT9IErPPMPqib0cLrHigowLqIojzKQKY
	 9yjN50yFWb2dda31RMTywWSTV2tAnqXWrJJq2BZoB9qnnMlERLymX4+lvDbHZNk10mOe6
	 cOtY8JwpAEh5rI3QmE0PhP14zs7EAwGvg++J8TkvQ/O9cwPq4y8yZeuwK/RfWeTBsWauf
	 UMp7oda4j1ZllAkdWjTFtgLoSdiqewf37TMPkbGPve9A8fqls5uxVbHByuvjtj3uLkg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926434;
	bh=AZFf1k5IK0ZcrB1oPT5U5qXJfD6srePRTEgUZJdi/YA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CGZFVmtXRfRClicysRln8ic8HLpKMcuNDNBuXtJGxCc2vTQJMols1Ho9TVTcsYDDm
	 B7vK3qTpSPOsbVSQnv1pqXESX+vEFjT30dAVPSL/TOW9rg4dmfOkOGM2Fu6mpgCjqi
	 M7DDLZe8tzcvTfBwrWxJR4QNhOio1pj8hwVpkmJoLKNs5yob+9mIhSqofUa4UBRq4j
	 lLY34OQ/D9Gn5o7/WVQOWRK9SqWG80Cnp6+6O4lLPza9tzG4yp3i8rRuOPHGGy31y1
	 YQDT9QoKd9R7OY3VKlm11qUS0BWN5CYGHZy1nNA/yDb1S7AttxFinSAJ9Cy6745SHy
	 80ae5w2+/AakA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CDAE860B0F;
	Thu, 10 Dec 2026 18:13:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 29DB9426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 23E5140CDB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OARPQXn59RgD for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 18:13:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3621740CD8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::431; helo=mail-pf1-x431.google.com;
 envelope-from=visitorckw@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Z9SzK1ih
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com
 [IPv6:2607:f8b0:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3621740CD8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:51 +0000 (UTC)
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso1673934b3a.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796926431; x=1797531231;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AZFf1k5IK0ZcrB1oPT5U5qXJfD6srePRTEgUZJdi/YA=;
 b=Z9SzK1ihQZp4SU5MhxemzIHaDk8xEeIa1qY1BKAR+ZYq6STIskUcpoCKLIgDQT8Pon
 SUhI9ZJUxXj+zK7wzIdmY0g0h7M/HSXejzh5cjqEgcFZFpPzZjV3yE4TXr7qvbbzMjxj
 vrMrmsmo/5xhjsDjn6C2iDFGgOxO/xIIRs3iJ1T1OIcAvsNvASdpxBCoR+kakLs5sCbj
 F8ZXf7+eyHgWLsxwYk0pmrkWjxEOvzmM/30uEgoOPzy54e764io99MmLDQfMa3CF7HLX
 3qihp9MiWQmc28n0EmX8jEmIpCdOHn4ugB6hpikaPYZ8c9kYSg5JE+V2cRmu9Im151ku
 f5FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796926431; x=1797531231;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AZFf1k5IK0ZcrB1oPT5U5qXJfD6srePRTEgUZJdi/YA=;
 b=gNzPCOx1qRjkEU+GdbftaYPyuivo7rRTQsiDE5V4kGenLuQ9XsIkSATdrrloK/y8oS
 o3oBmMP9mHeb5f8I1zSJJemG+wCJb3/UkBDG81LaxCCAu6etwQahiGMt2oQRP9zI/Y/d
 Kx0DAdUVGThvDMrqsRKMo1yFGntAU3UEXn2Q91HFbj9Bn9pDt7g5o+bo1eGi58JLJ4Eb
 F2KQZnYIdjJCDBFRwHL3f2HYcOSZ0yNpHiQyqWtnU70an9SSNSbRJgEGYcLcik6mxxb/
 BolAD61rJGMaNywKDVqA3wWi7bN6XjTYpAC45xiwJ2zC6qfeOoNZc6WLUK3IC96F5Wy5
 ILYA==
X-Forwarded-Encrypted: i=1;
 AL+hErGEVyupmb5BXS63Ra9diEnWEcrEgq5VKka9QiLKH3SR2gX9d2hyMmf//5xCX355LvRFghia7fI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHI1DGHgeRU0LWZLglortPIoNK4W2YUCoSNNqLYdux1C84jt3fk
 2f3SadXdJyEU139GNxMt6c5QuD6oD2HsVPrHKl5HRRnLNPQNG93f0gYt
X-Gm-Gg: AZFdTZfy6MPUM1XA4bZxlDMY5WZWCPOjgtJr2SsqRbG+cxwOHFFCiTMbmFc5bmdQwJx
 zjSVrH3vR+Bzo/A8Hj/G5lo1hk/6OW5oZAEd67Z2U0uXqLTPfrg0zBLLnmfyOrzcsyTn5N3nCva
 HNh5qVXfV17F+88Ukl7adFwu7JLaywV+rGjantn08uoFgngfAN38S0Pp3ggnm26HhenV1A+DkKR
 ITFH18vugOvSN7ZgP4MU6OY8nuE4TdScd4Tp4IIlVJnxEajFYCNAALOCtDFQ8OUoqLH6LY13gzo
 7LE/ksvA5gS73UB48Zjlu6O+ZjabXvgIIgtQRno31h861STWmwZb4ZRXd39o5OSYjR/5pNFYES1
 RTOcNl2fw9RJke18OWzDI41NWWtWMWTBkfNYojkrTcm/J6bzNrATydxc1x51B6Ln0X9sisJODzS
 rT4vghcVTdvF8kBIbzMcv9Rfzwql99XiVuCFoqKNh4mgJYAJB6efW5JgGnHjqbyZrxgilVVrrSH
 32KC9RPFU1gyS6M3tNnvbGoDsTgmS9DWk9lQhXRGZ7DgnJXmtNlUXvIpKiJpcu2wn2cMftNc241
 unGCUW8vrO0F7UTxmISSYgb+UmiVLvi12wgZe2lPhDvih6mW6TTmZI568mwh7nD4Xxhoz74CrRW
 jaxsMlp15+yM6XiGS3SUP/7cTzYohNHSEnUZWernyGbzr
X-Received: by 2002:a05:6a00:3309:b0:8e1:227e:1b99 with SMTP id
 d2e1a72fcca58-8e7c8b5225bmr325936b3a.35.1796926430794; 
 Thu, 10 Dec 2026 10:13:50 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fcb54a48sm4363619b3a.53.2026.12.10.10.13.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:13:50 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: trini@konsulko.com, bmeng.cn@gmail.com, sjg@chromium.org,
 tuomas.tynkkynen@iki.fi
Cc: marscheng@google.com, jserv@ccns.ncku.edu.tw, eleanor15x@gmail.com,
 u-boot@lists.u-boot-project.org, Kuan-Wei Chiu <visitorckw@gmail.com>
Subject: [PATCH 2/5] virtio: input: Add virtio-input driver
Date: Thu, 10 Dec 2026 18:13:29 +0000
Message-ID: <20261210181332.2899671-3-visitorckw@gmail.com>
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

Add a keyboard driver for virtio-input devices. It polls the event
virtqueue, translates EV_KEY events into key codes for the input
subsystem, and registers the keyboard with stdio.

Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 MAINTAINERS                    |   5 ++
 drivers/virtio/Kconfig         |   8 ++
 drivers/virtio/Makefile        |   1 +
 drivers/virtio/virtio-uclass.c |   1 +
 drivers/virtio/virtio_input.c  | 144 +++++++++++++++++++++++++++++++++
 include/virtio.h               |   4 +-
 6 files changed, 162 insertions(+), 1 deletion(-)
 create mode 100644 drivers/virtio/virtio_input.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ddf4623849a..f721291d057 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1891,6 +1891,11 @@ M:	Kuan-Wei Chiu <visitorckw@gmail.com>
 S:	Maintained
 F:	drivers/virtio/virtio_console.c
 
+VIRTIO INPUT
+M:	Kuan-Wei Chiu <visitorckw@gmail.com>
+S:	Maintained
+F:	drivers/virtio/virtio_input.c
+
 VIRTIO RTC
 M:	Hung-Chun Tseng <alan.tseng.cs@gmail.com>
 S:	Maintained
diff --git a/drivers/virtio/Kconfig b/drivers/virtio/Kconfig
index 39a1feb23b6..c2d895c8812 100644
--- a/drivers/virtio/Kconfig
+++ b/drivers/virtio/Kconfig
@@ -103,4 +103,12 @@ config VIRTIO_CONSOLE
 	help
 	  This is the virtual console/serial driver for virtio. It can be
 	  used with QEMU based targets.
+
+config VIRTIO_INPUT
+	bool "virtio input driver"
+	depends on DM_KEYBOARD
+	depends on VIRTIO
+	help
+	  This is the virtual input/keyboard driver for virtio. It can be
+	  used with QEMU based targets.
 endmenu
diff --git a/drivers/virtio/Makefile b/drivers/virtio/Makefile
index bec025e917d..6914ad40ca8 100644
--- a/drivers/virtio/Makefile
+++ b/drivers/virtio/Makefile
@@ -14,3 +14,4 @@ obj-$(CONFIG_VIRTIO_RNG) += virtio_rng.o
 obj-$(CONFIG_VIRTIO_9P) += virtio_9p.o
 obj-$(CONFIG_VIRTIO_RTC) += virtio_rtc.o
 obj-$(CONFIG_VIRTIO_CONSOLE) += virtio_console.o
+obj-$(CONFIG_VIRTIO_INPUT) += virtio_input.o
diff --git a/drivers/virtio/virtio-uclass.c b/drivers/virtio/virtio-uclass.c
index 495c20c35b8..03036a50c78 100644
--- a/drivers/virtio/virtio-uclass.c
+++ b/drivers/virtio/virtio-uclass.c
@@ -34,6 +34,7 @@ static const char *const virtio_drv_name[VIRTIO_ID_MAX_NUM] = {
 	[VIRTIO_ID_RNG]		= VIRTIO_RNG_DRV_NAME,
 	[VIRTIO_ID_9P]		= VIRTIO_9P_DRV_NAME,
 	[VIRTIO_ID_CLOCK]	= VIRTIO_RTC_DRV_NAME,
+	[VIRTIO_ID_INPUT]	= VIRTIO_INPUT_DRV_NAME,
 };
 
 int virtio_get_config(struct udevice *vdev, unsigned int offset,
diff --git a/drivers/virtio/virtio_input.c b/drivers/virtio/virtio_input.c
new file mode 100644
index 00000000000..5516b6e5c20
--- /dev/null
+++ b/drivers/virtio/virtio_input.c
@@ -0,0 +1,144 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Kuan-Wei Chiu <visitorckw@gmail.com>
+ *
+ * VirtIO Input driver
+ */
+
+#define LOG_CATEGORY UCLASS_KEYBOARD
+
+#include <dm.h>
+#include <input.h>
+#include <keyboard.h>
+#include <log.h>
+#include <stdio_dev.h>
+#include <virtio_types.h>
+#include <virtio.h>
+#include <virtio_ring.h>
+#include <linux/input.h>
+#include <linux/kernel.h>
+#include <linux/types.h>
+
+#define EV_KEY			0x01
+#define VIRTIO_INPUT_QUEUE_DEPTH 16
+
+struct virtio_input_event {
+	__le16 type;
+	__le16 code;
+	__le32 value;
+};
+
+struct virtio_input_priv {
+	struct virtqueue *eventq;
+	struct virtio_input_event events[VIRTIO_INPUT_QUEUE_DEPTH];
+	bool rx_queued;
+};
+
+static void virtio_input_queue_events(struct virtio_input_priv *priv)
+{
+	unsigned int num = min_t(unsigned int, VIRTIO_INPUT_QUEUE_DEPTH,
+				 priv->eventq->vring.num);
+	unsigned int i, queued = 0;
+
+	for (i = 0; i < num; i++) {
+		struct virtio_sg sg = {
+			.addr = &priv->events[i],
+			.length = sizeof(priv->events[i]),
+		};
+		struct virtio_sg *sgs[1] = { &sg };
+
+		if (virtqueue_add(priv->eventq, sgs, 0, 1))
+			break;
+		queued++;
+	}
+
+	if (queued) {
+		virtqueue_kick(priv->eventq);
+		priv->rx_queued = true;
+	}
+}
+
+static int virtio_input_read_keys(struct input_config *input)
+{
+	struct virtio_input_priv *priv = dev_get_priv(input->dev);
+	struct virtio_input_event *ev;
+	unsigned int len;
+	int count = 0;
+	bool kick = false;
+
+	if (!priv->rx_queued)
+		virtio_input_queue_events(priv);
+
+	while ((ev = virtqueue_get_buf(priv->eventq, &len))) {
+		struct virtio_sg sg = {
+			.addr = ev,
+			.length = sizeof(*ev),
+		};
+		struct virtio_sg *sgs[1] = { &sg };
+
+		if (len >= sizeof(*ev) && le16_to_cpu(ev->type) == EV_KEY) {
+			u16 code = le16_to_cpu(ev->code);
+			u32 value = le32_to_cpu(ev->value);
+
+			input_add_keycode(input, code, value == 0);
+			count++;
+		}
+
+		if (!virtqueue_add(priv->eventq, sgs, 0, 1))
+			kick = true;
+	}
+
+	if (kick)
+		virtqueue_kick(priv->eventq);
+
+	return count ? 1 : 0;
+}
+
+static int virtio_input_bind(struct udevice *dev)
+{
+	struct virtio_dev_priv *uc_priv = dev_get_uclass_priv(dev->parent);
+
+	virtio_driver_features_init(uc_priv, NULL, 0, NULL, 0);
+
+	return 0;
+}
+
+static int virtio_input_probe(struct udevice *dev)
+{
+	struct virtio_input_priv *priv = dev_get_priv(dev);
+	struct keyboard_priv *uc_priv = dev_get_uclass_priv(dev);
+	struct stdio_dev *sdev = &uc_priv->sdev;
+	struct input_config *input = &uc_priv->input;
+	int ret;
+
+	ret = virtio_find_vqs(dev, 1, &priv->eventq);
+	if (ret)
+		return ret;
+
+	input_add_tables(input, false);
+	input->dev = dev;
+	input->read_keys = virtio_input_read_keys;
+
+	ret = input_stdio_register(sdev);
+	if (ret) {
+		debug("%s: input_stdio_register() failed\n", __func__);
+		virtio_reset(dev);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct keyboard_ops virtio_input_ops = {
+};
+
+U_BOOT_DRIVER(virtio_input) = {
+	.name	= VIRTIO_INPUT_DRV_NAME,
+	.id	= UCLASS_KEYBOARD,
+	.bind	= virtio_input_bind,
+	.probe	= virtio_input_probe,
+	.remove	= virtio_reset,
+	.ops	= &virtio_input_ops,
+	.priv_auto = sizeof(struct virtio_input_priv),
+	.flags	= DM_FLAG_ACTIVE_DMA,
+};
diff --git a/include/virtio.h b/include/virtio.h
index 9dd36191584..f9abc66e6cb 100644
--- a/include/virtio.h
+++ b/include/virtio.h
@@ -34,7 +34,8 @@
 #define VIRTIO_ID_RNG		4 /* virtio rng */
 #define VIRTIO_ID_9P		9 /* virtio 9p */
 #define VIRTIO_ID_CLOCK		17 /* virtio clock/timer (rtc) */
-#define VIRTIO_ID_MAX_NUM	18
+#define VIRTIO_ID_INPUT		18 /* virtio input */
+#define VIRTIO_ID_MAX_NUM	19
 
 #define VIRTIO_NET_DRV_NAME	"virtio-net"
 #define VIRTIO_BLK_DRV_NAME	"virtio-blk"
@@ -42,6 +43,7 @@
 #define VIRTIO_RNG_DRV_NAME	"virtio-rng"
 #define VIRTIO_9P_DRV_NAME	"virtio-9p"
 #define VIRTIO_RTC_DRV_NAME	"virtio-rtc"
+#define VIRTIO_INPUT_DRV_NAME	"virtio-input"
 
 /* Feature bits for virtio 9P */
 #define VIRTIO_9P_MOUNT_TAG	0
-- 
2.56.1.987.g2ec0ab4260-goog

