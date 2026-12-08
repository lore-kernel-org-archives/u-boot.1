Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED93606A32F
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Is5WrBfK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8rnLHGD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 609D24041A;
	Tue,  8 Dec 2026 12:50:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CADi8zyZL7y0; Tue,  8 Dec 2026 12:50:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D35A40553
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734222;
	b=Dr9KqKauhjDro8w0XWVHg7HNemni2n1MZBVm0UpgZFGSChIdTDHXRrGGby8w8N6ICyBV
	 O/h82TOvkKUT+szqcPSqWBVyPN+LNTl/180AFHgIbPVcrHx6ChRzm0t3cDWir+LV7okE6
	 HqIbk56zJNdpTrNMo0EdGzQ1AYcE86p42GNIRsYttDyaeS967Y13T3BCQi+xNpj4uep0Q
	 yF3GNk/QL5UIexYbbnjBjWE/uaK2OxZQCK6+OWNlYM4PG57y/RutIQBwbCaacBRjSrr+k
	 mQqwaAuXHAfcgY2++IKeOxULF4gX2FagJ7OlDKENuqpgCfvXD3sBoLmFhGIPMVFGhFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734222;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=e8ySMd8s192e/NQlayhlcIBx+DBHVEU3ZuprJ/u9O5s=;
	b=rhwxJBsTFnQ136Tq0jCFjOZz+MjjSHtdVYTXHQ8IHKzBx5+LOsValeVPj0L8vQZ3fPC+
	 sIfEUdguJW+wHsItyTALQiXBP2auuU/teHd0kGRX9TPjgEZPtsXmyVFVS1UFEbfc8F44d
	 rnQDhqtmyz/vSaQt9pQSBakHZFYhVUeXTwfO4p7mROaCz7L/w5yBUw21CD5MszHROFt9B
	 pWVYSnswEByJlAzFBYJEo2+Qew0VBD2NyKDz5oJb9rN+ttx2TGmbmFci2UOP6YvvP8YJ8
	 F9JmfbigKmgUWzvttcRHVQ/sNA/0a9GSXK8Lf3hqkJeO0m0metzE79MOOYAPA+yBgcA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734222;
	bh=e8ySMd8s192e/NQlayhlcIBx+DBHVEU3ZuprJ/u9O5s=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Is5WrBfKvnshuDxlGmJEiseyWeQRwYGgAXSla9Z2wXpYjqZ14Ut3BO/2zkSRbXmLE
	 xew6MO5ZzYMCBMJlrKc3YY0JveNsIZwP5YFz5UUyIaEIXzKmKOHoQSCiCOmtwJKMNF
	 b1vC8lWD4D3kOkEmm2IvUFHbvX47Fs50SsCjr9j0Ko5uNlUZ7OKbhOkPjfHjPepuAs
	 jhJ4vzrXuZ2/MG3M9vd9Q4X0qj93d+s/yXLmAM7vQ3B2j3oYPVr661wzHSWEIUOwBI
	 4vBypX5AiPDxDUC+LyCIFbPMk2E3sftvBmAJ6D0MMBEPC/xATKEnjZ6rQ4eNhdujqp
	 Cl84olel8amkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D35A40553;
	Tue,  8 Dec 2026 12:50:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5534295F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 523C480D5B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zpYuAxO81ViQ for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:54:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CACEC80D5A
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=bhargavdas100@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Q8rnLHGD
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CACEC80D5A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:26 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id E01DF83108; Tue,  8 Dec 2026 10:54:23 +0100 (CET)
Received: from mail-dl1-x122d.google.com (mail-dl1-x122d.google.com
 [IPv6:2607:f8b0:4864:20::122d])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 3766D83108
 for <u-boot@lists.denx.de>; Tue,  8 Dec 2026 10:54:16 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=bhargavdas100@gmail.com
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b5d5f3d5b8so803971c88.0
 for <u-boot@lists.denx.de>; Tue, 08 Dec 2026 01:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723654; x=1797328454; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=e8ySMd8s192e/NQlayhlcIBx+DBHVEU3ZuprJ/u9O5s=;
 b=Q8rnLHGDEfugihChlHBSbCoiUDo40YIOur9PFQ6306g0qY3zmHaFRdGQ4SvQ6iPlV0
 DLRTjywjlL7yIGXcf96jMqQkvJtVoHEhZnSUzrV8QV9hasfDk0YOnPVI8sqZyDF1tR+b
 HCttwP35ZBr1tQVOMyGF5FmPPoPzI/mHdBYZf9hFhYCuDpLeS1EeQ8hRlSzDeddNwtwz
 qadROmjEZBn/KiIgqaHuDLuFi7vWB+cssHlJvKNjM9JjsUtwQcy9XHBVNFCFuK6tYdas
 Hgaqz70+tCKMfV1RqXd/SmjUKQAwEL8Io8zooOXxyz5P4mTvM462bXdF5zxGrSEU0q+7
 TDuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723654; x=1797328454;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e8ySMd8s192e/NQlayhlcIBx+DBHVEU3ZuprJ/u9O5s=;
 b=tbnfpB0lTFLXaR0ZVukCB4z6YCd6aY7OaAD2LdsqUwrtJZ59mfX0eza41+Ex7StHym
 xkdUnSBp9TeqMFqDQn/Ta0orBhypmHV3OB9hupBG+yHke+K22sEIAAwa8UTl7Viu4mXT
 dfzxJrMlzaQJHy2z5JoKq4Fpca03UscXE3MCrNd7fqzZmGfAgOuIQD9dBXcqh1zNH3cm
 G38E6RH0CjqzLEJWSQgGRpZIr9DNQ0od81uImKkNetBKyp/TvlDdAZutltYFIb9vDi2/
 xyTwHB/0pstYz4uUUNQG5L45nBt08SizniFlqcVyv2GBUz0NddNFBRuRnaB8C5Vgv2NH
 NeRQ==
