Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21D6606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AvYCFFEo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biAJJC1n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E77C810D1;
	Wed, 23 Dec 2026 20:14:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Z4yUJlBHvVb; Wed, 23 Dec 2026 20:14:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 42F7F810CD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798056879;
	b=XBjilwOgWgmvFX+igVpywLxarso8dkFJ14sxMx4S6sOMfWOXmuIUvduWEb9qqH+9pkJs
	 jGYA+C8unYFI8hFc4v6jz5jdMVtN6p/tPUAdrSXrbrTnvyO36wSvfwgiwpF0gJMnQNb5d
	 MBZdJOs6FYQ1DFvxHkGnPEhfuPdDyO6p7WrkMk4wIIMK2hKm1CxY1sjehbSgt/USXbsTW
	 Exl/QVGlOezPo+PwRlLupNVWTsacUiw581uFS5iOuMwMlDBmOjQTx21G6Fju5sfEdVpvV
	 yBysODhgtiOl1sKfqV0Lrl+8tVSqLWuhW8kFlCBqjW2gjf06yfJ8LRWh+G5iqabtd/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798056879;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=mwErPgrGmhH5/sQtxx5aylIDja+RpyEiEJ74+9Osta8=;
	b=DfSqRp64BdRyVd5SDKrBJbXbErLV7j9GrEwy7VRB5UEUW7I4LU72CbAI3BGrtidKv2s/
	 X1036w82mE5r0KLlh623EUVpSsF0K5/P+rX1psngCpESO9Kl3q9ms1tw9HLR6Kn1a83YG
	 HXzL7jpTmZFmJ/g21iczPSLfMM/MlnAlk1J2IggsreGwAXmQcpfUP35h9syvkhqlg+c/T
	 o9wOjLSWLPBQVzyPsjobCS2bGqbynDfTO/HxlibwiT7wVMedL1X2Ar3nDn3uURHrd4bkD
	 sapFAMZgZgnrhHdtxJ9IOX7lOB5cLN8RtysMFHZLxSYqxEmd0deigt3ThVwdsDUeLtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798056879;
	bh=mwErPgrGmhH5/sQtxx5aylIDja+RpyEiEJ74+9Osta8=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=AvYCFFEoju9pMi4OC5ECHrJbNTpntn2ENMme7GBBL0pOQu3SM2YBDVSExRR9qOQrw
	 v6eCiJsdCjsn8Y/QGrL3Ululg/v6EurfB+nTXYDL62yuE+1kNDQ0AIeFZtlC3/bWjr
	 iCOKQvL2Igwvo1NHOUsl3UoQZHAzXYZ1Mj52ShkW2jhoFRqf2SX0Nr1QQmvmCQDybh
	 r9fdlC7eS2CfQcGYn9RxSRx8bJqzho9ydP1a+KPPIYVsrrgnPNWNSnyKPQXLSii3ee
	 zcmAQ9/280DyBTiEKyxrG7S/fB+m57tftMwrzTJEpJFiV6ZxZ2+I8TCc0U9RjdNDtQ
	 d/0yO6JNyPKaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42F7F810CD;
	Wed, 23 Dec 2026 20:14:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 862BC22D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7799F402CB
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id anPhEFholUG7 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 19:56:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5708340149
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+jerome.berclaz.proton.me@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=biAJJC1n
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5708340149
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A68C61302;
 Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0E0691F000D9;
 Wed, 23 Dec 2026 19:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055802;
 bh=mwErPgrGmhH5/sQtxx5aylIDja+RpyEiEJ74+9Osta8=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=biAJJC1na/xYcjE+BKCNfpsYr6oQ27N8uhQKFMmVQCgdMqHoeCwYkLdxpP5Pw1FIC
 MKp8jv4LfrqvU9NgYybNJ0YfnI8eGuuU3DOhw6z39qLmhAbfR/Avfiapdb2DZaqzyo
 5SMqJiWm1xIgeq54h6DVbOxF4UOPfXFAj/0Y3bccpSEn9tSmo4BNIXv3X+WjnE/2XC
 XkLoFrlRNfv1Jp21SMwhPpH1ngH5wSh4tonc3obMPCF+SlEzay4D5OgMCboTZck5GN
 zanQitpWvjzjgiZfWDJDU1C2Jaxb4bDmDtHY5FpRKovvw+TWuJFju4DKT68xDa0xLv
 EtfguBGUW4Ptg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5F3045712A;
 Wed, 23 Dec 2026 19:56:41 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Subject: [PATCH 0/8] ARM: tegra: LP0 warm boot fixes for Tegra20, support
 for Tegra30
Date: Wed, 23 Dec 2026 11:55:32 -0800
Message-Id: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAMBSA4VfRubaaWciryMXYwZHQzkgt7264/
 OrvD8DoCBnqJIDDk5i2NSJLE+gns44oyEaDkqrIlMqFx9EZsexSVKUuzCCtRqsh9rvDga7v1bS
 /+ehm7P07gPt+AA/fWVFtAAAA
