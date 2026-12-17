Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1441F606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FKZNphn+;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=c/R2Xwvz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D70CE4125F;
	Thu, 17 Dec 2026 13:35:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z_kPi2qxr1Am; Thu, 17 Dec 2026 13:34:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 32946411B0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514474;
	b=Mkf1+CCDLVQqqFGZ+CLOXWAwp1X89MJ+iAmbMh3C5+P8YArnzk0J8Frnmlx59b9C0zjn
	 MVAE9VYoGVVJ1J23svvzDWYuJWvY0cFPUoihr2U2E/38BPUtny3euQHqwXhbsIhvb0vA5
	 9m8Cu91ZoFZqwm4pfFrgOBC8GqgovGzqRCUXkJjWDFNqptq4HQ9eNbuSPcxIHJN9/QeeL
	 6soNdHEJDf236a3idazjSw64X6hIYaZKxaH/E6lcYew93VuGuMw1eMHaMrLLeq4Htmp62
	 AZOXZRRSr3xGvHdKof42qCgh7Qp60LKlHOFlu1g2VZ3CkVl96KHtzZS4rjuMfUZl0Qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514474;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MfeFkQZ5Z0rz5bMzzrhkdqFazlDRsLFScEFsU2OmsYc=;
	b=Atmmm1cLEM3lsNZi0Sn5/n2+fqqsWAJied1lbOaRivy5CQSHIFXtF9pv/M1FY/0/8MAD
	 BiJDuFkZvjwTrVAD7uwT8AGZqg0aLdI5PF0WLWsI/xdyZTtMQJAUrcPEQBqeVfdRqwe3u
	 5qwa8cR6cnfJz7/3NWD2aPbQCJGWPNokx/3CBlwPmuEDPqGXZwiszEuDk6YbRupjFFVXR
	 RJaPz/sJl2LlXmmoM2Y+eQO81hAQ0RYHNe1sA7qZ82N06uOhATGnE8SjFbsutBrvYe6gf
	 c/5HwtT6GWoWw7iOBbT9lL5w7u9qYKUFQ7JQ+N2pLkBcC2TDg3qAOV4akiA6MbOfGoA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514474;
	bh=MfeFkQZ5Z0rz5bMzzrhkdqFazlDRsLFScEFsU2OmsYc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FKZNphn+zFekGFm9wvnOCkcVFgUHX4jtPKr1Masd0v+kIlJ4Ab3QCB3VfUYWWJqc9
	 lrEBKkr+hLGkzPpnFrj+gKTydqzn/6YPVC2PGIouMWq9p3JjoZqs8JF7//2a24FHkd
	 xgEsx+WifppDvcHro1dJzLPoQidwrHqM7PgiD9GWOYyTMADse0wnvhsmb5KEBBxyXl
	 iGZPtOyiHADF0/+GGsCK1JvPaXTQ8NHUXKpe4M3n4AcryrH+kefJlsneIU1G4onuJH
	 tuVGzO89y1zBXBXxtCjXV5+l57cfF3kIUCpW/osWkYTqx9QyaFKMtRbIxFAoao9B7U
	 BC4rDnOqhXfPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 32946411B0;
	Thu, 17 Dec 2026 13:34:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A9CCBE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:07:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8FCDA60650
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:07:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5aPfhT_9fBKj for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:07:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 570F7605F4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=54.254.200.128
X-Greylist: delayed 389 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 17 Dec 2026 03:07:46 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com
 header.a=rsa-sha256 header.s=mxsw2412 header.b=c/R2Xwvz
Received-SPF: Pass (sender SPF authorized) identity=helo;
 client-ip=54.254.200.128; helo=smtpbgsg2.qq.com;
 envelope-from=goumin@linux.spacemit.com; receiver=<UNKNOWN> 
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 570F7605F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797476842;
 bh=MfeFkQZ5Z0rz5bMzzrhkdqFazlDRsLFScEFsU2OmsYc=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=c/R2XwvzAxFZzE5A8rDkF4IIzGRHmUX0TI7d079wVpuvrQ/ry2ZECMu6bBkZ981gc
 5msiw6shEPtF05bc3zufOnvYpvTs/yZ4Gpbq4EtBxTYj1xRTwyIaUk1dCklFxFV2bo
 dJ/RNL7ZX71gk25HqGWPQA00SN2IqbMT53Z/Rb2c=
X-QQ-mid: esmtpsz11t1797476360t292c4aa4
X-QQ-Originating-IP: cWM5BjbXpF85ROaxnIQ8fjn/sUZPc+biM/I306Jl3q0=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 17 Dec 2026 10:59:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12233702445988840371
EX-QQ-RecipientCnt: 19
From: Gou Min <goumin@linux.spacemit.com>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>,
 Dave Klotz <DaveWK225@protonmail.com>, Inochi Amaoto <inochiama@gmail.com>,
 Jennifer Berringer <jberring@redhat.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Gou Min <goumin@linux.spacemit.com>
