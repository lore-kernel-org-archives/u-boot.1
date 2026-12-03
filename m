Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51552606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 16:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lbQXNpsM;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hNX3+6lN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 25C55865A6;
	Thu,  3 Dec 2026 16:57:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6aAmSD0hCo0U; Thu,  3 Dec 2026 16:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0A46B86597
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796317037;
	b=p7TEQfoXjMj/S95WoPuvo4V4b153TOaTk3vxPgcC/7KlDp6BE8fecdtjQiqj0BMoPM3W
	 oCKMvlPtbGrgUkNdSiI8Sp8oFeXgy8rtTke6TgEdoPyCGoP0ZQBv6AzXzoHRdDe77Q024
	 IPVeT/gUI8IFPwfBimUeBbo1dBdQ85w8b9yPMiVZrM11awCeR0Ricfu1CAVDKXk5qWj62
	 dVlHXHMW9t/rPGhOqqM44MttQSi6PbE/3XJAP/uncsGQCBm0LVTcDDbLK1L3lAKNx/mXO
	 kZllvYzK6w8bynYPU3HfVBkGdXXpHAAaRoyRLKiolUSXGU9fw56/Ido8TQNOPCY7VjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317037;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Fe3wV6SAjuSciPuOSy5fkzbZ9TNyOCOnSPXmRPTcqUY=;
	b=h/uPUnCXf+tsVhg4lR8OTEusZ+HUKKUrbCDv/JwPDyGlmkeLPe6N9ap4Qs+p1MsZE3ms
	 NdqyPq7hiZEA3YNvVm7OxVoNppZxtjv3CGia6kqpNR9YdnzZyD9kBrj7zGehPsnDk3KMl
	 fG2ILI7b+Dx4Tn54D1j2/O42k7dDwJ3LfzixTqBHY2QSGkWRh1SkRM49YorFCFh3lYAa1
	 6CGJYtwGajNO8Fv9s6x9AYlBKgq+WTNvTUt7seurBl7oYiqRqhe9kAR2CAVqfGDMj86xt
	 KvwFlDpAZIjVYHVP2XdMUekNtq6q+dFePdQMQ643a6fTVFKqgEy5wgQfeEEFXbB5niA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796317037;
	bh=Fe3wV6SAjuSciPuOSy5fkzbZ9TNyOCOnSPXmRPTcqUY=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lbQXNpsMuOltUw94lBlGH/XlOXcdzphbPXkEHMqhtxsrIiU/SdBva4gHkrgZPzWiY
	 x09qdeBUfwqO0dfOSLj7LvLwvafS6Mb+1rERBzs4dUeMrmhzs1z6igPTMQwnqJJ5KF
	 40YDP/8l38WeXD53x/8qwTquMkSMDK/XnF+jdsqBp6N5/UY+BeWr+4EpmYDGJkuYg0
	 fxdygoUGcVOk9bBJNHWAJ1X83vhjonBWLvNo0HnBzPQbFixUNfyNJt+xlH4wBWtrRt
	 lzNL8WKNqW9DC1hToUzq+YFM2v2GoaW9DzdP6BwADgou8nFgnamJX5zUWJGgEC01SP
	 mcaPoCbr/T80w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A46B86597;
	Thu,  3 Dec 2026 16:57:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CE4922FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 16:57:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BFB74612B3
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 16:57:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zObnj4wxt__7 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 16:57:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2348D60697
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1134; helo=mail-yw1-x1134.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=hNX3+6lN
Received: from mail-yw1-x1134.google.com (mail-yw1-x1134.google.com
 [IPv6:2607:f8b0:4864:20::1134])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2348D60697
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 16:57:12 +0000 (UTC)
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b4d86f5328so99828347b3.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 08:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796317032; x=1796921832;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Fe3wV6SAjuSciPuOSy5fkzbZ9TNyOCOnSPXmRPTcqUY=;
 b=hNX3+6lNbrqBLleKzk1aetBrgLeudIR7Jf9WIL0Zdk6o4oKdVGh4SBqyw1Udvw/Jry
 3BJNcSgM2yETaZXNBJdAqwwZ8Rb8U4ofMxSA9gfwBjhiUNpnDIjyqEZOjXUSC5n4InH/
 Z5O+6UAg9k3pqDbPrH2XZ41BF5DBPMDqSSYpZE6VqDLSsyupBC6PWVUCWd3jAJm7KpZ2
 Rha2+LbEyI69emIaBb4NU49l/Y2sAHje67ma1nGX0sBc0v00Tgeok9TzC43ytEBSS6OI
 eb60KFKDXoMFKXrkUvqJ5OMeTmy6W1NT1zIvfuMMEHxptkCo0VMuSEBcGbHog+v9G3Wh
 siAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796317032; x=1796921832;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Fe3wV6SAjuSciPuOSy5fkzbZ9TNyOCOnSPXmRPTcqUY=;
 b=rDyizAHcgPJfzYiOsq78gx0emHAJhaFsA0Y8CV6GXEuMnFMnD1yWbW+QlXm7sbmNqr
 CoIcxhLouUcFPm+8oadbegpRfw0XticVy41mjftmTleFCjcOFmAK9QYqZaE6PnakPsbE
 FtTgXTgT1BuiyJ6D/3nbfNhVOOrNxOWEJ6O5p+yIDq+DM9TOqUJMzondQKEh5SD/li95
 iFSiB8dkICOndUyI7bhLHBWPccOacDH87H4pCb9tSbukCc4i92vA7p+snSHPS7EzSFwG
 jex7IfMIxHgnqyx2uos4VI2hJczwSMX2hRBuloHrkQruztHcGOJsfGtgANuFXs0jq+/0
 g5jw==
