Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D2C606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QCWEpd2K;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VZwFO+p2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B88641081;
	Sat, 19 Dec 2026 09:43:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7dbRyzK7SlBH; Sat, 19 Dec 2026 09:43:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 29DB3411D1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673384;
	b=j6yzObYlJK3v0g9dDMPjcPDX3GxBdexU/Asy/0wOJvL0nvONx3h5zwqrB660M20UQa+D
	 77SSckJ+54+Ex6+zFp6JEjPY5OxPR+b1u9phbyvmj7IiLaCQdy6KmYnbu40M2uVI+9lOj
	 xBpQhTd5AhdkXVaPdNwZooS/apkWuw4lumfDSo5/lvcZitrLenwaloT2264V3HOwF5yct
	 oyoL0l9rqzeuGSUrif0K87zp6+WA4hiYJzlJsDwl6eevt/Cybt9Df90n1Isp1+x9AFgxP
	 45fGPT0f90/BrI3YkL9pHgnZfbiK2Mr343POU9/X264ql8oWWZ29TbzNs57cbSHYkqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673384;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1RJj2KM8L5/iX4m+cKx9HGIM2MEg56K7VVrDb0jwA1A=;
	b=UYGJPIdwt3IzZsR8SMiKAORRwL4fzKHRCiReOoF04u7OALKRygZ9CeGtSoBL3vH85Xip
	 AhXmObR7TJ3FbG+Fqx/OUaEA5HxH2tikK6WqVNDYLJlYwVROKprAUfoCBLRErqY9Itd43
	 ZfsVnqt2BMOGjg7r5yp/LF2UfOg192OySuaLGy4zVnjawoBoqxVAHXCyKwIEFZ0OXXktG
	 VqeoSV0EM/ZFSua78JEn1iJH+MjP9XEjn3gX3WNDY/TtekVUkLj0a1jrJKyCWizDOJ0KO
	 besoK1vzOz+WIHqHLuVPknhVdOkp2N1w2twtICHfO9xmBUscB5FXVjJX+hkypmdPFnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673384;
	bh=1RJj2KM8L5/iX4m+cKx9HGIM2MEg56K7VVrDb0jwA1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QCWEpd2KZRwQ4ndqml/E90jcwiDKTobqvbljyrNrtuhN0KHF56unhttISHatoSIAq
	 3hXkTCgVoOlE6Y56MNO9fmKSZ1skaGbl2kjIHXnI2Q4F/2bNlFbwJDbdwuaqHhu65C
	 6IPAOKYi2kQiHQSFBe5v9HN9lcwgz8C3b1aeE9fQ+TwN7XU6X7eD+dDTmvPm9wNpo5
	 BFopM4540p7yUsiftRbPJEGsegFzCf1vbNyzTfJabA2U7gyootcsosNyNxnnJW+POS
	 9rSOvPeyBjgGusDxYDDeXhwQvTVcShxKKgmPjCcxPB6x3gEdDDw7AaAT7DdXfsVLeA
	 9UexMvSc1GR7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29DB3411D1;
	Sat, 19 Dec 2026 09:43:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C964C6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7EB776068A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rc0_NBKBCnKB for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55D5060663
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=VZwFO+p2
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55D5060663
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:00 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ed55f28ac3so877232f8f.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673379; x=1798278179;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1RJj2KM8L5/iX4m+cKx9HGIM2MEg56K7VVrDb0jwA1A=;
 b=VZwFO+p2ZqXp+tTnyFiRO0MJb1b4QyfBLWeeerdmR0KsfGh9z9oIRQtm8+og/xtTC1
 HSNu0KVmVqnDnnr3zpbFLmd189Y480OMC2NkzF6MzA4Dijbmy0PHGaiHit0dEnx821dd
 YI+/IilHU8p+xA0p5okNbdw2g8gR+ijCIxeGmxS9bVj/bbgyT6o8ZLmF41nkvlStXLw1
 JnF4Xu3+DnWVPVctQLk50JdnN1VBDGGhSzX1hyilSowm75knEkjD0uM6AzgVosadp/lz
 duLOMNuE69CZA7fQpacsrXcgCL6/tBtrdajoo1rFkjSnPIsxwRRcx1gIPeFd3rDFfUgS
 /C6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673379; x=1798278179;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1RJj2KM8L5/iX4m+cKx9HGIM2MEg56K7VVrDb0jwA1A=;
 b=BLwLCt7eFX5frLGY88FwwKtI0xf9kLahPwS0E9DYR/bJjJtW4X4HNbGF+am4fAQCME
 rkYuWBuOpjJa+LwOIlI5m5jg25UneL2zOcjvQbmqMyiPzCzg6K6Amm9S+SbLpY1obVqb
 dKYnYSzmxG6RQhYpP4CTkhDrSa92GrFKeX1IU1Pob+2POqXRB+O6hQ6KFnkvzzKdbTop
 sRjxaNUoRph18Q3AqPba6tiU0bnULyfmCJmtX0GjFKbiGcmPqQeCuYIHkpzFUAkRB8kw
 m2EjjrCbhdO9rw/voH+a7/Y51Xio3r6hC/sIZeBblJUi7VyV5MOPhyRJ4SpxYEBqwB8L
 LLjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFdBy+j+SJ4N/oaDDZb4nbK537pBIsJbhijfgq7X0HKHUzFes+IylVbVYSwLpUGEBs7YDmToDI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFWmr9w4uaeQGITzuNzVQAAr0BsQJwj+H6Y/fOnGRXInOL1cyjA
 1B7K0/SsDw/HEEHKB2BbqbmU8SzR92EGC3ZGxVvDLkce5+yvhR2FqjGM81F8Sl2gaGU=
