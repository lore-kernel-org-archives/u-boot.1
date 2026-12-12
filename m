Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1FE606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=grgO5SQG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9CU8i1N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8479E81F49;
	Sat, 12 Dec 2026 07:02:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xm-2MQ3zXCEP; Sat, 12 Dec 2026 07:02:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 461AF81157
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058965;
	b=gbTe8WaRw8ccwGvAri0o+Rh84XxgWcsGjE6/7mcBVnqZOZIklwa2jvUKSqMQbur3eqkF
	 iKqVBD/HIh+OC9cyNTWn4QxRWzWFU7crYOa8HY5nSJo7ytpXSLx9AxOO1ihAzkGyIbFLq
	 fT1lPG7CyM6NCW7x12XBR7DGkTla9Z4TJ68nQV5G3OQdmPBzuyxo1bw6meELlm/rx8vyu
	 nW6pJOwxrgpHUSem8QMuEKlLlHbFIi6CUrLfkdzBRhHIc3vqNjMfT/qIGCuUr5XiOJfZY
	 nigoj5KUGwvsbIW8xoekLwAbKtqdFkdCrP69esGB9lyOmI9Fhrj9X1WAsVcogjYC/CA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058965;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=yJp0CIfHVgupQ4V6H+hnyuh71JKws8QoZt/xmmcMxI4=;
	b=O/oI9Xc6lKzEvqkKKceG9zjiUV48e7b6YAoyMqugwbi8Dx26TzhQ3h1YiEZRVtlY9KOH
	 oa1/JzypU1EaFSydZdbNtEhYAmjIGY9jRwiFFj0bnfGrhIi7HPvmKI+Opi1CpJa5T5YrT
	 ivno6gCMO4XNUqvPcyMr9XRX8kDvVoorx7Exiu5FLPjHGHeDzse15MD6AuHX7cf5M715p
	 3qwK9B3sbRbl5oIVQhhNfZgXIFPI9XV18VFVXWXHXWglGKbW+37TqyhfoCwO5qHiYPl6/
	 A8cSjwbTpreDeF8HtBlh/49ybmw32n8H/XVPcLr94+W6h7fTWQ/iNd3K76szQzchhwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058965;
	bh=yJp0CIfHVgupQ4V6H+hnyuh71JKws8QoZt/xmmcMxI4=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=grgO5SQGzJpNxuwtDQpgFM+A+3S3KWMUI/STx50V0vcDs2Fx6+fAqSTnUoFNS07Bj
	 Z9YEMZxsCBUXh6j1Iz+oeMgozrcSDsaNZU1XSZSLsuG1mk2pzWbkvg/iNyn2MqM6//
	 n9VigR4sVT81yOmetSNv6bnL6vich7OTL1AhwUvWVJVDVP1tjv352vxv2xy/0wqCBP
	 tylg212QjMy8/vbVsMn9KB8rpxs9UAnafbvu1YnR6rCIz4Bqr5M1gtVzB6xMKk7adq
	 tQL829DUkGStG40g0628NlmyFGa6OlZeWNMjS+M/v7REAaNd7/6XPOSFTyBgsfu2nT
	 v6Xkv5CcZyeMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 461AF81157;
	Sat, 12 Dec 2026 07:02:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A05B750
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0C15860821
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l1oybE6BdXOI for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 35324606D3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=N9CU8i1N
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 35324606D3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E6C9541A0A;
 Sat, 12 Dec 2026 03:35:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1FBA21F00936;
 Sat, 12 Dec 2026 03:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046509;
 bh=yJp0CIfHVgupQ4V6H+hnyuh71JKws8QoZt/xmmcMxI4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=N9CU8i1NRBKw5Xvq3axELREVB8yJBtwQ143ZSqgbF0kSd5EK/UN3UhLvezNrkbeLQ
 lRdqtvD8ITFHHjoF+lb1E+cSN6prz7SjgIszMwItO9csC12dvPvwBWy8RQT7XXThVZ
 9nr0wAuWR1ojm3RGT7yBnN+/qegvRnrGcnRh/xPfZOEjwN2qkmliRY9HYxZHWy3NTE
 1/XdGgwY0S4C+iPEA/HaDQcLWGnNysJ3Jz4+/bcYtRSf0UQUfUw9AmFHqJo9xoBRGt
 YpvsQBK1hAfLLKxmdTXua1l5KYZo9vRtsDKVLxb3zNuDdL4tD/R59GmsR0iVUl3eh5
 bq6s3JQ8njpZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6F5BD52C2C;
 Sat, 12 Dec 2026 03:35:08 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Subject: [PATCH 00/10] pinephone-pro-rk3399: Enable display, buttons,
 bootmenu, and MaskROM img
Date: Fri, 11 Dec 2026 19:35:06 -0800
Message-Id: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3YKCAl3LVDPj1GTjlCTjxDQloMqCotS0zAqwKdGxEH5xaVJWanI
 JSKtSbS0Ar96OjWcAAAA=
X-Change-ID: 20261211-ppp-9e63ec3db3af
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Marek Vasut <marex@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=4607;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=7s7NC+55sB4+8E4JshsDCMQlLgsArC4Z97FC8uQc3CY=;
 b=ydjoLpnh5nuMQZmbbJ/acMspxZ4w+vKnIvbOPMznUXzTrLmJaErzu6gss77HkHEXTd+PgVO5V
 E6pOb27B6hADw7QIMs1KmFOoG83lNndBVEsRtlUHxo84CIj6eEcT+if
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: guptarud@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

overview:

