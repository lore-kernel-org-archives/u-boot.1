Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E53F606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xzzVMAei;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=iS0cYLD6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A56F86030;
	Thu,  3 Dec 2026 17:19:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JPFDc7ajcLum; Thu,  3 Dec 2026 17:19:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3B8A985ED4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318346;
	b=IBS0kuMzWDY+O8nDOQqE5a2FADAqHzrsiNk1fhHb+ozmwiaMbHM18Rxof/KYrQYmkddU
	 y+rTzpcLI36gf48sothLHrZcs0z+jXnxmtgQlip6D+NqzSAkLJNxWfWQBHfCg++wwkLqI
	 2iyigDvTVg8GbDKCP9ibxISQh5O4OZsnd0AJ+zJoWdGTkk5/GBc/dwbLZug/f+szngmSw
	 8g14lGWuQKnmYKjnXNVm0i4GsIQL8CpDtEj51jNqUOZmM/ncRta17o3fK4pHOJFRZ+gqY
	 Br9feDuKbN8LR3z1vxTy/ik1T3Xi8eoDP/zPl4xFvb0htkwX6jwutmIp5DVxm6qCUQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3bifmVZHCvcfF8TLwx2JzPQOawLbLVQDbCffqHaPcJk=;
	b=KET8KL3d/am/BrvXyvYMGPMTLEGbKeDkoRoXDr+Lsf+m2O/3hCA/vR4s4mjNp7HY7DXi
	 W9qUPiqChkyT9TQzF8kIh0+w3x20Kr0xBGHfEf4w6mzDwgzJGOJnv6caCc+7ih6FhiaAQ
	 jYA9QirHfLyh7TbpAVdHsh7BumicdiHgkOp2ph3avuNHx5GJZSrYurUjIJVLmBS+nBXKa
	 yzeXxCn9wOWEenhOTqswk7P71ZHajYWZ+5qmISNnR58vJ8O1DfWaySl1PwYwCqRRIB3WR
	 H/nxVgEW+nT5VeO4zpFuAddYp4EEHpEDdFs+HNDwxZkvGPxoSTmEJu18PiIk+c4S9KQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318346;
	bh=3bifmVZHCvcfF8TLwx2JzPQOawLbLVQDbCffqHaPcJk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xzzVMAeiEzz0Yw2pHQDp777zukdLyUnGx2pC7gr9z6JaGD49mMkfbwHpfHwbdxPDa
	 SKdtuxw9IwPwNrxASU9Oh96BjqoyJjLgi4mj4bARHX1VDB3rGJG/FWdA1lCXyDAasI
	 ZjVpPi9eM3IcbgzG1f/dG7qy7SYUjCJbuQwNx+MhqBW5Kz4oqVN3FuUrp43SDR2qfN
	 MFVVir4jt4MN+bjPaNlDIUPf3Uisj1PnCcp2YRHVNME/1RdakGcEP6eB4f8s5extPB
	 BRMvzUtlo4omhNKvjB+U56em8vkx9PX+3QYwaugSgGGD8onR+d5TKqwtRnfHAubAFA
	 KWtaTYV9ajAew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B8A985ED4;
	Thu,  3 Dec 2026 17:19:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 745472B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6514940B1F
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W0rzStcpfG18 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB6C140AE6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=iS0cYLD6
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EB6C140AE6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:02 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so75633f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318340; x=1796923140;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3bifmVZHCvcfF8TLwx2JzPQOawLbLVQDbCffqHaPcJk=;
 b=iS0cYLD6ozeh0JlJrPSJ7jISZkrUIPEppt9oUaLKUugFBif0Nw5nIXKrNlM6MaeUVf
 /q4RRfBxSQbnjrd2BhBv+oafiqVRbNA1Qs21sK3plZP25YfZqX6Kl3Ej0lTbKs2U6M4l
 BpJBWckFX/Ww5Z81DYnS1juMIKrkC9svfugqY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318340; x=1796923140;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3bifmVZHCvcfF8TLwx2JzPQOawLbLVQDbCffqHaPcJk=;
 b=HFgTGkhg9lBZbGY/Td0+f3LeQojVeI615n7gFMXUS/M375TqLuSVTdhjg1uotLI1M0
 Nk1LWMr4AzQvF2e1OaqEOemms00hWbu/jWk8ojoOSzoLsQ1Eh32L+SVPEJWyTW/Te5nJ
 y+s/7VnyCXRc/IvgY6Z2D9ZwMG3qX9CvGqdNNbmUYCAy5GemVf99o+EpMJ6QJxZlqO3N
 knzHUC5JKNIrkpSIjUPVodMhFbSndKaVPGf+nlV6OVhDMELYEfJO86FO4K3Rt5gltM8T
 Wu5htugO7fo3y3IrKEvCtirHhHp4AGyxgtMi7a0tI2G0Y4mPhEAuwC362xMPTjhvpji1
 QHvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGuAUZWnmNXWmJ8LypbyaU8zkKEAhI2DDix5IFmU1etNZ+S5BTyQPKrccEWC8zTfoijYs/jZ4M=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9UeBMpGcrWxuyxXN7GrNdBa8Z/aczPvlCvbe/hvFl3fKD0xclV
 xFPWM53gqEQ2P+oBcaKdoJ8beHeLIuymLDyqg23pcchoQhpIuRcRbhNuTC0gzcx/6TA=
