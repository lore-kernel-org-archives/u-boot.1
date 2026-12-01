Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E6A606A323
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 22:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NziSLEtd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPCi9sAa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4878140654;
	Tue,  1 Dec 2026 22:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8vkc76gDMbbI; Tue,  1 Dec 2026 22:34:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6E012406BB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164444;
	b=pNjbLUEZs5WIyQh4KRNlk3CmBnyGnyMhyF77tSA3HB7UambOd9O1YcORal6OhL/PgRh7
	 JoxpCyZ0OQVNxfuRnLGiyfrTpTVQjoPV2BTjHA9HUHcxxDruhOFtbtaZwQFfE58+aECQW
	 i47bx5QLy5Js5E1rZakOGxzpgdgwphbxlRLGzOnMHctEASTh9RFYgWPt7S8pyImIR/C/k
	 gJ7yIxwnYv+19KLrsEYnChtR9gjeRdH3xqbhMnHGNjjI/VNBHqeNwMmYJ6Na4Zke1j84+
	 GqebTXPY9d2eMPrqaUuMtsOqllTzbfYE53875VVnk12bWjeYnQgBrDOUrNKiiLUJjmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=c8ntX9YPPk4061zD5AykIvJdg/O+AoqRBjR8uPCF1pE=;
	b=cQkp6HsbA//xVJ41LeIKMeM9H5X4zZYayJa7t2hrInDhnnA2kzoMNMVsvVIXpPjmdJH4
	 p/04+BwD4Albzyuebq0/HbyXDlBbUlgqjCBeIQefzjmvqnHn48RA+rpqbcpkCZZnFrqpV
	 xk6n6zaHsX8HxI5IFQDcWMbIuoWAfqO8/EPXGPJRt/zjr4nwCLZ/XTRN8y+dMa6vWCM+5
	 jEUgOwWjJ67jDSX9TN3bH2mZDXXN6MJATl6tYYNfhjm8B/cBugG/tuMC7/2D6IJ0W1EbU
	 SmZFzvVOzv1vJy4FL8d3TMDmHqIz+ohMYx8nY9NjMlqlg/DVPsDdWjPhmnM6zkHIUhA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796164444;
	bh=c8ntX9YPPk4061zD5AykIvJdg/O+AoqRBjR8uPCF1pE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NziSLEtdqgYjsaWR2YfhztHWUXUMzel0biZKWBbIiiZemTd1KnoWWdSOskZSJj1dx
	 g4bIrFbdkJKSHeSEI6vQZFNtgefVgHOTATrTph4zy0ChrD9kD27ubgyH5p4edl/sOh
	 gJRy6ilChC0HIhWcRwH+48FOf/FUvOTQaZ7TEKfyKavUKb/YrlvxLeE/HuW60wE/Nn
	 SpLztlxhQUf8nwhBLElO7FL9q3UX9XPBER9JNdXZusoYK82ryN2jZavjHlgW4TQbyc
	 5cgoc0OrM4zyeE5mL0AXxZV/pe0zNmecvr9c3pHQaukuioFZB58PrU2XlMc/OKAteg
	 XGzwbAlPkr57w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E012406BB;
	Tue,  1 Dec 2026 22:34:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 975374C2
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7D0EC4018D
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FQpiPjeXWJRh for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 22:34:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D38124008A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22d; helo=mail-lj1-x22d.google.com;
 envelope-from=indrek.kruusa@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=kPCi9sAa
