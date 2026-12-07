Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EFA606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lnW+TknK;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=D8dhPTgE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E46AC4071C;
	Mon,  7 Dec 2026 16:55:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nzkteun_4fXL; Mon,  7 Dec 2026 16:55:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D62B0406EF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662512;
	b=OqaqtOXTelOGUQkOUkq6YmyyJ0BDcDWtifFL3Ze1NWtzHXMT8tTuzHHwWzo8wqvgPXpw
	 D80Ip7DXXAyxu/6due8aXiqXUOHJyipk7u6sl/eaG/lSVx3qFrAsYpG/lI/X+CL4cfa2o
	 6T62X4yXvzDel9pjuGdilbOV2n1m3EhG7kLGWto04QQI5HoYXcMzBPbAP09GySuxVNZQk
	 U1VGiYBuJRHBX45tHylEMegHxzMcrBZoRnM+8VG+9wELaNGPzskKcrO+xWtIw9hBFr1vq
	 DE9btum9lmBSWljN6VvAUJp+rgF75Kchn5ZRpfEyNN+mj7A7auXKYZ5XxV+Dr+PoEtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662512;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AMUGLMRAbSStI6HQH+ui4MR5plHrQw6+hkXhHr/KgZQ=;
	b=ohM6TpjkAXQu12cL1IL/p9uqVnKO6weGPvThFKxzFlJOrvR4EsRYj8rMNq+mb7lxEzdH
	 i8BygZ+EqNpTtVE3TqjMJZbRNxacPDYRlnOgcx6NR2DYvjdExfI44WFahxZWjxP78KMIj
	 hY4+Sv/dwhWXupjXEyEpIlOz0LnbcKGWYn8dpO5SO7gyGa3jj7M6k/W2nQsuhGb+oOge7
	 vtDuNyYmOw1bJTRkukincjI77PEDJNmTvZiYbZ/drwRenNd3EmBsAAn9iKxz8hiyraXh/
	 dWKDMia4KqYQgCyY7Au3q4Y/HBKE3tO3O2muprg4ZFeerJI8LtW9JRgVMxo5I5WlZ8w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662512;
	bh=AMUGLMRAbSStI6HQH+ui4MR5plHrQw6+hkXhHr/KgZQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lnW+TknKSwRrneKWp7tJOoaQD7EuO1XBzvXcsPyJmV1KI87R5IRP4GV4f/UH+RK0N
	 UVwcgBku8SPVUXX2pePOCsG/jceG+H1EGISGWjPZEPgCRUn8qpC2tIajV/dZ6Db8Z1
	 Z9jC4KTVFpZN80fx9fC4rfTy4IlVYR18Ph4b50wLOcpBssuh8ElbcGD8cFwaHSkWFo
	 yliOmgOC8TyjwSft8pwspoPTElS5fu51ICy7atW7/XUXsywzFe4+hEQWSNv7k/HV4I
	 jau9JHS8T1VC/4gHawuiiSurX2dXMcqD3TiT6TJME7sAxIeeKwqjRmYMOH4VJkra1A
	 WgcIC0VxTinHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D62B0406EF;
	Mon,  7 Dec 2026 16:55:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 49BDA158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 46EA580F49
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cmi7ufjru_EB for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 19B8C80EF9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=D8dhPTgE
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 19B8C80EF9
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:08 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so2697494f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662507; x=1797267307;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AMUGLMRAbSStI6HQH+ui4MR5plHrQw6+hkXhHr/KgZQ=;
 b=D8dhPTgEgxfC7nUkmRHqr5DearU89rXeQqgG7Yhu57jbhKBGYJFcUjOTREiWhhjbcX
 Z/eVHdomKiE7C55d6CoBgTTfNKhaRxAnY3DJlGKDvN0osfPEuBp65uACj4Rlsza/bmGK
 50gNqlmPeoMh8fqrZaCbZw10KkNLN9nbyejq8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662507; x=1797267307;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AMUGLMRAbSStI6HQH+ui4MR5plHrQw6+hkXhHr/KgZQ=;
 b=xjUAjo6nMRqly3c0q/Oz5mdVxJrKerLyiIfMFSF2oLurenB9fBYsxWD4r3SdLkKezf
 dFYcnXQb9MoigFCE92xoAKjN25zxfm0xLPq4c//ZjyPxGDpoz3ROwLldogNSiF3cByI9
 CWmhcpxlckcs3djOLLKETxw4aKKydD/kqDcqTPefjnveN5+mSpnrxkTs4NQVkWnhHIv8
 YxG/IxuzbY+CClOA0xJsAISKa287J9KsA4dhWQGPPqV/FGa0TCsC8KR6AsQ/Od5iS5Zk
 YBErL434d1Cj3rTPP3IDVmu6Z57mYCTweaGIJBSmN+SFKg14eAfLPf/pn2OCeUZ+k5ga
 5DAw==
