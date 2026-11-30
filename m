Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDDE606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 22:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iOdWbJEZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqaT4Riu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6A5760776;
	Mon, 30 Nov 2026 22:02:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JLGEfLCpxtoH; Mon, 30 Nov 2026 22:02:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D831560790
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796076126;
	b=ZiPVVAhuH7vQ/ksVi3FEtwMHsejSUpXvYc6oMEoa6RUNQ02A1s0Mo/CK4FVoZqUsWTSb
	 omGpmrwu99iASgYOMIauHd/Teox7ZgrmR6dN/a8hFNkCGQo8pwWjZ1xa3NuQlnTWz15Me
	 II9ae0OvddA9Ed+pKLE67cSgePkOMzI93GZgLHUcLlE9A35Hxj/YkEGLTH4Sueur15dfH
	 pz+SWZPSl1Vg/RbPeJWOrGcM8k1BWDKJnXkmm1+vTKqdm7MHRX+xr6Y9CH2i/SFW5E7Wy
	 qqnogSqptvdeq54kTEsrllUIbMIX8mppOwxZ/fz4zhivFpfXtkge4kezkTUZlm31mAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:Errors-To;
	bh=cR1V1RG0a4bqUxWSwGE/u4ngWSaFP+QB6rfkME92NX8=;
	b=Av/jINjffi/ZnBBIGSPF3xhQIdl5IuT5NbExNQNKJlWbcxQMze8ZfIubAdXRN5En/08N
	 /TkENbHQlztcpwXLrX8hOr5bom8fYGywBAlFthYdQO30BExyZoMUJCtqktkIMUE+96PDw
	 csFPOh2uIUfyYkeHr3/tnwyxrR74vmEwe5adDNq5+RewlQuHRQUPpbB+/3hY79Ho+HDUd
	 w4occ2FDPJcdbrha2u5R6bVoixoG9RXZQJhiVqdposCi8n2m5pDFmmJWja/h+4z9xDIUV
	 VrydCdMHQ0xu261pEk/dy1wcDTpKjx8Y6EVSDZnUFikcf6tbaGL+oILUv6JCawP5+rg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796076126;
	bh=cR1V1RG0a4bqUxWSwGE/u4ngWSaFP+QB6rfkME92NX8=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=iOdWbJEZfgB5eO9ml/pynAJfB9TNClkimBOaCGa875A8Mkf0fqfoANR8S81HPSN/n
	 bKO1jlBq/ZLY5VohtFL+/K85qMJZGqBFijSLl/CILyNtDg0jdDlpFmZj/C4BmjoC4J
	 i1KEW2sg3bq4f/OmVAdAGLkSVW8TTcw+1FNIwqtaEGkXCN1rMc6x30aN0665UdoPFf
	 a8IEdiOg30XJpMP2Kk0NMWzhdqGIqCxTgsXLM3JfPHd1gSOdJlxK1jJDmEBhb99kR5
	 qRWV4ZbNh26L2oP/UbeY2oTNEfdDaPYvNOzIkn6RfdZwbCKmt8Y252ja3Bo+3flxvW
	 Df2PfxM1cylpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D831560790;
	Mon, 30 Nov 2026 22:02:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C313749D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A33314074F
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qpVJvYY1tivK for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 22:02:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CAF414074E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=VqaT4Riu
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CAF414074E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 655E160D01;
 Mon, 30 Nov 2026 22:02:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2B21B1F000C1;
 Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796076120;
 bh=cR1V1RG0a4bqUxWSwGE/u4ngWSaFP+QB6rfkME92NX8=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=VqaT4RiultEbd+xbDKYPdRRp6OL2ZocSHCIrnA/khsmu68xX7mLeooGROQrGbq/lI
 Ob0kaMSr/IsAAkvgSoX3wAU4bPV4MCmFzxAaN5+y1coXQuJEMjxstV2sMRb/G3kVUz
 1D0RfcgvHO/SADcarGK2IfwbCMVxgJfdJFWUp4+To/aj/63gXE8aWe5XI3KUQhA7US
 Lxf78fmEYK15aCbF4XWfoaRGiByLVvxUQB36CPsJyv3D7CkZfiv6pJapH7JS+y6cxC
 PxlkZmMuRCnfJdawYSHtyAH2ZDtKkbF7aA1X+JtSHJU3mRoyQbIHpZh4WN/x7Hp3K1
 dB+S/aMt2IMvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AC9AA4EA0E;
 Mon, 30 Nov 2026 22:01:57 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH 0/5] mmc: meson_gx_mmc: resample and DDR52 for the
 ODROID-N2 eMMC
