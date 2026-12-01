Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CB8606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MEMkOVJO;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l3kMuagt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B6776083D;
	Tue,  1 Dec 2026 14:26:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ksRVuvrqVuU6; Tue,  1 Dec 2026 14:26:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 41B59608E3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135178;
	b=Biqt2mnK6/6Ea99sHXsy9MGL2Bx2QaMYdKw3qqob2plw+Fz3rb9YiUkxXxImJnpsUznV
	 DIOTn46QvGd9yz20eDv123DSL2FLGiI0oeF03zbApuxj373jBREnKiXwfB/qu+T11HctL
	 moSwIMeBOOgtCRpXS8oefjc/Bt6nXUkxWZ3Lt4wkfEvJnkW4H3Rg1cdMaHhXRdjDJaenG
	 v9btBtsiEl+GjzEWQwMZftYVx8Eg9iNC5ayYj4BECpkuIVUkIkw59+OKH8E8k5aeYpF4I
	 PnvcsOe/VB1Knv56og05O5Ji1xgLhovUkLi0HBJ5HppjEffMD+ToEM+GitqszeFIOLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=C4qv+RW/VK0JvXUh+QaAB7SquVxaJbX5GPVMvYV9Kio=;
	b=ZN9QoJN9JBanhaLWdBV+r1KFx+t3tMZgACEWVv9gb9fFt6/hynri0GcW5XA+MXuoCMMk
	 VN9EoPWlGTj1MQNDOsNhxLKaBv9DJuj8YdH88Ms3Yg/DZtSYdqPLTQcdT2pjHd5SrTU1e
	 +LJvpldlYZswOvB6+HZAzd5FKJ7dPVrIdpRxL4MKawqXjikwmf4AvRqaJ0RlH1HB4fI9x
	 AoiZCDb1ezXgIZsXPadOLchBhP6/OTCapVwIiC3Vl6qz94V5WZ72UJ3SH1NESwHjCCp2C
	 VEB2LzznmZViPl0DX4amEufcHxAy0dtIcodGTJwhsBwdrOqmLTm4Csv01IPbvNys7hA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135178;
	bh=C4qv+RW/VK0JvXUh+QaAB7SquVxaJbX5GPVMvYV9Kio=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MEMkOVJO4qlPnjjGhslAkp1aFjvCJmySEgEcUXj1smkMq05SUVNKQi3O6jLOGh37D
	 4DYpOpY8D/LmCtF05tGFKkc13Z/o5ys1XOW8jyJA9WAvx9IkLFTSLEuHMMqhDfUi2n
	 xcghOZyzOm5Y7jF/i9NZvH7PlwmfNc3273BW0+1EQiFR13V5NbHnJ1dfr8DzWlzR0y
	 HMCdVWCtEXc7r50/GSnBrT86n1C52IhaV9Yre6kHlqTcCOHgzEQN0xs/XXSgA4siia
	 Z/QgAP0MOPVBRZMujTl2ZAyLWNPO5dWi7WTKA0QbdpYypGf4UbjnXFoYhXKQabn5wT
	 y4Sqeg6fvKUgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41B59608E3;
	Tue,  1 Dec 2026 14:26:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C966F2BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BA7664051A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3U9WZx-sH_g1 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:26:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 87A7B404F4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::a30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a30; helo=mail-vk1-xa30.google.com;
 envelope-from=hfranco@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=l3kMuagt
