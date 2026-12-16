Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F4A606A329
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sCvPMoO1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=qYq0MbrP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 00CC8821DE;
	Wed, 16 Dec 2026 12:52:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x2pSSlrZ9mPJ; Wed, 16 Dec 2026 12:52:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 03F71821DB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797425543;
	b=atPpEWYy/J/DI6Z0IOZcgqESawWWcIi71r1xu37tvwaMSyumGd3GRQ3LsxRwfM0WDECA
	 Y3uG/lbYGTzDOj7pYip0dq+vHXqpbPpqaH0yC2eWwthysNWYO1tYhRnAAw71u0lPOwyyz
	 PSfGRXY1YPZvWDoRts8Yqo8XYwj8BPZNMcvU0mVZT+BOPC5Llwj+BJDfbJPx2DLabIMFd
	 xTFalrt9bnCzEyVcAN+/EFY2NIIvEhZNpYuKA/KFWC2Jvz02xNlvizSb6mXUTNzPp5Und
	 WyWyQKumF5rEvbx41ydGyaziXii3GUgaCnYqj1CusT9usP/ccJs+2JqpnbJFjbGfmHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425543;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YyfAaDU/5smq1N/kJX/wVUk3m5TjKtYoggVV+V1grd4=;
	b=dz04mvokp7NUtBf9pKQZM+ZXXRw7H01vrGfHb7qMNPUdjBY4+DFxkiYwmxzhcbDKxJJ1
	 FZYd8iwE9iRKmxkEkQFYvMpt+0qfBVW60CsG4rD1h7j1LwWjm8lAGYjg7WHaF0eec4qHU
	 WzuO28oVuWjHrNnu68TBeG6YgjUk1ZwwsH4jf4hhUivlFj/70LI45/EUXOO7oAt/RZ/6a
	 CDI42jd6/tXrwHc/Ez6lN35ONg8Jg9+DuYrmtcV8uu6ktVSZ7B0S+FBKsE4/IT27sLR2t
	 P8GiYqHogkDP5Bce+CC+qDwTdfR8K5oa/Lf7AOTrSCUx+wsH4mJ0oNHF753N3piHXYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797425543;
	bh=YyfAaDU/5smq1N/kJX/wVUk3m5TjKtYoggVV+V1grd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sCvPMoO1cFORdkoinSXE35LKmIwtQeYQReEYkHW1iubY+/fHithqy7tpVm3F3S8b6
	 GKaYG209ggrbvxZ3M7RK7qISMT2dyA4uAMc3ZBJZjHSbveV7M3Tfcm17E5ykVFEwLn
	 gQ0uJs2A7qqfp1O1uXaebq5qwR0unsUJJYxw+b+3f6ZMmFh8JzIPRjI/k0EWjPvPGj
	 Pk9TIJdKoo0udkLfVjr0HBU4Wi2elMuQDcVva9wIBrj/6UdXg1YXxU0YpWBQnn1Rkk
	 +f8T4oM7edLkfjVgpmc5SREH1Nc78AnOz5BizonVN50LCz1mmCH53Fbw+/V5hKxlEI
	 utxOuSg9Ilsbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03F71821DB;
	Wed, 16 Dec 2026 12:52:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0737A1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E16E660ED4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l298jxX__xYx for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:52:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4587760ECB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=qYq0MbrP
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4587760ECB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:18 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=qYq0MbrPgyoSQ8p73tuE61PrHifwFbe5L854ZBsisN3Hi5RS36Rim6bM2BPs+vyn6z08atAVSAEq8i1ZEv1tpxFDGIY7XdKSXYCs9XjzInnd8yH9QME3Rd0q69+IOmkeLbMduHRMCfhoEd0v7fptQ68LMGUqJ4Yqc0fl5Qkazf0=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=YyfAaDU/5smq1N/kJX/wVUk3m5TjKtYoggVV+V1grd4=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797425528216934.0292327049151;
 Wed, 16 Dec 2026 04:52:08 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Wed, 16 Dec 2026 20:51:29 +0800
