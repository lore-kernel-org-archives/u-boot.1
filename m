Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05343606A33C
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BXAUWY2W;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XoqyWrvg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C27254056E;
	Fri, 11 Dec 2026 16:53:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aLWwWnUXwMta; Fri, 11 Dec 2026 16:53:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB1E840560
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008035;
	b=Yl3hTE5sULOibOVECSPADFzwYigC0Jp/I3jg1LIQn5iTt/VP4LYLjfyCQdoZNpzlJv0U
	 4sMlF/HGzpK4BTtYZRibWPRfVUnCMELorEutBdhE+OtxqGJstJmN3IDCXOZzAjbxGf2Co
	 TBiAl4AYQB7blg+7gLktuxUj91WbbgJ5xB/ML72xhr+z9JsdxjinOC3xHezZe0X1sf+6C
	 yKOuFPvsyq0b0DqcQYtEAqfYgsBaL7yfGB36cBiUPlrx4yi1DqqQg5UmDkahr+9GMixWl
	 lqvsJjcXbOXxtZgszjswwcfrYn1Gn3Dx7bOig43gbz3Ul15tba01Esc3PBg+/IG4Obw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008035;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=p6oVlGtpRj8aHR5/JExI9dxOAOSVJWOyhmeGolLqsgY=;
	b=YTwFoUbgAqW9iXp2cR43jY+2IO00kyJDFEvRgdTxfqvf69GWxTBVxREZX04P8jxFTes8
	 SYi2JWwb30AniuF1smAt5bczkP/43oWpeGTPwSVvm8pC4YPfp0iZ3ycr1nUALBTqkSlcQ
	 4bzw79C7xLTxiaVPvqovdhF+3fg/AvFlaWwsZefs5/a16LT1+9DcqvnE+cM2BQkXjxY3r
	 cE6v+jP6of0oql3jyof6SK5NqTvjsKfrmh/uYckOG2Q39/aDw0flCiHMiz7PYZmfxwwk0
	 tQ4vOgP2QQIuomcVT0xL6VUqoS/Lns/7y7xOj7OsOzdwI8MKH9gJg9psdO/bPchCQXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797008034;
	bh=p6oVlGtpRj8aHR5/JExI9dxOAOSVJWOyhmeGolLqsgY=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BXAUWY2WIjRmoxtzqxKXNe9ScY4h+IYltNJFXiAE2yt+dRtQloEdlQwgi3FpsXiD9
	 modCKBF8sm8rbkB2N4WBxwffdloPZ/wnlqyHV6xYK33yqxEs/V35Q81wQpFWZ0RL61
	 kIP99gkC/GDhOx0farhQed0hUY0ts+pjkUm45j2derPM7ZKilPWoeixlnmp1wuE7Qr
	 8ODNY+I3apiaoYmo0DR+TclwHfLo4bXnLs+0iN5XmoqAAlUcwEa33O7oVkLbQZsI1l
	 IuVlEoXdP/5jsJrrgXas4hJjD96uKmYDawelkrOOB8tbhvK4nof/pfisQFVn5KDn8S
	 Ki0Zp3zS6oAcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB1E840560;
	Fri, 11 Dec 2026 16:53:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CCEE364
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4EF08605F3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g-uunsuOp_Go for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:53:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3176A60AC9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=XoqyWrvg
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3176A60AC9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:48 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-71ad5f20016so695438eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797008028; x=1797612828;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=p6oVlGtpRj8aHR5/JExI9dxOAOSVJWOyhmeGolLqsgY=;
 b=XoqyWrvgConPVHyfbdmaFSgRM+xq/nH1Wia0HnZosSW+A9A3HxuYoi0trqjWanuLLA
 1P43RN2pVfy6Fsu7Eba75cUMwaNZw742y4Xvi2rX39dxEGvocKP7b3CjJMfRb75LALEd
 bPZIl6IvRhQ03jvEuglpcd1YQIJRdEe9FnOFAUc/M3Cp2Dv92tXr2KKHIAOssdEolH/o
 7Z/p4TN0hvL6nBPYvjBif7KPJh7RqLYt6EsCR/JupGU05m1M+d5vaiXcOxzd97Ojrym5
 WGkaqZ3kqQa2cBX0Y2L04ElXvggCqNYKZyE7ucNcpDrY78niqtsVCEjdbUvixQz4Mkeg
 z77A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008028; x=1797612828;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=p6oVlGtpRj8aHR5/JExI9dxOAOSVJWOyhmeGolLqsgY=;
 b=1tA0igWB1p3RYGffVBwFeggpjo2evTkvsqEHm2b5IimQkDoiOlpV+A1kdVAoyxdbsQ
 60xI8S379PdKcIVkLVetURPnndfOJA/+mPhFwd3X4qBmzj1Y5Vd5kj+GCj6CshhhY3Lj
 3WmbOWvM9lsA5PayAKm+oF8xWOFAEAP4kcOrgi1aQkIUJuoCC2fkJDPWsGAXFn9wlcB8
 wPMg8qtin14Y2pDT2Iufwsmh1zQnKJBSSOw9gR3k+qZh7EuCCxvQdpe5t5ISKvcqHuF6
 ogOVU9Jsz8XS2zNGBjSfJ3ghn3BFUGhkwoQMkIw0PokwD9tCpwkiAKa7ojlpAm9YPjQo
 Icow==
