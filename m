Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C41606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 22:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Lrzfto3l;
	dkim=pass (2048-bit key, unprotected) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=CJWF/bKn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0485740B43;
	Sat, 12 Dec 2026 22:25:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZekpHm8jgGOA; Sat, 12 Dec 2026 22:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D96CF40AF5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797114311;
	b=r61SXdskFFyjvyOa3OZPAEC+PspeFPnO8iPnfYIA9X0PHqk+FJ78oQZLqiOPIMS772TS
	 EbybYueGPGyIerN2iM67R4TaTVNY0Wr58+sRdPJgHSwFP5KTJrCDk5flDH6MKagj6YHcr
	 fW7UzqNdpOMtfOdO1NjNOEd747aphKYCl5mA5mBkSWkiwNXFxanqEiSd4T65kulJrsy9D
	 S58lnGDRCn34Oa87HXIXkeWzIW2RRjeNQqjRleNDDrPCXJBU30YDY7bYVAuwUaC62jUJm
	 5Q5oNbcbgjvnjAxMIa8L/FiyGnV1A5vIXDJlGymUYrKvXPaCXk4+QlymRnmaGW+fkXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797114311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/KiD37+nZnNjLftEE3R84lXs1NKe91iui7tkAaN13lM=;
	b=knDwsb+22LmHzEYm7QFP1w0+dvYeJxueCR8SAoAwQwUzAvtZqHqN1XZwz6J3PsCq9cTT
	 E+xuhpriKiigos3IDLZsObO3xxM9GyxNsukwTFRTT7M4NEK7CN4f9Ll8Kf4XdwIT77EnP
	 XzDZKfEiFhBldgSb2xMY6cQB1d3eKYLSF3lolBwbe8hmNVbGHVOomVNoCb9eMCn+CUdpy
	 9XpgRLZ5rBc41E81cP5neL2JHEaWdVUIUQ6qxF7uSCy+gLR5NOduRs08QAVj/GJ9T1eyh
	 QtC9uUWPEj5ukVOIPNaMf062Oy6z7YqoG3VxxXFZNiynD2udu2ZRd05pAzTMj+EJc+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797114311;
	bh=/KiD37+nZnNjLftEE3R84lXs1NKe91iui7tkAaN13lM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Lrzfto3lbYuUO92jkh2SksbtVifwUb+ov+BjZH+zNDMYcSpZNpV/hlB4yEyAREU0Q
	 qOZKqw3IqUzcdY/PqEDPuTZo3i2MvNBxBeaAOKfOrZ9NOU7g3YspfwC8nWNQW9l3SB
	 AZUd0vDlCB0K14denJV//z4SM7k9F+DONqhBnA81FxDEntjogFrEPV+EljncQIBcF8
	 G8SZV7nDDiTueH9PQcJ8SGvgZ8jiB3MHEuRa41RSZ50PbhmH6s+kWto/Ort8jbFPIZ
	 UeF/EwFwlLlkz5OeTl4tkPbQwUQ+s+c6XbzRvzIuLj4YgswawMoyrg10G2SkQXizda
	 cVpoAi6EY6Eiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D96CF40AF5;
	Sat, 12 Dec 2026 22:25:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D8E28D7
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:25:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB380811B2
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:25:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lgia9uCUAgtg for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 22:25:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9DA4681157
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=119.15.109.137
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=119.15.109.137;
 helo=www.nmnhosting.com; envelope-from=alastair@d-silva.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256
 header.s=2025a header.b=CJWF/bKn
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9DA4681157
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:25:04 +0000 (UTC)
Received: from Hawking.lan (hawking.lan [10.0.1.4])
 by www.nmnhosting.com (Postfix) with ESMTP id CBBD44020B;
 Sun, 13 Dec 2026 09:24:52 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a; 
 t=1797114292;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/KiD37+nZnNjLftEE3R84lXs1NKe91iui7tkAaN13lM=;
 b=CJWF/bKneDvqcytQxQJ5xqQwlgcusctglqbY7Fwc/7VI03RKniZQnC9r4hcl/ZkTmeDdJC
 PqTfpiStqw7UPqgy9wfPpB3d8H6iNbxOQ+KMIlsFg12JcMfEADasf9M5mlvzz4DZ7qW0XD
 KAqI7+JtZWI/FXf4WjsSui6JAUDX45E35f+ImvnoimF0DIID2yY29b5YpwsqZcfChI71t2
 7+zOvzdve79adlhJrcLkpxOcVlr2RjJdy3U7AqnzAsvhaijlgdTJRArUqd8jDzf9RMC9jy
 ox7vMYeNt60ZXFLUuPahEAxiOZFYAuXoiN0Y/D1ZPMndsdUZkNR4ci5Z2tCilQ==
X-GPT-Reason: legitimate; the email is a technical software patch
 notification (Linux kernel/U-Boot style) that perfectly aligns
 with the sender's domain (alastair@d-silva.org) and the technical
 nature of the content; the content describes specific firmware
 changes for Allwinner A733 hardware,
 includes a detailed "Changes in v2" summary, 
 and provides legitimate github.com links to relevant code branches;
 there are no signs of marketing, phishing, or urgency, and the message
 follows standard open-source development communication protocols.
From: Alastair D'Silva <alastair@d-silva.org>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Andre Przywara <andre.przywara@arm.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Daniel Golle <daniel@makrotopia.org>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Johan Jonker <jbx6244@gmail.com>
Subject: [PATCH v2 0/7] sunxi: dram: a733: Add Allwinner A733 LPDDR5 ARC PMU
 firmware
