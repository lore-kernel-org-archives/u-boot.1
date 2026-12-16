Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECB0606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZSVNGU3B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c52kcowQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 67C4E820CD;
	Wed, 16 Dec 2026 08:35:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tUzHJx-ypchV; Wed, 16 Dec 2026 08:35:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5EDF9820D6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410144;
	b=AUcGnTuNFAawIMUpIxPMatCOpTfByjnwjy1yuzYZXgCg1TPWpYCXIabEQFVVT5zRZ40p
	 bordTsq261nQxfrMYZKz3+JVc+KfDrgG8AoUL8Yy6LsQfuzkMxzPL5fayZXKAnO6dOUt2
	 kXUy4QGwX7BMzsx8gUmYEViIRmEgYxI2GdnfS6aARPCSx99ZoJ3BUhK72swsRNp8Vkzv3
	 Kt12/8FjZB9YWnJka57EasYdv4AjkAT2gqvRI109FLY1y3u7Aq3GVQV9Nlx2KGUfsOdnp
	 hsD6VL1+YQVFELU4Q7pfjs2aoiEGctNvQZmQcypwdVa3zhyGyqilmns/yEqT+CiNUAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410144;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=L00WSZI6+yxL0UmaGCpDmSXVP559JB3ienBJfIhFBUo=;
	b=diHjOHQ1WT7+5CaQezoNSVyxoKBpzaO8C19Jz5FucnbPXq+xWGT/wkAzmRwG+dA0gFj7
	 tNa5kMV8cSLc7fl4pUUX++RYxYvyIqQOtx7zpWI9RIaeaz8aXGE7OxGbDRhBpdJlx0yzp
	 ydmtMQK2cbTJ2SH4xpJq40QIZiJFPPG1k+cH1dxxQcZBLnifz5av9+iuXCl3reUOfJOz6
	 oM11wZRvs8uj/voE7T7ofJU6hFE7ZRK5og8ANt2KZhFTjuZUbrEm38RY95caPnow7/w/0
	 EvlNKVDaVn6O29Mmzy/dUslHy99LqNL7zTZOZwLoCVkbXuNWxX8YpsrXb3qAUjraA5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410144;
	bh=L00WSZI6+yxL0UmaGCpDmSXVP559JB3ienBJfIhFBUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZSVNGU3BVFoYh7kS5qnfzY4nSmfilNWmS1o5B+V1zMt2P5OU6x+fdKpeS7tLSM5z7
	 md6IlrSWOoQbWkFvPPLh6g9IuFKjeHyP4tzSIZBvyZGekbS44KMsUVRlHXlTn20PLC
	 pdYXR42AnTdwt9T9rLS1AHhK7gguqAipj969gJSjxLeft9lsCBHWXscYpqjmsnlJRb
	 WX1sV4ivFP0cAi3DQhYhmRfaksLV71rn5MoGU9KasS0mYe+DWqTInwy1eS4wQWzYs1
	 /5XEyVsbah13YnbcxkZ5vXda/6EuOEJ4AACas/IJ39BK+Wefg+YcuhPb/ytvWXntd/
	 IisA2YP5rl54g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EDF9820D6;
	Wed, 16 Dec 2026 08:35:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B534105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8C09940F09
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iWDuXpgRxErw for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 95BE340EF1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=c52kcowQ
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 95BE340EF1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:40 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so1202322f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410138; x=1798014938;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=L00WSZI6+yxL0UmaGCpDmSXVP559JB3ienBJfIhFBUo=;
 b=c52kcowQNsnqNQu3yAALG4sLlFORh4ENSSL5zHKuM7cQJ2Q2OhfOOjBl83VNwQF/f0
 K2yQ28xGbKBK8w8R8D+bV1Ni7lr2NS0un3OMN6nKT48L/OrUO68fkbU5dzn80Cadvhj+
 LPDYRVrnQzwFroArzke0waT5Hc3Y+qiAFyzrjenJqH/USwDn8y7/Rpsxzp0Gvo6b3ieh
 I8oGU3ZCByvS1nsKG5F39toja+dCbXzrdTpActVLSxKaLcFhlG2fY7R/dNigYgx+qMH6
 t4sdGn2uVvq6CzjQFQe70BN17CwGaE/GBne63TMajq++aNj6nL7WteSbFErCQ+DMPoX0
 oM9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410138; x=1798014938;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L00WSZI6+yxL0UmaGCpDmSXVP559JB3ienBJfIhFBUo=;
 b=QevBAC23dN8xOS7n3PEfT8hWekhzSLyFhmBUa22RBGImkkmdKYo8Ye9PaxErDBfosd
 qg1Ngt+5b3aW7pjdg0LLbvJca3bzDFyUuVxH4U9o7NbPQpwgxpUj54IylcWw1Sa+yD9W
 1XzPnvS1NK6ia/KfpwZDSbslL29A91mCUSyS2VPpimRrgupjsN+Va7jJvItyGeJzfbrj
 Ngys/hehifACoeoXuZ0qAWw1r7dAhtltPr7TiqWRrjEgo9GU6PAJ9G7kvwDprQNKMS83
 iGr4R1NjxZsBodR+3PEY8JfMLzn3Ofiapy4ni9fx6t2UJ9Fa91nAjmlbZpVD0Z9I0NyX
 SljA==
X-Gm-Message-State: AB4q+uEH0h5jKbSKNvstXiJncLnFF3w6KOHrjtY3X8fEZEGeO0J0FNjU
 FZ+AZyi7US67ZX28f7CXZjIs3CzYncyANnbnEsSeMnP+e+SnLluS37IBa5oA9w2u4AU=