X-Change-ID: 20261223-tegra-lp0-8746af0d4ed4
To: u-boot@lists.u-boot-project.org, Ion Agorria <ion@agorria.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Peter Geis <pgwipeout@gmail.com>, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4414;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=iDohWltcfU2xRH7gyxPy0ZCQKHsXCVh6NtWDGuAXpIA=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNk66iVSi27ZR7b8/L5rkel2Jcb3xu7f1izkaz7Kv19/4
 5SLOx7M6ihlYRDjYpAVU2RhbTBMnX+CLaBQf94hmDmsTCBDGLg4BWAilxIZ/lec/nf2xYGLieER
 DpOKIu+IL/8675pgvFXs8nTP7/tlnFMY/ukznfD/G7979Y8aH01PpoNbDtxz6Uo1ia3bIGtb/+j
 5cmYA
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailman-Approved-At: Wed, 23 Dec 2026 20:14:26 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: jerome.berclaz@proton.me
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On LP0 (deep sleep) exit, the Tegra boot ROM restores SDRAM from the
PMC scratch registers, then runs the warm boot code that U-Boot
prepared, which restarts the CPU at the kernel's resume address.

On Tegra20 this path did not work with a mainline kernel. Patches 1-4
fix it:

- the PLLM entry of the PLL table had the wrong register layout, so
  SCRATCH2 held CPCON = 0 for the boot ROM (Tegra30 has the same
  entry and gets the same fix);
- the warm boot code wrote to the values of the flow controller
  registers instead of their addresses;
- the encrypted warm boot image was built from the wrong source
  layout, so the boot ROM of ODM production secure devices rejected
  it;
- only SCRATCH2, 4 and 24 were filled. The NVIDIA downstream kernel
  filled the rest itself, which mainline does not, so the boot ROM
  found zero SDRAM timings.

Patches 5-7 add the Tegra30 warm boot code (based on NVIDIA's L4T
U-Boot), share TEGRA_LP0 between both SoCs and pass the warm boot code
to Linux with the "nvidia,lp0-vec" property of the PMC node, which
Linux needs to enter LP0. Patch 8 enables LP0 on the Tegra20 and
Tegra30 boards that have the AES engine enabled.

Tested:
- Microsoft Surface RT (Tegra30, ODM production secure, encrypted and
  signed image): LP0 suspend and resume, waking by RTC alarm, power
  button and lid.
- LG P990 (Tegra20, not fused): LP0 suspend and resume, waking by RTC
  alarm and power button.
- Every patch builds without warnings for seaboard, surface-rt and
  star, and the series for all boards of patch 8.

The series is based on Svyatoslav Ryhel's Tegra tree
(https://codeberg.org/clamor-s/u-boot, master at c4bfc9b4b1b): the
Tegra30 warm boot code reads the SDRAM sets of the BCT through the
BCT layout of "ARM: tegra: Refactor BCT patching process", which is in
that tree.

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
Jerome Berclaz (8):
      ARM: tegra: clock: fix the Tegra20 and Tegra30 PLLM register layout
      ARM: tegra20: warmboot: fix the flow controller register writes
      ARM: tegra: warmboot: encrypt the header fields and the copied code
      ARM: tegra20: warmboot: save the PLLX and SDRAM settings for LP0
      ARM: tegra: move TEGRA_LP0 to the common Kconfig
      ARM: tegra30: add LP0 warm boot support
      ARM: tegra: pass the LP0 warm boot code to Linux
      ARM: tegra: enable LP0 on Tegra20 and Tegra30 boards

 arch/arm/dts/tegra30-microsoft-surface-rt.dts   |   4 +
 arch/arm/include/asm/arch-tegra/warmboot.h      |   5 +
 arch/arm/include/asm/arch-tegra20/tegra.h       |   1 +
 arch/arm/include/asm/arch-tegra30/sdram_param.h | 196 ++++++
 arch/arm/mach-tegra/Kconfig                     |  10 +
 arch/arm/mach-tegra/dt-setup.c                  |  68 +++
 arch/arm/mach-tegra/tegra20/Kconfig             |   5 -
 arch/arm/mach-tegra/tegra20/clock.c             |   4 +-
 arch/arm/mach-tegra/tegra20/warmboot.c          | 327 +++++++++-
 arch/arm/mach-tegra/tegra20/warmboot_avp.c      |   4 +-
 arch/arm/mach-tegra/tegra30/Makefile            |  10 +
 arch/arm/mach-tegra/tegra30/clock.c             |   4 +-
 arch/arm/mach-tegra/tegra30/warmboot.c          | 774 ++++++++++++++++++++++++
 arch/arm/mach-tegra/tegra30/warmboot_avp.c      | 273 +++++++++
 arch/arm/mach-tegra/tegra30/warmboot_avp.h      |  92 +++
 configs/endeavoru_defconfig                     |   1 +
 configs/grouper_defconfig                       |   1 +
 configs/ideapad-yoga-11_defconfig               |   1 +
 configs/mot_defconfig                           |   1 +
 configs/n1_defconfig                            |   1 +
 configs/ouya_defconfig                          |   1 +
 configs/picasso_defconfig                       |   1 +
 configs/qc750_defconfig                         |   1 +
 configs/star_defconfig                          |   1 +
 configs/surface-rt_defconfig                    |   1 +
 configs/transformer_t20_defconfig               |   1 +
 configs/transformer_t30_defconfig               |   1 +
 configs/x3_t30_defconfig                        |   1 +
 include/configs/tegra30-common.h                |   6 +
 29 files changed, 1779 insertions(+), 17 deletions(-)
---
base-commit: c4bfc9b4b1b55c00e15a1761a178fe65de0f8abe
change-id: 20261223-tegra-lp0-8746af0d4ed4

Best regards,
--  
Jerome Berclaz <jerome.berclaz@proton.me>


