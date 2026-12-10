Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC24D606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OsOR7Fm5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7OyObXA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A83A981299;
	Thu, 10 Dec 2026 23:09:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fTDKXKSs7wxA; Thu, 10 Dec 2026 23:09:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C432D80D13
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944156;
	b=sZrmC4n4I2ZKg/8XoUocw85/s06JckYWm2jF3g740SZREx18sx0q0+fxJIC9VE7DRhBd
	 2ies2IthNgOD728VVQuGmDd+J5qxDDIXG8ZfbNTqkpEoC4DPtbHeTo2kstoWIfDl+3VnI
	 yDQDVHEmf9jBa8cMhrLGIXDThnIYipG6NemJeSOce8RUhNhgufNUKUcS058aiuEiqKuks
	 SDgcfFOVpWhovEC/V7udsngv7TvhzJph4OldE4dNzGbJx4CHDq3eq/sdu2eIPNUQ1C/9N
	 PGW9JTM87Yj2inOkAqZWEVyPug2FXd8R7cCBePCLFIRmsp7Jl0Lni+uErh+kPEHC8Vw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944156;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g/AIdfhbAx7d6DQrIGpba+LeVgJR8anqm0QLRvTfM2E=;
	b=l060pGASJzBx+F1yEqLk3d+/i56s5ofePHohnOF6Bh6apeWUMnOxS9lNIplb1trEiVlf
	 scexaULSxbQzGzXm4ScoDgRpfbRmkF9bynnRTVo5mVJCFZ9vaOqu2a3LPiKgNaKV9hCEl
	 tZA6p9NYLGq2oxxkfLVXAhJ8WdihEO3oPGATtRKgoAKk4QW2axZtYDS1OkTN7Zf39+Qtw
	 1J9xTp+oC0NnKgKHUdFuMeVTou3v5K9v3GJ+7S0PrBblkoVL3YSG0AdX5WJhDg3jESCl8
	 p2xq03131BtkorfiwmKEM36fsFK1P5MYE5vJVlyr7PE5zSxoVnxn+ZRBzp4W8JUH8+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944156;
	bh=g/AIdfhbAx7d6DQrIGpba+LeVgJR8anqm0QLRvTfM2E=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OsOR7Fm5D39g0qhcOFs+yXlaihQAhmTE529CyjvkfkKpOtbnRb6k60BOncy7XQ3Tx
	 kEV2jy3oLdIZMAMbZDYJf/tm4pWBIXmzpaquOrk8MyVg/fgs7ToiWNPclAgKtRo+YO
	 CU/LnKD3s974+BlozG1jCYOiqoxvt5ZaE7d+lMMd0CnEFW9lijYOwz91c5tE1EjaD/
	 uG+MBNGrKndtDMqJ7bi4tgmgejNTvWLceB1lAahFrWibQJ62lKxt4AdOlSzfSBesHi
	 EKHrCEDkaWmKndERraho8jJfdo+xDxSKeCiNsocLHzzEUOF3QU0mvcuGFzdpdiOTyW
	 gqjodgn1V+Hjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C432D80D13;
	Thu, 10 Dec 2026 23:09:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 126B4317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ECB5A40662
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id phZddyb83vTU for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E0E2C40149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=T7OyObXA
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E0E2C40149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:12 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-4d113bb814eso119084fac.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944151; x=1797548951;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=g/AIdfhbAx7d6DQrIGpba+LeVgJR8anqm0QLRvTfM2E=;
 b=T7OyObXAxlbxVdVCNElM0aK65xe46kW7j9h2FlpddY77j2+zkZ3PYMifJRdpyR+hhd
 RrlDZh6CuR4cs1mk+wl7UjthP/10aGem8YtKEjYI4mbF+epjspPm68XSpEmPI4ETbjwi
 LznHV3VH5zDeqDKJV7c1tgIK7KsEVPZJOM57pMjOtBA6R1KOTioWuc2Ptcc6bt0VvFQZ
 rDS2LCpO8YMpE+T6nixD5leHd6Nq0pcq4bFIUGOXK9DR2oKKxkGJhcEpbA4h5N8HVE4C
 T/lnEFBqGj2rQo7QlkSTjsh9CD5u4WGGc4KI2tpkJuN8sM56X8sEwAycVcazk9pVaCtK
 PyhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944151; x=1797548951;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=g/AIdfhbAx7d6DQrIGpba+LeVgJR8anqm0QLRvTfM2E=;
 b=fgsyxMqA9wxoZ7ge0/j4Ha6kndggOYIyFX1KimEA4Zr7oPuTRrmwisEOGEQ3PyQA4+
 N8bKl9CDJmG0gnZ5BcT4xNm9YUbRihRqWBEu7b11ZRi0YxhYMrZ/TkFAuNMr6g2PNrqV
 FcU2WZcdIY+34FA9HEW7CYgH6Rv1yVdBqJX0u0SKU1oT/IcF327yiOQgrMEr9eu6BdT4
 /pXhGld2cFn0Ev6f75DHOJTvvRvH98h/LxF0y/bKut+bjkUUAt1YtMyGD6yeeBScaz9L
 Oqpp5xJbrm2Hna0ElpXkV8nOHQS4+W+FPYNhL2AFJRubV7ApfcFHExNmQ2qL4PYEFEDE
 kY4g==
