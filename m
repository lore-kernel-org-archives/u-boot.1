Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8612C606A335
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iur7YaDQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=RADVmtQO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E7BA405ED;
	Mon,  7 Dec 2026 19:05:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aVHHIeX_hT0F; Mon,  7 Dec 2026 19:05:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 632C7405CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796670339;
	b=Iu7bWkHb3Qta//k3Z2581kwH921HMgAoLgwWlv/dI2kbsbrDY1zxa28M6qJYUKSM8Smx
	 IfkH+x0ifhEbImTqysmMhxV7mEN8iuk8vqwsrTaG+ihstpQh5rHFBRt34fd7qlhk+/RO7
	 GwXOVEzkQvIKx/iPybASm5XXcDlN7HRpH3/097mghtXNsMWuKARCuHLB966t/NlUWjzki
	 H6brheuza4IsdaJyNnAHA1Q0iA4azedFuYToUMGQbLqNn6CzsV46d4VuRFnzxuC5Fjk8C
	 kB7JaJ1txci8rfNm9TOlzyC1tXHzDtyW16nOs5ptLzgOCMXE9nJSchVNSAT0riRHc4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796670339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RWmnJLomT31tE3u6mMU0gwxwyF4uofiwsoz1io3K+Yo=;
	b=r7OIUURGv265lJ+Pa9/fjuucDFpwtniJpIEy4Y5kak4fbi8LaUt/4n/nOn5ZJxI4IKSU
	 pm2Zr+87y2aABlfaS8DV1vGF3ugUWG9XE0l+S95yDWv4cp+wCIIAqrt3blVtxbd6XJSui
	 fWds5TZn2347pbtbPZDrHhKtzEg8SLWxd+cPfG78zVb66xwOP4d6sH+v3IJjKZnisPDrT
	 UvxKETpBoz91Ty7Nw11Z7XUOdUwvLqHICkufeOI1QgwdIxQahFhXuneeg6tZ2436W6MkM
	 blPLIye4YjCn1U96kfjWfPsKmKXMS6if62k1SmcNyCGAkkI8DQclD1LBFWNv5ex2pCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796670339;
	bh=RWmnJLomT31tE3u6mMU0gwxwyF4uofiwsoz1io3K+Yo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iur7YaDQOsHgJ45f7ZcMEiqTELE0t7D4GT2s0awSYqpRavHTodA4UeWEoiLLQtPC3
	 diFQZ8MPFl5HInyxhYRnrpIo1k7x4Q7YEk0eRSJtgwAeoG4ndFnNRreXSpBGaLv9KM
	 UywquPhLXEv9jgTk/Txf66OrWEpNrw6lmm4tb4Kfip6xyuXC/GdaLD/RWu+lOnUHBe
	 7G6jkQHatyJYAq2ckJ36pWX/p6Hu3LlXsJMR3NDEg8ZUXI390Ulrkv68wxzV2VCS40
	 j8AvzSnOdrpLXbX+zxw2wiiRk3xI//xKqKwGvJS6swKmTetkd5KFBp9h86f+Ui6boc
	 /l1x0NATy/KWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 632C7405CE;
	Mon,  7 Dec 2026 19:05:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3220332A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2388A40082
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Iw0vI87yO0U for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 19:05:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3A55740049
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=RADVmtQO
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3A55740049
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:36 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=RADVmtQOzDiZ91eZW18VxCYjK0f6T7M1xTA1fvTB87T1bf7rjpwHuknzAgHgFEJ6op82POpPDw5KNUHT8iwxw7WG6+fNagCriK82+EGOpepNylLRrBJaWaXZ8pFIZEaz0dJOz8ShbxvJLTBq49S8ALm5WRnUcHfQ9ziNvwXFO1Q=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=RWmnJLomT31tE3u6mMU0gwxwyF4uofiwsoz1io3K+Yo=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796670328648396.47460667498115; 
 Mon, 7 Dec 2026 11:05:28 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Jiaxun Yang <jiaxun.yang@flygoat.com>, Yao Zi <me@ziyao.cc>,
 Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
Subject: [PATCH 1/3] LoongArch: cache: Support enabling D-cache
Date: Mon,  7 Dec 2026 19:04:08 +0000
Message-ID: <20261207190410.861346-2-me@ziyao.cc>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207190410.861346-1-me@ziyao.cc>
References: <20261207190410.861346-1-me@ziyao.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Like ARM's case, the cachability of memory operations on LoongArch are
determined by page attributes. The difference is that TLB on LoongArch
could be managed by software.

This patch enables paging when enabling D-cache, and introduces a TLB
refill exception handler, creating 1:1 mappings with cachability
determined by whether the address is part of the main memory.

