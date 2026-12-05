Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C06606A332
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 10:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Zp/iN9Y5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7U0TdZ3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F75060AE4;
	Sat,  5 Dec 2026 10:07:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s-asIgQQ1cBP; Sat,  5 Dec 2026 10:06:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA84360A4E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465204;
	b=YK2H492xdoWTxhyxIbYumnETNL4eYdAcFDopvb3o7cgfT74Erew9YsfiGwnHBx5d//ul
	 E921IEisnysl36mTklHoo8VGx9kaH1+u/U17o3A2+X2ZJt+6ljGkfe7isk6/55EdQhNZa
	 hVtKxBw/NN6fjdZZ73VZDZ5fkklVlPFqKBPrv2DOgWUROQKe2ZRjIXAWTox3Wwq3PPLzY
	 9LupWHiS2s5BHSRPFpc0iXo04X+1dwqfxLaRTyewUpAjVlL9+T6WUGg5R/CW/JJZDuxvB
	 bnonJ/xBxSv4Hf4TMdwBkY1ihqSEk03jVlwmF7jslUrtOu6nWFmXwzIgJErRrUKxiIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465204;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rrOhIYKwzUYtnZkkfeBq1H4E5goLiqsqj/du6pMK8ZM=;
	b=Re5lNd9HT1BbqE4Iffq6UDGXPOrTJuk2yfxjmY/QbMXdRKTLL98c8Y5E8baKyTji7UgB
	 7Hw02ZkywbkLmamW1AJyEZI+sPW3JcamdILXTSVYMAx5ZZA8+BNnid5kQ0NZ4FY4QJZ2W
	 NSoRPKQ7+6sBzaTsXFNha7bVQBakgDs4mFj5XGa0gnYM5SmOlxI+sizsvmBqKBDHe+CKh
	 nXIoYQDZRcAi54p0aZJp1f1sPrhUZzxQT4J93471TALMLma44ITBn8HQIaoATDUCNa/f/
	 vfSUrM5Bl735R3UA0yQiIlJRoys9NhY0LQdy/Ak5Zt5pSixP+FrOfHOn4bDaQ5L4TUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796465204;
	bh=rrOhIYKwzUYtnZkkfeBq1H4E5goLiqsqj/du6pMK8ZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zp/iN9Y5/CN9ygMxdtzPjVukKHtdCgJ4jCkjsJYA5YyEtmcUgd0+s1bLaTPj4c1Gg
	 rGmTpMv8y5cRYWNbI+JV4Dg7TH6PHoCEd2xqJtVGG0EcSvpYtibQ76dNlGK/6qx2Rc
	 VdVmqacqbnYTRrkXXwW4TEAslN3OB1C9oxahHdAZroRv//ByCqZadiUPuvkWp6ZWmE
	 foZCLPyrgpmTrv56BF+tg1lg5hidXt0DpWuKtwzYFawrac8VlwJu4zgMrX85MVOdsz
	 JdKiiAjfjh6kjtjK70BgBlp/p3W8rDRtktSWQ2rgTFMjAInlrUNsAuaSCI2tKAaGu7
	 9f/gP/zWCVa7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA84360A4E;
	Sat,  5 Dec 2026 10:06:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F08B325
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 34B7840099
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JE9uIjwKCneC for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:06:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EA24940081
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=v7U0TdZ3
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EA24940081
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:33 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 3172084717; Sat,  5 Dec 2026 11:06:32 +0100 (CET)
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 15BE583B4B
 for <u-boot@lists.denx.de>; Sat,  5 Dec 2026 11:06:25 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=clamor95@gmail.com
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c5258ab8cf2so69986666b.1
 for <u-boot@lists.denx.de>; Sat, 05 Dec 2026 02:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465184; x=1797069984; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rrOhIYKwzUYtnZkkfeBq1H4E5goLiqsqj/du6pMK8ZM=;
 b=v7U0TdZ345qQKctRxhMXEG2LOxwpURNWkbYjfkVqPee3/P5ZBoq5A19G2v5QtYqytc
 oq7YdgYFSTNVoI5rHAmhumFSC+lQLlZJKFEtoj6suW+ArpuVB8K2+lqw0SJprWau5E6c
 A21NS54eD2HV0Kvf43Ed/BxDQ6Mb0MkYYaHgN/LquLUnbuDc4UjDlpfKJEIT8zxFv+k6
 uDF/j0P97Kk50yGv+F8kXT1fleGZiRNPA1QRqOaG/9J60IZGnKFRXPGGJMxUyDoR/eqf
 sWOqdevXv8F2+3Ib9E9R9lMx7dpBdD+a9pQvHJu2qhDObDDHRJpSoMoVeruoDXr76xH/
 ouqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465184; x=1797069984;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rrOhIYKwzUYtnZkkfeBq1H4E5goLiqsqj/du6pMK8ZM=;
 b=aBXucqda/Ru8JU+i+F4ElNmsHzVfJ6TLyqw+I42IxyQiYg92+mDGWvFLbMbvkBLJvI
 GMM+qaIXPl0Lrgn+GvZWl2iUU7S3RzqCp//fCtKQLxDTacTszHvzEo5SjmBaav+hN7Zt
 jogt4Jnl64+HCo+4BFGxZ8kHknW4xSVow4v8zu1434uGN7WFOXtbymoLdGuqMCGst88M
 37GhTZdiQfElvN/8aii15ocUXykpZtJqUlt1sYWfWi3uYz7BnuNbtRpp3+iwAcTvYGD8
 hCjkGF3fcC8DFc23jG8KHfJAoEcjWFl5YGh/GUzXq4bhkzMByV5i0ZkwhmPjAfkxrSJM
 RDdA==
