Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEAB606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iphmzFdi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 41BD38236C;
	Fri, 18 Dec 2026 14:19:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DmfCoLTvrHfj; Fri, 18 Dec 2026 14:19:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F34B8231D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603574;
	b=Z8YPCxhocEJlsqSCx33jMRVbmvA9gSoGHOmtTa/8RQnjTFfRgiW53258h1Th3hIFt3tf
	 odUdPTDM1e5++cDtDogNjelnWYBokjh5HPCe4AF5DNcfvfljhdo5K1ebDwVlzoPgQv44B
	 Y8EH0ZHVv/Qh/HUflMc388lzlimzw97pX8///NUKhZBrkPyajbVrF97PzQT6SUg/llScS
	 NjvFYWNX3fpbjtnZZs6xp3SDaZe9O8uxzkI/Kvvgkh4suQ6S46k6NrkumFBK2wjVItU6S
	 TG9GtPrBAZjCyl7Cmuo3Jjx7S9oLpK57vv3HCIA0aFq1SQaY42tAoSAVJOFSSttBUDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603574;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LM3qsFgCMKSmP6uTvtzpgHH9CnKo0SQvOkomhUj/tIU=;
	b=gwbEC62+xY4/5mNV4mAka5ZKffMqgO7ssPTyNK6Sk/YcI4BXXjWw8cGbCxkqW3Va0mUz
	 XVj3/iyJdIcrb03JeyyAnKNu3d3bYQXZEMqY/xbF40af5OWy5zPgGC0LTb2v8MHvY9Kqf
	 GGyiNQi0i/5hx3TU/OEkxfTtjSFmjakRJ+UHCjqWyifNNc3geJ5agHG6VsSz6qWC/G0dG
	 ltDLmVxKegJhj3kGlDq837s2pNhiPUh6LaMZnfqSjxGj742DSw8fJT1a/OIw8+6NPpf/y
	 BRIun7kb0mHQmgu2Y14lFDAWKQJzZHy+0Fno2kXFcBHFVULUGRFOCscgzBuVK5WJtFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603574;
	bh=LM3qsFgCMKSmP6uTvtzpgHH9CnKo0SQvOkomhUj/tIU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iphmzFdilQh8gSzCPC0CAdzPJyJFzvC0/ymXZwvom3fA+hc8zZcbs2H0wQs5o5JBs
	 yEFTy/alg5pk43Md26X0VUCShiodYyiUPTyiE3ZVLW4IEW/83eplIm/OHJT1juNIA9
	 nd09cflZu2HeygaDU0cUkBmUP8ZwzHdwzwgR9QE2uQqkWJTDDBIKjzzHnB5BBtUyLg
	 Ap/DGWBThyiPbYnzUmzxraaWuQVoaqSeD6apt0RIZDwAlc6P7ETU0MEhFFfGSCgVuc
	 thipXrsW5A+oWMvnMydk0M/pzoc0WWf5+QI5NkYGpQcdtUrxVG4xPjXDiJwIEVkjeD
	 SUUSio35ZXf4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F34B8231D;
	Fri, 18 Dec 2026 14:19:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CB44025C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BD4EC60833
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m09knWHxH9t0 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF485606F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CF485606F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:19 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1B-00ASNf-2l;
 Fri, 18 Dec 2026 14:29:05 +0100
From: John Crispin <john@phrozen.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vignesh R <vigneshr@ti.com>
Cc: Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 00/16] arm: add the DSP Group DVF99 and the Grandstream HT813
Date: Fri, 18 Dec 2026 14:28:43 +0100
Message-Id: <20261218132859.1113365-1-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 14:19:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the DSP Group DVF99, an ARM926EJ-S SoC for IP phones
and analogue telephone adapters, and a first board, the Grandstream
HT813. The vendor ships U-Boot 2012.04.01 with a first stage of its
own. This series uses neither: after the mask ROM, all code is U-Boot.