X-Gm-Message-State: APuU4Z8r4Msnty0rR0E+0k6Bj1VbJO3RxH6qNEzAXom7BLtosZeRO6PB
 wPKXjFEKDE94Oejuez5zeKEwiLCVRdp0LLLbawxQx3zW4CtiJg2mKvp14Z3TLrY+
X-Gm-Gg: AZFdTZd3ZvPKz/SWob6xA9/A4KvnTRdUO28FmNalL2P0qv++Yx+mZTJy0Oqc9Iu3Kel
 DfiVFH9IdXrkGbD2c7NlIUyBpv+nLcgezjMvF+aiYuSHYG8mSqavOIb6EWyW7Pivogpk1sUMh1w
 ntE17GwHUk9QxUmphknXZsJYEpF/rSae9K2n9hyp6Dp4RP1R6pHnQFEzfMtiUpdINzFE5WdjVVB
 JJiR1NeqMDPSsPwEbtSRMdqY1E6xgS5oHoUOZJ0zc9tsJo8GDoMd+y0Im99EA3PuS2K20XVk2zp
 nteUNQMRax+zQgYdT4BYcQd7VQ53zGCCCzTh5o/79Ad7eW3qYBCAOKmI0yMh6efUxdef5qmCzhE
 BXvjUYw9ru48ClLBRh6bLysJGuqe+JfFYjngAz2ZR9x5Ejmqzx3Cs82I2tpDQyLTV6O5+W5kyAf
 byWpji9VQ1+RuRWDlHG0KZElc1wfOn1onD9KWBOEShkinIGayKIZMbfzx95B3VPaHxrbRdqcvSa
 ETw6o2jGEWbMLwMBamQAafuUn4O+QBF0qikz/m5CITDKTnSvXNPMitjkgkP5RAaHkVTwWcad2vx
 JQ4rvtoQGw4sQZpsqAzmKayC9LYCz4t+MvaVx6WIhtKzdg==
X-Received: by 2002:a05:7022:10d:b0:1b3:af3a:e78f with SMTP id
 a92af1059eb24-1b5d723a8f8mr17583394c88.27.1796723653932; 
 Tue, 08 Dec 2026 01:54:13 -0800 (PST)
