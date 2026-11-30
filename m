Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E007B606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 22:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aWBWGXcA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqZ9qYpL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AEC82607D8;
	Mon, 30 Nov 2026 22:28:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YlJoY2XGjP6F; Mon, 30 Nov 2026 22:28:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A9F8E607CC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796077702;
	b=iHqF9oZRmrxo1U1BmsTle1YszkNQ6Nmc3AhlzwEKhOkvG3mWG9UEzXyok9Yidsun3RPj
	 tz6+5SCbCrMiAEgN3eyQapCXtvv9qPWycmVmws+5vGcRzgLLWKC3WLhXG3jmbnWBCK/Gy
	 v4f2gTPC85STW2axdf0je/MSnkJFMizeD0oCQ7uTCX8l9417zgsQt9Ezj4PBNk43e39ni
	 Ew3Vy51ocTkjlZmhLAgUbeYTVq7UVqPxfiQdDSqp1tH/WxEHFYKyhwqMClQDR6OyTsmGX
	 Dku/bMLVCQMuiodnVzo/DLQKlVYi5m62AsB5mtVY9DP25MgS5exN2I9zRYcYGo+ck4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796077702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:Errors-To;
	bh=2PBWRtkSKJJm3RrsD7MnsI9uTftLDHa44DEqcVUIOoM=;
	b=gtXKtRs6Cv5cMTOqkLhCxVZKTeMAQgy7QuiOornAjUJgA/Oy3MUlVao81ptyFv+2ySPZ
	 tALT4iPErWc2rCtBC9culmUxF22BKD/RURgNaa180PVt4fvs6aF6vx1W97bB0Wj/WIXgo
	 wKJ98Xe+MEglfUocp6fC8KnDArKe9VBDM00fp+lh6OSb55P4cutLMWrJ380m/vrLT4h66
	 K/vJ983WoElBGlFRkPdCwLBU9BBEvxm9LktfMcmuAkrciQdDMAoHWu337gqSk4Flxbz7s
	 XsWm8RzWyTrT+PC55+qtkY2dOM9WuCbHzZ2hPMGp8bwmJsn40ARbZluSe2BS0uNJ0Sw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqZ9qYpL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796077702;
	bh=2PBWRtkSKJJm3RrsD7MnsI9uTftLDHa44DEqcVUIOoM=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=aWBWGXcAcSE2NFJAUt/RJqQaxL9W5brmMuQEZAH39PVjpKuQHd9whOa0wAYdB+nsY
	 kYvRkm80/9DTkG7fkDaGxVeESZBdqhZk1KDJlSrj24Ide0nOrdvXTA2Q7XQAb0kvq/
	 VbS9fxGzg6kErsoi883hJEF4hlikibijBb0vwUOCm0WjuBQF71ALR+jq1EV6CCdn5z
	 yx9h76MHNzxcdZAiPIUJ3fe2HDSGUgqOUYh14NejS8v+0PHXX/VLHHFkY0itOkXkhJ
	 e3rsGJ8uafoZUKdcUKyK5uLxi/YpjC6+unu/1IpHYBuR9vg6wv02k2/pjfgIMvMu2P
	 Ydi+n1LRw14Ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A9F8E607CC;
	Mon, 30 Nov 2026 22:28:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2413FD1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:28:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 15F5A607CC
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:28:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UwOsohomi4pY for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 22:28:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F38B3607B9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kqZ9qYpL
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F38B3607B9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:28:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DC2E761F8B;
 Mon, 30 Nov 2026 22:28:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E64A61F00898;
 Mon, 30 Nov 2026 22:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796077697;
 bh=2PBWRtkSKJJm3RrsD7MnsI9uTftLDHa44DEqcVUIOoM=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=kqZ9qYpLhjKxWfsIoqKe7Kvxa6mfJIuMz66Ww48B2TX7a2w5sPGCDoYo7d7Iwgbpe
 pDs2ne3FsJ7IOfDxIZRi2O0YguOsGLB4aB2+DuLNRCvpLKG1JX5gx6ER/D4qgDuWqQ
 BmP9BiRE0CfcC8KyQ3Mb1ur90HwhMJJ/sfqFjIlJ1VYN3T0RCS5mPoVAgkLLdxsPUF
 gI4mPLnzHsIk9f0FlWWzNy0CAVSieyN5Gn6VkBehM9VE1RPJNB/SINxdAREIdEd9eB
 AMDwBX8lkjxzomPH51lCjrSyVoyc6K2x7m1oI9c9yEuQYSfn7ex6b6Ni0uKa5bp2H5
 TmQcib0S/7bUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7BC724EA8A;
 Mon, 30 Nov 2026 22:28:14 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH v2 0/2] rockchip: Double the dw_mmc card clock in the mmc
 driver
