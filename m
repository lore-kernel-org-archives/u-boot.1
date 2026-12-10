Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBB7606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=su8SgR7U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HY2aRYwA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A78981EE8;
	Thu, 10 Dec 2026 11:14:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UA3DyIvlf7UP; Thu, 10 Dec 2026 11:14:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0EB2681FCF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901269;
	b=mESyf6vEKmCj0JnazgDrvKHmTe45kgHxkRc4NWzF7v98JMs+MhSEQyDgdpiH1fI77cBe
	 5zEsV+++p7zio1ZkACVDEvDl8vO79mAU34xr59EPdOjarHDc0oj7+TLrW5CA4N4k+pUej
	 QU0LlWIaxoFMQu+6WwFLvWJJISw7+znCGukqX6yvK7hV/iHzeWYPiHOS60OWBYMUn5eif
	 uN9sigeltSLNcr/Gf7a3rPRJyxhiT1Q0UIZGbnpjKM/HpSKrYV+DGzmU1KawMxOjEd4yA
	 1fgkoLTUAp2lQK4MEazZzBYvfmQztDNWoyxW0AfSiUlZ/TEpS7PjvQ43HTckSkMkyDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/vdvxl+Eb2UtnJFvg68KLBoZzbH97MasnKSsaUoPH68=;
	b=FiUnz+XS+RTXt/9GNaaVJ8/3zCnU1zmc0DSPmujyG1UWETZ0aGdcWxCYh0xbOtbBMV4S
	 GdMdegUrI42SszY4AGFL+EE81mtGgsbxTf/N5Xq1H30se993fMPj6CxtTkibGPC4NOm/D
	 oLVcaTsYga7oNXI7fZy+Ij/+D6W3/rF+Qi9GzQJbbSFoNB1Lo3BP9m9oFs4W/DuzQTKGm
	 /VXTCekhpEagTqbP/gTzIdlWIjy4r8EdyKRLE+adLbulunvANqk/4X7SQpeo2tIowobQc
	 6JUO69c/jU7FDqs2xLYNcQSf36D6ErN8U14J2ArDvtogAUGIVcoSqst74evvOs9BPHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796901269;
	bh=/vdvxl+Eb2UtnJFvg68KLBoZzbH97MasnKSsaUoPH68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=su8SgR7UjhtkIWs+xIBGCyqsfYdm+9KRbEACdEDHIJtm3SiMChWjg143dvFnvCsVc
	 O/I4iEJlRbGkcBHICsl3enQeNCaE0l4JPOEjPy7mRqP6CZBDzNS+u+QMHE7+uTBhbQ
	 zwrdoHhgusIhMwBcM25J7PHAalpwYICMOQHyQ6vW0Z6kaUMRIxgUvlQpT64CkBCCGz
	 JBGtUttV/n/YESsqWIUniShk12wUuXHRhC96ALE06p4svNwKDjgSGf+Tn4RRIw7Z5U
	 ykpDw9oljnbxjXH4fnSxo0N/Mie/u+rnFmH0e8/Ratl+qD6v3dqulVPFMhJ+hb9Yp+
	 pS62+Gr8rOtGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0EB2681FCF;
	Thu, 10 Dec 2026 11:14:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3141C47A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 174E9400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xFHv3V5WN0xy for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:14:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EDA5540071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HY2aRYwA
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EDA5540071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:21 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so442080f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901260; x=1797506060;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/vdvxl+Eb2UtnJFvg68KLBoZzbH97MasnKSsaUoPH68=;
 b=HY2aRYwAiJH0FkGTbvajVsuU82zmGdUSi2aeb0avTQUYjlUnYIPD3rZua5rx6ysSN6
 48Wnx00703FR4aaFaZqctZoWOVjg0SjeV7SWynhaOR406QyIHUS2AVp/gveplQ4Ybubu
 KIKlYKDPguq7+F7EU7z/GD9c5nV3nBdJRCFM5Oz4ZsBKDQsFGiNyk9BlSVLuMuGZesWd
 rSvoixHMpxP/ZFHO7AimI0D/EDEdjxl/XVEMT6LnRU8b7bU2gdQ/ZMyMjvah0yQktbre
 4qU+zH3CRJ5MWtQk1kwq9S4O63U0zGrNVKZgTaxfF4VU4qSz1u1MZR3i9T5aH+YS7Pc7
 x5OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901260; x=1797506060;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/vdvxl+Eb2UtnJFvg68KLBoZzbH97MasnKSsaUoPH68=;
 b=aKuDRgNjfwosTqqCLpb81j6mwNOJc7LQq2IQGoxeZxeXxQ0J6SYlNPwVZFa2Q6UUaZ
 RUGL+RNoISrc7IuNSwdCExIh4VODJoDy/EN8jcTNH8wqTP8B0UnmyGk8FkymnVzXrNZi
 QZ+Ueq0ShsaYRZryAy/tUp5SJFeiO7P/k0kbw1S5yc3U1z9fpybPrFpsYF5YQjxLzB2B
 bUADs5EC+is9TV+nMklAdJ6soiSsequMRe5kYfvf79OvPXB0oYF+orHk79enMq8R+HZM
 FwSH9eOG71NpIpq+givnT0//xz8BaAlGTirI4IR334jtNuoZllMll2Q9YsgxmyFIsxkW
 B6zQ==