X-Gm-Gg: AZFdTZdOyxTG7Sef5e0+hSuPC7qqi77rrkJYmkCA6+khPPTYN7x4tgCyIT5EPsFMnBr
 avipoYRmqiSyl48jviEvwR5ZLl6Wr3S7j0JeCxm06VIKDZ8y3D9E0ITGEI/zADPRM6WpL+zotZg
 +QKfKcxRwb6GBiSsI6FELSm7q2VzLiRsdf6awyx4N++suLneKdX5ShpC4Jz+YAG2+x4KqQnz7Rl
 pgGVQYaMkuyUi9YSkNaTTTO33ZnpI0DB+X/k6dgvWaxdd1vt7rHmmnr1sJteeiTAmWlUc3Hj2c2
 ug1bFq0CuBGW8IyPRU5hLrc0ULKCQ0iw5uV9giDXKzRDK6Hcnr7ytH5H9F4IN+w2prVh2JH7fQx
 zujwnDkdCH/gq8CQN+knKHEokcsGOZgG2cl6CYSLGBUxi/ndP2XUOFuI8GJRq4ZHwKZnPpcoqh2
 IPfljnnU1qm9MFFkslWBEImvceO3Da6yDuxNdAyJEGr2IlD5irVAaOVG3x/EcpOF9+0S3zHuSdd
 cvPCyRrFykGJ//aq6QD1rSNOMeMeJnb5qe6gIoiN7poW5Lm/2S4tLLnrmyDChmB5CytvbeG3lDu
 3B4GYMyJ2DDDX0rqjUKDfNU5BqBNuIhzo6ZcH76G3OMcI2t+JTdrM5+q92/qGew6PKFM5+fGbqH
 S/gcvLciCWKiWi9bwtD43luy/eM10f9LO/RZXsYeSmGfqdjl/DCv2Id3POrN5HDv5hfVIrO5D/X
 A7fD6ssKE3Z2SZ4l10oi4N9xkFzA==
X-Received: by 2002:a05:6000:4812:b0:4a7:9630:7b32 with SMTP id
 ffacd0b85a97d-4abb5518569mr81278403f8f.46.1796318340517; 
 Thu, 03 Dec 2026 09:19:00 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.18.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:00 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 David Lechner <dlechner@baylibre.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Subject: [PATCH v4 00/29] Add Engicam MicroGEA-STM32MP257D-RMM board support
Date: Thu,  3 Dec 2026 18:17:45 +0100
Message-ID: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Engicam MicroGEA-STM32MP257D-RMM
board, with its RGB and LVDS displays and the FWU A/B update.

The first patches pick the board devicetrees, merged for Linux v7.4,
from devicetree-rebasing. Then come the refactors moving the STM32MP2
environment and FWU support to the SoC code, and the board support.
The displays are described by the upstream overlays, which a new
option applies to the U-Boot devicetree at build time. The bootph-all
properties of the board have been sent to Linux [1].

Tested on the board, booting from the SD card and from the eMMC.

[1] https://lore.kernel.org/all/20261107141353.2228391-1-dario.binacchi@amarulasolutions.com/

Changes in v4:
- Select the LTDC kernel clock by default, as it is also needed by
  the DSI bridge
- Add Co-developed-by tag

Changes in v3:
- Add Reviewed-by tag
- Add Reviewed-by tag
- Add Reviewed-by tag
- Add Reviewed-by tag
- Select the pixel clock source only on st,stm32mp255-ltdc
- Add Reviewed-by tag
- Add Reviewed-by tag
- Add Reviewed-by tag
- Add Reviewed-by tag
- Add Reviewed-by tag
- Drop the patches applied to u-boot/main

Changes in v2:
- Add Reviewed-by tag
- Add Reviewed-by tag
- New patch
- Simplify the comments
- Apply the upstream display overlays to the U-Boot devicetree instead
  of describing the displays in the -u-boot.dtsi file
- Do not leave the LTDC RGB pins configured with the LVDS display
- Drop a redundant comment

