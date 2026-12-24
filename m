Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8ED606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 08:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WKj9yTGf;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N118whVq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 48BB140CFB;
	Thu, 24 Dec 2026 08:00:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ybwgf6kkkUj7; Thu, 24 Dec 2026 08:00:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9882F40C98
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798099254;
	b=lXIj0tL6H4QbzdaeS7EHxRyXFTMer+ycYdJWnp2kpju6gh11dYgAaYXqfdNcHe26sQvQ
	 ruTtFnB9/m46ldytp/A/toJELP9RqLXaARX5CIE9i0MsH3wxOd34r9lMBN7DfjJPxtI0B
	 +pKTczvGnOd/HvN7e9yVDC0caj+il0GR+p42zC6q7DVnPwus0kI1yEqzX4oqVVF5PTXTf
	 JE2PbAitJSPtj8Tan6FjUX+QFnTLEemxoxtJ1jSYH+vydKyjA/ComCwUhws0F1NjA7k1E
	 9uJAExxQ4V1D4nOzWrvJQkQaquakiPLB4mnT0pzb/Wx5v2UdFRLALq2vb/f2a+o6AKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798099254;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BPVLtVmCUTNQTGaHk6v4lQxi82ED7w0InJjpZiEe/k0=;
	b=qxgTGu9cSJHh+7qbz+YNM4+s9R3ATqfXgd08nMFMU2EGzxK2J2zwmbgvEeZpEOAo2aXL
	 dMziki+U5OFoxKMZ22C+pjGVC4tsdtsT8cyu7tRTRYhAg2kucXKWjmzGn4efmy9U60BJc
	 M3m4gU5eo1KVtL/9+ACP0XrdtWKioFr/lhH5AKkofvxGvwdGbHCMsU34PxFb1zjTSA9w5
	 0j1ae2vvZ3+cqIHDU8n22sSdhcDLadtfwzZV/5FsGW7Hc8wTjCJH4ZwOz3k6KbOy4PYu3
	 YxizUk/mhMdevLO4jERahLg7GY7uW50DS4LBnY+ro5TBnI45VccGXUPRgRZErdUNzig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N118whVq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798099254;
	bh=BPVLtVmCUTNQTGaHk6v4lQxi82ED7w0InJjpZiEe/k0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WKj9yTGf224eivKKD+a2PfiWuZm1HQ10IRtEp9vXNdMuCO1tbOQcFEC338Pl+nBv+
	 YuTiCTlyTBxLZGLYURDeI4AriQo/Tz40vJ46tYAwSOz5+OMgvS0cHMCFVaFX9EUP7K
	 WQmzPSL7CQ6HlenLph3ddymSHZhmvV7Yz4tI3KDMBuvsP/6oJzxb9DG8bjge1dnfZO
	 GueeLpMeZtSb3QS4mkxGAKzXeNK5kwr91SRUQBx6aNF2TN4rq7ZXJX3hvxD0aGMu6F
	 bEeHMs8Cvs3yAXXvvv5O4C4yuEdvU/XsG+oYtV69UltgNYPJQQCyykY7SoxF3tEmDE
	 92sIkUrq4V4+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9882F40C98;
	Thu, 24 Dec 2026 08:00:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA66A345
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 08:00:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BF30940C85
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 08:00:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QZX17vlfHY6F for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 08:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 55DA240C82
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=N118whVq
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 55DA240C82
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 08:00:51 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so21408765e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798099249; x=1798704049;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BPVLtVmCUTNQTGaHk6v4lQxi82ED7w0InJjpZiEe/k0=;
 b=N118whVqCZhP1N1sxFTR8gxPNiUHpi7ohV0fuAaR2w48taaNfyIktdCNuR7JPiqIxi
 BuDTuAj3fEZX0bcsuzM98kNlKKDfSuJSdvbKUl9njYmF/RPE4ZOxvlwjKVh61KfuvFb2
 VcBwB5FY+m1CFk41ao/234UWASZapDs3wnUmS2vr2XcSgau2POmexE1QNLr1VKkX1/tT
 J4k1dGxTWdOafdwoLCoAotGhLyDsyUlJtWtnrL0Bf+Mq1XTKInUGYitKVnk6waNGHeCU
 ByVdqzDP/oPz/nqyvP9gpPHNkXFaJptFP1BAkJXqeCZJJXGwulRHM97x7HHIOAgPxVuT
 eJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798099250; x=1798704050;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BPVLtVmCUTNQTGaHk6v4lQxi82ED7w0InJjpZiEe/k0=;
 b=i0GXkC9LCbXYUd4iHICVzxGuvR851eXRB9IVLe5bjZG0+LX2TYSQ8PEeesW1+n2szS
 Y62gjxTnaEXbo/vBT+nOrB7dpTAiD6/sxNrYbONVH/+EdH6WHYPwG1CZBIOpNn0XcpVn
 AeexJDgoI//frM9S/fq1G7V82yN4vYfOjwm/CxitZnBtX8XnY3uQxxBhSvHduj/9nSk2
 NbCw4/H0gLcqmJwGs6YsRP9qq/FRKQBa+wjbj+lwZHAfzAzZWeGRPC2bqBXMAEgrZIB7
 6PMy7ANKYdeR0bv1NXwS5cWupUAmyosCDoJo2AhNCAAlSdWuSXAskqNnUNyf7ACAxjPS
 /aWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHBssSQ4n0irzFx+Mk390ncMfub6QszEsptQDWBqFXpTy1Um0kTPDh0i2jyW4nQTCzM573Qovk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG+DQSRKCFSAdErne5PeOA4o/b7R0WR9V7jXDsVpVeFyMykY3R6
 vmPv0WvC4T+Mk1D4ex1XP3wq4QDol6FCMSpY/Ar0vv2+uCgnwi0LI7v2x4PTHOfermM=
