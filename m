Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63D5606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DyiXca+y;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=noxJ+aUV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C0C2680E12;
	Mon,  7 Dec 2026 20:00:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id inzzVWTUm-g1; Mon,  7 Dec 2026 20:00:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E853780E09
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673617;
	b=S5+slTe2ZRJZT4QyC68NgnSyCl0eCHPH60QYV41wwSUI+UGak8SH8XugeoG8J9qaTxCo
	 A1LT8S/kBEEfcpZHfMnepMy7II0e34ANHeijHUqQRpABRbesk2dXJ4BzopNY2gpdZUzEU
	 JxivXrZ1axuaxf63e8bn+4tAC3VNhMKIEr+sPHE9clrf1UYwRZaGiiLxBdb0gO/pzpgRb
	 VNqpU2afGiw8adboxoUMC5A+11tieJH8+uBDevZiOWb+IJHzagbiXW35jt18V33lEVoII
	 tFMqyUFeDO9PMtXxSjPMQqJWhLTfd10uvL/SadVYiyXMlMFm73H5Li87QFZ/hD1At8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673617;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dM9L0PFBmvBrhkrvK14jDXluQEByF9OzS4+dKt6BMew=;
	b=WPzEvEkvGwsdjZhksxymg9jqiZYbH9fYvbQZ8NcrNlWVwJxOrf96xRbZp6Hx1ocaVwP3
	 LLvfFZu83pqlcRxhhFJzyYhGNwBt1MFJCiDXxgNbcr6CCifqs143bi6cfzXDoaQYpDX4x
	 D99bV2IO4z/3VkDgq0ieFjoJbqLBhXJ0ZRSI35mxxNcxXVoU3xSNZAys740Ag25268IAV
	 E46zBu2gKpjxNdPY9/TIq0b9XhZUC/NO8B4RTsBAbsxgayIChBz8HjfKdoohmBm5wGfya
	 PF6qEZNzY2JBbVSTFEIYusfGBXRWMoEvAo3kVPCLTHYUs/AUwj75pgo0YSMEwpUCJ+A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796673617;
	bh=dM9L0PFBmvBrhkrvK14jDXluQEByF9OzS4+dKt6BMew=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DyiXca+y2TEK8Bl7VJGXzhBEHGjRZsAHTWlZ/mGSASwriy0Z/0Vmf1eZTALfzJnkm
	 vXQuXxh68rOWr2JvUyYOMImiYsRujvkdVWKedp3KKsGGbYq4zen+knTK0vv4LQbbAk
	 7stYqFZbCDMYJLY+eZMgRBvYxpWtAoDfxeMbUAMKo9OpfcD8pETDZqD0d4nakqpYAQ
	 WX8n/NYg/gBQZOKv8NdM3JKqYBcspmkD+4jcdoEfT2GgDzqfwbZLHjiCHNWHLIbvIG
	 VB9i8+n5oV9rQ2cnsTGmcF8pkLiHN4hoH5NZxmx2ikHrwS7JvOlUmDgEB4vXpTFN/g
	 nMG6eusCtQS7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E853780E09;
	Mon,  7 Dec 2026 20:00:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D8E43158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BEE9140100
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9pmHd5UxO5wI for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 20:00:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F41E9400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=noxJ+aUV
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F41E9400F1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:13 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4d02cee5554so1334900fac.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796673613; x=1797278413;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dM9L0PFBmvBrhkrvK14jDXluQEByF9OzS4+dKt6BMew=;
 b=noxJ+aUVPA9kaVOzRXBX7uHNOr2qm8q3FBu1PJJGSYkJCudF/RUeHe8CQm56j8FuEe
 PKMg6ICcKgcZBgbx3oVdszEt0qS5b/JY8fCFqykZo0GE6IOBNiFjVAojI6adIz5t6AJW
 1UwRLceRfXTR3SB8LZ7ZesxylCWIoxNgjYn4nxWaAod9Y2PqmTY85GAj08LfbP0nOpPe
 oA/6sGVyDn/sZ0JR7dAIptP+D8cFzi3dXaHyHuFtFFejTAviyO5UawsDvI3PLSebXCU0
 D9/j2IP3Ndl6jqwVlACFd9YfLy2dAaKlDFeVH+8Oex9qkAZ6vZ0SB1lOb44+wvxs3Pt3
 GI2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673613; x=1797278413;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dM9L0PFBmvBrhkrvK14jDXluQEByF9OzS4+dKt6BMew=;
 b=F25FFMaOEn3R8hExXpWV48U7aOq1BnrJTfUoujl9zXNFmq1aqf+vYKg3sfk7/G/mtX
 weEgZYdlMaz9hfRZ4LCUesgUKExwG1FlGzzklnLfw8xFrkshtglVisK7y3c2Vo3Dn4or
 qUWb0CoHsYAMfOejkkAl/ngTIvZIubarBwau38X3OIh+mho5f4bb48JFyR/1IJxTtjk9
 xitphmd1jb26nMj7cMyYAAQ+XVdQ4qIVp+t9SVkC+nLLnHjkK/wA+vyBRfVNkFCOPUp9
 3XHTK1k+D6Ba54gXaU52UAeVVTxzRClEV2qi3GdAoq5DEMmB08a0H+H1m3lfoCRh60fz
 RXiA==
