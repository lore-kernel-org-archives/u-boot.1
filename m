Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F76606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u1Xuxh1c;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=dIzoBJgt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2080E40CB1;
	Thu, 10 Dec 2026 11:33:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yc3i2Nhhga_S; Thu, 10 Dec 2026 11:33:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C63D440C2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902384;
	b=lWkKGK1vQ4h+kWELYjrPJRqlw3VN43EfwEa2JqgAFUKTXRmXjzAnq9I0kpmC6yM5seD/
	 /v0Qr0BRNptV0RCGuvOeLKDKwkFWHRMvfMZOTdU5tHWRwzJoIHi8GMNebZXmnwxsel+Ur
	 Xa51r7ZM75rIOsG9U8CQDQyoKf9EYsadJGe9Lnxo7YcsqJLftft1Rpx7hb3cgHz4kczB1
	 O11H8Xy/M1WNXFQ1hySq/b6LP0n+sg76EmmiYGuyGcVRvwtrLQpss3tbqZ6RpszTViOnG
	 NQfrpz+qIjlmIHfnu0tb1dRGpLD2AujqhX6eVfToVbg6LCJgVhiF48GR3AjYtojIvQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902384;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=luaAhchfxdAkSU9UZ47d9W6mePDElwzxoj/n9/DatQQ=;
	b=Ej2jUxn3yWr6vZy/AmeG1mtfuH4H9ADJNx5UEbgtUAsVD2gRsFWYSNFWKIMdQ9CEfUKl
	 jvJHYirJp34yRwcLeM9p7EVFtJRVgBv43pAFULVftGixBVqXFBMbnCRT6UNCtrkRUQoBr
	 ecfHvPgSGYFpawcnazckzheE0yHON2GXERhlK96ZkKo4HPYl74mMeyw+V7R2xjzWdc1/8
	 TbjskNIyfwjvyxmTTlGFDLsWWUTdc8cZwqhf1HvgI3TtBqH4z5Ro/jhIxYCW5H48WVhTC
	 Ly5YMCmlXK0oPLvl47PmVxsmSDkGvsUl473UXkhfPYuIDgUnY9w17pna2P9sOiItLhA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902383;
	bh=luaAhchfxdAkSU9UZ47d9W6mePDElwzxoj/n9/DatQQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=u1Xuxh1cPZZozsAkp/bhpEAFz24YVK1iC47mKu2fS/MMSf+DbnT4FqMRy0mIDfI8K
	 Wk6zdkACPv12s9Wejf9P4k8oYFuj0Rp7+l4Vib715wulMyZhdSdCcgaymAwSG3NL0c
	 RY8F6pNEbOM6ZS2ir1BQ3ZDc0KaB9RbPV9DDBy6BI39xLj8/2dpCNBSzoQyCniNeIa
	 8ty6yrVunndl8riomRumAEvyE+7cBag9vBe1t8krtLj8ERQ9fFoTV/MHjRzhv1p92U
	 9MEaMJLgqvV4uH0eCXQkRacAt70aCppct6+nhqEWbSNAUz80pofNaFETZ9KzDc+Xy0
	 uHR8jqVvBUICw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C63D440C2C;
	Thu, 10 Dec 2026 11:33:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CC67C47A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BE0DC81221
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SbiMoLWpaRex for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:33:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BFA3D80E2A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=dIzoBJgt
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BFA3D80E2A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:58 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=dIzoBJgt9WbRubU3+PkKMJUmYAvTPVnYBP6pjRuwBJ9/6IaFs4FaPPZdviWffGFCk4aWHuq3ZiqMre4iL4XRo7/tYAgLft5RMViiExykFD7KPeS2ITDiIpZ1J8/P9sLj1SHvLZtRHlkji5vBf9Q4EWSXg2R4yNca23Pt2BmqolY=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=luaAhchfxdAkSU9UZ47d9W6mePDElwzxoj/n9/DatQQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796902345999159.30974940056183; 
 Thu, 10 Dec 2026 03:32:25 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Subject: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
Date: Thu, 10 Dec 2026 19:31:03 +0800
Message-Id: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/12PQU7DMBBFr2LNukYztuO4WfUeiIVjTxoDaYrtR
 qAqd0dNC0gsR3rv/z9XKJwTF+jEFTIvqaT5BJ3QOwFh9KcjyxShE6BQWSI08k3LGLN0jXVN8AE
 HVLATcM48pM8t6PnlfpdL/8qh3uwHkfnjkkqqdwx6X1iGeZpS7USk4ANH7Y3eaF/DKFPsBKGlH
 tWADe5Za7e3OrIlR3sfomO2prWeWwe32jGVOuev7Z2FtpbHcvuzfCGJktgiU2wdKjyc03Gas39
 /qhzGLWZRf6pC/asqidIYZm3Imka3/9V1Xb8BcbKbvVIBAAA=
