Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC377606A333
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bCVHhTxN;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=k9V8TtbK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A1C1403E0;
	Mon,  7 Dec 2026 20:00:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tcvInkIh8JOW; Mon,  7 Dec 2026 20:00:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E343240359
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673612;
	b=RKwjVsDs4eFzjqmpHN0BwS21D3yyn+Kx6K9Ekb/Wrq6jOsh/dupgUfBbGjO+jjbz0vaF
	 5MVvMvMWJwj3eOIwhY+TQ+wo7mdIli6zKNp0H2igm202DMuwlR4Xz5lOulDmODIPNEUq0
	 xWR9aSN9N/aUjdK2yuPW4c7N0WeE204Ufu1WbFIypZkThH3B2d2sqFvtI970bQtQH0k59
	 U+uqDGEerSr/YtTlZGbvTF5JMhd/lyAqsmQw06uPbFIKgDlAc7JD4ZRf2qG9iKu5m8rqG
	 y3Cw9VzXiKM8m655JlyJsI09sUEJyW52eOtm3DbHSFsccDtj09Fpt4EKXoaU4hMB66g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673612;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0mBZrxXUO0Ha767dHKqixMwWdvCDV7CtWNo2A+3etQE=;
	b=QUyRqQsahQaA79ABWFPdiWFrLsOoJxG6xRQKHgoaGGxpIDn2bJWzkcsM39LLH/6Bfe9v
	 3YeMo0C4KPgZJD6fvKw4xY4A7RPJMpJHquY/f4Kwe8RcmzgzHEHN+9GX2EkehUIH8PTsZ
	 ejnE3oihvBI73BHw5kUp7/mnwomwsVbsaguyfCFbnTs1Jl/CVgUR9cnS0VACaohD7RXiy
	 xnw+VOrzBNkyRCktYnFqP/sVPfs99eOg1p2g5+x6myHe5K8WR1IXdD6L/iGlNfA2dqGIN
	 ycWZz+4gdMiylHTL2ZXBycD86AEuUIc19bz1ztZIJzR4XHDqrHWnSIx+QFYxBcj/vkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796673612;
	bh=0mBZrxXUO0Ha767dHKqixMwWdvCDV7CtWNo2A+3etQE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bCVHhTxNRnjXWUCn3qKs6pZ8g1TIF/LXuYMaUnHUj+PAmJD7dyj9NhP7rxVlKWUjI
	 gM2N0bFSzaS8IN2Otr+pVVbegW8YBpwKgKjjrv2WZY0JcCBuRzij1ujPzRtQ1bSdPp
	 LZb0sC/UP91WX3e+64gOMn8ylS4StLC706B4n55rI7rOhE/NxFItEPyFagWAyTGRKA
	 JO7IN0RfZLphNRfw8CTPGmeDOqyCs+qwT0Rt9NvOrFaTvrOBtuPJARlas6G9MuZ4Xf
	 +MXme63T7mZnXzLoEVMEJJpREglsV//HKIJw8GnELU0Bn83NQ2NN/ckA7GmYalovAV
	 RAoOwWkFG4IsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E343240359;
	Mon,  7 Dec 2026 20:00:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4947E2FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3B8BF80DC4
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2q5Qyi385Qyx for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 20:00:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9208280DD1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=k9V8TtbK
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9208280DD1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:07 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-716c0217635so290139eaf.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796673606; x=1797278406;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0mBZrxXUO0Ha767dHKqixMwWdvCDV7CtWNo2A+3etQE=;
 b=k9V8TtbKvUgdtrf45JJOVhEFAEt+yx8XjoqpHTX6FqoQMdvd6aKkU5/euTsXdLI6cN
 nN8hnTuDAqFoguwzYqZzgf8cyG3p/tKimIgetMw6uwHy4qhVQnfiKCszp3f/tULYENA1
 5HW2W92qOAyZK+I/4yVDDEUM1Bb7k9Pv74kQuO6YGpdR3r/L8qG+D2hfCB7Nln/IB1Bf
 p6o9E3DzxIFXfu8QBzF+MV5/Em75ijMGGUWcGqm+UU9HKQMyeQp3F+zBiDUw6QpewuBR
 Fu0tTpbinWPwDe97spGWKQvAybjzFNQv7wYRbRuXM8gx7ecSP+FNcnim/xNIhwNjRKaa
 HyQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673606; x=1797278406;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0mBZrxXUO0Ha767dHKqixMwWdvCDV7CtWNo2A+3etQE=;
 b=LHiBiNMgrijATVgPQGMBxAHszaqznBDfH/ELLr14XGbY0pKVi7sIV6ns10dKeMLJNB
 TNZBBbZDHVlZNjBbQHiD5xPpHT8YdSV4D55ilx2arAx3lGHy5hA5VKULQZC9JSQkJQ+I
 F1vTX+pTv1B/ZQskLWanDDbjqcqX2lJhlEo3HCduemCUuHFmxBSG6133gUJ+dK1avokU
 h6SFPYE3mZzqIIaea6MWruhdRvwo3ZnRZtHKYYtYlQck07aZ8viwCxD6LuuqFf/d4jB2
 hAjuNKA7wSGeIAjvJXCfPVfLMiXEE7WDu2MLNqKDopbItHFyF92W5QzgycVdh4d5FxTM
 6WEw==