X-Gm-Message-State: AB4q+uElKjXVR7FWlihh1LUBSqAxOxSPpbq4w0oqmEmwGaFijvU4/wr5
 S9kINRV9dF2OuR5R7AvGsvV5CnVDuvOzWUPTToDzBBRyzg1aA9ZsxsYXj58ZBaSQuPo=
X-Gm-Gg: AZFdTZcKPqYdC0rb3H8hvXiWC0Esthn8INxX60Yn4GFlahEwp8WS/hUUS5jFU3oKA9/
 /G+jPZmHi2dduH24kqw/Pr1n9Sf2mS50+AKDz6y/iLdgeoLyio90G2jASFSl+cjRBbdNHvu0rWH
 kBvR0hadmMRFUNJgSLLKT+g0YHSr23gZB/PBdBsmD+iwLITQvdkLIA8ffS/ed4Y0NJyfqdJTK2d
 K3XlZdswO6S9dpDn1LrRm3Zmldjb2iMwQS92tZLgLUP2YkfU/1poOecnX1XC7YmtAiHOweOjtHv
 a/MvNEqN5x1q/obVjtBdhrbrb+OkSPurQuI024lEa3SB4aq9Q6Gjpaz+K1NgAb8lDmuDonHbejC
 6xvVg4mGQ5kA+tAOcQ3a6Z5PR3ATdwkgJmUMrSVxYLM4XiF9KGS3x+TJwyyhi25jM8qVwpa+/La
 mK1GxlRm9eo4XcAs2uIMQC0EKvqURnB1NX8VuPA3nbvdPsMJLJZaAF7/QmKvh6RJ1wlbFAXg+38
 CG48MKknU2mZGTq5vkFi34UfZMmZYl2hIZPUu1ZWsdKmeVs5Gay6ao05BXZyO6B/FrNWFkkkju+
 eZ31l5QNa36NHhwn01oWjjnANRoA5UUhgnYeimsXOBFOgDnA5SeaM86PywiOUJAXFvPqwMmx
X-Received: by 2002:a05:6000:2683:b0:4a5:33ad:8721 with SMTP id
 ffacd0b85a97d-4e03b49993fmr10395847f8f.0.1796901259714; 
 Thu, 10 Dec 2026 03:14:19 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm12676324f8f.52.2026.12.10.03.14.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:14:19 -0800 (PST)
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
Subject: [RFC PATCH v4 11/11] luckfox-pico: Add the Pico Mini A
Date: Thu, 10 Dec 2026 12:13:57 +0100
Message-ID: <12152e46889a028e65a0a8315ca50b110592fab3.1796900951.git.angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796900951.git.angelo.compagnucci@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Luckfox Pico Mini A is the Pico Mini B without the SPI NAND: the
BootROM loads the idbloader from the microSD card, and the SPL has to
load U-Boot from there too.

Add its devicetree, without the SPI flash controller, and defconfig,
loading U-Boot from the microSD card.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v4:
- New patch

 .../rv1103-luckfox-pico-mini-a-u-boot.dtsi    | 79 +++++++++++++++++++
 arch/arm/dts/rv1103-luckfox-pico-mini-a.dts   | 37 +++++++++
 board/luckfox/pico/MAINTAINERS                |  1 +
 configs/luckfox-pico-mini-a-rv1103_defconfig  | 65 +++++++++++++++
 doc/board/luckfox/luckfox-pico.rst            | 21 ++++-
 doc/board/rockchip/rockchip.rst               |  2 +
 6 files changed, 203 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/dts/rv1103-luckfox-pico-mini-a-u-boot.dtsi
 create mode 100644 arch/arm/dts/rv1103-luckfox-pico-mini-a.dts
 create mode 100644 configs/luckfox-pico-mini-a-rv1103_defconfig

