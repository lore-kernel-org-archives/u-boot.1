Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B492606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VPUBCNWF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfR3pmwO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE50840D0E;
	Sat, 19 Dec 2026 14:10:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bupamLJdivym; Sat, 19 Dec 2026 14:10:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D2FA840D05
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689439;
	b=rWahTPICGie9RyvxlxNJREmaDYLMfrAZqXGaivK1wVkgPPaxr9AlcmqEIO0sZQaFoBo5
	 u1E9nt9wV63tmjkJ2UhqVO5onx26UOuY0IttKtCqRmOvZMQbEc9Z4i9EqDAi6B0YmQv90
	 zDFWvG9Or5HsCUWgVRJjli/GALf6LEERyNs5MGZ/xSm2bVp96sksUc5pnal1TsHlcochQ
	 LmQOg3m6HmwQ0fdwfwx8Zc2xxZB4AgEk0VeIZfijH2uyp0IdCHN9j/SnFtqx2jJW36Xwo
	 6AHpzGgMHxZVZfcyTAWbbqCArTC8sR1yDoSwV9pV9faKWFEFPldBL1XPMlADvjlwmwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:X-Mailer:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=bjC2GYLy2cjScFWjFlK2Ci6/WmVNWD8JqCihix5AboI=;
	b=Tz/Ew3bFhnMPXP2JXHAhNpYdKux0Eqy4uIh0g6AT37U0fn68Bxt8NGwywN+UM4mb3Upb
	 JxhkgVqNPqil8lACaH/ZzV6/QKbvpK14FjI/5emzLSjnWm3Ib+dEN4ty57PKs8F7VI55l
	 b7WFwnjjVtEPRluJm35T68Jo8eyrvydTayErT1GqejsUfpmIe3axkQh/YP323ZAp7YTsi
	 uPr3uc2kBfKMVM0uHFyqWtk2JdQOZqPhtsMrhpMJtCu03MWh3DfkC6UtPwEJoLm6c2jhS
	 ZnLf2P02c1MCfyH2teMxiM+zTJjReQMg2E3nV0lW6NbuNqW7GfC282+03+lwJWmSxcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfR3pmwO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689438;
	bh=bjC2GYLy2cjScFWjFlK2Ci6/WmVNWD8JqCihix5AboI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=VPUBCNWFdAJWDoD7Z2w38yOVhAe/opNjKfXqpzgE4IY3pWfpGNcMD3iJ0ViJRurst
	 FDHOT1bEOs79QhurujfpqeIsOMydlB7e7MN4H23AV1Df6Oxa8QiE5+iU+i5bKH57jZ
	 GNyZI+cnxBJvwU30Pb3gHQLIgkZhzXaDQymG/WZqKxrMhMY818+QR2i9F9YvNbtqER
	 +m75Qq5Oft/S0LAa02IksY9D9IXBt9rQuN9Bi7mkeo+IE4aO2+tHTB83nr74fLce02
	 FmknK2+JSVWMA3KUHg877QbMPtEEMVeHq9yz0l/6bX/oE3KTpTX/KSn2AF2H/vzSiF
	 0dm2tWDc4QuaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D2FA840D05;
	Sat, 19 Dec 2026 14:10:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E94EF3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 08:45:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6042041081
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 08:45:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0W7XBAAG6RE2 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 08:45:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 86E5441011
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+znamenacekjakub.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IfR3pmwO
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 86E5441011
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 08:45:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF414605D0;
 Sat, 19 Dec 2026 08:45:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 032681F000D9;
 Sat, 19 Dec 2026 08:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797669918;
 bh=bjC2GYLy2cjScFWjFlK2Ci6/WmVNWD8JqCihix5AboI=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=IfR3pmwOmF/giCRqx9FnClB/caXFMfqebdq7Oo+S/RfFgmurKvyMY5fZBhbX6RF9t
 nIYg/AfJkKCeg1i9zIZIffF9GiWanbSBjzti0Q6amA3hKifRDaeAgsRNirlQD6IgSf
 w7RemV6D1Ak13YHoPhnXsC+xWi/Z2NvjQEGNA3mBCHo0Gpg6d/mdnj53SUZAl/zTpe
 uqEdMqdTVVttd0EaffmfIMDtCThKXSSDXDKAbYUkmAAA0S/z0vBUAbYjYMkW2b0Ngx
 jgkkLExxtu4+QJfAd0c+bWAWXFFKAq9IFYHM4IFCvMZ0n9Hw3ZkhZU8HJUTPqxOm0b
 hkLZPZ5p49oZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 84AFD55779;
 Sat, 19 Dec 2026 08:45:17 +0000 (UTC)
From: =?utf-8?q?Jakub_Znamen=C3=A1=C4=8Dek_via_B4_Relay?=
 <devnull+znamenacekjakub.gmail.com@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: venkyada@qti.qualcomm.com, trini@konsulko.com, ilias.apalodimas@linaro.org
Subject: [PATCH] arm64: gic: follow the GIC-600 redistributor power-up sequence
Date: Sat, 19 Dec 2026 09:45:17 +0100
Message-ID: <179766991709.31481.15029772317432907323@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797669917; l=3600;
 i=znamenacekjakub@gmail.com; s=opendot20261219; h=from:subject:message-id;
 bh=AYf65wZcPMNRotfLjGEVWRt1bVErMV2u/Tpq1DoNmQI=;
 b=E2LaQi7//lb5OsoZ63O+aXaCKWM9s30kCdlMEJHIDeVJ28qWJZ8M3g2YAiKvcw4C+NWA0MMac
 ALaYjVdPxUWBwoMSdYxCWB700ks0sOt98yCH+kn+gXN+5N02Ta2U2MN
