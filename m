Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B587A606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o4AeTViY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7aAxAHg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DE3383CAB;
	Fri,  4 Dec 2026 18:15:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S5-K8WPICYTi; Fri,  4 Dec 2026 18:15:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 51BE883CA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408136;
	b=TtwyZOGNz6W9t/wL0AsoWXGCvrDwF7Nbzunh91cD5i4ZAnSqY1sZXoIKJzDoNWFMDhCM
	 DCE4ZxqhEO63TUBfeZ4ljYwbrF4YthrupBrCgF/EDFi1kwFffW/ZYHeD6UvEnb02Y57Pc
	 UIJ/CBxQafWqnbSy/D5xrPyPmhBf7nTVCc2JS0+ejwc4jLa9BGkpvI1CPPJPh+P9qKET/
	 iz/a548lM7hhS1SjqggGM3DyHIbDhMbDi0PIeFrutbwHpOBPFijPkyDdbCiXNVt/k7KgR
	 25tZS8hWSMehw8tcgXY1JTaT2F4bX1uvZCVkjeoV2OJlacrGCrLb8juCXfvaZKVCt8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408136;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=I4fSVwOvN1uIRICie32O0/NUCy4O1pExltMQqtpeMXI=;
	b=KMY/Nut/+Kv7h5FfC8ydv0Ureehr7gPePUEIyk5AOGdcxIJgQiLu95B40Ka7Rb5OspFz
	 m77sVkX+VSIa8Qw1ndTjLaeG7qTYwdU/Mku4nt7bZn4y+vdY+t8RsngTmMA1ZsZXoe/NP
	 Q5iuMXL0bPhxpqzrel7do+N0BCH0lygdKmbWaqGHk2FRm0SZTFAb5vFNfUW0mX18Mem8m
	 7bA9xSPtlbShKCkoBGcJlAok2fVZtW6VBP6gfgiLP//66lRa6yfFSZ+v2BZ6fROe84XLT
	 XztB/RP/dyDBJ9XQJC91iSlpxmXBPhT0mH3rvMaA18zT2ucfn5x3Llfy6Q8triuYWwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7aAxAHg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408136;
	bh=I4fSVwOvN1uIRICie32O0/NUCy4O1pExltMQqtpeMXI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o4AeTViY2qSNgwBbVt39f+7VD3hpUv3gbRTm0pIdKZT8ZkRKFq/vq7FaGl85TXLy9
	 lYEHl0qqPqad7Zjb9K1vcwIwSXJHEpxeJCiuAizUxtFTmguGHKG1MRgbXtE0NfYI3h
	 aZomJIpzzvwdK2qYoZqAhZwiU2okUOwJF0zi1NNYzO0qRwQXME7BoHkDwnXjo2Do+S
	 jIjns9wworPhoKv6dLFhqm3XPD4NY7GVjPo2tF3qejZI9fnEtdRAQD/Y9y+zGPNuU6
	 MKiKFfnEYUxQmAShTFDpvbLX2h+d/IL1j5xaWj+1qZ81X+15GpJyciEQfE0xYEh0EZ
	 Iy7HIlIntwtdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 51BE883CA9;
	Fri,  4 Dec 2026 18:15:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EBEB7932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:15:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DDC2C85837
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:15:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id frQPiuckhR_p for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:14:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 74C1D860BC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=s7aAxAHg
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 74C1D860BC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:14:58 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo868093f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796404497; x=1797009297;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=I4fSVwOvN1uIRICie32O0/NUCy4O1pExltMQqtpeMXI=;
 b=s7aAxAHgtPtoxGeLTSp9BpBUahSbONTPhxJDjHS+c6zWdQ84Jz8pan4AjXh+IFdU4d
 WUtTZ8+fiYtiQV2xoO8Ys30o3qQkzu8A7dAgX4SIsqSv9mh5wdzIbyNUp+nnDrgPwvQ1
 iN0PmSY6C4RtMYx8KZ1PBk8iUxripr4bXMWPbYPjazhiHphuz7vr6NgElc5byYtJ0EdF
 0dAaweYVPMvZpvZpiT7IACede6MzxDFqZj/Q2jbhGWwUjHG7nEj1FO+D6GlYqddlDP4Q
 85gv14mbOKtScMRVT92x2yZkGj63BmLEno4fSJATST5HAl5+qDGe8mZS1B7EPzfqVA39
 z/ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404497; x=1797009297;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=I4fSVwOvN1uIRICie32O0/NUCy4O1pExltMQqtpeMXI=;
 b=SfRgoQRdfH/TWsomKain3TpvXCCJ1vwVrY/dKpmkWMim2UCJPWTseekATM22aZGjtR
 HvT2FBdva48tLZBpOkdQKueaim8kpkxLr+uHpg9feDuFu1dqryMpGXk9PwMZLD1EdGPp
 BuH5xVOAzvDwotrbTnC9v0ZSZUgec9Gt3wua9qTO144dBF/thJPV9uZCWIorS4KV7ll9
 NCXBoe+W7NFg3H+04NtdivlQ879pS+iwhqtOx5pkGu4gZZt4jrxPK0wt40ObdqVYlcPs
 kTa4GGJfDRAvKcYIlQVG7hbK/PxzJrm28g19iG4nC+zgvQMC2cAAJ+iotsv4+eJ0OVs7
 C7mg==