X-Gm-Gg: AZFdTZfJZULFlsoZkLlHyukbbgmER4npMmq0TQ49qUIUcwGtgjmiJDmkvd3RBaAk78l
 7kUSkTX2MkO/B09dDF2AyPkhyxJnYA2eHKH1ObGc7JC9wR86anVs/Ax1Oe6lXMIzT/1g10hKkIq
 sk8t3fKxaTk0Y9p999uYmceGXdFB1hQue5Pwzho0SNIU4Yr6/dl3j1oUSZugG2XX+SdDoWCovJ0
 sKmzm3ArDTdVuvufs8AyoHVKQgW4Z9c1cS9MLYa5D+OxP6vKCt2lPl70ck+KaVCmHFYOVyxuyni
 /XTdDv8Wwb3o65EPyrBtk68891PPbW5cMyj812yZL867Mem9PGC/yDNGMT8LmJF9mp3kz06fHuq
 fgIxRbLHMeT5AFQt6D0qhisZo0wdVUjhpDml7+SMsO+hZIYy2V5rw2niI7cx/1UXSkHn3RlTwvP
 QpnCiX8bPN7XfEOUvccm/CpBtJBSeaUSvGIWE4s+iXjHIdgdbEr/rmluFatiuPlGiXG+d7Y5GTu
 EHA7BVDtiLiw0cpiR2Eot7jUr7XdIKcNBdgdYxt8NIacdMi9HqI3MoBZ1xy/JynROmtwDQn95vZ
 /Hhye3QZtaQJ2zgKyJHk4yK1rEDxAjTEJ8nJk9lU9Num0t0oxdsfj5DrKBBpQRVP4/6QocwJbIj
 owurMBivWfGO2uqbePhU2YOx0+5FaDABUSGGW8OiuJpESMUfjSYYyzqMF/xJDzjNgGP4hWzoQiI
 4+EuywBos1yGcKu9Mw
X-Received: by 2002:a05:6000:2dc3:b0:4e5:b38:b72e with SMTP id
 ffacd0b85a97d-4ea5cea910cmr3969964f8f.52.1797410138453; 
 Wed, 16 Dec 2026 00:35:38 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.36
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:38 -0800 (PST)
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
 Simon Glass <sjg@chromium.org>, Bradley Morgan <brads@mainlining.org>
Subject: [PATCH v4 12/13] configs: turris_1x_nor: Enable CMD_UBI,
 drop NVMe and SCSI
Date: Wed, 16 Dec 2026 10:35:07 +0200
Message-ID: <20261216083508.51959-13-pepe.schlehofer@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable CMD_UBI so that the NOR build can boot a kernel from a UBI volume
on the NAND. CMD_UBIFS, which defaults to y with it, stays off. A kernel
inside a UBIFS volume would need it.

Even with LTO, the ubi command does not fit into the 768 KiB NOR image
next to NVMe and SCSI, so drop those from the NOR build. The SD card
build keeps both boot targets.

Tested on CZ.NIC Turris 1.1: with the MAX6370 watchdog stopped first,
the NOR build read the OpenWrt kernel from its UBI volume on the NAND
and booted OpenWrt.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Cc: Marek Mojík <marek.mojik@nic.cz>
---
(no changes since v1)

The default environment does not call ubi. The boot above used:

  setenv bootargs ubi.mtd=nand_ubi,2048 rootwait console=ttyS0,115200
  wdt dev watchdog@2; wdt stop
  ubi part rootfs 2048; ubi read $kernel_addr_r kernel
  bootm $kernel_addr_r
---
 configs/turris_1x_nor_defconfig | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/configs/turris_1x_nor_defconfig b/configs/turris_1x_nor_defconfig
index 35df37fbc70..c5aaf55a75c 100644
--- a/configs/turris_1x_nor_defconfig
+++ b/configs/turris_1x_nor_defconfig
@@ -55,6 +55,8 @@ CONFIG_CMD_EXT4=y
 CONFIG_CMD_FAT=y
 CONFIG_CMD_FS_GENERIC=y
 CONFIG_CMD_FS_UUID=y
+CONFIG_CMD_UBI=y
+# CONFIG_CMD_UBIFS is not set
 CONFIG_OF_CONTROL=y
 CONFIG_OF_INITIAL_DTB_READONLY=y
 CONFIG_ENV_OVERWRITE=y
@@ -63,9 +65,6 @@ CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_USE_ETHPRIME=y
 CONFIG_ETHPRIME="eth2"
 # CONFIG_DM_DEVICE_REMOVE is not set
-CONFIG_AHCI=y
-CONFIG_SCSI_AHCI=y
-CONFIG_AHCI_PCI=y
 CONFIG_LBA48=y
 CONFIG_SYS_64BIT_LBA=y
 CONFIG_DDR_CLK_FREQ=66666666
@@ -101,14 +100,11 @@ CONFIG_SYS_MAX_FLASH_SECT=128
 CONFIG_MTD_RAW_NAND=y
 CONFIG_NAND_FSL_ELBC=y
 CONFIG_NAND_FSL_ELBC_DT=y
-CONFIG_MTD_UBI=y
 CONFIG_DM_MDIO=y
 CONFIG_MII=y
 CONFIG_TSEC_ENET=y
 CONFIG_PHY_FIXED=y
-CONFIG_NVME_PCI=y
 CONFIG_PCIE_FSL=y
-CONFIG_SCSI=y
 CONFIG_SPECIFY_CONSOLE_INDEX=y
 CONFIG_DM_SERIAL=y
 CONFIG_SYS_NS16550=y
-- 
2.54.0 (Apple Git-157)