Subject: [PATCH 0/8] Add SpacemiT K3 PCIe and Combo PHY support
Date: Thu, 17 Dec 2026 10:59:17 +0800
Message-ID: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MzOrCbSXFQdfl/NbEwgx8R3dJuNYclyX3x6OcQC6+JDChNCG0lVkVHpF
 nCIJvjRs7NA8m2Q2GfpjQC+Vd8sOG3yKxVEYOjBXMpZLzsqiQI8j3msfCH2GU2IlgJhagGz
 mScNeJQfn7Dm/1aLZhJafaDwMN4HCihtEBFqpMh7AZI8U0ziwZSk5s7QB8aCRaOgESAP8Aj
 WD99EfjHE/WptrfBNbi1o8t90COh0uMvfgdy+JUfyWrQ/9RTXZWeSV8MkzDSFpG/3AYr1XK
 4Ui647QMoQDb4d22GDHdjfKQjfFh3WVEtTWyHbOuqdoWCZFW8zkXzk07jdAAymKUpY9PMh3
 ZtSc6JtmsiSOkmHuHfNSHHKCSi+CyV5aqtmXrffREyc2J4DmNKqKPu+lpkYRJi4QvjvsBp1
 CdTEqKB0TsplXvQVzaHiU8uBvC1Rlv67PMf158kmQAmTWeuhuw/utQBndMHAJ5BDS/6OJjO
 NPUd2jB8Lx/PY7NvgwpXz5+ioXtNUsCyMRKxMrO2D/wprbMWdydOt3Cevygjm0oyX1K2rGP
 7syAjfn3fEKRKuZyHO2TQETJAWeotX1/MtQOXVT2aNsqyl8j3wPXrO9vEUnAuyCem1Rauc3
 HvT29LybZZG2vDbKOQqzl6TTIaNd2nV+30oJZRpQ5CsqjTTRjtGX2rUF+yVTMvVkzzUKYD7
 VZHixFBM9ST8LcbrybZDk51GfgLDAFZbyujsv1B6+qsEPn/uWnxABjHJWqkd9Yas1v5kCVy
 yaPhUDcdrmoxYkGt8VVydHPvRl3xsDnO9kXgMPa25u8C8/oGYGzKCwGwzHLnQv5EmZ/xPvE
 PvusdJgsWYurfNOwr3HCZLabJGWusafLwoF7RSkMfZJVd9C6FBVW68sQa4sKmbsNd1aFS+t
 A+54PbM2e5C6J38ijzE7FjphwIlRSXLI7W4I4jJapntqF7kE08UsNlDLU4N3WaIZkiR8gfZ
 gK6U6ryHzdFKk3LpYe4nQtXTkhlCZ4mR0+l8XqC+6etkx9k8JfwpijPgpJVAykdcQZ49IBm
 9PzOCEQQ2TY1WRYQuOjF6Szmh/TPxv3mC5ZmJjuB9hzENiFk4q6LYd0nMNifqnYzei+fr7M
 XwBACuuXviUg8ghkVrYd4VPoDxAq+pwSp1PBNfscpCsj60OaWAH6niYUesESGOkZT+thBsZ
 6w8g4g8cHg2nvLY=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:33:11 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds DesignWare PCIe Root Complex and PCIe/USB3 Combo PHY
support for the SpacemiT K3 SoC, enabling PCIe and NVMe boot on the
SpacemiT K3 Pico-ITX and CoM260-IFX boards.

Overview
========
- Patch 1 registers the missing K3 PCIe port A-E DBI gate clocks in
  clk-k3.c (matching upstream Linux ccu-k3.c).
- Patch 2 adds the SpacemiT K3 Combo PHY driver ("spacemit,k3-combo-phy"),
  ported from upstream Linux phy-k3-combo.c and phy-k3-common.c (PCIe
  lane groups; USB3 lanes return -EOPNOTSUPP until a U-Boot consumer
  needs them).
- Patches 3-5 refactor pcie_dw_spacemit into clean, reviewable steps
  while preserving existing K1 runtime behavior:
  - Patch 3 removes unused stubs/macros and modernizes DT helpers.
  - Patch 4 introduces per-SoC data callbacks (init/deinit/is_link_up),
    explicit Root Port child lookup (device_type = "pci"), multi-PHY
    support, and DM_FLAG_OS_PREPARE teardown (k1_pcie_data leaves
    deinit NULL).
  - Patch 5 adds opt-in DT num-lanes/max-link-speed handling, ASPM L1
    suppression, prefetchable memory iATU region 2, and link-down config
    guards for non-fatal empty-slot probing.