Received: from mail-vk1-xa30.google.com (mail-vk1-xa30.google.com
 [IPv6:2607:f8b0:4864:20::a30])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 87A7B404F4
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:14 +0000 (UTC)
Received: by mail-vk1-xa30.google.com with SMTP id
 71dfb90a1353d-5ec20398b05so9629924e0c.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 06:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796135173; x=1796739973;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=C4qv+RW/VK0JvXUh+QaAB7SquVxaJbX5GPVMvYV9Kio=;
 b=l3kMuagtg2w+fEVCQAND4/8VHXTD522wI9et+nf+/up9bn6wndgbKPVCltrgfSD0o0
 UAXnS3jMFSMEcnismPd5QitrfiMdT2LsXjb3DIQQR+mnGxsRc/WTZYE4TIbD84ig8KRs
 G12BwrhO+ZG+a9T7qnyNiUawQDj3gZ2lmt4/t13OmLPSzGOtzdvBXtUMnIdv15GO8eH7
 aMmtQNQJcj+/Wl6NzULuN+Vr6XwzkNUUu7sDRxO/gt+GxRViQLdZhAnmp1pKs4IDHtYf
 uODWoKnZf3ZbutaN7O4S6ciIXxmcKFNCp+dz6OOgq7Z6OQKmL7cBFTNkXkEdmqkWJLJP
 LnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135173; x=1796739973;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=C4qv+RW/VK0JvXUh+QaAB7SquVxaJbX5GPVMvYV9Kio=;
 b=GsPRubqs66XaIQ2aicGBpYa0SZzKhFcPi1GC3QxEvy+97tgb2S1WDZ+1v+oZ8jriHs
 3SAKUXT/PRPlC9Il0VeusWTt27pAMOEfcUAEgjKwRs4j6A7TiqHca3zY8fNAcBFxDI5G
 nuEvLmJ3Saejez9ewM8Cs+0skCAMmptT3Xs/D5/mDTQajfgWsAfY7x9TnEYLoqnh3wNF
 268jqJWk89yMx9n0sBzwKgwbEnLrEAiWW7ZBiYmewcg1V3tFXidKtmnH58pl9o390K4H
 qLsKTuqwUNqcx1Q9hf9ha1fIVsOaDY2oqKYLst2o7X5jqPdiSOYcIbJp1iBjzhWoZ5Lu
 yLQw==
X-Gm-Message-State: APuU4Z8/PV8yc10lfjgSRlvaCi/KQbi3FoVF28Q172MO16lcADVuKnja
 a8v1dLKPfnyYdh1/xodEtc9Myb60FGa4PdastA6VV83RbkUBg5Ze/bmNl4+W9up0qvE=
X-Gm-Gg: AZFdTZeNmyipWoiFpcmsgpG5PjG3m4uz3FkWlAzIuxfMUxbbNtrYBzysqBe0tixV+Ey
 6ZdMl9jMdEiFeF6EXMGsWla4wjsDS5+6OmGnlbKSY4Klu7UhiYSGd4/kneSmiRXlitzC2krR2X7
 OMIAqsJ+y6zK+cncmbdHxowU6K028Nx2caPNu51DphwSijV6i8UcA2/Yak17Cq/IrXwdVE8DN+V
 XhMffti061Qft3Rx7p0qfdqNHWOaGkDTlM7r2Je9ycM3jCIIX8b54LYRDhCE672oW32ftbcm6NC
 Sa0A0w1s7+SZTOtOAR+hvX9WdYcudTFZBKtf4qpGfbVs0UHEvy9l2T3yb6gn+kmWk+KEa+mQlDN
 l2DtPtq/uFYmoaXplvq1ww7FAP99HMfFhmqBk/7oXLMZZAHqFG9oQs4Em0/DQnS6W8sEz2Dft/L
 ZOav+/9/PvXglSoPK7on9CnT+Fy0eM0bEip4q/ekXZe1vXOu/qOiKhLhjIVohT1Um9qhKqGOCTm
 Pr6137RFXaLQ35Iq/CYwpLv8P+jJm5+l0sCHmI9tmbKWlUeZ/frmEqykpOz1jSkx2LR2geEwiei
 NGZSJPO9sviBZ+rbyD5msfNSMGQzD3EVjSEy2BJxdiWF6ffO5zsa7fUETaPG3YfppauBP9a9iLQ
 dtvVpHI/xzg==