X-Gm-Message-State: APuU4Z/7AmxuUZ9nUv3lYh7HfJkZVSg6J/2Gr410ZoKO3CHhD2wXI6tX
 DIT72rnicbYHCdPV4SdZp5Ax34ceZ3kC1pAzrFelXLLO4ZvDVgLhxWKPGJrzOw==
X-Gm-Gg: AZFdTZegVmWO+IUP+z2d4wZIJdIqnGVdcqeosf7KG0E2o51yUTCfosl96I56gHlsIy3
 RFkCMbAkdNuNar3uTqINQc0yI7+05I3xVlkA7NHtXxnb20AT/36ilojM//HTAltolRhAuvVRYJa
 /bJAYSmU2q3CzJdFXvdxEV3JPsbj2eVfBNe7O0a4Cu0TmfgOWUIF1GYeG8FtfWbHb1OAai306zD
 cJtZoHe1AurubWMy7DtppI7WODC96fXdIuXVvAoq+9OIDyk+1u20xu6XXDjAncQS7Rx3VCO+vHt
 vYdHe8l+e2z00YTSoTPSLJTSAD1TLw8lxQj1L5hdsEpqtFaEuRlffJ6T6geEGLRLbLJcfN8tBAO
 BjhiPzTe9roLCnznKxOSYZegm/8KH57NXaSJHlkG86cLgAhuNB5IyOVWFAiQ7y6APVymuqmBfUi
 kGOpiShMAdgmm2gdmCAQQT5L6BAh2O3FOkeOCcbQpgiqzXGVOtoiubgG2etIx71T+4OC2kJkvoF
 S8wPgkF95dzHdzyJ3BVMuNcnZbcuZSmIVJ5B1PAlRru1HZFEWfxJH6PsuNCdJGOYQMonUa+Zw1W
 7FFwWLcuozemLv0WiD/cYeTbA7m0y1JE7MCO56bcdXLpV9QzC1mF7ZSamdbYD8vCcUi2CF+4mu1
 +k8Tu75Jlgw==
X-Received: by 2002:a17:906:ef0c:b0:c52:3394:f56f with SMTP id
 a640c23a62f3a-c52621c01f2mr333957266b.17.1796465184439; 
 Sat, 05 Dec 2026 02:06:24 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b64dd0dsm231759366b.83.2026.12.05.02.06.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:06:22 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Thierry Reding <treding@nvidia.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 =?UTF-8?q?Jonas=20Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>,
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: u-boot@lists.denx.de
Subject: [PATCH v2 8/9] board: tegra: Update ebtupdate usage
Date: Sat,  5 Dec 2026 12:05:44 +0200
Message-ID: <20261205100545.106967-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205100545.106967-1-clamor95@gmail.com>
References: <20261205100545.106967-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ion Agorria <ion@agorria.com>

Update the flashing scripts used by the bootmenu that calls ebtupdate,
now bootloader image is enough. Add ebt in picasso and n1 oem format table
as these devices may lack enough space for bootloader in eMMC boot1.

Signed-off-by: Ion Agorria <ion@agorria.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 board/acer/picasso/picasso.env                |  5 +-
 board/asus/transformer-t30/board-info.c       |  6 --
 .../asus/transformer-t30/transformer-t30.env  |  2 +-
 .../ideapad-yoga-11/ideapad-yoga-11.env       |  2 +-
 board/samsung/n1/n1.env                       |  4 +-
 board/xiaomi/mocha/mocha.env                  |  4 --
 include/env/nvidia/prod_upd.env               | 66 +++----------------
 7 files changed, 13 insertions(+), 76 deletions(-)