X-Gm-Message-State: AB4q+uFGjsZ8QmJJ2XUo1v74zTOdhJq2CvlFpuflX95qAxetPwHzOFcw
 Yx4lMxsvZrEyGYTK24VXbMJBx60+haeqUxY3M2jNxGMyKNiv65VJiCDped5dmgoNWCNMY4lso3E
 VX5/x
X-Gm-Gg: AZFdTZfVTclUIiV3GgAh7mD2jPw0t7IAd/Wve0GuJvSsSFvm3kenC7tKvpeEaUw+bPT
 EwSEdYtWjCDrqzJUH7+9sIeGZ8imCvdrPx29YNYLPLQBTtLRA2TguhVZbEWWx28KyyxPGDyjfXG
 3R6BjSmwraaLI2ndSpIVDfaKra3uj1l7rUPtkuv8hFUTB51wbCvbFu3N7tr/T+j98nxHFTrXF+O
 qouvq4kJnHhtpHpQoudEuHmdtqwiAqiGoxz9I5NlwG0V1IXBmCPEvoy0LlQ7fQJ2Rw3A8dX5XSg
 D3Gf6myP8dqGVaL1yJeUMoGVyhsMdESFL/ol5nOlpSxgtpTf3W09ZSI33SLUuSbsSldy+q4KMPA
 5N22YV1HWrfc8AbjJ5iNEGkC5jQ2Kl1g25K7rsfzOw3UQ973Vd7qtWNcWPjwhzc3aBPNiqOrTgE
 t82EZNc3DA/mLotxkYpcQh+bLPwYYdG9WQOd6LvvFTgB7Nwy6jP/75pLQHM3S3R1Vl6AWqoITal
 4Mn4p8+xe7+lHrZRw7EmzNDj5V0vB80J4HzM+GtD5NikhHvf+nUr6s8Td6w1fZHWDWCaCEieqGL
 lom5+/QXiBcNaAvpDIWoZ+1+7xcc35gJhz2MEahPFJHmff9wyEfokxuanNrYP2VdNc4jFEabbvr
 JCrdwPkGKmP2ZwoHeCSqXH3RkPXESxy0ViuvS3kL3kzZ0UDMuYewCr3ZtYWtQRoTEgy8GSyETLT
 q9uJ3dtBqUdGH3fCI685mpB6KRIQ==
X-Received: by 2002:a05:6000:2012:b0:49d:7e8c:e8a2 with SMTP id
 ffacd0b85a97d-4d1ead4f9admr21750933f8f.33.1796662506427; 
 Mon, 07 Dec 2026 08:55:06 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:06 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 David Lechner <dlechner@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 Julien Stephan <jstephan@baylibre.com>, Minkyu Kang <mk7.kang@samsung.com>,
 Tom Rini <trini@konsulko.com>, Ye Li <ye.li@nxp.com>
Subject: [PATCH v4 00/12] video: add the video link framework and the Samsung
 DSIM bridge
Date: Mon,  7 Dec 2026 17:54:47 +0100
Message-ID: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the video link framework, which connects the video
components through the device tree graph, and on top of it the
Samsung DSIM bridge and the Synaptics R63353 panel drivers. The mxsfb
driver is updated to use them on the i.MX8MM and i.MX8MN, and the
frame buffer set up by U-Boot can be handed over to the kernel as a
simple-framebuffer.

This is v4 of "Support display on the BSH SMM S2/PRO boards" [1],
now split per subsystem as requested by Fabio Estevam [2]. This
series depends on "phy: dphy: align the MIPI D-PHY helpers with
Linux". A branch with all of them applied is available at [3].