X-Gm-Message-State: APuU4Z+viyLYTSiTWvEjrnrvwAenKtdjdnmCqpouEUu+EefUmQSwm4iV
 8K2Erl2zvyX8KEKjGKVGmKoqyMgXDyyOINp/+Qvo0/cJKZg4r0loua933bEIceWwfrE=
X-Gm-Gg: AZFdTZclSCYfq2qlx384T6AVpuTNTIWuexaMWzYsYStBkARckVAz/g0LddhZIqubFGu
 UL1wRqT8pOHXACFp74+QgCpFOwQR6BbyNEMYbOjECMdHjB6OdFI7iJxaevSy4I1MpX9Lz0meV6r
 PBHEbgvtwdklYIRivD8TnrB0ykQd+2/z8es7J8zBiQeM/k5XIr2sPKfVaGlBTTBfO5jKoqFyWls
 eYXkWacaULkK/j/0NQk99A9i8V5d9arV/1B/BDO+KfHk8JOgn36cGPjuNKdRxekbfM1LjW9EvNQ
 RuqqO+NoAgNChc+h5dFhaLsmCvTejHiX2fp8FPBkn4MdGft9bke9vV3UBZzTpJ42eUWmpiApa7e
 fHWUpJXiw22ug2r8dv3REs+wKrfJyJlumdk0smkW1Xp/4Nul5q6E5tgGDVpmmQbZXXy2JQfu6dk
 a6Azgys9/QRY6Gm6mhI+UhpC4/YTzDO0NNgOp4+WMbeP893g3d1t/Sc9X+pY7Rc35Pj5mJ3el8B
 GQVd7hjCKyGfGHOSVe9vAHG52VwIIOQpl2DwZEFZrQpGrimUIGZspHtMmvmwwWrPsl1iWv2dNBy
 oefRdE8a43rR2mnYDMDpZZ+TqD60mj1vYxnY9hR5pBqld6hrvhjN2/w=
X-Received: by 2002:a05:6820:1381:b0:6d3:abd1:9b87 with SMTP id
 006d021491bc7-71c1b05041amr411612eaf.45.1796673606039; 
 Mon, 07 Dec 2026 12:00:06 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3bea3f11csm8838489fac.4.2026.12.07.12.00.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:00:05 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Mon, 07 Dec 2026 13:59:07 -0600
Subject: [PATCH 1/8] fastboot: let the flash backends report an unknown
 partition
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fastboot-multiple-flash-backends-v1-1-611b03ff70e5@baylibre.com>
References: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
In-Reply-To: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: u-boot@lists.u-boot-project.org, Carlo Caione <ccaione@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=20286;
 i=dlechner@baylibre.com; h=from:subject:message-id;
 bh=eBpZoVqJdPdTuirs3x5Q1l+C3cABirgb6cXJFK//Txo=;
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFxAdNM+NLMc77Me7FSu0rVri6j7QkCLk+XGPe
 pfbj4Y7KC2JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxcQHRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A284H/Al1MDrvywpp36I9G7mg6A8AoWmqOVuwnLVbCAQ
 BqL1+qnUO2zweYUX+F1chqBATagK8kW4D4YmooSS7YuV8A/2mmsphzcUKueqa8D85p82LnQWQwE
 a+/ktqfZ71Q+ncB6KKG2M7k1oGpm94ucVvpo7M0M2BmvOriw9Wafothi0krNuGMZM0Y3Yvimyj6
 coGllJJeDXhUtSz4nRCMFSzhe7ZCMNxIMrT9/7MRsIj9ptCDbqO7EOCTk1X/Uuql8WAhAswDFcc
 c0tfzFwuWrEdkzB45SibT53wVCfEvyZMcaWa77+dXS46MomXk3yPHlpQKgGvfxuOBoAZrgQ3SWC
 c8ZI=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make the flash and erase functions of the block, MMC, NAND and SPI