X-Forwarded-Encrypted: i=1;
 AL+hErHJs6NIYP/437s0peS0Uk7YU+xy/eQlf1KuKgjBaJskD/0MiuJWb42hBQeIszGBviZiKisdN4Y=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8tOZG2Cxy+0pc+y3WVRdWDlG0FPQwO4ZR93ntp+3VIjlYA4nna
 A6TyIKotpVqxmD0Y6Jz+U7lOt2bjsaTcMqZIqtpl4ISdY3zqStXBjxdHNpSmDb+waFU=
X-Gm-Gg: AZFdTZeEiMkWWLV2ZvPob3Hyrs7mrobyjcTvVHNWxrp6AoJGsWi+b4TnX/TlxWEGTLM
 UVcC80RI6cKqCRul5O2dGjUwfZ0kLFyCr7wHzPJnt8xyo37rxIj1hM2PJZbwS6x9paRpkhhtdIl
 d718mlNzwqdql3/z1hu40fldKWX+NCc5uf7grFz33ytjFbMh5p3TkfpTY9bkBDhYWMebXa/HbzI
 C34XNvaCrd7qv43OCwq3syXL2uptzIug8tLRi+5VXtXRe4UZB77bqWxunMm0fSMCwRYKnIAn2PZ
 zxoNDTCszaRv5O+R5wo8LNIhfwps2ZAMPpdHIH0apQd7xTaElIcE385TytC5ZnNxNzIdgySDoOJ
 Qcq055y+0uxoxNRsMVTcTTywHYNk8S+GPMoXMdwMmV7HENGCz9eTbhRLAPg7B9KOCqkopuDjhNJ
 jKv1AW/xaLOO1ozU96OhL0/w/KbbRxoSRE1HlCG6179jtR/p1XpHQlIPyAyDfQi9zNoahfS0zET
 vKUkIxE8De7X/Zh50cenZNvcm5s9011fo1mrorP4YHK72mEtjd6eABoTuAagqTnrLbXaoeb1ViB
 H0zeVculiy9ZcMf8S7V1xn3tY0nSMH1t2UjlQQpmplEY94AsmRfzUZI8Aa34zW8XzN8rDsivpqq
 c1RY=