X-Forwarded-Encrypted: i=1;
 AL+hErGX8QMI0/5YE4T8aXVcqoMAGEDw3VYElf/CY/V5SQNWn7+6TqiRKU893KzaffpfLfqt7j24w7I=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEEJruy4KHXyumMgMV7YSKNTtqGnfjuEz0lJzAq6GaNdMPk1rdQ
 zRWZ1DzD9YKgdLPYmmj7/Rti3Bdpr/kiCsxG0DIi8giSM1uubciPxu2w
X-Gm-Gg: AZFdTZcSsJqHlTG5hVHx4/bcd24RWy5cZpZIeom0EvHxfMaIw6nu/X6TuY5E50LSooK
 jsM349hbVQpgEsKCwr2zpq/ou8RAKc38nLDiQ1scJXGTuWhADrQXVwIcM8CYyFeJ7R2Q5KVf4V9
 SmOntwkAGFVgGBS0unAl5Bp6lV5qgagWTkMaCMHdJAuelPf+lAimMZ0iYgezUVg/EVUKAiq+QYM
 fuJLOezm4FlEyX4Y0NqdHQfqSXYCEVmdXwbCkvpq78caMEtCTe0tqYtkxxWsDtgOKb35AuvR/uY
 2/bUZIkvmxtW5Q/2J65bVGyxnYh86HCizaZTuZtxGKeMI7+/JgbqtUPYYzlyibFuAnUv4yNoxWN
 JpqZHXI/g2C5uKHRJsJV66jZEa1rQvBKfq5d4MXAkMD7Sxl5OcyDf57oVb16kV7do02w8IhxL9H
 7SX+jq9C4i5TsrZr8T23EIrYVFR3VHr4nZEiAufeoWXsFFdGl/EODhjt/r/BvntNT88ZnNcvkNQ
 74Zt30y4qYetPlm/q1+jtW8qImxU9x22iX/X9CZoo9BdGEC0DCaBUxsHuDyuoQR8XfzAPmh/dJC
 siltFRgYSnX9HiMGPNFRZ/TuI/F4aChPFADGzbDRFVgIaA3wuYtO/n65s1C76uzKo2vx1h7lOc1
 I1QdgrSwkzh/E9uuM3AXLurnsHuD7XSo5wg==
X-Received: by 2002:a5d:428e:0:b0:48c:585b:8825 with SMTP id
 ffacd0b85a97d-4d1ead4f9a2mr4966753f8f.18.1796404497055; 
 Fri, 04 Dec 2026 09:14:57 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace7csm5869388f8f.14.2026.12.04.09.14.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:14:56 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:14:46 +0000
