Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E013606A31C
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0eIQ+Zn0;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PinPanOX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF8C080DF5;
	Mon,  7 Dec 2026 20:00:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y0h0fDZxRbmz; Mon,  7 Dec 2026 20:00:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 278EF80DF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673624;
	b=VmuxhiA/06H6L+fIXGwWBDRMHsuHeOKa0KdQRzKqykn5YoUhMioecvzpdoDZDRGTncYh
	 +RATD2Ehgrl+qHQUvl8JAoRsBAF2RMNyJDuh4XBrFJYyrEzC7KqRhy+jWSdzaRvQ6dpHD
	 WmrmqNwbN0ioOZWNz1fOxt123KXP/rUaVkcUMlWZZp2fthS6QvxtGea8KJ5EZFtlCVm57
	 x/gA5wr8SKpYqqzeMB4R7FY2L9oWR1T9iwo2+b5XvnooRi1IIkRedIkjQU+CFW88RhalW
	 71jrgqpcLNcKpM3RfUkcUHz7ZFStcsa82P67Xi/QBmsT8nHU2DHzKg+jHrDeCPZOWTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673624;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+Ecqmig5Xm1fyoEOGDIKZgvJQx9yOW4qRfSSKgMzwsY=;
	b=C0mnTGzJZCilvoGRU3ghXAghCtkK234scOqah75OAUuNCKJNoqvMKW3QRJmH1lLNMXBF
	 8bUxl445KXtDB5pTwHwZIbBWl1M+YvngfZJxmHm+kleygjkPfG3fFNE08pJWhuTugA++G
	 ljozKSGFiDyXuLNehsv+gOZKIekhmdz5FBQd0Gz9PmmPhLurG1nxkl8u9aA8O2wgdintp
	 YUTRfnX8rZ6Gynso0NKd1u81nMxQfe/Rom3dUaj4KUsH+ZvyGYfd7pm6AGS0jnpPHHexx
	 T3RKOVG48xWHsa7GxSbidV1oZstdJ3Yh4DBCDYKBD5epHehKjD9i/t3V857usvlo0Gg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796673624;
	bh=+Ecqmig5Xm1fyoEOGDIKZgvJQx9yOW4qRfSSKgMzwsY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0eIQ+Zn0KzWs2HGTBORmy4HhIap4yEKSiZ272xPHacpT/PS7UXUzh+JLdIOIR/kMU
	 glSU7EXSzVq+6eSpAaFN+TObA07rEzvDFOfF/ZxnqvI/0W96WWkWpw39hrB/C1vAul
	 +c+2opODTFjaHrW+by4J8JDFUrn/CIiQI1HAI5KBNR6xajffc9KO1srZn9EOqKYHIb
	 wqIOc/E/sisjrkKzMGL3hoa3cYwKb6TMZN++DBcrgNv4xZiTk7YRn2OpUDr+w9OJ48
	 uFTPqZbnFsvR3+i2g0ywX4tysb03MvOfSLmLcsZsccsEL1G7od8zFkRaGeQr/iUfkO
	 oB4sdPA315y0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 278EF80DF9;
	Mon,  7 Dec 2026 20:00:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AAB8372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0AD8A405B7
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1domXttOA0km for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 20:00:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 299C8405BD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=PinPanOX
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 299C8405BD
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:20 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-4d3dc583029so2230364fac.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796673620; x=1797278420;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Ecqmig5Xm1fyoEOGDIKZgvJQx9yOW4qRfSSKgMzwsY=;
 b=PinPanOXuWNxZMiW/tMOerQx4BdaWZfF0SJyuAjI9dbxxU7ABh+xs+2CaV34xakvPL
 YYtPwFvKSBBUUwmZArrdMY4w0YUQhIJHQuY6DAB5rLcQN+lYgU4ZIQe8z1JxcdzA21Ih
 HPnMtHzYyCuH6HQAnP2k8SduBwbxGj62LNDZFmgkT1U7x9kEOSSxWEikd+REJqSTfCDS
 GV6Og3F7GRD5pljUPhvbgnthVEy6Ar+/e50FuAnBHez9Fop0xecWKHyLi55uoYUKatwM
 6+Z7o6B2yYWGvWV7QPuOwNDNYdV4mdlpc+IUcjU2XI9xH6Ey7yj38UPBkF+FZQ3YDmhL
 4G8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673620; x=1797278420;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+Ecqmig5Xm1fyoEOGDIKZgvJQx9yOW4qRfSSKgMzwsY=;
 b=dH2MaXZLIc6/36XDUXWUApGgshlR+6vuOs6n1RDlYjCxmjPPWaNFb5u9lweRo2PfiC
 Hnl356v9jJtEtFWm3oBBgQERqqWjkJZyErRYK/GE9KUMf0cN5YbrGSJWSs9Ca9W4/rVF
 wTtgT/UHx0fY9K+J2Q6QwYgzNoy8NocjQ4jajW4mpYAx1sx8z/IMB7f/KpaE0K+pfk5A
 dkgaeWOMZ+5oGsLVNERFQM+z475ODjWGbwePSMwXlhjDBYnHNSfTajleYAOJ1tCJuwHY
 N0dCS+9KzD7LVi5ZQlOh5n6dEHeGSk309mjhbi4p9USE7q9SLsSSQen2M3HTBPYhJHU0
 JK5g==