Subject: [PATCH 2/2] fastboot: spi_flash: Support MTD partition lookup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fb-spi-flash-partition-v1-2-60f76709654c@pigmoral.tech>
References: <20261216-fb-spi-flash-partition-v1-0-60f76709654c@pigmoral.tech>
In-Reply-To: <20261216-fb-spi-flash-partition-v1-0-60f76709654c@pigmoral.tech>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 Ariel D'Alessandro <ariel.dalessandro@collabora.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2595;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=1Y/hbaQBDgHbH2i2oqENrGQLH9P8973VozaoPJuMNQQ=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVOpM5rhi2rY1MtnWefzfg7N/dBSpr/qYu7dj1fhLHJ
 40dgsfWdpSyMIhxMciKKbJw+Yv/s9bh+XZEoPU+zBxWJpAhDFycAjCR+t0M/+vNmvSYtj6L/vDa
 S8CgbtFxtSr5yQddqsy8azgfTrn3o4+R4czbRB3ZnDdJmrzyPrPEO+Wff/CTFtptGeUlUrIwuTG
 NDQA=
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SPI flash fastboot currently requires fastboot_raw_partition_<name>
environment variables to describe partition offsets and sizes.

Fall back to MTD partition lookup when no valid raw descriptor is found.
Restrict matches to the default SPI flash and accumulate parent offsets
to obtain the absolute flash offset, allowing partition names to repeat
across devices.

Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 drivers/fastboot/fb_spi_flash.c | 52 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/drivers/fastboot/fb_spi_flash.c b/drivers/fastboot/fb_spi_flash.c
index 13425c42c3b..f8c81075360 100644
--- a/drivers/fastboot/fb_spi_flash.c
+++ b/drivers/fastboot/fb_spi_flash.c
@@ -8,6 +8,7 @@
 #include <env.h>
 #include <fastboot.h>
 #include <image-sparse.h>
+#include <mtd.h>
 #include <spi.h>
 #include <spi_flash.h>
 #include <dm.h>
@@ -59,6 +60,54 @@ static int raw_part_get_info_by_name(const char *name,
 	return 0;
 }
 
+static int mtd_part_get_info_by_name(const char *name,
+				     struct disk_partition *part_info)
+{
+	struct udevice *bus_dev, *dev;
+	struct spi_flash *sf;
+	struct mtd_info *mtd;
+
+	if (!IS_ENABLED(CONFIG_SPI_FLASH_MTD))
+		return -ENODEV;
+
+	mtd_probe_devices();
+
+	if (spi_find_bus_and_cs(CONFIG_SF_DEFAULT_BUS, CONFIG_SF_DEFAULT_CS,
+				&bus_dev, &dev))
+		return -ENODEV;
+
+	sf = dev_get_uclass_priv(dev);
+	if (!sf)
+		return -ENODEV;
+
+	/*
+	 * Match partitions by name on the default SPI flash, as names may
+	 * repeat across devices.
+	 */
+	mtd_for_each_device(mtd) {
+		const struct mtd_info *parent;
+		u64 offset = 0;
+
+		if (!mtd->name || strcmp(mtd->name, name))
+			continue;
+
+		for (parent = mtd; mtd_is_partition(parent); parent = parent->parent)
+			offset += parent->offset;
+
+		if (parent != &sf->mtd)
+			continue;
+
+		part_info->start = offset;
+		part_info->size = mtd->size;
+		part_info->blksz = 1;
+		strlcpy((char *)part_info->name, name, PART_NAME_LEN);
+
+		return 0;
+	}
+
+	return -ENODEV;
+}
+
 static int fastboot_spi_flash_probe(void)
 {
 	unsigned int bus = CONFIG_SF_DEFAULT_BUS;
@@ -148,8 +197,9 @@ int fastboot_spi_flash_get_part_info(const char *part_name,
 		return -ENOENT;
 	}
 
-	/* TODO: Support partitions on the device */
 	ret = raw_part_get_info_by_name(part_name, part_info);
+	if (ret < 0)
+		ret = mtd_part_get_info_by_name(part_name, part_info);
 	if (ret < 0)
 		fastboot_fail("invalid partition or device", response);
 

-- 
2.56.1

