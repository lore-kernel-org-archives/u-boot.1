Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66A2606A333
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KDnSxSE/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HZSu0OE1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7DB540D7F;
	Thu,  3 Dec 2026 23:27:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SbkgP5J3ZpTF; Thu,  3 Dec 2026 23:27:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3526A40D9A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796340434;
	b=lqVzbN2vYIXIj8gF51E+/zF7PXRgwMquPBe9aUayHhwFuoXuMhdfvC2+6cYL31QcCAdh
	 8TmnWNPc8qJH+rf0g95vebjGkpPaeVax4jhA7PQfGuEK04I1P8YUamL6rsi14DgKCwFns
	 uw9y+k7LyHLaFGIDPHOfVKJmh8JM3NnuJnUAbkl2OU1XbQlVvfmbQi5ghty7/EkkmfHs3
	 y0U6wxzJFs+0WZaRG0I6YGPFT+Q6eRRfYabwXisi9J0qCv5zHv8nKdfDVFFOUQftu2bEM
	 u0hid12LPflndCT2eEOtmUJ6CXEqfOBwACyyfWsY2JQrZWdJXBNG6u2CdC+s1kNIDrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796340434;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jQlQIOR/DBiEboGc6I9AKcSH4RYnZnp0eSVEV+q3w2I=;
	b=cmNiKBfV7/K9VJsD2cmWLeMo5Do5Evj9tXBMGQygY/jZPfAFNaKjC3iOA00hFTcXwMQQ
	 Q0TX9600SPGIbfKjekx+kGblpqs1P6a3ZR9c3t8ma/0ESqVJCTbTgp49fIpWU88jJEYr4
	 ZMtOtArFF5mL62cdpW8CF48ZfVmPkRlrRTF0ydQSFR7y/GI86r9H/00j3e8cqVrB7euG1
	 3gksW8VRymwZiVJ8byuZTHdySM8D0JFxEJtBptDxpTkXADCIXIk62GHAiLWRoVTo/1f1j
	 UgPzr2m0DSKV2iNmfcVovUtlslk8WIp9pKmJ1wtbZfs8KaRf+dlA1FTmssTtcGdcBXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796340434;
	bh=jQlQIOR/DBiEboGc6I9AKcSH4RYnZnp0eSVEV+q3w2I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KDnSxSE/w4txzJZGxok1EIhYFUNJErx8759DS2fAzXtma3lBpyLAPBdTuE7ImztF/
	 e6JRO0Z4XYWIKxMRvwaroVmUwqesrO+9VSijbfBwqTETdT6YJhVYTcYsB8LFRyTtPN
	 Ny+/X/a4c94BLb2zk5wT0rlb8PKpeQLVbO+9lpYl1fJSV0YGYbZUGVtu4Czs522utW
	 DsITlEn75GN09AHw+0GmVgGV+oNyHqJxtHM0NJeTyWu/jxo9xBAVip541piqjEAY/L
	 ClAGHla0VVJycs/9plHwQwYOi2V7bSIuyMQXP5qjQQDi5SD4W86T+KldYQbFnFmoxv
	 JYhJJGTAYFANw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3526A40D9A;
	Thu,  3 Dec 2026 23:27:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FED12C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 16244616CB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id APHuOJ4zMnqn for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:27:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 02CDA616FA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=HZSu0OE1
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 02CDA616FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:05 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-70059e4dab6so167257eaf.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796340424; x=1796945224;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jQlQIOR/DBiEboGc6I9AKcSH4RYnZnp0eSVEV+q3w2I=;
 b=HZSu0OE1K+Qm750TqUzOmnPD9jmKOdv3B/hRy+tbBfwlYtb4MSYk/2VbA0fo58TEIF
 N/Gb7sTrH5RNYoMG9LDb6CRXuBXE6RQWTBywcBPmRhh4GPWYUIExNxGFAI0jRDfWjSJA
 yZTWybeAyZJBOUA9/QV9SgGmhQqHcOyfJHAVU5oSkaiQ7uiXwgVByniSnUh4h2oZmQ5S
 N34vTTwhVo1xuzWP2QPY+uSquqy9/6TaRuIjDe0B4nS2EQXdKY28yNSA4cPKJod790JM
 jcSNUE+NIn+C/IqgPruuSwnEmkuooNojIFmqHVeZsrfkQT6CulQ5omtr+rZlL73FLlsE
 OnMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340424; x=1796945224;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jQlQIOR/DBiEboGc6I9AKcSH4RYnZnp0eSVEV+q3w2I=;
 b=aP5K+CYIQYYVd2dsOOLDOuZVa9ZJMSvibTOfNvZh9pCMRc82UaaLCplu3e8gZDBrpV
 fIGLJsycDU/1V3QGOjTHzdwDdiJ1Nj4bn8YNU8qhlSHaMWbdRpvOgRTlEAhcIB52so7t
 7z5ujTP7JGmclphEHhsymrgbTJujR5XFLiNjUzBokZgprx/WCw6+F24uiKL6ArFLZrfy
 8Pea2l2kRk0R+/wkj0Q+4BNlAI8FyWoFu/iE28iBN+/L2W+CBXak1CtVtlGFxxL7pCsS
 iKju1EYh4cciv+CPhR29BjItqVNJi6ZKrLbuOIbykp9igNwCIvpaKn2uvEpXko9scZ53
 5x9Q==
