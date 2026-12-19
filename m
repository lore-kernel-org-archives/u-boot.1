Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7863E606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ltmvkbAE;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U2II1T7B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57421606CC;
	Sat, 19 Dec 2026 09:44:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SujXeJesk7fS; Sat, 19 Dec 2026 09:44:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D32560684
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673440;
	b=mTAJFApYML1m30dWGhr5cr2mBfSMjTLRFI/c3yyHfRdCePep9v/IDsaxOGf/ncajSAEA
	 Et1xbxdED6DBcT1uEs4B39FGBMa5p58OzwAVjTXuGxadYiuh904TlWjgt9Tz59p73Mukp
	 3hFdXwwpXoThuMjGnSINKp09Y3jaRSf3yX1AHqn+a4YaGrje0LGIPTrhNdyviF57X+dHG
	 DErxG0SKV/8IRoxwjc02VPz4xEX+WFU/zSIZIE2IqArVSdWAJobwGAicQouUttPrd6cCM
	 TYa3Pmcv6CjSU4VrAyk+AMrE+tpbrOUPHR2TV3pEbvMYk7bbNa2o/1d3cbm+08eXWLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uFvVsW9nogpdG6TZjvdQrKjm97rMr1IddUj15TgiEhM=;
	b=RJIl0X7aZcOp1KCEfY8zadX0qcjUKAiq9qdzYYBreRB2YJbIwSp9Vvs5qePPhBCAKyXB
	 LWJ0JRMlIiDAO3gZXbgU7reikqxxLyz90TvspIVtHY6P8+VlgGySHQj3l4l//bbK5gxqn
	 bgjpQA9u/CWDP4TiR9+YQgzhOzgi3UCLUXKe69b+uSR1BAPKlsS/U9e7UXS1ylgGVWcXa
	 8XlIrx3b9pegcgF7UJh2kYdp1bukC0789r9GgI2GclUV+HFrcqVFJ9w9jWqrsA6ot/lvr
	 JaImecC2HYJMgmDQFqjdEeRGGsmNLanszS6+M/VeDyGUQ0ERRrK+cA5Nmhl7Z2qycGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673440;
	bh=uFvVsW9nogpdG6TZjvdQrKjm97rMr1IddUj15TgiEhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ltmvkbAEsbjm6kNLBCWVNB3iHGrT6neP7lmHcw1okdxeDmRRSCNiBmuVbw/1lJB9v
	 a59Qhc5sBgWZ/IanpXFWFEaz+i9cTCC1tPy7uydzzQk9elZ8sczdAPQYcdGlmK5DEZ
	 38KIjOZ9nORaqdX9m4fO99kByPEqlJTEdVRJTbA+l4W0TBsH7fd3QbfIMtgO5F1HfA
	 KO1X2k07ZvayE5Xq+mTYcaUlNOEK7f1Ze+Ls5t9G/F4g2iGOyRqX6YkydDNKIz7hdm
	 UA835jRvjyL9doAX+4TFDuuRXJC5puIZBp6vQUioAQb61z/nXszjCTG1Rq3p1NsA2G
	 IEwMZ1Zy1D0uQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D32560684;
	Sat, 19 Dec 2026 09:44:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 21E07C6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F3DC400B7
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cHTIYoqW3RdY for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0CAD840063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=U2II1T7B
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0CAD840063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:56 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so23203835e9.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673435; x=1798278235;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uFvVsW9nogpdG6TZjvdQrKjm97rMr1IddUj15TgiEhM=;
 b=U2II1T7BXAIPpw8bXZb8e2FJfDDovBIE49KFdMdpEjJpyOntGRLPzlPg5vfatVq7sp
 YW4BlreJynGZ9Cqo8wBjF3cVPHR0nIIF03aXc1PcEdMsO6uk8dy4uboflGkQjuoek2mZ
 sd5I6uRxSbkeOChkJj3pvWQDFUjD/TC+sxFbUBYiW+CwQK0YSNnswM3o9cC8ml/wYmpG
 YVPm69kmamWwe+Xa5uglHTdLQDoF6bG39+LYIlxRuGsdQ+kfTWL9MIJjwa4b7gf7DoUL
 GNEuQU4CMrSgBdzwaXwVNcyv0FqiXZNpKgtOU/302XljzhFAbslM8uccwE5tplzz5DjC
 SGnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673435; x=1798278235;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uFvVsW9nogpdG6TZjvdQrKjm97rMr1IddUj15TgiEhM=;
 b=jeejvD2zG1dgRCoTaVr20w6VV8gNoUPfysGLoa0NnbnCZVPccZ6xrB87ZFjFqcIDZ7
 zJ69L2f46soRMAkX4d5KqTkfUKYAZFLhUQiTvL/bE1rbWk9Yhbep1VxRIivei1XBksdb
 7AyUonXqvSEePNDqomthZbRLQl38Y+19eJF6wFev65ge3sywm+k76l1YtjAHu/Pe89al
 4ejnSnIJ6ledeaBAzEZhoBXv1n6sIld836onf1A7+/oXSdalB3MMYlRi29lK14rkVh64
 HxIAxdH6nQgDZsWC4K+H6g4+axykGPfE+7FAZztmQiSDaUo39hrslzeBgzBOKWuaeVTB
 ricg==
