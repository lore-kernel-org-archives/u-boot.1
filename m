Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DD8606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 06:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kFrd3mxQ;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=m7v3MhTv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DC92A810E3;
	Fri, 11 Dec 2026 06:05:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id neQBHGk1Kxki; Fri, 11 Dec 2026 06:05:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF8A4810FE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796969121;
	b=qBHIp7iqPdeAAIDMt1XvynM9GvkG4HRxDJU+mU9E9IQoBPbrzmmAaMDZ7tjchHdaL6WA
	 fI5wgHHCWQmX799USfWHAOc4Ne3dY1nvs+vwIP2JMTIHSt3ZT8Y+ddJ5IWX7qrLe84wMH
	 GKBZ4krb707ZzCHLSdvAarZbjeC+lqyr4gqTXTrMGeLaKmZwS05nAoNnUQPE6c5wDvuxg
	 QSIlrlORLqZJR2gHBeO4nlzQM+0xjIwO83TH1b30AruyT800ZftjEWvZcFwGoeoaQGKqx
	 Qev6A6eEbY/SYizTjW/5qS+8Sg8rniQCGE08uMBmyPXnYUDOYrMgI4zn7TU0qSOlosA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969121;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OrT5M1+RqxiHXlQphk2CJjneGApStWXxxmMYryijxqs=;
	b=MdFrQak+bBCFNt2JICjnKqDE//F+dNNOQKrPH7QQOf5bGG20ZetNhKykmXgRrTTg98xu
	 ZLT3TnFTYFXwJ14HopkSrHgaiXceIVsymLm29bS6KYakm6oNmmeA2yVtVqPj3nSva8rWm
	 zCZlKcWBqlPahI2resTaznTqoMea6LB96KygdP48fbj5jSx+NWubLV2g2msaDEsF7+ElX
	 aiZPDflyaMLElxmVWpIjrkBBOEhArz9VE7Sv1dJEEyTdhDjpfFNuqtx8Yn3jT8Vi//u6Q
	 T1DvGgcvQfZzS8p5UP6N70lmaf8aAgMGRn1bt8Vq0QlXfqEXhcLo8dbnf7WMIn8jn9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796969121;
	bh=OrT5M1+RqxiHXlQphk2CJjneGApStWXxxmMYryijxqs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kFrd3mxQSVQ/nH2BRQ227MTbMhuCsvqBFWFDxN1rbcqX2LWKSapibcEKYmYRtaXa6
	 0LwyeVZ/NYBX6mqTPmFepxjDzuy907RXpSP9IrLQ5BRv8FpkZ8yz53MgAOGyJf5ksc
	 AfhUSLqriYMIA+gNuTaz1Kh46gBOkhdkFtVPQxDw9nXN2mIyGntcNUcantFlTZxP/T
	 KIz8cFmWrmB73TTHtTv6JHUbigE9mI6SnVcfdeTBOI89iCBkbjq9nCTq7XrFsRI4Wc
	 nKFTBHEMCEBi0MlDx4CMrQ5m9+WbETTFSYrJHBjPtq9f9iPK2b7gdli8750Ghc/dqE
	 ie6h0lo2FEV9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF8A4810FE;
	Fri, 11 Dec 2026 06:05:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BF260778
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:05:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4EFEB60665
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:05:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4UslU0J9eh0E for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 06:05:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A50C36061B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1232; helo=mail-dl1-x1232.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=m7v3MhTv
Received: from mail-dl1-x1232.google.com (mail-dl1-x1232.google.com
 [IPv6:2607:f8b0:4864:20::1232])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A50C36061B
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:05:17 +0000 (UTC)
Received: by mail-dl1-x1232.google.com with SMTP id
 a92af1059eb24-1b589050416so1054565c88.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796969116; x=1797573916;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OrT5M1+RqxiHXlQphk2CJjneGApStWXxxmMYryijxqs=;
 b=m7v3MhTvefs1kePbXFKg2lrD5ooL7z8RKafNFQWNzVHWC1544vyTd/2whJpbgUQNZO
 BY4Lh4VSGQNs3fcf7BXBU30+JrrN5EtJCobrWOsAAjGBxEg5lmQnPpseftyvHOnutY0g
 CRuJEv5WERXrlWlysu6rdVa01n4c9KzSrey7Y2f9z06GX1yiLZzCbKPLIzbEjXGQZI+S
 wpHUGcoPGF4LWUD+xcHEGeD5Ub9BCFjf8y7a3zW9jvzmtWUeto1NFdcX54WzmfB0OJJ2
 orrzAAEbn+Vml/NpUPVfCCPo9UjOTRmhnAh0u//6oTJL1GFqmIzfH6vTXc/v+eY6B5zF
 1EmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796969116; x=1797573916;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OrT5M1+RqxiHXlQphk2CJjneGApStWXxxmMYryijxqs=;
 b=tYTt2nUO3V3an5xzTsc0Gc56Tla2jZ8/9gLUDjes+nIulxwHTyQ2hzF7NNJSnJO5i4
 pGKph0//iBmic0d5P8SpU2XZ9GgmZ6OZ/1ZWTVnRfl6pWEc8P2MCqrkByRGXLzvp7udk
 gccRc4h/zdixZ4Lxezx7i8sC7cwNWQ1NfdgeLI/a/tJzq/r9AVfxH0JfwgvQGT3GObzT
 dsaxQ1Pb3HhfzVdm682avS1ZM/YxEqJVP6DUHjqFo6eEZpR9scP/b5V78syujLhn5TLw
 qgmgMJ8wZn9phoVYM467DokxKZMiHz/u9ZA2GQ16W2yQxi7PyiWfHZOjKqNZZLG1mCm7
 413A==