Subject: [PATCH 3/3] fastboot: nand: Keep the UBI erase counters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fastboot-nand-v1-3-ca2c67e58c99@gmail.com>
References: <20261204-fastboot-nand-v1-0-ca2c67e58c99@gmail.com>
In-Reply-To: <20261204-fastboot-nand-v1-0-ca2c67e58c99@gmail.com>
To: Sean Anderson <sean.anderson@linux.dev>, 
 qianfan Zhao <qianfanguijin@163.com>, u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Steve Rae <srae@broadcom.com>, 
 Maxime Ripard <maxime.ripard@free-electrons.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796404485; l=11661;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=qZ6tf9ijwgQKUMsM/ko4tjwaH7rWrYuGUlhd612jYPk=;
 b=q51ECNIL89zhak4yOijepjuFi2sJONWwuhz4+a4kk13J8jRLqgn+KdovWQhqzi1UCeMVBhbMc
 +uQvZL4M2s1BJMxX6altQJC5X2qwFz8xa2eFaLuPhJc3syL/YILu/oh
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UBI counts how often each eraseblock has been erased, in the EC header
at its start, and wear-levels with those counters. 'fastboot erase'
followed by 'fastboot flash' of a UBI image loses them: the erase
wipes the headers, and the image brings its own, usually with counters
of 0 from ubinize. The eraseblocks past the end of the image are left
blank, and UBI gives them the mean of the others when it attaches.
ubiformat in mtd-utils avoids this by reading the counters before it
erases, and writing each one back, plus one, when it flashes an image.

Do the same in fastboot's NAND backend, behind a new option,
FASTBOOT_FLASH_NAND_UBI_EC:

- Before 'fastboot erase' erases a partition, read the EC header of
  each good eraseblock. If any is valid, keep the counters, and their
  mean for the eraseblocks without one.
- When a UBI image is then flashed to that partition, put the counter
  plus one into each EC header that starts an eraseblock of the image,
  stepping over bad blocks as nand_write_skip_bad() will, and fix up
  the header CRC.
- Then give each erased eraseblock past the end of the image an EC
  header copied from the image's, so with the same image sequence
  number and offsets, and its own counter plus one.

Images that aren't UBI are written unchanged, and nothing changes
without a 'fastboot erase' first in the same session, or with the
option off. The option needs MTD_UBI for the UBI headers and CRC.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

tested on a NextThing Co. CHIP, flashing a 1.4 GB UBI image (677
eraseblocks) into a 2032-eraseblock partition, and comparing Linux's
per-eraseblock counters (debugfs detailed_erase_block_info) before and
after. 'fastboot erase' printed "UBI: saved 2032 erase counters (mean
0, max 2)", the flash "UBI: wrote 1355 erase counters past the image",
stepping over the chip's 8 bad blocks and the 4 of its bad block
table. That run used a build that added 7 more on purpose, to put back
cycles lost to an earlier plain erase: afterwards 2024 counters were
exactly 8 higher, and the other 8 one more, the eraseblocks UBI and
UBIFS had erased again while booting. U-Boot and Linux attach the
result without complaints.

The partition there is in SLC mode, which needs my CHIP NAND series,
but this patch doesn't depend on it.
---
 drivers/fastboot/Kconfig   |  13 +++
 drivers/fastboot/fb_nand.c | 221 ++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 233 insertions(+), 1 deletion(-)

diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
index b56cd4fafb3..3642a053c3b 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -198,6 +198,19 @@ config FASTBOOT_FLASH_NAND_TRIMFFS
 	  When flashing NAND enable the DROP_FFS flag to drop trailing all-0xff
 	  pages.
 