Received: from bhargav-Legion-Y540.. ([49.207.225.166])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm38615854c88.11.2026.12.08.01.54.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:54:13 -0800 (PST)
From: Bhargav Das <bhargavdas100@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, sjg@chromium.org, Bhargav Das <bhargavdas100@gmail.com>
Subject: [PATCH v3 0/5] Add initial support for Raspberry Pi Pico 2 (RP2350)
Date: Tue,  8 Dec 2026 15:23:47 +0530
Message-ID: <20261208095355.99398-1-bhargavdas100@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 08 Dec 2026 12:50:14 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series introduces initial U-Boot support for the Raspberry Pi Pico 2
board and its RP2350 SoC. It supports the Cortex-M33 Armv8-M core.

The port provides early clock initialization, debug UART support, on-chip
SRAM and device-tree setup, reset and timer drivers, and the Pico 2 board
configuration. UART1 on GPIO 4 (TX) and GPIO 5 (RX) is enabled by default.

Previous version: https://lists.u-boot-project.org/pipermail/u-boot/2026-September/630702.html

Motivation and testing
----------------------

This port provides a basic U-Boot environment for RP2350-based boards,
including the shell, environment support, memory setup, serial console,
and timing services. It can serve as a foundation for more complete boot
script, payload handoff, and future clock and watchdog support.

Booting Linux is likely not practical on this hardware. In earlier testing,
the port was used to chain-load a downstream Zephyr image from the U-Boot
shell.

The Zephyr image was linked at 0x10040000 to avoid overlapping U-Boot at
0x10000000. It was loaded and executed on the hardware as follows:

    picotool load build/zephyr/zephyr.uf2 -v

    RP2350> md.l 0x10040000 2
    10040000: 20002f00 10045fd1                    ./. ._..
    RP2350> go 10045fd1
    ## Starting application at 0x10045FD1 ...

    uart:~$
    uart:~$ version
    Zephyr version 4.4.99

Flashing procedure
------------------

Put the Pico 2 into BOOTSEL mode, then convert and load U-Boot:

    picotool uf2 convert u-boot.bin u-boot.uf2 --family rp2350-arm-s \
        --offset 0x10000000
    picotool load u-boot.uf2 -v -x

The -x option executes U-Boot after loading it.

Bootlog:
--------
    U-Boot 2027.01-rc3-00068-g02c9417699b7 (Dec 08 2026 - 13:59:44 +0530)

    CPU:   Raspberry Pi RP2350
    Model: Raspberry Pi Pico 2
    DRAM:  520 KiB
    Core:  8 devices, 8 uclasses, devicetree: separate
    MMC:
    Loading Environment from nowhere... OK
    In:    serial@40078000
    Out:   serial@40078000
    Err:   serial@40078000
    RP2350>

Changes in v3
-------------

The series is reordered to place the SoC, reset and timer drivers before
the device tree and board support.

1. SoC architecture support:
   - Select CPU_V8M and build with Armv8-M Cortex-M33 support.
   - Select DM, DM_SERIAL and OF_CONTROL from the RP2xxx architecture.
   - Move board-independent SoC bring-up to arch/arm/mach-rp2xxx/.
   - Add bounded waits for XOSC, PLL and reset readiness.
   - Switch clock sources before resetting PLL_SYS and program its feedback
     divider before powering up the VCO.
   - Keep RP2350 IMAGE_DEF metadata in the common ARM linker script.
   - Remove private early-UART configuration and use the existing debug UART
     and PL011 support.

2. Reset support:
   - Add a DM reset controller driver for RP2350.
   - Add reset DT bindings and the RP2350 reset ID header.
   - Add reset-controller coverage to MAINTAINERS.

3. Timer support:
   - Move timer reset and tick-generator setup into the DM timer probe.
   - Initialize only the probed timer and derive its tick divisor from the
     clock-frequency property.
   - Add bootph-all for pre-relocation timer probing.
   - Remove the separate rp2350_timer_init() from SoC initialization.

4. Device tree support:
   - Use a consistent dual license for the SoC and board device trees.
   - Use the standard fixed-clock binding for CLK_PERI.
   - Add reset and timer nodes with reset phandle references.
   - Enable UART1 and TIMER0 on the Pico 2 board.
   - Use OF_SEPARATE instead of OF_EMBED.