X-Gm-Gg: AZFdTZceSRcwXX3OTdSukAAcbr2rsBnPXWWX04j9zMnXgksNU1gfTnelSMLRi6duhev
 xcTT5bSmQiSGk3EFWumhycjNTwFIOVnOCogvWqdC+/2cFjTsaUpt4JFdgnIEA64f5dHomu0lLjw
 ORRn9YXQ/kYY3oKY/eRPDDRhn4NaDyOaKJL3xOgkGMbJIdxzB5P1U/BdeFGTEcw8tDSe8E08EdD
 W6MJJIgcRfz7sNc9qI7rYPPikpHQKe5PrT2J2wbJV0mxoPs8xxPL0g5iLxMBcOecF/Xr4v8g7iC
 yUfbkYxCZXsj39GsWht5EEqlVA6C4VQD/nkrU6du+i99ZXHPhMhfrdJEqH2DYL7ld/ksMMd+Czh
 aXGt4nyERjs/dpGfhCb493sIGSZ9KmjvZx1Zbs+sjx9a622luVTzqOmWgJwjJ5q8gBS7S3EEYzg
 WC9xooaw8FTxBj8cO1a4j7UHx3LvmnBgmDeZT/+cBg8RWIERpYjLhb4WGm0NVwjJYR3cytrev+2
 VMr5TAg+B0MWrI3DJbUET9+g5+yKDPaFboK6z1GxyB8VVqA3awuz1/Ix6D9Z5+Wyf8gsZTUeVlF
 JB2SWKt5L9vyq1y/PDjNEU0I1zvY+/9YTLPkCSihLHHbF/6SzbbRmFm+1jsIA9vRedJvpweRpJv
 i8fx5x6SqrHrTyEf87HtN5E01XmRdClVBg1H4BlIroqWWn8SKQNN+mXfPsvC+ryBqVdjfuldhEB
 Vheqmao2h/1ZWrFzz6veqJHLZ8YXoZDnryQPOzQ03cu3oieHqiWQYpyNyw1dyEPD3W2BWvmOM18
 R+/Mz1Y78yA92OxW9V7WNOP4VZl6anX3k9ZoyBOHf2GzSpKEY4N7GZj7TctPBNux5SANeyCMK7z
 FNOjJAaGRIyhHwVwTfjxCkT7jQkBttVwyoRHB7Qajlg579ruQ9dh9J3OqVojM0p4oRwpp65sVTF
 9PXmchuGUcKD2kFVWAZyw+xCLoozN0Nr8Pug65aXJoZPaWFzclmCELd+TzO3fUvKHnzAa+UTHG5
 Bro/e2eqLSyw==