X-Gm-Message-State: AB4q+uF/3xYCmd/eYWxzJm84MFyhvGeEMFpatZFJHjnIsLpeLqizcMik
 Pgr6SciZG3LqMlNFGwI6585PFv59lFuP0aUf9g/OiWhMvMSN5ckjbMeb8fzpDRSbxGY=
X-Gm-Gg: AZFdTZfv3zMUfabohH11bI5Ga8UxIp+BTSeTQjOuH58D1fqYkCtqOg6bWno+sQrEybE
 gYM1j+8xiKCUCYdFPrYr3I/sDEtjvjBR9owi2Phv2ltMxu0WuB2DfaPjACCnyj/uwOE2O4OZq4s
 PXgVvduHSLv1m8pUNBqUDZDiVNXNS9vYQ93TSi4MPXPTP7O6/mAX/PmR1YZLmOeJEJZEet29IVu
 ySGG3aDhCtYZD6ASxOpJRxOKPXWn5GLfClOAnyZns0QItIjxAEypJMZ5Q5SDMwcqiDcj0BktFCx
 GhDLCmSAHohj98PxY6+pLtxf67VDzdHWd5Mdyvo18ZZS/9x4/PxlU4gv4K/Zj6prkPrhOd1woR8
 PAXsrDtWkbd6H+7rGrFFRv9QJNMpjkOCFJxpYqIXvFYGA1pyEzXOc/IPkxgIx6HvFLIds2YFrmq
 SdWfCvfqRY3w4E8iehIjgzQqUXMedLlGTxtxOpNh8ylyo1ojKlOj095wA0A0frRVSmvzxdKZ6MA
 6fe/Y8ak08afY5imNNKpYhbqSB5o7Q+5B1YzPZCSn0VDu4Q7CNmOwRclPc2MDl8eCYTUWUTUItq
 zi61Sj7tLbTZLmvIX98LiWxWFosrHYC71w==
X-Received: by 2002:a05:6870:bac4:b0:4a6:9884:df32 with SMTP id
 586e51a60fabf-4e3d6614f4cmr8372367fac.30.1796673611267; 
 Mon, 07 Dec 2026 12:00:11 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3bea3f11csm8838489fac.4.2026.12.07.12.00.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:00:09 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Mon, 07 Dec 2026 13:59:09 -0600
Subject: [PATCH 3/8] fastboot: allow more than one flash backend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fastboot-multiple-flash-backends-v1-3-611b03ff70e5@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3992; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=HRQH3w/hfUhA73aHFprX8Vu2lwhuZ+19DnusxIiSzPY=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFxAl9ugwGYzhBM4m8HvNCtO6olZxRzcz47/vr
 rn2dsWVI46JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxcQJRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A55oH/0IR5Z3wD9ebTYv9b6wbP7r1g/MEaSUi0sZjENU
 EWNivHKAgkQ4B+9ziwk0IyjaDwivTggB7LaGoX6GrulGCrMAiRfcCJtALd2p+dmeIpC7RUSgq/g
 mhUjwG59gD6wevRXk7/Chx0AcEwj3qzN13y8L5za0Oj3oka04/FzMuo45Le9G5GmiH6+KtB7mBG
 lMcan15jLRhyNNubzv8bJa+fUiXre1cKJsiyLVHm7uPze2B5mMitnmZFBb0LCfyD/W1CO8+1iRZ
 p7eKjJXb+No+NgSozbEBXyDmbprSXrsMV6m/yUlKgnVzBd3BQxpwgih0IjjTaD2CmOm5ITcjRFM
 eGts=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Turn the flash backend choice into one option per backend, so that a
