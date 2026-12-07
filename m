Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9231A606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 23:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iFs0bWH/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E3dUUh0N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF21560850;
	Mon,  7 Dec 2026 23:24:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d4qo_BtSSJ7g; Mon,  7 Dec 2026 23:24:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BAF686071B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796685857;
	b=cuPZuQeqDAbZ8uOnGLr+WLhalvsLu8ZH9/UAZYSh/ka52LCoazwkUBIIIagDJ71yMUd4
	 W9UUnLnrOP253/zwJB6ay1jQKFmJPAXUUS37AUhHPJDJcn3LFpPAzQC3nWbo26cs5L+xq
	 5QidIThmAZ1XyZskrSria5R83wj5gPzT8m6RbvHN8E9Riy8LihvWFokPs47uB3m50BJlg
	 JxXbPZ6z9ue7uNMlZGvVaPW3BAinUPeOVmXson2cFpv8nHdwzRgqotRavsaKi2eWsy9qx
	 UA5Mi24MlkhXy9cGJm0664vDOaU34ZxLq509x0uMK3FfK8w/6w1ziWuUlX5bOyHMxuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796685857;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SAT+aPvAelS18tjBwFFdeFThtmE2GiirMyfIFQYoEyY=;
	b=TMHpkaCjXyFfNkSemgD3MzZwepxiuH2hWfPlhA5OHca3GS7lnlJg2y8T/xitvfhPQ683
	 XifxGST6g/0yTKXE+SVmaWjpUJwWPCUoh4XF9KhmL8jU3ylc7FJn481Tn/xMeFOd96PSh
	 S4IJNf8rwe2aGsTpksm9b1V/5ncgeSmobFGHzHA4+uMnak7yf9N/A5tck8qlYeIGqZKsX
	 hZG6QwPVE8k4QPeIeV8kgnP64qEYkJv3mxqahqrgYtgJ9hK+NLbQa1qzLKTySoK4sQmwR
	 8IHZrmAd9nR06Jbi2VG198yiXLPxQFQoDP8j8WCjIy4EdvJjiW418NNZqps53BJj5vQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796685857;
	bh=SAT+aPvAelS18tjBwFFdeFThtmE2GiirMyfIFQYoEyY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iFs0bWH/b+Ny00HfSImBPDQf4V8QZ/E/AoDegK9CeBRENVfDV2/59hBKkRlnq1tix
	 EHwrARLKNFFf3fj5rNZJ7gVkhx4Yv3cc3RsVpZfLAcI+FYJ/0ZQJ189R/XMltxIeED
	 oszK/HtxoZvjVkte3TxmVzJxezaZfPuvkdSjJYV+WZ8XNrXujOQ3ZR7ecYiFhpvVJQ
	 aV9nnm5X1HSU8Jp4vZy7x042tShK1aI7dPyWlWdOX6/0UntugHAbz/P7i/WLE/rpST
	 f3U6hLbigZkSnHhA6pEaWtUqoJB7eQlTLJAoVYHo5EUAlvI4s2Yu8MxmOmX/tCzSED
	 JTEbLI0/89YHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BAF686071B;
	Mon,  7 Dec 2026 23:24:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 98B1536A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:24:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8A7C740258
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:24:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id opXtOGA8eVUV for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 23:24:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7BF6C401A3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=E3dUUh0N
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7BF6C401A3
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:24:15 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-71ad099391dso96978eaf.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 15:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796685854; x=1797290654;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SAT+aPvAelS18tjBwFFdeFThtmE2GiirMyfIFQYoEyY=;
 b=E3dUUh0NMtNLt1GXUp0fMN/+6zTJMkWfFg4GZe6eAqPecUAVCicZKwUKyf0o/aY3wo
 845TCqCUc7OQ7Lf8tWKBVSYDmcLloSPOm0S4VmDU9TeTSrOb3+jT6JZFrAjPJJrcG3Sr
 H9ie2bc1Q2WQBE3KRJdlVTDA+agf3wNhYvG6TOSSpUe/0cBmRuHt2bYRVrwPsLeGgkDV
 anC3akgTuGmCN8I+03fU8DWUh7ZjA9jU7VOG+K2wDkZtOJjLfjZxJFD3VIRjNKLNPfl4
 fhcYjZ3vPoqjy/YdL7sc6mXJxcLdstBBZl/Y8fW7QPbvWu46TyuU/cE2lQ9sXssRZ7DV
 TU8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796685854; x=1797290654;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SAT+aPvAelS18tjBwFFdeFThtmE2GiirMyfIFQYoEyY=;
 b=0UrCH/H+FT6+Aj0B90YYtvNbhpSTnDwzg6ZcxDxh8wdGhogk/vum1E+pMTpTj75xLA
 uand+T9FoXsSOTC3CmrJlC0MQ/aDBYyv+gOQtN+epn3mL6Vi3jkLY0Zk3HdPV+11C8A8
 X1jnXct+tdz3dv5QmUXgUuoj5eEahiuNHaMtal7scLll1WktTNrYty6VpurxW+DMO4+z
 FOmXOv/wnLOPVwiJR25IIzIDlJlInq0FbWZ/dyHSlidWVR46Go/sjk2ZZS5RsIxaeIq+
 EzqjxczkX2UPiXo015DK4d6Or/VLAdo1hg74+IJxZT1uU0d+fix99zOY4W+xXqIRkdOi
 wNCg==
