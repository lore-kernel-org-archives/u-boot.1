Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2DE606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 22:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bjyeARn6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOksfTEE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6559361B98;
	Thu,  3 Dec 2026 22:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D09XCgRpsMzY; Thu,  3 Dec 2026 22:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6614061B32
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796338771;
	b=KUHwJsMZpHR3Q2d2SnPfN7Ppe9bsLgrVxcbx/KqZHTa3S3uTxky+JS1aoQvo4dfyTb9l
	 DMn+hevpdaISAzAC7+nlGSxjlaHLe20izTXhHhwFeZJ3GUmPx/ryGaCpGi91EII4fmN7E
	 RpophPkoaJ5hVxzmCme7YQ7Axpz8poyo0TIUPZZzOjRyuxgk4KU9pk/vJJDQgVznA0mQx
	 C4BsJAsi49gNVvG+B52pGKQ6kv6Rp99BPEdLhe0z+6URhdFI+FDuU9Iy4+dblo6/NFTF5
	 xriIXBUGW5t/y/DV8OMBLuSgdrTDvlh4AXkINLNGBp4gbouhH70Kz28YTFNJ4IqiYIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796338771;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:Errors-To;
	bh=tcwv2LBh7gp3xVBtOuKlEvwZylYDyhw9O7g71Swt+Kg=;
	b=g6AOIOo5xAOPvw1GieyzuSISIzkRtoW4LgNS20KnSEaQ/7vTpf2cdpzsDC5zmyF9gWAg
	 BtL+p99df1l3l3cVcqO3O4LQ+LgXojvcE5H2ZqwEUO1YZDlvjAQ+y9tGo0kIHL9ukoqLr
	 mgWtMXCq7dnl/8umoc6wKdtzxhSX0AzJQ34PPdXC4zOyP9Po2j8u02PqLxX+5hJAxnMnX
	 Vb9sUygUnbnYuSm3NwhDSqh1GBHkpYPBCMrT7mkMRdGXNG425YuxKPdW11kUqnhFWUJFf
	 G7s99nTC/jC9XQeuWVDTr/sQZxy3eHB8aAMjN3SBiQ37KSnrgYck7eWh3RXNyr2lDWw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOksfTEE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796338771;
	bh=tcwv2LBh7gp3xVBtOuKlEvwZylYDyhw9O7g71Swt+Kg=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=bjyeARn61b1b+Z+7EKTk5/Q9pGD3dK/JSweh2moB72RVxoqfRvwi0kmws+4CXK+XO
	 4eIMe/9nsGL0TUzHHQdt32LjM9CoI+EeE9bh8RFSazKdjTRkcvwv874yEX0u12kmM6
	 3uw6uXZQQ+jjUwwuPMeI04yr3KwlBbG/NV1vteoons5G3F4j3DxqGtdM2KbYb+jCPk
	 cRNAe6xOL6JeDzRK/80Qe2qijP/n372xziHMdC2/iiY4ay77+dJOysEDrrBCPuyKgJ
	 AjCR4nPSggxR/I+CgpNQKhbEPx+zZqE+sis9XzFEFxJb+sZH+FT+dQlDtsMTqov2zF
	 5mAvjZJxEBMxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6614061B32;
	Thu,  3 Dec 2026 22:59:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F20436A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:59:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5167F61B62
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:59:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6rI6LqCqFz9k for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 22:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29270616CB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bOksfTEE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 29270616CB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:59:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5B487609F6;
 Thu,  3 Dec 2026 22:59:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5E3CB1F000CE;
 Thu,  3 Dec 2026 22:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796338765;
 bh=tcwv2LBh7gp3xVBtOuKlEvwZylYDyhw9O7g71Swt+Kg=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=bOksfTEEKbbRadC76mmgxbgzJtnuH40A19Tqkbe+KA0kKDxYaZBWyGGrNW7KWnjSN
 UUxxGB7SW5tg4CWTbV3qGxug08VM0TvSNU0er/DtbkgGe/261NYbNPWRHJzGBBWFtq
 DEkg6P3aXkI6sToHmAHBcqQsecQi3HCA653D3RRKLFvq9uRKJP/Myj48W1xtm13yZP
 Q2L3F8J+7iJ9gANHKOfp0Ecu6BjJ1yVmr1/fTF7k0EMQfxljmGb0LjArxslNbeZJSt
 8PYTfwtYMoJn4JyBOWYdrI7nKXss7poDHgKUxEG+RTRbenFFFeyUKkst67T/SF0AqU
 bpwr2rG/OQpHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E316D4FB4B;
 Thu,  3 Dec 2026 22:59:23 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH v3 0/2] rockchip: Double the dw_mmc card clock in the mmc
 driver
Date: Thu, 03 Dec 2026 22:59:20 +0000
Message-Id: <20261203-rk3568-sdmmc-clk-v3-0-8dc993f6078f@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEj0EWsC/32Nyw6CMBBFf4V07RhmChRc+R/GRSmDNLxMaxoN4
 d8tLIwL4/Lc5Jy7CM/OshenZBGOg/V2niLIQyJMp6cbg20iC0qpQMQUXC/zogTfjKMBM/RQ5bU
 xmhWRUiJqd8etfe7JyzVyZ/1jdq/9IeC2/okFBISsJOY6ozZXeLY6HIcgtlKgL1v+sglS0KXCK
 mNZt6n52Ou6vgF1Nuqw6wAAAA==
To: Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>
Cc: Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Elaine Zhang <zhangqing@rock-chips.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 u-boot@lists.u-boot-project.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3365; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=z7CoPlxr8wSfmxQ9OEQQqIwusIU+x5G+RZsXyy5Ojv8=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmCXzztuRauaumqlqph+a+dw2c641Sy/h4njrSqv1f/t
 vQfMJzTUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACay6AjDX7kV+VIxTudObf+y
 /J19Yl3Zl6Pd4uE9Ht0TNuj8T/j3K4Hhf2jw3tlxYTZrfvOwvCvoevfix+2y+Q8Dyzk6HGRtVy7
 zYAAA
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CLKGEN unit of the Rockchip dw_mmc controllers divides the input
clock cclkin by 2 to make the CIU clock. Thirteen clock drivers hide
it by setting twice the requested rate, the newer ones do not, and
there the card runs at half the requested clock.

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
Changes in v3:
- Reword the RK3288_CLKGEN_DIV comment and the commit message of
  patch 2: CLKGEN divides cclkin by 2 to make the CIU clock (Massimo)
- Link to v2: https://lore.kernel.org/r/20261130-rk3568-sdmmc-clk-v2-0-a87194e3bf0c@iav.lv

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