X-Gm-Message-State: APuU4Z8AK4z3yJZpx8lruObfX8FZExJdW4JQX21DRHLZVJrd4/lh7RVy
 uABlpnZFSJJWYlpr75Yd5U1BiqN3hyOihtHeou6eM6WqPZqkbPyn804FWqH2UlVsFiw=
X-Gm-Gg: AZFdTZfwZb6c+ctk8SqwHYT5J4RxwVF/OD6tRbtnaGIIheKQ/X/WOk1DovWh5bCWE7J
 Jc5XTwOwyifE/y3hkTTUM6HCX4c8VgwmeqHBbLxSkhoIaBkGFltcPoNfFYcKAgonxH7iM0LgGad
 A93ESujevdqD1UBaPzdzDBnS5Px05T5aBYUOzRveJRf3khZajsQZ5mHF6YwYjKvJWb4qw8AHzRS
 VWLlrD6ATjxnzxdRkLx4KhSXLdE5H1GPT8TYka4YdnMM5+/dre62ym5spriffRMM6Xw/mRLL1K8
 81CAeH+rqupTO0XaqOlF+TVb3c3tuJtWYyKtdXdwAWxkr+oLC3a2kuJlSWymt8eWheYl+GxYFrP
 GfvrYmDmiNdnf/OFmTygNaGgJIsjLTK9zJB7vve1IsFJBYBLS34LYBvWy0/GeE7bk0I4y9HZZqL
 l2djIUHXQDS1yxvVdKjQ1sEEAQbuc+2GjB/wf30xRh25mgNwVfmg7HyNPNma5gT4azFPcLKQbJX
 gYn0BpUOLDkT1ELnfpYck76r9J5Kw+5kLF+dijgPNTkeBrbUyZS5dGHO/LDpAsKwguqGMxJ9Q1s
 G7PraEr0id3uiH7OatXEV3ywXq2rg3JY5w==
X-Received: by 2002:a05:6820:1517:b0:71b:7f39:9a2f with SMTP id
 006d021491bc7-71bf208f4bbmr173841eaf.63.1796340424149; 
 Thu, 03 Dec 2026 15:27:04 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm483765a34.2.2026.12.03.15.27.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:27:03 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:26:07 -0600
Subject: [PATCH v2 6/7] board: mediatek: turn the Genio 510/700 download
 agents into fragments
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-one-defconfig-per-soc-v2-6-b172a2eab274@baylibre.com>
References: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
In-Reply-To: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
To: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 Julien Masson <jmasson@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=11803;
 i=dlechner@baylibre.com; h=from:subject:message-id;
 bh=zK0tOIGUvqnZu88ZUGTLPFf/hkPFCZpLZuhdLdPAinc=;
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEfqvChp12urqQsGFfgIusRnuP1vgSPrWpo1qj
 /iR8atx2wGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxH6rxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/ABqIH/jLCoPwWLtr3jtKxb4qA7ZNQQ5vWiY56g0Dgaz3
 SMgm7NOh6F9EZLY9r4xwEpnMVQpHcrY7bx5CX6kSN4feSGnYKMs6bIcPRHOL+4d23J3gCzX3N6L
 KzudL+2BAhPOmitww/n9X0Mlh0fjU/klNE8qW9VlFyufq3apPffVv8lx9C/BcD4iSSmf/z3xVPP
 oOWkm17w75x6iqSifcAF62+XChvkRsWW13TkZFUMtcaqRVmrdaEE+NahH4c+fC+IYa5hyng9vdZ
 l59ugVuhMnkdMpZLG4AfsayCF4+/Vr4FYe1QOg8CQRbc9sQCOyQTU+78L0U/lFNJZ0NzCGPfEA4
 Wa3g=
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the four Genio 510 and 700 download agent defconfigs with two
configuration fragments, mt8188-genio-da-spl.config and
mt8188-genio-da-uboot.config, which are merged on top of the board
defconfig.