Date: Mon, 30 Nov 2026 22:01:44 +0000
Message-Id: <20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEjyDWsC/x3MQQqAIBBA0avErBtQM4OuEi3MmWqCLBQiiO6et
 HyL/x/InIQz9NUDiS/JcsQCXVcQVh8XRqFiMMo4rRuF0SDve0BPGxKl1qClEGzTsZush9KdiWe
 5/+cwvu8H+PlsaGMAAAA=
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Sean Anderson <sanderson@brivo.com>, u-boot-amlogic@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Nick Xie <nick@khadas.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2303; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=W5nfhy1KR075jK54Dbvijp+kzm3FNdN1Svi4trPe9/A=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8n4IOuc1cunjhLz+5dd8mKLwxmB4yvy6OXzKA8eN9h
 s5HpnbGHaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAi2aKMDHuyp6S+n9ggx3dE
 0JRhrcVWY1ndPQfzL/JWTlxtutLiLhsjw28xI9XGmuZkttZfD/2KVKbs7g2sty68GJG88Nzb+wu
 f8gEA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit f7e3eaebd300 ("mmc: meson: Parse devicetree properties") the
eMMC clock of ODROID-N2 and N2+ in high speed mode is 50 MHz instead of
40 MHz. With core phase 180, TX phase 0 and ADJUST reading 0 (no input
resampling), the N2+ falls back to a 1-bit bus and reads on the N2 are
intermittent.

Patches 1 and 2 add a U-Boot-only "amlogic,adj-delay" property for the
input resampling delay and set it on the N2 eMMC. They fix a regression
of v2027.01: f7e3eaebd300 went in for v2027.01-rc1. The delay is set per
board and not as a SoC default because it is tested only on N2 and N2+.
HS200 with tuning, as Linux uses on these boards, is not available: the
driver has no tuning.

Patch 3 stops the clock while the rate changes, as Linux does. Patches 4
and 5 let a board opt in to DDR52, which the MMC core already tries first
when the node has "mmc-ddr-1_8v", and enable it on the N2 eMMC. Patches 3
to 5 are not fixes and can wait for next.

On N2 with a SanDisk SDW32G a read of 256 MiB plus crc32 takes 13.8 s at
24 MHz in the Armbian build of U-Boot v2026.07, 7.5 s in high speed mode
at 50 MHz and 4.9 s in DDR52.

This replaces "arm: dts: meson-g12b-odroid-n2-u-boot: limit the eMMC to
40 MHz" <20261128-n2-emmc-40mhz-v1-1-fbfa199affdd@iav.lv>, which capped
the clock instead of moving the sampling point.

The bus speed matters to us because we copy, back up and deploy whole
partition images of 1-3 GB with U-Boot.

---
Igor Velkov (5):
      mmc: meson_gx_mmc: add the amlogic,adj-delay property
      arm: dts: meson-g12b-odroid-n2-u-boot: resample the eMMC input
      mmc: meson_gx_mmc: stop the clock while changing the rate
      mmc: meson_gx_mmc: support DDR52 on boards that ask for it
      arm: dts: meson-g12b-odroid-n2-u-boot: use DDR52 on the eMMC

 arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi      |  6 +++
 .../mmc/amlogic,meson-gx-mmc.txt                   | 26 +++++++++++
 drivers/mmc/meson_gx_mmc.c                         | 53 ++++++++++++++++++++--
 drivers/mmc/meson_gx_mmc.h                         | 10 ++++
 4 files changed, 90 insertions(+), 5 deletions(-)
---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261130-n2-emmc-adj-ddr52-4dcc437e6b4a

Best regards,
-- 
Igor Velkov <iav@iav.lv>