X-Gm-Gg: AZFdTZcyUNMgZHoaqfONaKcPZ9N+ghAOPAELqaRuTHdnz+Aa9mqdPA1BLxgRYNiNk7X
 QuUbXqpFDXk8irOl9q+3uXXaKs7hePqv3je/SO9ohlFIddESpNNdxM9xB556N5wd0tecT1ZMxaf
 YWxIxLMHXT1YBc0nHwDGR4vMxT0sAT+kDFxJFoYnlhgLj0TzJ5UpcSEaqYNPd2X4zuMZPaK0onL
 ltVNg0Wff3mwUnKlhESr1hya8UXgF7jUYKEwvUfuXDd3DiuX0iP/e3RbM49OW2B6vsBUb9ZKIyD
 HtuWJpzLJJKeupp3q8Bj8ftMbYMkZMEQuxhKCx3FUqzH8wzMPwSEEEL65Uv6YZkw+5U8iSHbTqN
 9V7NyteEmoxIOPUzlqG53DcthGfM5yp6Xs1EmQaVPQmTyGTA8aUtAjfhCnJQK5d8jjzuKjx10dP
 2rIEMKIMgLushKtNzAo/KjbDy8+wmGdusZeTgbpr19MmO4czBce4rwzmDL5b4YS4inPqNwb+fTY
 61X0AI2E6RbZadgmtwWT7gI0OWtDlop006aXMyKgmRfN+mDKv3dnVKIuKom90q3zXcvKSRhA0DA
 hh1OaffSxkiYmUnKi1GADfzZSb0jaeuPC9mYFCE8YO7i6a1GiBUSuZ4KCGB/UEPoFmzCMYtd+D1
 Ep+dwZ/orFNEYjuhyAHal8uyUIZaL4Hy86sw7KHZsoaQIlORqR3ZorhLMwRUcByMe9u3yCzp/Ee
 Ckxu4lnLEsMo4VixhD5UBfDU9MYBAQRGLkXgZ1lf1B4+Bt3qYJWCVl8+LZrxGNFYX+QnzFswtSr
 ivXe3JYjl3OpO5kb9sxvzViBaYOJ4pmkBD8m5WDvgOFxejfZHVMT5/GgGtm1cTcrSbkrtqN3IDY
 szG3F49ZKU3pbBjfgTa6RnwfMU3fgrR3frV7wSY9F1tAau8OsmhRVHAmYS60Ud+KprCiZyIArkj
 DRkrgLV7LztCaelBEV4L8duSVj5cXYAHy5t9wT9n4j0nRq8K0uBgwk1s88KaBg4cZVwwb8yIOOS
 tY9baRYCWABQ==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e7b4:31e8 with SMTP id
 5b1f17b1804b1-4bdb247cac7mr17973945e9.0.1797673379040; 
 Sat, 19 Dec 2026 01:42:59 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.42.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:42:58 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 03/22] arm: armv8: Move the SMCCC v1.2 call to its own file