X-Forwarded-Encrypted: i=1;
 AL+hErFP7SpblCJMgDaHlPkxED+55opRfIyQ5rP9SsTUcf+Z9V8g9fcHDV57MiMJyMLunpsKaRQVHXI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH/nHsrLr7myid+LbejPedA3CAvYtvzSTW8LUCnorD7KTqUPx4h
 yTXd/Tp1wFtusqR+M0LY0yuFRzdXK0I8B+DKHU68Xl1iFkuoaWWMVjO/
X-Gm-Gg: AZFdTZcHkriRvSBP3lFveqhH3l7Rm8cMZohVR6NB5A5535N/T1by8bPcTPdR0j21Gbv
 NqhSlJci1OmGEoexuXI+j356v25Eek6xyTq72a8nFhKwDj7QFWPiSc+PzBnr3xmClpV/ER0F1oZ
 wMblFIrercSmS+nZVSScrPJFTDMxPH39r25Ph2OamKGFrRB+3odNCBz2sAuEM9Fn1vAeC30szwK
 b+Z7Ki3TkERcv82wqt5ZB3hM3BxvwyakcKxQgJd5T+2zCEvvWCBvjj8h8BT4xj/FnfQCkg5CGNg
 g5gsKn2QL3rTYSSiAag5l2KjKUuQEv+EAHT8FUY782Z1yZZK/L5Vp+Dx6grzsLJnaRHi4Hx5i6n
 czq02jU14QwSUEWOyVZoLYoe/jtpW6MaJ9VtT77r7DxfJGJEVePkMcBVVp18ENPRUx3ZuK9Oow1
 MhKKJQfFO1fK4/q2MWSWANkFWtK1YSiGOSsCYOgvtaZeiHaSMdDBHFWhnb9W32s3liuwbiGzpxK
 15N+E/vyaIGz+Rq1JEn5Pr/oxBPrk5PqrpdeLVEnofzPxJH6zX9PKPucH21FMYgEgW8odgpa2Ke
 i2QZDlWO2Bsy5LGvWtuALI4rKWAvDLfOZAS0ko4ZW2d67kYYlK3ibyWpyadTq5/l2vAEy5kswpO
 aPgWTpdRbMhqNWD4QtlzmhbuCA00pMrO1ufWX+EKfuIDf/1JhfVsbl4SM0uuehzkm3IoovRksih
 1M3xyg2xtiucAscVmu3gX8mrUFiwAmN9B2y+l+JHDbHEGxlnu63J5/xlgtuzSKDMJgrGZ5FTiRu
 ik=
X-Received: by 2002:a05:6808:6413:b0:53a:1c29:cb37 with SMTP id
 5614622812f47-57fc951c969mr304154b6e.38.1796944151566; 
 Thu, 10 Dec 2026 15:09:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 00/29] mtd: rawnand: fix sunxi NAND timings, transfers
 and ECC handling
Date: Thu, 10 Dec 2026 16:09:02 -0700
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42O3QqDMAxGX0V6vYz+oJu72nsML2qbaYbW0Tpxi
 O++6Nj9IBAO+ThfFpEwEiZxyRYRcaJEQ2DQh0y41oYGgTyz0FIXSssc0qvuaeQVZoJgg4feUug
 oINxpxgSTAuPVCY0pnTtbwaZnxP3Golv1ZdY80I2beku0lMYhvvc3JrXlfo3FX408EmSdy1p6c
 yrRXRsOdUc39KJa1/UDLGbqqugAAAA=
X-Change-ID: 20261205-submit-sunxi-nand-mainline-fixes-v1-3d17e339cc8a
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

This series fixes raw NAND reads, writes and erases in U-Boot on
Allwinner boards. A read of an otherwise erased page can hide the
marker that identifies a bad block. If the flash stays busy during
a write or erase, U-Boot can report success instead of a timeout.

