Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7252B606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rz8VGfWM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBeivYxD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 41CED40B07;
	Thu, 10 Dec 2026 11:14:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cCxcUpiy_zKd; Thu, 10 Dec 2026 11:14:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3093A409A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901246;
	b=Tk+/HdbMwuaNEPUlOyha6OeAwv91yXctagOILCZepJvOKTL0dYm0T23QC6A6M5Ej4Edt
	 cqg/9e/kCSF9GfGWAnk8qBFjisQKQ8nd+RWmDJFotpFQTvrW4jO25SnG95OrYjO22eEZF
	 tW9gKnWm4ZM+HeIrJGe8+4FIaUmrz5NNmDLr0hfZl32rIHKKgKzSNeMvGZcwMHRWhf4lA
	 1/nvl1XtvfBLzi7E9M+IU2NubVTZPtDOI4U3lk6+QTird/CE2TS60NdRZM81N849HNUVz
	 1rfjoiNOU3rLxpzP+gVUYIcNZKqkBYSzo/f+Ry5D76aOr+2N9mSVjjRtqVHMRN0K0zA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901246;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WUpoXBNdVCxLmMgJCFhgrsi/3vWJFZibUN1bAats2pk=;
	b=IvwzxVYimjbq+TdYQuQ5Qt7A4q//+yftR8CSrbt39Yt6hf0UXYbHbfAwQvykFe/mYFkh
	 4C8Tzrk7TV6gsULRJZC3hVmQlZ+5l7G31d6sVSshY7u6hebMd6XAGeQbTdRc1JCHSkbuy
	 FSimnUeDLUd/nf5D3XTYJJxmYyNWrzDVKvrvVO7O5wvRRhnIxxynzoDBIDn9SwOdZfwOh
	 3l1SuB2IroE8ERVpbys4cQ+Ae78Z02IIqAirf/fBNWuuu4pJHt06hIXZhUrNmLf+fJpSu
	 lW6Hjg3c60g8yPt3TGfUwOSaUUJokHAbaCzvi5CIPd+Kxw/Ipd0OkwMg2ggHpUfU5Vw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBeivYxD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796901246;
	bh=WUpoXBNdVCxLmMgJCFhgrsi/3vWJFZibUN1bAats2pk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Rz8VGfWMG5L6TiGE49WxCc4aiQNYh5G+LDnUsKKn9akc1LOHJQjAcsYSyYf+zYwdU
	 oTuuNKqpM2v/9r/XQCg4ygTJ/WJARmhD+ZO2Uipql6jfQ4HC3T677Up4YCt1pDH79x
	 T7xsj+dlfmJ5Bvr1qObYCoWbhe0uKMA04kXZk/wcV+rQ8otuHO7cw42PqAQKOiWxRl
	 Zg3laKTe1m+0bKZOrHMldOg27YOOVM3O8tqqF185M0U/Uf4aZNtEGrpsl4Z9sqgnki
	 v1kVZJzeWUgPgQTTzmpwLnQ6CJhy3PyWdbFG85A1STRrLeuYS1wW45YlJ/jURicN1s
	 RIJSv6zS7pYmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3093A409A4;
	Thu, 10 Dec 2026 11:14:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9233C372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6385C40B07
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lPvTUAgBlAei for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:14:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 243EF409A4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=OBeivYxD
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 243EF409A4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:01 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so1403474f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901240; x=1797506040;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WUpoXBNdVCxLmMgJCFhgrsi/3vWJFZibUN1bAats2pk=;
 b=OBeivYxDNRvHX/szNYKysHwH5VbhT9htr9tiIN8A3DVW7I9/TrCRkcMhA76/wjdPEo
 D2lufQ1gHE92iUhIhWOFIIL6cutV1n6urnsI5myezISj9qjnaElAuvipl2Ehet4EnXWL
 u5bvg5gQO96LPWX+VEIPTTonOUmH1JYkVqAOLZotvL8u0P2edYZbbDzBabuGWX78KFM9
 IjJ8E00GKK1pX4L5AgD4t+GdevMo580I07g/53y8NsBcABgpJxkdVvsr2M2BCo63uiu5
 socKEqqokZvSzQzkKW3vm/A6dcelSV6n8RkegNYBbfCWthw0WVFWD3Zy6hvjVbHAn1FV
 TSgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901240; x=1797506040;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WUpoXBNdVCxLmMgJCFhgrsi/3vWJFZibUN1bAats2pk=;
 b=FHwiN3Ec10I39InqeDMBFO+a4BpMbwsuH6oUd4RY/0kDtOGSbwpVQ4MERqyokfhdj+
 gfw2iJHGh+40ahLenb/K7iLRKsGO2M1ceOHeN3lqaZMxdsg1WJ0ziGrXzg1At2gBU38V
 Q/mCFlQ3pKg8IDNUkyMxt1XMmhF1r3fYrZoGqBKHsYjAlOovpdSoBSUoLj5ZzvMoL/N/
 R440/07Ao3TuYa6/09z8qkWPZxrhGj3EOXxbpQhZIQaxa3z/CvDXxnYaAWiCLiviji75
 zUbSI48CGgfwQu8WSMb/8y3j++E6URMVqA1lKzbWTEXti/0p+4O2lc1ZnfB69LYDKolf
 JAHg==