flash backends return -ENOENT, without touching the device, when the
name they were given does not match any of their partitions or other
targets. When it does match, they return 0 after setting the fastboot
response to OKAY or FAIL as before, so the return value only tells the
caller whether the backend handled the name, not whether the operation
succeeded.

This allows more than one backend to be enabled, with each name sent to
the backend that contains it. Nothing uses the return value yet.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/fastboot/fb_block.c     | 31 +++++++++-----
 drivers/fastboot/fb_mmc.c       | 91 ++++++++++++++++++++++++++---------------
 drivers/fastboot/fb_nand.c      | 29 +++++++++----
 drivers/fastboot/fb_spi_flash.c | 22 ++++++----
 include/fb_block.h              | 12 ++++--
 include/fb_mmc.h                | 12 ++++--
 include/fb_nand.h               | 12 ++++--
 include/fb_spi_flash.h          | 12 ++++--
 8 files changed, 148 insertions(+), 73 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index f6fbc18f8f7..8c8697fa8e4 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -11,6 +11,7 @@
 #include <image-sparse.h>
 #include <malloc.h>
 #include <part.h>
+#include <linux/errno.h>
 
 /**
  * FASTBOOT_MAX_BLOCKS_ERASE - maximum blocks to erase per derase call
@@ -261,16 +262,18 @@ void fastboot_block_raw_erase(struct blk_desc *dev_desc, struct disk_partition *
 	fastboot_okay(NULL, response);
 }
 
-void fastboot_block_erase(const char *part_name, char *response)
+int fastboot_block_erase(const char *part_name, char *response)
 {
 	struct blk_desc *dev_desc;
 	struct disk_partition part_info;
 
 	if (fastboot_block_get_part_info(part_name, &dev_desc, &part_info, response) < 0)
-		return;
+		return -ENOENT;
 
 	fastboot_block_raw_erase(dev_desc, &part_info, part_name,
 				 fb_mmc_get_boot_offset(), response);
+
+	return 0;
 }
 
 void fastboot_block_write_raw_disk(struct blk_desc *dev_desc, const char *disk_name,
@@ -426,8 +429,8 @@ void fastboot_block_flash_mbr(struct blk_desc *dev_desc, void *buffer,
 }
 #endif
 
-void fastboot_block_flash_write(const char *part_name, void *download_buffer,
-				u32 download_bytes, char *response)
+int fastboot_block_flash_write(const char *part_name, void *download_buffer,
+			       u32 download_bytes, char *response)
 {
 	struct blk_desc *dev_desc;
 	struct disk_partition part_info;
@@ -438,10 +441,12 @@ void fastboot_block_flash_write(const char *part_name, void *download_buffer,
 					   part_name,
 					   CONFIG_VAL(FASTBOOT_GPT_NAME),
 					   &dev_desc, response);
-	if (ret > 0)
+	if (ret < 0)
+		return -ENOENT;
+	if (ret) {
 		fastboot_block_flash_gpt(dev_desc, download_buffer, response);
-	if (ret)
-		return;
+		return 0;
+	}
 #endif
 
 #if CONFIG_IS_ENABLED(DOS_PARTITION)
@@ -449,14 +454,16 @@ void fastboot_block_flash_write(const char *part_name, void *download_buffer,
 					   part_name,
 					   CONFIG_VAL(FASTBOOT_MBR_NAME),
 					   &dev_desc, response);
-	if (ret > 0)
+	if (ret < 0)
+		return -ENOENT;
+	if (ret) {
 		fastboot_block_flash_mbr(dev_desc, download_buffer, response);
-	if (ret)
-		return;
+		return 0;
+	}
 #endif
 
 	if (fastboot_block_get_part_info(part_name, &dev_desc, &part_info, response) < 0)
-		return;
+		return -ENOENT;
 
 	if (is_sparse_image(download_buffer)) {
 		fastboot_block_write_sparse_image(dev_desc, &part_info, part_name,
@@ -465,4 +472,6 @@ void fastboot_block_flash_write(const char *part_name, void *download_buffer,
 		fastboot_block_write_raw_image(dev_desc, &part_info, part_name,
 					       download_buffer, download_bytes, response);
 	}
+
+	return 0;
 }
diff --git a/drivers/fastboot/fb_mmc.c b/drivers/fastboot/fb_mmc.c
index 289f1046e19..72d13ae8fcd 100644
--- a/drivers/fastboot/fb_mmc.c
+++ b/drivers/fastboot/fb_mmc.c
@@ -16,6 +16,7 @@
 #include <part.h>
 #include <mmc.h>
 #include <div64.h>
+#include <linux/errno.h>
 #include <linux/compat.h>
 #include <android_image.h>
 
@@ -370,9 +371,12 @@ static struct blk_desc *fastboot_mmc_get_dev(char *response)
  * @download_buffer: Pointer to image data
  * @download_bytes: Size of image data
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if @cmd is neither a partition of this backend nor one
+ * of its special names (such as "gpt" or "zimage"), in which case nothing
+ * is done. Otherwise 0, and @response holds the result (OKAY or FAIL).
  */
