Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7BF606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FSXJqibh;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wqsOY0YE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 97804411F7;
	Sat, 19 Dec 2026 09:43:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VYulJQdOqLSE; Sat, 19 Dec 2026 09:43:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3FEC041233
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673425;
	b=Q3VNQsSr8gOtz+JLafDDDB0F6XQSEbA7CXjEkZjUnr2v9SvG1yrGOwULm1lG8U2m8vge
	 fOWSSyUlHBiO3FOh7ESpB2X04N7jx8iZGCwHU6PuvOT6DLezeFHpwz3yISQSfenE7H0PC
	 GBNHY1AcITn0C9wJ4ArJz8ADzDC2IE7yHfaxoSQ0YxBwy0d7zWGMCeSuR8iREW+PQQFOZ
	 o6fJnkDcRCN/ys8FcUnl/jVkJJ/EVlMoy0bsI3jlXV6i5Wid9nZ3oV0ISt/GYgU9cLJgA
	 ikBjjW0pDV3I6RN76LTIG0hVQlPIR1ICxmr+/0IlxctMX4PJ9mBF9BZx7XCihENRT3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=95He+qVWF765f6xe+CpFJVDLtlaHDosvGV4tW9e0YPg=;
	b=rScbi0oqZsfv7DZuoSnjUeot5fi4F8DQo1IgeDOfEVElvmlx2yv2eoU+P3d0VyLDKFmx
	 D9I6h7jFueDFGUvpKndQ6DnGqdtqhJDE8KgR/xjVBS3Knv5Lb5hPRiEaeg4U9D+PFhu5M
	 uuvoOOQ0vZ9tXN4wjQgN0AaWKjsB0Tc9RexfPpVu8jxx7UCOkn6W5uT8UaV/vaHmxqvB7
	 e2JbWOW6ciL4trHv9zjLDvtBBj4fTWeSbAT/APZKuANRVFnoa38+YQNt4rSqI5eon4ZuJ
	 IEHdSqSJLehxV/QagBJxmPDLdwJx0q3N2IB0vtvAE2pHcEpm1QbeITsHqpVIRx/5d8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673425;
	bh=95He+qVWF765f6xe+CpFJVDLtlaHDosvGV4tW9e0YPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FSXJqibh0EtKr4h7GbEb6cFaBlmNAA213IDeX/WZfys31CWsE2HseI0QWaUzYdfX8
	 JjkgqbU26NK5ia9Mj7NiUcIGCDnMuuKyWpbdEHeE9+aHNy1+7MZeuqtwN1o4oaxi+S
	 trvps5Ta2lgAktYQ6x/BHdfl/305PdIXeFcnHGzEwje3EcN+0QOprMhsU6CocwXgE0
	 zdEVOctLCTtLEjgv5FSV7MuuDYqiGkXeqs2BfLbAOSODbUKr5CqGMk72d24IO9H52P
	 LO3Vu27vFxNukcRW6xTAviCOCHXstLgRtiEbEylL2IfItnO/6dOqGwOX2zMugvNvMZ
	 8xktmKgePyz8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3FEC041233;
	Sat, 19 Dec 2026 09:43:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4676FF3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 373D140087
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U7fm5s-StQRS for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0816D400B7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=wqsOY0YE
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0816D400B7
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:40 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso137119f8f.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673419; x=1798278219;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=95He+qVWF765f6xe+CpFJVDLtlaHDosvGV4tW9e0YPg=;
 b=wqsOY0YEgint2fxnlDuXiERVzuFAC9DkONZ1bNGE8v8pCHPMtA8+KafUhptfjQTzbK
 IzhtsYzBrPm3ekJHsbBHcWO7sX8iWlNRsWGx2yy9NaanRvzFP4DXvfpB4Xatkavki0S2
 /wJZY8ONY5AU6TB2E010Yzrlm0ET4wbjydGbKCwxBWL4hp1CFEgYUxpMGIcfDI8VrIws
 bTatJPsqhE/j8wlxlVxnVLRE7v92HwRhy+CxCXD+/Jl1F3PabSp3S9q9QiRCo7VKoZqs
 yiaywblt7drdMz46MMBWsIrAtm4sjyC02vPSJSq2S+yWyht5pV8a5tsYuoqG2YFY8M7V
 tctg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673419; x=1798278219;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=95He+qVWF765f6xe+CpFJVDLtlaHDosvGV4tW9e0YPg=;
 b=YjZpXagQEbAN5K65PTLqFy8pi8g6DRviYDvSX7xgTnj4h0pvKsE6/UTm1gIN6smv/P
 x5fMvy6Qe8rAe+aIxaagSAWO4rSDTVE2OuwbjLIH5GHFVNwshlRv00pzN1i4UtAE7Zsk
 ZDpLweyElEmTh+l8BxBLNVOX0+o2J4hYV+hNt0ohvh5qNzQ1MSSG4uGwZu79a5fE/rH9
 D7idD/5TkG0t9xf5duuQRsjmrESjcARO/uacju5ohzj5zWbywVU/5QxDxAoaDrcMl3/e
 Jq2mqySCTU6hC/S7r5hRudsaQle8GUjfpanaHiA5fBARapdOGff3kgsOCxSdO0QLDNBw
 AsTg==
