Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2034C606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TfxV39x6;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yysCovuM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0006460663;
	Sat, 19 Dec 2026 09:44:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6VJIbtKwFFQ3; Sat, 19 Dec 2026 09:44:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF14060681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673452;
	b=K0XYhflqU1Rc9xuBYaJzkCuUEb8V5V31p5Nvmh5DOZvy/dzMTdRa8oYNAKLyYsWf802L
	 8Yy0v5ShhoipBP9hXrquqC08onpMvG8n0WYuD/VDLp4OA7KL6QcxGH41hhNn2ySLn402B
	 HDpOzIi8oCnmYeFobm9uEjjBEvMWWmXWLGPwcD5WObK6GZV0EuC/Yy1JCaclQsPG7D3P0
	 9p37sSC1SOtNb3mE/zPMsLqgWk0uBXpCs76gVu4qNNhzPlGCD+7U5wdRBTlRx5SdXTA4o
	 kFZbqJhzodNA6kjhnYeWMLJuCFlD2/mljvMsX6wSW8HpNpoQDzMujeR6oXdJZ8ITsBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SaGHRhLkH3lmoRiZfNzylMyDhcaUppJALheAhhPygWc=;
	b=X1+lGVuBanQ7ypHRbb8EdZ1XHfZerGbPvnFQx5wKiEoAASMvcInoo8F1/DUb0cboS1eh
	 BYbBVOePIbJRYzQkvJBltvKUwPnD6RgIs7lCRh24WTi2Lii3p6ZcuZCnieF0IN8224yKN
	 sK2RNWVxEtSj2AEdV4lnb03t4qksaa2TKcj4Dt3ebHDz/YIrt6ylHobuaR+w6enfuErMB
	 EV0h/9JXdsA9KI6cemGIT9Ngkj/r/Tyv428b2SS4AtovAkCV+SSj7/yAj5oYdJSHpFMov
	 DXFj96GqaT1Q0XiIEM9cuuuTCIyrfXCbsrCWfePS6ohE+8l/N/JZDtjseG0h/R8cf1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673452;
	bh=SaGHRhLkH3lmoRiZfNzylMyDhcaUppJALheAhhPygWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TfxV39x6Sm4lhd0+PpLI+/WSepRuxDkPiY5ye0fQ6Q9TDMj6hPunizWF/NdcqTIJZ
	 K7edE7FG/Cd04gMWq2X6BNePLQhaCJUDwbhdHvpCq1KQeg0chlRLnMNAaPLEbw9z1M
	 6yw7YDRUTLm46RCKYVwrptgJlRNC6H4jsv8tQMpewn1PbuT18lfUMCRjwcHXV208GR
	 8bARTQcOoaf5YMoPGemVlK/dsX9jD/2foGnGSZVnL8IydFZslST1dRTaBN9bxO2mit
	 NmnRnkyQAiMqlbGwDwMx+J8Ry7Ni5KFOZoAkBDagGwzGGGMhJvVP46CF6M1YAQahEj
	 UE5hgYiaJE2Kw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF14060681;
	Sat, 19 Dec 2026 09:44:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 03ECC1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DE35182288
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5rtyLmFioAyJ for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:44:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 95BF1822FB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=yysCovuM
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 95BF1822FB
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:08 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso934735e9.3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673447; x=1798278247;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SaGHRhLkH3lmoRiZfNzylMyDhcaUppJALheAhhPygWc=;
 b=yysCovuMuH481fgFUPaoz61msgL9JJczSo6dGfFpFDVoHrkiX42o4K8unvervr+5Oj
 vertz6v1pB+23/QKQtNzNVV+DHVTMVc9+hW02ZOrCpkuMaJC/PTDL3OabiQZ3pcjZID6
 AUgeK0OrQ3GKIsICab/VBucz5PgBCtxMknhyzNSRgT1CRKCj7MAOfod7z2xqAb8UmxVY
 4CEaRhkm/mJaLMUg/rytBrwP7gqDRaqyYeQmhCZlaneA8kSdYnOPArbe1TrNlX+/Gwhx
 AUwNQ2cO1UOCKlBzRPq65RiuDN21LrrhkbwhebDohqbA9LlxtIzUdruTgSrQJA9J+DSE
 /gNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673447; x=1798278247;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SaGHRhLkH3lmoRiZfNzylMyDhcaUppJALheAhhPygWc=;
 b=McixWWM37K7t001EaK+PeDp2nJ7Zw7kFNt1LGYC9YFgHhlkfOd0udwIcM6r1sT/zeY
 k3eUqJycNNZGnbvSZKo2h15EXdoo0MeecTlplj5EIUnUeX2sE9rWHyJRWwRijopyiHe+
 cAUiwltTCky9ysybBHVOQxyfpOchz8ltV+94E2FAYQtZs0Uul0MNF+sLKJ5Kyg5tIX4u
 EDm0F3v2PI5OO6EEh+k3XExRnr7knAAkSuHvuTasWJhycOBcj4XBGh0E1hXlXklapI72
 lKs5e4JwM81jLxSJE8zORgIGtwmfrkbZSDRbtHcazOSIyuFbUiHvHlU3GuSYI8lrUFaO
 4/Bw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhCc6l3Ii34vEiCoDb0itq6ryrJ5ZXyt3n1BuVLBEjhnmpL4sc9Txa3M1uESLyDTjUptTwauY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEVHZHIaQqpuk0k21TWIpe4cs2NiwjhJ607hFuchkh0DcbpfssH
 ag0cLRyhPtyOgId9Re1w/2HG/bVRU9739UK3eKTWurEPkjKmH20bAyTX17xRc9nm9w3iejQlss5
 hXIYvBhA=