X-Forwarded-Encrypted: i=1;
 AL+hErE14F5mk53EIekKw2UuXFuhn6CR29EFpMYCJn7AveOZadxPZWfb/XW1jSOelhQLK7/7iwjQ9sA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/zGG6QIvulnHa2YNv1wT8TGQUS3ABOTA6alBBrxqwmGUGmUTh7
 sUCAZL9L0c1wzTHwV1sz8FRapZbpNi+dKbI2wRWuFFkfjY6h0Q6ozyKq85RYMnZFfMc=
X-Gm-Gg: AZFdTZfBwe2UuTxQGtBaucfCmzx4CBs2txRomo/H9gxCskYBdz5p6IJNZZuneEA8gFa
 5uvKBv4QYh8UDLQPNvz2mHw9lPkCTevrdidzR6jy2A7rAVxghW/j+vDz5jlwoofSykV7yvCDo0+
 wO0l7Agj3nDs0W0lt3n19WDJ+ERpbGd691wf+INqy30aSCmDNJEMYWS6NePvuHDF+Pt/pZ3NK/t
 c1c2301WL+i2LYt5hocAjoOW5Y90C87rVGtK/berZ0IcI9h5y14HUkLjdfgUrD3nUvNTCzYODCw
 7HOMCi1Jy87KxzPnZGsiSXgcVXaMpvehNcmIvPHYD2ff/cxQHexPnjgWGZk/svtHruAq6dLFWcJ
 gqRw9jHRVt97aJOOw2niqocroZ4pvPJfNnLzD3fSM8335h1g0L0iOZs8B7/K95umvuQxy1q4JNm
 PU0BCHfb57kRpn+0iirAvNOUWXeL27KGkvd5j8K4O279yOzGoL0x4J0xN3IjTLCSBu0Abz6qg4X
 KV4WVoCWTfQxPBkh2oHi2ZmZuevmZe6u64AWz5JKxMmhnpaz5xOKx0krLT1GFqtqp9d3pdvQI5i
 5OPm5x2hJo0bhXq6jxMsADFLI3yhcpCrEvEIeYWOC2VLCXCNtWgvvw==
X-Received: by 2002:a05:6820:81e:b0:71b:7e60:c346 with SMTP id
 006d021491bc7-71bf22c8332mr10188492eaf.70.1796685854271; 
 Mon, 07 Dec 2026 15:24:14 -0800 (PST)
Received: from freyr.lan ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef1552dbsm10697302eaf.14.2026.12.07.15.24.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 15:24:12 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: Tom Rini <trini@konsulko.com>
Cc: David Lechner <dlechner@baylibre.com>, u-boot@lists.u-boot-project.org,
 GSS_MTK_Uboot_upstream@mediatek.com,
 Julien Stephan <jstephan@baylibre.com>, Carlo Caione <ccaione@baylibre.com>