X-Change-ID: 20261104-k3-ddr-85685cac0f02
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io
Cc: Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3612;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=qZtp1jm6TCEnJFjH2LDjlfunajZV5GX3+xjkZ5Oth6c=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKlets102c0GeVXMv9eI/70EEOnrlJs9f6Hm9hubLPJD
 N6XuvZRRykLgxgXg6yYIguXv/g/ax2eb0cEWu/DzGFlAhnCwMUpABM5Hc/IMCWwxbZPdPata3N8
 r18v8Di8ZavD7/NPJz33qK1ym8j4pJGR4Xhv8sZtXFI//x0teexzTG7ZV/e6f1IrQvmNvvPfb9T
 I4gcA
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
SoC.

The DDR driver follows the vendor initialization sequence, selects a
memory profile using the DDR part number read from the board's EEPROM,
and configures both DDR controllers and PHYs to perform LPDDR5 training.

Loading the next boot stage is not implemented yet. SPL currently
returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
after successful DRAM initialization. No LPDDR4X boards are currently
available for testing, so LPDDR4X support will be added in a separate
series in the future.

Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
entering BootROM USB download mode and running:

  fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue

This series depends on:
[PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoon@gmail.com/

---
Changes in v3:
- Allow DDR profile fallback when reading the part number from EEPROM
  fails.
- Collect tags.
- Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech

Changes in v2:
- Fall back to MT62F1G32D2DS for missing or unsupported part numbers
  in the DDR driver.
- Replace manual I2C pinmux setup with the SPL pinctrl driver.
- Rename the DDR controller node to memory-controller@cb000000.
- Revise commit messages.
- Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e60e1d78020@pigmoral.tech

---
Junhui Liu (5):
      ram: spacemit: Add DDR driver for K3 SoC
      riscv: spacemit: k3: Add SPL initialization support
      riscv: dts: spacemit: k3: Add SPL device and image descriptions
      configs: spacemit: k3: Enable SPL support
      doc: spacemit: k3: Add SPL build instructions

 arch/riscv/cpu/k3/Kconfig                      |    6 +-
 arch/riscv/cpu/k3/Makefile                     |    1 +
 arch/riscv/cpu/k3/spl.c                        |   52 +
 arch/riscv/dts/spacemit-k3-binman.dtsi         |   24 +
 arch/riscv/dts/spacemit-k3-u-boot.dtsi         |   66 +
 arch/riscv/include/asm/arch-k3/csr.h           |   20 +
 arch/riscv/include/asm/arch-k3/spl.h           |   11 +
 board/spacemit/k3/Makefile                     |    5 +
 board/spacemit/k3/spl.c                        |  100 ++
 configs/spacemit_k3_defconfig                  |   25 +-
 doc/board/spacemit/spacemit-pico-itx.rst       |   12 +-
 drivers/ram/Kconfig                            |    1 +
 drivers/ram/Makefile                           |    1 +
 drivers/ram/spacemit/Kconfig                   |    6 +
 drivers/ram/spacemit/Makefile                  |    3 +
 drivers/ram/spacemit/k3/Makefile               |    9 +
 drivers/ram/spacemit/k3/k3_ddr.c               |  125 ++
 drivers/ram/spacemit/k3/k3_ddr.h               |  169 +++
 drivers/ram/spacemit/k3/k3_ddr_ctrl.c          |   73 ++
 drivers/ram/spacemit/k3/k3_ddr_lpddr5.c        |  538 ++++++++
 drivers/ram/spacemit/k3/k3_ddr_lpddr5_tables.c | 1668 ++++++++++++++++++++++++
 drivers/ram/spacemit/k3/k3_ddr_phy.c           |  149 +++
 drivers/ram/spacemit/k3/k3_ddr_profile.c       |   57 +
 include/configs/spacemit-k3.h                  |    3 +
 include/soc/spacemit/k3-ddr.h                  |   13 +
 25 files changed, 3131 insertions(+), 6 deletions(-)
---
base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
change-id: 20261104-k3-ddr-85685cac0f02
prerequisite-patch-id: 1061b02f0509e338963de61819acd8ee6476ae78

Best regards,
--  
Junhui Liu <junhui.liu@pigmoral.tech>