X-Forwarded-Encrypted: i=1;
 AL+hErHW8xkO5gwLlbvImuD59zVGzPFj1TNfv8AHfCauNbz1ha98yJby6sG14uuwH3f8Pa6OIGblI+Y=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHTSvKhxU/9WQ/dU4j9PzazsQcgCDmNlkf6bzePUtmaNF4bugLY
 klm/fcxtBbORATF2gUF+kfneofqjDhfyMezaYRUSMY0rBFa91yIryVN3KL4JfH5tpMGMapWHxFj
 oQFAm7KQ=
X-Gm-Gg: AZFdTZfliN9bbQmwboKk8qwxrPrsYNqKR9wZ9u2dU3MRMCPD5oFRClCMkj3vHwaS/WY
 xe+WviM3Xr4c7OeQkpVtXlz/Sq1hcV664T2LA+44J0kf22PFt3fIAmx3A51Y3s7qApNdfH2KbIe
 U8YKdqhDTwjsjrU0sfM2A869wL8fT9h1lGxEZwVo578b02CZx3iasbYlgJV2xXvn6mhtVEE3YVp
 9IaYlmNbZZCHX2h1lWAijQ4m4Bw0lTF3fHO/p2OtJ+vIDc2f+QA64tYdablfnBZ/R+RRy6SQI8K
 KX+3aawxWZUPTeixwHoa5bhW3SBqRuvdLzwduSP1VHNNs6CVyJXIZ3wpmvyg8xP3q5ZhSWMqR7k
 qmfgBy8d0QqO67+I4zMKgjZAPIabVmEF44aATfYPInhOaL5IriM/1aGvSiOfnIO/WVmfGsZMK0N
 AbA4I7HiTi57BFk22hMz6jtdX9lT+YQhICimfxbEhQfgwM1ruFsmjcw4OjshRp2K8P7CkcMVnDC
 O7m51ExuEww9CF1eCWd42z7hu2goMsfGlcaU+Nqjz9S95WpBCFZRZQU8yHtlV1Fn+udUs3gnSp+
 mrFfBZz/5XufmngqvFoKjnJ6hJCfT6grBq4+AHYUR45s23q7D7NeH6nVONCmPHJjwKMes4YFcLc
 gmHgE7VX6V0zBLroY/A5XdoF5YUI3juyyl1Hwh4SxvrUIC/3xQQJfxM+nanzPkZGh/PnyOAPeBs
 wMOR7AxzPw9Zt8elFsKXNg9Kbs4SjH1QMbFeZVTiMTOKfn5DTvVOkQjPWfcBc9Gw7JDjktnqVZD
 rkO4UwpLfeL9moqLS/OHmg+53+8qHrIKM8IF++BsmQXZzd+33HN5M7QvaaZdzaDkxaEZAe21kEI
 u/WP4v1XrCB9fD0IxYO+Kt6F36AAihi9zQ9Ykvpu0EJt8c8+rQM0A1436+k6M0zUTk3DIcfE8/d
 PvqdtKpo+j2COWKd7Dlb/uEUwd2/+/eM+A+qO3+SASCXMyMYc1JuVTaLcbnZySHMyXn42KaUaC5
 FRpL85Gp0wNQ==
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id
 ffacd0b85a97d-4eee3c8d27amr1931418f8f.29.1797673418941; 
 Sat, 19 Dec 2026 01:43:38 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:38 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 13/22] efi_loader: Move the PSCI implementation of
 ResetSystem()
Date: Sat, 19 Dec 2026 11:40:58 +0200
Message-ID: <20261219094219.1582403-14-ilias.apalodimas@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Continue moving runtime services to their own self contained .o.