The mask ROM reads an image from offset 0 of the SPI NOR flash, or
from XMODEM if the flash holds no valid image. The image has a header
with the size and the CRC32 of the payload, and the payload can have
at most 15764 bytes. The SPL is that payload. It uses the SPL
framework without driver model, starts the PLLs and the SDRAM, and
loads U-Boot with the read and XMODEM functions that the ROM exports.
U-Boot carries the same header. Patch 13 adds it as the mkimage type
"dspgimage", and binman writes the two files of the board.

The drivers are clk, reset, sysreset, serial, pinctrl with GPIO and a
spi-mem driver for the QSPI controller. The timer is an SP804; patches
1 and 2 fix two defects of that driver that this board shows.

No device tree and no bindings exist for this SoC, so the series adds
a dtsi with the nodes that U-Boot uses and text bindings for them.
Support for the board in OpenWrt is ready and I will push it to
OpenWrt.

The drivers are new code. The register layouts and the set-up
sequences follow the GPL sources of the vendor. The pad table of the
pin controller comes from the vendor U-Boot and carries the DSP Group
copyright.

Tested on a Grandstream HT813 with the Ethernet series on top: boot
from flash, flash read, erase and write, boot of an OpenWrt FIT image.
The XMODEM path of the SPL ran on an earlier revision. This series
alone, without network, is build tested.

Ethernet follows in a second series, "net: add Ethernet support for
the DSP Group DVF99". It needs a fix in the MDIO uclass.

