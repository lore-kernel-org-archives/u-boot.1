Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FB9606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BNLcXuPp;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D0RQUKsl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC9554104A;
	Sat, 19 Dec 2026 09:43:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S3E5UAcjP471; Sat, 19 Dec 2026 09:43:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE6C941215
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673431;
	b=o6zA64JJ9y+BwpW0sanDMdhI4Gh44hdU+HaFo/EpMK9PBpl0hkPORW9c7QXP2bl/yxfs
	 u/TElliJIBRRlKDc/v5NcnXj9cOM1Py8GIK4le21WSuyEtXlR/VP+gFuZgRpcS4D2AiPt
	 sEZBZyp7mANXzefd8cIexUR5ixhy4EYCxu7KPWss3/4GrP15GhoTQPcuAHDF7AIV6iOzL
	 T10fh6HQED6TZeggxIBC7oB26wTfpMWrRodBN57dFGon0YpKXf2Y9qPhsDhVaXZccAHA2
	 aZPS60lhadeMon3jqWGM8mw0IGQTJNmLl8Qw1Ayzqq053Qa4+rQyhAWNpBR7Pw2BQVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673431;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KtWRADUK11jLDMB8wJMKGNJgWULChK/CcswwZMaY0iI=;
	b=pLxsQYzkdHPgwITNubVWeFdSM8BNBdXq8M7r1i0owkLIpIJ4hbkcFtPCH2qBiXQnYqhO
	 QiYEsqJnXRk2ncVnl5al2dzCAebzkbWR0wOijLuxa5eeJFsk+pndBHrKGYt2oTXB3XjnN
	 I9A2unTzl1J9oXsg38XrfIW7zwUgOm61Bc9jgizCpXyDbktGqVd2sZQo/QIKj0PBsijtE
	 8mMPDepuksFDGHFzny0QrHIOa8y0viIHKNb4xgIo4WhunBjEOBOGC1c+QrhTXHCSRXY3b
	 4cPqK8nH8ikey9sYwMOXsqE0dy8FMeybipqiQI8lvu97NtvMvBPtvx4deavIPP5RsLg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673431;
	bh=KtWRADUK11jLDMB8wJMKGNJgWULChK/CcswwZMaY0iI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BNLcXuPpNjXie+x7SBqQuIEUZHHVzznJ93Zlh6Rsd3948cnoYO6qmj0jKEMtWn4bh
	 7aS/f0m7GWCehjm4yjvXgFf8ZFGsv8uY5ykl3bvMXZszL8Pm5jp53mdRAb2iRr5DWA
	 cFKqwHSMxavk0afLjYY6yfUeQ29kanLPy9RIsUhPwnPa/LFPotZbQflgkF5dIafoi4
	 zpE7JujZDIxvDEzNuyWVEwfC9bOTnCB8LcUwCG/5HLZHnD8LjbCnBMAgIiiROEu2q+
	 emkn/UAE6BK//NLPHl8FQ+ZFHybrwFie1jkJb0h+DC0K77ilJPPapNLB9oDOyH1qG1
	 A8quXe+NOQnAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE6C941215;
	Sat, 19 Dec 2026 09:43:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B0B5E1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A2DBD82302
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eGeXQ6HhA-Zq for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 94C81822FB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=D0RQUKsl
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 94C81822FB
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:48 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1331987f8f.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673426; x=1798278226;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KtWRADUK11jLDMB8wJMKGNJgWULChK/CcswwZMaY0iI=;
 b=D0RQUKslhnlF71SdNAAYQEdvKoBmx7uk3wmvsOPSETqhb7BH+3Bn2vCjlhjPvR5yg9
 SxWEyFvH9ueigVbwgaiohuTTDtLcjBzU6Nu/Q14fKLberJtM3VD0zuC+qC69xmHRrx0w
 x7nLmk6V1G/HK6cox5SxIwWnVtvo+H8e0pfRnkHe5l8A6aUhAdShsBCInL2zk0+OxKio
 P7fIUdJHjnItfwS5d1lCHD9YIMkZuoF+ZcczcOsx5btSS4VBekPPA3ZEUd20ZWA52itR
 G32beKXetKViBjT2vUwww7sdGrFmoosW3ikFbL+s8JLXswH9YN2SpIsGdkffIkwemrV1
 KWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673426; x=1798278226;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KtWRADUK11jLDMB8wJMKGNJgWULChK/CcswwZMaY0iI=;
 b=afiUzde3OR0ZCb5WvoPWl25A3oceKeFZDPCkwHqjqYpcyPfLECF3ipBGzg1c7a01So
 H4wWfoxVya30Mtp658CYnpIScEUR90301DIMzzXwZyEN0FWyeuxN4MT6XhCsP5ywRnJs
 S2HC5Z+gzRlNSC75F67vf//NfUmeLh76NUFnxyQ+R8p6XZVXTFOLP6RMT0Xet7Qs9Hqy
 /K+y6NjJiLG4LpJOtjJNES5xuKQJhr1ZX+/M5bkKCQJeyUAMAjt7TwKpxn+11r1i8upv
 P4bCRe/UvE0WppjiaVwzXb55aICrKBvc8QC7CWBhuFxij10lfyPhhH0rchPJ+MJcjNTk
 RT8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGKNytCm70yx6V0jnYrA8egAlU+0zMOIFTGy8GkW2Ytq300h9wkSV65siysenYyI/7HoY5u0sc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF+jaiF2sJGYHvudf5s/cjZ28zexPC3lApnwIL6YKsErBlxI3Pr
 8zONKbe119NWdF8xYlM1Evqp5VnFaytCz0oAC1DDdxHlMPRsum3eFTFlhk47H0gacS8=