Move efi_reset_system() for PSCI to
lib/efi_loader/runtime/efi_reset_psci.c, together with psci_method.

invoke_psci_fn() and the SMCCC calls are used by the PSCI driver as
well and don't need the special annotations anymore.
Keep the implementation in U-Boot proper and compile it a
second time from efi_rt.o

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/cpu/armv7/smccc-call.S         |  4 ----
 arch/arm/cpu/armv8/smccc-call.S         |  4 ----
 drivers/firmware/psci.c                 | 25 +++++---------------
 drivers/firmware/psci_call.c            |  9 +------
 lib/efi_loader/runtime/Makefile         | 18 +++++++++++++-
 lib/efi_loader/runtime/efi_reset_psci.c | 31 +++++++++++++++++++++++++
 6 files changed, 55 insertions(+), 36 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_reset_psci.c

diff --git a/arch/arm/cpu/armv7/smccc-call.S b/arch/arm/cpu/armv7/smccc-call.S
index f70728f2c4af..0d8b59eb6b99 100644
--- a/arch/arm/cpu/armv7/smccc-call.S
+++ b/arch/arm/cpu/armv7/smccc-call.S
@@ -7,10 +7,6 @@
 #include <asm/opcodes-sec.h>
 #include <asm/opcodes-virt.h>
 
-#ifdef CONFIG_EFI_LOADER
-	.section	.text.efi_runtime
-#endif
-
 #define UNWIND(x...)
 	/*
 	 * Wrap c macros in asm macros to delay expansion until after the
diff --git a/arch/arm/cpu/armv8/smccc-call.S b/arch/arm/cpu/armv8/smccc-call.S
index 05fcf8ffc70c..a917209c71ce 100644
--- a/arch/arm/cpu/armv8/smccc-call.S
+++ b/arch/arm/cpu/armv8/smccc-call.S
@@ -10,10 +10,6 @@
 #include <linux/arm-smccc.h>
 #include <generated/asm-offsets.h>
 
-#ifdef CONFIG_EFI_LOADER
-	.section	.text.efi_runtime
-#endif
-
 	.macro SMCCC instr
 	.cfi_startproc
 	\instr	#0
diff --git a/drivers/firmware/psci.c b/drivers/firmware/psci.c
index ca4f431195d0..d1963bb62424 100644
--- a/drivers/firmware/psci.c
+++ b/drivers/firmware/psci.c
@@ -38,9 +38,12 @@
 #define PSCI_FN_NATIVE(version, name)	PSCI_##version##_FN_##name
 #endif
 
-#if CONFIG_IS_ENABLED(EFI_LOADER)
-int __efi_runtime_data psci_method;
-#else
+/*
+ * When the EFI runtime resets via PSCI, psci_method is defined in
+ * lib/efi_loader/runtime/efi_reset_psci.c so it remains available after
+ * ExitBootServices().
+ */
+#if !(CONFIG_IS_ENABLED(EFI_LOADER) && IS_ENABLED(CONFIG_PSCI_RESET))
 int psci_method __section(".data");
 #endif
 
@@ -226,22 +229,6 @@ efi_status_t efi_reset_system_init(void)
 	do_psci_probe();
 	return EFI_SUCCESS;
 }
-
-void __efi_runtime EFIAPI efi_reset_system(enum efi_reset_type reset_type,
-					   efi_status_t reset_status,
-					   unsigned long data_size,
-					   void *reset_data)
-{
-	if (reset_type == EFI_RESET_COLD ||
-	    reset_type == EFI_RESET_WARM ||
-	    reset_type == EFI_RESET_PLATFORM_SPECIFIC) {
-		invoke_psci_fn(PSCI_0_2_FN_SYSTEM_RESET, 0, 0, 0);
-	} else if (reset_type == EFI_RESET_SHUTDOWN) {
-		invoke_psci_fn(PSCI_0_2_FN_SYSTEM_OFF, 0, 0, 0);
-	}
-	while (1)
-		;
-}
 #endif /* IS_ENABLED(CONFIG_EFI_LOADER) && IS_ENABLED(CONFIG_PSCI_RESET) */
 
 #ifdef CONFIG_PSCI_RESET
diff --git a/drivers/firmware/psci_call.c b/drivers/firmware/psci_call.c
index 8c347a24fb41..c803fd2a17fb 100644
--- a/drivers/firmware/psci_call.c
+++ b/drivers/firmware/psci_call.c
@@ -8,22 +8,15 @@
  * Copyright (C) 2015 ARM Limited
  */
 