X-Gm-Message-State: AB4q+uGhHBOcQHeyTRoYJ/VcyI1VankJmDl+jNw2LWDMpMj0+w+caP9H
 EyZDOuX1z7Gg6BB/tVHafYV/4zTJxhLiyTi2jkWa+9Na6f+vNC3o/CG2pYn/1DKb+q4=
X-Gm-Gg: AZFdTZfqpldsc/Rc2tLT4I5A/Pu5g5LjL2VZ5sLYl3LDyHhqk2ZkE+M4zGr1pPBtTNt
 Ykf4hT014VyH41A6Ak+Cuwa7kofg/PSoTarfe9gFYSTFl6jwyJOfmsqXliKj/d9AmblB8Hctm8Q
 0hiqCNR8ysAD5pBItBXmJYDrpxpdq3ZRmP1RYIrcxmhWSoxvJ18vpsnp0FV9lWTAYHc9V7pbYKG
 dxtDbVQ/WZEELr6kPlbsgsfVMwoo1B4zLeV5fXL5YLSHe9VpzzznsOd+O7vVa4KNULYCmJsmAlN
 lzi2d9u2uDvr6XVw1ccyEyiUMtVUE5N7tGoxumYSG+62mfM8lrhEp0abRpTvrOuds4KcDrb5Ldr
 s/jWWSPeLa2z8M9szA0ikUW/rasHuju2VfkOnyJ1Y8uHebWoLUD8bMISZQfOY3DZKBuHjhtIERd
 yyViSyC7fahFFY6dHf1Q8xFy2NoOpkzKf+wvTHJNILLZbp+0Mm5goboFFOi8/2eF2zbO+iUO3PB
 Ms2mFbHMBsS5FxrJfbji9I2fz2lxtUFEuNa/1GLi/Fzsq5mh12GOftQvTa0FUHsMUnkuzKivN2g
 8iWntE/Q9tgUXMITYzRK
X-Received: by 2002:a05:6870:15ce:b0:494:888b:33e8 with SMTP id
 586e51a60fabf-4e3d5a43626mr8883032fac.20.1796673619599; 
 Mon, 07 Dec 2026 12:00:19 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3bea3f11csm8838489fac.4.2026.12.07.12.00.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:00:18 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Mon, 07 Dec 2026 13:59:12 -0600
Subject: [PATCH 6/8] fastboot: block: let boards name whole block devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fastboot-multiple-flash-backends-v1-6-611b03ff70e5@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4485; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=wWm936ZKvyq/og9Kq798OJuDOqd+y8IHOOAdSoDWJqU=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFxAzQj0j7+kp+pH5NLcmtS++ZO4IIGdkFiTR+
 p7Pe+6wlMWJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxcQMxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AbEwH/RsqlJobmwAEXT5Qw78E9JMSmHmaIwSyF5O+cTH
 f493zYIyR/MiqKubMG6/Vef3ONQWLQ9YasAyVMhhyVRd1bhjmZzM65wrRfvITUtqDaW6X+HKU95
 5LQH2R6ikCmmJuk48mLJDFcvWsBtIK4b4RahgQ/uSgsEHOhJmo0tA0DxDoBZtJJXwHF13wGwYcW
 JNyma5b0O6VRrb5stFHEqHA2yGYrdoWUyUTiK/YmEzZEmjDji89CbkNb1/VdXapNf8QwBSwqobj
 0rqWBWEdoZ5Q1NqTqxCry98Zjl6Q5mM8N0imF8GkrkdfNjhrCP7JcPgLGvNBdBO4PWn+UF9Sy9n
 btn4=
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