Date: Mon, 30 Nov 2026 22:28:11 +0000
Message-Id: <20261130-rk3568-sdmmc-clk-v2-0-a87194e3bf0c@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHv4DWsC/32NSw6CQBAFr0J6bRu6BQZZeQ/DAoZGOvzMjJloC
 Hd35AAuq5JXbwMvTsVDlWzgJKjXdYnApwTs0CwPQe0iA6dcEFGKbrzkRYm+m2eLdhrxmrfWNmK
 YjYE4ezrp9X0k73XkQf1rdZ/jIdDP/okFQsKsZJE24z43dNMmnKcA9b7vX1hRp5mtAAAA
To: Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>
Cc: Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Elaine Zhang <zhangqing@rock-chips.com>, u-boot@lists.u-boot-project.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3068; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=bWtl+1kdOr8ZPjupDOm29/q0NWWFqrI0bhTfOff1U+0=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8P2qUtPJ5WOw+Pv9Wfe6YxQQVk38/dddYax5cE51l4
 TvrnNufjlIWBjEuBlkxRZYJhzRuZSy5+tffw/wBzBxWJpAhDFycAjCRg/sZGfZLbHknNbv3kXPY
 Js7SNrW5BWemif6Yucrmq4QK076UrPUM/4td+yRL3yZ+YS4o3ma+pP28yfV81dqvPfes90+8aC+
 0hQcA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Rockchip dw_mmc controllers divide their ciu clock by 2. Thirteen
clock drivers hide it by setting twice the requested rate, the newer
ones do not, and there the card runs at half the requested clock.

v1 doubled the rate in the RK3568 clock driver. As Jonas and Quentin
asked, this version requests twice the card clock in rockchip_dw_mmc
and drops the doubling from the clock drivers, in one commit. Patch 1
only prepares the RK3568 clock driver for the rates this asks for.

U-Boot proper with this series was chainloaded from the installed
U-Boot and read 512 MiB from an SD card in high speed mode; the CRC32
is the same as without the series:

- RK3568, ODROID-M1: 44.5 s without, 22.3 s with; the clk_sdmmc0
  parent goes from 50 MHz to 100 MHz
- RK3328, ROCK64: 23.2 s both; CLKSEL_CON30 stays 0x105
- RK3399, Helios64, with the board patch from the list on top: 22.7 s
  both; CLKSEL_CON16 stays 0x105

On ODROID-M1, with SPL and U-Boot of this series written to the SD
card and the SPI SPL erased, the board boots from the card after a
reboot and after a power cycle. eMMC and SDIO were not tested.

Built for one board of each SoC that enables the driver: evb-rk3036,
mk808, evb-rk3128, rock, evb-rk3229, firefly-rk3288, rock-pi-s-rk3308,
rock64-rk3328, evb-px5, rock-pi-4-rk3399, evb-px30, elgin-rv1108,
sonoff-ihost-rv1126, generic-rk3528, odroid-m1-rk3568, generic-rk3576,
generic-rk3588.

By the code, RK3506, RK3528, RK3576 and RK3588 now run the card at
the requested clock instead of half of it. I have none of them.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
Changes in v2:
- Request twice the card clock in rockchip_dw_mmc and drop the doubling
  from the thirteen clock drivers that had it (Jonas, Quentin)
- RK3568: keep only the parent selection, as a separate patch
- Link to v1: https://lore.kernel.org/r/20261110-rk3568-sdmmc-clk-v1-1-482eeb42f571@iav.lv

---
Igor Velkov (2):
      clk: rockchip: rk3568: Select an SD/SDIO parent for any rate
      rockchip: Move the dw_mmc clock doubling into the mmc driver

 drivers/clk/rockchip/clk_px30.c   |  9 ++++-----
 drivers/clk/rockchip/clk_rk3036.c |  7 +++----
 drivers/clk/rockchip/clk_rk3066.c |  7 +++----
 drivers/clk/rockchip/clk_rk3128.c |  5 ++---
 drivers/clk/rockchip/clk_rk3188.c |  7 +++----
 drivers/clk/rockchip/clk_rk322x.c |  7 +++----
 drivers/clk/rockchip/clk_rk3288.c |  5 ++---
 drivers/clk/rockchip/clk_rk3308.c |  9 ++++-----
 drivers/clk/rockchip/clk_rk3328.c |  9 ++++-----
 drivers/clk/rockchip/clk_rk3368.c |  6 +++---
 drivers/clk/rockchip/clk_rk3399.c | 12 +++---------
 drivers/clk/rockchip/clk_rk3568.c | 29 ++++++++---------------------
 drivers/clk/rockchip/clk_rv1108.c |  8 ++++----
 drivers/clk/rockchip/clk_rv1126.c | 11 +++++------
 drivers/mmc/rockchip_dw_mmc.c     |  5 ++++-
 15 files changed, 55 insertions(+), 81 deletions(-)
---
base-commit: 55e5c6c34c519947641c3a02e449f09a6c5e8fad
change-id: 20261110-rk3568-sdmmc-clk-95bccae72277

Best regards,
-- 
Igor Velkov <iav@iav.lv>


