Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8852F606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rRvMulGw;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P/l3c0LD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6180B41107;
	Sat, 19 Dec 2026 09:43:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fiIRag7-bV0z; Sat, 19 Dec 2026 09:43:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7FE2E41222
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673435;
	b=cl5H3s9DNQtoD58sLB0P4AIaaITi9sn9Zb98oKwWBKY7X1gvQYn7udvKf7ppyn4UzDHr
	 ET/hTKkIsHhlEVTWKHJnOXJ3F+22Xe8l4aGFyCV1VGKwbg5yYI/Y4pZdIfJHIdNBAhdyb
	 nXf0NohehgImk8/skeboQFVQK7cniObCp6l92/SLy7u7aFLYnj9TeHESJte6XRlPenAKm
	 BI5+s4J48fylrALL87WnDeHHdjdZ0ilwx28Cp9KHN5qXknDeTM1EcxIDIlXCnOtcAs+vx
	 ZlPSpzWIOO5M7eufQX0bJsoUqXk6Ne3lATkJTfcjQFGGm7oPFeFvFMt2vZbnS85N6YA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673435;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vISpK2hqnCjgqPGdAIuzYEdK4Lj8G3gn1097imVng0g=;
	b=I31zcjQwmJb9xyRDZuAErtSAiPXxlwB3FGAJcWNnlnLb7OxuVzvxCzgDFrjFDxJZBEMZ
	 J1hWBT0SSo1WZ6lyDUwwnOlQLDh1o1/htUrC4f2astMyg32lmhSwvaOpF0Hz/gepQw3gU
	 Oh2KuLMoGh3nfEuQfXieK738BeDvQMaOCWuaMzvlUdKMT4SHLttUP2UbuXfORGqiAi1Am
	 kP98sonVwyL1ISLv+OC8mRej3IPe9P0CS3//RAmukbPV+a6BBx881Dal8y0qINh5FCW0P
	 Sn/z+FusedSMVHEFNUzsC9MqacakrY8fykNYx6ITf3xek9kfvJ73+6hZu+Gzh/5AU+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673435;
	bh=vISpK2hqnCjgqPGdAIuzYEdK4Lj8G3gn1097imVng0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rRvMulGwAVb42qcCw0TQd198bIAraBnpKDcyytd9clhjEB00vPk8Zx/h00ikLt3cW
	 bb8aIemT1g+G6TvUrboIpUHC5AYONvCTg/3dTuuWW+OUKq1l38POzI4WHKbHztNKTt
	 g2bq1SSEVnOwqnEd955bMUrytXfVHe4isdWJ/n5e6ArZ3k4jVCbRNxWI3BiueXdRyl
	 +PlSofYKTEkK98ApD4Lb2yUaWmSWf71R7uAbbd73Kgb0W1my2BIzsAnB6br/ZebdcB
	 hMMB9bgZRsKkYRauLcQuqzqhp1sNHt+M4vbyJHN/cAlEeHrfxhZu2qISd58JzYndtS
	 XPHYtbkfaleew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7FE2E41222;
	Sat, 19 Dec 2026 09:43:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 79B863499
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5E1D760681
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u6nvvTvHyla6 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 272DE60663
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=P/l3c0LD
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 272DE60663
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:52 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so19343465e9.3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673431; x=1798278231;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vISpK2hqnCjgqPGdAIuzYEdK4Lj8G3gn1097imVng0g=;
 b=P/l3c0LDKGpl2gJxnH7qoiUgTEZp0TYXHf87+6XKkp7FkYNMEid9yGhQwqrIOHtJ7I
 izcyq/PAyQE6iO19j4IQNp5dXpDrek+R1W9xtemzrImaEDBsDLVmZJtCN4bRKginqIAV
 judLfPGxLeEeeWfkWROpr8y/GqXGNwuOsnHVKkI5fXGUJVSiWtRCvin6hwyfjxg6UswH
 Hgz3AEvQTIqHbQ0aP+g1KuzB+KRDCPSvXyyNI23gh7+22nGkZ2ffVnRmRjFMCE//r6eb
 dBNzbGP1UpKYu1jZcxQnhTHhGKODZ3jV4asHI2z+T3QNjtE0PwmOZ+RJSCkTceJWot5+
 tkrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673431; x=1798278231;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vISpK2hqnCjgqPGdAIuzYEdK4Lj8G3gn1097imVng0g=;
 b=tVcNGW+ktTKX2bkB8IqLDMl+TJgTMrQpb8qoMIejmTnt9TmcDpUHkNk8L6O4ZoXBJN
 //djdDh3qct5SSkj+xP+MtzoKizGjyLnvBD+0JD1JETVCRknOA7QupoMdtcz79LtXMwN
 LCduY70n7wLXEPMzMIbI9Zr8k44glJet19SRUODGydVQI3UrS89lwJumNyrVFH9zHBFb
 NpLn+aSEZ/H/QpEclhBwG2xVAmeaQOJ1Gp4qrzzSTeRw8GDoLLlDPbVUUJ3e4XoAlxPy
 tw2Iex12GFZlYlUvlfuMGZu3KVs4PRThbI0udWNLFHu1qMV/Z48yUoHlagiS/1n1Cdbk
 Vp0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH/YejYc309DVo3qtgZjdSlSY8iW92ynbi3xizApDRNsdPGmIUukuhznCVuEkNiiPM9EKrCDGs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFwzv3YsTZEEtKf/kHeU4hQtB9CuXnx2UPbbEo8BIdEui9hErCD
 nIo8O/G4aaMjtQDdk4x4GWcExluUpoVsaH9wPnA7sR6rFO1M+ge8XItJWgL5VIMnthE=
