Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD50606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nGmkdkXH;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=H3fdMQ1t
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3DFD281125;
	Wed,  9 Dec 2026 16:36:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dmVafNJP59GB; Wed,  9 Dec 2026 16:36:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0E7428112A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796834181;
	b=A24QUv2sXd/TLnE/lgT2bj+9jI85TilBHRsXP6d8XGkgMvH/eNkCHEPV2G/vl2FFWoll
	 ICSWanxB9vU3YGggSXgetgj0Qr7myY+I3obfP/HGwhOe/pvox9C9+1vLeKZyKvn3Saso6
	 bvxBpT21qAO5gQjkOIbgijRltJIgUmaIBUaTnfxMINf9tUoPQM/1KxkXdDM786ziun0x2
	 mkRYb6kMPF1N9bKqchUxXOYOc90g2+n8ofNoKnGekqRM8v1BH2CXuUJKWQOhsW+HrH7p8
	 CL1VdZ34a6c414k8cXoA1Vx9UVkXymIFqxPG5Yyn3u+Hia+A0dhA3XzjMUtO45/fY7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YBfmj0llmubxqNROkN82Hts57GuONRT5Ypez4xpXafA=;
	b=Dy41Islqm1nUOfMeGvRSP4OjvmuEYCPaU8CNnejRxzHdQQRa4Q0frsORv4fDscg5odPE
	 zIC4tz/Q2ZE+3vuOUucYagd/E3qN3yJHa3LMGwbUyw6s//K2nMU6jrwQ1Qtri3Pfp+Mvj
	 oojxTQoUxdqlsorJXBnP081GM2be/ESgJF5ZIvnxTdp5NvKFay965JjeC4SA2xUbAdrSG
	 UO77mrYK5cX7EZeJPnf9geLhBLH2LupnAStuu9M2Qfs+PSCeI7+PaCCs5z8IVcT+oUPI1
	 WH0gYOLFCUSSVV1aidM5xeh3SK9Yo/xID7StkWoRhQ6onICQjbEXWWvQ0ervLhNQQ/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796834181;
	bh=YBfmj0llmubxqNROkN82Hts57GuONRT5Ypez4xpXafA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nGmkdkXHGhz22qQUXlgkDX/6K/3U/C9zAkD55+a8GEhpAj3yR/8LHgZ9I+AW7R3dz
	 TrQew8WVZvELIPMVvfo592K00LWB7wQ61NEzeKDKqnerzQBaqeiMsvdINy9NNc4Q7V
	 K3hjJHKxgTU3YxEL5X4irXO2kPFYxWn6z5jk9LtKcNCkx7qGpfVva5FVsF9lL379z9
	 sdfxppEOsUq8IkfF/EmyRgXYumNzQOhSKXU37L+aSw9WZLDqHxIGrzVvvCXBF0zhNL
	 baEqdwcUNyV7ZD3/BbmkOGt96LuZ0JX5zvdSiagvXGBt90Y8mpyfV9hYTaE1DuNy5Q
	 fcDNO6Wb3lLOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E7428112A;
	Wed,  9 Dec 2026 16:36:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 48D662FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:36:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 46A1D60A50
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:36:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PeipqtJslpQc for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:36:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B7AC760A42
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b12a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12a; helo=mail-yx1-xb12a.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=H3fdMQ1t
Received: from mail-yx1-xb12a.google.com (mail-yx1-xb12a.google.com
 [IPv6:2607:f8b0:4864:20::b12a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B7AC760A42
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:36:13 +0000 (UTC)
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-6798eb0d190so706028d50.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 08:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796834172; x=1797438972;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YBfmj0llmubxqNROkN82Hts57GuONRT5Ypez4xpXafA=;
 b=H3fdMQ1t/9CWcSMIiBH3OKs+Fh7zlWwJa9IwReQhd48gQ2jaA4szJDEaR1cB9kSsiM
 Wnba7QBVgyj66ZtNxGSW4u0uEQtnq9lkReNRKCrSOYAQA4oFNgypXGPMa5tUP68SRKga
 IDnTfIRAs9KfrhfsokOlwVhaMqCASlp1HwuyDLcI/kyci2yvFM5z45YMErIIuoF6xEt0
 xTgF0P6g6mayySTO158591FJawU/awrE90fmhcmxPSVi6MjGsQxOVK86VNeDH38OcK6d
 eQA1qidv1bDHwdQFswTvrsYBSd1YwJ+8uOx/OW/p6pcdA6Rqyw7djBbcqiwXJ9hBWe3l
 FDfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796834172; x=1797438972;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YBfmj0llmubxqNROkN82Hts57GuONRT5Ypez4xpXafA=;
 b=iBJXU8bjFZckfRCBtTC8GuFio5UFeLerW9UY54s+bGaqTgNCV7oKMUNwEqttQR2cSq
 XxG/+VN1R+TzxoS8oYJbYZcrpwjvcB2PhfIE1NQ4LdWT1F1W4zUKxDHJdIQArNKfm3BE
 tUYWN17yQdUs3qGGc50mGiG2Npr0C2gZWCYCVGBvMRJ89Tiu8/w4LId6Vj9XbakLkQDj
 g1h0gZVnpHWx+LdI/h6Rj/uF8wWr0UTP7IvdiwyVDY83kza9k0M3bBrcrF8a/0UX2LkJ
 +O9ty1v9QBDd4UERvcY5alOj6VgAtFEc5BlBXyIDxbEGBafdH1ltk+aSvs2IcI70Fs1g
 FunA==
X-Forwarded-Encrypted: i=1;
 AL+hErH3vW4ekTUK2UCMVzygtnktBClvjZ7T6hLHP36bGpk7OJWasYD7uQDLjF3Y0YbPEEd+S3tgodo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/de0siFQJfwTNm7lySHgIIAjGgtLVcMj4+GjAbB//4PGOy2kbN
 isUhvGn3mltKvPH+QU8CL0+WEdWw8leuwaxu93Vw0Y73mNFJZTFJCTjJg46Kkd7/a4A=
X-Gm-Gg: AZFdTZckT7Z7nOXr5voQFwJhi3rbJJL5T0q8TN/oQKoXAH4YcHjYU4jiYhfh0U02Juu
 ah7Ay36yhrU4sYzOC8dySl8795Uisq1nftqFBbKoGTxo04FmyzV+v3aFiSLUADky71QKMeWkDly
 vheycC8/L/IbH32XHwft33UoZbj2i4Yn4uRNgTsxTbKDje1fekXx52yEPuB1Wv/Lw2FfpMP5oSh
 2XzY6e2vokq9oxpmMM24a7fNTaRtWyjAq6UXSm6qv0o1PXti29yeq1YKdOmZErUiOU5M+xzrDkX
 +HQuTJ5rNPhe6UM6ZxCm6dcowSlatFRDjyKdrIwOxmw9LcSjLGFaZLC2gK0BavE3NzPQTO+vP9G
 r7KkLS/7ctuE3GfOUv+lmj1ux218Agyd2TxvVV1yDTCGrFi673qSRH3Tq31hWizprq8Zwud/HGm
 uJJYBpDtQ4e38F6PyHdqC1C4QYBLCa52R6u50q5DHSufbCcr7RdG5yu2kyC+X4EyVDYnv6lqJ3x
 vDmrZ3Dj/Vc8Xg0//5KV4TtiOXBE6X72KCyyYZaOi9JklmK8UH1SUs76fmEEbLVsm4olx0cTtld
 6mBfxbWhqbaBmVbMytvTuNJZKGUUhJJ6g5X9lb/t38AaPTnjw/zf9N8q3MA90x2fG8rulY8nJc0
 sonERbXeZFn/0QhEcmsL+FFNh
X-Received: by 2002:a05:690e:12c4:b0:67d:ea44:ef04 with SMTP id
 956f58d0204a3-6802db62cbcmr1653562d50.94.1796834172117; 
 Wed, 09 Dec 2026 08:36:12 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-6802caf3b59sm1535802d50.14.2026.12.09.08.36.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:36:11 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Wed, 09 Dec 2026 10:35:56 -0600
Subject: [PATCH v5 1/2] riscv: Mark M-IMSIC and M-APLIC nodes as reserved
 in DT passed to next stage in S mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mimsic_maplic_fixup-v5-1-5d363ddeb328@oss.tenstorrent.com>
References: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
In-Reply-To: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When U-Boot is running in S mode, the DT passed to the next S mode stage
can either be the bundled in DT U-Boot and the previous M mode stage
use, or be loaded by U-Boot from some boot media. In the former case,
the M mode stage can fix up the DT to disable the M-IMSIC and M-APLIC
nodes on an AIA system (for example, OpenSBI does this fixup). These
controllers are to be managed by M-mode software, so this is done to
prevent S mode software from trying to probe them.

This fixup doesn't happen in the latter case because U-Boot loads a
fresh DT from boot media. Add a Kconfig symbol
(CONFIG_RISCV_AIA_FDT_FIXUP, disabled by default), that CPUs with AIA
can enable to run an fdt fixup to mark these nodes as reserved. This
gets rid of prints like this during linux boots.

[    0.000000] riscv-imsic: interrupt-controller@a0000000: no parent irqs available
[    0.000000] riscv-imsic: interrupt-controller@a0000000: failed to setup state (error -22)
[    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@a0000000 ((____ptrval____)), parent (____ptrval____)

[   10.727605] platform cc000000.interrupt-controller: deferred probe pending: platform: supplier a0000000.interrupt-controller not ready

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 arch/riscv/Kconfig         |  9 +++++
 arch/riscv/lib/fdt_fixup.c | 95 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 104 insertions(+)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 386241efd4a..bca3dc25592 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -542,6 +542,15 @@ config STACK_SIZE_SHIFT
 config OF_BOARD_FIXUP
 	default y if OF_SEPARATE && RISCV_SMODE
 
+config RISCV_AIA_FDT_FIXUP
+	bool "Mark M-IMSIC and M-APLIC nodes as reserved in the DT"
+	help
+	  Fixup the DT that S-mode U-boot passes to the next stage
+	  to mark the M-IMSIC and M-APLIC nodes on an AIA system
+	  as reserved. These nodes are managed by M-Mode software
+	  and S-Mode software shouldn't accidentally try to probe
+	  them.
+
 menu "Use assembly optimized implementation of memory routines"
 
 config USE_ARCH_MEMCPY
diff --git a/arch/riscv/lib/fdt_fixup.c b/arch/riscv/lib/fdt_fixup.c
index 6dfd1a2d5b8..7ebdcf042c1 100644
--- a/arch/riscv/lib/fdt_fixup.c
+++ b/arch/riscv/lib/fdt_fixup.c
@@ -117,6 +117,93 @@ int riscv_board_reserved_mem_fixup(void *fdt)
 	return 0;
 }
 
+/**
+ * riscv_node_handles_mmode_external_interrupts() - Check if interrupt controller handles M-mode
+ * external interrupts
+ * @fdt: Pointer to the device tree
+ * @offset: Offset of node in DT to check
+ *
+ * Return: true if controller handles M-mode external interrupts IRQ_M_EXT (11), else false
+ */
+static bool riscv_node_handles_mmode_external_interrupts(void *fdt, int offset)
+{
+	int i, len;
+	const fdt32_t *interrupts_extended = fdt_getprop(fdt, offset, "interrupts-extended", &len);
+
+	/*
+	 * Each entry is <phandle irq>. The phandle points to a riscv,cpu-intc
+	 * node, whose DT binding sets #interrupt-cells = <1>, so each entry is
+	 * 2 cells.
+	 */
+	if (!interrupts_extended || !len || len % (2 * sizeof(u32)))
+		return false;
+
+	for (i = 1; i < len / sizeof(u32); i += 2) {
+		if (fdt32_to_cpu(interrupts_extended[i]) == IRQ_M_EXT)
+			return true;
+	}
+
+	return false;
+}
+
+/**
+ * riscv_aia_mimsic_maplic_fixup() - Mark M-APLIC and M-IMSIC nodes in DT as reserved
+ * @fdt: Pointer to the device tree in which nodes are to be fixed up
+ *
+ * On RISC-V AIA systems, M-mode software manages the M-APLIC and M-IMSIC.
+ * If S-mode U-Boot loads a device tree from boot media, the DT nodes for these
+ * could still be enabled, so fixup the DT to mark these nodes as reserved before passing
+ * it to the next S-mode stage.
+ *
+ * Return: 0 on success or error otherwise.
+ */
+static int riscv_aia_mimsic_maplic_fixup(void *fdt)
+{
+	int offset, err;
+
+	/* Mark M-IMSIC in APLIC-IMSIC configuration as reserved */
+	fdt_for_each_node_by_compatible(offset, fdt, -1, "riscv,imsics") {
+		if (riscv_node_handles_mmode_external_interrupts(fdt, offset)) {
+			if (fdtdec_get_is_enabled(fdt, offset)) {
+				err = fdt_setprop_string(fdt, offset, "status", "reserved");
+				if (err < 0)
+					return err;
+			}
+		}
+	}
+
+	/* Mark M-APLIC in APLIC-IMSIC configuration as reserved */
+	fdt_for_each_node_by_compatible(offset, fdt, -1, "riscv,aplic") {
+		int len, imsic_offset;
+		const fdt32_t *msi_parent = fdt_getprop(fdt, offset, "msi-parent", &len);
+
+		if (msi_parent && len >= sizeof(fdt32_t)) {
+			imsic_offset = fdt_node_offset_by_phandle(fdt, fdt32_to_cpu(*msi_parent));
+			if (imsic_offset >= 0 &&
+			    riscv_node_handles_mmode_external_interrupts(fdt, imsic_offset)) {
+				if (fdtdec_get_is_enabled(fdt, offset)) {
+					err = fdt_setprop_string(fdt, offset, "status", "reserved");
+					if (err < 0)
+						return err;
+				}
+			}
+		}
+	}
+
+	/* Mark M-APLIC in APLIC only configuration as reserved */
+	fdt_for_each_node_by_compatible(offset, fdt, -1, "riscv,aplic") {
+		if (riscv_node_handles_mmode_external_interrupts(fdt, offset)) {
+			if (fdtdec_get_is_enabled(fdt, offset)) {
+				err = fdt_setprop_string(fdt, offset, "status", "reserved");
+				if (err < 0)
+					return err;
+			}
+		}
+	}
+
+	return 0;
+}
+
 #ifdef CONFIG_OF_BOARD_FIXUP
 int board_fix_fdt(void *fdt)
 {
@@ -165,5 +252,13 @@ int arch_fixup_fdt(void *blob)
 	if (err < 0)
 		return err;
 
+	/* Mark M-IMSIC and M-APLIC nodes as reserved when we're not in M-mode */
+	if (CONFIG_IS_ENABLED(RISCV_AIA_FDT_FIXUP) &&
+	    !CONFIG_IS_ENABLED(RISCV_MMODE)) {
+		err = riscv_aia_mimsic_maplic_fixup(blob);
+		if (err < 0)
+			return err;
+	}
+
 	return 0;
 }

-- 
2.43.0