5. Board support:
   - Add the Pico 2 board Kconfig and defconfig.
   - Use fdtdec_setup_mem_size_base() and
     fdtdec_setup_memory_banksize() for SRAM setup.
   - Remove the placeholder misc_init_r() serial-number setup.
   - Remove unused board initialization and console-index configuration.
   - Document building, flashing, UART1 pins and Zephyr chain-loading.
   - Add Pico 2 documentation and MAINTAINERS entries.

Work in progress and limitations
--------------------------------

  - PMSAv8 MPU support is not included yet.
  - A general RP2350 clock controller and watchdog driver can be submitted
    in follow-up series.
  - UART1 is the default console.

Bhargav Das (5):
  arm: Add RP2350 architecture support
  drivers: reset: Add reset driver for RP2350
  drivers: timer: Add driver for RP2350 hardware timers
  arm: dts: Add RP2350 device tree
  board: raspberrypi: Add Pico 2 support

 MAINTAINERS                                   |  16 +
 arch/arm/Kconfig                              |  15 +
 arch/arm/Makefile                             |   1 +
 arch/arm/cpu/u-boot.lds                       |   2 +
 arch/arm/dts/Makefile                         |   1 +
 arch/arm/dts/rp2350-pico2.dts                 |  30 ++
 arch/arm/dts/rp2350.dtsi                      |  69 ++++
 arch/arm/include/asm/arch-rp2xxx/rp2350.h     | 357 ++++++++++++++++++
 arch/arm/mach-rp2xxx/Kconfig                  |  10 +
 arch/arm/mach-rp2xxx/Makefile                 |   4 +
 arch/arm/mach-rp2xxx/image_def.S              |  23 ++
 arch/arm/mach-rp2xxx/rp2350.c                 | 196 ++++++++++
 board/raspberrypi/pico2/Kconfig               |  36 ++
 board/raspberrypi/pico2/MAINTAINERS           |   7 +
 board/raspberrypi/pico2/Makefile              |   3 +
 board/raspberrypi/pico2/pico2.c               |  49 +++
 configs/rpi_pico2_defconfig                   |  30 ++
 doc/board/raspberrypi/pico2.txt               |  71 ++++
 .../reset/reset-rp2350.txt                    |  29 ++
 .../timer/rp2350_timer.txt                    |  38 ++
 drivers/reset/Kconfig                         |   8 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-rp2350.c                  | 105 ++++++
 drivers/timer/Kconfig                         |   8 +
 drivers/timer/Makefile                        |   1 +
 drivers/timer/rp2350_timer.c                  | 132 +++++++
 include/configs/rpi_pico2.h                   |   8 +
 include/dt-bindings/reset/rp2350-reset.h      |  19 +
 28 files changed, 1269 insertions(+)
 create mode 100644 arch/arm/dts/rp2350-pico2.dts
 create mode 100644 arch/arm/dts/rp2350.dtsi
 create mode 100644 arch/arm/include/asm/arch-rp2xxx/rp2350.h
 create mode 100644 arch/arm/mach-rp2xxx/Kconfig
 create mode 100644 arch/arm/mach-rp2xxx/Makefile
 create mode 100644 arch/arm/mach-rp2xxx/image_def.S
 create mode 100644 arch/arm/mach-rp2xxx/rp2350.c
 create mode 100644 board/raspberrypi/pico2/Kconfig
 create mode 100644 board/raspberrypi/pico2/MAINTAINERS
 create mode 100644 board/raspberrypi/pico2/Makefile
 create mode 100644 board/raspberrypi/pico2/pico2.c
 create mode 100644 configs/rpi_pico2_defconfig
 create mode 100644 doc/board/raspberrypi/pico2.txt
 create mode 100644 doc/device-tree-bindings/reset/reset-rp2350.txt
 create mode 100644 doc/device-tree-bindings/timer/rp2350_timer.txt
 create mode 100644 drivers/reset/reset-rp2350.c
 create mode 100644 drivers/timer/rp2350_timer.c
 create mode 100644 include/configs/rpi_pico2.h
 create mode 100644 include/dt-bindings/reset/rp2350-reset.h

-- 
2.43.0