X-Forwarded-Encrypted: i=1;
 AL+hErETIOcwU3ccok1tAC4Ya4zXR55wtU0s4N2Bn9pvlj9h5luIhRpU760MuRN1eiGIyafOfJzENbQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFc8kTKd1x0dv0dj8Kmipr8N5NlXtKef0KpZrPVjF2b68W7Pm+8
 Tv45fwTmLXzon5lOMDkrKVRtzTn97W8Q821UtFnVYB0wotzCBUcY1dh/xGX7N2pTCsbVVrTvEfY
 qMu+NHmc=
X-Gm-Gg: AZFdTZc66z4oXW//dJmUp6gzC+i3sNSPQZvSXqNVZp0oAe95kW5MTpSTZCURZYkjTqJ
 I2yofKTzGGdtBm2LAY3SG5LmIIw/MVa42gMdAgcF8yuTMb0CjvEK56mwTtNwXF1JDp4UvCIMY3X
 iNMmL7vuCVc+rUN431rztCExmLyrYhQAnVRSvjHngHSyTlo7n/fY8DXPVwl0bE2FbLMutrjVE12
 DE9e8VrLRpzCrH8zYA/W42/Uo5ZB1wucdLfME+roeQg8JiBvyXvSrTCx5eUeBu8fAjKDQF2zEvN
 nGvIjoufxgiYPihFClp6pOp57t9pQQv93I65R9YP41GPAh8YPzSVlwjs6Y8IG3Yolvz1KrzzNoL
 9vV2tr3X8J1WB2pKWSw/H43Asa0NEH9FKzNWfSwJQyl0X0eodSQauR4dxmq4KSos4t44OTnDASv
 pR8D8AEzg91uCom0B0HUXycHd1RCqXQ1V93flUezfEnBaTYF/HD2nXk+I1H6qBoYd5oha8gwhs6
 ytbpeNKdosE5O3zgivoDyi5ftxOD7v4CYGaY24K4yHmj+B/cLH8vA+mIenV5h1NeIrhly2f6s31
 56gKMNYOQwHXUBmRQZQ0ZJhedfEAsiXfON2feWhyx33j1nYr1yec54FDjt5c2xIzPv2QGhtHMHa
 Y9iyMiTT5yCXzt5JssHXaUtAL7bJGndCWtADSGJ1VBgbMUw5+PlDxtZ23Zn896x90DriFMuezal
 75vIl8XS1xxghYjICtQeUg698W6z2fGM0CVIh3hPdLIC2ZHMpFI+UQ9FBd4Xp3iY8r7vII72Hh6
 2z3ewPVwefaoX3ijqpjiggHsMCpbzUmxT13LFi5UCcfEYuSjwVK4gvh+FIZ35rkWzfbGKxfhWIu
 SFj5Km8XZK3z2dHOf5jMZAOldKk0kYnkgqs2P45WqXfFeieBxwoBtAkTYbbfY2L0W5SNkFtpA0U
 KKJvTh8oC7C1YGB/j8oI6lJlXg65SYGrpLTUq51DOgoCOPTsWDrNCYfynfkgO5t+EMe3eJFfWaB
 RyaNMMWc1hCg==
