Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595BC606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 22:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IyRYe7wn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uk3d/vIg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35C40408D4;
	Tue,  1 Dec 2026 22:34:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cv9q_OX6rkzq; Tue,  1 Dec 2026 22:34:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C982408D2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164452;
	b=kHn+hxR2zr5gL9g4yFlrpB95ph5qM+p9PtmxcoklYDwn1K2HuJsYmA3SYjvn7VV4JMCX
	 9vwS2bCrMFPZAVrQ81AJwe11TxyBiUCrwBvfp7qNu8NfOvi4Rr2WmGQoYVEeGD9adXBZ+
	 vu27REb58DINfV+8DlbgqiNGFj+GOJPl+8f5AwinvOu0/gtjmzjT7jvKCO7L7d2JRtZWy
	 T7wX7WXVspoMK/g33nHq/5ymxu5duOVkczWJ8a4hZ2s+3CbJg2egze01Q+194vmgDJgIi
	 V60PHji+BwSxKWWSXe8CuXhOObdILu/hBr5Zr1fk8dmJhFFplCqRTsc5N4quvs8OdMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=aS+zyrW+YMnQdTh++DyLzNHkk1gKLicPf2FNFDqZ528=;
	b=mue5DkNa/o++8Z5il9lGYRkBk7ejao0SrtJqs3u86XZ4Qap055r0K6lOU5ajgUv+7w2V
	 9c5xwl5DYonfOwsmg2L0ALjN3rDaAQm9Yj9JK/nS1ZFPB4PP9k8ex5tvBkZJ+Ge+IeOeC
	 /O3mCu3OG7HfWusvYedVtHG0T7kt1Qfuxg++u1ag6xA5xaBuV1cEmUV/z/FbIJZIkwFQJ
	 UU1VuMMRoOLmWOmGkgMniLPFDYR8Oi3OsahmxsX3snvAAhyrhvJ+MzSbNG2YoxZoUrPFJ
	 f4NTjNhsfj8GsBc08iXL8G2ZKZW8b6stYIwqeohz6QmQH48++bw+4FojMuHM4UzFwJQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796164452;
	bh=aS+zyrW+YMnQdTh++DyLzNHkk1gKLicPf2FNFDqZ528=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IyRYe7wnArI67LcU4ZYdIf6aTVeyHhYfA2C2XqPpGF3tr6YxJUkvLzDMmoOUR11rL
	 SA1ngd3GTmdQk77pBc6HvsSHgZ0upeOWbpHL5dFwXW3IgE5DkzfNasBFy9vb96xVMi
	 A5ikLlh/rxqxueoAnrNlBp7mZpwunKg1cB6WLtW7xsA8Jl4etKx/losuN12X5S9EJe
	 ArgxuZrzpp1ljiNRRAhiT+lekUZe1Fo2OhO+iWy1ezmdXmmEiu2tpuFiPYjwuRiHXI
	 LGJQ4DLbpT1Q8bYwdKXFTAT/nVJrDyfOGF7LFzvwvfNYUlAyBvg2wzk9JbkkqUWWFi
	 nHkJLVNiM22ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C982408D2;
	Tue,  1 Dec 2026 22:34:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27D0B2E4
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 19F2B4008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lW1rSBulLkqu for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 22:34:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 056504018D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12d; helo=mail-lf1-x12d.google.com;
 envelope-from=indrek.kruusa@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uk3d/vIg
