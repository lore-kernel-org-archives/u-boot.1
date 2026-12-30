Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF77606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 02:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VM6aP/0G;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=HD6hAV+/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 112A980A78;
	Wed, 30 Dec 2026 02:57:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vpqhm5-pnZiX; Wed, 30 Dec 2026 02:57:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C3289808D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798599426;
	b=VDuuH4O0O1a4SlJxFeH9DaBE4u7n8JQbnIKtrasevtvRCTrEFqu3RffCPNH4Dd0kN0Ob
	 225WUi3vIjbq7mqQ+XnkPQjwQhJKIT0hJQxIMhDdkVxAk1VFlYHKJd5T6RmwssLeNmD4+
	 pDiA9AIfPPb7DfgQPxOX8Vo885os9thhGC/sI0M/BrcHUQ/fRSiVx1QFcbMOhggehEIFE
	 1MooD6nX0v89lRIgL6j6SrGLPkP5OOabYnLhBWX8L2gmHekszc/Uoi9hsYDfPtvacUBUq
	 ywnpG6dRPugWy1rB0gmC1mn6ocN09hHZxPjfmqUq0BMs2YcGK62E/xrUJBIRsv9kd1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798599426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gFe8z/Kr5ia7B1eqUJwu48rZvyvbPMUKDmnt492BMW0=;
	b=R+eLphZzsQh+2whSkxSBjNKeMpkzgzZecpGlPHvL482SOTw/Q7/i8/KDp+hp6MjDnJuZ
	 9ZyO4RtCuqizoYx5p/oGPzi3K9/GQZpgQVy9wJ98X3BHRSVnBHNorqC880bn2j9vi3God
	 TBuYmMu8BLgQ4PS2XienhrjWJbu9MTTodJcfYXxctRu+I71ugw8/X8R+/5Tt+3bhX3XYR
	 5tq86ezxosz8Ni6/KgdCz6U56wupdyFHs543GpiDm1mhr329OxcCPE0M/AAA1CDX0qTtJ
	 zxB/tQAHc3/re/e3NQ9smmT5Ji4JeGzacZMXa4tiQBh1tx55lbWl5flpQvrPlB63b4g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798599426;
	bh=gFe8z/Kr5ia7B1eqUJwu48rZvyvbPMUKDmnt492BMW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VM6aP/0G27jYt9TLurZpaU6Yl+L/DP9snRtfDIsCmFAbx2AQC/KWktGC6hiUqKkBF
	 Em43wCEGAR7+4bgNB6y6/wqGFkHisHYJgFe3aw7nG7O+whvW08zaq0fyZ0xrfL78t/
	 v8LW1scF7212C/XC2+Rt+3VfWmCIMlMG6XZDVMzO1nRJsJFZ+gZoKpAFDpgV7+KZeh
	 nMlgBxyYHUs8vUPLHClaW5+Md+YkVN/ZeeO7/2/0MECOafqc0E0v3MXpIlK6vAkBQ0
	 OcTtLZfx4W/WCmGEGzfHm15NMCLfKFrJUnpsEqEioZTIIMf2XoRsFPKy4B4QXn9u+6
	 peCwaGeS/pfXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3289808D3;
	Wed, 30 Dec 2026 02:57:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7AC10760
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:31:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 671F260629
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:31:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YyC_46MfcTcU for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 02:31:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0C1CC606BF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=HD6hAV+/
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0C1CC606BF
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:45 +0000 (UTC)
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 229813F6EC
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798597724;
 bh=gFe8z/Kr5ia7B1eqUJwu48rZvyvbPMUKDmnt492BMW0=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=HD6hAV+/hsbpoN/+Z8sT26/hwRXvyS96PHiguEoWLhHuDc/hEIZic0aN6ry+sUQg8
 V5xKPnKwYB2FZnzA1LqtdArS66Uc3BYDZ7lpZ/xuRz59B0tntkUy8b0OdXeUbnagP1
 H6noRQoRqbDfFKW1Am/+hhTtHJj7cka2AOGOR+7NsPb0Py87Lk2l5Gwu9UPQz4ZqB4
 K4K+AQJ0on+nIpptEwAEJmUiiED2YT/Xsja2nsGp0xxtW+KYAULLnkOkTMn9b62BR3
 Q8Kylo/tVmVUMt3JYbCNkpOOWeQtVB1lyouZXDacRspcyCUhEVeFSrB1RbqxwKSagO
 +COO/IV6LhPOY+fc3yVBwbsHkyMpLQLejP5WWDcZQjZWwXnoclKyVwEoooveTjq4ET
 HfGhRDMyaKqDYHz1f/S+h0UinMIrVO/+GHbhcT0/LfvX1BPPm0voE3GD5hnY9Mud85
 kK63eKM2tTFftsZC+N4yisUvZhLKN5LYe85Exh3dHYaQrCZV2K93DNypPSedves5XI
 QOcW+DvjcT9xYVPd6nvBZ6tYJMugyX2Q+pyj1/Ece0KyO8KLdsb24hNLuoxN4fh5A7
 xlCmjv0Ra3iqjG5fni+bEkXHF8fBWrTn3x6ZVPEfTTTrNKBy7HERb0XnutmkfEcOpw
 fok2oebUeplk33h7wPHo+F/Y=
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3bbb34bd09aso7411112a91.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:28:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798597722; x=1799202522;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gFe8z/Kr5ia7B1eqUJwu48rZvyvbPMUKDmnt492BMW0=;
 b=bJ00wgIUv3V+G6S2Vm9YWZrIsxjd7Oc+9Xd2VyAl6t3XiYD6ChtghB8PbWZF0Shw0R
 KZehMyVQm8772VZALXYT4PSs7QYgcxGonmjkAICPZJCsMw5kZF9LYC7vZrCxu1tYkyJI
 i+tiM2RvebMxCa5hQm/nPVwCBFfNtqDgYI8qdgZCNj8k1zJ62TRUSmFBcc1NN28hvJxk
 MvwtfuD1ERahHxAHdmDpqBKAm6yDMJSSUy/OkHw6Fro8QJwDCIUlkCQK+XS1bHW0WDEq
 KL20OWsIvQIk79eKL265BgaDyYHAA1nCSBQkxzl8g3UBzMUu8frEsjAOTEmidVcEdLf6
 w8qQ==
