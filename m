Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9845A606A6A2
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ussZlPaJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBXRyWjk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7782A40CF5;
	Thu, 10 Dec 2026 18:14:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OSBCdz5eHmAQ; Thu, 10 Dec 2026 18:14:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4053C40CDD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926442;
	b=NM+PmQ3pp05HHKWECP2QstA77mOiDRc/hvzpWTAZYCV+qpApTzc3SJLI7KlgcUN9vtjv
	 n25hlAQxDgnBt3VkECSNFfq6rJ6xwS4zByxiG7pt5RSLUKDU2cXKfuSPzjdK+gQy7BbAw
	 yW/cLmcdC8dkWEvTj/1KK37AYCodWd8N1M2AjsnkjghjDzdbC52FsDKGtHMkUVfF01MGj
	 ln8RIGWsfwhLbOcMp59J9IXxmuXuYuaii2KlUUt0bp/lZorsAiPh0Rgh1RWvhgGGqp5Uj
	 zniv9+14ulwuCHSDHnBIVkGp7p7SjczaO37zHujhsHQ1OlNSHLdHKxOGE9e+LTAZSzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=q6FATJIBIycFxQwdWFUaxEhZ3kTTSaD4CZYt7BX2yx4=;
	b=MZPXxCMkzpMs30qjAAcempB+Irnw83GKswLjJwgGwYzpGeeHG4j2dCLYnUs6oS61bJNy
	 rhZqZJuO8UGn6jSOW7S8171gkf6FaDu5jlA4j2TXWZVUIqeAWj7qPqCG94wR52rpS03Lj
	 H2hI6qFpyMl2iCEw8aHOsaWJljYOrX/PbUw88t6uZPzF42WKTN5a6DEgcWu8qeRfHx4Bw
	 dzpVTh6vytCQkxf6GCEW6M1pX2915dAy1TNGAqEWNUf7PC38JLO7bRvzGvy6fg6UULSL8
	 /QEhL10VIyP7m3zA+SFzIvl+4xWcPmwe9AIP0uOxVHvtF7jDIe4Nqfii7N8LHpKJGnQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926442;
	bh=q6FATJIBIycFxQwdWFUaxEhZ3kTTSaD4CZYt7BX2yx4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ussZlPaJljCgMyCRT0lWOCKWnlJkTOeULYxz237SvXBbQUCI5qJvFHGMX9qRUcbjx
	 O3i0p6HVUQ7MPT8EYeobQjrj6ZTjwBDRpZNJss2LVTQbzMxaWNj+sLTkrn5xYK3zYN
	 HELNPPhMWcOsySFEl1BRaeBtKdBK/99ZMDQ99kq7ATJxUf3xtJ19cJr0QeQucecMvH
	 ot4ouj8Cbwo/3uB9UPBkPQZx+KJCMZNTiA2yMz715a9zhXUD7Kf0qy5UvAJQ5nvs5j
	 UQRq1j4zSKamjRVlsek/E7zgOxVwRPqhOl0tPy35cQpaC/Lnpm9A6lGPcyxtrYz2d0
	 zS5mVRi0dKWFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4053C40CDD;
	Thu, 10 Dec 2026 18:14:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E4A7E325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:14:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D52E140602
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:14:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tQTMiBlDEPGl for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 18:14:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0D7FD401A1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com;
 envelope-from=visitorckw@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uBXRyWjk
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com
 [IPv6:2607:f8b0:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0D7FD401A1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:57 +0000 (UTC)
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8d9a1df134eso1366702b3a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796926437; x=1797531237;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q6FATJIBIycFxQwdWFUaxEhZ3kTTSaD4CZYt7BX2yx4=;
 b=uBXRyWjkNGDXSAerm+PjAJ4Cg7z8T6cVI+YST232p2+iKyMxoO2mN2vQf6YghXUGH0
 GPEE1hAL2xD0hrHqaA1NZU3wrUzjx9u8A/NjJ2cq4oR2wCyOET0z5z4LvjluIfHGMcFD
 zt60tuzJm5YQrUBOPSjg3VXlKnCZVA5NdsfLKgK3W0cl04EjxefUJZCv5fsoByXFTsuy
 QWldTIBXrqv7BT4UvU/GreFGjeGXpZKbSS4Id1CEEc67KzzWLcHaGsgYxP7KDUkC2j//
 nZKfE1NveS1rHP1YvNWwJDva7ZmM095SPLCpnAVgnrPKemo3ySaitxF532v3cRNdq4FQ
 1EbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796926437; x=1797531237;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=q6FATJIBIycFxQwdWFUaxEhZ3kTTSaD4CZYt7BX2yx4=;
 b=Lozg+nF1M1NMRsG47UcUrzfVDXM3e62QXKwYdtD0vW7YX3OOh+v7OKWNev14axN2Jo
 jIQxGgOe4LA69JVtWK41k3Avf+pd5RHCeob9M74i7c1lxqWAmif8STKydaJsF2VdnKi3
 /lPRZlnpg+l3cAJgVqKiWt5CVoaiieMQSowAbHcOIXSRnUxOpLrWa8J0ee66B7dUYWtt
 xICtw+YRl/FjBxR41y+iMd6Ht954TyNYvngmkdh6VXYUf/7ydSlb7f48CyIHTtBU4weC
 /YoyQx+WvxK7UJAWw/lQ1M6FLF0gmPrfXD2TRyYyxFDwPfFmmCvCxRaM4Nz1R7ErUapM
 5vwg==
X-Forwarded-Encrypted: i=1;
 AL+hErEG9DarsfhU3EHDNrszuic0l6ORNaQ9DeNwkUKL1ZJJg2KkT/fweubAxYGz2LsfPWqMfSb5yMk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFArviccrmbzasWGccYclv/4E68PjktEWsgKti4XAOSdAU76Gt8
 TWqFITgIubnGBSYN9lirFCFXulQRQrpBjCdY8MCYPMBce5uN0byGBjd+
X-Gm-Gg: AZFdTZdtXwfEZV9H1UgdpiwBZPUbuG/P59lHC3+nZRi/9GrAgkIP88Sjgqh59ZEJVVH
 Tw/fuoI5v5mVwStbNi6N2FKfrxtQzM6cFoVFTV59nSR1ebHZkv5JHIKswAas/J3wMzin89+fcuC
 DYH0yRdy7ecsH7RHQKJmjP2xYzjH5XlW/dq80t7JoLrGpBqQpNrCzjE6yU6synNqxmvD6KkFLj9
 Mg4fxxdjeGib26goBnBOHyBTHtovYt8sSoUlITOYb9DDO08Ffqmq/XMO4/UDThXpNPiuXICroKz
 exRJ7GTdOPgiqyaaPPkUdLSY3zkkUS+4WjGUlRSHr5MGnZ4qqnM+DF3U5ht8CTC6P8eU+gb6nr/
 D+hgQqYi8Pr+ga5xEssTG6eSz1+G5l82zr0c9hMnd48/90x7OobyPbxu0rav6s+qQkDxLyPSW9f
 pwnPUKIz6NCTA1Ew4JzsMAShikKK48t+33Ru+z+ziikXkYI+wEhXOt74wm8vYkCy3l95MQFNfwN
 9y04k/m3K/aeXftyO+eiDEbeQv1wa+5ka0zk95dRm/0hT888/wHrTVhhVnXzz/PbQlj++jRq6Pe
 O0yPI15VvCfElD+3CS1RJaTrMhc+6hqVnVzUgGcpGRTH/kVj8ZcuKezaeqr5X1uTSgrsEYeiK1W
 aAYzC0Ze8qgC2BACYewSJR1ODyDsa1OEwuv8I7ZWGeJ2Z
X-Received: by 2002:a05:6a00:1ad0:b0:8e3:9554:700a with SMTP id
 d2e1a72fcca58-8e7c9136f0amr339183b3a.58.1796926437181; 
 Thu, 10 Dec 2026 10:13:57 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fcb54a48sm4363619b3a.53.2026.12.10.10.13.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:13:56 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: trini@konsulko.com, bmeng.cn@gmail.com, sjg@chromium.org,
 tuomas.tynkkynen@iki.fi
Cc: marscheng@google.com, jserv@ccns.ncku.edu.tw, eleanor15x@gmail.com,
 u-boot@lists.u-boot-project.org, Kuan-Wei Chiu <visitorckw@gmail.com>
Subject: [PATCH 4/5] virtio: pmem: Add virtio-pmem driver
Date: Thu, 10 Dec 2026 18:13:31 +0000
Message-ID: <20261210181332.2899671-5-visitorckw@gmail.com>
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

Add a block driver for virtio-pmem devices. It reads the guest physical
memory range from device configuration space, accesses the backing
memory directly for block reads and writes, and sends a flush request on
writes to persist data on the host.

Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 MAINTAINERS                    |   5 +
 drivers/virtio/Kconfig         |   8 ++
 drivers/virtio/Makefile        |   1 +
 drivers/virtio/virtio-uclass.c |   4 +-
 drivers/virtio/virtio_pmem.c   | 187 +++++++++++++++++++++++++++++++++
 include/virtio.h               |   4 +-
 6 files changed, 207 insertions(+), 2 deletions(-)
 create mode 100644 drivers/virtio/virtio_pmem.c

diff --git a/MAINTAINERS b/MAINTAINERS
index f721291d057..f94e1cb8238 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1896,6 +1896,11 @@ M:	Kuan-Wei Chiu <visitorckw@gmail.com>
 S:	Maintained
 F:	drivers/virtio/virtio_input.c
 
+VIRTIO PMEM
+M:	Kuan-Wei Chiu <visitorckw@gmail.com>
+S:	Maintained
+F:	drivers/virtio/virtio_pmem.c
+
 VIRTIO RTC
 M:	Hung-Chun Tseng <alan.tseng.cs@gmail.com>
 S:	Maintained
diff --git a/drivers/virtio/Kconfig b/drivers/virtio/Kconfig
index c2d895c8812..021cec3f632 100644
--- a/drivers/virtio/Kconfig
+++ b/drivers/virtio/Kconfig
@@ -111,4 +111,12 @@ config VIRTIO_INPUT
 	help
 	  This is the virtual input/keyboard driver for virtio. It can be
 	  used with QEMU based targets.
+
+config VIRTIO_PMEM
+	bool "virtio pmem driver"
+	depends on VIRTIO
+	select BLK
+	help
+	  This is the virtual persistent memory driver for virtio. It can be
+	  used with QEMU based targets.
 endmenu
diff --git a/drivers/virtio/Makefile b/drivers/virtio/Makefile
index 6914ad40ca8..344fe9d4c52 100644
--- a/drivers/virtio/Makefile
+++ b/drivers/virtio/Makefile
@@ -15,3 +15,4 @@ obj-$(CONFIG_VIRTIO_9P) += virtio_9p.o
 obj-$(CONFIG_VIRTIO_RTC) += virtio_rtc.o
 obj-$(CONFIG_VIRTIO_CONSOLE) += virtio_console.o
 obj-$(CONFIG_VIRTIO_INPUT) += virtio_input.o
+obj-$(CONFIG_VIRTIO_PMEM) += virtio_pmem.o
diff --git a/drivers/virtio/virtio-uclass.c b/drivers/virtio/virtio-uclass.c
index 03036a50c78..cbd90d830a9 100644
--- a/drivers/virtio/virtio-uclass.c
+++ b/drivers/virtio/virtio-uclass.c
@@ -35,6 +35,7 @@ static const char *const virtio_drv_name[VIRTIO_ID_MAX_NUM] = {
 	[VIRTIO_ID_9P]		= VIRTIO_9P_DRV_NAME,
 	[VIRTIO_ID_CLOCK]	= VIRTIO_RTC_DRV_NAME,
 	[VIRTIO_ID_INPUT]	= VIRTIO_INPUT_DRV_NAME,
+	[VIRTIO_ID_PMEM]	= VIRTIO_PMEM_DRV_NAME,
 };
 
 int virtio_get_config(struct udevice *vdev, unsigned int offset,
@@ -267,7 +268,8 @@ static int virtio_uclass_post_probe(struct udevice *udev)
 	}
 	device_set_name_alloced(vdev);
 
-	if (uc_priv->device == VIRTIO_ID_BLOCK && !IS_ENABLED(CONFIG_SANDBOX)) {
+	if ((uc_priv->device == VIRTIO_ID_BLOCK ||
+	     uc_priv->device == VIRTIO_ID_PMEM) && !IS_ENABLED(CONFIG_SANDBOX)) {
 		ret = bootdev_setup_for_sibling_blk(vdev, "virtio_bootdev");
 		if (ret)
 			return log_msg_ret("bootdev", ret);
diff --git a/drivers/virtio/virtio_pmem.c b/drivers/virtio/virtio_pmem.c
new file mode 100644
index 00000000000..89f04662e0c
--- /dev/null
+++ b/drivers/virtio/virtio_pmem.c
@@ -0,0 +1,187 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Kuan-Wei Chiu <visitorckw@gmail.com>
+ *
+ * VirtIO PMEM driver
+ */
+
+#define LOG_CATEGORY UCLASS_VIRTIO
+
+#include <blk.h>
+#include <dm.h>
+#include <log.h>
+#include <mapmem.h>
+#include <part.h>
+#include <time.h>
+#include <virtio_types.h>
+#include <virtio.h>
+#include <virtio_ring.h>
+#include <linux/types.h>
+
+#define VIRTIO_PMEM_REQ_TYPE_FLUSH	0
+#define VIRTIO_PMEM_TIMEOUT_MS		5000
+
+struct virtio_pmem_config {
+	__le64 start;
+	__le64 size;
+};
+
+struct virtio_pmem_req {
+	__le32 type;
+};
+
+struct virtio_pmem_resp {
+	__le32 ret;
+};
+
+struct virtio_pmem_priv {
+	struct virtqueue *vq;
+	phys_addr_t start;
+};
+
+static ulong virtio_pmem_read(struct udevice *dev, lbaint_t start,
+			      lbaint_t blkcnt, void *buffer)
+{
+	struct virtio_pmem_priv *priv = dev_get_priv(dev);
+	struct blk_desc *desc = dev_get_uclass_plat(dev);
+	phys_addr_t offset;
+	size_t bytes;
+	void *src;
+
+	if (!blkcnt)
+		return 0;
+
+	if (start >= desc->lba || blkcnt > desc->lba - start)
+		return -EINVAL;
+
+	offset = (phys_addr_t)start << desc->log2blksz;
+	bytes = (size_t)blkcnt << desc->log2blksz;
+
+	src = map_sysmem(priv->start + offset, bytes);
+	memcpy(buffer, src, bytes);
+	unmap_sysmem(src);
+
+	return blkcnt;
+}
+
+static ulong virtio_pmem_write(struct udevice *dev, lbaint_t start,
+			       lbaint_t blkcnt, const void *buffer)
+{
+	struct virtio_pmem_priv *priv = dev_get_priv(dev);
+	struct blk_desc *desc = dev_get_uclass_plat(dev);
+	struct virtio_pmem_req req = {
+		.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_FLUSH),
+	};
+	struct virtio_pmem_resp resp = {};
+	struct virtio_sg req_sg = { .addr = &req, .length = sizeof(req) };
+	struct virtio_sg resp_sg = { .addr = &resp, .length = sizeof(resp) };
+	struct virtio_sg *sgs[2] = { &req_sg, &resp_sg };
+	phys_addr_t offset;
+	size_t bytes;
+	unsigned int len;
+	ulong start_time;
+	void *dst;
+	int ret;
+
+	if (!blkcnt)
+		return 0;
+
+	if (start >= desc->lba || blkcnt > desc->lba - start)
+		return -EINVAL;
+
+	offset = (phys_addr_t)start << desc->log2blksz;
+	bytes = (size_t)blkcnt << desc->log2blksz;
+
+	dst = map_sysmem(priv->start + offset, bytes);
+	memcpy(dst, buffer, bytes);
+	unmap_sysmem(dst);
+
+	ret = virtqueue_add(priv->vq, sgs, 1, 1);
+	if (ret)
+		return ret;
+
+	virtqueue_kick(priv->vq);
+
+	start_time = get_timer(0);
+	while (!virtqueue_get_buf(priv->vq, &len)) {
+		if (get_timer(start_time) > VIRTIO_PMEM_TIMEOUT_MS)
+			return -ETIMEDOUT;
+	}
+
+	if (len < sizeof(resp) || le32_to_cpu(resp.ret) != 0)
+		return -EIO;
+
+	return blkcnt;
+}
+
+static int virtio_pmem_bind(struct udevice *dev)
+{
+	struct virtio_dev_priv *uc_priv = dev_get_uclass_priv(dev->parent);
+	struct blk_desc *desc = dev_get_uclass_plat(dev);
+	int devnum;
+
+	desc->uclass_id = UCLASS_VIRTIO;
+	desc->devnum = -ENODEV;
+	devnum = blk_next_free_devnum(UCLASS_VIRTIO);
+	if (devnum < 0)
+		return devnum;
+	desc->devnum = devnum;
+	desc->part_type = PART_TYPE_UNKNOWN;
+
+	if (uc_priv->vendor == VIRTIO_VENDOR_QEMU)
+		strcpy(desc->vendor, "QEMU");
+	else
+		sprintf(desc->vendor, "%08x", uc_priv->vendor);
+	desc->bdev = dev;
+
+	virtio_driver_features_init(uc_priv, NULL, 0, NULL, 0);
+
+	return 0;
+}
+
+static int virtio_pmem_probe(struct udevice *dev)
+{
+	struct virtio_pmem_priv *priv = dev_get_priv(dev);
+	struct blk_desc *desc = dev_get_uclass_plat(dev);
+	u64 start, size;
+
+	virtio_cread(dev, struct virtio_pmem_config, start, &start);
+	virtio_cread(dev, struct virtio_pmem_config, size, &size);
+
+	if (size < 512 || (u64)(phys_addr_t)start != start ||
+	    (u64)(size_t)size != size ||
+	    (phys_addr_t)start + (size_t)size < (phys_addr_t)start) {
+		debug("%s: invalid memory range start=0x%llx size=0x%llx\n",
+		      dev->name, (unsigned long long)start,
+		      (unsigned long long)size);
+		return -EINVAL;
+	}
+
+	debug("%s: start = 0x%llx, size = 0x%llx (%llu MB)\n",
+	      dev->name, (unsigned long long)start,
+	      (unsigned long long)size, (unsigned long long)(size >> 20));
+
+	priv->start = (phys_addr_t)start;
+
+	desc->blksz = 512;
+	desc->log2blksz = 9;
+	desc->lba = size >> desc->log2blksz;
+
+	return virtio_find_vqs(dev, 1, &priv->vq);
+}
+
+static const struct blk_ops virtio_pmem_blk_ops = {
+	.read	= virtio_pmem_read,
+	.write	= virtio_pmem_write,
+};
+
+U_BOOT_DRIVER(virtio_pmem) = {
+	.name	= VIRTIO_PMEM_DRV_NAME,
+	.id	= UCLASS_BLK,
+	.ops	= &virtio_pmem_blk_ops,
+	.bind	= virtio_pmem_bind,
+	.probe	= virtio_pmem_probe,
+	.remove	= virtio_reset,
+	.priv_auto	= sizeof(struct virtio_pmem_priv),
+	.flags	= DM_FLAG_ACTIVE_DMA,
+};
diff --git a/include/virtio.h b/include/virtio.h
index f9abc66e6cb..684ee04cd51 100644
--- a/include/virtio.h
+++ b/include/virtio.h
@@ -35,7 +35,8 @@
 #define VIRTIO_ID_9P		9 /* virtio 9p */
 #define VIRTIO_ID_CLOCK		17 /* virtio clock/timer (rtc) */
 #define VIRTIO_ID_INPUT		18 /* virtio input */
-#define VIRTIO_ID_MAX_NUM	19
+#define VIRTIO_ID_PMEM		27 /* virtio pmem */
+#define VIRTIO_ID_MAX_NUM	28
 
 #define VIRTIO_NET_DRV_NAME	"virtio-net"
 #define VIRTIO_BLK_DRV_NAME	"virtio-blk"
@@ -44,6 +45,7 @@
 #define VIRTIO_9P_DRV_NAME	"virtio-9p"
 #define VIRTIO_RTC_DRV_NAME	"virtio-rtc"
 #define VIRTIO_INPUT_DRV_NAME	"virtio-input"
+#define VIRTIO_PMEM_DRV_NAME	"virtio-pmem"
 
 /* Feature bits for virtio 9P */
 #define VIRTIO_9P_MOUNT_TAG	0
-- 
2.56.1.987.g2ec0ab4260-goog