X-Received: by 2002:a05:600c:4684:b0:4bd:9135:5a95 with SMTP id
 5b1f17b1804b1-4bdb24ee1f9mr17849635e9.2.1797673435031; 
 Sat, 19 Dec 2026 01:43:55 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:54 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 17/22] efi_loader: Move the Layerscape implementation of
 ResetSystem()
Date: Sat, 19 Dec 2026 11:41:02 +0200
Message-ID: <20261219094219.1582403-18-ilias.apalodimas@linaro.org>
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

Move efi_reset_system() for Layerscape SoCs without PSCI reset to
lib/efi_loader/runtime/efi_reset_layerscape.c, together with rstcr.
Keep the implementation in U-Boot proper and compile it a
second time from efi_rt.o

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/cpu/armv8/fsl-layerscape/cpu.c       | 32 ++++++-----------
 arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c |  3 +-
 include/efi_runtime.h                         |  3 ++
 lib/efi_loader/runtime/Makefile               | 12 ++++++-
 lib/efi_loader/runtime/efi_reset_layerscape.c | 35 +++++++++++++++++++
 5 files changed, 60 insertions(+), 25 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_reset_layerscape.c

diff --git a/arch/arm/cpu/armv8/fsl-layerscape/cpu.c b/arch/arm/cpu/armv8/fsl-layerscape/cpu.c
index b3da49c3db7a..a5a98abcd5a4 100644
--- a/arch/arm/cpu/armv8/fsl-layerscape/cpu.c
+++ b/arch/arm/cpu/armv8/fsl-layerscape/cpu.c
@@ -31,6 +31,7 @@
 #include <fsl_immap.h>
 #include <asm/arch/mp.h>
 #include <efi_loader.h>
+#include <efi_runtime.h>
 #include <fsl-mc/fsl_mc.h>
 #ifdef CONFIG_FSL_ESDHC
 #include <fsl_esdhc.h>
@@ -1253,34 +1254,21 @@ int timer_init(void)
 }
 
 #if !CONFIG_IS_ENABLED(SYSRESET)
-__efi_runtime_data u32 __iomem *rstcr = (u32 *)CFG_SYS_FSL_RST_ADDR;
+/*
+ * When the EFI runtime provides ResetSystem(), rstcr is defined in
+ * lib/efi_loader/runtime/efi_reset_layerscape.c
+ */
+#if !(CONFIG_IS_ENABLED(EFI_LOADER) && !defined(CONFIG_PSCI_RESET))
+u32 __iomem *rstcr = (u32 *)CFG_SYS_FSL_RST_ADDR;
+#endif
 
-void __efi_runtime reset_cpu(void)
+void reset_cpu(void)
 {
 	fsl_layerscape_reset_cpu(rstcr);
 }
 #endif
 