X-Gm-Gg: AZFdTZcjTMD1KkSHYd+HPR2rd8UWx8cs9HM0ZfX++YimzkStNzytrxvsLyRphxhmTvx
 8X3Kw8+IDga+4CR8ZTK26vtBFuGuj+P/wExFP9kARy5H3Lr2I+7aZTTwecliTBKXBb9eOwEsKmV
 a3tVmYFhlF7TwFpPbcIEgW3gIaCmWLumW6kpupDBGJ2lJbMZokErRD97Ohxl9xbvdBRDhtK2Cot
 YPKhTJOEWvMCrvD74YC6KDrbWra+eWNnv7WWQcSrCVun9owixRu4zWQX5ULad3We5XJpa9XXkL+
 dcvc29EbMCfa+ciTYmlg64366IE53PZazqfUx3xtLQhbSCi3pjP88fM2L5dMQh9k5WBcefsXhnv
 Z2Mfk+QJuKCRktZTQK74+hOIW2pzdV3lmgorgAZA2HgDe0GJPQOUrSV6omj5GujZlBikKWR/qNZ
 PVdJZfBmveciWyUrVd6zhqxWE1MhZ3gMFn3K3aAWBZF+PqN58NFehXTmgCJEBbglmp+Tt71PwlR
 HQ58gPV/ZVlkeaQbPDerfHMKVSIwjcxZTy7Im4+6ycg3HBCMxugT+X+jcJ+tQoDL6jwXjLCaVo9
 X2rXXdeovhVEREFpctrPVJ5PUevhneKZbafyz+XOzS88joMb0+nZYbiI3JaiA3GMUHr6FvGF4wU
 DVPOxagvpIRoUDR/9Uz7u4XWLjO2fCWRtS9rKMd6w1mZFJEdXiy+eW1igNCQj/7dBGjlBL+Ah0h
 CS4PydtNg2aOWg/XDJ+9ezJo9/iATvBb/foNaehJyZCICmee3B56hVXMdO1d3OPpoJssIYBCYsn
 +CMoUi1d8t0C2fvvz5vS2m6Jt7QatiYp3gDfv2xpkl+Vm5WrkpJFMCXMcYtLFBzaOICG/gzNxX+
 njdU1k0C5GzwvIze5BieYL9sVfb9hMbxS0UL0GNQ9IjVjgCdyuKljloCcj6089+GB1inQ42qYGu
 YFxQox22w4D2wIokGq3rn7OrYlwdXU3nOXL7l7iP4E3KRu+Lu39aonLfPfMWvyYX7uo3FlBHgdq
 phlovHEldBAA==
X-Received: by 2002:a05:600c:468c:b0:4bb:5d39:95fa with SMTP id
 5b1f17b1804b1-4bdb254610fmr18458255e9.12.1797673431168; 
 Sat, 19 Dec 2026 01:43:51 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:50 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 16/22] armv8: layerscape: Move the reset to its own file
Date: Sat, 19 Dec 2026 11:41:01 +0200
Message-ID: <20261219094219.1582403-17-ilias.apalodimas@linaro.org>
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

reset_cpu() only needs the reset control register. Move its body to
arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c as
fsl_layerscape_reset_cpu(), which is passed the register and has a name
that cannot clash with other reset_cpu() helpers, and declare it in
asm/arch/soc.h. reset_cpu() calls it with rstcr.