X-Received: by 2002:a05:600c:800e:b0:4bd:993d:39e7 with SMTP id
 5b1f17b1804b1-4bdcf8955b4mr122041125e9.9.1798099245238; 
 Thu, 24 Dec 2026 00:00:45 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm396275165e9.4.2026.12.24.00.00.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 00:00:44 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	raymondmaoca@gmail.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] arm: Fix bloblist and early boot args passing
Date: Thu, 24 Dec 2026 10:00:38 +0200
Message-ID: <20261224080040.3696111-1-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CONFIG_BLOBLIST is enabled save_boot_params() stores x0-x3 (or
r0-r3) into saved_args, which lives in .data. However, before we
relocate .data is placed wherever U-Boot executes from.

On qemu+kvm arm64 started with -bios 0x0 is both our load address and the
address QEMU has its CFI pflash0. So touching that memory is effectively
an MMIO which gets trapped by KVM. The store is an stp but these
instructions cannot be emulated by KVM as they do not produce syndrome
information data that KVM can use to infer the destination register,
the faulting address, whether it was a load or store, or if it's a 32 or
64 bit general-purpose register and aborts with
"load/store instruction decoding not implemented". Under TCG the
writes end up to the CFI command state machine but the values
are silently discarded.

It's worth noting that this appears in QEMU but the same applies to any
board that runs with XIP.

So let's keep the registers in the callee-saved registers until _main has
set up gd in RAM and store them in gd->arch.bloblist_boot_args.

Fixes: fc61de3ff660 ("arm: Get bloblist from boot arguments")
Fixes: 11f317125633 ("arm: armv8: save boot arguments")
Fixes: 5103e69344d6 ("arm: armv7: save boot arguments")
Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/cpu/armv7/start.S         | 34 ++++++------------------------
 arch/arm/cpu/armv8/start.S         | 20 ++++--------------
 arch/arm/include/asm/global_data.h |  4 ++++
 arch/arm/lib/Makefile              |  2 +-
 arch/arm/lib/asm-offsets.c         |  5 +++++
 arch/arm/lib/crt0.S                |  7 ++++++
 arch/arm/lib/crt0_64.S             |  5 +++++
 arch/arm/lib/xferlist.c            | 10 ++++++---
 arch/arm/lib/xferlist.h            | 19 -----------------
 9 files changed, 40 insertions(+), 66 deletions(-)
 delete mode 100644 arch/arm/lib/xferlist.h

diff --git a/arch/arm/cpu/armv7/start.S b/arch/arm/cpu/armv7/start.S
index b7c883cab915..72f5fa0323d0 100644
--- a/arch/arm/cpu/armv7/start.S
+++ b/arch/arm/cpu/armv7/start.S
@@ -159,39 +159,19 @@ ENDPROC(c_runtime_cpu_setup)
  *************************************************************************/
 WEAK(save_boot_params)
 #if (IS_ENABLED(CONFIG_BLOBLIST))
-	/* Calculate the PC-relative address of saved_args */
-	adr	r12, saved_args_offset
-	ldr	r13, saved_args_offset
-	add	r12, r12, r13
-
 	/*
-	 * Intentionally swapping r0 with r2 in order to simplify the C
-	 * function we use later.
+	 * Stash the registers; _main stores them into gd->arch
+	 * r0 and r2 are intentionally swapped so the layout matches
+	 * arm64 and xferlist_from_boot_arg() can be shared.
 	 */