-#include <efi_loader.h>
 #include <linux/arm-smccc.h>
 #include <linux/psci.h>
 
-unsigned long __efi_runtime invoke_psci_fn
+unsigned long invoke_psci_fn
 		(unsigned long function_id, unsigned long arg0,
 		 unsigned long arg1, unsigned long arg2)
 {
 	struct arm_smccc_res res;
 
-	/*
-	 * In the __efi_runtime we need to avoid the switch statement. In some
-	 * cases the compiler creates lookup tables to implement switch. These
-	 * tables are not correctly relocated when SetVirtualAddressMap is
-	 * called.
-	 */
 	if (psci_method == PSCI_METHOD_SMC)
 		arm_smccc_smc(function_id, arg0, arg1, arg2, 0, 0, 0, 0, &res);
 	else if (psci_method == PSCI_METHOD_HVC)
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index 6e0c0d393bd2..bf6b9374797c 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -15,13 +15,19 @@ rt-y += efi_variable.o
 endif
 rt-$(CONFIG_EFI_DEBUG_SUPPORT) += efi_debug_support.o
 
+# Platform implementations of ResetSystem()
+ifeq ($(CONFIG_ARM_PSCI_FW)$(CONFIG_PSCI_RESET),yy)
+rt-y += efi_reset_psci.o armv8-smccc-call.o firmware-psci_call.o
+endif
+
 # Sources U-Boot proper builds as well, built a second time for the runtime
 rt-y += lib-crc32.o
 rt-y += lib-u16_string.o
 
 # Symbols U-Boot proper defines as well are made local to efi_rt.o, so they
 # do not clash with it
-efi-rt-local := crc32 crc32_no_comp u16_strncmp u16_strnlen
+efi-rt-local := crc32 crc32_no_comp u16_strncmp u16_strnlen invoke_psci_fn \
+		__arm_smccc_smc __arm_smccc_hvc
 
 CFLAGS_efi_boottime.o += \
   -DFW_VERSION="0x$(VERSION)" \
@@ -54,5 +60,15 @@ targets += $(rt-y)
 $(obj)/lib-%.o: $(srctree)/lib/%.c FORCE
 	$(call if_changed_rule,cc_o_c)
 
+# arch/arm/cpu/armv8/<name>.S built with the flags of the runtime as
+# armv8-<name>.o
+$(obj)/armv8-%.o: $(srctree)/arch/arm/cpu/armv8/%.S FORCE
+	$(call if_changed_rule,as_o_S)
+
+# drivers/firmware/<name>.c built with the flags of the runtime as
+# firmware-<name>.o
+$(obj)/firmware-%.o: $(srctree)/drivers/firmware/%.c FORCE
+	$(call if_changed_rule,cc_o_c)
+
 $(obj)/efi_rt.o: $(addprefix $(obj)/,$(rt-y)) FORCE
 	$(call if_changed,efi_rt)
diff --git a/lib/efi_loader/runtime/efi_reset_psci.c b/lib/efi_loader/runtime/efi_reset_psci.c
new file mode 100644
index 000000000000..c4a16cb973fb
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_reset_psci.c
@@ -0,0 +1,31 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * EFI ResetSystem() runtime service via PSCI
+ *
+ * Copyright (C) 2017 Masahiro Yamada <yamada.masahiro@socionext.com>
+ *
+ * Based on drivers/firmware/psci.c from Linux:
+ * Copyright (C) 2015 ARM Limited
+ */
+
+#include <efi_loader.h>
+#include <linux/arm-smccc.h>
+#include <linux/psci.h>
+
+/* Set by the PSCI driver in drivers/firmware/psci.c */
+int psci_method;
+
+void EFIAPI efi_reset_system(enum efi_reset_type reset_type,
+			     efi_status_t reset_status,
+			     unsigned long data_size, void *reset_data)
+{
+	if (reset_type == EFI_RESET_COLD ||
+	    reset_type == EFI_RESET_WARM ||
+	    reset_type == EFI_RESET_PLATFORM_SPECIFIC) {
+		invoke_psci_fn(PSCI_0_2_FN_SYSTEM_RESET, 0, 0, 0);
+	} else if (reset_type == EFI_RESET_SHUTDOWN) {
+		invoke_psci_fn(PSCI_0_2_FN_SYSTEM_OFF, 0, 0, 0);
+	}
+	while (1)
+		;
+}
-- 
2.53.0

