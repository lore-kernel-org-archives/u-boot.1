Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B852606A31C
	for <u-boot@archiver.kernel.org>; Sat, 28 Nov 2026 20:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O8hRdn33;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=pLk7nZj8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0FCF84062B;
	Sat, 28 Nov 2026 20:52:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oww3IAv87nrE; Sat, 28 Nov 2026 20:52:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD2D140518
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795899165;
	b=Z1uqVL3VHpvEXlH4MqAtr3A7SzTK4HUQgNBWMmxwVJss6WU+BfcGYG8V6Z6qsRSZ49ik
	 rRPkhh38zuIyr9q9um+6pDfFRwfaWZ1HxcEJa0l+T35FoFq0VoTN2OkPmi9Ii0U7z1VZ6
	 +gQC3WejcDLfXnoAlrq2cwGHbHFjxwdZqJwioU9zs5qLNXtmS4OFIX+edQqAB88e3u9zI
	 l0L+ule9yDMZ6jORu5qUgHuUuuvKZojEK6rkJREJuKG9V7+0TqYGAiaKTv29FiUdr6vx7
	 A3NIqBCv5Wfz6NfS3rjwlttfj1EAjZL7SnoVUJnd/CjOCXpiL9eu/EojIgUwp9hKO0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795899165;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MSwhk6927SkAp/83Ln6eu+c/W1WgboijshhpRqcedLs=;
	b=VQxaRGhUB4Iyqu3cW+HXvPNKrTkrjqDZs46fWGs9c4s8kEDwScUxKLuCUL3u6lrt1XyR
	 TOj5D8rcpEJD/0YI6RyWj1GqlPrkP4dil7lpcmYca1xtTdGqn+9VdNXqq1G9kEI/uPi4J
	 sFRD2bxur74G8esAnkEv0ji6JL7QUdNRtrtccbTGHKqb9ejsqcPsFNMZPpmmGlf/Hfswo
	 8FbkEec82jKTTXrBbtahXTh+msJG2JuO7CFPKY7ChIdCsApS4VzfF+P+oBAIY17tYN86m
	 EyCs/6nHtMk+iI21tyZqrMFZ1/7SMsn0x8Ijxu8YJSQvfGx8g1gWzbKbjB4F/qtdUcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795899165;
	bh=MSwhk6927SkAp/83Ln6eu+c/W1WgboijshhpRqcedLs=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=O8hRdn3301QM8lOCvTZRdYOOUH1QM0MD51Y2pK00qTrEzqfPcppqMkAqextP3vR+0
	 nnFDcysAU3SeZXZEnhA4R7aOcR6CKJ/I89zPdczLpLJT1YNoMNfI4GPcjtbxt4RZ00
	 6OsYBO+RWc37mGXtmz/QHPTxE4YHgFKk2liNBw/vyZ9Vnhng1ePTnzh9PFu+zATaHB
	 SblhcA+Q8jlaFeKonk0vSl8ZUFO1LnIYheBCUMWyuW8JcUxzpaIKr7yihrbwhHhHnB
	 Bg0F7aspU6BihojbiktlPsGPw3siGy0Pq3xhfKtdQO0LhwGOP2J4Y6LiYDV5Qmg26y
	 +pwFi4FXsekSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD2D140518;
	Sat, 28 Nov 2026 20:52:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BBE626D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 20:52:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 31A9740063
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 20:52:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id omOWSAy358cV for <u-boot@lists.u-boot-project.org>;
 Sat, 28 Nov 2026 20:52:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DF50B4005D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::d6"
X-Greylist: delayed 105528 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 28 Nov 2026 20:52:41 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=nura.eco
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256
 header.s=key1 header.b=pLk7nZj8
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::d6; helo=mta0.migadu.com;
 envelope-from=funderscore@nura.eco; receiver=<UNKNOWN> 