Received: from mail-lf1-x12d.google.com (mail-lf1-x12d.google.com
 [IPv6:2a00:1450:4864:20::12d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 056504018D
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:08 +0000 (UTC)
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-5c102ad8420so6584684e87.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 14:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796164447; x=1796769247;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aS+zyrW+YMnQdTh++DyLzNHkk1gKLicPf2FNFDqZ528=;
 b=uk3d/vIggFI5aWbcvdNfsjL74WlkIWLhlx3TdLt9mXiJGX/UrXUyiTCBuGWuXobJTy
 JIRQwV8iBwiAs6sjtcK3ekEzsQzf6OyugP3nd/CUtwaxtKRczS9/CwB7zDBAE5WibyJn
 ATPlqQSpqwt5p1/PZfTxpHL0y2iWZqJrN0ujucUHxTyRv4HiyPWvTRFn2rbpbpQXDGTb
 OXP40i9i3/dAxGafmP8ovKWj5WbUaK+zJVLFdYPzqgZBKyOcAddTMP35TsRPan44gGJj
 +QtqUaHuSCahoOxKq9eE7Zp5aR1QvzlDTtz3+ScIvZtnrS3uDpfA9caADOODBfw9mVBb
 G8IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164447; x=1796769247;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aS+zyrW+YMnQdTh++DyLzNHkk1gKLicPf2FNFDqZ528=;
 b=0RiL5O8Lr+GiNBpChgbelqFxatAnjU3dC/EoQQsXV6kniP/gY5INz6Fk9SPgFNSa+t
 C+FQDXO9+gu0zFvnsSOq9wiS18iOKbDQiAiLeIcPWYua1+lK5cGp2mTGDKac37HsH+ja
 shOM10XHbPJl7tiAc3G+aOlhL/q+epu/XE3OAV2dPh9lgCRwLO6b+evnUkj+hygWZT5x
 uDHUYYG/buwgvR5SvXeOTH7ArB3wKFVJwRJK/F1SVVt4DdTreqPh3Rmf6rCz4Hqbyum7
 6eBJup7/OujLNk33SarlVmdZcAeRWnElGAYJxBt1BHzDMdKws/8RQgAjzDnZlszlbFSX
 rZAA==
X-Forwarded-Encrypted: i=1;
 AL+hErHcpP/s++pHUgP2reZdtRcaG5Xl77uNb1cELbB71p7R57N/sKgtq4rE5BMbdqmd2uoKPNpayKA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+jaF2l5DoukvCbbuLh6lpN6clv2fdPCR42/WENAR6TAYBHTpkh
 ZxFiGmnezpbUicMLP2nrunTFFP6pf3sL4pG05M3vW+wyl8MjkTW2bpJ3
X-Gm-Gg: AZFdTZfictUHU9THd2NH2aP9IfNWyN7tx+5F0Fd7cCbSkFHTlUgQXdKnpT7uH8TT/ad
 0TvuCAJO03mkziRKCrDHRP9V3owuTO1RTkNd6iOZgwMA4jNbifjM2tOibnzHjtsnr2xH3fqwblI
 vepPxh5nnLUU2i25q211vSpt7mxdThTYeSm46/aZnP2sUs5R44ciDOKwqfQBySKf9J9UAjaQgkR
 +ZnGmXMoosbZDOPnHjuw/Z8kBK8+/yV8Z2WGRv49xg5urjBO4QHfa9hiYeonvQ4dlPlSEtPCGeK
 uFq7X196jxjao+abpup67AsUCW+kHQozet6btaHpJ7MrOSoRs/voBueFVhT3HF41LkXpUasPd/C
 O3lAtegrhN1FpKzbk2GJuryC4qbaCFuKHRUd4Zh75P8IarHgateMidYPBguzk8RXxQ/Xc4F4j2r
 YaEeVEk179W2Jv9l7d1HCOFaCf1OForUU8zIoKSTvFTNLBW4N6KuhNIRoLQ5XMej64uUjcRLKuN
 m/QhBoYrPOFAKikqug3j1lJZDPhng/1GJHRB+ffR5y1FDRx8pa24m0DLVyaYIaqRRKBofRoOO8W
 QTsadBqYZzaPKzvNlc+5gJYVXjzn2EuRvG5v8WZ5f0cCMd8U7L34DKBH6WaqZRh3Tm6lpeGr30Z
 MLN5rX/WsmlCN
X-Received: by 2002:a05:6512:3d8b:b0:5c3:35f6:bc44 with SMTP id
 2adb3069b0e04-5c335f6c123mr5899748e87.42.1796164446488; 
 Tue, 01 Dec 2026 14:34:06 -0800 (PST)
Received: from ik5070.localdomain (82-131-69-225.ip.elisa.ee. [82.131.69.225])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c344217ceasm3234563e87.44.2026.12.01.14.34.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:34:05 -0800 (PST)
From: Indrek Kruusa <indrek.kruusa@gmail.com>
To: Tim Ouyang <tim609@andestech.com>,
	Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Han Gao <gaohan@iscas.ac.cn>, Kongyang Liu <seashell11234455@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>,
 Hiago De Franco <hfranco@baylibre.com>, E Shattow <e@freeshell.de>,
 Yixun Lan <dlan@kernel.org>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>,
 Charles Perry <charles.perry@microchip.com>,
 u-boot@lists.u-boot-project.org, Indrek Kruusa <indrek.kruusa@gmail.com>
Subject: [PATCH v2 4/4] riscv: thead: move the cache enable and disable
 operations to common code
Date: Wed,  2 Dec 2026 00:33:45 +0200
Message-ID: <20261201223345.475507-5-indrek.kruusa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201223345.475507-1-indrek.kruusa@gmail.com>
References: <20261201223345.475507-1-indrek.kruusa@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the cache enable, disable and status functions from the
TH1520 port to the common thead_cache.c file.
A new THEAD_CACHE option selects the file.  It is applicable to
T-Head C9xx cores with or without XTheadCMO.  The file is built
only where U-Boot runs in M-mode.

Signed-off-by: Indrek Kruusa <indrek.kruusa@gmail.com>
---
 arch/riscv/Kconfig             |  6 ++++
 arch/riscv/cpu/th1520/Kconfig  |  1 +
 arch/riscv/cpu/th1520/Makefile |  1 -
 arch/riscv/cpu/th1520/cache.c  | 34 ---------------------
 arch/riscv/lib/Makefile        |  1 +
 arch/riscv/lib/thead_cache.c   | 56 ++++++++++++++++++++++++++++++++++
 6 files changed, 64 insertions(+), 35 deletions(-)
 delete mode 100644 arch/riscv/cpu/th1520/cache.c
 create mode 100644 arch/riscv/lib/thead_cache.c

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 11483a4f218..79d23f62cd8 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -104,6 +104,12 @@ config SYS_CACHE_THEAD_CMO_L2
 	  Support for non-standard L2 cache management operations on SoCs
 	  based on T-Head C9xx cores.
 
+config THEAD_CACHE
+	bool
+	help
+	  Support for enabling and disabling the caches of the T-Head C9xx
+	  cores through the machine-mode cache CSRs.
+
 config SPL_SYS_DCACHE_OFF
 	bool "Do not enable dcache in SPL"
 	depends on SPL
diff --git a/arch/riscv/cpu/th1520/Kconfig b/arch/riscv/cpu/th1520/Kconfig
index a330d03a897..698a8686958 100644
--- a/arch/riscv/cpu/th1520/Kconfig
+++ b/arch/riscv/cpu/th1520/Kconfig
@@ -11,6 +11,7 @@ config THEAD_TH1520
 	select BINMAN if SPL
 	select SYS_CACHE_THEAD_CMO
 	select SYS_CACHE_THEAD_CMO_L2
+	select THEAD_CACHE
 	select CLK_THEAD
 	select PINCTRL_TH1520
 	imply CPU
diff --git a/arch/riscv/cpu/th1520/Makefile b/arch/riscv/cpu/th1520/Makefile
index d971ea7390d..2b7253867a4 100644
--- a/arch/riscv/cpu/th1520/Makefile
+++ b/arch/riscv/cpu/th1520/Makefile
@@ -2,7 +2,6 @@
 #
 # Copyright (C) 2025, Yao Zi <ziyao@disroot.org>
 
-obj-y += cache.o
 obj-y += cpu.o
 obj-y += dram.o
 obj-$(CONFIG_SPL_BUILD) += spl.o
diff --git a/arch/riscv/cpu/th1520/cache.c b/arch/riscv/cpu/th1520/cache.c
deleted file mode 100644
index b2fec229363..00000000000
--- a/arch/riscv/cpu/th1520/cache.c
+++ /dev/null
@@ -1,34 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0+
-/*
- * Copyright (c) 2025 Yao Zi <ziyao@disroot.org>
- */
-
-#include <asm/io.h>
-#include <cpu_func.h>
-#include <linux/bitops.h>
-
-#define CSR_MHCR		0x7c1
-#define  CSR_MHCR_IE		BIT(0)
-#define  CSR_MHCR_DE		BIT(1)
-
-#if CONFIG_IS_ENABLED(RISCV_MMODE)
-void icache_enable(void)
-{
-	csr_write(CSR_MHCR, csr_read(CSR_MHCR) | CSR_MHCR_IE);
-}
-
-void dcache_enable(void)
-{
-	csr_write(CSR_MHCR, csr_read(CSR_MHCR) | CSR_MHCR_DE);
-}
-
-int icache_status(void)
-{
-	return (csr_read(CSR_MHCR) & CSR_MHCR_IE) != 0;
-}
-
-int dcache_status(void)
-{
-	return (csr_read(CSR_MHCR) & CSR_MHCR_DE) != 0;
-}
-#endif /* CONFIG_IS_ENABLED(RISCV_MMODE) */
diff --git a/arch/riscv/lib/Makefile b/arch/riscv/lib/Makefile
index a527b3e9ae3..251b7d6165b 100644
--- a/arch/riscv/lib/Makefile
+++ b/arch/riscv/lib/Makefile
@@ -14,6 +14,7 @@ obj-$(CONFIG_CMD_GO) += boot.o
 obj-y	+= cache.o
 obj-$(CONFIG_SIFIVE_CACHE) += sifive_cache.o
 obj-$(CONFIG_SYS_CACHE_THEAD_CMO) += thead_cmo.o
+obj-$(CONFIG_THEAD_CACHE) += thead_cache.o
 ifeq ($(CONFIG_$(PHASE_)RISCV_MMODE),y)
 obj-$(CONFIG_$(PHASE_)RISCV_ACLINT) += aclint_ipi.o
 obj-$(CONFIG_ANDES_PLICSW) += andes_plicsw.o
diff --git a/arch/riscv/lib/thead_cache.c b/arch/riscv/lib/thead_cache.c
new file mode 100644
index 00000000000..a836a031c84
--- /dev/null
+++ b/arch/riscv/lib/thead_cache.c
@@ -0,0 +1,56 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2025, Yao Zi <ziyao@disroot.org>
+ * Copyright (C) 2026, Indrek Kruusa <indrek.kruusa@gmail.com>
+ *
+ * Cache enable, disable and status operations for the T-Head C9xx cores.
+ */
+
+#include <asm/csr.h>
+#include <asm/thead_csr.h>
+#include <cpu_func.h>
+
+/*
+ * MHCR is not accessible from S-mode, so this file is built only where
+ * U-Boot runs in M-mode.
+ */
+#if CONFIG_IS_ENABLED(RISCV_MMODE)
+
+void icache_enable(void)
+{
+	invalidate_icache_all();
+	csr_set(CSR_MHCR, CSR_MHCR_IE);
+}
+
+void icache_disable(void)
+{
+	csr_clear(CSR_MHCR, CSR_MHCR_IE);
+}
+
+int icache_status(void)
+{
+	return csr_read(CSR_MHCR) & CSR_MHCR_IE;
+}
+
+#if !CONFIG_IS_ENABLED(SYS_DCACHE_OFF)
+
+void dcache_enable(void)
+{
+	invalidate_dcache_all();
+	csr_set(CSR_MHCR, CSR_MHCR_DE);
+}
+
+void dcache_disable(void)
+{
+	flush_dcache_all();
+	csr_clear(CSR_MHCR, CSR_MHCR_DE);
+}
+
+int dcache_status(void)
+{
+	return csr_read(CSR_MHCR) & CSR_MHCR_DE;
+}
+
+#endif /* !CONFIG_IS_ENABLED(SYS_DCACHE_OFF) */
+
+#endif /* CONFIG_IS_ENABLED(RISCV_MMODE) */
-- 
2.43.0