diff --git a/arch/arm/dts/rv1103-luckfox-pico-mini-a-u-boot.dtsi b/arch/arm/dts/rv1103-luckfox-pico-mini-a-u-boot.dtsi
new file mode 100644
index 00000000000..8abb8b567f2
--- /dev/null
+++ b/arch/arm/dts/rv1103-luckfox-pico-mini-a-u-boot.dtsi
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0+
+// (C) Copyright 2026 Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+#include "rockchip-u-boot.dtsi"
+
+/ {
+	chosen {
+		u-boot,spl-boot-order = &sdmmc;
+	};
+};
+
+&xin24m {
+	bootph-all;
+};
+
+&grf {
+	bootph-all;
+};
+
+&cru {
+	bootph-all;
+};
+
+&pmuioc {
+	bootph-all;
+};
+
+&ioc {
+	bootph-all;
+};
+
+&pinctrl {
+	bootph-all;
+};
+
+&pcfg_pull_none {
+	bootph-all;
+};
+
+&pcfg_pull_up {
+	bootph-all;
+};
+
+&pcfg_pull_up_drv_level_2 {
+	bootph-all;
+};
+
+&gpio3 {
+	bootph-all;
+};
+
+&sdmmc {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&sdmmc0_clk {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&sdmmc0_cmd {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&sdmmc0_det {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&sdmmc0_bus4 {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&uart2m1_xfer {
+	bootph-all;
+};
diff --git a/arch/arm/dts/rv1103-luckfox-pico-mini-a.dts b/arch/arm/dts/rv1103-luckfox-pico-mini-a.dts
new file mode 100644
index 00000000000..1f966876d78
--- /dev/null
+++ b/arch/arm/dts/rv1103-luckfox-pico-mini-a.dts
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2023 Luckfox Electronics Co., Ltd
+ */
+
+/dts-v1/;
+
+#include "rv1103.dtsi"
+
+/ {
+	model = "Luckfox Pico Mini A";
+	compatible = "luckfox,pico-mini-a", "rockchip,rv1103";
+
+	aliases {
+		mmc0 = &sdmmc;
+	};
+
+	chosen {
+		stdout-path = "serial2:115200n8";
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	status = "okay";
+};
+
+&uart2 {
+	bootph-all;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
diff --git a/board/luckfox/pico/MAINTAINERS b/board/luckfox/pico/MAINTAINERS
index 3e523ea9968..5097cd82a5c 100644
--- a/board/luckfox/pico/MAINTAINERS
+++ b/board/luckfox/pico/MAINTAINERS
@@ -3,4 +3,5 @@ M:	Angelo Compagnucci <angelo.compagnucci@gmail.com>
 S:	Maintained
 F:	board/luckfox/pico
 F:	include/configs/luckfox_pico.h
+F:	configs/luckfox-pico-mini-a-rv1103_defconfig
 F:	configs/luckfox-pico-mini-b-rv1103_defconfig
diff --git a/configs/luckfox-pico-mini-a-rv1103_defconfig b/configs/luckfox-pico-mini-a-rv1103_defconfig
new file mode 100644
index 00000000000..7127a8f2409
--- /dev/null
+++ b/configs/luckfox-pico-mini-a-rv1103_defconfig
@@ -0,0 +1,65 @@
+CONFIG_ARM=y
+CONFIG_SKIP_LOWLEVEL_INIT=y
+CONFIG_COUNTER_FREQUENCY=24000000
+CONFIG_SYS_ARCH_TIMER=y
+CONFIG_ARCH_ROCKCHIP=y
+CONFIG_TEXT_BASE=0x00200000
+CONFIG_SYS_MALLOC_F_LEN=0x80000
+CONFIG_SPL_LIBCOMMON_SUPPORT=y
+CONFIG_SPL_LIBGENERIC_SUPPORT=y
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x00400000
+CONFIG_DEFAULT_DEVICE_TREE="rv1103-luckfox-pico-mini-a"
+CONFIG_ROCKCHIP_RV1106=y
+CONFIG_SPL_ROCKCHIP_COMMON_BOARD=y
+CONFIG_ROCKCHIP_EXTERNAL_TPL=y
+CONFIG_ROCKCHIP_MASKROM_IMAGE=y
+CONFIG_SPL_SERIAL=y
+CONFIG_TARGET_LUCKFOX_PICO_RV1103=y
+CONFIG_SPL_SYS_MALLOC_F_LEN=0x100000
+CONFIG_SYS_BOOTM_LEN=0x04000000
+CONFIG_SYS_LOAD_ADDR=0x00008000
+CONFIG_DEBUG_UART_BASE=0xff4c0000
+CONFIG_DEBUG_UART_CLOCK=24000000
+# CONFIG_DEBUG_UART_BOARD_INIT is not set
+CONFIG_DEBUG_UART=y
+CONFIG_FIT=y
+CONFIG_FIT_SIGNATURE=y
+CONFIG_FIT_CIPHER=y
+CONFIG_FIT_VERBOSE=y
+CONFIG_FIT_BEST_MATCH=y
+CONFIG_LEGACY_IMAGE_FORMAT=y
+CONFIG_BOOTDELAY=1
+# CONFIG_DISPLAY_CPUINFO is not set
+CONFIG_SPL_NO_BSS_LIMIT=y
+CONFIG_SPL_MMC=y
+CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_USE_SECTOR=y
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_MMC=y
+# CONFIG_CMD_SETEXPR is not set
+CONFIG_CMD_CACHE=y
+CONFIG_CMD_TIME=y
+CONFIG_SPL_OF_CONTROL=y
+CONFIG_ENV_RELOC_GD_ENV_ADDR=y
+CONFIG_NO_NET=y
+CONFIG_SPL_DM_SEQ_ALIAS=y
+CONFIG_SYSCON=y
+CONFIG_SPL_SYSCON=y
+CONFIG_CLK=y
+CONFIG_SPL_CLK=y
+CONFIG_ROCKCHIP_GPIO=y
+CONFIG_SYS_I2C_ROCKCHIP=y
+CONFIG_MMC_DW=y
+CONFIG_MMC_DW_ROCKCHIP=y
+CONFIG_PINCTRL=y
+CONFIG_SPL_PINCTRL=y
+CONFIG_DM_REGULATOR_FIXED=y
+CONFIG_DEBUG_UART_SHIFT=2
+CONFIG_SYS_NS16550_MEM32=y
+CONFIG_SYSRESET=y
+# CONFIG_RSA is not set
+# CONFIG_SPL_SHA1 is not set
+# CONFIG_SPL_SHA256 is not set
+CONFIG_LZMA=y
+CONFIG_ERRNO_STR=y
diff --git a/doc/board/luckfox/luckfox-pico.rst b/doc/board/luckfox/luckfox-pico.rst
index a971ee67e0b..a01545a9a21 100644
--- a/doc/board/luckfox/luckfox-pico.rst
+++ b/doc/board/luckfox/luckfox-pico.rst
@@ -3,8 +3,9 @@
 Luckfox Pico boards
 ===================
 
-U-Boot for the Luckfox Pico series of RV1103/RV1106 boards. Only the
-Pico Mini B (RV1103, 64MB DDR2, 128MB SPI NAND) is supported so far.
+U-Boot for the Luckfox Pico series of RV1103/RV1106 boards. The Pico
+Mini B (RV1103, 64MB DDR2, 128MB SPI NAND) and the Pico Mini A (the
+same board without the SPI NAND) are supported so far.
 
 Quick Start
 -----------
@@ -69,3 +70,19 @@ Rockchip usbplug and write the images:
    $ ./tools/upgrade_tool wl 0xa00 u-boot.img
 
 Power cycle the board and U-Boot output appears on UART2 (115200,8N1).
+
+Pico Mini A
+-----------
+
+The Pico Mini A has no SPI NAND: the BootROM loads U-Boot from the
+microSD card.
+
+.. code-block:: bash
+
+   $ export CROSS_COMPILE=arm-linux-gnueabihf-
+   $ export ROCKCHIP_TPL=<path-to-rkbin>/bin/rv11/rv1106_ddr_924MHz_v1.15.bin
+   $ make luckfox-pico-mini-a-rv1103_defconfig
+   $ make
+   $ dd if=u-boot-rockchip.bin of=/dev/sdX seek=64 conv=fsync
+
+where /dev/sdX is the microSD card.
diff --git a/doc/board/rockchip/rockchip.rst b/doc/board/rockchip/rockchip.rst
index 83eadadfae1..77ab8c64751 100644
--- a/doc/board/rockchip/rockchip.rst
+++ b/doc/board/rockchip/rockchip.rst
@@ -188,6 +188,8 @@ List of mainline supported Rockchip boards:
      - Yanyi Tech CoolPi CM5 GenBook (coolpi-cm5-genbook-rk3588)
 
 * rv1103
+     - Luckfox Pico Mini A (luckfox-pico-mini-a-rv1103), see
+       :doc:`../luckfox/luckfox-pico`
      - Luckfox Pico Mini B (luckfox-pico-mini-b-rv1103), see
        :doc:`../luckfox/luckfox-pico`
 
-- 
2.53.0