Tested on the BSH SMM S2 PRO.

[1] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amarulasolutions.com
[2] https://lore.kernel.org/r/CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=kA0hzCFaAMK7DvHg@mail.gmail.com
[3] https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v4

Changes in v4:
- Add the video link stubs for the builds without CONFIG_VIDEO_LINK
- Add the video_bridge_check_timing() stub for the builds without
  CONFIG_VIDEO_BRIDGE
- Keep the framebuffer size calculation for the legacy display
  binding and reserve the maximum size only with the video link
  framework, as suggested by Fabio Estevam
- Make the driver depend on ARCH_IMX8M to fix the allyesconfig build
- Use the PLL reference frequency limits of the driver data
- Set the stop state counter
- Adjust the HFP to the number of lanes as the Linux driver does
- Use the reset delays of the Linux driver
- Drop the redundant exit sleep mode command from the init sequence
- Change the Kconfig option from tristate to bool
- Split from the "Support display on the BSH SMM S2/PRO boards" series

Changes in v3:
- Set the command allow value and clamp the porches and the sync
  length as the Linux driver does
- Get the PLL input frequency from samsung,pll-clock-frequency
- Set the pixel clock to 63.861 MHz to get a refresh rate of 60 Hz,
  as in the changes submitted for the Linux driver

Changes in v2:
- Look up a device as a bridge before looking it up as a DSI host
- Reword commit message
- Add patch, split from "video: Update mxsfb video drivers for
  iMX8MM/iMX8MN display"
- Add patch, split from "video: Update mxsfb video drivers for
  iMX8MM/iMX8MN display"
- Move the coding style fix and the DE polarity change to separate
  patches
- Bind the DSI host to the DSIM node and drop the
  "samsung,sec-mipi-dsi" compatible
- Fix typo in a comment

Dario Binacchi (4):
  video: mxsfb: add missing space after if
  boot: fdt_simplefb: add a debug message
  video: mxsfb: support simple frame-buffer
  video: bridge: samsung: support simple frame-buffer

Michael Trimarchi (8):
  video: Add video link framework
  video: bridge: Add check_timing interface
  video: dsi_host: add disable host interface
  video: mxsfb: set the DE polarity from the display timings
  video: Update mxsfb video drivers for iMX8MM/iMX8MN display
  video: Enable DM_UC_FLAG_SEQ_ALIAS for display and bridge
  video: bridge: Add Samsung DSIM bridge
  video: Add Synaptics R63353 panel driver

 boot/fdt_simplefb.c                        |    2 +
 common/stdio.c                             |    4 +
 drivers/video/Kconfig                      |   13 +
 drivers/video/Makefile                     |    2 +
 drivers/video/bridge/Kconfig               |   14 +
 drivers/video/bridge/Makefile              |    1 +
 drivers/video/bridge/samsung-dsi-host.c    | 1580 ++++++++++++++++++++
 drivers/video/bridge/samsung-dsim.c        |  165 ++
 drivers/video/bridge/samsung-dsim.h        |   20 +
 drivers/video/bridge/video-bridge-uclass.c |   11 +
 drivers/video/display-uclass.c             |    1 +
 drivers/video/dsi-host-uclass.c            |   10 +
 drivers/video/mxsfb.c                      |  145 +-
 drivers/video/synaptics-r63353.c           |  226 +++
 drivers/video/video_link.c                 |  448 ++++++
 include/dsi_host.h                         |    8 +
 include/video_bridge.h                     |   26 +
 include/video_link.h                       |   46 +
 18 files changed, 2700 insertions(+), 22 deletions(-)
 create mode 100644 drivers/video/bridge/samsung-dsi-host.c
 create mode 100644 drivers/video/bridge/samsung-dsim.c
 create mode 100644 drivers/video/bridge/samsung-dsim.h
 create mode 100644 drivers/video/synaptics-r63353.c
 create mode 100644 drivers/video/video_link.c
 create mode 100644 include/video_link.h

---
base-commit: 60987ba360fad3525dfd3c6c156405ecc1235eb2
branch: imx8mn-bsh-smm-s2-display-v4-video

-- 
2.43.0