X-Gm-Gg: AZFdTZcOKIb5UDCY54JOV7z1D6YMXGcCcjQC2CseqlxcmSYyRjJ2/8Bm+btQ78/5iCT
 jw253RHNqbyjc+Y+JgWJ+LoUx+ZoX8dOQwEnTxf7+eK4REoE/9BMf92+8UuVPiIh9CLC/PjbY16
 izEeZCert++xNAPPF63ERsl/LJbxs3MyLiUYH0N/sXoziamwKpGYMAyu99Qk5/FVfv9IfX47ALF
 qasyBo+CmZLBQCHNqSzifnKnOwl/xtbGAKwh2vMqHwuiyfv6PqS3aaW4SRowNF3YcQahwfeGg26
 CB9zBnQ4zu8bpR8w1k1F1F9+7Emx/RKVVxrAEEDGnDSUbA2fv6XnMqZzhJ672BTiOqwQnAZdqfj
 v9TbNnNtUghH6bqguVxinD4ajN+c+XF3b8fjyVj86I5GyGyZm+s97oef7xYEKjKa0vGZbwvFHbG
 BeMiu72OjlDlio7Td2qnLjTl920Nb7mrsg4PhmIOqI54dIXwTRSoGW07FRsDIKZar5A2l9533tB
 bJjSiM0GeAmltIYRje7QOZ4papRgBJ7ykv3gEY8v3k+x+lPajNUN4uTmVkxCGgDrFet1SC23518
 MbXIf+SQzFZq7eQLHd+32g4iD5whczWAhWTN/qaNfHcNhsRrS9BBJvjN0KP3wPIdCyEWDY5da8/
 BFV4B+hsg1x4dGgBYugxxvoigEr3bonfwbvPsIAoAdFwzL2aUk2yCVAmqa0NK2qRtpKZrNCxicQ
 geAAU+RGk52Xf+6SSL00soULxjZ2OJoAEVuuQ+NvOFG9GlbjDngNUcdS11KrjIGEmZrAIR3OcTA
 cs8CYvGZllyWr6BjY7TrIO6r9k8ZB4C/awVxcyPzzF6RqrKsqTO6IKaJpIbcFtSirPqKNUzAchZ
 HrIqS/cKw//31quQ8Osr1yY+i5U8L4fTEvuhAP97zkD3+r3jQSEJKgKWGMCzFKo63Mg9U1RqjrC
 TNdtK1qJkE0m5+6h+WXQRpIzyd/bykZsGv1v1UMbVDMRJZJw6iYbV6hZwRPt4+Z8qXtuUL7VZ/L
 g3gDfkHgI2Kg==