-#if defined(CONFIG_EFI_LOADER) && !defined(CONFIG_PSCI_RESET)
-
-void __efi_runtime EFIAPI efi_reset_system(
-		       enum efi_reset_type reset_type,
-		       efi_status_t reset_status,
-		       unsigned long data_size, void *reset_data)
-{
-	switch (reset_type) {
-	case EFI_RESET_COLD:
-	case EFI_RESET_WARM:
-	case EFI_RESET_PLATFORM_SPECIFIC:
-		reset_cpu();
-		break;
-	case EFI_RESET_SHUTDOWN:
-		/* Nothing we can do */
-		break;
-	}
-
-	while (1) { }
-}
+#if CONFIG_IS_ENABLED(EFI_LOADER) && !defined(CONFIG_PSCI_RESET)
 
 efi_status_t efi_reset_system_init(void)
 {
diff --git a/arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c b/arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c
index 3cb7afec0faa..98c94dc3ec35 100644
--- a/arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c
+++ b/arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c
@@ -7,12 +7,11 @@
  */
 
 #include <config.h>
-#include <efi_loader.h>
 #include <fsl_immap.h>
 #include <asm/io.h>
 #include <asm/arch/soc.h>
 
-void __efi_runtime fsl_layerscape_reset_cpu(u32 __iomem *rstcr)
+void fsl_layerscape_reset_cpu(u32 __iomem *rstcr)
 {
 #if defined(CONFIG_ARCH_LX2160A) || defined(CONFIG_ARCH_LX2162A)
 	/* clear the RST_REQ_MSK and SW_RST_REQ */
diff --git a/include/efi_runtime.h b/include/efi_runtime.h
index cce281ccc706..2cc8d5a2f2f5 100644
--- a/include/efi_runtime.h
+++ b/include/efi_runtime.h
@@ -84,6 +84,9 @@ extern const u16 pk[];
 struct bcm2835_wdog_regs;
 extern struct bcm2835_wdog_regs *wdog_regs;
 
+/* Defined in lib/efi_loader/runtime/efi_reset_layerscape.c */
+extern u32 __iomem *rstcr;
+
 #endif /* CONFIG_IS_ENABLED(EFI_LOADER) */
 
 #endif /* _EFI_RUNTIME_H */
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index 1aa17d0c13e9..ffcb82dde063 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -20,6 +20,9 @@ ifeq ($(CONFIG_ARM_PSCI_FW)$(CONFIG_PSCI_RESET),yy)
 rt-y += efi_reset_psci.o armv8-smccc-call.o firmware-psci_call.o
 endif
 rt-$(CONFIG_ARCH_BCM283X) += efi_reset_bcm283x.o bcm283x-reset_cpu.o
+ifeq ($(CONFIG_FSL_LAYERSCAPE)_$(CONFIG_PSCI_RESET),y_)
+rt-y += efi_reset_layerscape.o fsl-layerscape-reset_cpu.o
+endif
 
 # Sources U-Boot proper builds as well, built a second time for the runtime
 rt-y += lib-crc32.o
@@ -28,7 +31,8 @@ rt-y += lib-u16_string.o
 # Symbols U-Boot proper defines as well are made local to efi_rt.o, so they
 # do not clash with it
 efi-rt-local := crc32 crc32_no_comp u16_strncmp u16_strnlen invoke_psci_fn \
-		__arm_smccc_smc __arm_smccc_hvc bcm283x_reset_cpu
+		__arm_smccc_smc __arm_smccc_hvc bcm283x_reset_cpu \
+		fsl_layerscape_reset_cpu
 
 CFLAGS_efi_boottime.o += \
   -DFW_VERSION="0x$(VERSION)" \
@@ -76,5 +80,11 @@ $(obj)/firmware-%.o: $(srctree)/drivers/firmware/%.c FORCE
 $(obj)/bcm283x-%.o: $(srctree)/arch/arm/mach-bcm283x/%.c FORCE
 	$(call if_changed_rule,cc_o_c)
 
+# arch/arm/cpu/armv8/fsl-layerscape/<name>.c built with the flags of the
+# runtime as fsl-layerscape-<name>.o
+$(obj)/fsl-layerscape-%.o: \
+		$(srctree)/arch/arm/cpu/armv8/fsl-layerscape/%.c FORCE
+	$(call if_changed_rule,cc_o_c)
+
 $(obj)/efi_rt.o: $(addprefix $(obj)/,$(rt-y)) FORCE
 	$(call if_changed,efi_rt)
diff --git a/lib/efi_loader/runtime/efi_reset_layerscape.c b/lib/efi_loader/runtime/efi_reset_layerscape.c
new file mode 100644
index 000000000000..28c2b66afb63
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_reset_layerscape.c
@@ -0,0 +1,35 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * EFI ResetSystem() runtime service for NXP Layerscape SoCs
+ *
+ * Copyright 2017-2021 NXP
+ * Copyright 2014-2015 Freescale Semiconductor, Inc.
+ */
+
+#include <config.h>
+#include <efi_loader.h>
+#include <efi_runtime.h>
+#include <fsl_immap.h>
+#include <asm/io.h>
+#include <asm/arch/soc.h>
+
+/* Registered as runtime MMIO by arch/arm/cpu/armv8/fsl-layerscape/cpu.c */
+u32 __iomem *rstcr = (u32 *)CFG_SYS_FSL_RST_ADDR;
+
+void EFIAPI efi_reset_system(enum efi_reset_type reset_type,
+			     efi_status_t reset_status,
+			     unsigned long data_size, void *reset_data)
+{
+	switch (reset_type) {
+	case EFI_RESET_COLD:
+	case EFI_RESET_WARM:
+	case EFI_RESET_PLATFORM_SPECIFIC:
+		fsl_layerscape_reset_cpu(rstcr);
+		break;
+	case EFI_RESET_SHUTDOWN:
+		/* Nothing we can do */
+		break;
+	}
+
+	while (1) { }
+}
-- 
2.53.0