board can enable several of them, for example SPI flash for its boot
firmware and a block device for the operating system.

The defaults reproduce the old choice so that existing configurations
do not break. When no backend is selected, the first one that is
available is enabled, in the order MMC, NAND, SPI flash and block
device. Nearly all defconfigs that enable fastboot do not name a
backend and rely on this default.

Enabling every available backend instead would also enable the block
backend on most MMC boards. The block backend is asked first, and with
no block interface configured it fails every flash and erase.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 doc/android/fastboot.rst | 13 ++++++++++++-
 drivers/fastboot/Kconfig | 24 +++++++++++++++---------
 2 files changed, 27 insertions(+), 10 deletions(-)

diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
index d183778bd41..b8a4772699c 100644
--- a/doc/android/fastboot.rst
+++ b/doc/android/fastboot.rst
@@ -302,7 +302,18 @@ from ``1`` and describes the partition number on the particular device.
 
 Alternatively, partition types may be specified using :ref:`U-Boot's partition
 syntax <partitions>`. This allows specifying partitions like ``0.1``,
-``0#boot``, or ``:3``. The interface is always ``mmc``.
+``0#boot``, or ``:3``. The interface is ``mmc`` for the MMC backend. The
+block backend uses ``CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME``.
+
+More than one flash backend can be enabled, for example
+``CONFIG_FASTBOOT_FLASH_BLOCK`` together with ``CONFIG_FASTBOOT_FLASH_SPI``.
+The ``flash``, ``erase`` and ``getvar partition-size`` commands then offer the
+partition name to the block, MMC, NAND and SPI flash backends in that order,
+and the first backend which has a partition by that name handles it. If none
+has, the host gets the failure reported by the first backend. Names that more
+than one backend accepts, such as device specs and the partition table names,
+go to the first of them. With the block backend enabled, ``gpt`` and ``mbr``
+write the block device's table.
 
 Writing Partition Table
 -----------------------
diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
index 21c8a76369d..159b2eaacae 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -158,27 +158,33 @@ config FASTBOOT_UUU_SUPPORT
 	  feature if you are using verified boot, as it will allow an attacker
 	  to bypass any restrictions you have in place.
 
-choice
-	prompt "Flash provider for FASTBOOT"
-	depends on FASTBOOT_FLASH
+# More than one flash provider can be enabled. A partition name is offered to
+# block, MMC, NAND and SPI flash in that order, until one of them has it. The
+# defaults enable the first available provider when none is chosen, so a
+# configuration that adds a provider must also enable the default one
+# explicitly to keep it.
 
 config FASTBOOT_FLASH_MMC
 	bool "FASTBOOT on MMC"
-	depends on MMC
+	depends on FASTBOOT_FLASH && MMC
+	default y if !FASTBOOT_FLASH_NAND && !FASTBOOT_FLASH_SPI && \
+		     !FASTBOOT_FLASH_BLOCK
 
 config FASTBOOT_FLASH_NAND
 	bool "FASTBOOT on NAND"
-	depends on MTD_RAW_NAND && CMD_MTDPARTS
+	depends on FASTBOOT_FLASH && MTD_RAW_NAND && CMD_MTDPARTS
+	default y if !MMC && !FASTBOOT_FLASH_SPI && !FASTBOOT_FLASH_BLOCK
 
 config FASTBOOT_FLASH_SPI
 	bool "FASTBOOT on SPI flash"
-	depends on DM_SPI_FLASH
+	depends on FASTBOOT_FLASH && DM_SPI_FLASH
+	default y if !MMC && !(MTD_RAW_NAND && CMD_MTDPARTS) && \
+		     !FASTBOOT_FLASH_BLOCK
 
 config FASTBOOT_FLASH_BLOCK
 	bool "FASTBOOT on block device"
-	depends on BLK
-
-endchoice
+	depends on FASTBOOT_FLASH && BLK
+	default y if !MMC && !(MTD_RAW_NAND && CMD_MTDPARTS) && !DM_SPI_FLASH
 
 config FASTBOOT_FLASH_MMC_DEV
 	int "Define FASTBOOT MMC FLASH default device"

-- 
2.53.0