Signed-off-by: Yao Zi <me@ziyao.cc>
---
 arch/loongarch/cpu/Makefile            |  2 +-
 arch/loongarch/cpu/generic/cpu.c       |  3 +-
 arch/loongarch/cpu/tlbex.S             | 26 +++++++++
 arch/loongarch/include/asm/loongarch.h |  6 ++
 arch/loongarch/include/asm/tlb.h       | 25 +++++++++
 arch/loongarch/lib/cache.c             | 78 +++++++++++++++++++++-----
 6 files changed, 125 insertions(+), 15 deletions(-)
 create mode 100644 arch/loongarch/cpu/tlbex.S

diff --git a/arch/loongarch/cpu/Makefile b/arch/loongarch/cpu/Makefile
index 6b3dd7ad7d69..72c7bf0b9c4b 100644
--- a/arch/loongarch/cpu/Makefile
+++ b/arch/loongarch/cpu/Makefile
@@ -6,4 +6,4 @@
 extra-y = start.o
 
 obj-y += cpu.o
-obj-y += smp_secondary.o genex.o
+obj-y += smp_secondary.o genex.o tlbex.o
diff --git a/arch/loongarch/cpu/generic/cpu.c b/arch/loongarch/cpu/generic/cpu.c
index eb11f1349856..741e227501d0 100644
--- a/arch/loongarch/cpu/generic/cpu.c
+++ b/arch/loongarch/cpu/generic/cpu.c
@@ -10,11 +10,12 @@
  * cleanup_before_linux() is called just before we call Linux, it prepares the
  * processor for linux
  *
- * We disable interrupts and flush caches.
+ * We disable interrupts and caches.
  */
 int cleanup_before_linux(void)
 {
 	disable_interrupts();
+	dcache_disable();
 
 	flush_dcache_all();
 	invalidate_icache_all();
diff --git a/arch/loongarch/cpu/tlbex.S b/arch/loongarch/cpu/tlbex.S
new file mode 100644
index 000000000000..8213220b824f
--- /dev/null
+++ b/arch/loongarch/cpu/tlbex.S
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * TLB Refill Exception entry for LoongArch CPU
+ *
+ * Copyright (C) 2026 Jiaxun Yang <jiaxun.yang@flygoat.com>
+ */
+
+#include <linux/linkage.h>
+#include <asm/asm.h>
+#include <asm/loongarch.h>
+#include <asm/stackframe.h>
+
+.align 12
+ENTRY(tlb_refill_entry)
+	csrwr		t0, LOONGARCH_CSR_TLBRSAVE
+	SAVE_SOME
+	csrrd		t0, LOONGARCH_CSR_TLBRSAVE
+	SAVE_TEMP
+	SAVE_STATIC
+
+	move		a0, sp
+	la.pcrel	t0, do_tlb_refill
+	jirl		ra, t0, 0
+
+	RESTORE_ALL_AND_RET
+ENDPROC(tlb_refill_entry)
diff --git a/arch/loongarch/include/asm/loongarch.h b/arch/loongarch/include/asm/loongarch.h
index 72625b38c9a7..b33b64a83e78 100644
--- a/arch/loongarch/include/asm/loongarch.h
+++ b/arch/loongarch/include/asm/loongarch.h
@@ -1233,6 +1233,12 @@ static inline void write_csr_tlbrefill_pagesize(unsigned int size)
 #define read_csr_impctl1()		csr_read64(LOONGARCH_CSR_IMPCTL1)
 #define write_csr_impctl1(val)		csr_write64(val, LOONGARCH_CSR_IMPCTL1)
 #define write_csr_impctl2(val)		csr_write64(val, LOONGARCH_CSR_IMPCTL2)
+#define write_csr_tlbrentry(val)	csr_write64(val, LOONGARCH_CSR_TLBRENTRY)
+#define read_csr_tlbrbadv()		csr_read64(LOONGARCH_CSR_TLBRBADV)
+#define write_csr_tlbrelo0(val)		csr_write64(val, LOONGARCH_CSR_TLBRELO0)
+#define write_csr_tlbrelo1(val)		csr_write64(val, LOONGARCH_CSR_TLBRELO1)
+#define read_csr_tlbrehi()		csr_read64(LOONGARCH_CSR_TLBREHI)
+#define write_csr_tlbrehi(val)		csr_write64(val, LOONGARCH_CSR_TLBREHI)
 
 #define read_csr_perfctrl0()		csr_read64(LOONGARCH_CSR_PERFCTRL0)
 #define read_csr_perfcntr0()		csr_read64(LOONGARCH_CSR_PERFCNTR0)
diff --git a/arch/loongarch/include/asm/tlb.h b/arch/loongarch/include/asm/tlb.h
index dcdc745babaa..f8fb6ed67b73 100644
--- a/arch/loongarch/include/asm/tlb.h
+++ b/arch/loongarch/include/asm/tlb.h
@@ -6,9 +6,34 @@
 #ifndef _ASM_LOONGARCH_TLB_H
 #define _ASM_LOONGARCH_TLB_H
 
+#include <asm-offsets.h>
+#ifndef __ASSEMBLY__
+#include <asm/ptrace.h>
+#include <linux/linkage.h>
+#endif /* !__ASSEMBLY__ */
+
 /* Memory Access Types */
 #define MAT_SUC		0x0	/* Strong-ordered Uncached */
 #define MAT_CC		0x1	/* Coherent Cached */
 #define MAT_WUC		0x2	/* Weakly-ordered Uncached */
 
+#define PAGE_SHIFT	14
+#define PAGE_SIZE	(1 << PAGE_SHIFT)
+
+#ifndef __ASSEMBLY__
+
+static inline void tlbclr(void)
+{
+	__asm__ __volatile__("tlbclr");
+}
+
+static inline void tlb_fill(void)
+{
+	__asm__ __volatile__("tlbfill");
+}
+
+asmlinkage void tlb_refill_entry(void);
+asmlinkage void do_tlb_refill(struct pt_regs *regs);
+
+#endif /* !__ASSEMBLY__ */
 #endif /* _ASM_LOONGARCH_TLB_H */
diff --git a/arch/loongarch/lib/cache.c b/arch/loongarch/lib/cache.c
index e4ee54085941..20dcecb237ae 100644
--- a/arch/loongarch/lib/cache.c
+++ b/arch/loongarch/lib/cache.c
@@ -7,10 +7,12 @@
 #include <asm/cache.h>
 #include <asm/global_data.h>
 #include <asm/loongarch.h>
+#include <asm/tlb.h>
 #include <cpu_func.h>
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/kernel.h>
+#include <linux/sizes.h>
 
 #define CPUCFG_LX_IUPRE		BIT(0)
 #define CPUCFG_LX_IUUNIFY	BIT(1)
@@ -160,19 +162,6 @@ __weak void flush_cache(unsigned long addr, unsigned long size)
 	flush_dcache_range(addr, addr + size);
 }
 