X-Gm-Message-State: APuU4Z/FtuhXNgQg0q1VOake04i0b3ZKjxTvReMQKMXVEOQErE8NTTXC
 kwKWG1HiRx2BZ7PpUR9tKtMF+o6ZHM+oTYVKMYt8X0lWM5UaIsPtPW4xfCbZTy4B8fs=
X-Gm-Gg: AZFdTZf8rynfsNyU2LfbsYAAgpy6GymI7mj4xTTG7SlMAd9WgrpbXDgsCrBa2hQrkHT
 spgAm4G4GQGMA8Fe9vtjq1mtSQRcMjzA+f7mm+h54Kds8E5XAobzbqH05+bhIK2eOk/MZEgnmN2
 otWtfXkbnWsN+Nb3Cs5tTVaT6wi5vHJTEZOaf7Xz8ZBDyEgN5k5vem8fdCKi90zpFc+V19UkTl1
 Nk6kM3K017qNLEPq07iSDADiuywrQRKi2aNrFyzGVrPfU1A8hyOVZpouerq3ViaJNvTUq+chrDu
 BfYne3RWEOxuyRBZpvxV4kvNEMRj4gnbQDeZIU8EUIwXV6xxnRx3HaNoDYPXbKLzmRFgIomg63C
 TgShOJVSuVGnOgaB6g0tCSvgRMmmnXtZaN96GmFhIrWoeTufLhCnlTfPAZTQg6ubf1f/T0i33p/
 7YHhgVwO8PvfZi2t5E8yzVOrXNf+8rjoKFT5BZ7wV67WkNq8xn7MbjReVpe2edPY0jkAkk0DXRD
 dnnF7u3T8hp+LLbhPlo0s4Oco/cfMbOfFe7GVBOCO1uaAsBcua8mVN8JjzC5199ktHx5ME2hhnC
 ezZEd0vt+qk1+QwznNm5/wDKNRQ/Y/Dcjn0mOAQRpBCfcQVLbIqIaN0=
X-Received: by 2002:a4a:e914:0:b0:71c:2198:c597 with SMTP id
 006d021491bc7-71c4cd5a6e7mr2441469eaf.8.1797008027870; 
 Fri, 11 Dec 2026 08:53:47 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507bcca3sm2137715eaf.9.2026.12.11.08.53.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:53:47 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Subject: [PATCH 0/8] mediatek: add Banana Pi BPI-R4