X-Developer-Key: i=znamenacekjakub@gmail.com; a=ed25519;
 pk=DMjWCmBB2hEk+Z0azd7cbdXJWFRDIs8i7cg/Pm/8kvo=
X-Endpoint-Received: by B4 Relay for
 znamenacekjakub@gmail.com/opendot20261219 with auth_id=1929
X-Original-From: =?utf-8?q?Jakub_Znamen=C3=A1=C4=8Dek?=
 <znamenacekjakub@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 14:10:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: znamenacekjakub@gmail.com
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jakub Znamenáček <znamenacekjakub@gmail.com>

gic_init_secure_percpu() requests redistributor power-up and then polls
bit 1 of GICR_PWRR. Bit 1 is RDAG, a write-only bit that selects whether
a request applies to the whole redistributor group. Its read value says
nothing about the power state. The power-down status is RDPD, bit 0.

Polling RDPD alone is not enough either. The GIC ignores an RDPD write
made while the group is in transition (RDGPD != RDGPO) if the new value
does not match RDGPD. A power-up request issued while the group is
powering down is therefore dropped, and a loop that writes once and
then polls can wait forever.

Implement the power-on sequence from the Arm CoreLink GIC-600 TRM
(100336, r1p6, "Redistributor power management" and Table 4-26): wait
until RDGPD equals RDGPO, write zero to GICR_PWRR (RDPD = 0, RDAG = 0)
for this core, and repeat both steps until RDPD reads as zero. Only
then continue to GICR_WAKER.

This matches gic600_pwr_on() in TF-A, drivers/arm/gic/v3/gic-x00.c at
87cc23006627. As before, the loop has no timeout.

Fixes: c6a13f3d6f07 ("arm64: gic: Add power up sequence for GIC-600")
Signed-off-by: Jakub Znamenáček <znamenacekjakub@gmail.com>
---
This patch was prepared with AI assistance. The register sequence was
checked against the GIC-600 TRM and TF-A sources cited above.

It has not been tested on hardware. Testing so far:

- Applies cleanly to main, next and v2026.10.
- Builds with xilinx_versal_net_mini_defconfig and
  amd_versal2_mini_defconfig. For SC598 the GIC objects compiled, but
  the full image was not produced because the ADI ldr tool was missing.
- The new loop was run in an instruction-level emulation of the built
  Versal2 code with scripted GICR_PWRR values. It completes when a
  request is ignored during a group transition, and still spins if the
  group never leaves the transition. This does not model real hardware
  timing.

Testing on GIC-600 hardware, such as Versal NET or SC5xx, would be
appreciated.

 arch/arm/include/asm/gic.h |  3 +++
 arch/arm/lib/gic_64.S      | 12 ++++++++----
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/arm/include/asm/gic.h b/arch/arm/include/asm/gic.h
index fb64ba07..307f11c1 100644
--- a/arch/arm/include/asm/gic.h
+++ b/arch/arm/include/asm/gic.h
@@ -58,6 +58,9 @@
 #define GICR_STATUSR		0x0010
 #define GICR_WAKER		0x0014
 #define GICR_PWRR              0x0024
+#define GICR_PWRR_RDPD_SHIFT	0
+#define GICR_PWRR_RDGPD_SHIFT	2
+#define GICR_PWRR_RDGPO_SHIFT	3
 #define GICR_SETLPIR		0x0040
 #define GICR_CLRLPIR		0x0048
 #define GICR_SEIR		0x0068
diff --git a/arch/arm/lib/gic_64.S b/arch/arm/lib/gic_64.S
index 7fa48648..dd6e24c1 100644
--- a/arch/arm/lib/gic_64.S
+++ b/arch/arm/lib/gic_64.S
@@ -94,10 +94,14 @@ ENTRY(gic_init_secure_percpu)
 
 2:
 #if defined(CONFIG_GICV3_SUPPORT_GIC600)
-        mov     w10, #0x0               /* Power on redistributor */
-        str     w10, [x9, GICR_PWRR]
-5:      ldr     w10, [x9, GICR_PWRR]    /* Wait until the power on state is reflected */
-        tbnz    w10, #1, 5b             /* If RDPD == 0 then powered on */
+4:	ldr	w10, [x9, GICR_PWRR]	/* Wait until RDGPD == RDGPO */
+	ubfx	w11, w10, #GICR_PWRR_RDGPD_SHIFT, #1
+	ubfx	w10, w10, #GICR_PWRR_RDGPO_SHIFT, #1
+	cmp	w10, w11
+	b.ne	4b
+	str	wzr, [x9, GICR_PWRR]	/* Power on redistributor */
+	ldr	w10, [x9, GICR_PWRR]
+	tbnz	w10, #GICR_PWRR_RDPD_SHIFT, 4b	/* Retry until RDPD == 0 */
 #endif
 
 	/* x9: ReDistributor Base Address of Current CPU */

base-commit: 901903cd41243df6d3c0a724cfe50d504e87ec3b