-void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
-			      u32 download_bytes, char *response)
+int fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
+			     u32 download_bytes, char *response)
 {
 	struct blk_desc *dev_desc;
 	struct disk_partition info = {0};
@@ -380,47 +384,55 @@ void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
 #if CONFIG_IS_ENABLED(FASTBOOT_MMC_BOOT_SUPPORT)
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_MMC_BOOT1_NAME))) {
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (dev_desc)
-			fb_mmc_boot_ops(dev_desc, download_buffer, 1,
-					download_bytes, response);
-		return;
+		if (!dev_desc)
+			return -ENOENT;
+
+		fb_mmc_boot_ops(dev_desc, download_buffer, 1, download_bytes,
+				response);
+		return 0;
 	}
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_MMC_BOOT2_NAME))) {
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (dev_desc)
-			fb_mmc_boot_ops(dev_desc, download_buffer, 2,
-					download_bytes, response);
-		return;
+		if (!dev_desc)
+			return -ENOENT;
+
+		fb_mmc_boot_ops(dev_desc, download_buffer, 2, download_bytes,
+				response);
+		return 0;
 	}
 #endif
 
 #if CONFIG_IS_ENABLED(EFI_PARTITION)
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_GPT_NAME))) {
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (dev_desc)
-			fastboot_block_flash_gpt(dev_desc, download_buffer,
-						 response);
-		return;
+		if (!dev_desc)
+			return -ENOENT;
+
+		fastboot_block_flash_gpt(dev_desc, download_buffer, response);
+		return 0;
 	}
 #endif
 
 #if CONFIG_IS_ENABLED(DOS_PARTITION)
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_MBR_NAME))) {
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (dev_desc)
-			fastboot_block_flash_mbr(dev_desc, download_buffer,
-						 response);
-		return;
+		if (!dev_desc)
+			return -ENOENT;
+
+		fastboot_block_flash_mbr(dev_desc, download_buffer, response);
+		return 0;
 	}
 #endif
 
 #if CONFIG_IS_ENABLED(ANDROID_BOOT_IMAGE)
 	if (strncasecmp(cmd, "zimage", 6) == 0) {
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (dev_desc)
-			fb_mmc_update_zimage(dev_desc, download_buffer,
-					     download_bytes, response);
-		return;
+		if (!dev_desc)
+			return -ENOENT;
+
+		fb_mmc_update_zimage(dev_desc, download_buffer, download_bytes,
+				     response);
+		return 0;
 	}
 #endif
 