Received: from mta0.migadu.com (out-214.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::d6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DF50B4005D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 20:52:41 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=yF7fDa8hYsSlPvuf9uPNneUrXwMv3O57eRS2x0GbJ3s=; 
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795899159; v=1; x=1796503959;
 b=pLk7nZj8HLLqkdoAMZx4rwNGHKFQShSjntWAtGms52Vw5oowkvCo2CPk9OsHy7TPwdaRdMPH
 ixM+OxSIWhxFPfypPThoQsjMoD+ZVE+mN628tl4NL7CmHFMG9N5tZb5XD9wjTATv30p4P9j+sMp
 lTsfi/nDmb/CUXYHtvlahW6CYI5NWUqLy+9filp69Y9PzsPt0Sf28HCY7GaLwz2Cp2/B7PhB73W
 3z/5IR2N6Ms/lNotlYcuIRb0d4/Lqo9vTinsx2G9jhMNT+6tJLa72FZbWGi6y1IpTHo9j2j63ml
 UCjJz2yb5/TREDLRf8wSPm9nfamajedqPjWD9xQ3pJE9g==
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 1e13eef53f0e41f3;
 Sat, 28 Nov 2026 20:52:39 +0000
X-Mizu-Trace-ID: 1e13eef53f0e41f3
X-Migadu-Flow: FLOW_OUT
From: Ferass El Hafidi <funderscore@nura.eco>
Date: Sat, 28 Nov 2026 20:52:22 +0000
Subject: [PATCH v2] block: add legacy block support for XPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-legacy-block-tpl-v2-1-e8afd56d6aa7@nura.eco>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7Zi2qAFX3sOwaOsADcg0bUMkp
 He3cgCX7yX//R0iBUcR7tUOgVYXHS8F1KkCO+plIHSvwqCEukkpWpxp0HZDM7OdMPkZ7dWIli7
 K2LqHMvOBevc5ks+u8Ohi4rAdD6v82T+xVaJETUSybqhVTfPwHNNbh4kSxzOHAbqc8xd9kUAOt
 wAAAA==
X-Change-ID: 20261109-legacy-block-tpl-c5b09e42bc3f
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Alexey Charkov <alchark@flipper.net>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 =?utf-8?q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>, 
 Johan Jonker <jbx6244@gmail.com>, Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Ferass El Hafidi <funderscore@nura.eco>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4973; i=funderscore@nura.eco; 
 h=from:subject:message-id;
 bh=yF7fDa8hYsSlPvuf9uPNneUrXwMv3O57eRS2x0GbJ3s=; 
 b=owGbwMvMwCXmrHl2/av2XeKMp9WSGLK57UVLtXu+CX229nY/MOeP2aduvjXTMxqsjR3qv+4/1
 Z7sLGHSMZGFQYyLwVJMkeV86P7k/d83hkpvfxQIM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RgxcnAIw1dnZDL/ZJxg93Hjg3sEFC6apHVM68zH4JOfBy9duH/87N93io87aUkaGjTrftLQ
 lEtvZ2bPfzJyd//lHrqLd660uSdpTPeN7p2hwAQA=
X-Developer-Key: i=funderscore@nura.eco; a=openpgp;
 fpr=CF55BF63BFF7B1551BB7E2514329CDAFEA87BA17
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Legacy block support is only selectable for SPL. However it is
useful in TPL/VPL too, where the full block driver (with DM and whatnot)
may not fit.
Add a TPL_LEGACY_BLOCK kconfig option to enable legacy block support in
TPL. Note that it is hidden in menuconfig (just like the SPL variant).
Also do the same for VPL.

Reviewed-by: Tom Rini <trini@konsulko.com>
Signed-off-by: Ferass El Hafidi <funderscore@nura.eco>
---
As I've been working on some TPL support for Amlogic I noticed that I
could not choose the legacy block driver (while I could choose it for SPL).
Given we only have 44K available, DM is a tight fit there so I'd rather not
enable it where possible to save space.

Adding the ability to select the legacy block driver in TPL seemed like
a good option for the same reasons it is already available for SPL
builds. And indeed it works just fine there too.
---
Changes in v2:
 - add VPL_LEGACY_BLOCK too (thanks Massimo and Tom)
 - remove unnecessary ifdef (thanks Massimo)
 - add R-b from Tom
 - Link to v1: https://lore.kernel.org/r/20261109-legacy-block-tpl-v1-1-aeee138e9288@postmarketos.org
---
 disk/Makefile          |  4 ++--
 drivers/Makefile       |  2 +-
 drivers/block/Kconfig  | 26 +++++++++++++++++++++++---
 drivers/block/Makefile |  2 +-
 4 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/disk/Makefile b/disk/Makefile
index c16876e2073..18b839f6ecd 100644
--- a/disk/Makefile
+++ b/disk/Makefile
@@ -10,8 +10,8 @@ ifdef CONFIG_$(PHASE_)BLK
 obj-$(CONFIG_$(PHASE_)PARTITIONS)  += disk-uclass.o
 endif
 
-# Must have BLK or SPL_LEGACY_BLOCK to support partitions
-ifneq ($(CONFIG_$(PHASE_)BLK),$(CONFIG_SPL_LEGACY_BLOCK),)
+# Must have BLK or LEGACY_BLOCK to support partitions
+ifneq ($(CONFIG_$(PHASE_)BLK),$(CONFIG_$(PHASE_)LEGACY_BLOCK),)
 obj-$(CONFIG_$(PHASE_)DOS_PARTITION)   += part_dos.o
 obj-$(CONFIG_$(PHASE_)ISO_PARTITION)   += part_iso.o
 obj-$(CONFIG_$(PHASE_)EFI_PARTITION)   += part_efi.o
diff --git a/drivers/Makefile b/drivers/Makefile
index ff6853b06a2..5c003ff0427 100644
--- a/drivers/Makefile
+++ b/drivers/Makefile
@@ -22,6 +22,7 @@ obj-$(CONFIG_$(PHASE_)I3C) += i3c/
 obj-$(CONFIG_$(PHASE_)INPUT) += input/
 obj-$(CONFIG_$(PHASE_)INTERCONNECT) += interconnect/
 obj-$(CONFIG_$(PHASE_)LED) += led/
+obj-$(CONFIG_$(PHASE_)LEGACY_BLOCK) += block/
 obj-$(CONFIG_$(PHASE_)MMC) += mmc/
 obj-y += mtd/
 obj-$(CONFIG_MULTIPLEXER) += mux/
@@ -75,7 +76,6 @@ obj-$(CONFIG_SPL_USB_GADGET) += usb/gadget/udc/
 obj-$(CONFIG_SPL_WATCHDOG) += watchdog/
 obj-$(CONFIG_SPL_USB_HOST) += usb/host/
 obj-$(CONFIG_SPL_SATA) += ata/ scsi/
-obj-$(CONFIG_SPL_LEGACY_BLOCK) += block/
 obj-$(CONFIG_SPL_THERMAL) += thermal/
 obj-$(CONFIG_SPL_UFS_SUPPORT) += scsi/ ufs/
 
diff --git a/drivers/block/Kconfig b/drivers/block/Kconfig
index d44cf4bcb6b..4355ee16b5b 100644
--- a/drivers/block/Kconfig
+++ b/drivers/block/Kconfig
@@ -15,9 +15,29 @@ config SPL_LEGACY_BLOCK
 	default y if SPL_AHCI_PCI
 	help
 	  Some devices require block support whether or not DM is enabled. This
-	  is only supported in SPL. With this, the blk uclass is not used, but
-	  instead a legacy implementation of block devices is used, with all
-	  devices consisting of 'struct blk_desc' records.
+	  is only supported in SPL, TPL and VPL. With this, the blk uclass is not
+	  used, but instead a legacy implementation of block devices is used, with
+	  all devices consisting of 'struct blk_desc' records.
+
+config TPL_LEGACY_BLOCK
+	bool # "Enable Legacy Block Device in TPL"
+	depends on TPL
+	default y if TPL_MMC || SCSI || NVME || IDE
+	help
+	  Some devices require block support whether or not DM is enabled. This
+	  is only supported in SPL, TPL and VPL. With this, the blk uclass is not
+	  used, but instead a legacy implementation of block devices is used, with
+	  all devices consisting of 'struct blk_desc' records.
+
+config VPL_LEGACY_BLOCK
+	bool # "Enable Legacy Block Device in VPL"
+	depends on VPL
+	default y if VPL_MMC || SCSI || NVME || IDE
+	help
+	  Some devices require block support whether or not DM is enabled. This
+	  is only supported in SPL, TPL and VPL. With this, the blk uclass is not
+	  used, but instead a legacy implementation of block devices is used, with
+	  all devices consisting of 'struct blk_desc' records.
 
 config SPL_BLK
 	bool "Support block devices in SPL"
diff --git a/drivers/block/Makefile b/drivers/block/Makefile
index c827fa81a2d..e88914db283 100644
--- a/drivers/block/Makefile
+++ b/drivers/block/Makefile
@@ -6,7 +6,7 @@
 obj-$(CONFIG_$(PHASE_)BLK) += blk-uclass.o
 
 ifndef CONFIG_$(PHASE_)BLK
-obj-$(CONFIG_SPL_LEGACY_BLOCK) += blk_legacy.o
+obj-$(CONFIG_$(PHASE_)LEGACY_BLOCK) += blk_legacy.o
 endif
 
 ifndef CONFIG_XPL_BUILD

---
base-commit: 8e939402ab242b02e50cea8b98c51cb4c51546fc
change-id: 20261109-legacy-block-tpl-c5b09e42bc3f

Best regards,
-- 
Ferass