diff --git a/board/acer/picasso/picasso.env b/board/acer/picasso/picasso.env
index d9409b07d98..b40e0c0a198 100644
--- a/board/acer/picasso/picasso.env
+++ b/board/acer/picasso/picasso.env
@@ -2,10 +2,7 @@
 
 button_cmd_0_name=Volume Down
 button_cmd_0=bootmenu
-partitions=name=emmc,start=0,size=-,uuid=${uuid_gpt_rootfs}
-
-boot_block_size_r=0x100000
-boot_block_size=0x800
+partitions=name=ebt,start=64K,size=2M,uuid=${uuid_gpt_ebt};name=rootfs,size=-,uuid=${uuid_gpt_rootfs}
 boot_dev=1
 
 bootmenu_0=mount internal storage=usb start && ums 0 mmc 0; bootmenu
diff --git a/board/asus/transformer-t30/board-info.c b/board/asus/transformer-t30/board-info.c
index e72614164b4..4bda85a6b2d 100644
--- a/board/asus/transformer-t30/board-info.c
+++ b/board/asus/transformer-t30/board-info.c
@@ -83,12 +83,6 @@ static int get_project_id(void)
 	log_debug("[TRANSFORMER]: project id %d (%s)\n", proj_id,
 		  project_id_to_fdt[proj_id]);
 
-	/* Mark tablet with SPI flash */
-	if (proj_id == TF600T)
-		env_set_hex("spiflash", true);
-	else
-		env_set_hex("spiflash", false);
-
 	return proj_id & 0xf;
 }
 
diff --git a/board/asus/transformer-t30/transformer-t30.env b/board/asus/transformer-t30/transformer-t30.env
index 9b6f4079f84..2f7e8206c24 100644
--- a/board/asus/transformer-t30/transformer-t30.env
+++ b/board/asus/transformer-t30/transformer-t30.env
@@ -1,7 +1,7 @@
 #include <env/nvidia/prod_upd.env>
 
 button_cmd_0_name=Volume Down
-button_cmd_0=if spiflash; then run update_spi; else bootmenu; fi
+button_cmd_0=bootmenu
 button_cmd_1_name=Lid sensor
 button_cmd_1=poweroff
 partitions=name=emmc,start=0,size=-,uuid=${uuid_gpt_rootfs}
diff --git a/board/lenovo/ideapad-yoga-11/ideapad-yoga-11.env b/board/lenovo/ideapad-yoga-11/ideapad-yoga-11.env
index 7bc2b80c480..2f7c8b62f1a 100644
--- a/board/lenovo/ideapad-yoga-11/ideapad-yoga-11.env
+++ b/board/lenovo/ideapad-yoga-11/ideapad-yoga-11.env
@@ -9,7 +9,7 @@ partitions=name=emmc,start=0,size=-,uuid=${uuid_gpt_rootfs}
 bootmenu_0=mount internal storage=usb start && ums 0 mmc 0; bootmenu
 bootmenu_1=mount external storage=usb start && ums 0 mmc 1; bootmenu
 bootmenu_2=fastboot=echo Starting Fastboot protocol ...; fastboot usb 0; bootmenu
-bootmenu_3=update bootloader=run update_spi
+bootmenu_3=update bootloader=run flash_uboot
 bootmenu_4=reboot RCM=enterrcm
 bootmenu_5=reboot=reset
 bootmenu_6=power off=poweroff
diff --git a/board/samsung/n1/n1.env b/board/samsung/n1/n1.env
index e2b883dbc10..9b20ea6e40a 100644
--- a/board/samsung/n1/n1.env
+++ b/board/samsung/n1/n1.env
@@ -2,9 +2,7 @@
 
 button_cmd_0_name=Volume Down
 button_cmd_0=bootmenu
-
-boot_block_size_r=0x80000
-boot_block_size=0x400
+partitions=name=ebt,start=64K,size=2M,uuid=${uuid_gpt_ebt};name=rootfs,size=-,uuid=${uuid_gpt_rootfs}
 boot_dev=1
 
 bootmenu_0=mount internal storage=usb start && ums 0 mmc 0; bootmenu
diff --git a/board/xiaomi/mocha/mocha.env b/board/xiaomi/mocha/mocha.env
index d93e24316f6..cca6424fc80 100644
--- a/board/xiaomi/mocha/mocha.env
+++ b/board/xiaomi/mocha/mocha.env
@@ -6,11 +6,7 @@ button_cmd_1_name=Hall sensor (back)
 button_cmd_1=poweroff
 button_cmd_1_name=Hall sensor (front)
 button_cmd_1=poweroff
