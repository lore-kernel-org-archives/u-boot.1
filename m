Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE1D606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K/BcaDhT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=jngeXdtc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6EF4F60EE1;
	Wed, 16 Dec 2026 12:52:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GCabt5nrabrL; Wed, 16 Dec 2026 12:52:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E473860EC4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797425534;
	b=kMHIL1+lt/wyH1X2u5ypcVk5lw7z5+39AWg+GxnZvEwfrVHJNd4tIMHYRnXQMdypHZvO
	 +MnwqrXH+BVVduHsSApcd2dTS9kpIxz7VpiXVtGg81cW4ABWBj+Qf9xK9c1wIXpMivDCz
	 hOG+Zno2b7d+PdhQ/HqOASkyFUpccCLmUJoAemmokx9V45FNPGzYjaxdvZX3lD4edkeAv
	 Bjz+QC6FrigSPUfg20zISgGPvqQknAakFu6lMsB6fzHUu8fBqpfFvTaU4+7sZ2HwPaDZc
	 h4sUMAIFARGPvq+Zj2Emv6F+IXICtCKf+xW+LNXFD3sjpJezBaIeVDu0S17Mf4Te9ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hzoXaeSPx+tg6NeoB0SwO+59BXDfieZ0pvSgBV9iDqw=;
	b=jSpOKTxQsT6WI+r5p610+dNMGn0jIXW2PxbTnIcJToVGI9DTxjFdHzhrfX7GmnDQxJJU
	 bGdtzbA8/grAcR6jxaV8+nzR2L6i+jgEBY6YBAyrGMVK92/HD7U66uBiJf25OKE2+mo/t
	 PwtCzhCKen+/zRQ7sF2jpF4AUDxpSHWwhqMKiV3y6i/B3vTCZ5b3UOAwO+kSqykm6Uq6a
	 ynnoRVrwKXU3LFQKMaXcfDZ29CeTsURUt5ZCX2cy/KWTSL/aLZeT9riePYNcHs5AjLyvs
	 fUfaT5I7IQ4CotxmMpalK0AJH6UfKarxkwNE8edNZhwCmnG8ma9Va5hBoWHDHAIsnEA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797425534;
	bh=hzoXaeSPx+tg6NeoB0SwO+59BXDfieZ0pvSgBV9iDqw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=K/BcaDhT8DTnC6J+LKiqG0MWK/WUHvL8OAcxk0xS1Il86EpzC1DGU+qF91fx8ggAk
	 GtQo0ins3SOvakh0mUSminz0Qduoz+N48CLP1SbQMTqkQqF2wfm+U2wvwUXK1iT/cF
	 6ZIAqiIDr764UKvAYDnsnEZ8QAll1S6/U3RKTVmn4IrnnGEBjGz1AFboGNOCMNj9b4
	 fpyJPDcR/f9qkVQgDheiOngvkm/+0/hfkus7wJud+7Orx52PPPVMC6f2W0OQenuzTd
	 ucPx/AzHyWf1OgV7vQCZvnttvM1wiDVdy+bXWnymdxXvtEIo0pM/GEbIAmlJBcVACp
	 VAWdTC/1FP/aA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E473860EC4;
	Wed, 16 Dec 2026 12:52:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 47C49111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 454A340F6B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tt9aGeeAxDge for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:52:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F17F840F06
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=jngeXdtc
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F17F840F06
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:06 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=jngeXdtc3MvxsQMiYdg3Br/RuzmTc8i/FVkepmWVFLvk194a7oKO9Nhn0TCvdhidDePcSOXBhE8hX207uCwptkHzEjTMQpW3TsRsytOP+b+qrIs+e6KlSeVzxYn2SZ6kXkUdNNPYLz/j5xNvqURtHs/vgaCwknbmQUzV9/TibBo=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=hzoXaeSPx+tg6NeoB0SwO+59BXDfieZ0pvSgBV9iDqw=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797425515408407.4966072828406;
 Wed, 16 Dec 2026 04:51:55 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Subject: [PATCH 0/2] fastboot: spi_flash: Add MTD partition lookup
Date: Wed, 16 Dec 2026 20:51:27 +0800
Message-Id: <20261216-fb-spi-flash-partition-v1-0-60f76709654c@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQrDIAwA0F+RnBtQobL5K2MHm8Y2Y1gxbgxK/
 31sPb7L20G5CStEs0Pjt6hsBaJxgwFaU1kYZYZowFsfnHcB84RaBfMz6Yo1tS5dtoLWj1e6ENk
 wzjAYqI2zfP7x7X5aX9ODqf82OI4vbguISnoAAAA=
X-Change-ID: 20261216-fb-spi-flash-partition-0259c8cc065d
To: Guillaume La Roque <glaroque@baylibre.com>, 
 Ariel D'Alessandro <ariel.dalessandro@collabora.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1520;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=Q/iIfzOCpNxVhsdAlEfVvWguP+qtRRl8Rluj4bvzkQk=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVOqMNeT0273e5YvqTNZzlX/YLT/bf9xr6+eNZ0r1s2
 srfC5Z0lLIwiHExyIopsnD5i/+z1uH5dkSg9T7MHFYmkCEMXJwCMJFidUaG86oJF8NzJf/1nsha
 1bh7xeQF1xd6zP13weam2irDKS+FZzH8YvZr+/zx1q0kl5LL/n+DIo+JPps5/3Jp7RSr41nvPzY
 85wYA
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While using USB fastboot to update SPI NOR on SpacemiT K3, I found that
the SPI flash backend required separate raw partition descriptors even
though the partition layout was already available through MTD.

This series allows partition lookup using mtdparts or DT fixed-partitions.
Existing raw descriptors retain priority. It also checks if the raw image
size rounded up to the erase block size fits within the target partition,
following fastboot_block_write_raw_image() in drivers/fastboot/fb_block.c.

I initially tried get_mtd_device_nm() to look up partitions by name, but
the SPI flash backend always writes to the default SPI flash, whereas the
lookup may return a partition on another device. Therefore, use
mtd_for_each_device() to match both the partition name and the root MTD
of the default SPI flash, keeping partition lookup consistent with the
existing write and erase paths.

Tested on SpacemiT K3 Pico-ITX with a W25Q64DW SPI NOR by flashing the SPL
binary to the fsbl partition and u-boot.itb to the uboot partition.

---
Junhui Liu (2):
      fastboot: spi_flash: Check raw image size against partition size
      fastboot: spi_flash: Support MTD partition lookup

 drivers/fastboot/fb_spi_flash.c | 63 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)
---
base-commit: 6851b31c76c8ba6ff148f59bf53ce1642ef95987
change-id: 20261216-fb-spi-flash-partition-0259c8cc065d

Best regards,
--  
Junhui Liu <junhui.liu@pigmoral.tech>