X-Gm-Message-State: AB4q+uHlz+CbuaN30lhnk5T6Xynr8W+h2tzdCmWB1uUeG0+q65Z88d+Z
 x/7mwaWiJeMHr65e1mfh/AUhWZvpmm7+F7Ypw4S4qBOpu44FIh2diR5Rk3zAJVyon0Y=
X-Gm-Gg: AZFdTZftt4yfJXavMmmXXDEaB9Rv9QtaDFtDFbqcDESPq94yrOxWWmSmuwByBlmm5lE
 8XD7l6tl33779oE7kkIsC0UvrJtPJur3iKWUdB2WzbT3wDjBbz8JzIXAUTCliVfwuL0MII+5h6z
 jU/a96KWtvJkHX8JgZeg9zIvZyrpPXDBOqHPtce631cqbmugrs48XC8wwgMrd2s+ySW7EjP7Kx/
 i9RFNYc0Se1VRuGLwTy3MeMKQeGRNyFuhAST9OQqUk/ykVNIGOPSoU9rrqUc1yfUdryXTPJzAIg
 m9xB0py0y8alE0OHyin/r5oHa/vbR+dIqopzfVwurhTvcqaZQ1g8W+I4pHsjDvms2AsyLiFcBa6
 NFNSdGK7ojgIp/CsQTaCHV1H9mADDbieenw1BOYtSGfXqXwOXVOB7mbWtPCK9G6vrrkiLQg9HqS
 B4wxD5PTLiASIxCJZ/qHirRdOF8isRwk+nDsFrQs6aNF0K0say2JB5YDChNDEq17zXMfN3fsCSr
 qFWzYwvdXPmI+vdsvmY34r1XcSPQp7Mz21ypUR5Z9IZbFtVPSmZEmWFsjPjpOjfLlG+Umn1VUYB
 4hlLmqkN/2tVkevXKbtg0NwBnxtBkvlkarQy+I2JtnjgyUVVJ7zE
X-Received: by 2002:a05:6000:2483:b0:4a6:bc53:2478 with SMTP id
 ffacd0b85a97d-4e048797f5emr9178339f8f.13.1796901239687; 
 Thu, 10 Dec 2026 03:13:59 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm12676324f8f.52.2026.12.10.03.13.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:13:59 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Simon Glass <sjg@chromium.org>, Fabio Estevam <festevam@gmail.com>,
 Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [RFC PATCH v4 00/11] rockchip: Add support for the RV1106 and RV1103
Date: Thu, 10 Dec 2026 12:13:46 +0100
Message-ID: <cover.1796900951.git.angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Rockchip RV1106 and its RV1103
package variant, and for the Luckfox Pico Mini A and B boards.