X-Forwarded-Encrypted: i=1;
 AL+hErEokqk3nCaFvl2nXev/jbYXVijBWGZ/nwCbN7V+v502Gaic4GSY6bOiNAoRs1gEwmWV/B0M0Ew=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uESNxgkT4vuFfM7WyYh91s3KE3egwzAarTGjPIfbeIVziepA8vq
 e6EMAel1TRDkoezLwEoNuFzzQbmppXbZFIJxQTelv8BfrS18VyY2QSRFzIukXabRXNc=
X-Gm-Gg: AZFdTZd+DWzyWXYlmXjR1GyAS9MEmu1EFQf9dDe+xvhPQ7Uy/K7gHSlrCy74MReScjV
 e9TpWPCAX+tp2y+RD5pUg43lkV6gUNVcF9wbF5Oyo6JpoC/1MCcsNJ1x9g1+ila2ePR42xVnZvu
 r+VYD28vyVXDINvCrfpydpk1OZRF4C9vHkWs4mD048zZun3nIs2SwNmeSBWNszu4QcxRavUSYty
 TIBUO3ik2zIV9YUxN423vNQWUmaC8aIO8cQBQsPfLmCxohlO+VwJ7GF1llhKQBwFDpTeA+03OVF
 sxSZa/3Hc8HXditGoSurEAYLtnsrYpLvwqMiJpnlYGTMoCefDpqhx2Gdn5f7wiM86pMsOxIcCOX
 MhvfyNHJTbnW+TymO5DbaD52Rh/jFjN4JIuveHgych7EDErvj3RD5N51t18dllLk7xsx7Qa0G1b
 0XfTifT57k0xWHULTGpAQ4V/0NXyx5UYGD1hoUpEEl3O3CPbBQJftCZIo/68MVfeW/pS8hhQPUV
 QyNn/FmDeLg67CqgMBTx8BMsk1YT2NvQ0Lra0bTJBQAtRgW5fm8yKc2343jtwNg936CntN/+ZL6
 XVXsEnU7MY/sPr2NzeqQSLScaRsh9bEOe/dlIEdIlCY1JJivklwTTAxCi057SyB9Vg==
X-Received: by 2002:a05:7301:e2b:b0:386:a816:ca16 with SMTP id
 5a478bee46e88-389e3623316mr1603530eec.15.1796969116115; 
 Thu, 10 Dec 2026 22:05:16 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e7460b94sm3553136eec.3.2026.12.10.22.05.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 22:05:15 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: Tom Rini <trini@konsulko.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>, u-boot@lists.u-boot-project.org,
 Tim Ouyang <tim609@andestech.com>, Yao Zi <me@ziyao.cc>