X-Gm-Message-State: AB4q+uHMKHCWoFPvFtqdYAjFkwyj3zbsPeRNSwhPovsOC9S8TQC2A5Qc
 dWX+iLn+9+r8c4EDxj/ICl8lDdpBnafx09Y72yoGaASI8nYwjpL3oEM+eIsq/OnzIOVulvwbWP/
 HtGxpbjZWbf7c9zVt4Yb0/Yc5eru++hF5RAwQDmuz6I4i/cRtnYFnmPKjivizehDdy/SjuD1vMt
 hs4PQ3DYDoWMRvZiMMng==
X-Gm-Gg: AZFdTZcYlvvqWbPPmmttU3wPorsK+togH7Joj2qTkd5avlSOvgrNhyeTEqtSKBtKjEJ
 RwAJs3HxLVrmkyA8O5yLlbDlxCPO6ISkSddiMQSaxpIE1P6WpVl4eb8Wo7QnuTEGZlRfk0nWBkh
 UrgNzoAaspHlxrTwYdBrz3VK6PGXbqBERlPaVH78C6LRblgvFTAFkPiNkvFF2dY+3EEo2LN5gUE
 oBsA4oXl5ar0yLv6A+VgpoBFye684OvwWkT3miVRtYZD4FXDaVaWp1s6frsQ/32zzcvAoT7Lnxs
 vZ3JEwe6XjGIP7FmCGZEWlHpcx4h+CINiEkSmGS6LRv+kHiuJ2HsZcCkt8VoRD8xTsYMziuUwjT
 lykcQbSwtF7eIdpYa/750c16AX2GdOq68uFwZOJi6iPyWC/++mhCdvGwJgX6bmr6+L9WC06UBJ1
 MADjC3bIAqwPptrfASx2Gp9iW5dEi1lzEP/uVjlW8fftQtchVWZ5XWU+RhTrwV3HN08TMy6tj7Q
 FztbFDYgYA6dUKkUd8=
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:43f with SMTP id
 98e67ed59e1d1-3bc0bb70779mr15528209a91.25.1798597722497; 
 Tue, 29 Dec 2026 18:28:42 -0800 (PST)
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:43f with SMTP id
 98e67ed59e1d1-3bc0bb70779mr15528186a91.25.1798597722124; 
 Tue, 29 Dec 2026 18:28:42 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-dee5-288a-331c-9741-5a56.dynamic-ip6.hinet.net.
 [2001:b011:3808:dee5:288a:331c:9741:5a56])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm57145197a91.0.2026.12.29.18.28.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 18:28:41 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Marek Vasut <marek.vasut@mailbox.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 1/2] arm: bootm: fix BOOTM_OPTEE build without ARMV7_NONSEC
