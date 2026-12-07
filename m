Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB4E606A31C
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gKkp0olY;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BmacvoRr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DEB9405C5;
	Mon,  7 Dec 2026 20:00:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GCRAQ9adOkGi; Mon,  7 Dec 2026 20:00:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B3D9405B7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673618;
	b=IdHfN9+kLS/OLKB9XvqKU1o7bIcpP2LWn5tJ0AmjCE4Qh3Om4DyIWP20DxQb/P+PL7FC
	 ZIOw35vqoiT9wIT9XoIJLCPkheYfoOfEq/ZRoykqbr/mQLDLTjbhKtKpIwmeihZFPHPT0
	 RyaOr3/n68dbYQnBywFRyC5m7tDMCYLMuD+iwJVHJldGOR+IpxjfJtg1QNKMjdi3wfd4U
	 dOtU84lC2WtLNqn3F1p35/8Nt/8o1jIlg54pnRSHtLIImCF36JH15zhUw4GTSipresPaJ
	 KL8d63HtPpFD89ixGI1bdubVRyChepDl7pn+yzpLEYqJjCLA65oWdZYjQpe1eaTNRYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673618;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Otta7dNfo8ygoCYD/OYxgNDSk7ZUYoAG9Msg8UR3JCo=;
	b=iQaxyH2CnQ02hLqGLE+es7A41rcJj1QQ6lcBheDEHKAKpjb0OYyC5LnsKk15YfrttQ99
	 Er1Jo7TwF1iqsnNXbzRyuiQ+rJ44vyEe6ZouB8kogPUq++knmUFxiE6KDJijGEfI2z9mw
	 7ze7mRvDpIn8ZnAKMZ5Mapl7bXWU9c0liZWCybnDYM4gkRdXIXj4lc+MGcDt8qggThdQc
	 FVLzFyxO4o54gB0fmJUcsdb8Joqxt8RrFm/mAjNc9rqdcH+LuUBfOi73vH+JSHqYe/JVt
	 PpTKbuZjjO86nIeGde1UvUTjNnQkP+mYFhCBKQe+NJPYsKUMky7uFBmv7j1N3grsPHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BmacvoRr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796673618;
	bh=Otta7dNfo8ygoCYD/OYxgNDSk7ZUYoAG9Msg8UR3JCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gKkp0olYxbTcCa4VWmCd/o5/LC40LZgMPVni9sEveZM2ogmyF+r+D18XRv/PKRYb6
	 KRDc505F0orOyNMPBfY/Jz7s5ZvX8LgUwqdyUQ5d64y+evj6DKbT7chNgAmw/81SfI
	 ikrzXAke3Q2hEB3UOo22DjJsZ/WeC+eXu/Gxtg0BIf0Xx64mg92YuUboDfG/Zfn0Pg
	 CNztv3GhhpeacTOD0d+17fozOM7FRYlE0Zn39wNAB58g/0vq78ikuF0rELvKhyv0oi
	 EdHrI1s0tvj/ir/GyqvpG3oKFTT6jnI5Gx4rWl6pkIqt/5ALTdByzyQrpHquYVeuZ5
	 WLpdUKd4K/fMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B3D9405B7;
	Mon,  7 Dec 2026 20:00:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 24F1B49E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0B0D9405AB
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W2_3jMrFZyUo for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 20:00:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E82A34050E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=BmacvoRr
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E82A34050E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:15 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-4b563403c7eso777615fac.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796673615; x=1797278415;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Otta7dNfo8ygoCYD/OYxgNDSk7ZUYoAG9Msg8UR3JCo=;
 b=BmacvoRrhKBTUPcq2iuRlDNEh82lrWWYEPOoLsRZ9Fj3kv7m4EOeD0WqpVst1mjeRA
 iXKgEdhgyFEXvAmGbpGUzXtYUZhrZCKanenVQvsavIVyGTBhesm0fbXnnwccBZo5TKD0
 hA4lVjP7WEV0NAJUEpZ8tm0aqrJdP0HnDdhN/6yvDU3lCa5icddZYsKXydgRRUiB6M4j
 VRU8Sb8cYnqN/rSRW7EBxX8oOvgZ79RNyKmL2t9fYEYIMfR0A9MN53HDTDfP3Wv/AKfZ
 4l34QXZh8pAl+3TxrTIfWHv9nhUewGZq0RskS9rATPMZMzT9p2RiF1toaOL+wPKwYqKs
 AtCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673615; x=1797278415;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Otta7dNfo8ygoCYD/OYxgNDSk7ZUYoAG9Msg8UR3JCo=;
 b=IwyNLH+ieGCw4tVahJlF8P9zNUnVJp+MMRKrhy2HkJ3vhGGsOVYNt6y9c7HV4quGzL
 NNvrKz+Ge+hY4tvn87rDe8zOlww8FI74sok/pKtA5CiXn9mahU8kK1EldES5TBPXawhE
 PTtN3ckfDLJwMxha4AwKYpwRkuzM8XGA7mrkjDwBXOvv4Dgmy4fv81NSenNajezVUa7R
 PCZF0gxv4cKZ3doFk2M7tVWzXz+En2kztDZuSRMua7fthgFO3nmgL+yCrCDVYezQMZl6
 rPiRkins28D6yWe8sj/oNxH6ChGy97XcMB0+i4TKTPS7WpFc8bZMXEJcblRKW6WoAT1z
 qukA==