It is the RV1106/RV1103 part of the v3 series from Simon Glass [1].

It applies on main. From the RV1103B part of the same series, it only
keeps the two SPI NAND patches from Fabio Estevam, which the SPL of the
Pico Mini B needs to load U-Boot from the SPI NAND.

I added two patches for the Luckfox boards:

- the SPL of the Pico Mini B could not load U-Boot from the SPI NAND,
  as the clock and pin controllers were missing from its devicetree
- the Pico Mini A, the Pico Mini B without the SPI NAND, booting from
  the microSD card

It is an RFC, as the RV1106 devicetrees are local copies from the
Rockchip vendor tree. The Linux devicetrees from Simon are still under
review, and the Rockchip platform only takes boards using dts/upstream.

To get closer to them, the clock driver and the devicetrees now use the
rockchip,rv1106-cru.h clock binding merged in Linux, from
dts/upstream, instead of the vendor one: all the clock IDs differ
between the two. I checked that every clock reference in the
devicetrees of both boards names the same clock as before. The reset
binding is not in Linux yet, so the SARADC and watchdog nodes lose
their resets property, which both U-Boot drivers can do without.

Tested on a Luckfox Pico Mini B with this series on v2027.01-rc4: U-Boot
boots from the SPI NAND and loads Linux, with a writable UBIFS root. The
Pico Mini A defconfig was tested on a Pico Mini B with an erased SPI
NAND, which then boots from the microSD card and loads Linux, with a
writable ext4 root.

[1] https://patchwork.ozlabs.org/project/uboot/cover/20260707153135.2048115-1-sjg@chromium.org/

Changes in v4:
- Drop the RV1103B and Omega4 patches, keep the two SPI NAND patches
- Use the clock binding merged in Linux instead of the vendor one
- Add "luckfox-pico: Fix booting from the SPI NAND"
- Add "luckfox-pico: Add the Pico Mini A"
- Rebase on main

Angelo Compagnucci (2):
  luckfox-pico: Fix booting from the SPI NAND
  luckfox-pico: Add the Pico Mini A

Fabio Estevam (2):
  rockchip: spl-boot-order: Add SPI NAND support
  spl: Add SPI NAND support via MTD in SPL