The download agent defconfigs only combined a board defconfig with a
shared fragment, so each download agent mode needed one more defconfig
per board. Fragments passed to make are looked up under board/ and do
not support #include, so move them to board/mediatek/ and fold the
shared USB settings into each one.

A fragment is merged onto the already resolved board .config, so
options that the board gets indirectly (mostly through BOOTSTD_FULL)
stay enabled when the fragment disables what they depend on. Disable
them explicitly in the U-Boot download agent fragment to keep it small.

The SPL fragment no longer sets SPL_MMC_WRITE, which
SPL_FASTBOOT_FLASH_MMC selects, or SPL_FASTBOOT_FLASH_MMC_DEV=0, which
is the default. U-Boot proper in the SPL download agent build no longer
gets DM_USB_GADGET or MTU3 gadget mode, since fastboot runs in SPL there.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 board/mediatek/MAINTAINERS                         |  1 +
 .../mediatek/mt8188-genio-da-spl.config            | 16 +++--
 board/mediatek/mt8188-genio-da-uboot.config        | 72 ++++++++++++++++++++++
 configs/mt8370-genio-da-uboot-fastboot.config      | 29 ---------
 configs/mt8370-genio-da.config                     | 12 ----
 configs/mt8370_genio_510_evk_da_spl_defconfig      |  2 -
 configs/mt8370_genio_510_evk_da_uboot_defconfig    |  2 -
 configs/mt8390_genio_700_evk_da_spl_defconfig      |  2 -
 configs/mt8390_genio_700_evk_da_uboot_defconfig    |  2 -
 doc/board/mediatek/mt8188-genio-evk.rst            | 17 ++---
 10 files changed, 95 insertions(+), 60 deletions(-)

diff --git a/board/mediatek/MAINTAINERS b/board/mediatek/MAINTAINERS
index 5c2f5e7852e..c0ca788555e 100644
--- a/board/mediatek/MAINTAINERS
+++ b/board/mediatek/MAINTAINERS
@@ -38,6 +38,7 @@ F:	arch/arm/dts/mt8370*
 F:	arch/arm/dts/mt8390*
 F:	arch/arm/dts/mtk-genio*
 F:	board/mediatek/genio-boot-images.config
+F:	board/mediatek/mt8188-genio-*
 F:	configs/mt8188.config
 F:	configs/mt8370*
 F:	configs/mt8390*
diff --git a/configs/mt8370-genio-da-spl-fastboot.config b/board/mediatek/mt8188-genio-da-spl.config
similarity index 59%
rename from configs/mt8370-genio-da-spl-fastboot.config
rename to board/mediatek/mt8188-genio-da-spl.config
index a1c7d8d3d8e..5d9acffefc0 100644
--- a/configs/mt8370-genio-da-spl-fastboot.config
+++ b/board/mediatek/mt8188-genio-da-spl.config
@@ -1,5 +1,15 @@
-#include <configs/mt8370-genio-da.config>
-
+# Build the Genio 510 and 700 EVK BootROM download agent, which runs USB
+# fastboot in SPL to provision the eMMC. Use with the board defconfig, for
+# example:
+#   make mt8390_genio_700_evk_defconfig mt8188-genio-da-spl.config
+CONFIG_SUPPORT_EMMC_BOOT=y
+CONFIG_PHY_MTK_TPHY=y
+CONFIG_USB=y
+CONFIG_USB_GADGET=y
+CONFIG_USB_GADGET_VENDOR_NUM=0x0e8d
+CONFIG_USB_GADGET_PRODUCT_NUM=0x201c
+CONFIG_FASTBOOT_BUF_ADDR=0x65000000
+CONFIG_FASTBOOT_BUF_SIZE=0x15000000
 CONFIG_SPL_MTK_BROM_DOWNLOAD_AGENT_FASTBOOT=y
 # Sparse writes need an 8 MiB DMA buffer in addition to the fastboot state.
 CONFIG_SPL_SYS_MALLOC_SIZE=0x1000000