- Patch 6 adds SpacemiT K3 PCIe host controller support ("spacemit,k3-pcie")
  with full teardown in k3_pcie_deinit() for clean OS handoff.
- Patch 7 adds temporary K3 PCIe DT nodes (spacemit-k3-pcie-u-boot.dtsi)
  and board enablement for Pico-ITX and CoM260-IFX until the upstream
  Linux K3 PCIe DT series lands in dts/upstream/.
- Patch 8 enables PCI, PCIe, Combo PHY, and NVMe in spacemit_k3_defconfig.

Testing
=======
Rebased on u-boot-spacemit for-next (6851b31c76c). All 8 patches pass
scripts/checkpatch.pl --strict with 0 errors/warnings/checks and
scripts/check_maintainers_files.sh. Built cleanly with GCC 15.2.0 and
mainline OpenSBI v1.9 for spacemit_k3_defconfig (Pico-ITX and
CoM260-IFX) and spacemit_k1_defconfig (with and without DM_REGULATOR).

Hardware tested via RAM boot (mainline OpenSBI v1.9 + U-Boot):
- SpacemiT K3 Pico-ITX (16 GiB):
  * PCIE-0 (Gen3-x4): NVMe SSD (0x1e4b:0x1202, 476.9 GB) - GPT parsed,
    dual pre-poisoned DMA reads verified identical, 19.2 MB kernel read
    from EXT4 in 12 ms.
  * PCIE-2 (Gen3-x2): RTL8127 (0x10ec:0x8127) enumerated.
  * PCIE-4 (Gen1-x1): RTL8852BE (0x10ec:0xb852) enumerated.
  * OS handoff (DM_FLAG_OS_PREPARE): booting Linux 6.18.3 via booti
    after U-Boot NVMe reads cleanly re-locked all Combo PHY PLLs,
    re-enumerated all 3 controllers, and initialized nvme0n1.
- SpacemiT K3 CoM260-IFX (32 GiB):
  * Empty PCIE-0 / PCIE-2 slots reported Link down once and skipped
    downstream buses cleanly without timeouts or hangs.
  * PCIE-4 (Gen1-x1): RTL8852BE (0x10ec:0xb852) enumerated.
- SpacemiT K1 MUSE Pi (8 GiB, spacemit_k1_defconfig regression test):
  * PCIE-0 (Gen1-x2): NVMe SSD (0x1e49:0x0041, 953.8 GB) enumerated,
    Root Port vpcie3v3-supply resolved and enabled, GPT parsed, dual
    8 KiB and dual 16 MiB DMA reads verified byte-for-byte identical.
  * PCIE-2 (empty slot): Link down handled cleanly as before.


Gou Min (8):
  clk: spacemit: k3: Add PCIe DBI clocks
  phy: spacemit: Add SpacemiT K3 Combo PHY driver
  pci: pcie_dw_spacemit: Clean up dead code and modernize DT helpers
  pci: pcie_dw_spacemit: Introduce per-SoC data and multi-PHY support
  pci: pcie_dw_spacemit: Support DT lane/speed, prefetch iATU and
    link-down guards
  pci: pcie_dw_spacemit: Add SpacemiT K3 PCIe host controller support
  riscv: dts: spacemit: k3: Add PCIe controller and board nodes
  configs: spacemit: k3: Enable PCIe and NVMe support

 MAINTAINERS                                 |   3 +-
 arch/riscv/dts/k3-com260-ifx-u-boot.dtsi    |  54 ++
 arch/riscv/dts/k3-pico-itx-u-boot.dtsi      |  40 ++
 arch/riscv/dts/spacemit-k3-pcie-u-boot.dtsi | 270 ++++++++
 board/spacemit/k3/MAINTAINERS               |   1 +
 configs/spacemit_k3_defconfig               |   5 +
 drivers/clk/spacemit/clk-k3.c               |  15 +
 drivers/pci/Kconfig                         |   7 +-
 drivers/pci/pcie_dw_spacemit.c              | 714 ++++++++++++++------
 drivers/pci/pcie_dw_spacemit.h              |  54 +-
 drivers/phy/spacemit/Kconfig                |   7 +
 drivers/phy/spacemit/Makefile               |   1 +
 drivers/phy/spacemit/phy-k3-combo.c         | 397 +++++++++++
 13 files changed, 1345 insertions(+), 223 deletions(-)
 create mode 100644 arch/riscv/dts/spacemit-k3-pcie-u-boot.dtsi
 create mode 100644 drivers/phy/spacemit/phy-k3-combo.c


base-commit: 6851b31c76c8ba6ff148f59bf53ce1642ef95987
-- 
2.34.1