Date: Sun, 13 Dec 2026 09:24:45 +1100
Message-ID: <20261212222452.2930528-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261125231442.1266343-1-alastair@d-silva.org>
References: <20261125231442.1266343-1-alastair@d-silva.org>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the standalone, clean-room GPL-2.0+ ARC EM4 PHY Management Unit
(PMU) training firmware, Kbuild integration, and documentation for the
Allwinner A733 (sun60iw2) LPDDR5 DDR PHY.

This series builds independently via CONFIG_DRAM_SUN60I_A733_PMU and
provides the generated dram_sun60i_a733_pmu_fw.h header consumed by
the Allwinner A733 core bringup series.

Changes in v2:
- Rebased onto upstream/main (496cb67596cf).
- Applied dual-rank training fixes from Daniel Golle:
  - Fixed CBT phase_sel capture masks and dispatch arguments.
  - Added PMU_DMEM_ACTIVE_SLICE tracking for active channel/slice.
  - Fixed step_val and hi_margin_val in eye margin scan evaluation.
  - Fixed swapped arguments in both pmu_cal_sequence_pulse_send()
    calls inside pmu_vref_signed_direction_pulse_dispatch().
  - Removed spurious analog/pad/CKE writes in Rx-enable init and
    halted with PMU_ERR_LPCA_NO_CA_WINDOW when no CA window is found.

Thanks to Daniel Golle for the PMU training fixes and to Norman Herms
for reporting the single-rank fallback ADDRMAP0 hang (fixed in the
companion upstream-v3-core-bringup series).

v1 Message-ID: <20261125231442.1266343-1-alastair@d-silva.org>

Tested on Xunlong Orange Pi 4 Pro (6 GiB dual-rank LPDDR5, 3600 MT/s),
stacked with upstream-v3-core-bringup: 100/100 cold boots passed from
SPI NOR with SPL=6144 MiB and U-Boot=6 GiB (LPDDR5, 3600 MT/s), and
0/45 aliasing failures across 0x40000000..0x1bfffffff.

GitHub branches:
- https://github.com/InfernoEmbedded/u-boot/tree/upstream-pmu
- https://github.com/InfernoEmbedded/u-boot/tree/upstream-v3-core-bringup

Alastair D'Silva (7):
  sunxi: dram: a733: Add ARC PMU register, ABI, and build definitions
  sunxi: dram: a733: Add ARC PMU primitives, clock, telemetry, and CBT
  sunxi: dram: a733: Add ARC PMU deskew and BIST training firmware
  sunxi: dram: a733: Add ARC PMU 1D/2D eye training firmware
  sunxi: dram: a733: Add ARC PMU training state machine
  sunxi: dram: a733: Wire ARC PMU firmware into Kbuild
  doc: sunxi: Document Allwinner A733 LPDDR5 PMU architecture

 MAINTAINERS                                   |    6 +
 arch/arm/mach-sunxi/Kconfig                   |    9 +
 arch/arm/mach-sunxi/Makefile                  |   33 +
 arch/arm/mach-sunxi/pmu/build_pmu_fw.py       |  261 +
 arch/arm/mach-sunxi/pmu/dwc_ddrphy_pmu_regs.h |  466 ++
 arch/arm/mach-sunxi/pmu/pmu.ld                |   38 +
 arch/arm/mach-sunxi/pmu/pmu_cbt.c             |  417 ++
 arch/arm/mach-sunxi/pmu/pmu_clock.c           |  938 ++++
 arch/arm/mach-sunxi/pmu/pmu_deskew.c          | 4895 +++++++++++++++++
 arch/arm/mach-sunxi/pmu/pmu_eye.c             | 3224 +++++++++++
 arch/arm/mach-sunxi/pmu/pmu_fw.h              |  553 ++
 arch/arm/mach-sunxi/pmu/pmu_primitives.c      |  531 ++
 arch/arm/mach-sunxi/pmu/pmu_telemetry.c       |  620 +++
 arch/arm/mach-sunxi/pmu/pmu_train.c           | 2660 +++++++++
 arch/arm/mach-sunxi/pmu/sunxi_pmu_abi.h       |  251 +
 doc/board/allwinner/a733-pmu.rst              |  302 +
 doc/board/allwinner/index.rst                 |    1 +
 doc/board/allwinner/sunxi.rst                 |   14 +-
 18 files changed, 15214 insertions(+), 5 deletions(-)
 create mode 100755 arch/arm/mach-sunxi/pmu/build_pmu_fw.py
 create mode 100644 arch/arm/mach-sunxi/pmu/dwc_ddrphy_pmu_regs.h
 create mode 100644 arch/arm/mach-sunxi/pmu/pmu.ld
 create mode 100644 arch/arm/mach-sunxi/pmu/pmu_cbt.c
 create mode 100644 arch/arm/mach-sunxi/pmu/pmu_clock.c
 create mode 100644 arch/arm/mach-sunxi/pmu/pmu_deskew.c
 create mode 100644 arch/arm/mach-sunxi/pmu/pmu_eye.c
 create mode 100644 arch/arm/mach-sunxi/pmu/pmu_fw.h
 create mode 100644 arch/arm/mach-sunxi/pmu/pmu_primitives.c
 create mode 100644 arch/arm/mach-sunxi/pmu/pmu_telemetry.c
 create mode 100644 arch/arm/mach-sunxi/pmu/pmu_train.c
 create mode 100644 arch/arm/mach-sunxi/pmu/sunxi_pmu_abi.h
 create mode 100644 doc/board/allwinner/a733-pmu.rst


base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
-- 
2.53.0