-__weak void dcache_enable(void)
-{
-}
-
-__weak void dcache_disable(void)
-{
-}
-
-__weak int dcache_status(void)
-{
-	return 0;
-}
-
 static void populate_dcache_properties(u32 cfg0, unsigned int level,
 				       unsigned int cfgoff)
 {
@@ -228,6 +217,69 @@ void probe_caches(void)
 	gd->arch.dcache_levels = level;
 }
 
+static u64 page_get_mat(phys_addr_t addr)
+{
+	int i;
+
+	for (i = 0; i < CONFIG_NR_DRAM_BANKS; i++) {
+		struct dram_bank *bank = &gd->dram[i];
+
+		if (bank->start <= addr && addr < bank->start + bank->size)
+			return MAT_CC;
+	}
+
+	return MAT_SUC;
+}
+
+static inline u64 page_entrylo(phys_addr_t addr)
+{
+	u64 mat = page_get_mat(addr);
+
+	return FIELD_PREP(CSR_TLBLO0_PFN, addr >> 12)	|
+	       CSR_TLBLO0_GLOBAL			|
+	       FIELD_PREP(CSR_TLBLO0_CCA, mat)		|
+	       FIELD_PREP(CSR_TLBLO0_PLV, 0)		|
+	       CSR_TLBLO0_WE				|
+	       CSR_TLBLO0_V;
+}
+
+asmlinkage void do_tlb_refill(struct pt_regs *regs)
+{
+	phys_addr_t addr = ALIGN_DOWN(read_csr_tlbrbadv(), PAGE_SIZE * 2);
+
+	write_csr_tlbrelo0(page_entrylo(addr));
+	write_csr_tlbrelo1(page_entrylo(addr + PAGE_SIZE));
+
+	tlb_fill();
+}
+
+__weak void dcache_enable(void)
+{
+	csr_write64(0, LOONGARCH_CSR_DMWIN0);
+	csr_write64(0, LOONGARCH_CSR_DMWIN1);
+	csr_write64(0, LOONGARCH_CSR_DMWIN2);
+	csr_write64(0, LOONGARCH_CSR_DMWIN3);
+
+	write_csr_stlbpgsize(PAGE_SHIFT);
+	write_csr_tlbrentry((unsigned long)&tlb_refill_entry);
+	write_csr_tlbrehi(FIELD_PREP(CSR_TLBREHI_PS, PAGE_SHIFT));
+	write_csr_asid(0);
+	tlbclr();
+
+	csr_xchg64(CSR_CRMD_PG, CSR_CRMD_DA | CSR_CRMD_PG, LOONGARCH_CSR_CRMD);
+}
+
+__weak void dcache_disable(void)
+{
+	csr_xchg64(CSR_CRMD_DA, CSR_CRMD_DA | CSR_CRMD_PG, LOONGARCH_CSR_CRMD);
+}
+
+__weak int dcache_status(void)
+{
+	return !!(csr_read64(LOONGARCH_CSR_CRMD) & CSR_CRMD_PG);
+}
+
 __weak void enable_caches(void)
 {
+	dcache_enable();
 }
-- 
2.56.0