- Internal MIPI-DSI display (Himax HX8394, 720x1440)
- Volume Up/Down and Power buttons as menu keys
- On-screen boot menu:
    - boot the first OS found
    - pick from all OSes found on microSD and eMMC
    - export eMMC or microSD over USB (UMS)
    - write the SPI flash over USB (DFU)
    - reboot or power off
- u-boot-rockchip-maskrom.bin, an RKBOOT image that "rkdeveloptool db"
  loads into RAM, generated by binman without rkbin's boot_merger

Usage:

  # Phone in MaskROM mode: run U-Boot from RAM
  rkdeveloptool db u-boot-rockchip-maskrom.bin

  # Flash an OS to eMMC: pick "USB Mass Storage (eMMC)" in the menu
  xz -dc os.img.xz | dd of=/dev/sdX bs=1M conv=fsync

  # Install U-Boot to SPI: pick "Flash SPI-NOR (DFU)" in the menu
  dfu-util -a spi-nor -D u-boot-rockchip-spi.bin -R

Patches:

RK3399 MIPI-DSI display (01-06):
  01 clk: accept the DCLK_VOP1 parents
  02 clk: add the SCLK_DPHY_PLL rate
  03 dw_mipi_dsi_rockchip: select MIPI_DPHY_HELPERS (fixes linking)
  04 dw_mipi_dsi_rockchip: fix the optional D-PHY lookup with OF_LIVE
  05 dw_mipi_dsi_rockchip: implement get_display_timing
  06 rk_vop: drive video bridge encoders such as the MIPI DSI

Buttons (07):
  07 button_kbd: debounce (scan every 20 ms, two scans must agree)

MaskROM image (08-09):
  08 binman: add a rockchip-rkboot entry type
  09 rockchip: emit u-boot-rockchip-maskrom.bin

PinePhone Pro (10):
  10 enable the display, buttons, USB gadget (UMS, DFU), boot menu
     and MaskROM image

Testing:

- Tested on PINE64 PinePhone Pro
- GitLab CI jobs, run locally in the CI image:
  - binman (621 tests, 100% coverage), buildman, dtoc and Kconfig
    test suites
  - sandbox test.py: sandbox and sandbox64 (gcc and clang),
    sandbox64_lwip, sandbox_flattree, sandbox_spl, sandbox_noinst,
    sandbox_vpl and trace
  - pylint, docs (htmldocs, infodocs), MAINTAINERS and CONFIG checks,
    allyesconfig, tools-only and envtools builds, Python packaging
  - buildman for all 156 Rockchip boards, plus the Tegra, Snapdragon
    and Exynos boards that build button_kbd: no errors. The only
    warnings are missing firmware blobs, the one below, and an RWX
    linker warning that qcom_sdm845_spl already has on next.
- scripts/checkpatch.pl --u-boot --strict: 0 errors, 0 checks.

pinephone-pro-rk3399 now shows binman's "_binman_payload_prop_*"
warnings for simple-bin and simple-bin-spi. Mainline already prints
them for any board with ROCKCHIP_MASKROM_IMAGE, e.g. evb-rk3399 with
rockchip-ramboot.config.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
Rudraksha Gupta (10):
      clk: rockchip: rk3399: Accept DCLK_VOP1 parents
      clk: rockchip: rk3399: Add SCLK_DPHY_PLL rate
      video: rockchip: Select MIPI_DPHY_HELPERS from DISPLAY_ROCKCHIP_DW_MIPI
      video: rockchip: dw_mipi_dsi: Fix optional D-PHY lookup with OF_LIVE
      video: rockchip: dw_mipi_dsi: Implement get_display_timing video_bridge op
      video: rockchip: rk_vop: Support UCLASS_VIDEO_BRIDGE encoders
      input: button_kbd: Debounce button events
      binman: Add rockchip-rkboot entry type
      rockchip: binman: Emit u-boot-rockchip-maskrom.bin
      pinephone-pro-rk3399: Enable display, buttons, USB gadget and bootmenu

 arch/arm/dts/rk3399-pinephone-pro-u-boot.dtsi      |  19 ++
 arch/arm/dts/rockchip-u-boot.dtsi                  |  35 +++-
 configs/pinephone-pro-rk3399_defconfig             |  17 ++
 doc/board/rockchip/rockchip.rst                    |  13 ++
 drivers/clk/rockchip/clk_rk3399.c                  |   5 +
 drivers/input/button_kbd.c                         |  18 +-
 drivers/video/rockchip/Kconfig                     |   1 +
 drivers/video/rockchip/dw_mipi_dsi_rockchip.c      |  28 ++-
 drivers/video/rockchip/rk_vop.c                    |  73 ++++++--
 drivers/video/rockchip/rk_vop.h                    |   8 +
 include/configs/pinephone-pro-rk3399.h             |  12 +-
 scripts/pylint.base                                |   1 +
 tools/binman/etype/rockchip_rkboot.py              | 191 +++++++++++++++++++++
 tools/binman/ftest.py                              |  65 +++++++
 tools/binman/test/vendor/rockchip_rkboot.dts       |  26 +++
 .../binman/test/vendor/rockchip_rkboot_missing.dts |  20 +++
 tools/binman/test/vendor/rockchip_rkboot_norc4.dts |  26 +++
 17 files changed, 530 insertions(+), 28 deletions(-)
---
base-commit: e6b2e81e44a2945881c2f7982f9fdc49c4b796e0
change-id: 20261211-ppp-9e63ec3db3af

Best regards,
--  
Rudraksha Gupta <guptarud@gmail.com>