X-Gm-Gg: AZFdTZcWNdjQZnWB700+YbxZekh1Oaeo2y8KxDyQ33FTvg9IH5Khwiyd3e2szI4MyHq
 4HroQ2wmgfKAwvta/WowciXf/rX5h66ORn01IVvV/JR8pJZlgEKeSordGm477YATh5IqnMWHH+O
 CcHDysWguUUaGvbzJKkvRAguijt9Q/TL8q2ilrXKy5syJkNXpfZIbPDnkzT4EWWmJtgssl7SDpn
 FWrmTBHF6fwmOY7Fc6STUWwAsCftrLzTSqR5o+AF3blNXxxjtKHcQP+JUnXyNdZeDK7p03qaYzk
 duaYyTs1t4m4YAOrUMCqwddHDqGEtmITPUqbYTUdDyX3jbFvIhkmlUfxvrwRH873xdXwOh/ZYfr
 KFNxS6fYGRLkVAEo9xrgi+O87GjbNAy/mH5mkNupSGn22RKbvY3/ZvhKhdVmcTHamatvE2r81Hq
 VI/vJFuxjt210/HcnWZJOahQWKjD6oI4SJvglzcmCzBag2B9TnclpBPs3y4ELv9nMDUr77853Rq
 q9mZmPm9CqeYkzvUqvAMr7LLVWJ9DqGcTtfrt+UA8Ff6jylvDZ2kQVUBb0hLNfmigUGcsT/NT7G
 QOIBD2upyb3iIKXjw/o+mFlLj4NUxxKy+/WduPtQjxesuYdhD5tdLWF4uNP0Peg0e7MuJnNhfg0
 Vt0TWWqzwFo2YJqrcxpgSCWWbihNZVgZC/Y4VqxbaoFA/S6J+g2BA5dNfRupC688hIlNQssmw+w
 AW3QV/B5iNEVj4t3fNo1K8RhC4aoFy28FaysSjf/ZS6mLVbewpGXuQcRgQc4sy1mjqyZdUZqyOE
 IvhNBkcdp8Dmc95PO27/kTUysWuvFRQVB1nwGcCIycXOPCrnDBk+zRs+vd7ixewXXyLh+4//nIA
 f0Is5vSTHNHQHIKoCDO4mh8jds6J6hYOqwA9zl91F84U5zlKKaYuHL9FExurX25v7PMR9bA8T4U
 +71fIa3i4BiqQJfoF4w7FjAhqg4vUCq/JbhyTe9nsRU2jcwW5xGYuDCiCjYkHHNMD6zwHcysOp+
 vkrD6HzdgPVw==
X-Received: by 2002:a05:6000:1861:b0:4aa:2bf2:4d98 with SMTP id
 ffacd0b85a97d-4eee2c2fe07mr1858808f8f.29.1797673426560; 
 Sat, 19 Dec 2026 01:43:46 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:46 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 15/22] efi_loader: Move the BCM283x implementation of
 ResetSystem()
Date: Sat, 19 Dec 2026 11:41:00 +0200
Message-ID: <20261219094219.1582403-16-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Continue moving runtime services to their own self contained .o.