John Crispin (16):
  timer: sp804: enable the clock
  timer: sp804: handle the wrap of the counter
  dt-bindings: add the DSP Group DVF99
  arm: add the DSP Group DVF99
  clk: add a driver for the DSP Group DVF99
  reset: add a driver for the DSP Group DVF99
  sysreset: add a driver for the DSP Group DVF99
  serial: add a driver for the DSP Group DVF99 UART
  pinctrl: add a driver for the DSP Group DVF99
  spi: add a driver for the DSP Group DVF99 QSPI controller
  mtd: spi-nor: eon: add the EN25QX128A
  arm: dts: add the DSP Group DVF99
  tools: mkimage: add the DSP Group image type
  arm: dvf99: add an SPL
  board: grandstream: add the HT813
  doc: board: add the Grandstream HT813

 MAINTAINERS                                   |  11 +
 arch/arm/Kconfig                              |  31 +
 arch/arm/Makefile                             |   1 +
 arch/arm/dts/Makefile                         |   2 +
 .../dts/dvf99-grandstream-ht813-u-boot.dtsi   |  51 ++
 arch/arm/dts/dvf99-grandstream-ht813.dts      |  80 +++
 arch/arm/dts/dvf99.dtsi                       |  86 +++
 arch/arm/mach-dvf99/Kconfig                   |  32 ++
 arch/arm/mach-dvf99/Makefile                  |   8 +
 arch/arm/mach-dvf99/boot_params.S             |  14 +
 arch/arm/mach-dvf99/cpu.c                     |  58 ++
 arch/arm/mach-dvf99/include/mach/hardware.h   |  16 +
 arch/arm/mach-dvf99/include/mach/spl.h        |  41 ++
 arch/arm/mach-dvf99/spl.c                     | 539 ++++++++++++++++++
 board/grandstream/ht813/Kconfig               |  12 +
 board/grandstream/ht813/MAINTAINERS           |   8 +
 board/grandstream/ht813/Makefile              |   7 +
 board/grandstream/ht813/ht813.c               |  11 +
 board/grandstream/ht813/ht813.env             |   4 +
 board/grandstream/ht813/spl.c                 |  16 +
 boot/image.c                                  |   1 +
 common/spl/Kconfig                            |   2 +
 configs/grandstream_ht813_defconfig           |  49 ++
 doc/board/grandstream/ht813.rst               | 101 ++++
 doc/board/grandstream/index.rst               |   9 +
 doc/board/index.rst                           |   1 +
 .../clock/dspg,dvf99-cmu.txt                  |  28 +
 .../pinctrl/dspg,dvf99-pinctrl.txt            |  59 ++
 .../serial/dspg,dvf99-uart.txt                |  15 +
 .../spi/dspg,dvf99-qspi.txt                   |  36 ++
 drivers/clk/Kconfig                           |   9 +
 drivers/clk/Makefile                          |   1 +
 drivers/clk/clk-dvf99.c                       | 437 ++++++++++++++
 drivers/mtd/spi/eon.c                         |   1 +
 drivers/pinctrl/Kconfig                       |   9 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/pinctrl-dvf99.c               | 446 +++++++++++++++
 drivers/reset/Kconfig                         |   8 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-dvf99.c                   |  73 +++
 drivers/serial/Kconfig                        |   7 +
 drivers/serial/Makefile                       |   1 +
 drivers/serial/serial.c                       |   2 +
 drivers/serial/serial_dspg.c                  | 252 ++++++++
 drivers/spi/Kconfig                           |   9 +
 drivers/spi/Makefile                          |   1 +
 drivers/spi/dvf99_qspi.c                      | 487 ++++++++++++++++
 drivers/sysreset/Kconfig                      |   7 +
 drivers/sysreset/Makefile                     |   1 +
 drivers/sysreset/sysreset_dvf99.c             |  62 ++
 drivers/timer/sp804_timer.c                   |   6 +-
 include/configs/ht813.h                       |  11 +
 include/dspg_image.h                          |  30 +
 include/dt-bindings/clock/dspg,dvf99-cmu.h    |  60 ++
 include/dt-bindings/reset/dspg,dvf99-cmu.h    |  52 ++
 include/image.h                               |   1 +
 tools/Makefile                                |   1 +
 tools/dspgimage.c                             | 140 +++++
 58 files changed, 3444 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/dts/dvf99-grandstream-ht813-u-boot.dtsi
 create mode 100644 arch/arm/dts/dvf99-grandstream-ht813.dts
 create mode 100644 arch/arm/dts/dvf99.dtsi
 create mode 100644 arch/arm/mach-dvf99/Kconfig
 create mode 100644 arch/arm/mach-dvf99/Makefile
 create mode 100644 arch/arm/mach-dvf99/boot_params.S
 create mode 100644 arch/arm/mach-dvf99/cpu.c
 create mode 100644 arch/arm/mach-dvf99/include/mach/hardware.h
 create mode 100644 arch/arm/mach-dvf99/include/mach/spl.h
 create mode 100644 arch/arm/mach-dvf99/spl.c
 create mode 100644 board/grandstream/ht813/Kconfig
 create mode 100644 board/grandstream/ht813/MAINTAINERS
 create mode 100644 board/grandstream/ht813/Makefile
 create mode 100644 board/grandstream/ht813/ht813.c
 create mode 100644 board/grandstream/ht813/ht813.env
 create mode 100644 board/grandstream/ht813/spl.c
 create mode 100644 configs/grandstream_ht813_defconfig
 create mode 100644 doc/board/grandstream/ht813.rst
 create mode 100644 doc/board/grandstream/index.rst
 create mode 100644 doc/device-tree-bindings/clock/dspg,dvf99-cmu.txt
 create mode 100644 doc/device-tree-bindings/pinctrl/dspg,dvf99-pinctrl.txt
 create mode 100644 doc/device-tree-bindings/serial/dspg,dvf99-uart.txt
 create mode 100644 doc/device-tree-bindings/spi/dspg,dvf99-qspi.txt
 create mode 100644 drivers/clk/clk-dvf99.c
 create mode 100644 drivers/pinctrl/pinctrl-dvf99.c
 create mode 100644 drivers/reset/reset-dvf99.c
 create mode 100644 drivers/serial/serial_dspg.c
 create mode 100644 drivers/spi/dvf99_qspi.c
 create mode 100644 drivers/sysreset/sysreset_dvf99.c
 create mode 100644 include/configs/ht813.h
 create mode 100644 include/dspg_image.h
 create mode 100644 include/dt-bindings/clock/dspg,dvf99-cmu.h
 create mode 100644 include/dt-bindings/reset/dspg,dvf99-cmu.h
 create mode 100644 tools/dspgimage.c


base-commit: 7f0813d8a879f006d19b7ed9fca3c8b4a1d828b2
-- 
2.34.1

