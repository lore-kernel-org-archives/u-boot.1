Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8737D606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b1rauX6b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNlAsfNk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63401606BD;
	Sat,  5 Dec 2026 15:58:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FtrJbFbHt0ry; Sat,  5 Dec 2026 15:58:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 893F160658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486326;
	b=OYoaV14/x5HovTt/+ZcCwUksgBObxI4BAtPuDwPi7nf5X4+6kcBDI3HdG7aC7AfBsRSh
	 9p/3xbVub3nuXDFVp8+O/H0am97ezf7nA5ttugOuEk+mdNJ8TBLNGKJADWAySbLWMGGs8
	 FM4a5qhjWysCiFezX0YCXPRiQFPCRg7vm2/vRhGvQZKSbbUdI+hKAjz0KabCaWAH6o1nf
	 EJtNF3HQ+A5OQAVrKXKvpV1J2N28FV3UUuGe9W9dF9mszmBqXXF9PcKAPy/aIqzLmzr+/
	 6oRwUbOydhqURY1VQp0cgFb9fFUca0BPDHOByvhs95svrp3EUBGDm89dh9c+qIvMQTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/LJzJ2SwisrFdq2HSmVqd/m9kmU+THlDdqieXbN/eLM=;
	b=kag2jSkEOUTEZSulISybtIJUf2H+EqZ79CiVHRggv25T2OS5rr5/oWYY9f5OxyohQDEu
	 f5kTN3WdHT0KGWVpL+sQCUWiAufF/pe5MDSs+nFziXzfHjf1GeZsXMQPrTad0itpMZZLi
	 Sxnk94bDc8DpMayTYOFcQtb/2PtyTCdiONmBHtMZSQDZmTZBFo9SF63FMHRrdphekj8yl
	 KTx0mXBlFOqnLJZj7DXiIFMAkBulSJUVVzP4k6vD4Yq14hPIu/h3sdSfkNsvgDx62rIwa
	 NLBdHwE3h6L7OAmCXe/bacbicfDMa6Y4xT9gVP1YWsXDUpMqnSrHKYAPBi7ILnRTXWg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486326;
	bh=/LJzJ2SwisrFdq2HSmVqd/m9kmU+THlDdqieXbN/eLM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b1rauX6bwC5XTnlzvkse93nEEAaZpGblg3ZyTDh/hszqeea/wSA/uoNm/ErkffkxX
	 yOgsMVBegwchVSsGKSIVwkZ4kOxHpOBZh1S5+7m67Cq/AM4aAOXVMMHd1sOMLLcDH+
	 18WKVJHuqjLCsZyTRypPDFi219Texe+C+IcBH4QXM9VRF52HcKepEupyQDq0bFNjni
	 A8HCB9L7Tin71HQUxIYTcyDTTdM0ns58lTzIb2ZsOJ9p/IhS/6A8iD+sDUOGRqWCYi
	 86+QHCfvzmltI/0plaEVnVGgrQkkX954lPRrWKwNfK2BbHADTCapdY4MF4MJRXrBjl
	 VdasN88yJMMxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 893F160658;
	Sat,  5 Dec 2026 15:58:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DA2E936A
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D7F5040098
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qieXYK7ztt2K for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E767C40081
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bNlAsfNk
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E767C40081
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:38 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so1470300f8f.3
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465737; x=1797070537;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/LJzJ2SwisrFdq2HSmVqd/m9kmU+THlDdqieXbN/eLM=;
 b=bNlAsfNkgCrkN9opSau525X8obmwLH+7ll0JcqfD+YCWMxVyPzj5mcioC8mvnQG/c+
 Id1KtFaW+ZezzTjECF77glNkhWYa7fDsnzMd8b/vicFzPYJnGy7kC7M1ww0lyzl1OKj6
 9eJ2xtr6M/97LI1u6740OeEbncB+zUT2LeSVrNunrXTnpDjHaIRwkM/ev4a2hWp9SAbo
 MUf2iQDS6mSz2Q2qEAOrVoYHa74S9I+8IAzZ1FXEfmFNKWc9JWkKq4YV6n2IBEJUBg0A
 NxMngehIRJHkM0/ewqeDbdpkdnRFLuC8xzzjKbSkYtATOZwwy9fdcij1yKvoNm26P0i3
 S6CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465737; x=1797070537;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/LJzJ2SwisrFdq2HSmVqd/m9kmU+THlDdqieXbN/eLM=;
 b=SVflPr1yaGZKoBr+Dy+L6MigkkQMoYFPEb7JhAKaJEdY4L3OcFat8qG9GVn2AfZEl9
 bwi6G7wl/E5P0/zS/uTXFunxUT/UyuWedj2zt2eQBu/oU0kttO9uqZCHVMFniG+/Jo4z
 KUgxoCpQlbUe2k2KcCX4D34Fs3k0PVexQ7g1SBdAdBHCukcAhYR9V1PRHtZHiMxpBL5+
 Go4OHozKR5J35spPaQ9J6Uf0SR74EXA5G0rzOD8lerjmP5V82FgHmGDWAtQrWwY+lGxh
 MHZ+ew19aLg0jZFsiuySyd9eI0SF2F3dF7Mct8YrsWhiaClZ3lTDFpWqO8/aQ08bAREU
 Cn5Q==