X-Received: by 2002:a05:690c:6d8f:b0:8b5:28c:b96b with SMTP id
 00721157ae682-8b5204ef9c7mr245340427b3.54.1796317031904; 
 Thu, 03 Dec 2026 08:57:11 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b5201bb6c7sm174509997b3.6.2026.12.03.08.57.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 08:57:11 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Thu, 03 Dec 2026 10:56:57 -0600
Subject: [PATCH v4] riscv: Mark M-IMSIC and M-APLIC nodes as reserved in DT
 passed to next stage in S mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com>
X-B4-Tracking: v=1; b=H4sIAFifEWsC/43NTQ7CIBAF4KsY1tIA/QNX3sMYU9qpxQhtoCWap
 ncX6sZFNa4mLzPzvRk5sAocOuxmZMErp3oTQrbfobqrzBWwakJGjLCCUsqxVtqp+qKr4R5Gqx7
 TgElOZZPyhgieo/A5WAiLVT2d39lN8gb1GKl40Sk39va51noa7343eIopzlkDFW9TUZbi2DuXj
 GAiY8GMSd1rFLs8+9TEtsaCBkwAyWRLZVl819I/tDRqhHFgvJUi59vasiwvTtH53m4BAAA=
X-Change-ID: 20261118-mimsic_maplic_fixup-051bd38d0985
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
fresh DT from boot media. Add a fdt fixup to do this, marking these
nodes as reserved. This gets rid of prints like this during linux boots.

[    0.000000] riscv-imsic: interrupt-controller@a0000000: no parent irqs available
[    0.000000] riscv-imsic: interrupt-controller@a0000000: failed to setup state (error -22)
[    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@a0000000 ((____ptrval____)), parent (____ptrval____)

[   10.727605] platform cc000000.interrupt-controller: deferred probe pending: platform: supplier a0000000.interrupt-controller not ready

Reviewed-by: E Shattow <e@freeshell.de>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Changes in v4:
- Mark nodes as reserved instead of disabled
- Added blank lines for readability
- Check if APLIC/IMSIC nodes are enabled before reserving them
- Reorder node disabling blocks so that APLIC-only config is disabled at the end
- Checkpath warning about fdtdec_get_is_enabled() can be ignored as we aren't modifying
the live DT that u-boot is using
- Link to v3: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v3-1-e028e28fb958@oss.tenstorrent.com

Changes in v3:
- Reword commit title to say M-APLIC/M-IMSIC and drop references to M Mode to avoid any confusion
- Link to v2: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v2-1-e29e04bf1b76@oss.tenstorrent.com

Changes in v2:
- Rename riscv_aia_mmode_aplic_imsic_fixup to riscv_aia_mimsic_maplic_fixup
- Drop most references to OpenSBI/Linux in commit message and just use M-mode/s-mode software
- Link to v1: https://patch.msgid.link/20261118-mimsic_maplic_fixup-v1-1-52dea8f39779@oss.tenstorrent.com
---
 arch/riscv/lib/fdt_fixup.c | 94 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)

diff --git a/arch/riscv/lib/fdt_fixup.c b/arch/riscv/lib/fdt_fixup.c
index 6dfd1a2d5b8..09b6e122cb2 100644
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
@@ -165,5 +252,12 @@ int arch_fixup_fdt(void *blob)
 	if (err < 0)
 		return err;
 
+	/* Mark M-IMSIC and M-APLIC nodes as reserved when we're not in M-mode */
+	if (!CONFIG_IS_ENABLED(RISCV_MMODE)) {
+		err = riscv_aia_mimsic_maplic_fixup(blob);
+		if (err < 0)
+			return err;
+	}
+
 	return 0;
 }

---
base-commit: 83b1ec64ede9998566e6a82b22848c20a33f4aff
change-id: 20261118-mimsic_maplic_fixup-051bd38d0985

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

