Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9004D606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 07:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P/MfMZz9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0IYpZAY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 627CF40589;
	Tue, 15 Dec 2026 07:49:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RQNzopdEm5d5; Tue, 15 Dec 2026 07:49:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 737E940575
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797320953;
	b=KzVT/pzl392vuGyvi34S9/Cf0A58Ig5/eNBp3jcIsq9QneiCWleHCwhZVhdiWntQRu0m
	 H+FjyPYJ0Xe2uuExeHpTj+4Wvwq8qqHoBzUqT/kMOgr5pZFWkI3R/PbuzQzVnPJLGXYV3
	 C3ERhmXnDsE+V8E9yTY0CHQgT8K90n8yWC5EsJZPW/sH2OCyIHufCgHR2h3mLWDpZRLB1
	 5BZWVKb4WGjqOJoaOQV3E0owgBFrCditpZ+uT8qJMjySaj7lJs+GP39wlgfhK4oaFzsL0
	 Iq1MvYhiA8y2zV9JakrMKWWUOljrdSFdZzVoqXaj8KidF1JrKbXK+42WirXpGGWQRcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797320953;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g72I6u6fipKsRJgzaHglPULwxygzFyBsnMkiK4qtsIw=;
	b=iJESKPjXqPs+jxmt2ujNyjUPkmu9Y+ajzVyN+dSR2MToR69PnUXCIE4XQw5XSsA8hrKz
	 Wtsoo2Mq6gyVTPSpCNCTT4VLGieQi2FojCRAl19KEEKIwkEPKwvtiMLCg1ixfmK+rx3gg
	 CKw/oYgPatj2iFzxrqCxY0gakyN/YUzl5bqoo5vkUMjwQnlWtUIaO9HChsrO1JUXYKEL4
	 Qye30Z6iB5KuOAYnixLzk/zhUVpi1JnIHxlqOrm3ZTX2bb2VCOg8V4LkZOzU+9abgeTUC
	 BEyMZ7WrzT2kl1mA5WFucweYzYmYWCi4MjsGC46F4aH22IWCVcQV22G3mH5XRPvNFgQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0IYpZAY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797320953;
	bh=g72I6u6fipKsRJgzaHglPULwxygzFyBsnMkiK4qtsIw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=P/MfMZz9oXFUZzOX5/bFEyr3eIh+62+9ZHybi336hjfy6HZ66DyPsRsHvom3Mg6HD
	 YFfdfYDo/MqaoIRDIkbQWnNcurwBfGANXK6KfIDPYGkoDUiwP7PjypnjR0LrZuhZ1h
	 tuSL/MOxZ6YvbTuhTW1Fu9ut5wLfrHHQ2Tt19ZrbqEJHaB4gji4ixMjlJA25cvchx7
	 nHTtCjGr4dCM3w3j67Tof+T21mLMYkmz2UOPXZM1MFe1mYPHa2T2Ay3RDMwvISyYlp
	 1sYmmm3uqquIebGuXWDK9kEaOobC2U7BxPXeq6wQfDqAgz9MZey1MToYsad9S4taXG
	 TxLJGmqiysljg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 737E940575;
	Tue, 15 Dec 2026 07:49:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D3BAD25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B9D4240565
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XCALBFI7SASA for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 07:49:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A0EFD4054A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=A0IYpZAY
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A0EFD4054A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:49:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2A89161EC6;
 Tue, 15 Dec 2026 07:49:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34851F01565;
 Tue, 15 Dec 2026 07:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797320948;
 bh=g72I6u6fipKsRJgzaHglPULwxygzFyBsnMkiK4qtsIw=;
 h=From:To:Cc:Subject:Date;
 b=A0IYpZAYaGwG5IhA65Etv8DtWevrZGO2C4fFA0TiOIY3NF1LILbP2PswkFZR257Ut
 T023GDr3YFWi9G8G0RVIuvgU+8C5wLQFqCTx43igxkFfesjlpSA69mGMfZm8OGz94e
 Z9N8gtmFatFWBPhaRRDZ/XhLBlECxcB8BR9HaQDDEAv38CufpK4Si2K4bf0LL6fEZ0
 nzk5f/PhiQ4Oc/tPsOIt/+4HOArXSZCGPaM/LEelFH4x379O9NwYcyeywn35demcjX
 BaaxwEBEKpcMEKt02zoyaMmNCY04vilhbru//+QAysLHYpNa+IPlmjColvYwegewAE
 i+NY2aF3RA/mg==
From: Yixun Lan <dlan@kernel.org>
To: Tom Rini <trini@konsulko.com>
Cc: Yixun Lan <dlan@kernel.org>, u-boot@lists.u-boot-project.org,
 E Shattow <e@freeshell.de>, Junhui Liu <junhui.liu@pigmoral.tech>,
 Anand Moon <linux.amoon@gmail.com>, Julien Stephan <jstephan@baylibre.com>
Subject: [GIT PULL] Please pull spacemit-next-20261215
Date: Tue, 15 Dec 2026 07:48:48 +0000
Message-ID: <20261215074555-KUB5034604@kernel.org>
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
X-Spam-Status: No, score=-25.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

  Please pull from u-boot-spacemit into 'next', thanks.

  CI for this pull request is available here:
    https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit/-/pipelines/2442