Subject: [GIT PULL] u-boot-riscv/riscv-features-for-next
Date: Thu, 10 Dec 2026 22:04:40 -0800
Message-ID: <20261211060441.1941036-2-leo.liang@sifive.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit 1ee9117fd7025b47e53dbed378e7d583bc5710e8:

  Merge patch series "tqma6: add uuu config" (2026-12-10 10:58:20 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-riscv.git riscv-features-for-next

for you to fetch changes up to 6e33afb5f7977d72d4763feb3fdd9752326aa218:

  configs: microchip_mpfs_generic: enable MMC I/O voltage switching and UHS support (2026-12-10 19:46:49 -0800)

CI result shows no issue: https://git.u-boot-project.org/u-boot/custodians/u-boot-riscv/-/pipelines/2396
---------------------------------------------------------------
- RISC-V: Add RPMI and m-mode IMSIC support
- RISC-V: Add BOOT_DEVICE_UFS support
- Board: Add BeagleV-Ahead board
- Board: mpfs_generic cleanups
----------------------------------------------------------------
Anirudh Srinivasan (2):
      riscv: move ACLINT MSWI based IPIs to separate Kconfig symbol
      riscv: Add driver for M-mode IPIs using M-mode IMSIC

Charles Perry (7):
      firmware: add support for RPMI
      firmware: rpmi: add support for the SBI MPXY transport
      firmware: rpmi: add support for shared memory transport
      drivers: clk: add support for RPMI clocks
      firmware: rpmi: add a test and a sandbox driver
      configs: qemu-riscv[32|64]_smode_defconfig: add RPMI configs
      configs: qemu-riscv[32|64]_defconfig: add RPMI configs

Jamie Gibbons (6):
      configs: remove SYS_MEM_TOP_HIDE address
      riscv: dts: remove dtb build for Microchip Icicle target
      board: microchip: mpfs_generic: add system controller config ifdefs
      riscv: cpu: mpfs: enable MPFS RNG support
      configs: microchip_mpfs_generic: remove RNG configs
      configs: microchip_mpfs_generic: enable MMC I/O voltage switching and UHS support

Rahul Pathak (1):
      drivers: firmware: rpmi: Add the mpxy command

Thomas Perrot (3):
      ram: thead: th1520: Add single rank support
      board: beagle: Add BeagleV-Ahead board support
      doc: board: beagle: Add BeagleV-Ahead documentation

Urvashi Sharma (2):
      riscv: spl: Move BOOT_DEVICE enum to asm-generic/spl.h
      spl: Add BOOT_DEVICE_UFS

Zhouqi Jiang (2):
      riscv: Describe SBI_V02 in terms of the SBI version
      doc: riscv: Document SBI firmware inputs

 MAINTAINERS                                     |   8 +
 arch/riscv/Kconfig                              |  41 +-
 arch/riscv/cpu/fu540/Kconfig                    |   1 +
 arch/riscv/cpu/fu740/Kconfig                    |   1 +
 arch/riscv/cpu/generic/Kconfig                  |   2 +
 arch/riscv/cpu/jh7110/Kconfig                   |   1 +
 arch/riscv/cpu/k1/Kconfig                       |   2 +
 arch/riscv/cpu/mpfs/Kconfig                     |   2 +
 arch/riscv/cpu/start.S                          |  32 +
 arch/riscv/cpu/th1520/Kconfig                   |   2 +
 arch/riscv/dts/Makefile                         |   1 -
 arch/riscv/dts/th1520-beaglev-ahead-u-boot.dtsi |  32 +
 arch/riscv/include/asm/csr.h                    |  11 +
 arch/riscv/include/asm/global_data.h            |   5 +
 arch/riscv/include/asm/sbi.h                    |  57 ++
 arch/riscv/include/asm/spl.h                    |  23 +-
 arch/riscv/include/asm/syscon.h                 |   1 +
 arch/riscv/lib/Makefile                         |   3 +-
 arch/riscv/lib/mimsic_ipi.c                     | 103 +++
 arch/sandbox/dts/test.dts                       |  12 +
 board/beagle/beaglev_ahead/Kconfig              |  43 ++
 board/beagle/beaglev_ahead/MAINTAINERS          |   8 +
 board/beagle/beaglev_ahead/Makefile             |   7 +
 board/beagle/beaglev_ahead/board.c              |  14 +
 board/beagle/beaglev_ahead/spl.c                |  51 ++
 board/microchip/mpfs_generic/mpfs_generic.c     |   6 +
 board/openpiton/riscv64/Kconfig                 |   1 +
 board/sipeed/maix/Kconfig                       |   1 +
 configs/beaglev_ahead_defconfig                 | 110 ++++
 configs/microchip_mpfs_generic_defconfig        |   6 +-
 configs/qemu-riscv32_defconfig                  |   3 +
 configs/qemu-riscv32_smode_defconfig            |   4 +
 configs/qemu-riscv64_defconfig                  |   3 +
 configs/qemu-riscv64_smode_defconfig            |   4 +
 configs/sandbox_defconfig                       |   2 +
 doc/arch/riscv.rst                              |  20 +
 doc/board/beagle/beaglev_ahead.rst              | 102 +++
 doc/board/beagle/index.rst                      |   9 +
 drivers/clk/Kconfig                             |   7 +
 drivers/clk/Makefile                            |   1 +
 drivers/clk/clk_rpmi.c                          | 344 ++++++++++
 drivers/firmware/Kconfig                        |   1 +
 drivers/firmware/Makefile                       |   1 +
 drivers/firmware/rpmi/Kconfig                   |  34 +
 drivers/firmware/rpmi/Makefile                  |   6 +
 drivers/firmware/rpmi/rpmi-sandbox-clock.c      | 357 +++++++++++
 drivers/firmware/rpmi/rpmi-sandbox.c            | 156 +++++
 drivers/firmware/rpmi/rpmi-sandbox.h            |  47 ++
 drivers/firmware/rpmi/rpmi-sbi-mpxy.c           | 820 ++++++++++++++++++++++++
 drivers/firmware/rpmi/rpmi-shmem.c              | 496 ++++++++++++++
 drivers/firmware/rpmi/rpmi-uclass.c             | 144 +++++
 drivers/ram/thead/th1520_ddr.c                  |  13 +-
 include/asm-generic/spl.h                       |  38 ++
 include/configs/beaglev_ahead.h                 |  20 +
 include/dm/uclass-id.h                          |   1 +
 include/rpmi-uclass.h                           |  79 +++
 include/rpmi.h                                  | 159 +++++
 include/rpmi_proto.h                            | 125 ++++
 test/dm/Makefile                                |   1 +
 test/dm/rpmi.c                                  |  48 ++
 60 files changed, 3599 insertions(+), 33 deletions(-)
 create mode 100644 arch/riscv/dts/th1520-beaglev-ahead-u-boot.dtsi
 create mode 100644 arch/riscv/lib/mimsic_ipi.c
 create mode 100644 board/beagle/beaglev_ahead/Kconfig
 create mode 100644 board/beagle/beaglev_ahead/MAINTAINERS
 create mode 100644 board/beagle/beaglev_ahead/Makefile
 create mode 100644 board/beagle/beaglev_ahead/board.c
 create mode 100644 board/beagle/beaglev_ahead/spl.c
 create mode 100644 configs/beaglev_ahead_defconfig
 create mode 100644 doc/board/beagle/beaglev_ahead.rst
 create mode 100644 drivers/clk/clk_rpmi.c
 create mode 100644 drivers/firmware/rpmi/Kconfig
 create mode 100644 drivers/firmware/rpmi/Makefile
 create mode 100644 drivers/firmware/rpmi/rpmi-sandbox-clock.c
 create mode 100644 drivers/firmware/rpmi/rpmi-sandbox.c
 create mode 100644 drivers/firmware/rpmi/rpmi-sandbox.h
 create mode 100644 drivers/firmware/rpmi/rpmi-sbi-mpxy.c
 create mode 100644 drivers/firmware/rpmi/rpmi-shmem.c
 create mode 100644 drivers/firmware/rpmi/rpmi-uclass.c
 create mode 100644 include/asm-generic/spl.h
 create mode 100644 include/configs/beaglev_ahead.h
 create mode 100644 include/rpmi-uclass.h
 create mode 100644 include/rpmi.h
 create mode 100644 include/rpmi_proto.h
 create mode 100644 test/dm/rpmi.c

 Best regards,
 Leo