@@ -428,7 +440,7 @@ void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_MMC_USER_NAME))) {
 		dev_desc = fastboot_mmc_get_dev(response);
 		if (!dev_desc)
-			return;
+			return -ENOENT;
 
 		strlcpy((char *)&info.name, cmd, sizeof(info.name));
 		info.size	= dev_desc->lba;
@@ -438,7 +450,7 @@ void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
 
 	if (!info.name[0] &&
 	    fastboot_mmc_get_part_info(cmd, &dev_desc, &info, response) < 0)
-		return;
+		return -ENOENT;
 
 	if (is_sparse_image(download_buffer)) {
 		fastboot_block_write_sparse_image(dev_desc, &info, cmd,
@@ -447,6 +459,8 @@ void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
 		fastboot_block_write_raw_image(dev_desc, &info, cmd, download_buffer,
 					       download_bytes, response);
 	}
+
+	return 0;
 }
 
 /**
@@ -454,8 +468,11 @@ void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
  *
  * @cmd: Named partition to erase
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if @cmd is neither a partition of this backend nor one
+ * of its special names (such as "mmc0boot0"), in which case nothing is
+ * done. Otherwise 0, and @response holds the result (OKAY or FAIL).
  */
-void fastboot_mmc_erase(const char *cmd, char *response)
+int fastboot_mmc_erase(const char *cmd, char *response)
 {
 	struct blk_desc *dev_desc;
 	struct disk_partition info;
@@ -465,16 +482,20 @@ void fastboot_mmc_erase(const char *cmd, char *response)
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_MMC_BOOT1_NAME))) {
 		/* erase EMMC boot1 */
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (dev_desc)
-			fb_mmc_boot_ops(dev_desc, NULL, 1, 0, response);
-		return;
+		if (!dev_desc)
+			return -ENOENT;
+
+		fb_mmc_boot_ops(dev_desc, NULL, 1, 0, response);
+		return 0;
 	}
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_MMC_BOOT2_NAME))) {
 		/* erase EMMC boot2 */
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (dev_desc)
-			fb_mmc_boot_ops(dev_desc, NULL, 2, 0, response);
-		return;
+		if (!dev_desc)
+			return -ENOENT;
+
+		fb_mmc_boot_ops(dev_desc, NULL, 2, 0, response);
+		return 0;
 	}
 #endif
 
@@ -483,16 +504,18 @@ void fastboot_mmc_erase(const char *cmd, char *response)
 		/* erase EMMC userdata */
 		dev_desc = fastboot_mmc_get_dev(response);
 		if (!dev_desc)
-			return;
+			return -ENOENT;
 
 		fastboot_block_raw_erase_disk(dev_desc, "EMMC_USER", response);
-		return;
+		return 0;
 	}
 #endif
 
 	if (fastboot_mmc_get_part_info(cmd, &dev_desc, &info, response) < 0)
-		return;
+		return -ENOENT;
 
 	/* Align blocks to erase group size to avoid erasing other partitions */
 	fastboot_block_raw_erase(dev_desc, &info, cmd, mmc->erase_grp_size, response);
+
+	return 0;
 }
diff --git a/drivers/fastboot/fb_nand.c b/drivers/fastboot/fb_nand.c
index 1d8db1c8b11..9162c8d0638 100644
--- a/drivers/fastboot/fb_nand.c
+++ b/drivers/fastboot/fb_nand.c
@@ -10,6 +10,7 @@
 #include <fastboot.h>
 #include <image-sparse.h>
 
+#include <linux/errno.h>
 #include <linux/printk.h>
 #include <linux/mtd/mtd.h>
 #include <jffs2/jffs2.h>