Yixun Lan

The following changes since commit 673981ba9307e7b48ff1ee7882535c1cc86cf49a:

  Merge tag 'v2027.01-rc4' into next (2026-12-12 13:58:35 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit tags/spacemit-next-20261215

for you to fetch changes up to 8cfbd27ec5ea704977585d9611c60c0adc68eefd:

  configs: spacemit: k3: spl: Enable YMODEM loading (2026-12-15 03:45:46 +0000)

----------------------------------------------------------------
Pull request spacemit-next-20261215.

K3 SoC:
- Enable UART YMODEM
- Auto detect boot device
- Detect DRAM size
- Support SPI NOR flash
- Enable SPL support
- Add DDR driver
- Enable pinctrl/GPIO for SPL
- Add K3 MMC compatible
- Fix clock parent lookup

K1 SoC:
- Add GPIO and AIB clock
- Generic CCF callback
- Rename configs/k1.h

----------------------------------------------------------------
Anand Moon (3):
      clk: spacemit: k1: Add GPIO and AIB clock support in SPL
      pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
      gpio: spacemit: Add SPL support for K1/K3 GPIO driver

E Shattow (1):
      board: spacemit: k1: rename configs/k1.h to configs/spacemit-k1.h

Julien Stephan (1):
      doc: spacemit: spacemit-pico-itx: use mainline opensbi

Junhui Liu (10):
      clk: spacemit: k1: Use generic CCF enable/disable callbacks
      ram: spacemit: Add DDR driver for K3 SoC
      riscv: spacemit: k3: Add SPL initialization support
      riscv: dts: spacemit: k3: Add SPL device and image descriptions
      configs: spacemit: k3: Enable SPL support
      doc: spacemit: k3: Add SPL build instructions
      riscv: spacemit: k3: spl: Pass detected DRAM size to the next stage
      configs: spacemit: k3: Use the FIT devicetree passed from SPL
      riscv: spacemit: k3: spl: Detect the boot device
      configs: spacemit: k3: spl: Enable YMODEM loading

Yixun Lan (6):
      clk: spacemit: k3: use dummy clock to solve parent lookup
      mmc: spacemit: k3: Add compatible string
      riscv: spacemit: k3: Allocate SPL FIT load buffer
      riscv: spacemit: k3: set boot device to SPI NOR
      riscv: dts: spacemit: k3: spl: Enable various devices
      configs: spacemit: k3: spl: Enable boot from SPI NOR

 arch/riscv/cpu/k3/Kconfig                      |    6 +-
 arch/riscv/cpu/k3/Makefile                     |    1 +
 arch/riscv/cpu/k3/spl.c                        |   52 +
 arch/riscv/dts/spacemit-k3-binman.dtsi         |   24 +
 arch/riscv/dts/spacemit-k3-u-boot.dtsi         |   94 ++
 arch/riscv/include/asm/arch-k3/csr.h           |   20 +
 arch/riscv/include/asm/arch-k3/spl.h           |   11 +
 board/spacemit/k1/Kconfig                      |    2 +-
 board/spacemit/k1/spl.c                        |    2 +-
 board/spacemit/k3/Makefile                     |    5 +
 board/spacemit/k3/spl.c                        |  144 ++
 configs/spacemit_k3_defconfig                  |   38 +-
 doc/board/spacemit/spacemit-pico-itx.rst       |   11 +-
 drivers/clk/spacemit/clk-k1.c                  |   87 +-
 drivers/clk/spacemit/clk-k3.c                  |    6 +-
 drivers/gpio/Kconfig                           |    7 +
 drivers/mmc/spacemit_sdhci.c                   |    1 +
 drivers/pinctrl/spacemit/Kconfig               |    8 +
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
 include/configs/{k1.h => spacemit-k1.h}        |    0
 include/configs/spacemit-k3.h                  |    3 +
 include/soc/spacemit/k3-ddr.h                  |   13 +
 33 files changed, 3255 insertions(+), 79 deletions(-)
 create mode 100644 arch/riscv/cpu/k3/spl.c
 create mode 100644 arch/riscv/include/asm/arch-k3/csr.h
 create mode 100644 arch/riscv/include/asm/arch-k3/spl.h
 create mode 100644 board/spacemit/k3/Makefile
 create mode 100644 board/spacemit/k3/spl.c
 create mode 100644 drivers/ram/spacemit/Kconfig
 create mode 100644 drivers/ram/spacemit/Makefile
 create mode 100644 drivers/ram/spacemit/k3/Makefile
 create mode 100644 drivers/ram/spacemit/k3/k3_ddr.c
 create mode 100644 drivers/ram/spacemit/k3/k3_ddr.h
 create mode 100644 drivers/ram/spacemit/k3/k3_ddr_ctrl.c
 create mode 100644 drivers/ram/spacemit/k3/k3_ddr_lpddr5.c
 create mode 100644 drivers/ram/spacemit/k3/k3_ddr_lpddr5_tables.c
 create mode 100644 drivers/ram/spacemit/k3/k3_ddr_phy.c
 create mode 100644 drivers/ram/spacemit/k3/k3_ddr_profile.c
 rename include/configs/{k1.h => spacemit-k1.h} (100%)
 create mode 100644 include/soc/spacemit/k3-ddr.h