X-Received: by 2002:a05:600c:5397:b0:4bd:909e:e98b with SMTP id
 5b1f17b1804b1-4bdb257406fmr18588115e9.30.1797673446766; 
 Sat, 19 Dec 2026 01:44:06 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.44.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:44:06 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 20/22] efi_loader: Remove the EFI runtime section annotations
Date: Sat, 19 Dec 2026 11:41:05 +0200
Message-ID: <20261219094219.1582403-21-ilias.apalodimas@linaro.org>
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

We now moved all the runtime code in its own lib/efi_loader/runtime.
The remaining annotations in U-Boot proper and the linker script
sections are no longer needed so remove them and describe the runtime
directory in the documentation.

The only exception is the sandbox which resets via the host but we never
reach runtime with it. So efi_reset_system() stays in U-Boot proper
and overrides the weak default of the runtime.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/cpu/armv8/u-boot.lds         |  5 ---
 arch/arm/cpu/u-boot.lds               |  5 ---
 arch/arm/mach-renesas/u-boot-rsip.lds |  5 ---
 arch/arm/mach-zynq/u-boot.lds         |  5 ---
 arch/riscv/cpu/u-boot.lds             |  5 ---
 arch/sandbox/cpu/start.c              |  3 +-
 arch/x86/cpu/u-boot-64.lds            |  5 ---
 arch/x86/cpu/u-boot.lds               |  5 ---
 doc/api/efi.rst                       |  9 +++++
 doc/conf.py                           |  3 --
 include/efi_loader.h                  | 50 ---------------------------
 lib/crc32.c                           | 25 +++++---------
 lib/u16_string.c                      |  5 ++-
 test/boot/bootflow.c                  |  2 +-
 14 files changed, 22 insertions(+), 110 deletions(-)