X-Received: by 2002:a05:6122:d0e:b0:5ea:9843:fc3e with SMTP id
 71dfb90a1353d-5ee8afa168fmr25415153e0c.19.1796135173307; 
 Tue, 01 Dec 2026 06:26:13 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee91a4e0cfsm36130359e0c.13.2026.12.01.06.26.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:26:12 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Subject: [PATCH v2 0/9] riscv: sophgo: add SPL support for the Milk-V Duo
Date: Tue, 01 Dec 2026 11:25:40 -0300
Message-Id: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOTYDmsC/12OwW6DMBBEfwXtua68S2ycnPofVQ42rJttIaQ2o
 EYR/14HeupxpJk37wGZk3CGU/WAxItkGa8l0EsF7cVfP1hJVzKQJosaGzVI/7Wobh5VvvWKmKJ
 n64yLCGVzSxzlZ+O9n/ec5/DJ7fSE/DUSf8/laNprEHxm1Y7DINOpOpB12kfXoQnhcCSNgY7OB
 xMtaeO0wRZr7Wp40i+SpzHdN/kFN9juSfjPc0GlFXNj0TmrqW7egr/3EhK/lmc4r+v6C93O3+w
 LAQAA
X-Change-ID: 20261017-milkv-duo-spl-2e2fae6858f1
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, 
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
X-Mailer: b4 0.14.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds SPL support for the Milk-V Duo (Sophgo CV1800B, 64 MiB
DDR2), so the board no longer needs the vendor FSBL to bring up DDR,
configure the PLLs and hand off to OpenSBI and U-Boot proper.

Currently this board only builds a bare u-boot.bin that depends on the
vendor FSBL (and the vendor fiptool) to do all of the early hardware
bring-up before U-Boot starts. With this series:

- The SPL is loaded directly by the BootROM from fip.bin, built by a new
  binman entry type that reproduces the fiptool image layout (param1
  header + BL2 header) without depending on the vendor tool.
- SPL enables the C906 caches and T-HEAD ISA extensions and brings up and
  trains the DDR2 controller/PHY, ported from the Sophgo FSBL sources [1]
  (plat/cv180x).
- The PLLs and their derived dividers are programmed by the CV1800B clock
  driver from U-Boot proper, and the RTC power domain configuration for
  shutdown, warm reset, power-cycle and watchdog reset is handled by the
  RTC driver using the upstream devicetree node and regmap, matching what
  the vendor FSBL used to configure.
- SPL then loads the FIT image (OpenSBI, U-Boot and the DT) placed at
  offset 0x40000 of fip.bin via the BootROM ROMAPI, and hands off to
  OpenSBI, which starts U-Boot in S-mode.
- Board documentation is updated.

Tested by booting a Milk-V Duo board from an SD card (fip.bin on the FAT
partition) built with this series (SPL -> OpenSBI -> U-Boot -> Linux).

This series used the help of Claude Opus 5.5 to read the FSBL and turn
it into U-Boot SPL.