+config FASTBOOT_FLASH_NAND_UBI_EC
+	bool "Keep the UBI erase counters when flashing NAND"
+	depends on FASTBOOT_FLASH_NAND && MTD_UBI
+	help
+	  UBI counts how often each eraseblock has been erased, in the EC
+	  header at its start, and erasing the partition loses the counts.
+	  With this option, as ubiformat does, "fastboot erase" of a NAND
+	  partition holding UBI reads the counters first, and "fastboot flash"
+	  of a UBI image then writes each eraseblock's counter, plus one for
+	  the erase, into the image's EC headers. The erased eraseblocks past
+	  the end of the image get an EC header of their own with their
+	  counter, so that UBI doesn't count them as new.
+
 config FASTBOOT_MMC_BOOT_SUPPORT
 	bool "Enable EMMC_BOOT flash/erase"
 	depends on FASTBOOT_FLASH_MMC
diff --git a/drivers/fastboot/fb_nand.c b/drivers/fastboot/fb_nand.c
index c022e87bd86..079efd93a92 100644
--- a/drivers/fastboot/fb_nand.c
+++ b/drivers/fastboot/fb_nand.c
@@ -15,6 +15,12 @@
 #include <jffs2/jffs2.h>
 #include <nand.h>
 
+#include <malloc.h>
+#include <linux/crc32.h>
+#include <linux/math64.h>
+#include <linux/string.h>
+#include "../mtd/ubi/ubi-media.h"
+
 struct fb_nand_sparse {
 	struct mtd_info		*mtd;
 	struct part_info	*part;
@@ -65,6 +71,204 @@ static int fb_nand_lookup(const char *partname,
 	return 0;
 }
 
+/*
+ * UBI keeps an erase counter in the EC header at the start of each
+ * eraseblock, and erasing the partition loses it. As ubiformat does, an
+ * erase of a partition holding UBI saves the counters first, and a UBI image
+ * flashed after it gets them back, plus one for the erase: in the image's EC
+ * headers, and in EC headers of their own for the eraseblocks past its end.
+ */
+#define FB_UBI_NO_EC	(~0ULL)
+
+static struct {
+	struct mtd_info *mtd;		/* partition the counters belong to */
+	u64 offset;
+	u32 count;			/* eraseblocks in it */
+	u64 *ec;			/* FB_UBI_NO_EC: bad, or no EC header */
+	u64 mean;			/* for the eraseblocks without one */
+	struct ubi_ec_hdr hdr;		/* the image's, for those past its end */
+	bool have_hdr;
+	bool tail_done;
+} fb_ubi;
+
+static bool fb_ubi_hdr_valid(const struct ubi_ec_hdr *hdr)
+{
+	return be32_to_cpu(hdr->magic) == UBI_EC_HDR_MAGIC &&
+	       be32_to_cpu(hdr->hdr_crc) ==
+			crc32(UBI_CRC32_INIT, hdr, UBI_EC_HDR_SIZE_CRC) &&
+	       be64_to_cpu(hdr->ec) <= UBI_MAX_ERASECOUNTER;
+}
+
+static void fb_ubi_set_ec(struct ubi_ec_hdr *hdr, u64 ec)
+{
+	hdr->ec = cpu_to_be64(ec);
+	hdr->hdr_crc = cpu_to_be32(crc32(UBI_CRC32_INIT, hdr,
+					 UBI_EC_HDR_SIZE_CRC));
+}
+
+static void fb_ubi_forget(void)
+{
+	free(fb_ubi.ec);
+	memset(&fb_ubi, 0, sizeof(fb_ubi));
+}
+
+static bool fb_ubi_active(struct mtd_info *mtd, struct part_info *part)
+{
+	return CONFIG_IS_ENABLED(FASTBOOT_FLASH_NAND_UBI_EC) && fb_ubi.ec &&
+	       fb_ubi.mtd == mtd && fb_ubi.offset == part->offset;
+}
+
+/* Before @part is erased: save its erase counters, if it holds UBI */
+static void fb_ubi_save(struct mtd_info *mtd, struct part_info *part)
+{
+	struct ubi_ec_hdr hdr;
+	u64 sum = 0, top = 0;
+	u32 i, known = 0;
+	size_t retlen;
+	int ret;
+
+	fb_ubi_forget();
+	fb_ubi.count = mtd_div_by_eb(part->size, mtd);
+	fb_ubi.ec = malloc(fb_ubi.count * sizeof(*fb_ubi.ec));
+	if (!fb_ubi.ec) {
+		printf("UBI: no memory to save the erase counters\n");
+		fb_ubi_forget();
+		return;
+	}
+
+	for (i = 0; i < fb_ubi.count; i++) {
+		loff_t ofs = part->offset + (loff_t)i * mtd->erasesize;
+
+		fb_ubi.ec[i] = FB_UBI_NO_EC;
+		if (mtd_block_isbad(mtd, ofs))
+			continue;
+		ret = mtd_read(mtd, ofs, sizeof(hdr), &retlen, (u_char *)&hdr);
+		if ((ret && ret != -EUCLEAN) || retlen != sizeof(hdr) ||
+		    !fb_ubi_hdr_valid(&hdr))
+			continue;
+		fb_ubi.ec[i] = be64_to_cpu(hdr.ec);
+		sum += fb_ubi.ec[i];
+		top = max(top, fb_ubi.ec[i]);
+		known++;
+	}
+
+	if (!known) {
+		fb_ubi_forget();
+		return;
+	}
+
+	fb_ubi.mtd = mtd;
+	fb_ubi.offset = part->offset;
+	fb_ubi.mean = div_u64(sum, known);
+	printf("UBI: saved %u erase counters (mean %llu, max %llu)\n",
+	       known, fb_ubi.mean, top);
+}
+
+/* The counter of the eraseblock at @ofs, plus one for the erase */
+static u64 fb_ubi_next_ec(struct mtd_info *mtd, loff_t ofs)
+{
+	u64 ec = fb_ubi.ec[mtd_div_by_eb(ofs - fb_ubi.offset, mtd)];
+
+	if (ec == FB_UBI_NO_EC)
+		ec = fb_ubi.mean;
+
+	return min_t(u64, ec + 1, UBI_MAX_ERASECOUNTER);
+}
+
+/*
+ * Before @len bytes of @buf are written at @ofs: give the EC headers that
+ * start an eraseblock the counter of the eraseblock they will land in,
+ * stepping over bad eraseblocks as nand_write_skip_bad() does.
+ */
+static void fb_ubi_patch(struct mtd_info *mtd, struct part_info *part,
+			 u8 *buf, loff_t ofs, size_t len)
+{
+	loff_t end = part->offset + part->size;
+	size_t done = 0;
+
+	while (done < len && ofs < end) {
+		loff_t eb = ofs - mtd_mod_by_eb(ofs, mtd);
+		size_t in_eb = mtd->erasesize - (ofs - eb);
+		struct ubi_ec_hdr *hdr = (struct ubi_ec_hdr *)(buf + done);
+
+		if (mtd_block_isbad(mtd, eb)) {
+			ofs = eb + mtd->erasesize;
+			continue;
+		}
+
+		if (ofs == eb && len - done >= UBI_EC_HDR_SIZE &&
+		    fb_ubi_hdr_valid(hdr)) {
+			if (!fb_ubi.have_hdr) {
+				fb_ubi.hdr = *hdr;
+				fb_ubi.have_hdr = true;
+			}
+			fb_ubi_set_ec(hdr, fb_ubi_next_ec(mtd, eb));
+		}
+
+		in_eb = min_t(size_t, in_eb, len - done);
+		done += in_eb;
+		ofs += in_eb;
+	}
+}
+
+/*
+ * After a UBI image of @size bytes was flashed: write an EC header like the
+ * image's, with the saved counter, into each erased eraseblock past its end.
+ */
+static void fb_ubi_write_tail(struct mtd_info *mtd, struct part_info *part,
+			      u64 size)
+{
+	loff_t ofs = part->offset, end = part->offset + part->size;
+	u32 written = 0, failed = 0;
+	size_t retlen;
+	u8 *page;
+
+	if (!fb_ubi.have_hdr || fb_ubi.tail_done)
+		return;
+	fb_ubi.tail_done = true;
+
+	/* the eraseblocks the image went to, bad ones stepped over */
+	while (size && ofs < end) {
+		if (!mtd_block_isbad(mtd, ofs))
+			size -= min_t(u64, size, mtd->erasesize);
+		ofs += mtd->erasesize;
+	}
+
+	page = malloc(mtd->writesize);
+	if (!page) {
+		printf("UBI: no memory to write the erase counters\n");
+		return;
+	}
+
+	for (; ofs < end; ofs += mtd->erasesize) {
+		struct ubi_ec_hdr *hdr = (struct ubi_ec_hdr *)page;
+		int ret;
+
+		if (mtd_block_isbad(mtd, ofs))
+			continue;
+
+		/* leave alone what isn't erased */
+		ret = mtd_read(mtd, ofs, mtd->writesize, &retlen, page);
+		if ((ret && ret != -EUCLEAN) ||
+		    memchr_inv(page, 0xff, mtd->writesize))
+			continue;
+
+		*hdr = fb_ubi.hdr;
+		fb_ubi_set_ec(hdr, fb_ubi_next_ec(mtd, ofs));
+		ret = mtd_write(mtd, ofs, mtd->writesize, &retlen, page);
+		if (ret || retlen != mtd->writesize)
+			failed++;
+		else
+			written++;
+	}
+	free(page);
+
+	printf("UBI: wrote %u erase counters past the image", written);
+	if (failed)
+		printf(", %u failed", failed);
+	printf("\n");
+}
+
 static int _fb_nand_erase(struct mtd_info *mtd, struct part_info *part)
 {
 	nand_erase_options_t opts;
@@ -75,6 +279,9 @@ static int _fb_nand_erase(struct mtd_info *mtd, struct part_info *part)
 	opts.length = part->size;
 	opts.quiet = 1;
 
+	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_NAND_UBI_EC))
+		fb_ubi_save(mtd, part);
+
 	printf("Erasing blocks 0x%llx to 0x%llx\n",
 	       part->offset, part->offset + part->size);
 