Add a fastboot_block_get_disk() hook that boards can implement to map a
name from the host to a whole block device. When it does, flash, erase
and getvar partition-size act on the whole device instead of a partition
on the configured one.

This allows flashing devices that have no partition table entry, such
as the logical units of a UFS device, which hold the boot loader and a
disk image of their own. The hook is checked before partition names so
that a board can keep using names its host tools already send.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 doc/android/fastboot.rst    |  7 +++++++
 drivers/fastboot/fb_block.c | 20 ++++++++++++++++++++
 include/fb_block.h          | 20 +++++++++++++++++---
 3 files changed, 44 insertions(+), 3 deletions(-)

diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
index 73df1c27429..c3fc14aa434 100644
--- a/doc/android/fastboot.rst
+++ b/doc/android/fastboot.rst
@@ -328,6 +328,13 @@ than one backend accepts, such as device specs and the partition table names,
 go to the first of them. With the block backend enabled, ``gpt`` and ``mbr``
 write the block device's table.
 
+The block backend can also give whole block devices a name, for example the
+logical units of a UFS device, which do not have a partition table entry
+describing them. The board does this by implementing
+``fastboot_block_get_disk()``. These names are checked before partition names,
+and ``flash``, ``erase`` and ``getvar partition-size`` then act on the whole
+device.
+
 Writing Partition Table
 -----------------------
 
diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 8c8697fa8e4..3555fef9ac4 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -12,6 +12,7 @@
 #include <malloc.h>
 #include <part.h>
 #include <linux/errno.h>
+#include <linux/string.h>
 
 /**
  * FASTBOOT_MAX_BLOCKS_ERASE - maximum blocks to erase per derase call
@@ -41,6 +42,11 @@ __weak lbaint_t fb_mmc_get_boot_offset(void)
 	return 0;
 }
 
+__weak int fastboot_block_get_disk(const char *name, struct blk_desc **dev_desc)
+{
+	return -ENOENT;
+}
+
 struct fb_block_sparse {
 	struct blk_desc	*dev_desc;
 };
@@ -145,6 +151,20 @@ int fastboot_block_get_part_info(const char *part_name,
 		fastboot_fail("partition not given", response);
 		return -ENOENT;
 	}
+
+	ret = fastboot_block_get_disk(part_name, dev_desc);
+	if (!ret) {
+		memset(part_info, 0, sizeof(*part_info));
+		part_info->size = (*dev_desc)->lba;
+		part_info->blksz = (*dev_desc)->blksz;
+		strlcpy((char *)part_info->name, part_name, sizeof(part_info->name));
+		return 0;
+	}
+	if (ret != -ENOENT) {
+		fastboot_fail("no such device", response);
+		return ret;
+	}
+
 	if (!interface || !strcmp(interface, "")) {
 		fastboot_fail("block interface isn't provided", response);
 		return -EINVAL;
diff --git a/include/fb_block.h b/include/fb_block.h
index f519906ec69..5c9aedc6a02 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -9,6 +9,20 @@
 struct blk_desc;
 struct disk_partition;
 
+/**
+ * fastboot_block_get_disk() - Look up a whole block device by name
+ *
+ * Boards can implement this to let fastboot flash and erase whole block
+ * devices, for example the logical units of a UFS device, under names of
+ * their choice. These names take precedence over partition names.
+ *
+ * @name: Name given by the host
+ * @dev_desc: Pointer to returned blk_desc pointer
+ * Return: 0 if @name names a block device, -ENOENT if it does not, other
+ * -ve on error looking it up
+ */
+int fastboot_block_get_disk(const char *name, struct blk_desc **dev_desc);
+
 /**
  * fastboot_block_get_part_info() - Lookup block partition by name
  *
@@ -76,9 +90,9 @@ void fastboot_block_raw_erase_disk(struct blk_desc *dev_desc, const char *disk_n
  *
  * @part_name: Named partition to erase
  * @response: Pointer to fastboot response buffer
- * Return: -ENOENT if this backend has no partition named @part_name, in
- * which case nothing is done. Otherwise 0, and @response holds the result
- * (OKAY or FAIL).
+ * Return: -ENOENT if @part_name is neither a partition of this backend nor
+ * a whole device named by the board, in which case nothing is done.
+ * Otherwise 0, and @response holds the result (OKAY or FAIL).
  */
 int fastboot_block_erase(const char *part_name, char *response);
 

-- 
2.53.0