Date: Sat, 19 Dec 2026 11:40:48 +0200
Message-ID: <20261219094219.1582403-4-ilias.apalodimas@linaro.org>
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

We are trying to compile the EFI runtime code as a standalone .o.

Split the smmccc functions that EFI runtime needs so we can
compile them from U-Boot proper and the new RT efi .o.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/cpu/armv8/Makefile         |  2 +-
 arch/arm/cpu/armv8/smccc-call-1_2.S | 62 +++++++++++++++++++++++++++++
 arch/arm/cpu/armv8/smccc-call.S     | 51 ------------------------
 3 files changed, 63 insertions(+), 52 deletions(-)
 create mode 100644 arch/arm/cpu/armv8/smccc-call-1_2.S

diff --git a/arch/arm/cpu/armv8/Makefile b/arch/arm/cpu/armv8/Makefile
index 8b236c71501b..050a8063990c 100644
--- a/arch/arm/cpu/armv8/Makefile
+++ b/arch/arm/cpu/armv8/Makefile
@@ -25,7 +25,7 @@ ifndef CONFIG_ARMV8_PSCI
 obj-y	+= fwcall.o
 endif
 obj-y	+= cpu-dt.o
-obj-$(CONFIG_ARM_SMCCC)		+= smccc-call.o
+obj-$(CONFIG_ARM_SMCCC)		+= smccc-call.o smccc-call-1_2.o
 
 ifndef CONFIG_XPL_BUILD
 obj-$(CONFIG_ARMV8_SPIN_TABLE) += spin_table.o spin_table_v8.o