Received: from mail-lj1-x22d.google.com (mail-lj1-x22d.google.com
 [IPv6:2a00:1450:4864:20::22d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D38124008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:01 +0000 (UTC)
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-3afdac6a41eso12680491fa.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 14:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796164439; x=1796769239;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c8ntX9YPPk4061zD5AykIvJdg/O+AoqRBjR8uPCF1pE=;
 b=kPCi9sAaPJO5DEhgScX08bWEO2/uEkaZ2RV4VT5W0QGLbkGMlUnFQZ+LCoXme6H0yY
 EFkA9vHWh1qukyQZQo9ad39dKgWQNK7gsejv7BPeeVL23+hH0v9AwKS1TDqPhBHoXTFX
 TJJr3KEj3dBTBqj6JuZbas04ynyDVvVhXK66DRgap8X17oJig4VAV83j46CApyXV+PhF
 t2+shtUjrFTxWdwzXPaYFVOoydb6M/r3gOgqAMNtE9jT+38zumrDL3nrDsisoknRH8vt
 8kA0xjQ3KzX626PJFn8e+ntorF/2TJ69OKjga/UTEAfgE5N+Mkcu03QSHiFJTW7cnVl3
 fn5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164439; x=1796769239;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c8ntX9YPPk4061zD5AykIvJdg/O+AoqRBjR8uPCF1pE=;
 b=L0JmRWJGGjCN6EBi0Hj4Fl/l/hGs1h6uJgc/CLCDQJSG8qZNjD5SP4AF60t+3WRnUn
 ZRy9rEJ6vzoZFQ1cL8rrAxMKpRVrYQ/NcMDqjOYolhODOTJHnbPG9d24nj8NXBq35rMm
 gapTKPLTrQfcU8h8be3EC+rfFN8+oukym6DcNBitmshCKc/zQJ7BfRVy2VvHXIvUK+vu
 9ZtrWL3s3unMJVzA5cbGtdoEJ4/rVGT0oRkqk6/9TBccL6AGiqlLty+pVZdAukhCJVR1
 bR2I8s6tq0AxuQN+796tXw9CbwpHSBYTWdTHRbZkwH+wkpLm3+ak8ywwuS7pz7G/mUhO
 UzIA==
X-Forwarded-Encrypted: i=1;
 AL+hErFr6U3d9TInC1JB3lImaE7ExjgpjYhdUao2wxzKLBWlonoUtVFcHpqBRdmz/s0IjvEGLtJwYes=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8ZL+v5fnsLc7KVMZZD8HD3qY9mItBxmQ8vExnyzUDS82viRJmu
 HIfA65N/9/jwGXXH0NDDYHZVxNibDWWIYHzMH8ucS2U7nY0RGm82hmdN
X-Gm-Gg: AZFdTZc2+Mrwh3pIquup5UCFnPGpHR4P/2t+VxeHZJdjUqVXMQBLxxYacDTPL0RnnJG
 WSGZJ2kU+IhfB4YMNkgOtCbNlK/P7t6PJioNZstdYmAkQzVLkZ7oqqGXO95ZE0YLOkh0r00zynY
 HI7aSa6WbSCQIg+CSaZR1M01vPSfjm3hqdFovrbfKuHPyatooZd3kfPMoBLf70f27HFgbiRr8dS
 PDubqP4tfIpNxWz496+q4odBnYFKWFKX9jkpXK3PySgmgjT9wRpc5PwBBMo60DVYdEbMBOSlGvl
 eGC7UX/cNoMOsyi1WilbaV0/vFpIE57O+Qbplnh4dTotnDtrlSpy04zUU5uoaVAwO9S+KOy/gmu
 pliUwne5XVBSXxgG/MAZf+6wVuMkivssm3aPCGTTYGYwWANN9J1rudrebzrwf87d6/11935CV7d
 rxlidicCS3JCVpuThHT4JYJqRztjbYcBluBcWVHcj3vCa9Mwr8pTvW7qL+HtyhO2icD8VOX6HlK
 VOwBwfYMwb7dtN3lBqq81zxoyM0m+49GtyEtgZe0HIl2qj6P/q9+GXyEVSUKuewrXWtJ9eIku+P
 54bpOGajMVziPEtUQHT16F3w6Y0maZKg/56q6CUFm1xCbRenW3XBwEd8xbrQqLaHN1c=
X-Received: by 2002:a05:6512:110c:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c3411b5baamr4757087e87.42.1796164439070; 
 Tue, 01 Dec 2026 14:33:59 -0800 (PST)
Received: from ik5070.localdomain (82-131-69-225.ip.elisa.ee. [82.131.69.225])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c344217ceasm3234563e87.44.2026.12.01.14.33.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:33:58 -0800 (PST)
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
Subject: [PATCH v2 1/4] riscv: thead: move the C9xx CSR definitions to a
 common header
Date: Wed,  2 Dec 2026 00:33:42 +0200
Message-ID: <20261201223345.475507-2-indrek.kruusa@gmail.com>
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

Move CSR numbers and bitfields from the TH1520 SPL file to the
common thead_csr.h header so that other C9xx ports can share them.
The header is in asm/ so that both SPL and U-Boot proper can include
it. M-mode only.
The `CSR_MHINT_TLB_BRAOD_DIS` spelling is fixed on the way, in both
its definition and its usage.

Signed-off-by: Indrek Kruusa <indrek.kruusa@gmail.com>
---
 arch/riscv/cpu/th1520/spl.c        | 49 +----------------------
 arch/riscv/include/asm/thead_csr.h | 64 ++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+), 47 deletions(-)
 create mode 100644 arch/riscv/include/asm/thead_csr.h

diff --git a/arch/riscv/cpu/th1520/spl.c b/arch/riscv/cpu/th1520/spl.c
index ceb934021d9..dee8fc6c874 100644
--- a/arch/riscv/cpu/th1520/spl.c
+++ b/arch/riscv/cpu/th1520/spl.c
@@ -4,6 +4,7 @@
  */
 #include <asm/arch/iopmp.h>
 #include <asm/io.h>
+#include <asm/thead_csr.h>
 #include <cpu_func.h>
 #include <dm.h>
 #include <linux/sizes.h>
@@ -20,52 +21,6 @@
 #define  TH1520_SUBSYS_RST_VI_N		BIT(1)
 #define  TH1520_SUBSYS_RST_DSP_N	BIT(0)
 
-#define CSR_MXSTATUS			0x7c0
-#define  CSR_MXSTATUS_THEADISAEE	BIT(22)
-#define  CSR_MXSTATUS_MAEE		BIT(21)
-#define  CSR_MXSTATUS_CLINTEE		BIT(17)
-#define  CSR_MXSTATUS_UCME		BIT(16)
-#define  CSR_MXSTATUS_MM		BIT(15)
-#define CSR_MHCR			0x7c1
-#define  CSR_MHCR_WBR			BIT(8)
-#define  CSR_MHCR_BTB			BIT(6)
-#define  CSR_MHCR_BPE			BIT(5)
-#define  CSR_MHCR_RS			BIT(4)
-#define  CSR_MHCR_WB			BIT(3)
-#define  CSR_MHCR_WA			BIT(2)
-#define  CSR_MHCR_DE			BIT(1)
-#define  CSR_MHCR_IE			BIT(0)
-#define CSR_MCOR			0x7c2
-#define  CSR_MCOR_IBP_INV		BIT(18)
-#define  CSR_MCOR_BTB_INV		BIT(17)
-#define  CSR_MCOR_BHT_INV		BIT(16)
-#define  CSR_MCOR_CACHE_INV		BIT(4)
-#define CSR_MCCR2			0x7c3
-#define  CSR_MCCR2_TPRF			BIT(31)
-#define  CSR_MCCR2_IPRF(n)		((n) << 29)
-#define  CSR_MCCR2_TSETUP		BIT(25)
-#define  CSR_MCCR2_TLNTCY(n)		((n) << 22)
-#define  CSR_MCCR2_DSETUP		BIT(19)
-#define  CSR_MCCR2_DLNTCY(n)		((n) << 16)
-#define  CSR_MCCR2_L2EN			BIT(3)
-#define  CSR_MCCR2_RFE			BIT(0)
-#define CSR_MHINT			0x7c5
-#define  CSR_MHINT_FENCERW_BROAD_DIS	BIT(22)
-#define  CSR_MHINT_TLB_BRAOD_DIS	BIT(21)
-#define  CSR_MHINT_NSFE			BIT(18)
-#define  CSR_MHINT_L2_PREF_DIST(n)	((n) << 16)
-#define  CSR_MHINT_L2PLD		BIT(15)
-#define  CSR_MHINT_DCACHE_PREF_DIST(n)	((n) << 13)
-#define  CSR_MHINT_LPE			BIT(9)
-#define  CSR_MHINT_ICACHE_PREF		BIT(8)
-#define  CSR_MHINT_AMR			BIT(3)
-#define  CSR_MHINT_DCACHE_PREF		BIT(2)
-#define CSR_MHINT2			0x7cc
-#define  CSR_MHINT2_LOCAL_ICG_EN(n)	BIT((n) + 14)
-#define CSR_MHINT4			0x7ce
-#define CSR_MSMPR			0x7f3
-#define  CSR_MSMPR_SMPEN		BIT(0)
-
 int spl_dram_init(void)
 {
 	int ret;
@@ -143,7 +98,7 @@ void harts_early_init(void)
 				CSR_MXSTATUS_CLINTEE    | CSR_MXSTATUS_UCME |
 				CSR_MXSTATUS_MM);
 	csr_write(CSR_MHINT, CSR_MHINT_FENCERW_BROAD_DIS	|
-			     CSR_MHINT_TLB_BRAOD_DIS		|
+				     CSR_MHINT_TLB_BROAD_DIS		|
 			     CSR_MHINT_NSFE			|
 			     CSR_MHINT_L2_PREF_DIST(2)		|
 			     CSR_MHINT_L2PLD			|
diff --git a/arch/riscv/include/asm/thead_csr.h b/arch/riscv/include/asm/thead_csr.h
new file mode 100644
index 00000000000..e401773258e
--- /dev/null
+++ b/arch/riscv/include/asm/thead_csr.h
@@ -0,0 +1,64 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2025 Yao Zi <ziyao@disroot.org>
+ * Copyright (C) 2026, Indrek Kruusa <indrek.kruusa@gmail.com>
+ *
+ * T-Head C9xx machine-mode control registers.
+ */
+
+#ifndef _ASM_RISCV_THEAD_CSR_H
+#define _ASM_RISCV_THEAD_CSR_H
+
+#include <linux/bitops.h>
+
+#define CSR_MXSTATUS                    0x7c0
+#define  CSR_MXSTATUS_THEADISAEE        BIT(22)
+#define  CSR_MXSTATUS_MAEE              BIT(21)
+#define  CSR_MXSTATUS_CLINTEE           BIT(17)
+#define  CSR_MXSTATUS_UCME              BIT(16)
+#define  CSR_MXSTATUS_MM                BIT(15)
+#define CSR_MHCR                        0x7c1
+#define  CSR_MHCR_WBR                   BIT(8)
+#define  CSR_MHCR_BTB                   BIT(6)
+#define  CSR_MHCR_BPE                   BIT(5)
+#define  CSR_MHCR_RS                    BIT(4)
+#define  CSR_MHCR_WB                    BIT(3)
+#define  CSR_MHCR_WA                    BIT(2)
+#define  CSR_MHCR_DE                    BIT(1)
+#define  CSR_MHCR_IE                    BIT(0)
+/*
+ * The MCOR encoding differs between cores; this is the layout the C910
+ * decodes.
+ */
+#define CSR_MCOR                        0x7c2
+#define  CSR_MCOR_IBP_INV               BIT(18)
+#define  CSR_MCOR_BTB_INV               BIT(17)
+#define  CSR_MCOR_BHT_INV               BIT(16)
+#define  CSR_MCOR_CACHE_INV             BIT(4)
+#define CSR_MCCR2                       0x7c3
+#define  CSR_MCCR2_TPRF                 BIT(31)
+#define  CSR_MCCR2_IPRF(n)              ((n) << 29)
+#define  CSR_MCCR2_TSETUP               BIT(25)
+#define  CSR_MCCR2_TLNTCY(n)            ((n) << 22)
+#define  CSR_MCCR2_DSETUP               BIT(19)
+#define  CSR_MCCR2_DLNTCY(n)            ((n) << 16)
+#define  CSR_MCCR2_L2EN                 BIT(3)
+#define  CSR_MCCR2_RFE                  BIT(0)
+#define CSR_MHINT                       0x7c5
+#define  CSR_MHINT_FENCERW_BROAD_DIS    BIT(22)
+#define  CSR_MHINT_TLB_BROAD_DIS        BIT(21)
+#define  CSR_MHINT_NSFE                 BIT(18)
+#define  CSR_MHINT_L2_PREF_DIST(n)      ((n) << 16)
+#define  CSR_MHINT_L2PLD                BIT(15)
+#define  CSR_MHINT_DCACHE_PREF_DIST(n)  ((n) << 13)
+#define  CSR_MHINT_LPE                  BIT(9)
+#define  CSR_MHINT_ICACHE_PREF          BIT(8)
+#define  CSR_MHINT_AMR                  BIT(3)
+#define  CSR_MHINT_DCACHE_PREF          BIT(2)
+#define CSR_MHINT2                      0x7cc
+#define  CSR_MHINT2_LOCAL_ICG_EN(n)     BIT((n) + 14)
+#define CSR_MHINT4                      0x7ce
+#define CSR_MSMPR                       0x7f3
+#define  CSR_MSMPR_SMPEN                BIT(0)
+
+#endif /* _ASM_RISCV_THEAD_CSR_H */
-- 
2.43.0