diff --git a/arch/arm/cpu/armv8/u-boot.lds b/arch/arm/cpu/armv8/u-boot.lds
index 60142d94ba8b..cbc1996696df 100644
--- a/arch/arm/cpu/armv8/u-boot.lds
+++ b/arch/arm/cpu/armv8/u-boot.lds
@@ -30,11 +30,8 @@ SECTIONS
 	/* This needs to come before *(.text*) */
 	.efi_runtime : {
                 __efi_runtime_start = .;
-		*(.text.efi_runtime*)
 		*(.efi_rt.text*)
-		*(.rodata.efi_runtime*)
 		*(.efi_rt.rodata*)
-		*(.data.efi_runtime*)
 		*(.efi_rt.data*)
 		*(.efi_rt.*)
                 __efi_runtime_stop = .;
@@ -112,8 +109,6 @@ SECTIONS
 #endif
 	.efi_runtime_rel : {
                 __efi_runtime_rel_start = .;
-		*(.rel*.efi_runtime)
-		*(.rel*.efi_runtime.*)
 		*(.rel*.efi_rt*)
                 __efi_runtime_rel_stop = .;
 	}
diff --git a/arch/arm/cpu/u-boot.lds b/arch/arm/cpu/u-boot.lds
index 5b321894e3da..6435f8a53552 100644
--- a/arch/arm/cpu/u-boot.lds
+++ b/arch/arm/cpu/u-boot.lds
@@ -45,11 +45,8 @@ SECTIONS
 	/* This needs to come before *(.text*) */
 	.efi_runtime : {
 		__efi_runtime_start = .;
-		*(.text.efi_runtime*)
 		*(.efi_rt.text*)
-		*(.rodata.efi_runtime*)
 		*(.efi_rt.rodata*)
-		*(.data.efi_runtime*)
 		*(.efi_rt.data*)
 		*(.efi_rt.*)
 		__efi_runtime_stop = .;
@@ -152,8 +149,6 @@ SECTIONS
 
 	.efi_runtime_rel : {
 		__efi_runtime_rel_start = .;
-		*(.rel*.efi_runtime)
-		*(.rel*.efi_runtime.*)
 		*(.rel*.efi_rt*)
 		__efi_runtime_rel_stop = .;
 	}
diff --git a/arch/arm/mach-renesas/u-boot-rsip.lds b/arch/arm/mach-renesas/u-boot-rsip.lds
index 2194886348a3..e97500761938 100644
--- a/arch/arm/mach-renesas/u-boot-rsip.lds
+++ b/arch/arm/mach-renesas/u-boot-rsip.lds
@@ -45,11 +45,8 @@ SECTIONS
 	/* This needs to come before *(.text*) */
 	.efi_runtime : {
 		__efi_runtime_start = .;
-		*(.text.efi_runtime*)
 		*(.efi_rt.text*)
-		*(.rodata.efi_runtime*)
 		*(.efi_rt.rodata*)
-		*(.data.efi_runtime*)
 		*(.efi_rt.data*)
 		*(.efi_rt.*)
 		__efi_runtime_stop = .;
@@ -154,8 +151,6 @@ SECTIONS
 
 	.efi_runtime_rel : {
 		__efi_runtime_rel_start = .;
-		*(.rel*.efi_runtime)
-		*(.rel*.efi_runtime.*)
 		*(.rel*.efi_rt*)
 		__efi_runtime_rel_stop = .;
 	}
diff --git a/arch/arm/mach-zynq/u-boot.lds b/arch/arm/mach-zynq/u-boot.lds
index 99000d84057c..50525f155f99 100644
--- a/arch/arm/mach-zynq/u-boot.lds
+++ b/arch/arm/mach-zynq/u-boot.lds
@@ -24,11 +24,8 @@ SECTIONS
 	/* This needs to come before *(.text*) */
 	.efi_runtime : {
 		__efi_runtime_start = .;
-		*(.text.efi_runtime*)
 		*(.efi_rt.text*)
-		*(.rodata.efi_runtime*)
 		*(.efi_rt.rodata*)
-		*(.data.efi_runtime*)
 		*(.efi_rt.data*)
 		*(.efi_rt.*)
 		__efi_runtime_stop = .;
@@ -58,8 +55,6 @@ SECTIONS
 
 	.efi_runtime_rel : {
 		__efi_runtime_rel_start = .;
-		*(.rel*.efi_runtime)
-		*(.rel*.efi_runtime.*)
 		*(.rel*.efi_rt*)
 		__efi_runtime_rel_stop = .;
 	}
diff --git a/arch/riscv/cpu/u-boot.lds b/arch/riscv/cpu/u-boot.lds
index 4e5ccb79a571..cdad5c609758 100644
--- a/arch/riscv/cpu/u-boot.lds
+++ b/arch/riscv/cpu/u-boot.lds
@@ -18,11 +18,8 @@ SECTIONS
 	/* This needs to come before *(.text*) */
 	.efi_runtime : {
 		__efi_runtime_start = .;
-		*(.text.efi_runtime*)
 		*(.efi_rt.text*)
-		*(.rodata.efi_runtime*)
 		*(.efi_rt.rodata*)
-		*(.data.efi_runtime*)
 		*(.efi_rt.data*)
 		*(.efi_rt.*)
 		__efi_runtime_stop = .;
@@ -57,8 +54,6 @@ SECTIONS
 
 	.efi_runtime_rel : {
 		__efi_runtime_rel_start = .;
-		*(.rel*.efi_runtime)
-		*(.rel*.efi_runtime.*)
 		*(.rel*.efi_rt*)
 		__efi_runtime_rel_stop = .;
 	}
diff --git a/arch/sandbox/cpu/start.c b/arch/sandbox/cpu/start.c
index 2940768cd1c3..fc8e38467f5f 100644
--- a/arch/sandbox/cpu/start.c
+++ b/arch/sandbox/cpu/start.c
@@ -469,7 +469,8 @@ void state_show(struct sandbox_state *state)
 	printf("\n");
 }
 
-void __efi_runtime EFIAPI efi_reset_system(
+/* Resets through the host, so it is not part of the EFI runtime */
+void EFIAPI efi_reset_system(
 		enum efi_reset_type reset_type,
 		efi_status_t reset_status,
 		unsigned long data_size, void *reset_data)
diff --git a/arch/x86/cpu/u-boot-64.lds b/arch/x86/cpu/u-boot-64.lds
index fe64c54e407c..27c7e229f44c 100644
--- a/arch/x86/cpu/u-boot-64.lds
+++ b/arch/x86/cpu/u-boot-64.lds
@@ -23,11 +23,8 @@ SECTIONS
 	}
 
 	.efi_runtime : {
-		*(.text.efi_runtime*)
 		*(.efi_rt.text*)
-		*(.rodata.efi_runtime*)
 		*(.efi_rt.rodata*)
-		*(.data.efi_runtime*)
 		*(.efi_rt.data*)
 		*(.efi_rt.*)
 	}
@@ -66,8 +63,6 @@ SECTIONS
 	}
 
 	.efi_runtime_rel : {
-		*(.rel*.efi_runtime)
-		*(.rel*.efi_runtime.*)
 		*(.rel*.efi_rt*)
 	}
 
diff --git a/arch/x86/cpu/u-boot.lds b/arch/x86/cpu/u-boot.lds
index c06cd8eae990..cf818c4df51d 100644
--- a/arch/x86/cpu/u-boot.lds
+++ b/arch/x86/cpu/u-boot.lds
@@ -21,11 +21,8 @@ SECTIONS
 	}
 
 	.efi_runtime : {
-		*(.text.efi_runtime*)
 		*(.efi_rt.text*)
-		*(.rodata.efi_runtime*)
 		*(.efi_rt.rodata*)
-		*(.data.efi_runtime*)
 		*(.efi_rt.data*)
 		*(.efi_rt.*)
 	}
@@ -66,8 +63,6 @@ SECTIONS
 	}
 
 	.efi_runtime_rel : {
-		*(.rel*.efi_runtime)
-		*(.rel*.efi_runtime.*)
 		*(.rel*.efi_rt*)
 	}
 
diff --git a/doc/api/efi.rst b/doc/api/efi.rst
index ba8166b9ec25..b57d1e754294 100644
--- a/doc/api/efi.rst
+++ b/doc/api/efi.rst
@@ -87,6 +87,15 @@ SetWatchdogTimer service
 Runtime services
 ----------------
 
+Everything that must remain available after ExitBootServices() lives in
+lib/efi_loader/runtime. The directory is compiled as position independent
+code and partially linked into a single object whose allocatable sections are
+prefixed with ``.efi_rt``. The linker scripts place these sections in the EFI
+runtime region, so functions and variables there need no annotation. Code in
+that directory must not call into U-Boot proper; helpers that both need, such
+as crc32(), are built a second time from the same source for the runtime and
+made local to the runtime object.
+
 .. kernel-doc:: lib/efi_loader/efi_runtime.c
    :internal:
 .. kernel-doc:: lib/efi_loader/runtime/efi_runtime.c
diff --git a/doc/conf.py b/doc/conf.py
index 0d56e4f7c3c6..f8ce491339c5 100644
--- a/doc/conf.py
+++ b/doc/conf.py
@@ -109,9 +109,6 @@ if major >= 3:
             # include/efi.h
             "EFIAPI",
 
-            # include/efi_loader.h
-            "__efi_runtime",
-
             # include/linux/memblock.h:
             "__init_memblock",
             "__meminit",
diff --git a/include/efi_loader.h b/include/efi_loader.h
index 83b6d85ed2b6..541798f64f91 100644
--- a/include/efi_loader.h
+++ b/include/efi_loader.h
@@ -22,52 +22,6 @@ struct bootflow;
 
 #if CONFIG_IS_ENABLED(EFI_LOADER)
 
-/**
- * __efi_runtime_data - declares a non-const variable for EFI runtime section
- *
- * This macro indicates that a variable is non-const and should go into the
- * EFI runtime section, and thus still be available when the OS is running.
- *
- * Only use on variables not declared const.
- *
- * Example:
- *
- * ::
- *
- *   static __efi_runtime_data my_computed_table[256];
- */
-#define __efi_runtime_data __section(".data.efi_runtime")
-
-/**
- * __efi_runtime_rodata - declares a read-only variable for EFI runtime section
- *
- * This macro indicates that a variable is read-only (const) and should go into
- * the EFI runtime section, and thus still be available when the OS is running.
- *
- * Only use on variables also declared const.
- *
- * Example:
- *
- * ::
- *
- *   static const __efi_runtime_rodata my_const_table[] = { 1, 2, 3 };
- */
-#define __efi_runtime_rodata __section(".rodata.efi_runtime")
-
-/**
- * __efi_runtime - declares a function for EFI runtime section
- *
- * This macro indicates that a function should go into the EFI runtime section,
- * and thus still be available when the OS is running.
- *
- * Example:
- *
- * ::
- *
- *   static __efi_runtime compute_my_table(void);
- */
-#define __efi_runtime __section(".text.efi_runtime")
-
 /*
  * Call this with mmio_ptr as the _pointer_ to a pointer to an MMIO region
  * to make it available at runtime
@@ -92,10 +46,6 @@ efi_status_t efi_launch_capsules(void);
 
 #else /* CONFIG_IS_ENABLED(EFI_LOADER) */
 
-/* Without CONFIG_EFI_LOADER we don't have a runtime section, stub it out */
-#define __efi_runtime_data
-#define __efi_runtime_rodata
-#define __efi_runtime
 static inline efi_status_t efi_add_runtime_mmio(void *mmio_ptr, u64 len)
 {
 	return EFI_SUCCESS;
diff --git a/lib/crc32.c b/lib/crc32.c
index 1d3d7d9c277a..2ebd29c99ed9 100644
--- a/lib/crc32.c
+++ b/lib/crc32.c
@@ -8,26 +8,17 @@
  * For conditions of distribution and use, see copyright notice in zlib.h
  */
 
-#ifndef USE_HOSTCC
-#include <efi_loader.h>
-#endif
 #include <compiler.h>
 #include <u-boot/crc.h>
 #include "u-boot/zlib.h"
 
-#ifdef USE_HOSTCC
-#define __efi_runtime
-#define __efi_runtime_data
-#define __efi_runtime_rodata
-#endif
-
 #define tole(x) cpu_to_le32(x)
 
 #ifdef CONFIG_DYNAMIC_CRC_TABLE
 
-static int __efi_runtime_data crc_table_empty = 1;
-static uint32_t __efi_runtime_data crc_table[256];
-static void __efi_runtime make_crc_table OF((void));
+static int crc_table_empty = 1;
+static uint32_t crc_table[256];
+static void make_crc_table OF((void));
 
 /*
   Generate a table for a byte-wise 32-bit CRC calculation on the polynomial:
@@ -53,13 +44,13 @@ static void __efi_runtime make_crc_table OF((void));
   the information needed to generate CRC's on data a byte at a time for all
   combinations of CRC register values and incoming bytes.
 */
-static void __efi_runtime make_crc_table(void)
+static void make_crc_table(void)
 {
   uint32_t c;
   int n, k;
   uLong poly;		/* polynomial exclusive-or pattern */
   /* terms of polynomial defining this crc (except x^32): */
-  static Byte __efi_runtime_data p[] = {
+  static Byte p[] = {
 		0, 1, 2, 4, 5, 7, 8, 10, 11, 12, 16, 22, 23, 26};
 
   /* make exclusive-or pattern from polynomial (0xedb88320L) */
@@ -81,7 +72,7 @@ static void __efi_runtime make_crc_table(void)
  * Table of CRC-32's of all single-byte values (made by make_crc_table)
  */
 
-static const uint32_t __efi_runtime_rodata crc_table[256] = {
+static const uint32_t crc_table[256] = {
 tole(0x00000000L), tole(0x77073096L), tole(0xee0e612cL), tole(0x990951baL),
 tole(0x076dc419L), tole(0x706af48fL), tole(0xe963a535L), tole(0x9e6495a3L),
 tole(0x0edb8832L), tole(0x79dcb8a4L), tole(0xe0d5e91eL), tole(0x97d2d988L),
@@ -174,7 +165,7 @@ const uint32_t * ZEXPORT get_crc_table()
 /* No ones complement version. JFFS2 (and other things ?)
  * don't use ones compliment in their CRC calculations.
  */
-uint32_t __efi_runtime crc32_no_comp(uint32_t crc, const Bytef *buf, uInt len)
+uint32_t crc32_no_comp(uint32_t crc, const Bytef *buf, uInt len)
 {
 #ifdef CONFIG_ARM64_CRC32
     crc = cpu_to_le32(crc);
@@ -223,7 +214,7 @@ uint32_t __efi_runtime crc32_no_comp(uint32_t crc, const Bytef *buf, uInt len)
 }
 #undef DO_CRC
 
-uint32_t __efi_runtime crc32(uint32_t crc, const Bytef *p, uInt len)
+uint32_t crc32(uint32_t crc, const Bytef *p, uInt len)
 {
      return crc32_no_comp(crc ^ 0xffffffffL, p, len) ^ 0xffffffffL;
 }
diff --git a/lib/u16_string.c b/lib/u16_string.c
index 9e1efcba5647..a037e5c95b4d 100644
--- a/lib/u16_string.c
+++ b/lib/u16_string.c
@@ -8,7 +8,6 @@
  */
 
 #include <charset.h>
-#include <efi_loader.h>
 
 /*
  * u16_strncmp() - compare two u16 string
@@ -22,7 +21,7 @@
  *		> 0 if the first different u16 in s1 is greater than the
  *		corresponding u16 in s2
  */
-int __efi_runtime u16_strncmp(const u16 *s1, const u16 *s2, size_t n)
+int u16_strncmp(const u16 *s1, const u16 *s2, size_t n)
 {
 	int ret = 0;
 
@@ -35,7 +34,7 @@ int __efi_runtime u16_strncmp(const u16 *s1, const u16 *s2, size_t n)
 	return ret;
 }
 
-size_t __efi_runtime u16_strnlen(const u16 *in, size_t count)
+size_t u16_strnlen(const u16 *in, size_t count)
 {
 	size_t i;
 	for (i = 0; count-- && in[i]; i++);
diff --git a/test/boot/bootflow.c b/test/boot/bootflow.c
index 2278453ca4dd..e6eca5ee34f6 100644
--- a/test/boot/bootflow.c
+++ b/test/boot/bootflow.c
@@ -39,7 +39,7 @@ extern U_BOOT_DRIVER(bootmeth_rauc);
 extern U_BOOT_DRIVER(bootmeth_2script);
 
 /* Use this as the vendor for EFI to tell the app to exit boot services */
-static u16 __efi_runtime_data test_vendor[] = u"U-Boot testing";
+static u16 test_vendor[] = u"U-Boot testing";
 
 /*
  * How the BLS entry written to the mmc1 image by setup_extlinux_bls_image()
-- 
2.53.0

