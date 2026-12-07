Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED163606A333
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I2RvI0bj;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=olqIJYD2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B18CD80DE6;
	Mon,  7 Dec 2026 20:00:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xMLl81lT8xRk; Mon,  7 Dec 2026 20:00:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD8E280DD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673609;
	b=ZUlTvW4IWh5E1jPEl5hleVy0gJ9s5NpPZhIBGky5ZIWb7sUYC6VgWZVmbkZdFw9D2p8q
	 mq1i4gO7ffgTWpNQc5xnt+XFGD8DIYpxnkfteAxaY49AX/NvKn3pZv1rG5Zc1aEbUj8MY
	 g5akSVNSQqRrVLhiIdgKm0/w7kHFd3hP7GOoT6JJIfh1x1FWhykvZoY7mzvZ4w3ty37A1
	 9AHgJ157GfyYarCbTucH9cuLLXNzsHey7mAg+EiYrAUurDPIzTVJ1DYJRwWbZGmZwuY5H
	 pvsN/i7tr/1jh8Y8I/gg+Vtv8SqQNuYJH4tp8RJEQDSr7Ap/5B7UbeIl9fF8qufOnsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673609;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7htl4AJCm8LlN+5zisnAaIR7yNgis2+ufFXE8C5bVJk=;
	b=ikZQoAKvX/TL61d8H7WRG06hLydUdscVZKoWPjMn5JMmK/tt4NPVJ8o8d6SPrUizV3pW
	 K1ZC4rMCmAzoLV1WUCcoR5AccULv3CVEubA4AIeyzyPbY8A6MV8F3xVnnUcglZBgKkgHn
	 jKa5lLH/bxaQvIId5Zp/vJDsWZ9nrAdo1N81JCRLBAdQMUEUx3WwokiahMtWUHdgTxQXP
	 MZzcb9gCBY+utej0X6TJqTyns1ct04XKW4uVxiNiErDbUlJD03t447ARmZz2nJQ7ts9dY
	 lNgkjt+QTh1pL5s+dBdYNWykilIQtHJXjOOrvZj/ONqyjNumN673ykQf3bTmYHtmukw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=olqIJYD2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796673609;
	bh=7htl4AJCm8LlN+5zisnAaIR7yNgis2+ufFXE8C5bVJk=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=I2RvI0bjFWd2wAHHtIYhpDm5HeSKml0tv2X1qyrvOiAwx+QUTknzV+Ug7L5mzmoB1
	 dRi5gT7piXb+1nwLlTw8qFh2WrEouLKOBmxooxi1qCAOzj8ZfnUWUte1OqwsKXOzzK
	 r8sah1GEqC7zFxBnTsBkEu32UZ83t0rMUNa3KUKknIZAJCVQ7DyyD5eHfViqhsxDhZ
	 rZ7Y+1YmOuP9f3X7HABf0s/6sR/sa9iPPxcrhiTOijvtGO2kpsdYvEZ28X4Ro41yTh
	 4HgcyPyqCTpuj7pf81GoHDNvsDyNMMUQhb5fhMJCjgZmLZ9wQLHv5ZHZIFhad9nQ0k
	 oTPxmSn+6d5qQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD8E280DD1;
	Mon,  7 Dec 2026 20:00:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 83AA4372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7545280DE2
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oCO8illn5537 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 20:00:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 002D780DC4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2d; helo=mail-oa1-x2d.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=olqIJYD2
Received: from mail-oa1-x2d.google.com (mail-oa1-x2d.google.com
 [IPv6:2001:4860:4864:20::2d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 002D780DC4
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:04 +0000 (UTC)
Received: by mail-oa1-x2d.google.com with SMTP id
 586e51a60fabf-4d3796f9f13so2123865fac.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796673604; x=1797278404;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7htl4AJCm8LlN+5zisnAaIR7yNgis2+ufFXE8C5bVJk=;
 b=olqIJYD2E/AeVOXFvR+ZVHP+2AlWSqlE57j1zun2/Y15DTZj4MWqdcSMhC5pX0v06U
 w/pKz8FfkwbRoyRxrXk30VrW29lPv3RayyFnyIWiyVHvaZO3b4HSwRfKfJodNbgelxln
 MCBNBaqU1fbLRWeGiw9bNsn49BXqj6wpi2EQqs/KIYL0t/umfBxPTaqBRwAQ72PUwKnT
 gQ07d+MkIZGoOYlCkQe4J0wZC4wM4opcLBNn9/0XMKWgxgaQNs0NFZNTc/0178pEpvm4
 HczmVVUVOFtUobuG2TbqZA/DD4DtgIq3WOi/Spka0a2tJX5TRymvYhgb/esMOur3q2TO
 6w6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673604; x=1797278404;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7htl4AJCm8LlN+5zisnAaIR7yNgis2+ufFXE8C5bVJk=;
 b=fnmL0JsJDM+Kh8NWo4bCGW1+S4rmDQU+dzSyDPD66Ea8hkSIegmPya5n8BiWW751bS
 fuLFigOgqZduoWconU9hpjp45SguM1qjYCmcxaMgTSHcWJvTN43vyBVcufStqwD7VaPZ
 52eUKsXEVGEIQ+iPeSSnMGHRjC0rH8kc2kvUs5/4JQivcjkN+TE9p6DQr3cXhtT/PMa0
 MkwJFtug9Icf4ryph1nnehNqwFXFbhIDfcu9Kscgr+3tzOQRp23zNbtAfP2vUDwxOEh9
 uPR2EpKRAQ9hZKjFc5I3wD8o3CT6Y+xEilQhO3/daLRhgp45xT1VtVr70Eprck9FXLYd
 bGvA==
X-Gm-Message-State: AB4q+uGNIjEjJbIJbM/4mw0cxKSMEO/GhrOG80tBR5fxJSvRf3+89AJQ
 SnW0SqK16M7GCFm7Z0weIIChnk8V9nM/c3tgJdPxfi9f3Tslhm10hp95jDyB32GpJ4s=
X-Gm-Gg: AZFdTZdtjwfBAzkWHJGQV1ig9xFm/8i4tvzjW1vjyjpxGf+u8gWJ62ZzYFwbfAhcrCe
 Mfx2fsHMHe7dj2PdJvR031i+vNncVDNTz2IrpsaGI3M5MMN3tMRYGHPcml1bkyhT7SHiivcisjV
 7R3z2r6QxxweyPPKoIfjeEtIVWCSlqaEviqp6lY1P/zms6CluKM8gFbjCDk6/QXjPK/2Jm1gkE4
 b8L/7/i6cobAqu6KzZ+Bo8HMUAceM2bqAOkvSdaMM53cWqLddGU6dyKIetn4otXzwqnRVIcix9c
 r6AA2zOU5ax5T/Q65WOLiXOuk9ClTvk7FAsmnpBmsfijitovmEpi8xw0ukj0zmO7ft2nVT5yBrO
 m1Pyw6xTotLDBbf0PBo0o0tzj+gPY/TSrIsNslHB4Nl6oJGCvm/YITWFwsmMPIzDV/pABoPcSZN
 78GjfTUDvR/sn04nLM47RKyeg6zRqg/y0yE53W+WzEqj2kyyEhXQsh3120kpS/kCjz4OxrSNsPM
 Jt+mk8VQE8cKnDsgqn7S5PggVSYSpJwg90iXgycSMBHQX9q+FiL0WiLOCnAe2a4EMf1y27516u9
 3hDlrQbGiup4CLZ4tGWv76L0ds5m0bJaRoo=
X-Received: by 2002:a05:6870:1794:b0:4bc:97d1:dfd5 with SMTP id
 586e51a60fabf-4e3d85a1e1dmr9213757fac.57.1796673603913; 
 Mon, 07 Dec 2026 12:00:03 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3bea3f11csm8838489fac.4.2026.12.07.12.00.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:00:02 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Subject: [PATCH 0/8] fastboot: allow more than one flash backend
Date: Mon, 07 Dec 2026 13:59:06 -0600
Message-Id: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42Oy27CMBBFfyXyukbYJHGMqor/qFA1Y4/B4DyIH
 dQW8e91oO2mLKpZ3dGdc+bCIo2eIlsXFzbS2UffdzmIp4KZPXQ74t7mzORS1kIIxR3EhH2feDu
 F5IdA3AWIe45gjtTZyOsl2LpCrRFrljHDSM6/3xSv23uOEx7IpJn73RjpNGV3utdYSzHCzb0un
 v+q4+B/rOEYP/lZ8DxK15U1VmgSG4SP4HGkhenbl9nxiNg8IjrwgecXh76LNJOXXDdGQqnKBoH
 +R664w7fdkPh5le+VtVaRa1bS1Zs+xsVpgpDP218GQnbNG5/WBTUSsF4ZFI3TgOQsybICo1WlS
 AipSm0NoGPb6/ULmm9foMABAAA=
X-Change-ID: 20261117-fastboot-multiple-flash-backends-60ad65b99bb6
To: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: u-boot@lists.u-boot-project.org, Carlo Caione <ccaione@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4619; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=kW1NfIHBbmXNHosq6leYczvwa6JmeYA39Nzw6Z8eAqM=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFxAXJTcN38eedWFy118Sq9m9zLC+R6ay3EAWZ
 TexckasamOJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxcQFxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AT1oH/2p2eKahjQw0veP3m+fiqiX3kmBaQ3ynGNc9WNd
 ks5JRNDXGJHUu87wuYUwCHlxZwvaGsv3Yl4kJ1oOBBpnV/ojD7JDf0Q+jX7FjrrsTasqf1IoYSF
 ZGQNCV/bxN9DZi7CIAGODqELy2Etwetnuc1TwDHRwPhnNMBtLdOFo12SayEm7byK1OoQAD/LiCb
 XMpS0WOcMOdGGtBgnhmYsa/Yn0oY0MUy8gOifpG+dlwltoQc78sgbm/fkL5/fin2AnMyhZJtpgc
 NXVGbLOK4lOWBDPp8wMFjPaqG+tDZ9fgv+GKSQaNPKSY6uBr8ZMzXYNiNXLk0rhdBdOQYXXSkjM
 96mE=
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fastboot can only use one flash backend at a time: MMC, NAND, SPI flash
or a block device is a Kconfig choice. This series lets a board enable
several of them and sends each partition name to the backend that has
it, and adds the block device and SPI flash backends to SPL.

The use case is a BootROM download agent running fastboot in SPL on
boards that keep their boot firmware in SPI NOR flash and the operating
system on UFS, or that boot from either UFS or eMMC. One fastboot session
has to provision both.

Patch 1 makes each backend return -ENOENT, without doing anything, for a
partition name it does not have. Patch 2 then calls the backends in turn
for flash, erase and getvar partition-size and has-slot, in the order
getvar already used (block, MMC, NAND, SPI flash), until one does not
return -ENOENT. Patch 3 replaces the Kconfig choice of backend with one
option per backend, so several can be enabled. The defaults keep existing
configurations on the backend they use today. Patches 4 and 5 add the
block and SPI flash backends to SPL. Patch 6 adds a weak function that
lets a board name whole block devices, such as the logical units of a UFS
device, which have no partition table entry. Patch 8 stops the block and
MMC backends from printing spurious "Bad device specification" errors
for partition names they do not contain.

The first backend that has a partition by the given name wins, so
partition names should be unique across the enabled backends.

This series depends on "fastboot: block: Add GPT/MBR and device
selection" v3. It also needs the four "fastboot: spi_flash" fixes that
are in main but not yet in next. A branch with this series and its
dependencies on top of next, where "fastboot: block: Add GPT/MBR and
device selection" needed a small fix-up in test/dm/fastboot.c, is at:

https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek/-/tree/b4/fastboot-multiple-flash-backends-v1

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
David Lechner (8):
      fastboot: let the flash backends report an unknown partition
      fastboot: send each partition to the flash backend that contains it
      fastboot: allow more than one flash backend
      fastboot: add the block device backend to SPL
      fastboot: add the SPI flash backend to SPL
      fastboot: block: let boards name whole block devices
      test: dm: fastboot: cover more than one flash backend
      fastboot: parse only names that can be device specs as one

 configs/sandbox_defconfig       |   4 ++
 doc/android/fastboot.rst        |  33 ++++++++-
 drivers/fastboot/Kconfig        |  70 ++++++++++++++----
 drivers/fastboot/fb_block.c     |  56 ++++++++++++---
 drivers/fastboot/fb_command.c   | 154 +++++++++++++++++++++++++++-------------
 drivers/fastboot/fb_common.c    |   7 ++
 drivers/fastboot/fb_getvar.c    |  70 +++++++++++++-----
 drivers/fastboot/fb_mmc.c       |  94 +++++++++++++++---------
 drivers/fastboot/fb_nand.c      |  29 +++++---
 drivers/fastboot/fb_spi_flash.c |  22 ++++--
 include/fastboot-internal.h     |  19 +++++
 include/fb_block.h              |  31 ++++++--
 include/fb_mmc.h                |  12 +++-
 include/fb_nand.h               |  12 +++-
 include/fb_spi_flash.h          |  12 +++-
 test/dm/fastboot.c              | 138 +++++++++++++++++++++++++++++++++++
 16 files changed, 610 insertions(+), 153 deletions(-)
---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git next
change-id: 20261117-fastboot-multiple-flash-backends-60ad65b99bb6
prerequisite-message-id: <20261117-fastboot-spi-flash-blksz-v1-1-17965dcd19e1@baylibre.com>
prerequisite-patch-id: 56e86dea3e632372d6d7799a595ad09f5faedc09
prerequisite-message-id: <20261118-fastboot-spi-flash-fail-response-v1-0-98c2a4748bae@baylibre.com>
prerequisite-patch-id: 654d4ca12d79cd12ed31fb290da761c59200cbe7
prerequisite-patch-id: f7e38c342a94ce51331593dc6a45173b2a621765
prerequisite-patch-id: fc8c706e3be9606488f264d2a8e03b39e7ab9af3
prerequisite-message-id: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
prerequisite-patch-id: 5dba133209df3fed415908d4bef6072a3028f789
prerequisite-patch-id: ff2785b5b7b6c2a9dabf6500cfc09398af1b5c3a
prerequisite-patch-id: 4c9447dfc4e4114b8776470d1da6e215ccccd6a2
prerequisite-patch-id: 19dde1ea8ae5548eba514e049a986034a325d956
prerequisite-patch-id: e77ebf662e199f40ca1caf3aef5c8b426c849121
prerequisite-patch-id: fe3f2ef845838ec90341d2ffcecb8ab6edf69f86

Best regards,
--  
David Lechner <dlechner@baylibre.com>

