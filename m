Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CF5606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z28EK+n8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xqYVi1lR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B229E40EF1;
	Wed, 16 Dec 2026 08:35:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ya6CSKI_ysDf; Wed, 16 Dec 2026 08:35:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DF59040F25
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410141;
	b=kXeHX2oQtxdFtIIWHwonmWISrYF8TmvjViD1kcvwOCd4VCSm9UjRBhaIr8LRbHKkNoAQ
	 P7XMxjCGFg+RZp1BkmMPq+VacN0eL+nRne+Bdbexwm1AuuJSX0pabfLbHwaby0It3fo9w
	 90MXP18c6qnwiAIUmGGRoj1Fz+i26AyZZt3PS3f1LH7h11Ch8lKZnrRk1/rswiOEwDwe0
	 k6flxcPpvEuR865owSQMIvoHAAd4melGqc6dw8fYUkXSNKv6z0VzOAkICJdRRpVGbLzyz
	 aWxUnb9WvbcKnITpjULlqLUh5l9ZX0RStK9v3Wb/UgIqwXhNAljhaKBbhh6BzJCr6OA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410141;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QHyyLTY1QLHNFLBoTG6vtW7MmSJgFxOpfmHYDGLnIX8=;
	b=SM4fU8UddQBJQ9Q/ZrSFyZnKozeWDHSbWoIenMTURo6Mu0JBB/Ihswpwt/lHOnMC9m8c
	 NRxvAdsP5n/7K6Z1HH3OWt3Mby3e7pt9YGEi6SQ5WkTyL7/glXdbJ9w2nVzcyE6H2PcnF
	 FS9I7FE/6tlTh2zaJWa5iibwb7KZJrAiCl20DdkgAi+HReOgaYb9zcUuQtBD9X/HscqyA
	 dpa6LVwKcMUqzakqglFgHkQp/me7c6IVb7g8C/BgbKN7r012Wbmould2zEvrD4OHoAB13
	 zYIpGlqNCIGqej40PQkRXSu0qrjGNljaVo1vIneuS4g6IWMxQ2KbF5yCt9CK/oeS/cg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410141;
	bh=QHyyLTY1QLHNFLBoTG6vtW7MmSJgFxOpfmHYDGLnIX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z28EK+n8cl9oVofVETdt6x4+u0ZiyCRq3GhRUojaKYyTf96mDnrgIAj8+xzudq+9I
	 Ihh0pJ5ZnbMaHHvgElC3kfNCLGqsqlqd9hqB725PsRUOh1YYmDWUYj8OPWADqW03kL
	 yXBQApbEuD74z9W95EiRwsibwoqZIK67/Hq8Vz5uHh007TS145BLR72kJRcKUHHUaT
	 L/zg2LPB4Odm91rQLmT/hukouCehzTT54FtTI5EcSY8AAKsnmfVcYfxYQx4bYgBnPU
	 bbo9WedEO93drAhChcd+AzBchKVfuZccC4TXLITlNG3F7gMCZs68LV13ERqvp4O0Cr
	 LwWLuP/AkzcTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF59040F25;
	Wed, 16 Dec 2026 08:35:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D33CB105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C4FC2406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qE87tAkp0TP8 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CC4044009B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xqYVi1lR
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC4044009B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:36 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso864720f8f.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410135; x=1798014935;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QHyyLTY1QLHNFLBoTG6vtW7MmSJgFxOpfmHYDGLnIX8=;
 b=xqYVi1lRoiWHDaEhRi9BfsG+ghP1rpZ4uY+bxb5sK1DHWjN/cGYXh8WoiD3uh8fMGX
 w8o4or9PD+oUEKlNUw0AeqUESiEzqebYuVwLUL16XsE5WmRwmcTiiaI5EghqulBqHx00
 38jfHnNagZ9AnFCaxw2Spec5G0PtVwhsKOEBNMkaTCLmC/oxLffuCPCYk+kqudd28o7k
 gsAS1iHbryyO1WxE+Ceko6RxJsc7RTD9nhka8H4HYtxolrDi5VZTG+D3KnFi4XWJclTI
 l3z6a+xhlypAxa8u4ekEN321a27LtKTyP2XxYGN55MzGxJMIyVyeqEU3jP7vePD5uZoi
 V8Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410135; x=1798014935;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QHyyLTY1QLHNFLBoTG6vtW7MmSJgFxOpfmHYDGLnIX8=;
 b=PdNeGpw9Zc2OWoG2nTTfY6akOws+XZcbN453FYKgDTBLL/HooDU8YB5Gemxl+fCy0B
 iRFfxGDNiLjE5hwdj08R4YLkL9hHHbFWBIIJ7hb3tzTipwXizpiDbTRvtp+cqAX4eCxU
 nrrjcT3cFJ9ZEOj870e1yphKn0SYVLUAJWMK2nswoHgLZPHOybvGOHFqBR6zO79H/ujS
 7mebOQy6grBlSgKFMJou1Ei5y30YUTkBxnMaDKO98LT7E81xMPMEB2sL4M1/tnzKfsmS
 6TOL0Z6JCqY8z6pMfmQ4PTHetKprmZ11WcJohvLfD0HL/BzUrUvOM5NYvkZhkZG2IlFH
 +cpA==