X-Gm-Message-State: APuU4Z+gMRazOdXj/Awd9wQsCpFC6BmS82Wzuxl4B0dSD5Frur/Qb9qv
 UCGQ1L9bfbRELQx57CU9HiSMhhOrTF6OTKrHcc3C7eO1j9vQvI3EoIOxIU+i4rIUg4E=
X-Gm-Gg: AZFdTZeQT3kUWYrdPwzr2fFd3o0eZgSDzOpDl8PuofQEArbCpTJ9GIXBddYl7ymli8d
 9la5Pf/h16ABKUrElOEyAe0RuVfUiXg6SDVoyJ/k6U7s1mwH/Yqkf4uknoRVg2hsrNBTs8coh64
 Aj/xJtpDGaMG5przL8QzdLmIx4PI9vgXN4hY0i1kkG4SWayFrwWQ9KPlQvxC1SsxbcCEeOtPt0B
 slXubCLiHhH4BRGbl0HlClKOJl7XOzvzdRFv25jwp9URkmbnAqE3toTxKZFzwX034zVskVx2ZXk
 wgNRslyqvqHuF8FxEBmUB1NSvrpkVK5RmPKCTGkZImBGtZqQBi3BiKpRxZ370rHGxDLP+nra2E7
 GktqqOdJ802lHZ9deOwv8D976S2wR+8tJNzttQMDGJ6p0OV78dyQ5zJOCyXgNfydWmzLOVRRzS9
 PsfZPmOje5x0zqRWe8R59T+6RnYhuaseccrZkNyybWYIVeehlgZXGACE3xjC7PVEKjbddgQh64t
 qPwG+6lwWb5Ga5biJkOvjBmM6prKnG4jrelMWQFw96EjiGQ4J3y4C0da/UGPR3cSfhbP0Sj3lou
 Sb/xRHNAvlu57QzpPhGkOts/IbUzlguPZw==
X-Received: by 2002:a05:6870:1401:b0:4ba:70b5:3a90 with SMTP id
 586e51a60fabf-4e3d7db164fmr9170523fac.47.1796673614373; 
 Mon, 07 Dec 2026 12:00:14 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3bea3f11csm8838489fac.4.2026.12.07.12.00.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:00:12 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Mon, 07 Dec 2026 13:59:10 -0600
Subject: [PATCH 4/8] fastboot: add the block device backend to SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fastboot-multiple-flash-backends-v1-4-611b03ff70e5@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3888; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=zULe0WIan7d5F75J8BdnI2egVTE1TVqEdVCtE2MEXP0=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFxAqJDJ3yFNqT6MN6AfCrvoSiaDhp3SKdxXtf
 LvFR0drnomJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxcQKhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AVxcH/25anb/y0CvvJ98wk28AQqhinTjJghQv6Bp/GUR
 9A6XlZQqLEi85muzsf0EG2M0Al/ec5WTJiMVMyD2rucko25G6JCV1GfTUKmFaS9kfySNN9ntjCM
 dwsG1H+AaYwiAcjsly5ZLqzqaW1RrFZdQ2BnNhyW7xnqZYsO+i3CuKGV3Di4eKlMXq/hEq/HKzK
 /UTesSeTGzWSPcrPu3/Wg0eBf/kftmi8hb45501gy9J12VWecizqLckQjCHt1YqyIMKqLzTMRl0
 SjgMLffLWLWnW6wiPrhKKqc9ZEQJG8SIRatv3UYGz+PQbbRoB0vxBFa0ZCBSJna79NrF+6XTn+9
 gJa0=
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

