Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F80B606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 19:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oXeLERBT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdt6aTCZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DEB1780574;
	Tue, 29 Dec 2026 19:28:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YdrS-KkJfvLG; Tue, 29 Dec 2026 19:28:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D6A8680653
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798572486;
	b=dWHjJsyEDD/PW5iq8P6rmO8Ckpd8E6b2t4Pvv9cRwuKoNBu4p+s7CUDRTB4nDiU7w4gO
	 iL8g2RYP9+x/poC0WMUNzUrwwxBfMcIFHlo+Aju46OPuIjlOpHKtvb+/F4kP3cXHUnGZh
	 k+uF+zV7i0Kf3GuFJrUcwzttbcSnnUGUXY4uqYUwSdD2zzT4eortdrqru/Vr+xwd/OGMS
	 Z1PiocTbYuffjNOABk4J/1UUdDFdXVW1u00+bQrTOFPP9N6K7mnqSTgClnOvtu68Al3od
	 hVNmcYcdn8DpPs5jbtjr47872vKs/SbY/HXrqBiZSMDIQ9x1q8gtvoEyjz1bkbrR65Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798572486;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yooo2kdAcX2p02bJ55dKG25FIBf7H4sGPdsWP8CQMWg=;
	b=jLPOayCEW89mQ1lVSLw74uYzbuyMTs8jG2xrE74ZfXwl12hVSaG8BY7wr8zp1XWOnpG8
	 O8up83FSg2ODWG9Wj/JgCflN9DGK8E525/nN6sYtubAQzElQu4i6c52owuJ2ZzFnwWtAf
	 fmAGeKMdCxK+9Ca7ASDCsX9/4JbT5PkG8T++XXQ/SyVN9HTdBkkjZkdgkWPoqGCGsySxb
	 HCd5rGxwHxPsjOHUEYUpwOleyUgXS1PorOMJJBmw2/6TiBlkF6jSG3vRdmLRe3VR6stue
	 3r54LCbM9rEm/LYjk/C7gGKQ73hvqAzWGO124CAAL6VFyNfzBzjkvgDfI4hipak97Vw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798572486;
	bh=yooo2kdAcX2p02bJ55dKG25FIBf7H4sGPdsWP8CQMWg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=oXeLERBTXSGiAlOE5AmKfGJDnkONUf4i3rgnn5Dy78Vdk2iuK/4nJBK45814Ql4iT
	 bvl5sCZ16RP4uYr20/YaJHnw9ECp6oiun/mcNYB+sy3M3O80PzRcatH6FqBCjbWciw
	 aWGT51xpXdlv02LJ2vtmCgqd6RuS7SMOrCPLoKwml/F7tu3ju1eOXdtnz6LY39kiZI
	 WmYb8Q8cRHEMRYMkIfDiG7BsAAM+vlFR+KSxWkxg55dnDk2ZCphmxxoh2Lgdt9bn4q
	 1xcDuyw/7YlRwtCX7kOLQmjWzeh7HsuNUUTqHE9ZzFwigyhSwKLp8K1h0xW9fQISI5
	 +U6joILBOsgjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6A8680653;
	Tue, 29 Dec 2026 19:28:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C1AED7
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:28:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7DC5E40368
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:28:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OD96uxvc0-9y for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 19:28:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6CA2B40357
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=qdt6aTCZ
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com
 [IPv6:2607:f8b0:4864:20::122f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6CA2B40357
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:28:03 +0000 (UTC)
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1d46385cc95so3805743c88.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798572482; x=1799177282;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yooo2kdAcX2p02bJ55dKG25FIBf7H4sGPdsWP8CQMWg=;
 b=qdt6aTCZyNyqyROwEgdkqKDu/sKliFEqT2fpltMR3Ji83yrhiIy6hE0XJWNvzs5b5J
 otsbfaVp2aktu+KHacT9daed7hai3gvifRzsfWnZui50FVDqhKNWJlXDRMU6PRzffep0
 l+wj0/pcnjPRNxj5NxnkEOaAB5tHi9qSmi7Q3uWt1cxd3PFC1ukvOuar8vBmBOBHbHyT
 lzBIzxY9vDZ/ce8EMqVB5lazuK5AtG7qJZMD5uLR+iAUOWhkU+Q5qMxBNLqghgFaMtoQ
 R2ztrHFQD8CyO4HMNIKcEkM59izz1WxBOLc/fIvKiRfwou8R2qLDl7v5z8v/mpJxfSBk
 6s5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798572482; x=1799177282;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yooo2kdAcX2p02bJ55dKG25FIBf7H4sGPdsWP8CQMWg=;
 b=kEkm9BIcV1WppME3Q6XcL1gwGxR7fsKiwbKDvuA4mNiieM6ZUKVg6LDZpVUHXIDYpM
 wmDLF2ky+nF696SPaPmiESohKK9HP0Rt4RiwyoJP7DR4qwTS8GX/yqo55WsxNgVCHJ/V
 Cj0m1EOR1nY+qQIwGqDTddgZV0PxJZkpiBNQ2WIC9R2QAdLlV5YfO29nBxQODIyuCYQB
 sbkTVbGY7VygeAqyJeR+ChB8tBtHeRlRlWcpA51icyq7W+MUTXibi1KaY4dnXmq9d4zA
 0jpxlNmp26xHPccA1cm/S41hFix1G8ImfUQ55fANodRMBeq4THd4JzTlGDyKn82L9vvF
 YVjw==
X-Gm-Message-State: AB4q+uFPb4OFGwM+6jne5Ixzn8Kmb3m9yC50GXdd/PNoTQA5nB0Bkwfo
 J+9A3QRx0D4HA8vUILrdJtqV54+BGLqFO1VXIFoCkDv4v/MXEjIJThbh
X-Gm-Gg: AZFdTZcFALuBHK23wQmkgLtfwbkQ/wWTYH7OqEpQ+koQV+fyultP39B6QXbdr9BmTxz
 ZfV+L/L0sZP5FTvwnZUn9Bs3UfI4++aNU+2h+9Y9yQK02tVhXMKjtcbUdUtkqQdlVxJmi6Jo+8w
 DqF3QQaufgOvmEvhkgMqlfRyTcZFi1U/9hmW6NZoZEeMjEAAhdogNmBNH7+vyrnlhsoeKDGqKia
 Q3EwfCpRcD5d9k1rgVIsxMdpyL4z4xVf2ZudPsNSuf7Pqs0MaVVcA2f9YkBr5G3d0ldzysM2wXQ
 5p8c2IfjPv+0XYyj4JkJS9ulLxNmPyKZR6L3D+PXbzp6tfNhc5IIFfGCyY31mu8hOT+sYmjAsNA
 r3skmu7xyrk+ujEgN0zkQ2MQ5+OKubMZESAR9vwgCDBhmILsfdfRqlyzhIxGilhl0u0psBCyzxw
 cD/JxWgiQfN6anUiYQXi8M6ba38nznQ9e7aGKHKPf2Oe3Tf+AE7eVEgUgsi8TcfrZIfPSMtWUFI
 1nNnCz6qKPqJQcP8nHnc2st8nCrig96edQACE/HhJHXlS5w8hU+ImKTd6iXsrgdNA1qC/z8neBg
 DaK49mgeNjLEaY/o3lHBuJfkTSdXyAUlYU4ZE5WMH9ex1t1/ZmOycqGOcbdZTahMWYPdJ0arvjC
 c8aqUKX6s5dd4xWwMKQEd/wHW+a/ltpGi+n+oywqgJOh2yNJieTAoDHPjMJ7ABEscdQ==
X-Received: by 2002:a05:701b:451a:20b0:1bb:163b:d71a with SMTP id
 a92af1059eb24-1c9b76f9574mr20736932c88.6.1798572482136; 
 Tue, 29 Dec 2026 11:28:02 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net
 ([2804:1b3:a801:fbf1:1567:e0d7:328e:c458])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c153320c87sm97444882c88.0.2026.12.29.11.28.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:28:01 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: trini@konsulko.com
Cc: u-boot@lists.u-boot-project.org, Fabio Estevam <festevam@gmail.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Matheus Barbosa <matheus.barbosa@toradex.com>,
 Leonardo Costa <leonardo.costa@toradex.com>
Subject: [GIT PULL] Please pull u-boot-imx-next-20261229
Date: Tue, 29 Dec 2026 16:27:57 -0300
Message-ID: <20261229192758.617096-1-festevam@gmail.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit 76e22b74997a8346a8b63cb51d92fb73041d01a3:

  Merge tag 'net-next-20261224' of https://git.u-boot-project.org/u-boot/custodians/u-boot-net into next (2026-12-24 13:01:12 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-imx.git tags/u-boot-imx-next-20261229

for you to fetch changes up to 68dc9c52484311eb8d2164691d92214a77267be8:

  arm: mxs: Enable LTO for i.MX23 and i.MX28 (2026-12-29 13:36:12 -0300)

u-boot-imx-next-20261229
------------------------

CI: https://git.u-boot-project.org/u-boot/custodians/u-boot-imx/-/pipelines/2618

- Added initial U-Boot support for the Toradex OSM iMX93 and iMX91
  modules on the OSM Development Board.
- Added an i.MX8MM/i.MX8MN display block control driver and the
  supporting power domains for LCDIF, MIPI DSI/CSI, and CSI bridge/ISI.
- Enabled link-time optimization on i.MX23 and i.MX28, reducing SPL size
  by 720 bytes (8.6%) on mx23evk and 200 bytes (2.6%) on mx28evk with
  GCC 13.3.0.
----------------------------------------------------------------
Fabio Estevam (1):
      arm: mxs: Enable LTO for i.MX23 and i.MX28

Leonardo Costa (1):
      board: toradex: Add initial support for OSM iMX93

Matheus Barbosa (1):
      board: toradex: add initial support for OSM iMX91

Michael Trimarchi (1):
      power: domain: add i.MX8MM/i.MX8MN display block control driver

 arch/arm/Kconfig                                   |    2 +
 arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi     |    5 +
 arch/arm/dts/imx91-toradex-osm-dev.dts             |   22 +
 arch/arm/dts/imx91-toradex-osm.dtsi                |  303 +++
 arch/arm/dts/imx93-imx91-toradex-osm-common.dtsi   |  529 ++++++
 .../imx93-imx91-toradex-osm-dev-common-u-boot.dtsi |   89 +
 .../dts/imx93-imx91-toradex-osm-dev-common.dtsi    |  323 ++++
 arch/arm/dts/imx93-toradex-osm-dev-u-boot.dtsi     |    5 +
 arch/arm/dts/imx93-toradex-osm-dev.dts             |   22 +
 arch/arm/dts/imx93-toradex-osm.dtsi                |  357 ++++
 arch/arm/mach-imx/imx9/Kconfig                     |   12 +
 board/toradex/osm-imx91/Kconfig                    |   36 +
 board/toradex/osm-imx91/MAINTAINERS                |   15 +
 board/toradex/osm-imx91/Makefile                   |    9 +
 board/toradex/osm-imx91/lpddr4_timing.c            | 2000 ++++++++++++++++++++
 board/toradex/osm-imx91/osm-imx91.c                |   13 +
 board/toradex/osm-imx91/osm-imx91.env              |   21 +
 board/toradex/osm-imx91/spl.c                      |  107 ++
 board/toradex/osm-imx93/Kconfig                    |   36 +
 board/toradex/osm-imx93/MAINTAINERS                |   15 +
 board/toradex/osm-imx93/Makefile                   |    9 +
 board/toradex/osm-imx93/lpddr4_timing.c            | 2000 ++++++++++++++++++++
 board/toradex/osm-imx93/osm-imx93.c                |   13 +
 board/toradex/osm-imx93/osm-imx93.env              |   21 +
 board/toradex/osm-imx93/spl.c                      |  126 ++
 configs/toradex-osm-imx91_defconfig                |  153 ++
 configs/toradex-osm-imx93_defconfig                |  151 ++
 doc/board/toradex/index.rst                        |    2 +
 doc/board/toradex/osm-imx91.rst                    |  117 ++
 doc/board/toradex/osm-imx93.rst                    |   67 +
 drivers/power/domain/Kconfig                       |    7 +
 drivers/power/domain/Makefile                      |    1 +
 drivers/power/domain/imx8m-blk-ctrl.c              |  355 ++++
 drivers/power/domain/imx8m-power-domain.c          |  166 +-
 include/configs/toradex-osm-imx91.h                |   17 +
 include/configs/toradex-osm-imx93.h                |   17 +
 36 files changed, 7142 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi
 create mode 100644 arch/arm/dts/imx91-toradex-osm-dev.dts
 create mode 100644 arch/arm/dts/imx91-toradex-osm.dtsi
 create mode 100644 arch/arm/dts/imx93-imx91-toradex-osm-common.dtsi
 create mode 100644 arch/arm/dts/imx93-imx91-toradex-osm-dev-common-u-boot.dtsi
 create mode 100644 arch/arm/dts/imx93-imx91-toradex-osm-dev-common.dtsi
 create mode 100644 arch/arm/dts/imx93-toradex-osm-dev-u-boot.dtsi
 create mode 100644 arch/arm/dts/imx93-toradex-osm-dev.dts
 create mode 100644 arch/arm/dts/imx93-toradex-osm.dtsi
 create mode 100644 board/toradex/osm-imx91/Kconfig
 create mode 100644 board/toradex/osm-imx91/MAINTAINERS
 create mode 100644 board/toradex/osm-imx91/Makefile
 create mode 100644 board/toradex/osm-imx91/lpddr4_timing.c
 create mode 100644 board/toradex/osm-imx91/osm-imx91.c
 create mode 100644 board/toradex/osm-imx91/osm-imx91.env
 create mode 100644 board/toradex/osm-imx91/spl.c
 create mode 100644 board/toradex/osm-imx93/Kconfig
 create mode 100644 board/toradex/osm-imx93/MAINTAINERS
 create mode 100644 board/toradex/osm-imx93/Makefile
 create mode 100644 board/toradex/osm-imx93/lpddr4_timing.c
 create mode 100644 board/toradex/osm-imx93/osm-imx93.c
 create mode 100644 board/toradex/osm-imx93/osm-imx93.env
 create mode 100644 board/toradex/osm-imx93/spl.c
 create mode 100644 configs/toradex-osm-imx91_defconfig
 create mode 100644 configs/toradex-osm-imx93_defconfig
 create mode 100644 doc/board/toradex/osm-imx91.rst
 create mode 100644 doc/board/toradex/osm-imx93.rst
 create mode 100644 drivers/power/domain/imx8m-blk-ctrl.c
 create mode 100644 include/configs/toradex-osm-imx91.h
 create mode 100644 include/configs/toradex-osm-imx93.h