Move efi_reset_system() for the BCM283x watchdog to
lib/efi_loader/runtime/efi_reset_bcm283x.c, together with wdog_regs
and the functions that need it.
Keep the implementation in U-Boot proper and compile it a
second time from efi_rt.o

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/mach-bcm283x/reset.c              | 37 +----------------
 arch/arm/mach-bcm283x/reset_cpu.c          |  4 +-
 include/efi_runtime.h                      |  4 ++
 lib/efi_loader/runtime/Makefile            |  8 +++-
 lib/efi_loader/runtime/efi_reset_bcm283x.c | 47 ++++++++++++++++++++++
 5 files changed, 60 insertions(+), 40 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_reset_bcm283x.c

diff --git a/arch/arm/mach-bcm283x/reset.c b/arch/arm/mach-bcm283x/reset.c
index 452dcb21b277..8f76a8bf7b30 100644
--- a/arch/arm/mach-bcm283x/reset.c
+++ b/arch/arm/mach-bcm283x/reset.c
@@ -12,15 +12,7 @@
 #include <asm/arch/base.h>
 #include <asm/arch/wdog.h>
 #include <efi_loader.h>
-
-/*
- * The Raspberry Pi firmware uses the RSTS register to know which partiton
- * to boot from. The partiton value is spread into bits 0, 2, 4, 6, 8, 10.
- * Partiton 63 is a special partition used by the firmware to indicate halt.
- */
-#define BCM2835_WDOG_RSTS_RASPBERRYPI_HALT	0x555
-
-__efi_runtime_data struct bcm2835_wdog_regs *wdog_regs;
+#include <efi_runtime.h>
 
 void reset_cpu(void)
 {
@@ -32,33 +24,6 @@ void reset_cpu(void)
 
 #ifdef CONFIG_EFI_LOADER
 
-void __efi_runtime EFIAPI efi_reset_system(
-			enum efi_reset_type reset_type,
-			efi_status_t reset_status,
-			unsigned long data_size, void *reset_data)
-{
-	u32 val;
-
-	if (reset_type == EFI_RESET_COLD ||
-	    reset_type == EFI_RESET_WARM ||
-	    reset_type == EFI_RESET_PLATFORM_SPECIFIC) {
-		bcm283x_reset_cpu(wdog_regs, 0);
-	} else if (reset_type == EFI_RESET_SHUTDOWN) {
-		/*
-		 * We set the watchdog hard reset bit here to distinguish this reset
-		 * from the normal (full) reset. bootcode.bin will not reboot after a
-		 * hard reset.
-		 */
-		val = readl(&wdog_regs->rsts);
-		val |= BCM2835_WDOG_PASSWORD;
-		val |= BCM2835_WDOG_RSTS_RASPBERRYPI_HALT;
-		writel(val, &wdog_regs->rsts);
-		bcm283x_reset_cpu(wdog_regs, 0);
-	}
-
-	while (1) { }
-}
-
 efi_status_t efi_reset_system_init(void)
 {
 	wdog_regs = (struct bcm2835_wdog_regs *)BCM2835_WDOG_PHYSADDR;
diff --git a/arch/arm/mach-bcm283x/reset_cpu.c b/arch/arm/mach-bcm283x/reset_cpu.c
index 9c1e19d103eb..9f970b12a0c9 100644
--- a/arch/arm/mach-bcm283x/reset_cpu.c
+++ b/arch/arm/mach-bcm283x/reset_cpu.c
@@ -5,7 +5,6 @@
  * (C) Copyright 2012 Stephen Warren
  */
 
-#include <efi_loader.h>
 #include <asm/io.h>
 #include <asm/arch/wdog.h>
 
@@ -14,8 +13,7 @@
 /* max ticks timeout */
 #define BCM2835_WDOG_MAX_TIMEOUT	0x000fffff
 
-void __efi_runtime bcm283x_reset_cpu(struct bcm2835_wdog_regs *wdog_regs,
-				       ulong ticks)
+void bcm283x_reset_cpu(struct bcm2835_wdog_regs *wdog_regs, ulong ticks)
 {
 	uint32_t rstc, timeout;
 
diff --git a/include/efi_runtime.h b/include/efi_runtime.h
index 7fb150b9dd90..cce281ccc706 100644
--- a/include/efi_runtime.h
+++ b/include/efi_runtime.h
@@ -80,6 +80,10 @@ efi_status_t setvariable_allowed(const u16 *variable_name,
 /* Defined in lib/efi_loader/runtime/efi_variable_tee.c */
 extern const u16 pk[];
 
+/* Defined in lib/efi_loader/runtime/efi_reset_bcm283x.c */
+struct bcm2835_wdog_regs;
+extern struct bcm2835_wdog_regs *wdog_regs;
+
 #endif /* CONFIG_IS_ENABLED(EFI_LOADER) */
 
 #endif /* _EFI_RUNTIME_H */
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index bf6b9374797c..1aa17d0c13e9 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -19,6 +19,7 @@ rt-$(CONFIG_EFI_DEBUG_SUPPORT) += efi_debug_support.o
 ifeq ($(CONFIG_ARM_PSCI_FW)$(CONFIG_PSCI_RESET),yy)
 rt-y += efi_reset_psci.o armv8-smccc-call.o firmware-psci_call.o
 endif
+rt-$(CONFIG_ARCH_BCM283X) += efi_reset_bcm283x.o bcm283x-reset_cpu.o
 
 # Sources U-Boot proper builds as well, built a second time for the runtime
 rt-y += lib-crc32.o
@@ -27,7 +28,7 @@ rt-y += lib-u16_string.o
 # Symbols U-Boot proper defines as well are made local to efi_rt.o, so they
 # do not clash with it
 efi-rt-local := crc32 crc32_no_comp u16_strncmp u16_strnlen invoke_psci_fn \
-		__arm_smccc_smc __arm_smccc_hvc
+		__arm_smccc_smc __arm_smccc_hvc bcm283x_reset_cpu
 
 CFLAGS_efi_boottime.o += \
   -DFW_VERSION="0x$(VERSION)" \
@@ -70,5 +71,10 @@ $(obj)/armv8-%.o: $(srctree)/arch/arm/cpu/armv8/%.S FORCE
 $(obj)/firmware-%.o: $(srctree)/drivers/firmware/%.c FORCE
 	$(call if_changed_rule,cc_o_c)
 
+# arch/arm/mach-bcm283x/<name>.c built with the flags of the runtime as
+# bcm283x-<name>.o
+$(obj)/bcm283x-%.o: $(srctree)/arch/arm/mach-bcm283x/%.c FORCE
+	$(call if_changed_rule,cc_o_c)
+
 $(obj)/efi_rt.o: $(addprefix $(obj)/,$(rt-y)) FORCE
 	$(call if_changed,efi_rt)
diff --git a/lib/efi_loader/runtime/efi_reset_bcm283x.c b/lib/efi_loader/runtime/efi_reset_bcm283x.c
new file mode 100644
index 000000000000..e30b7f5109a8
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_reset_bcm283x.c
@@ -0,0 +1,47 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * EFI ResetSystem() runtime service for the BCM283x watchdog
+ *
+ * (C) Copyright 2012 Stephen Warren
+ */
+
+#include <efi_loader.h>
+#include <efi_runtime.h>
+#include <asm/io.h>
+#include <asm/arch/wdog.h>
+
+/*
+ * The Raspberry Pi firmware uses the RSTS register to know which partiton
+ * to boot from. The partiton value is spread into bits 0, 2, 4, 6, 8, 10.
+ * Partiton 63 is a special partition used by the firmware to indicate halt.
+ */
+#define BCM2835_WDOG_RSTS_RASPBERRYPI_HALT	0x555
+
+/* Set and registered as runtime MMIO by arch/arm/mach-bcm283x/reset.c */
+struct bcm2835_wdog_regs *wdog_regs;
+
+void EFIAPI efi_reset_system(enum efi_reset_type reset_type,
+			     efi_status_t reset_status,
+			     unsigned long data_size, void *reset_data)
+{
+	u32 val;
+
+	if (reset_type == EFI_RESET_COLD ||
+	    reset_type == EFI_RESET_WARM ||
+	    reset_type == EFI_RESET_PLATFORM_SPECIFIC) {
+		bcm283x_reset_cpu(wdog_regs, 0);
+	} else if (reset_type == EFI_RESET_SHUTDOWN) {
+		/*
+		 * We set the watchdog hard reset bit here to distinguish this reset
+		 * from the normal (full) reset. bootcode.bin will not reboot after a
+		 * hard reset.
+		 */
+		val = readl(&wdog_regs->rsts);
+		val |= BCM2835_WDOG_PASSWORD;
+		val |= BCM2835_WDOG_RSTS_RASPBERRYPI_HALT;
+		writel(val, &wdog_regs->rsts);
+		bcm283x_reset_cpu(wdog_regs, 0);
+	}
+
+	while (1) { }
+}
-- 
2.53.0