Subject: [GIT PULL] Please pull mediatek-for-next-2026-12-07 into next
Date: Mon,  7 Dec 2026 17:23:31 -0600
Message-ID: <20261207232408.1087737-1-dlechner@baylibre.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit e82ab63cb18f9abefde245ac9757e112749dcabf:

  Merge patch series "arm: dts: am43xx: Switch to OF_UPSTREAM" (2026-12-04 14:51:52 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek.git tags/mediatek-for-next-2026-12-07

for you to fetch changes up to df2062439688f7e6f4ecbfe6742a7337f39573f1:

  doc: board: mediatek: describe the Genio 520 and 720 DRAM handoff (2026-12-07 17:03:25 -0600)

----------------------------------------------------------------
* Fix AN8855 packet loss and sync its SerDes and link recovery settings
  with Linux
* Honor fallback compatible strings in mtk-pwrap
* New TI TUSB8020B power and reset support in the onboard USB hub driver
* New USB host support for Genio 510 and Genio 700
* Only use the watchdog reset fallback on MT8188 and MT8189 when the
  watchdog is enabled for the current phase
* Run MediaTek SPL and pre-relocation U-Boot with the caches enabled
* MediaTek I2C: new MT8188 controller support, 36-bit DMA addresses, DMA
  buffers aligned to cache lines, no DMA for address-only probes
* Fix MT8189 I2C wrapper clock gates and I2C3-6 pull resistor offset
* New I2C support for Genio 520 and Genio 720
* Limit BLOBLIST_PASSAGE_MANDATORY to U-Boot proper
* SPL can add the devicetree of the next phase to the bloblist
* Genio 520 and 720: get the DRAM description from the bloblist and pass
  reserved memory on to the OS
* Document the Genio 520 and 720 DRAM handoff

----------------------------------------------------------------
Carlo Caione (13):
      power: pmic: mtk-pwrap: honor fallback compatible strings
      usb: onboard-hub: add TI TUSB8020B power and reset support
      arm: dts: mediatek: configure Genio 510 and 700 USB-C hosts
      configs: mt8188: enable USB host support
      arm: mediatek: guard watchdog reset by phase support
      i2c: mediatek: align DMA buffers to cache lines
      i2c: mediatek: skip DMA for address-only probes
      i2c: mediatek: support 36-bit DMA addresses
      i2c: mediatek: support the MT8188 controller
      clk: mediatek: mt8189: index I2C gates by wrapper-local ID
      pinctrl: mediatek: mt8189: fix the I2C3-6 pull resistor offset
      arm: dts: mt8189: describe the I2C controllers and wrapper clocks
      arm: mediatek: enable I2C4 and I2C5 on the Genio 520 and 720 EVKs

David Lechner (8):
      bloblist: limit BLOBLIST_PASSAGE_MANDATORY to U-Boot proper
      spl: add the devicetree of the next phase to the bloblist
      configs: mt8189: enable bloblist support
      arm: mediatek: require the DRAM description from the earlier boot stage
      configs: mt8189: pass the DRAM description from SPL to U-Boot proper
      arm: dts: mediatek: drop the DSI reserved memory on Genio 520/720
      arm: mediatek: pass reserved memory on to the OS
      doc: board: mediatek: describe the Genio 520 and 720 DRAM handoff

Mikhail Zhilkin (3):
      net: mtk_eth: an8855: fix bit collision in RX_CTRL_8 register
      net: mtk_eth: an8855: sync link error recovery config with Linux
      net: mtk_eth: an8855: sync SerDes tuning with Linux

Steffen Dirkwinkel (2):
      arm: mediatek: enable the caches in SPL
      arm: mediatek: run board_init_f() with the caches on

 arch/arm/dts/mt8189.dtsi                     | 150 +++++++++++
 arch/arm/dts/mt8370-genio-da-u-boot.dtsi     |   1 +
 arch/arm/dts/mt8371-genio-common.dtsi        |  37 ++-
 arch/arm/dts/mt8390-genio-common-u-boot.dtsi |  30 +++
 arch/arm/include/asm/arch-mediatek/misc.h    |   3 +
 arch/arm/mach-mediatek/Kconfig               |  42 +++
 arch/arm/mach-mediatek/Makefile              |   4 +
 arch/arm/mach-mediatek/cpu.c                 |   6 +
 arch/arm/mach-mediatek/dram_desc.c           |  58 +++++
 arch/arm/mach-mediatek/early_caches.c        |  31 +++
 arch/arm/mach-mediatek/mt8188/init.c         |   2 +-
 arch/arm/mach-mediatek/mt8189/init.c         |   2 +-
 arch/arm/mach-mediatek/spl.c                 |  41 +++
 common/Kconfig                               |  18 ++
 common/bloblist.c                            |   4 +-
 common/spl/spl.c                             |  84 ++++++
 common/usb_onboard_hub.c                     |  12 +
 configs/mt8188.config                        |  13 +
 configs/mt8189.config                        |   9 +
 doc/board/mediatek/mt8189-genio-evk.rst      |  81 +++++-
 drivers/clk/mediatek/clk-mt8189.c            |  38 ++-
 drivers/i2c/mtk_i2c.c                        | 375 +++++++++++++++++++++++++--
 drivers/net/mtk_eth/an8855.c                 |  31 ++-
 drivers/pinctrl/mediatek/pinctrl-mt8189.c    |  16 +-
 drivers/power/pmic/mtk-pwrap.c               |  14 +-
 lib/fdtdec.c                                 |   2 +-
 26 files changed, 1042 insertions(+), 62 deletions(-)
 create mode 100644 arch/arm/mach-mediatek/dram_desc.c
 create mode 100644 arch/arm/mach-mediatek/early_caches.c