@@ -98,6 +305,9 @@ static int _fb_nand_write(struct mtd_info *mtd, struct part_info *part,
 	flags |= WITH_DROP_FFS;
 #endif
 
+	if (fb_ubi_active(mtd, part))
+		fb_ubi_patch(mtd, part, buffer, offset, length);
+
 	return nand_write_skip_bad(mtd, offset, &length, written,
 				   part->size - (offset - part->offset),
 				   buffer, flags);
@@ -225,8 +435,15 @@ void fastboot_nand_flash_write(const char *cmd, void *download_buffer,
 		sparse.priv = &sparse_priv;
 		ret = write_sparse_image(&sparse, cmd, download_buffer,
 					 response);
-		if (!ret)
+		if (!ret) {
+			sparse_header_t *s = download_buffer;
+
+			if (fb_ubi_active(mtd, part))
+				fb_ubi_write_tail(mtd, part,
+						  (u64)le32_to_cpu(s->total_blks) *
+						  le32_to_cpu(s->blk_sz));
 			fastboot_okay(NULL, response);
+		}
 	} else {
 		printf("Flashing raw image at offset 0x%llx\n",
 		       part->offset);
@@ -236,6 +453,8 @@ void fastboot_nand_flash_write(const char *cmd, void *download_buffer,
 
 		printf("........ wrote %u bytes to '%s'\n",
 		       download_bytes, part->name);
+		if (!ret && fb_ubi_active(mtd, part))
+			fb_ubi_write_tail(mtd, part, download_bytes);
 	}
 
 	if (ret) {

-- 
2.56.1