-	str	r2, [r12]
-	str	r1, [r12, #4]
-	str	r0, [r12, #8]
-	str	r3, [r12, #12]
+	mov	r6, r2
+	mov	r7, r1
+	mov	r8, r0
+	mov	r10, r3
 #endif
 	b	save_boot_params_ret		@ back to my caller
 ENDPROC(save_boot_params)
 
-#if (IS_ENABLED(CONFIG_BLOBLIST))
-saved_args_offset:
-	.long	saved_args - .	/* offset from current code to save_args */
-
-	.section .data
-	.align 2
-	.global saved_args
-saved_args:
-	.rept 4
-	.word 0
-	.endr
-END(saved_args)
-
-	.section .text
-#endif
-
 #ifdef CONFIG_ARMV7_LPAE
 WEAK(switch_to_hypervisor)
 	b	switch_to_hypervisor_ret
diff --git a/arch/arm/cpu/armv8/start.S b/arch/arm/cpu/armv8/start.S
index 40c342e97e9b..941601b4f6fb 100644
--- a/arch/arm/cpu/armv8/start.S
+++ b/arch/arm/cpu/armv8/start.S
@@ -386,22 +386,10 @@ ENDPROC(c_runtime_cpu_setup)
 
 WEAK(save_boot_params)
 #if (IS_ENABLED(CONFIG_BLOBLIST))
-	/* Calculate the PC-relative address of saved_args */
-	adrp	x9, saved_args
-	add	x9, x9, :lo12:saved_args
-	stp 	x0, x1, [x9]
-	stp 	x2, x3, [x9, #16]
+	mov     x19, x0
+	mov     x20, x1
+	mov     x21, x2
+	mov     x22, x3
 #endif
 	b	save_boot_params_ret	/* back to my caller */
 ENDPROC(save_boot_params)
-
-#if (IS_ENABLED(CONFIG_BLOBLIST))
-.section .data
-.align 2
-.global saved_args
-saved_args:
-	.rept 4
-	.dword 0
-	.endr
-END(saved_args)
-#endif
diff --git a/arch/arm/include/asm/global_data.h b/arch/arm/include/asm/global_data.h
index b2ec450f9002..bf4b72923a5f 100644
--- a/arch/arm/include/asm/global_data.h
+++ b/arch/arm/include/asm/global_data.h
@@ -108,6 +108,10 @@ struct arch_global_data {
 #ifdef CONFIG_SMBIOS
 	ulong smbios_start;		/* Start address of SMBIOS table */
 #endif
+
+#if CONFIG_IS_ENABLED(BLOBLIST)
+	ulong bloblist_boot_args[4];
+#endif
 };
 
 #include <asm-generic/global_data.h>
diff --git a/arch/arm/lib/Makefile b/arch/arm/lib/Makefile
index 7b60cecbd494..476ab4606f9a 100644
--- a/arch/arm/lib/Makefile
+++ b/arch/arm/lib/Makefile
@@ -87,7 +87,7 @@ obj-y	+= psci-dt.o
 
 obj-$(CONFIG_DEBUG_LL)	+= debug.o
 
-obj-$(CONFIG_BLOBLIST)  += xferlist.o
+obj-$(CONFIG_$(PHASE_)BLOBLIST)  += xferlist.o
 obj-$(CONFIG_GENERATE_ACPI_TABLE) += acpi_table.o
 
 # For EABI conformant tool chains, provide eabi_compat()
diff --git a/arch/arm/lib/asm-offsets.c b/arch/arm/lib/asm-offsets.c
index 9afd83759996..ed4a1be8bd84 100644
--- a/arch/arm/lib/asm-offsets.c
+++ b/arch/arm/lib/asm-offsets.c
@@ -16,6 +16,7 @@
  *   Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>
  */
 
+#include <asm/global_data.h>
 #include <linux/kbuild.h>
 #include <linux/arm-smccc.h>
 
@@ -107,5 +108,9 @@ int main(void)
 #endif
 #endif
 
+#if CONFIG_IS_ENABLED(BLOBLIST)
+	DEFINE(GD_BOOT_ARGS, offsetof(struct global_data, arch.bloblist_boot_args));
+#endif
+
 	return 0;
 }
diff --git a/arch/arm/lib/crt0.S b/arch/arm/lib/crt0.S
index a2c03f3d2f98..072544190643 100644
--- a/arch/arm/lib/crt0.S
+++ b/arch/arm/lib/crt0.S
@@ -64,6 +64,7 @@
  * can also be done early before entering board_init_f() on plaforms that
  * can afford it due to sufficient memory being available early.
  */
+#include <generated/asm-offsets.h>
 
 .macro CLEAR_BSS
 	ldr	r0, =__bss_start	/* this is auto-relocated! */
@@ -113,6 +114,12 @@ ENTRY(_main)
 	mov	r9, r0
 	bl	board_init_f_init_reserve
 
+#if CONFIG_IS_ENABLED(BLOBLIST)
+	ldr	r0, =GD_BOOT_ARGS
+	add	r0, r9, r0
+	stm	r0, {r6, r7, r8, r10}
+#endif
+
 #if defined(CONFIG_DEBUG_UART) && CONFIG_IS_ENABLED(SERIAL)
 	bl	debug_uart_init
 #endif
diff --git a/arch/arm/lib/crt0_64.S b/arch/arm/lib/crt0_64.S
index 3e7627aa389b..e74b92eb83fa 100644
--- a/arch/arm/lib/crt0_64.S
+++ b/arch/arm/lib/crt0_64.S
@@ -64,6 +64,7 @@
  * For more information see 'Board Initialisation Flow in README.
  */
 
+#include <generated/asm-offsets.h>
 ENTRY(_main)
 
 /*
@@ -89,6 +90,10 @@ ENTRY(_main)
 	/* set up gd here, outside any C code */
 	mov	x18, x0
 	bl	board_init_f_init_reserve
+#if CONFIG_IS_ENABLED(BLOBLIST)
+	stp	x19, x20, [x18, #GD_BOOT_ARGS]
+	stp	x21, x22, [x18, #GD_BOOT_ARGS + 16]
+#endif
 
 #if defined(CONFIG_DEBUG_UART) && CONFIG_IS_ENABLED(SERIAL)
 	bl	debug_uart_init
diff --git a/arch/arm/lib/xferlist.c b/arch/arm/lib/xferlist.c
index 6425936d3541..6accf41089b0 100644
--- a/arch/arm/lib/xferlist.c
+++ b/arch/arm/lib/xferlist.c
@@ -3,17 +3,21 @@
  * Copyright (C) 2023 Linaro Limited
  * Author: Raymond Mao <raymond.mao@linaro.org>
  */
+#include <asm/global_data.h>
 #include <linux/types.h>
 #include <errno.h>
 #include <bloblist.h>
-#include "xferlist.h"
+
+DECLARE_GLOBAL_DATA_PTR;
 
 int xferlist_from_boot_arg(ulong *addr)
 {
 	int ret;
 
-	ret = bloblist_check_reg_conv(saved_args[0], saved_args[2],
-				      saved_args[1], saved_args[3]);
+	ret = bloblist_check_reg_conv(gd->arch.bloblist_boot_args[0],
+				      gd->arch.bloblist_boot_args[2],
+				      gd->arch.bloblist_boot_args[1],
+				      gd->arch.bloblist_boot_args[3]);
 	if (ret)
 		return ret;
 
diff --git a/arch/arm/lib/xferlist.h b/arch/arm/lib/xferlist.h
deleted file mode 100644
index 60d79c1a8eb2..000000000000
--- a/arch/arm/lib/xferlist.h
+++ /dev/null
@@ -1,19 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0+ BSD-3-Clause */
-/*
- * Copyright (C) 2023 Linaro Limited
- * Author: Raymond Mao <raymond.mao@linaro.org>
- */
-
-#ifndef _XFERLIST_H_
-#define _XFERLIST_H_
-
-/*
- * Boot parameters saved from start.S
- * saved_args[0]: FDT base address
- * saved_args[1]: Bloblist signature
- * saved_args[2]: must be 0
- * saved_args[3]: Bloblist base address
- */
-extern unsigned long saved_args[];
-
-#endif /* _XFERLIST_H_ */
-- 
2.53.0