I started looking at this on an H616 WhatsMiner. Older boards use the
same driver, including the C.H.I.P. Pro, which stores its U-Boot
environment on NAND. The first three patches adapt the Linux timing
fixes for H6 and H616 [0]. The controller changes follow the Linux
work on recovering from failed transfers and reading and writing the
spare bytes alongside each page [1]. The shared NAND changes fix how
U-Boot reports errors and partial progress to callers.

Most of these issues turned up while working on the Linux driver.
Fault injection and TLA+ modeling helped confirm some of its
error-handling bugs.

[0] https://lore.kernel.org/linux-mtd/20260807-submit-sunxi-nand-h6-h616-timings-v3-0-91287b543f41@gmail.com/
[1] https://lore.kernel.org/linux-mtd/20261120-submit-sunxi-nand-vendor-oob-layout-v1-v11-0-9721b1905ef4@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase onto U-Boot v2027.01-rc4.
- Describe the affected boards and failure modes, and link to the
  corresponding Linux series.
- Add Michael Trimarchi's Reviewed-by to patches 1 and 2. No code changes.
- Link to v1: https://patch.msgid.link/20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com

Timing patches (previously posted separately):

Changes in v2:
- Split the A10 table refactoring, tADL/tWHR encoding, and H616 fix as
  in the merged Linux series. Keep the existing lookup helper.
- Account for the longest encodable delays when choosing the clock, and
  for tREA when sampling reads without EDO.
- Link to v1: https://patch.msgid.link/20260714232001.491769-1-james.hilliard1@gmail.com

---
James Hilliard (28):
      mtd: rawnand: sunxi: group the controller timing tables
      mtd: rawnand: sunxi: describe tADL and tWHR delays
      mtd: rawnand: sunxi: fix H6/H616 controller timings
      mtd: rawnand: account OOB bytes after each completed page
      mtd: rawnand: check legacy I/O errors before counting a page
      mtd: nand: sunxi: report and recover from controller transfer errors
      mtd: nand: sunxi: pack one byte per address cycle
      mtd: nand: sunxi: program the user-data length for one PIO step
      mtd: nand: sunxi: write every protected user-data word
      mtd: nand: sunxi: position spare transfers at the physical column
      mtd: nand: sunxi: preserve the ECC result before reading spare data
      mtd: nand: sunxi: reject ECC layouts that overlap the bad-block marker
      mtd: nand: sunxi: preserve the marker in ECC page reads
      mtd: nand: sunxi: reserve the terminator in the free OOB layout
      mtd: nand: sunxi: expose only protected bytes as free OOB
      mtd: nand: sunxi: skip spare transfers on successful data-only reads
      mtd: nand: sunxi: use the ECC page path for normal OOB access
      mtd: nand: publish a device only after MTD registration succeeds
      mtd: nand: sunxi: finish scanning chips before registering MTDs
      mtd: nand: sunxi: select the protected OOB layout from match data
      mtd: nand: sunxi: derive protected spare offsets from the page geometry
      mtd: nand: sunxi: avoid redundant PIO ECC register accesses
      mtd: nand: sunxi: share protected OOB register accesses
      mtd: rawnand: propagate ready timeouts through legacy NAND I/O
      mtd: rawnand: report maximum bitflips on OOB-only reads
      mtd: rawnand: bypass the corrected page cache for raw reads
      mtd: nand: sunxi: advertise subpage reads with the ECC callback
      mtd: rawnand: apply the OOB read offset to the first page only

Richard Genoud (1):
      mtd: rawnand: sunxi: validate and maximize ECC geometry

 drivers/mtd/nand/raw/atmel/nand-controller.c |    7 +-
 drivers/mtd/nand/raw/davinci_nand.c          |    8 +-
 drivers/mtd/nand/raw/denali.c                |    6 +-
 drivers/mtd/nand/raw/lpc32xx_nand_mlc.c      |   38 +-
 drivers/mtd/nand/raw/mxc_nand.c              |    8 +-
 drivers/mtd/nand/raw/mxs_nand.c              |    7 +-
 drivers/mtd/nand/raw/nand.c                  |   13 +-
 drivers/mtd/nand/raw/nand_base.c             |  338 +++++----
 drivers/mtd/nand/raw/nand_util.c             |   17 +-
 drivers/mtd/nand/raw/sunxi_nand.c            | 1026 ++++++++++++++++++--------
 drivers/mtd/nand/raw/sunxi_nand.h            |   22 +-
 drivers/mtd/nand/raw/zynq_nand.c             |    8 +-
 include/linux/mtd/rawnand.h                  |   10 +-
 13 files changed, 969 insertions(+), 539 deletions(-)
---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
change-id: 20261205-submit-sunxi-nand-mainline-fixes-v1-3d17e339cc8a

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