X-Gm-Message-State: AB4q+uEKqYU0Ox6HSKRCJ3gZrLMWyNW31QEE6odkMnfsa5nGN5tG1dtw
 N1StuwoMwuO3UWgKLKSFDEbNUR54nUz3Lgzn6dn0lsfL+tEbdIsVf75x
X-Gm-Gg: AZFdTZfIqUKYRiafWUohw32cJiTDw3icfxKdIZ44klMczk+pmxY47Hc39PqmqOCrMH/
 WMzH1Qe2H3uv2mFe2Bg2b6cngpZCFs1zRd9/HK73gorDzsZ6c2uxMtwLvAhfgJp5A4YJCcE1mcw
 LkvhW0DEAg8GS1fRtJOMB8pxC3CBJF54rS5ErwxmoX5uxhPoiJ40wYfPLqUM4pI5T7spwi6Hovz
 0z8pM8HEp1Kkgh+K46suHGywktrVf+HsKXBNYMLKwsIudIVyjWnWStBNu0qBUshRrAslLTTVIaD
 w7KFESQU+wcveilqCQr/gNtHQrBYuFKBzJe62rpmPcsuAuleSt01PER+VkBcC4LmkyIIu4CxmB1
 90+WHOw3KCQ8XDYr9iyh7ApCTG6j1LYZ03E0HOFZXS8Jsy30yKUuk5Z05h621Y/bDn/fEqNC5xa
 urMFJ2t1AM1HhcDOC2Hi36xuu20yaj1NB1te0wwcuy94uJ1CC4q3Y8v4p2NBzQTwUGAFL4d7Ybr
 lZB0nwkBQP8FWJrtUyI9zOY6FZKXpYT4fEqeKlzfRex5OphpXHUZsmJE2CZ2IHlD32AVhnzggEZ
 nMHitOcyW1A+YqMgHvLN1EJiiYmgIJAtq4qdMw==
X-Received: by 2002:a05:6000:24c7:b0:4a7:7bec:e16d with SMTP id
 ffacd0b85a97d-4d1e8cc364fmr9004914f8f.20.1796465736676; 
 Sat, 05 Dec 2026 02:15:36 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:36 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:43 +0000