@@ -8,7 +18,6 @@ CONFIG_SYS_MALLOC_LEN=0x1000000
 # Resume from the user-area FIT after fastboot continue.
 CONFIG_SUPPORT_EMMC_BOOT_OVERRIDE_PART_CONFIG=y
 CONFIG_SYS_MMCSD_RAW_MODE_EMMC_BOOT_PARTITION=0
-CONFIG_SPL_MMC_WRITE=y
 CONFIG_SPL_PHY=y
 CONFIG_SPL_DM_USB_GADGET=y
 CONFIG_SPL_USB_GADGET=y
@@ -16,6 +25,5 @@ CONFIG_SPL_USB_MTU3=y
 CONFIG_SPL_FASTBOOT=y
 CONFIG_SPL_FASTBOOT_REBOOT=y
 CONFIG_SPL_FASTBOOT_FLASH_MMC=y
-CONFIG_SPL_FASTBOOT_FLASH_MMC_DEV=0
 CONFIG_SPL_FASTBOOT_MMC_BOOT_SUPPORT=y
 CONFIG_SPL_FASTBOOT_MMC_USER_SUPPORT=y
diff --git a/board/mediatek/mt8188-genio-da-uboot.config b/board/mediatek/mt8188-genio-da-uboot.config
new file mode 100644
index 00000000000..be8adfe4a7d
--- /dev/null
+++ b/board/mediatek/mt8188-genio-da-uboot.config
@@ -0,0 +1,72 @@
+# Build the Genio 510 and 700 EVK BootROM download agent, which runs USB
+# fastboot in U-Boot proper to provision the eMMC. Use with the board
+# defconfig, for example:
+#   make mt8390_genio_700_evk_defconfig mt8188-genio-da-uboot.config
+CONFIG_SUPPORT_EMMC_BOOT=y
+CONFIG_PHY=y
+CONFIG_PHY_MTK_TPHY=y
+CONFIG_USB=y
+CONFIG_DM_USB_GADGET=y
+CONFIG_USB_MTU3=y
+CONFIG_USB_MTU3_GADGET=y
+CONFIG_USB_GADGET=y
+CONFIG_USB_GADGET_VENDOR_NUM=0x0e8d
+CONFIG_USB_GADGET_PRODUCT_NUM=0x201c
+CONFIG_FASTBOOT_BUF_ADDR=0x65000000
+CONFIG_FASTBOOT_BUF_SIZE=0x15000000
+CONFIG_MTK_BROM_DOWNLOAD_AGENT_FASTBOOT=y
+# Sparse writes need an 8 MiB DMA buffer in addition to the fastboot state.
+CONFIG_SYS_MALLOC_LEN=0x1000000
+CONFIG_CMD_FASTBOOT=y
+CONFIG_USB_FUNCTION_FASTBOOT=y
+CONFIG_FASTBOOT_FLASH=y
+CONFIG_FASTBOOT_FLASH_MMC=y
+CONFIG_FASTBOOT_FLASH_MMC_DEV=0
+CONFIG_FASTBOOT_MMC_BOOT_SUPPORT=y
+CONFIG_FASTBOOT_MMC_USER_SUPPORT=y
+CONFIG_SPL_RAM_DEVICE=y
+CONFIG_SPL_LOAD_FIT_ADDRESS=0x41000000
+CONFIG_SPL_MAX_SIZE=0x25000
+CONFIG_SPL_CRC32=y
+CONFIG_SPL_GZIP=y
+# CONFIG_SPL_MMC is not set
+# CONFIG_SPL_LIBDISK_SUPPORT is not set
+# CONFIG_SPL_EFI_PARTITION is not set
+# CONFIG_SPL_SYS_MMCSD_RAW_MODE is not set
+CONFIG_BOOTDELAY=0
+CONFIG_USE_BOOTCOMMAND=y
+CONFIG_BOOTCOMMAND="fastboot usb 0"
+CONFIG_ENV_IS_NOWHERE=y
+# CONFIG_ENV_IS_IN_MMC is not set
+# CONFIG_BOOTSTD_FULL is not set
+# CONFIG_CMD_BOOTFLOW is not set
+# CONFIG_EFI_LOADER is not set
+
+# The board .config this fragment is merged onto already has these enabled
+# (mostly through BOOTSTD_FULL), and disabling BOOTSTD_FULL above does not
+# undo that. Disable them explicitly to keep the download agent small.
+# CONFIG_BOOTMETH_SCRIPT is not set
+# CONFIG_BOOTSTD_DEFAULTS is not set
+# CONFIG_CMD_BOOTDEV is not set
+# CONFIG_CMD_BOOTMETH is not set
+# CONFIG_CMD_BOOTSTD is not set
+# CONFIG_CMD_DHCP is not set
+# CONFIG_CMD_EXT2 is not set
+# CONFIG_CMD_EXT4 is not set
+# CONFIG_CMD_FAT is not set
+# CONFIG_CMD_FS_GENERIC is not set
+# CONFIG_CMD_MII is not set
+# CONFIG_CMD_PART is not set
+# CONFIG_CMD_PING is not set
+# CONFIG_CMD_PXE is not set
+# CONFIG_CMD_VBE is not set
+# CONFIG_DOS_PARTITION is not set
+# CONFIG_ENV_VARS_UBOOT_CONFIG is not set
+# CONFIG_FS_EXT4 is not set
+# CONFIG_FS_FAT is not set
+# CONFIG_HUSH_PARSER is not set
+# CONFIG_ISO_PARTITION is not set
+# CONFIG_LAST_STAGE_INIT is not set
+# CONFIG_SPL_DOS_PARTITION is not set
+# CONFIG_SUPPORT_RAW_INITRD is not set
+# CONFIG_VIDEO_ANSI is not set
diff --git a/configs/mt8370-genio-da-uboot-fastboot.config b/configs/mt8370-genio-da-uboot-fastboot.config
deleted file mode 100644
index d5766c34e25..00000000000
--- a/configs/mt8370-genio-da-uboot-fastboot.config
+++ /dev/null
@@ -1,29 +0,0 @@
-#include <configs/mt8370-genio-da.config>
-
-CONFIG_MTK_BROM_DOWNLOAD_AGENT_FASTBOOT=y
-# Sparse writes need an 8 MiB DMA buffer in addition to the fastboot state.
-CONFIG_SYS_MALLOC_LEN=0x1000000
-CONFIG_CMD_FASTBOOT=y
-CONFIG_USB_FUNCTION_FASTBOOT=y
-CONFIG_FASTBOOT_FLASH=y
-CONFIG_FASTBOOT_FLASH_MMC=y
-CONFIG_FASTBOOT_FLASH_MMC_DEV=0
-CONFIG_FASTBOOT_MMC_BOOT_SUPPORT=y
-CONFIG_FASTBOOT_MMC_USER_SUPPORT=y
-CONFIG_SPL_RAM_DEVICE=y
-CONFIG_SPL_LOAD_FIT_ADDRESS=0x41000000
-CONFIG_SPL_MAX_SIZE=0x25000
-CONFIG_SPL_CRC32=y
-CONFIG_SPL_GZIP=y
-# CONFIG_SPL_MMC is not set
-# CONFIG_SPL_LIBDISK_SUPPORT is not set
-# CONFIG_SPL_EFI_PARTITION is not set
-# CONFIG_SPL_SYS_MMCSD_RAW_MODE is not set
-CONFIG_BOOTDELAY=0
-CONFIG_USE_BOOTCOMMAND=y
-CONFIG_BOOTCOMMAND="fastboot usb 0"
-CONFIG_ENV_IS_NOWHERE=y
-# CONFIG_ENV_IS_IN_MMC is not set
-# CONFIG_BOOTSTD_FULL is not set
-# CONFIG_CMD_BOOTFLOW is not set
-# CONFIG_EFI_LOADER is not set
diff --git a/configs/mt8370-genio-da.config b/configs/mt8370-genio-da.config
deleted file mode 100644
index 46cb42b37ba..00000000000
--- a/configs/mt8370-genio-da.config
+++ /dev/null
@@ -1,12 +0,0 @@
-# USB identity and transfer buffer shared by both download-agent modes.
-CONFIG_SUPPORT_EMMC_BOOT=y
-CONFIG_PHY=y
-CONFIG_PHY_MTK_TPHY=y
-CONFIG_USB=y
-CONFIG_DM_USB_GADGET=y
-CONFIG_USB_MTU3=y
-CONFIG_USB_GADGET=y
-CONFIG_USB_GADGET_VENDOR_NUM=0x0e8d
-CONFIG_USB_GADGET_PRODUCT_NUM=0x201c
-CONFIG_FASTBOOT_BUF_ADDR=0x65000000
-CONFIG_FASTBOOT_BUF_SIZE=0x15000000
diff --git a/configs/mt8370_genio_510_evk_da_spl_defconfig b/configs/mt8370_genio_510_evk_da_spl_defconfig
deleted file mode 100644
index bb537616b53..00000000000
--- a/configs/mt8370_genio_510_evk_da_spl_defconfig
+++ /dev/null
@@ -1,2 +0,0 @@
-#include <configs/mt8370_genio_510_evk_defconfig>
-#include <configs/mt8370-genio-da-spl-fastboot.config>
diff --git a/configs/mt8370_genio_510_evk_da_uboot_defconfig b/configs/mt8370_genio_510_evk_da_uboot_defconfig
deleted file mode 100644
index c696e89c892..00000000000
--- a/configs/mt8370_genio_510_evk_da_uboot_defconfig
+++ /dev/null
@@ -1,2 +0,0 @@
-#include <configs/mt8370_genio_510_evk_defconfig>
-#include <configs/mt8370-genio-da-uboot-fastboot.config>
diff --git a/configs/mt8390_genio_700_evk_da_spl_defconfig b/configs/mt8390_genio_700_evk_da_spl_defconfig
deleted file mode 100644
index 7f1ba02c6e7..00000000000
--- a/configs/mt8390_genio_700_evk_da_spl_defconfig
+++ /dev/null
@@ -1,2 +0,0 @@
-#include <configs/mt8390_genio_700_evk_defconfig>
-#include <configs/mt8370-genio-da-spl-fastboot.config>
diff --git a/configs/mt8390_genio_700_evk_da_uboot_defconfig b/configs/mt8390_genio_700_evk_da_uboot_defconfig
deleted file mode 100644
index 102f61a3afc..00000000000
--- a/configs/mt8390_genio_700_evk_da_uboot_defconfig
+++ /dev/null
@@ -1,2 +0,0 @@
-#include <configs/mt8390_genio_700_evk_defconfig>
-#include <configs/mt8370-genio-da-uboot-fastboot.config>
diff --git a/doc/board/mediatek/mt8188-genio-evk.rst b/doc/board/mediatek/mt8188-genio-evk.rst
index 683c2b0b7bd..ae9bf5d0469 100644
--- a/doc/board/mediatek/mt8188-genio-evk.rst
+++ b/doc/board/mediatek/mt8188-genio-evk.rst
@@ -409,22 +409,25 @@ The two paths start USB fastboot at different stages::
 Build download agents separately from normal boot images; do not enable
 ``CONFIG_MTK_GENIO_BOOT_IMAGES`` in a DA configuration.
 