X-Gm-Message-State: AB4q+uFt5fvfrKvnpJx3OWoUzRrpbb3JvXy17+QuTscrxY0hlsgk4Nxe
 Zqmx+3FtaDHm5uuvVlQgX/ZzEnjMvD0TBYrGqA8uB/ZieN3AMunF2gVGhLPIW1wnnko=
X-Gm-Gg: AZFdTZefETzjNM3TJd/EPG+YhABZlL8TElw6yXA7ewp3eg99/2VrNjlSkvWCXiRiHoc
 URaSKYckcSI72LkKOV701xMqZbpHWqgooATzsWEqdr4O321ciKNdmBrgOkAoxjO+UCFq+nDclPp
 kX5qpaZM4Tw5qIlagvtO1E/8YDI9x2T+tj7fIBSy3zAHAVJGrvG24dQ9u5XNBZERLFQR81wecz/
 3bLTvP3P1AjeYoyddRRi0mTLf9QHooOc9kcquVyKfqYKzxc+ln7tgQ97/57ZpiM6MDqkh1r7Gbz
 Ibmdn0EU+rVcqtrIQtE7bwbCDxvhSHLTOj8jAWfrdH1n1qAbbhOS8rEKGLuExCE7hoyofemBGVt
 8NLx0/OYArKH+pGdPkAnf1KolzfjbAFkKWSDb4y4ygtW6/yxeLSXZdHuKU3lJRnOVm6ovvdh1En
 ZkmP1GNfK/qCo9Mfw7ok03gHu32tvfdATB4BlP6NKgpAXux7H9c8iKRMSZcaw4ZX62w1+K6f5EZ
 MV+xcTwfPyHNwjBjqlu4wmBzP5YqPkUa7zIdQy7FdXUDEcf/qsS6yQsX+yiMZcdSqIr6/WwcH3c
 OBzAL7RNs8sjoB85BZHKYJpO9vI5tkepExGDpadzKedSzzKrViP/Vtae0ioKbAbaL2+WXLkTW22
 G+myqUp5OyyQN/ccS+Ul/zmSUaQF9egIoQT3YE5JsSE74e9kw9/Me4uoG+0/5OMVK6aCvA2o=
X-Received: by 2002:a05:6000:455a:b0:4bb:c812:4ea4 with SMTP id
 ffacd0b85a97d-4ea5ccbf43dmr2322058f8f.10.1797410134635; 
 Wed, 16 Dec 2026 00:35:34 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.32
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:34 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v4 10/13] mtd: rawnand: fsl_elbc: Select NAND_ECC_BCH
Date: Wed, 16 Dec 2026 10:35:05 +0200
Message-ID: <20261216083508.51959-11-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CZ.NIC Turris 1.x device tree asks the eLBC FCM NAND driver for
software BCH. Without CONFIG_NAND_ECC_BCH, nand_scan_tail() reaches
BUG() while probing the NAND chip and the board resets:

  BUG at drivers/mtd/nand/raw/nand_base.c:5074/nand_scan_tail()!