Date: Fri, 11 Dec 2026 10:51:50 -0600
Message-Id: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Py2rDMBBFf8VoXRmNbD0cSul/hCz0GDdTIjuV5
 FAI+fcqcZcH7px7584KZsLCDt2dZbxRoXVpAG8dC2e3fCGn2JhJITVIAJ6qmazl/ko8j1zJUSO
 Ano1QrN1cM870+/IdTzuXzX9jqE/JfyLjz9aK6h5jCUtxr6JD9773iAEMWCV7LfU4ceDRZVp7T
 4sL4UyfLrm8XVxZL1ttg0sf1vTxtHtXkDdIVNsTiBOAmaMRUvnRoBqixzgYiyYqO/igDAi07PR
 4/AHLEbx2CQEAAA==
X-Change-ID: 20261211-mt7988-bpi-r4-5246e116f705
To: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Sam Shih <sam.shih@mediatek.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4460; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=irJw6QW9fytVPXOtO9O0ON2fwDXbkpPjVPVQynJE2zw=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrHCpv07NHAnzkRJei1Zg5s0QY3hKNRivDHkjRl
 DhLE6FyKg+JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxwqbxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AA8EH/R0RPhxmwCMQYXq4uU642H5V0xfIgW/bR/tqBy3
 P3V3OLc86SFz8Cp2CfHeYlUeZDaMFapSXUzGQ1Mau9R44vwOAD3R5pkH7rK+/f3UG26To+zll+N
 bEkq/nLSK9oJGRymLdMidf+YcERTn45JWLY0fgSuYpJ+37kkGtSdowbged5d4S5w1PsJSEcRVnq
 b3OplkNH94Cs41F13+dMnxBU5KC1MbaoqKrc1ysBxJaT0kKcJAdmw5hVSuzJmDLErpUOe4RC+Xp
 1RmkPuvz5HgmtrRkHB1K+zoboJkJ4eUw50XFMQmrG2ElkJS2A5uYo1asoesMzk1IATa2R33DTvb
 nDzs=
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

I have a Banana Pi BPI-R4 that was sitting around doing nothing, and
adding a config for it using the upstream devicetree was fairly simple,
so here it is.

This series depends on the series "Add Engicam MicroGEA-STM32MP257D-RMM
board support" [1] for the CONFIG_OF_UPSTREAM_CONTROL_DT_OVERLAYS option.
The SD card and eMMC config fragments use it to apply the upstream
overlays.

One interesting point that affects other boards is that the CPU driver
no longer reads the mediatek,hwver property, which is not an upstream
devicetree property. So this series also removes the now unused hwver
nodes from the local MT798x devicetrees.

[1] https://lore.kernel.org/u-boot/20261203171852.62649-1-dario.binacchi@amarulasolutions.com/

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
David Lechner (8):
      mmc: mtk-sd: add mediatek,mt7988-mmc compatible
      watchdog: mediatek: add mediatek,mt7988-wdt compatible
      arm: mediatek: mt7988: probe DRAM without a memory node
      pinctrl: mediatek: mt7988: add the sdcard pin group
      cpu: mediatek: read the chip ID register directly
      arm: dts: mediatek: drop the mediatek,hwver nodes from MT798x
      board: mediatek: add Banana Pi BPI-R4
      doc: board: mediatek: add Banana Pi BPI-R4

 arch/arm/dts/mt7981.dtsi                  |  7 ----
 arch/arm/dts/mt7986.dtsi                  |  9 -----
 arch/arm/dts/mt7987.dtsi                  |  5 ---
 arch/arm/dts/mt7987a-u-boot.dtsi          | 18 ---------
 arch/arm/dts/mt7988.dtsi                  |  9 -----
 arch/arm/mach-mediatek/mt7988/init.c      |  3 +-
 board/mediatek/mt7988/MAINTAINERS         |  7 ++++
 board/mediatek/mt7988/bpi-r4-emmc.config  |  1 +
 board/mediatek/mt7988/bpi-r4-sd.config    |  1 +
 configs/mt7988a_bpi_r4_defconfig          | 45 ++++++++++++++++++++++
 doc/board/mediatek/index.rst              |  1 +
 doc/board/mediatek/mt7988a-bpi-r4.rst     | 62 +++++++++++++++++++++++++++++++
 drivers/cpu/mtk_cpu.c                     | 33 ++--------------
 drivers/mmc/mtk-sd.c                      |  1 +
 drivers/pinctrl/mediatek/pinctrl-mt7988.c |  8 +++-
 drivers/watchdog/mtk_wdt.c                |  1 +
 16 files changed, 130 insertions(+), 81 deletions(-)