-For Genio 700, build the SPL fastboot mode with::
+Each mode is a configuration fragment added to the board defconfig. For
+Genio 700, build the SPL fastboot mode with::
 
    $ export CROSS_COMPILE=aarch64-linux-gnu-
-   $ make O=build-da-spl mt8390_genio_700_evk_da_spl_defconfig
+   $ make O=build-da-spl mt8390_genio_700_evk_defconfig \
+         mt8188-genio-da-spl.config
    $ make O=build-da-spl BINMAN_INDIRS=/path/to/firmware
 
 For fastboot in U-Boot proper::
 
-   $ make O=build-da-uboot mt8390_genio_700_evk_da_uboot_defconfig
+   $ make O=build-da-uboot mt8390_genio_700_evk_defconfig \
+         mt8188-genio-da-uboot.config
    $ make O=build-da-uboot BL31=/path/to/da-bl31.bin \
          BINMAN_INDIRS=/path/to/firmware
 
-Use the corresponding ``mt8370_genio_510_evk_da_spl_defconfig`` or
-``mt8370_genio_510_evk_da_uboot_defconfig`` for Genio 510. Each build produces
-``da.bin`` and ``da.map`` in its output directory. Use board- and mode-matched
-firmware inputs; do not set ``TEE`` for these builds.
+For Genio 510, also pass ``DEVICE_TREE=mediatek/mt8370-genio-510-evk`` when
+building. Each build produces ``da.bin`` and ``da.map`` in its output
+directory. Use board- and mode-matched firmware inputs, and do not set
+``TEE`` for these builds.
 
 Image and loader contract
 ~~~~~~~~~~~~~~~~~~~~~~~~~

-- 
2.53.0