The EFI runtime will build arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c
a second time, as code which must not call into U-Boot proper.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/cpu/armv8/fsl-layerscape/Makefile    |  1 +
 arch/arm/cpu/armv8/fsl-layerscape/cpu.c       | 15 +--------
 arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c | 31 +++++++++++++++++++
 .../arm/include/asm/arch-fsl-layerscape/soc.h |  2 ++
 4 files changed, 35 insertions(+), 14 deletions(-)
 create mode 100644 arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c

diff --git a/arch/arm/cpu/armv8/fsl-layerscape/Makefile b/arch/arm/cpu/armv8/fsl-layerscape/Makefile
index e2033dc5aff3..f60acb00fb51 100644
--- a/arch/arm/cpu/armv8/fsl-layerscape/Makefile
+++ b/arch/arm/cpu/armv8/fsl-layerscape/Makefile
@@ -3,6 +3,7 @@
 # Copyright 2014-2015, Freescale Semiconductor
 
 obj-y += cpu.o
+obj-y += reset_cpu.o
 obj-y += lowlevel.o
 obj-y += soc.o
 ifndef CONFIG_XPL_BUILD
diff --git a/arch/arm/cpu/armv8/fsl-layerscape/cpu.c b/arch/arm/cpu/armv8/fsl-layerscape/cpu.c
index 37687a966005..b3da49c3db7a 100644
--- a/arch/arm/cpu/armv8/fsl-layerscape/cpu.c
+++ b/arch/arm/cpu/armv8/fsl-layerscape/cpu.c
@@ -1257,20 +1257,7 @@ __efi_runtime_data u32 __iomem *rstcr = (u32 *)CFG_SYS_FSL_RST_ADDR;
 
 void __efi_runtime reset_cpu(void)
 {
-#if defined(CONFIG_ARCH_LX2160A) || defined(CONFIG_ARCH_LX2162A)
-	/* clear the RST_REQ_MSK and SW_RST_REQ */
-	out_le32(rstcr, 0x0);
-
-	/* initiate the sw reset request */
-	out_le32(rstcr, 0x1);
-#else
-	u32 val;
-
-	/* Raise RESET_REQ_B */
-	val = scfg_in32(rstcr);
-	val |= 0x02;
-	scfg_out32(rstcr, val);
-#endif
+	fsl_layerscape_reset_cpu(rstcr);
 }
 #endif
 
diff --git a/arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c b/arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c
new file mode 100644
index 000000000000..3cb7afec0faa
--- /dev/null
+++ b/arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c
@@ -0,0 +1,31 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Reset of NXP Layerscape SoCs, used by reset_cpu() and the EFI runtime
+ *
+ * Copyright 2017-2021 NXP
+ * Copyright 2014-2015 Freescale Semiconductor, Inc.
+ */
+
+#include <config.h>
+#include <efi_loader.h>
+#include <fsl_immap.h>
+#include <asm/io.h>
+#include <asm/arch/soc.h>
+
+void __efi_runtime fsl_layerscape_reset_cpu(u32 __iomem *rstcr)
+{
+#if defined(CONFIG_ARCH_LX2160A) || defined(CONFIG_ARCH_LX2162A)
+	/* clear the RST_REQ_MSK and SW_RST_REQ */
+	out_le32(rstcr, 0x0);
+
+	/* initiate the sw reset request */
+	out_le32(rstcr, 0x1);
+#else
+	u32 val;
+
+	/* Raise RESET_REQ_B */
+	val = scfg_in32(rstcr);
+	val |= 0x02;
+	scfg_out32(rstcr, val);
+#endif
+}
diff --git a/arch/arm/include/asm/arch-fsl-layerscape/soc.h b/arch/arm/include/asm/arch-fsl-layerscape/soc.h
index bd41df1be441..0f7bce6127d8 100644
--- a/arch/arm/include/asm/arch-fsl-layerscape/soc.h
+++ b/arch/arm/include/asm/arch-fsl-layerscape/soc.h
@@ -99,6 +99,8 @@ enum boot_src get_boot_src(void);
 #define IS_SVR_DEV(svr, dev)	(((svr) >> 16) == (dev))
 
 #ifndef __ASSEMBLY__
+void fsl_layerscape_reset_cpu(u32 __iomem *rstcr);
+
 #ifdef CONFIG_FSL_LSCH3
 void fsl_lsch3_early_init_f(void);
 int get_core_volt_from_fuse(void);
-- 
2.53.0