-
 partitions=name=emmc,start=0,size=-,uuid=${uuid_gpt_rootfs}
-
-boot_block_size_r=0x400000
-boot_block_size=0x2000
 boot_dev=1
 
 bootmenu_0=mount internal storage=usb start && ums 0 mmc 0; bootmenu
diff --git a/include/env/nvidia/prod_upd.env b/include/env/nvidia/prod_upd.env
index 6a457d1b75b..2c5db0c138c 100644
--- a/include/env/nvidia/prod_upd.env
+++ b/include/env/nvidia/prod_upd.env
@@ -1,61 +1,13 @@
-boot_block_size_r=0x200000
-boot_block_size=0x1000
 bootloader_file=u-boot-dtb-tegra.bin
-spi_size=0x400000
 boot_dev=0
 boot_interface=mmc
 
-flash_uboot=echo Preparing RAM;
-	mw ${kernel_addr_r} 0 ${boot_block_size_r};
-		mw ${ramdisk_addr_r} 0 ${boot_block_size_r};
-		echo Reading BCT;
-		mmc dev 0 1;
-		mmc read ${kernel_addr_r} 0 ${boot_block_size};
-		echo Reading bootloader;
-		if load ${boot_interface} ${boot_dev}:1 ${ramdisk_addr_r} ${bootloader_file};
-		then echo Calculating bootloader size;
-			size ${boot_interface} ${boot_dev}:1 ${bootloader_file};
-			ebtupdate ${kernel_addr_r} ${ramdisk_addr_r} ${filesize};
-			echo Writing bootloader to eMMC;
-			mmc dev 0 1;
-			mmc write ${kernel_addr_r} 0 ${boot_block_size};
-			mmc dev 0 2;
-			mmc write ${ramdisk_addr_r} 0 ${boot_block_size};
-			echo Bootloader written successfully;
-			pause 'Press ANY key to reboot device...'; reset;
-		else echo Reading bootloader failed;
-			pause 'Press ANY key to return to bootmenu...'; bootmenu; fi
-
-update_spi=sf probe 0:1;
-	echo Dumping current SPI flash content ...;
-	sf read ${kernel_addr_r} 0x0 ${spi_size};
-	if fatwrite mmc 1:1 ${kernel_addr_r} spi-flash-backup.bin ${spi_size};
-	then echo SPI flash content was successfully written into spi-flash-backup.bin;
-		echo Reading SPI flash binary;
-		if load mmc 1:1 ${kernel_addr_r} repart-block.bin;
-		then echo Writing bootloader into SPI flash;
-			sf probe 0:1;
-			sf update ${kernel_addr_r} 0x0 ${spi_size};
-			echo Bootloader SUCCESSFULLY written into SPI flash;
-			pause 'Press ANY key to reboot...'; reset;
-		else echo Preparing RAM;
-			mw ${kernel_addr_r} 0 ${boot_block_size_r};
-			mw ${ramdisk_addr_r} 0 ${boot_block_size_r};
-			echo Reading BCT;
-			sf read ${kernel_addr_r} 0x0 ${boot_block_size_r};
-			echo Reading bootloader;
-			if load mmc 1:1 ${ramdisk_addr_r} ${bootloader_file};
-			then echo Calculating bootloader size;
-				size mmc 1:1 ${bootloader_file};
-				ebtupdate ${kernel_addr_r} ${ramdisk_addr_r} ${filesize};
-				echo Writing bootloader into SPI flash;
-				sf probe 0:1;
-				sf update ${kernel_addr_r} 0x0 ${boot_block_size_r};
-				sf update ${ramdisk_addr_r} ${boot_block_size_r} ${boot_block_size_r};
-				echo Bootloader written SUCCESSFULLY;
-				pause 'Press ANY key to reboot...'; reset;
-			else echo Reading bootloader failed;
-				pause 'Press ANY key to reboot...'; reset; fi;
-		fi;
-	else echo SPI flash backup FAILED! Aborting ...;
-		pause 'Press ANY key to reboot...'; reset; fi
+flash_uboot=echo Reading bootloader;
+	if load ${boot_interface} ${boot_dev}:1 ${ramdisk_addr_r} ${bootloader_file};
+	then echo Calculating bootloader size;
+		size ${boot_interface} ${boot_dev}:1 ${bootloader_file};
+		echo Writing bootloader to ${boot_interface} ${boot_dev}...;
+		ebtupdate ${ramdisk_addr_r} ${filesize};
+		pause 'Press ANY key to reboot device...'; reset;
+	else echo Reading bootloader failed;
+		pause 'Press ANY key to return to bootmenu...'; bootmenu; fi
-- 
2.53.0