Date: Wed, 30 Dec 2026 02:25:25 +0000
Message-ID: <20261230022621.1522832-2-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230022621.1522832-1-aristo.chen@canonical.com>
References: <20261230022621.1522832-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 02:57:01 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A 32-bit ARM board that enables CONFIG_BOOTM_OPTEE without
CONFIG_ARMV7_NONSEC fails to build:

  arch/arm/lib/bootm.c: In function 'boot_jump_linux':
  arch/arm/lib/bootm.c:348:17: error: implicit declaration of function
  'boot_jump_linux_via_optee' [-Werror=implicit-function-declaration]

In an SPL with CONFIG_SPL_OS_BOOT, the call in arch/arm/lib/spl.c fails
in the same way. CONFIG_ARMV7_NONSEC depends on
CONFIG_CPU_V7_HAS_NONSEC, so a 32-bit ARM platform that does not select
that symbol, for example i.MX6, cannot build with CONFIG_BOOTM_OPTEE at
all.

Neither boot_jump_linux_via_optee() nor the calls to it depend on
CONFIG_ARMV7_NONSEC. But the prototype is inside the #ifdef
CONFIG_ARMV7_NONSEC block of asm/armv7.h, and bootm.c includes that
header only if CONFIG_ARMV7_NONSEC is enabled.

Move the prototype out of the #ifdef block, and include asm/armv7.h in
bootm.c for every 32-bit ARM build, as spl.c already does. The include
stays conditional because the header does not compile for ARM64.

Fixes: 20861863eb30 ("ARM: bootm: Add support for starting Linux through OPTEE-OS on ARMv7a")
Fixes: be0e9ac7c8a1 ("spl: fit: Add ability to jump to Linux via OPTEE-OS on ARMv7a")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
checkpatch warns about the #ifndef in bootm.c ("Use 'if
(IS_ENABLED(CONFIG...))' instead of '#if or #ifdef' where possible").
It guards an #include, like the #ifdef that it replaces.

 arch/arm/include/asm/armv7.h | 6 ++++--
 arch/arm/lib/bootm.c         | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/arm/include/asm/armv7.h b/arch/arm/include/asm/armv7.h
index bfffbbd5d9a..ce52aba6fe4 100644
--- a/arch/arm/include/asm/armv7.h
+++ b/arch/arm/include/asm/armv7.h
@@ -142,8 +142,6 @@ bool armv7_boot_nonsec(void);
 unsigned int _nonsec_init(void);
 void _do_nonsec_entry(void *target_pc, unsigned long r0,
 		      unsigned long r1, unsigned long r2);
-void boot_jump_linux_via_optee(void *target_pc, unsigned long r1,
-			       unsigned long r2, unsigned long tee_entry);
 void _smp_pen(void);
 
 extern char __secure_start[];
@@ -153,6 +151,10 @@ extern char __secure_stack_end[];
 
 #endif /* CONFIG_ARMV7_NONSEC */
 
+/* defined in arch/arm/lib/bootm-optee.S */
+void boot_jump_linux_via_optee(void *target_pc, unsigned long r1,
+			       unsigned long r2, unsigned long tee_entry);
+
 void v7_arch_cp15_set_l2aux_ctrl(u32 l2auxctrl, u32 cpu_midr,
 				 u32 cpu_rev_comb, u32 cpu_variant,
 				 u32 cpu_rev);
diff --git a/arch/arm/lib/bootm.c b/arch/arm/lib/bootm.c
index 9a115cc6078..8e71b7c358d 100644
--- a/arch/arm/lib/bootm.c
+++ b/arch/arm/lib/bootm.c
@@ -33,7 +33,7 @@
 #include <vxworks.h>
 #include <asm/cache.h>
 
-#ifdef CONFIG_ARMV7_NONSEC
+#ifndef CONFIG_ARM64
 #include <asm/armv7.h>
 #endif
 #include <asm/setup.h>
-- 
2.43.0

