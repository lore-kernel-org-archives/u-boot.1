Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24586606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yOpRd5cq;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=oS4sHLse
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED5C64076D;
	Mon,  7 Dec 2026 13:15:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1F4t2XfAPfKa; Mon,  7 Dec 2026 13:15:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A476440689
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649346;
	b=T9pr9Hz8IRMQ0zPzbqdfqPNdNBlvLPwXywz7NuBPyAy3jhZ47SWJ+24Ikq70AJs800xf
	 fcxFT+OAhHW3fHMVll4jx/x7Wa6/jq2TfQqB4n1Z4uRAabNDxt5ZBYtcrrvrmWS1AboFt
	 /bn1mMzLyw8tzU6xCwtV47Moq/xIkoQ+KOTd01FpAWxgNAqohrHePlh8B8zbL9tl7BkrT
	 Fx4AYCpWa4KWHn7AHL8qGsQYOFpduCcGG7ITk6ceuGBIO6IRuXWsC/afR1c3uSSqHskXR
	 G54qrk5tL2zo9flup58YCKbYtyszwn1VgZa7gVyfWaSjx0RqH5PxH8oLsGlcZb4wu6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Sqz2mlWn4n3+EePzasB/GixXl8fHtcyGO2f8T0GPNIY=;
	b=a5YCfN5kWi9sKtxnAPCsBNdefS8gJ6X9T6CaEuOoZ5Wjb6HyhKuQ2iaFV+Qn8v+YGhLM
	 yoY0tpf0ej+E4GR0W31hrHVKaCWW0TqjRya3NiVupbl3WxZGtP2DzUAV1pkmRuVEjgP8a
	 IC4TgSvGZKwb4/k/2m00mynYztfmXidqEHgy7W7xkLEgYUQXlIFyKEQE9cBUCfRqIMSsb
	 e3n9DHBu3UQJETAB5d8zsFmzRfpvzlfJlUVaqvwQ2yl32qJ8JdSkNfFuij3ghM2V5mrMI
	 ftHnpyd26Df8/miFUqbL9z6YNDQGqp0JiqhZH659D4j+XH8fv8/TkOqxs+u17mlKGzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649346;
	bh=Sqz2mlWn4n3+EePzasB/GixXl8fHtcyGO2f8T0GPNIY=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yOpRd5cqisQLM4953UesgmSgICD3sWYhZxNXqTcE+CWNkH4G9oaOof3FsdoFVFOCY
	 F7VVznFv/6NGb7VoNP01cFKoZhauQt0kELBvOIgrGfWy+hiDzYkkgqMg6gig9/+qK0
	 9E0LtQQzRGeVWGMndFJH6iePaBy7yF8VpbJlI9W2psu/+shcENVpKvYRvpJoKq18T6
	 /xcDkpqc9tczfm6T1O/pVmjQHdiWe5yQYDbL9izFad9PkBIjMVyJH9xzQF30sxi1Ei
	 IZdyQMTtxhS5ThkVRnCa2Bqpka3E+FXsllueHzKdnoEtwvrpctYhAkhmbzWKxI4SLj
	 sHqjGcFPZG1ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A476440689;
	Mon,  7 Dec 2026 13:15:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93DD895F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9125D606D7
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 76OfAiaUYsTK for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:16:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 168D0606AE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
X-Greylist: delayed 64 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 07 Dec 2026 10:16:29 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=oS4sHLse
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=7944e803c=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 168D0606AE
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1796638589; x=1828174589;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=bxkztjeD4ai+eRPc/3HwWBLAT0L8atzXfHvec/kI6m4=;
 b=oS4sHLseKnmlzskn1gJW+91jczTAiHsbKrEVFwKhdb4UhyIHG8wA8cFj
 OAGDxgX8mpex+/Z+f19F6S/uf7D4KWKSu1mCxFxwFmIMiNLFlW5qOoflu
 3njKwctJfWjQpatCDFaKAvl2TppfKtYWb+Mc0OBbf58MzN6PFM7+YZSmR
 ICrIVv7H7OrP4cW2rb38Fz39mpEDrj+J78nSNWvKsP+Y4FctA41Omj23M
 CqCfVixf1qlYDelTofMRu1XtouybNnaRvv0Og5dPiLY0YJpO7mCYXJjBh
 lsSTxkmN6QtCQVGAUcCiZtzsySGRy78VIVvfRoIkXvPvQtpbNZL7kWUU+ g==;
X-CSE-ConnectionGUID: fd8P5UJ9QnWo3thtlCF9uw==
X-CSE-MsgGUID: 354TlQ9WQiKpw9YVXnYHlg==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="67552970"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 07 Dec 2026 03:15:22 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 03:15:20 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 03:15:19 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Tim Ouyang" <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, Yao Zi
 <me@ziyao.cc>, <jamie.gibbons@microchip.com>
Subject: [PATCH 0/6] microchip: mpfs_generic: post-2026.07 cleanups and SD
 card fix
Date: Mon, 7 Dec 2026 10:22:41 +0000
Message-ID: <20261207102247.66878-1-jamie.gibbons@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series contains a handful of cleanups for the Microchip PolarFire
SoC (MPFS) generic board support, along with a small fix for SD card
boot on the Icicle Kit.

Patches 1-2 drop leftovers from the move to the upstream Linux device
trees:
 - Remove CONFIG_SYS_MEM_TOP_HIDE from the defconfig, as the device tree
   now takes care of reserving that memory.
 - Remove the stale mpfs-icicle-kit.dtb entry from
   arch/riscv/dts/Makefile. The dts is no longer in that directory, so the
   line is redundant and can cause build errors when the DTB isn't
   present.

Patch 3 guards the system controller code in mpfs_generic.c so the board
code builds and runs cleanly when the system controller isn't enabled.

Patches 4-5 move RNG enablement out of the defconfig and into the MPFS
CPU Kconfig, then drop the now-redundant options from
microchip_mpfs_generic_defconfig. Other MPFS-based configs therefore get
the RNG without having to enable it themselves.

Patch 6 enables CONFIG_MMC_IO_VOLTAGE and CONFIG_MMC_UHS_SUPPORT. Without
them, some SD cards fail to initialise during boot on the Icicle Kit
because voltage switching is unsupported.

Thanks,
Jamie

Jamie Gibbons (6):
  configs: remove SYS_MEM_TOP_HIDE address
  riscv: dts: remove dtb build for Microchip Icicle target
  board: microchip: mpfs_generic: add system controller config ifdefs
  riscv: cpu: mpfs: enable MPFS RNG support
  configs: microchip_mpfs_generic: remove RNG configs
  configs: microchip_mpfs_generic: enable MMC I/O voltage switching and
    UHS support

 arch/riscv/cpu/mpfs/Kconfig                 | 2 ++
 arch/riscv/dts/Makefile                     | 1 -
 board/microchip/mpfs_generic/mpfs_generic.c | 6 ++++++
 configs/microchip_mpfs_generic_defconfig    | 6 ++----
 4 files changed, 10 insertions(+), 5 deletions(-)

-- 
2.43.0