Dario Binacchi (29):
  dt-bindings: arm: stm32: support Engicam MicroGEA-STM32MP257D-RMM
    board
  arm64: dts: st: add power-domains to sdmmc1 on stm32mp231
  arm64: dts: st: add power-domains to sdmmc1 on stm32mp251
  arm64: dts: st: add SDMMC2 support on stm32mp25
  arm64: dts: st: add CAN1 support on stm32mp25
  arm64: dts: st: add i2c1 pins for stm32mp25
  arm64: dts: st: add ltdc pins for stm32mp25
  arm64: dts: st: add can1 pins for stm32mp25
  arm64: dts: st: add pwm2/pwm4 pins for stm32mp25
  arm64: dts: st: add sai1 pins for stm32mp25
  arm64: dts: st: add sdmmc2 pins for stm32mp25
  arm64: dts: st: add spi1 pins for stm32mp25
  arm64: dts: st: add usart1 pins for stm32mp25
  arm64: dts: st: support Engicam MicroGEA-STM32MP257 SoM
  arm64: dts: st: support Engicam MicroGEA-STM32MP257D-RMM board
  arm64: dts: st: move Engicam MicroGEA-STM32MP257D-RMM display to an
    overlay
  arm64: dts: st: add Engicam MicroGEA-STM32MP257D-RMM LVDS display
    overlay
  arm: stm32mp: stm32mp2: move boot device environment helpers to SoC
    code
  splash: make splash_video_logo_load() available to boards
  arm: stm32mp: move FWU multi-bank support to SoC code
  configs: stm32mp25: move FWU A/B boot environment to common settings
  video: simple_panel: add Ampire AM-1280800W8TZQW-T00H panel
  video: stm32: ltdc: select the pixel clock source on STM32MP25
  boot: extension: allow longer overlay file names
  dts: support applying DT overlays to the control DT with OF_UPSTREAM
  board: engicam: stm32mp2: add MicroGEA-STM32MP257D-RMM board
  board: engicam: stm32mp2: add splash screen
  board: engicam: stm32mp2: support FWU A/B bank bootup
  board: engicam: stm32mp2: enable simple framebuffer for the splash
    screen

 ...m32mp257d-engicam-microgea-rmm-u-boot.dtsi |  38 ++
 arch/arm/mach-stm32mp/Kconfig.25x             |  17 +
 arch/arm/mach-stm32mp/Makefile                |   1 +
 .../arm/mach-stm32mp/fwu.c                    |   0
 arch/arm/mach-stm32mp/stm32mp2/Makefile       |   1 +
 arch/arm/mach-stm32mp/stm32mp2/env.c          |  82 +++++
 board/engicam/stm32mp2/Kconfig                |  12 +
 board/engicam/stm32mp2/MAINTAINERS            |   7 +
 board/engicam/stm32mp2/Makefile               |   7 +
 board/engicam/stm32mp2/microgea-stm32mp2.env  |  13 +
 board/engicam/stm32mp2/stm32mp2.c             | 340 ++++++++++++++++++
 board/st/common/Makefile                      |   1 -
 board/st/stm32mp2/stm32mp2.c                  |  71 +---
 common/splash.c                               |   4 +-
 configs/stm32mp25-microgea-rmm_defconfig      | 129 +++++++
 drivers/video/simple_panel.c                  |  19 +
 drivers/video/stm32/stm32_ltdc.c              |  52 +++
 dts/Kconfig                                   |  10 +
 dts/Makefile                                  |   2 +
 dts/upstream/Bindings/arm/stm32/stm32.yaml    |   7 +
 dts/upstream/src/arm64/st/stm32mp231.dtsi     |   1 +
 .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 328 +++++++++++++++++
 dts/upstream/src/arm64/st/stm32mp251.dtsi     |  17 +
 dts/upstream/src/arm64/st/stm32mp253.dtsi     |  16 +
 .../arm64/st/stm32mp257-engicam-microgea.dtsi |  63 ++++
 ...gea-rmm-overlay-am-1280800w8tzqw-t00h.dtso |  67 ++++
 ...icrogea-rmm-overlay-rk050hr345-ct106a.dtso |  68 ++++
 .../st/stm32mp257d-engicam-microgea-rmm.dts   | 275 ++++++++++++++
 include/configs/stm32mp25_common.h            |  20 ++
 include/configs/stm32mp25_st_common.h         |  15 -
 include/extension_board.h                     |   2 +-
 include/splash.h                              |   9 +
 scripts/Makefile.dts                          |   7 +
 33 files changed, 1611 insertions(+), 90 deletions(-)
 create mode 100644 arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
 rename board/st/common/stm32mp_fwu.c => arch/arm/mach-stm32mp/fwu.c (100%)
 create mode 100644 arch/arm/mach-stm32mp/stm32mp2/env.c
 create mode 100644 board/engicam/stm32mp2/Kconfig
 create mode 100644 board/engicam/stm32mp2/MAINTAINERS
 create mode 100644 board/engicam/stm32mp2/Makefile
 create mode 100644 board/engicam/stm32mp2/microgea-stm32mp2.env
 create mode 100644 board/engicam/stm32mp2/stm32mp2.c
 create mode 100644 configs/stm32mp25-microgea-rmm_defconfig
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257-engicam-microgea.dtsi
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h.dtso
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-rk050hr345-ct106a.dtso
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts

---
base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
branch: engicam-microgea-stm32mp257-rmm-v4

-- 
2.43.0