@@ -173,9 +174,12 @@ int fastboot_nand_get_part_info(const char *part_name,
  * @download_buffer: Pointer to image data
  * @download_bytes: Size of image data
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if this backend has no partition named @cmd, in which
+ * case nothing is done. Otherwise 0, and @response holds the result
+ * (OKAY or FAIL).
  */
-void fastboot_nand_flash_write(const char *cmd, void *download_buffer,
-			       u32 download_bytes, char *response)
+int fastboot_nand_flash_write(const char *cmd, void *download_buffer,
+			      u32 download_bytes, char *response)
 {
 	struct part_info *part;
 	struct mtd_info *mtd = NULL;
@@ -185,12 +189,12 @@ void fastboot_nand_flash_write(const char *cmd, void *download_buffer,
 	if (ret) {
 		pr_err("invalid NAND device");
 		fastboot_fail("invalid NAND device", response);
-		return;
+		return -ENOENT;
 	}
 
 	ret = board_fastboot_write_partition_setup(part->name);
 	if (ret)
-		return;
+		return 0;
 
 	if (is_sparse_image(download_buffer)) {
 		struct fb_nand_sparse sparse_priv;
@@ -227,10 +231,12 @@ void fastboot_nand_flash_write(const char *cmd, void *download_buffer,
 
 	if (ret) {
 		fastboot_fail("error writing the image", response);
-		return;
+		return 0;
 	}
 
 	fastboot_okay(NULL, response);
+
+	return 0;
 }
 
 /**
@@ -238,8 +244,11 @@ void fastboot_nand_flash_write(const char *cmd, void *download_buffer,
  *
  * @cmd: Named device to erase
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if this backend has no partition named @cmd, in which
+ * case nothing is done. Otherwise 0, and @response holds the result
+ * (OKAY or FAIL).
  */
-void fastboot_nand_erase(const char *cmd, char *response)
+int fastboot_nand_erase(const char *cmd, char *response)
 {
 	struct part_info *part;
 	struct mtd_info *mtd = NULL;
@@ -249,19 +258,21 @@ void fastboot_nand_erase(const char *cmd, char *response)
 	if (ret) {
 		pr_err("invalid NAND device");
 		fastboot_fail("invalid NAND device", response);
-		return;
+		return -ENOENT;
 	}
 
 	ret = board_fastboot_erase_partition_setup(part->name);
 	if (ret)
-		return;
+		return 0;
 
 	ret = _fb_nand_erase(mtd, part);
 	if (ret) {
 		pr_err("failed erasing from device %s", mtd->name);
 		fastboot_fail("failed erasing from device", response);
-		return;
+		return 0;
 	}
 
 	fastboot_okay(NULL, response);
+
+	return 0;
 }
diff --git a/drivers/fastboot/fb_spi_flash.c b/drivers/fastboot/fb_spi_flash.c
index 1d292f81146..49002652b59 100644
--- a/drivers/fastboot/fb_spi_flash.c
+++ b/drivers/fastboot/fb_spi_flash.c
@@ -163,15 +163,18 @@ int fastboot_spi_flash_get_part_info(const char *part_name,
  * @download_buffer: Pointer to image data
  * @download_bytes: Size of image data
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if this backend has no partition named @cmd, in which
+ * case nothing is done. Otherwise 0, and @response holds the result
+ * (OKAY or FAIL).
  */
-void fastboot_spi_flash_write(const char *cmd, void *download_buffer,
-			      u32 download_bytes, char *response)
+int fastboot_spi_flash_write(const char *cmd, void *download_buffer,
+			     u32 download_bytes, char *response)
 {
 	struct disk_partition part_info;
 	int ret;
 
 	if (fastboot_spi_flash_get_part_info(cmd, &part_info, response))
-		return;
+		return -ENOENT;
 
 	if (fastboot_spi_flash_probe())
 		goto fail;
@@ -220,10 +223,11 @@ void fastboot_spi_flash_write(const char *cmd, void *download_buffer,
 		goto fail;
 
 	fastboot_okay(NULL, response);
-	return;
+	return 0;
 
 fail:
 	fastboot_fail("error writing the image", response);
+	return 0;
 }
 
 /**
@@ -231,14 +235,17 @@ fail:
  *
  * @cmd: Named device to erase
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if this backend has no partition named @cmd, in which
+ * case nothing is done. Otherwise 0, and @response holds the result
+ * (OKAY or FAIL).
  */
-void fastboot_spi_flash_erase(const char *cmd, char *response)
+int fastboot_spi_flash_erase(const char *cmd, char *response)
 {
 	struct disk_partition part_info;
 	int ret;
 
 	if (fastboot_spi_flash_get_part_info(cmd, &part_info, response))
-		return;
+		return -ENOENT;
 
 	if (fastboot_spi_flash_probe())
 		goto fail;
@@ -256,8 +263,9 @@ void fastboot_spi_flash_erase(const char *cmd, char *response)
 	}
 
 	fastboot_okay(NULL, response);
-	return;
+	return 0;
 
 fail:
 	fastboot_fail("failed erasing from SPI flash", response);
+	return 0;
 }
diff --git a/include/fb_block.h b/include/fb_block.h
index 031cd7fbdae..f519906ec69 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -76,8 +76,11 @@ void fastboot_block_raw_erase_disk(struct blk_desc *dev_desc, const char *disk_n
  *
  * @part_name: Named partition to erase
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if this backend has no partition named @part_name, in
+ * which case nothing is done. Otherwise 0, and @response holds the result
+ * (OKAY or FAIL).
  */
-void fastboot_block_erase(const char *part_name, char *response);
+int fastboot_block_erase(const char *part_name, char *response);
 
 /**
  * fastboot_block_write_raw_disk() - Write raw image to block device
@@ -150,8 +153,11 @@ void fastboot_block_flash_mbr(struct blk_desc *dev_desc, void *buffer,
  * @download_buffer: Pointer to image data
  * @download_bytes: Size of image data
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if @part_name is neither a partition of this backend nor
+ * one of its special names (such as "gpt"), in which case nothing is done.
+ * Otherwise 0, and @response holds the result (OKAY or FAIL).
  */
-void fastboot_block_flash_write(const char *part_name, void *download_buffer,
-				u32 download_bytes, char *response);
+int fastboot_block_flash_write(const char *part_name, void *download_buffer,
+			       u32 download_bytes, char *response);
 
 #endif // _FB_BLOCK_H_
diff --git a/include/fb_mmc.h b/include/fb_mmc.h
index 76ed7cd6be1..dc1cd0f31e1 100644
--- a/include/fb_mmc.h
+++ b/include/fb_mmc.h
@@ -29,14 +29,20 @@ int fastboot_mmc_get_part_info(const char *part_name,
  * @download_buffer: Pointer to image data
  * @download_bytes: Size of image data
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if @cmd is neither a partition of this backend nor one
+ * of its special names (such as "gpt" or "zimage"), in which case nothing
+ * is done. Otherwise 0, and @response holds the result (OKAY or FAIL).
  */
-void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
-			      u32 download_bytes, char *response);
+int fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
+			     u32 download_bytes, char *response);
 /**
  * fastboot_mmc_flash_erase() - Erase eMMC for fastboot
  *
  * @cmd: Named partition to erase
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if @cmd is neither a partition of this backend nor one
+ * of its special names (such as "mmc0boot0"), in which case nothing is
+ * done. Otherwise 0, and @response holds the result (OKAY or FAIL).
  */
-void fastboot_mmc_erase(const char *cmd, char *response);
+int fastboot_mmc_erase(const char *cmd, char *response);
 #endif
diff --git a/include/fb_nand.h b/include/fb_nand.h
index 6d7999f262f..3e2e684be10 100644
--- a/include/fb_nand.h
+++ b/include/fb_nand.h
@@ -26,15 +26,21 @@ int fastboot_nand_get_part_info(const char *part_name,
  * @download_buffer: Pointer to image data
  * @download_bytes: Size of image data
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if this backend has no partition named @cmd, in which
+ * case nothing is done. Otherwise 0, and @response holds the result
+ * (OKAY or FAIL).
  */
-void fastboot_nand_flash_write(const char *cmd, void *download_buffer,
-			       u32 download_bytes, char *response);
+int fastboot_nand_flash_write(const char *cmd, void *download_buffer,
+			      u32 download_bytes, char *response);
 
 /**
  * fastboot_nand_flash_erase() - Erase NAND for fastboot
  *
  * @cmd: Named device to erase
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if this backend has no partition named @cmd, in which
+ * case nothing is done. Otherwise 0, and @response holds the result
+ * (OKAY or FAIL).
  */
-void fastboot_nand_erase(const char *cmd, char *response);
+int fastboot_nand_erase(const char *cmd, char *response);
 #endif
diff --git a/include/fb_spi_flash.h b/include/fb_spi_flash.h
index 904654748a4..e285601ccab 100644
--- a/include/fb_spi_flash.h
+++ b/include/fb_spi_flash.h
@@ -28,15 +28,21 @@ int fastboot_spi_flash_get_part_info(const char *part_name,
  * @download_buffer: Pointer to image data
  * @download_bytes: Size of image data
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if this backend has no partition named @cmd, in which
+ * case nothing is done. Otherwise 0, and @response holds the result
+ * (OKAY or FAIL).
  */
-void fastboot_spi_flash_write(const char *cmd, void *download_buffer,
-			      u32 download_bytes, char *response);
+int fastboot_spi_flash_write(const char *cmd, void *download_buffer,
+			     u32 download_bytes, char *response);
 
 /**
  * fastboot_spi_flash_erase() - Erase SPI flash for fastboot
  *
  * @cmd: Named device to erase
  * @response: Pointer to fastboot response buffer
+ * Return: -ENOENT if this backend has no partition named @cmd, in which
+ * case nothing is done. Otherwise 0, and @response holds the result
+ * (OKAY or FAIL).
  */
-void fastboot_spi_flash_erase(const char *cmd, char *response);
+int fastboot_spi_flash_erase(const char *cmd, char *response);
 #endif

-- 
2.53.0