Allow the fastboot block device flashing backend to be built into SPL,
with its own interface name and device number. The block backend uses
the GPT and MBR target names whenever the partition type is enabled, so
make them available in SPL. The block backend code already uses
CONFIG_IS_ENABLED() and CONFIG_VAL(), so only Kconfig changes are
needed.

SPL fastboot could only flash MMC so far. With this, fastboot running
in SPL can also provision storage that U-Boot accesses as a block
device, such as UFS through SCSI.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 doc/android/fastboot.rst |  7 +++++++
 drivers/fastboot/Kconfig | 32 +++++++++++++++++++++++++++++---
 2 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
index b8a4772699c..22a32b0439c 100644
--- a/doc/android/fastboot.rst
+++ b/doc/android/fastboot.rst
@@ -107,6 +107,13 @@ for GPT. This backend requires the reclaiming SPL allocator; it cannot be used
 with ``CONFIG_SPL_SYS_MALLOC_SIMPLE`` because sparse and block writes allocate
 and free transient buffers.
 
+Block device flash and erase support is enabled with
+``CONFIG_SPL_FASTBOOT_FLASH_BLOCK``, which uses the device given by
+``CONFIG_SPL_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME`` and
+``CONFIG_SPL_FASTBOOT_FLASH_BLOCK_DEVICE_ID``. It has the same partition-table
+and allocator requirements as the MMC backend. The board must make the device
+available before it starts the session, for example by scanning its SCSI bus.
+
 SPL reports ``raw`` for ``partition-type`` because it does not add filesystem
 probing for this getvar. The special ``flash:zimage`` path is not available
 because Android boot-image support is not enabled for SPL.
diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
index 159b2eaacae..f310c6c10ca 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -371,7 +371,7 @@ endif # FASTBOOT
 
 config SPL_FASTBOOT_FLASH
 	bool
-	default y if SPL_FASTBOOT_FLASH_MMC
+	default y if SPL_FASTBOOT_FLASH_MMC || SPL_FASTBOOT_FLASH_BLOCK
 	select SPL_IMAGE_SPARSE
 
 config SPL_FASTBOOT_FLASH_MMC
@@ -423,12 +423,38 @@ config SPL_FASTBOOT_MMC_USER_NAME
 
 config SPL_FASTBOOT_GPT_NAME
 	string "Target name for updating GPT from SPL"
-	depends on SPL_FASTBOOT_FLASH_MMC && SPL_EFI_PARTITION
+	depends on (SPL_FASTBOOT_FLASH_MMC || SPL_FASTBOOT_FLASH_BLOCK) && SPL_EFI_PARTITION
 	default "gpt"
 
 config SPL_FASTBOOT_MBR_NAME
 	string "Target name for updating MBR from SPL"
-	depends on SPL_FASTBOOT_FLASH_MMC && SPL_DOS_PARTITION
+	depends on (SPL_FASTBOOT_FLASH_MMC || SPL_FASTBOOT_FLASH_BLOCK) && SPL_DOS_PARTITION
 	default "mbr"
 
+config SPL_FASTBOOT_FLASH_BLOCK
+	bool "Enable fastboot block device flashing in SPL"
+	depends on SPL_FASTBOOT && SPL_BLK && SPL_PARTITIONS
+	depends on SPL_SYS_MALLOC && !SPL_SYS_MALLOC_SIMPLE
+	help
+	  Build the fastboot block device flashing backend into SPL. This
+	  allows the fastboot flash and erase commands to operate on the
+	  partitions of a block device, such as a SCSI disk. The device must
+	  have been found, for example by scanning its bus, before the
+	  fastboot session starts. A suitable SPL partition-table parser and a
+	  reclaiming malloc implementation must also be enabled.
+
+config SPL_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME
+	string "Define fastboot block interface name in SPL"
+	depends on SPL_FASTBOOT_FLASH_BLOCK
+	help
+	  The block device interface that the SPL fastboot flash backend
+	  uses, for example scsi or nvme.
+
+config SPL_FASTBOOT_FLASH_BLOCK_DEVICE_ID
+	int "Define fastboot block device identifier in SPL"
+	depends on SPL_FASTBOOT_FLASH_BLOCK
+	default 0
+	help
+	  The block device number that the SPL fastboot flash backend uses.
+
 endmenu

-- 
2.53.0