Subject: [PATCH 08/11] fastboot: nand: Flash SLC partitions in SLC mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-8-6d7d588365af@gmail.com>
References: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
In-Reply-To: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
To: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <contact@paulk.fr>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=3190;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=oov6D9Id7vrNqX4b4mPIYMXQNYrQBUvoRH//J36CTcE=;
 b=EwpBSuGWhLs8QZEHbJRLhJT2PRLQeYEjTwUJbgipa+BrWdmirSpMuqqxbQVFhu7ly48N4UTon
 1MQm4i4vOlKCt2zwXFusc6IlriY+DtEgZi4tyhfIHwbPbmkIBDUycM6
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:29 +0000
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

fastboot's NAND backend looks a partition up in mtdparts and then
erases and writes the whole NAND device at the partition's raw
offset. For a partition in SLC mode ("slc" in mtdparts) that is wrong
twice: the raw device programs every page, both of each pair, which
is MLC mode; and the image, its offsets and the partition size are in
the SLC address space, half the raw one.

Look up the partition's own MTD device as well, and if it has
MTD_SLC_ON_MLC_EMULATION, erase and write through it, with the
partition described at offset 0 and with the device's SLC size. 'getvar
partition-size' reports that size too. Without MTD_SLC_ON_MLC_WRITE
the device is read-only, so flashing fails instead of writing the
partition in MLC mode.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

tested on a NextThing Co. CHIP: a U-Boot loaded over FEL, with
MTD_SLC_ON_MLC_WRITE and fastboot, erased the 4088 MiB SLC partition
and flashed a 1.4 GB UBI image into it as a sparse image (img2simg
with 2 MiB blocks, the SLC eraseblock size), twice. Linux and the
U-Boot in NAND attach it and boot from it.

With 16 KiB pages, flashing a sparse image also needs "lib:
image-sparse: Cap the bounce buffer at 8 MiB", from my fastboot NAND
series.
---
 drivers/fastboot/fb_nand.c | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/fastboot/fb_nand.c b/drivers/fastboot/fb_nand.c
index 1d8db1c8b11..38fe323fc8c 100644
--- a/drivers/fastboot/fb_nand.c
+++ b/drivers/fastboot/fb_nand.c
@@ -13,6 +13,7 @@
 #include <linux/printk.h>
 #include <linux/mtd/mtd.h>
 #include <jffs2/jffs2.h>
+#include <mtd.h>
 #include <nand.h>
 
 struct fb_nand_sparse {
@@ -30,6 +31,38 @@ __weak int board_fastboot_write_partition_setup(char *name)
 	return 0;
 }
 
+/*
+ * A partition in SLC mode on an MLC NAND ("slc" in mtdparts) has to be erased
+ * and written through its own MTD device, which maps every SLC page to the
+ * first page of a pair; writing the raw NAND at the partition's offset would
+ * use every page. Switch to that device and describe the partition in its
+ * address space. Without CONFIG_MTD_SLC_ON_MLC_WRITE the device is read-only
+ * and writes fail instead of landing in MLC mode.
+ */
+static int fb_nand_lookup_slc(struct mtd_info **mtd, struct part_info **part)
+{
+	static struct part_info slc_part;
+	struct mtd_info *slc;
+
+	mtd_probe_devices();
+	slc = get_mtd_device_nm((*part)->name);
+	if (IS_ERR_OR_NULL(slc))
+		return 0;
+
+	if (!(slc->flags & MTD_SLC_ON_MLC_EMULATION)) {
+		put_mtd_device(slc);
+		return 0;
+	}
+
+	slc_part = **part;
+	slc_part.offset = 0;
+	slc_part.size = slc->size;
+	*part = &slc_part;
+	*mtd = slc;
+
+	return 0;
+}
+
 static int fb_nand_lookup(const char *partname,
 			  struct mtd_info **mtd,
 			  struct part_info **part,
@@ -62,7 +95,7 @@ static int fb_nand_lookup(const char *partname,
 
 	*mtd = get_nand_dev_by_index(dev->id->num);
 
-	return 0;
+	return fb_nand_lookup_slc(mtd, part);
 }
 
 static int _fb_nand_erase(struct mtd_info *mtd, struct part_info *part)

-- 
2.56.1