diff --git a/arch/arm/cpu/armv8/smccc-call-1_2.S b/arch/arm/cpu/armv8/smccc-call-1_2.S
new file mode 100644
index 000000000000..09672701a10e
--- /dev/null
+++ b/arch/arm/cpu/armv8/smccc-call-1_2.S
@@ -0,0 +1,62 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) 2015, Linaro Limited
+ * Copyright 2022-2023 Arm Limited and/or its affiliates <open-source-office@arm.com>
+ *
+ * Authors:
+ *   Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>
+ */
+#include <linux/linkage.h>
+#include <linux/arm-smccc.h>
+#include <generated/asm-offsets.h>
+
+#ifdef CONFIG_ARM64
+
+	.macro SMCCC_1_2 instr
+	/* Save `res` and free a GPR that won't be clobbered */
+	stp     x1, x19, [sp, #-16]!
+
+	/* Ensure `args` won't be clobbered while loading regs in next step */
+	mov	x19, x0
+
+	/* Load the registers x0 - x17 from the struct arm_smccc_1_2_regs */
+	ldp	x0, x1, [x19, #ARM_SMCCC_1_2_REGS_X0_OFFS]
+	ldp	x2, x3, [x19, #ARM_SMCCC_1_2_REGS_X2_OFFS]
+	ldp	x4, x5, [x19, #ARM_SMCCC_1_2_REGS_X4_OFFS]
+	ldp	x6, x7, [x19, #ARM_SMCCC_1_2_REGS_X6_OFFS]
+	ldp	x8, x9, [x19, #ARM_SMCCC_1_2_REGS_X8_OFFS]
+	ldp	x10, x11, [x19, #ARM_SMCCC_1_2_REGS_X10_OFFS]
+	ldp	x12, x13, [x19, #ARM_SMCCC_1_2_REGS_X12_OFFS]
+	ldp	x14, x15, [x19, #ARM_SMCCC_1_2_REGS_X14_OFFS]
+	ldp	x16, x17, [x19, #ARM_SMCCC_1_2_REGS_X16_OFFS]
+
+	\instr #0
+
+	/* Load the `res` from the stack */
+	ldr	x19, [sp]
+
+	/* Store the registers x0 - x17 into the result structure */
+	stp	x0, x1, [x19, #ARM_SMCCC_1_2_REGS_X0_OFFS]
+	stp	x2, x3, [x19, #ARM_SMCCC_1_2_REGS_X2_OFFS]
+	stp	x4, x5, [x19, #ARM_SMCCC_1_2_REGS_X4_OFFS]
+	stp	x6, x7, [x19, #ARM_SMCCC_1_2_REGS_X6_OFFS]
+	stp	x8, x9, [x19, #ARM_SMCCC_1_2_REGS_X8_OFFS]
+	stp	x10, x11, [x19, #ARM_SMCCC_1_2_REGS_X10_OFFS]
+	stp	x12, x13, [x19, #ARM_SMCCC_1_2_REGS_X12_OFFS]
+	stp	x14, x15, [x19, #ARM_SMCCC_1_2_REGS_X14_OFFS]
+	stp	x16, x17, [x19, #ARM_SMCCC_1_2_REGS_X16_OFFS]
+
+	/* Restore original x19 */
+	ldp     xzr, x19, [sp], #16
+	ret
+	.endm
+
+/*
+ * void arm_smccc_1_2_smc(const struct arm_smccc_1_2_regs *args,
+ *			  struct arm_smccc_1_2_regs *res);
+ */
+ENTRY(arm_smccc_1_2_smc)
+	SMCCC_1_2 smc
+ENDPROC(arm_smccc_1_2_smc)
+
+#endif
diff --git a/arch/arm/cpu/armv8/smccc-call.S b/arch/arm/cpu/armv8/smccc-call.S
index 93f66d336681..05fcf8ffc70c 100644
--- a/arch/arm/cpu/armv8/smccc-call.S
+++ b/arch/arm/cpu/armv8/smccc-call.S
@@ -49,54 +49,3 @@ ENDPROC(__arm_smccc_smc)
 ENTRY(__arm_smccc_hvc)
 	SMCCC	hvc
 ENDPROC(__arm_smccc_hvc)
-
-#ifdef CONFIG_ARM64
-
-	.macro SMCCC_1_2 instr
-	/* Save `res` and free a GPR that won't be clobbered */
-	stp     x1, x19, [sp, #-16]!
-
-	/* Ensure `args` won't be clobbered while loading regs in next step */
-	mov	x19, x0
-
-	/* Load the registers x0 - x17 from the struct arm_smccc_1_2_regs */
-	ldp	x0, x1, [x19, #ARM_SMCCC_1_2_REGS_X0_OFFS]
-	ldp	x2, x3, [x19, #ARM_SMCCC_1_2_REGS_X2_OFFS]
-	ldp	x4, x5, [x19, #ARM_SMCCC_1_2_REGS_X4_OFFS]
-	ldp	x6, x7, [x19, #ARM_SMCCC_1_2_REGS_X6_OFFS]
-	ldp	x8, x9, [x19, #ARM_SMCCC_1_2_REGS_X8_OFFS]
-	ldp	x10, x11, [x19, #ARM_SMCCC_1_2_REGS_X10_OFFS]
-	ldp	x12, x13, [x19, #ARM_SMCCC_1_2_REGS_X12_OFFS]
-	ldp	x14, x15, [x19, #ARM_SMCCC_1_2_REGS_X14_OFFS]
-	ldp	x16, x17, [x19, #ARM_SMCCC_1_2_REGS_X16_OFFS]
-
-	\instr #0
-
-	/* Load the `res` from the stack */
-	ldr	x19, [sp]
-
-	/* Store the registers x0 - x17 into the result structure */
-	stp	x0, x1, [x19, #ARM_SMCCC_1_2_REGS_X0_OFFS]
-	stp	x2, x3, [x19, #ARM_SMCCC_1_2_REGS_X2_OFFS]
-	stp	x4, x5, [x19, #ARM_SMCCC_1_2_REGS_X4_OFFS]
-	stp	x6, x7, [x19, #ARM_SMCCC_1_2_REGS_X6_OFFS]
-	stp	x8, x9, [x19, #ARM_SMCCC_1_2_REGS_X8_OFFS]
-	stp	x10, x11, [x19, #ARM_SMCCC_1_2_REGS_X10_OFFS]
-	stp	x12, x13, [x19, #ARM_SMCCC_1_2_REGS_X12_OFFS]
-	stp	x14, x15, [x19, #ARM_SMCCC_1_2_REGS_X14_OFFS]
-	stp	x16, x17, [x19, #ARM_SMCCC_1_2_REGS_X16_OFFS]
-
-	/* Restore original x19 */
-	ldp     xzr, x19, [sp], #16
-	ret
-	.endm
-
-/*
- * void arm_smccc_1_2_smc(const struct arm_smccc_1_2_regs *args,
- *			  struct arm_smccc_1_2_regs *res);
- */
-ENTRY(arm_smccc_1_2_smc)
-	SMCCC_1_2 smc
-ENDPROC(arm_smccc_1_2_smc)
-
-#endif
-- 
2.53.0