Simon Glass (7):
  tools: rkcommon: Add RV1106 support
  pinctrl: rockchip: Add RV1106 support
  ARM: dts: Add the RV1103/RV1106 devicetree files
  clk: rockchip: Add RV1106 clock driver
  rockchip: rv1106: Add SoC support
  luckfox-pico: Add the initial support
  rockchip: Support legacy images when booting from RAM

 .../rv1103-luckfox-pico-mini-a-u-boot.dtsi    |   79 +
 arch/arm/dts/rv1103-luckfox-pico-mini-a.dts   |   37 +
 .../rv1103-luckfox-pico-mini-b-u-boot.dtsi    |   65 +
 arch/arm/dts/rv1103-luckfox-pico-mini-b.dts   |   85 ++
 arch/arm/dts/rv1103.dtsi                      |   16 +
 arch/arm/dts/rv1106-pinctrl.dtsi              | 1102 ++++++++++++++
 arch/arm/dts/rv1106-u-boot.dtsi               |    4 +
 arch/arm/dts/rv1106.dtsi                      |  326 ++++
 .../include/asm/arch-rockchip/cru_rv1106.h    |  305 ++++
 arch/arm/include/asm/arch-rv1106/boot0.h      |   11 +
 arch/arm/mach-rockchip/Kconfig                |   15 +
 arch/arm/mach-rockchip/Makefile               |    1 +
 arch/arm/mach-rockchip/rv1106/Kconfig         |   28 +
 arch/arm/mach-rockchip/rv1106/Makefile        |   12 +
 arch/arm/mach-rockchip/rv1106/clk_rv1106.c    |   31 +
 arch/arm/mach-rockchip/rv1106/rv1106.c        |  118 ++
 arch/arm/mach-rockchip/rv1106/syscon_rv1106.c |   19 +
 arch/arm/mach-rockchip/spl-boot-order.c       |   12 +-
 arch/arm/mach-rockchip/spl.c                  |   53 +-
 board/luckfox/pico/Kconfig                    |   12 +
 board/luckfox/pico/MAINTAINERS                |    7 +
 board/luckfox/pico/Makefile                   |    7 +
 board/luckfox/pico/pico.c                     |   19 +
 board/luckfox/pico/pico.env                   |    4 +
 common/spl/Kconfig                            |   10 +-
 common/spl/Makefile                           |    1 +
 common/spl/spl_spi_nand.c                     |   82 +
 configs/luckfox-pico-mini-a-rv1103_defconfig  |   65 +
 configs/luckfox-pico-mini-b-rv1103_defconfig  |   79 +
 doc/board/index.rst                           |    1 +
 doc/board/luckfox/index.rst                   |    9 +
 doc/board/luckfox/luckfox-pico.rst            |   88 ++
 doc/board/rockchip/rockchip.rst               |    6 +
 drivers/clk/rockchip/Makefile                 |    1 +
 drivers/clk/rockchip/clk_rv1106.c             | 1319 +++++++++++++++++
 drivers/mtd/Makefile                          |    1 +
 drivers/mtd/nand/Makefile                     |   13 +-
 drivers/pinctrl/rockchip/Makefile             |    1 +
 drivers/pinctrl/rockchip/pinctrl-rv1106.c     |  320 ++++
 include/configs/luckfox_pico.h                |   11 +
 include/configs/rv1106_common.h               |   13 +
 tools/rkcommon.c                              |    1 +
 42 files changed, 4367 insertions(+), 22 deletions(-)
 create mode 100644 arch/arm/dts/rv1103-luckfox-pico-mini-a-u-boot.dtsi
 create mode 100644 arch/arm/dts/rv1103-luckfox-pico-mini-a.dts
 create mode 100644 arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi
 create mode 100644 arch/arm/dts/rv1103-luckfox-pico-mini-b.dts
 create mode 100644 arch/arm/dts/rv1103.dtsi
 create mode 100644 arch/arm/dts/rv1106-pinctrl.dtsi
 create mode 100644 arch/arm/dts/rv1106-u-boot.dtsi
 create mode 100644 arch/arm/dts/rv1106.dtsi
 create mode 100644 arch/arm/include/asm/arch-rockchip/cru_rv1106.h
 create mode 100644 arch/arm/include/asm/arch-rv1106/boot0.h
 create mode 100644 arch/arm/mach-rockchip/rv1106/Kconfig
 create mode 100644 arch/arm/mach-rockchip/rv1106/Makefile
 create mode 100644 arch/arm/mach-rockchip/rv1106/clk_rv1106.c
 create mode 100644 arch/arm/mach-rockchip/rv1106/rv1106.c
 create mode 100644 arch/arm/mach-rockchip/rv1106/syscon_rv1106.c
 create mode 100644 board/luckfox/pico/Kconfig
 create mode 100644 board/luckfox/pico/MAINTAINERS
 create mode 100644 board/luckfox/pico/Makefile
 create mode 100644 board/luckfox/pico/pico.c
 create mode 100644 board/luckfox/pico/pico.env
 create mode 100644 common/spl/spl_spi_nand.c
 create mode 100644 configs/luckfox-pico-mini-a-rv1103_defconfig
 create mode 100644 configs/luckfox-pico-mini-b-rv1103_defconfig
 create mode 100644 doc/board/luckfox/index.rst
 create mode 100644 doc/board/luckfox/luckfox-pico.rst
 create mode 100644 drivers/clk/rockchip/clk_rv1106.c
 create mode 100644 drivers/pinctrl/rockchip/pinctrl-rv1106.c
 create mode 100644 include/configs/luckfox_pico.h
 create mode 100644 include/configs/rv1106_common.h

-- 
2.53.0