---
base-commit: 1ee9117fd7025b47e53dbed378e7d583bc5710e8
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git next
change-id: 20261211-mt7988-bpi-r4-5246e116f705
prerequisite-message-id: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
prerequisite-patch-id: ccf367471f027c6a9690e377c86695f96a1b8f6f
prerequisite-patch-id: 9470c550b2e74e492ebcdc3e180428a96b7b7c36
prerequisite-patch-id: d25efbb4a7c5838cbf08549669050b8315f4c166
prerequisite-patch-id: a0b2347c45aae189c6d461ce39175190787168a0
prerequisite-patch-id: 056fbcee2a45610b02ce0d29ff00779abe39b73e
prerequisite-patch-id: adf425a01f5e105bcca7f35e4fff3794ca4dcb96
prerequisite-patch-id: d27cc509a04949f1afa0bc3d774ac6f30dab3fe5
prerequisite-patch-id: b8151469e929f4b4b4b0fab58c533341e7b5ca3e
prerequisite-patch-id: 370a9c425a41eaf90f556630666b2ad09da9963d
prerequisite-patch-id: 8183c294ac1d526f6258a719d384094843343950
prerequisite-patch-id: 5257486bb3e4164e15551b4a57e647ae33c1fd79
prerequisite-patch-id: 6ab05e9b0f36dfbb45f7bf6bc9e46ce3c495a1cf
prerequisite-patch-id: 416c85f2d035cdf4fb4dda474b7245a236ce10bd
prerequisite-patch-id: d856fa4ccce70da0c80f88f5a00f9fd045b68d8f
prerequisite-patch-id: 1bd1c6355eec639963294d2f2d6ac6b62db6a494
prerequisite-patch-id: d82b68377898c16c393f29fcb88a216f008750e8
prerequisite-patch-id: bec94aa586d6a4d0b55ed4f9c37fb91bcc179dfb
prerequisite-patch-id: 88e0d6942ffb403b51fb7ed5998f5ccbbb6633ec
prerequisite-patch-id: 3665c43f9ed1ee4ffe2e52f5bc7a15fd3fd7aeb7
prerequisite-patch-id: 6829a13975f590d27fe8c87e423dd89fa34e5e21
prerequisite-patch-id: 93cf5e2a5ad8ff0f5bbbea2359f9f4fd3b5f194e
prerequisite-patch-id: fcca962fa75afe33812037172b1707b9930e2de6
prerequisite-patch-id: cf5cc431ecbfce39b875526f3bb769871aaa66a4
prerequisite-patch-id: b15b456cc614a33b060944a8492b28cb1e142aeb
prerequisite-patch-id: 553db05cc3d41a8d6d2c463fd0b95c3515370b5e
prerequisite-patch-id: aa8c8401a0f0bea7c4c836475e72ae3410a4ff4b
prerequisite-patch-id: d0fd12183f5f159462505e3bcedd417c15f3c77f
prerequisite-patch-id: d8642fd86f69928b448a88729b976c0ec0f8febf
prerequisite-patch-id: 87ab2e727256752e31eaddd57b0b542f3d9d49a8

Best regards,
--  
David Lechner <dlechner@baylibre.com>