This broke with commit b182816c1fb4 ("turris_1x: Normalize Kconfig
usage"), which moved the board Kconfig defaults to the defconfigs.
NAND_ECC_BCH has no prompt, so a defconfig cannot set it.

Make NAND_FSL_ELBC_DT select NAND_ECC_BCH and NAND_ECC_BCH select BCH,
and drop the now redundant CONFIG_BCH=y from the turris_1x and
kmcoge5ne defconfigs. This comes after enabling LTO on the Turris 1.x,
without which the BCH code would grow the turris_1x_sdcard u-boot.bin
beyond the 1 MiB its SPL loads from the card.

Tested on CZ.NIC Turris 1.1.

Fixes: b182816c1fb4 ("turris_1x: Normalize Kconfig usage")
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
Cc: Tom Rini <trini@konsulko.com>
Cc: Heiko Schocher <hs@nabladev.com>
Cc: Michael Trimarchi <michael@amarulasolutions.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Holger Brunck <holger.brunck@hitachienergy.com>
Cc: Priyanka Jain <priyanka.jain@nxp.com>
Cc: Marek Mojík <marek.mojik@nic.cz>
---
Changes in v4:
- say that the BCH code is what would no longer fit without LTO, as the
  SD card build without it fits into 1 MiB on next now

Changes in v2:
- reword why this comes after enabling LTO
- move the note on BOARD_SIZE_CHECK to "configs: turris_1x: Enable LTO"

Only the two Turris 1.x defconfigs enable NAND_FSL_ELBC_DT, so the ECC
of no other board changes.
---
 configs/kmcoge5ne_defconfig        | 1 -
 configs/turris_1x_nor_defconfig    | 1 -
 configs/turris_1x_sdcard_defconfig | 1 -
 drivers/mtd/nand/raw/Kconfig       | 2 ++
 4 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/configs/kmcoge5ne_defconfig b/configs/kmcoge5ne_defconfig
index 69ef6cf3b9b..ef03f02d1e5 100644
--- a/configs/kmcoge5ne_defconfig
+++ b/configs/kmcoge5ne_defconfig
@@ -200,5 +200,4 @@ CONFIG_QE_UEC=y
 # CONFIG_PINCTRL_FULL is not set
 CONFIG_QE=y
 CONFIG_SYS_NS16550=y
-CONFIG_BCH=y
 CONFIG_POST=y
diff --git a/configs/turris_1x_nor_defconfig b/configs/turris_1x_nor_defconfig
index d8ce4aed4a7..35df37fbc70 100644
--- a/configs/turris_1x_nor_defconfig
+++ b/configs/turris_1x_nor_defconfig
@@ -119,5 +119,4 @@ CONFIG_USB_EHCI_FSL=y
 CONFIG_USB_STORAGE=y
 CONFIG_WDT=y
 CONFIG_WDT_MAX6370=y
-CONFIG_BCH=y
 # CONFIG_BINMAN_FDT is not set
diff --git a/configs/turris_1x_sdcard_defconfig b/configs/turris_1x_sdcard_defconfig
index 982a6cb0703..5e99d895b2f 100644
--- a/configs/turris_1x_sdcard_defconfig
+++ b/configs/turris_1x_sdcard_defconfig
@@ -151,4 +151,3 @@ CONFIG_USB_EHCI_FSL=y
 CONFIG_WDT=y
 CONFIG_WDT_MAX6370=y
 CONFIG_FAT_WRITE=y
-CONFIG_BCH=y
diff --git a/drivers/mtd/nand/raw/Kconfig b/drivers/mtd/nand/raw/Kconfig
index ec4c55c4fd2..2f9d7e80caa 100644
--- a/drivers/mtd/nand/raw/Kconfig
+++ b/drivers/mtd/nand/raw/Kconfig
@@ -251,6 +251,7 @@ config NAND_FSL_ELBC
 config NAND_FSL_ELBC_DT
 	bool "Support Freescale Enhanced Local Bus Controller FCM NAND driver (DT mode)"
 	depends on NAND_FSL_ELBC
+	select NAND_ECC_BCH
 
 config NAND_FSL_IFC
 	bool "Support Freescale Integrated Flash Controller NAND driver"
@@ -270,6 +271,7 @@ config NAND_KIRKWOOD
 
 config NAND_ECC_BCH
 	bool
+	select BCH
 
 config NAND_KMETER1
 	bool "Support KMETER1 NAND controller"
-- 
2.54.0 (Apple Git-157)