This series depends on the U-Boot dts/upstream sync that includes the
Linux commits 6645398c4621 ("riscv: dts: sophgo: cv1800b-milkv-duo:
drop reserved memory node") and 60e4cafd3090 ("riscv: dts: sophgo:
sg2002-milkv-duo256m: drop reserved memory node"). Without them, U-Boot
relocates into the coprocessor reserved-memory region and fails to boot
Linux.

[1] https://github.com/sophgo/fsbl.git

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
Changes in v2:
- Move the T-HEAD cache operations from arch/riscv/cpu/th1520/cache.c to
  lib/thead_cache.c, build them only for T-HEAD SoCs, and reuse them in
  the CV1800B SPL. Set both cache enable bits in a single CSR update, as
  required by the C906.
- Move the PLL and divider setup out of the SPL and into the CV1800B clock
  driver, running from U-Boot proper, and poll the PLL lock bits.
- Move the RTC power and reset setup out of the SPL and into the CV1800B
  RTC driver probe, using the register map from the upstream RTC
  devicetree node.
- Use CFG_SYS_NS16550_CLK instead of clock-frequency for the 8250 UART.
- Keep the default OpenSBI scratch options so the boot banner stays off.
- Rebase onto the upstream CV18xx devicetree conversion.
- Document the SoC boot flow.
- Link to v1: https://patch.msgid.link/20261021-milkv-duo-spl-v1-0-ee7618860237@baylibre.com

---
Hiago De Franco (9):
      binman: add Sophgo CV18xx FIP entry type
      riscv: move T-HEAD cache operations to lib
      riscv: cv1800b: add SPL support
      ram: sophgo: add CV180x DDR2 driver
      board: sophgo: milkv_duo: add SPL support
      clk: sophgo: cv1800b: initialize PLLs
      rtc: cv1800b: configure RTC power and reset in probe
      doc: board: sophgo: milkv_duo: update documentation
      doc: board: sophgo: milkv_duo: document the SPL boot flow

 MAINTAINERS                                        |   1 +
 arch/riscv/Kconfig                                 |   6 +
 arch/riscv/cpu/cv1800b/Kconfig                     |   3 +
 arch/riscv/cpu/cv1800b/Makefile                    |   4 +
 arch/riscv/cpu/cv1800b/spl.c                       |  29 +
 arch/riscv/cpu/th1520/Kconfig                      |   1 +
 arch/riscv/cpu/th1520/Makefile                     |   1 -
 arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi       |  85 +++
 arch/riscv/include/asm/arch-cv1800b/rom_api.h      |  36 ++
 arch/riscv/include/asm/cache.h                     |   1 +
 board/sophgo/milkv_duo/Kconfig                     |   5 +
 board/sophgo/milkv_duo/MAINTAINERS                 |   3 +
 board/sophgo/milkv_duo/Makefile                    |   1 +
 board/sophgo/milkv_duo/board.c                     |  19 +
 board/sophgo/milkv_duo/spl.c                       |  75 +++
 configs/milkv_duo_defconfig                        |  17 +
 doc/board/sophgo/milkv_duo.rst                     |  91 +--
 drivers/clk/sophgo/clk-cv1800b.c                   | 127 +++++
 drivers/ram/Kconfig                                |   1 +
 drivers/ram/Makefile                               |   1 +
 drivers/ram/sophgo/Kconfig                         |   6 +
 drivers/ram/sophgo/Makefile                        |   6 +
 drivers/ram/sophgo/cv180x_ddr.c                    | 140 +++++
 drivers/ram/sophgo/cvx16_pinmux.c                  |  54 ++
 drivers/ram/sophgo/ddr_patch_regs.c                |  39 ++
 drivers/ram/sophgo/ddr_pkg_info.c                  | 110 ++++
 drivers/ram/sophgo/ddr_sys.c                       | 635 +++++++++++++++++++++
 drivers/ram/sophgo/ddr_sys.h                       | 108 ++++
 drivers/ram/sophgo/ddrc_init.c                     | 476 +++++++++++++++
 drivers/ram/sophgo/phy_init.c                      | 193 +++++++
 drivers/rtc/cv1800b.c                              |  67 ++-
 include/clk/sophgo-cv1800b.h                       |  11 +
 include/configs/milkv_duo.h                        |   2 +
 lib/Makefile                                       |   1 +
 arch/riscv/cpu/th1520/cache.c => lib/thead_cache.c |  17 +-
 tools/binman/etype/sophgo_cv18xx_fip.py            |  89 +++
 tools/binman/ftest.py                              |  54 ++
 tools/binman/test/vendor/sophgo_cv18xx_fip.dts     |  18 +
 .../test/vendor/sophgo_cv18xx_fip_bad_offset.dts   |  16 +
 .../test/vendor/sophgo_cv18xx_fip_collection.dts   |  19 +
 40 files changed, 2530 insertions(+), 38 deletions(-)
---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261017-milkv-duo-spl-2e2fae6858f1

Best regards,
-- 
Hiago

