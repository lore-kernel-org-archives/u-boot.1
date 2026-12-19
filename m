Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32DC606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=inUNXR83;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lmX7Hty6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD9924124E;
	Sat, 19 Dec 2026 09:44:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8JHWF6sJH7vh; Sat, 19 Dec 2026 09:44:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0911F41230
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673450;
	b=b5vzAai8wyYwrSHek5GVX1au16Y2xdIyqR7/xLs91T2/fenTsBPrdhFnFJrTisOkiT/O
	 fDBDg/QNslyes2umLs2sqXncb0t3onhjLqzDDiX8cKYeKhrOBVLDL+q931JrdbhBAsuch
	 rEzrAPjTI1vJxmJho09Oq+EaBeLgPwvMFHAjW03rzUZ0p7Hrt5ZuyJhNQhbj7AVhKeHGF
	 DuxuJhcO6gQeq4+qVIp+i4anr8EHLwxHUZCU/5wFPoW3s3wkhl11OGkz/sUO5K1iUGAsf
	 Be3SfNjIhBvgX1oZJuY4ohqOszsSNIi8S70V0Uf9Ddbs7K0hkCHl1BOSu6T1qIx+qJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jeqQh+aYScqZMOXBVT/yb7t4RUJy6RhEhu2jCxNe17g=;
	b=jElJ1/IQFFUZ6xSp9WQNcDl3bOoqtm47kHsF1FU7Rf3EKfv3w3CVw/kfgQiMKQng9FF6
	 j72Pd1u5KhDeVRdplGPRYfzx7Hx1AE0K57+FQry6HQ00nLuorcZ/N0iiTKRNQRhFZVqYD
	 gWhZXVdwUoJj7XPBkfW2mQ6j8QideKXBZ3SP5GJ30xIeKmcbjdeTrlPRzIez582Fs471n
	 vqPdUuTY5sigiAK1R7/jf7m2Xe8ecjSQup/xVCnu5Rq/CT22WE4koVHsw9lAvRtDL/76D
	 TKK0g67hxnnacdiqPJiKMhxUDAlmwjlAylaxoBS6jHz+g5p9Dg7ermMFMiM8F5+LhQw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lmX7Hty6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673450;
	bh=jeqQh+aYScqZMOXBVT/yb7t4RUJy6RhEhu2jCxNe17g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=inUNXR83vn773Em219o3HRMUwpOd3mLHrWAvE9DIvDm/pCaWZapaTZWheuQvCBPXZ
	 LWkvP6plREysjK81dRwVjAasQqEZpe2wAEi1qXD1sXDb7QvuWOAFPuXKGnfaaoepD5
	 shw5rCODUyXbOYU9iSyCYSRPoSPDWDk6rxyhZLmUWb53CRn0fD7WdLUWurUkrNhUJi
	 gbTHAJSmpn7r+/emsHzC/swnJk+c/ly3eUypG1sWvo34ylXsziFw+YFGxekSqidOle
	 Vp/lgCgn8d8IDiWqEIMZVaxW2XW11/uhiRb+mWr409EshzJ+VFkT6Xjr/NM6lcYid/
	 0V+b04sPvuNnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0911F41230;
	Sat, 19 Dec 2026 09:44:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 16376C6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ECF9D4122B
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tnMP-TsYEZSV for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:44:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EA9AF4123C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=lmX7Hty6
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EA9AF4123C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:00 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so21976765e9.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673439; x=1798278239;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jeqQh+aYScqZMOXBVT/yb7t4RUJy6RhEhu2jCxNe17g=;
 b=lmX7Hty65AuuLngYauUzaQnMWwyZq1u6D3exSkLzlhyoG49QVaCcC3mNAFIxhdHUHo
 //xhoeqESAGFZfXkTPYDd99z3cPsIP4NrEEl0+DaTEedNGB+MX+RZR7glMMe6IapQNYw
 3kFAvtaQl0ZBTlNF+AMSSSG444hlEaWn4lk3tOrkc9Wu0AGtMfn7ehg4zhXdgx13zMjx
 j0NlusQhdkva1F2QKsLE5EGenuogB1uOB6eDZAvozXQwzsUdg1yGqzGuH/5i2+CPIlB6
 SlyvbUG+NRQZ4SjBtocuksspiPb9mwcH3ryylsaso0O/KcmU6t2fjYI/k3MOErHXzRne
 foLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673439; x=1798278239;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jeqQh+aYScqZMOXBVT/yb7t4RUJy6RhEhu2jCxNe17g=;
 b=Ea8QMwoQMk8KxM0N/IXR8YWE7Gd4j99XFb3cSVaTSe8W3O1rETYVgnirw3mD4H+l1x
 hzdXuWEvbjfc4Q34t3X+3j4sCkMVpKYITloZkasY/GnH77qHBRHA9JApH1xp2tNCZ3Zn
 eJJyDTo8aF5OdABr85fR0znDUVeOk1HanN6KyPKYQG/mZsRobsF93SuTps9f0lnWYLSb
 1A/CgYoyxsVGuNXoTjrpn1WoqwXuPf7qTCwzPFZbYTSvl+5BkWDnYSFSz1jzVdicaxE3
 J3bxiO89KT2FVvPNq/AS35pp2z5atwatAJohMSEj0WzIRCNBrIAwDN689mYdiXrkuhov
 zsIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFaTFf47cnINm5GmtFLd3DO7nPSoWvHegxqgvvAPrxXJiPI3B+dCanJfnBCbw2U/2aQaNQ1p0A=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEdTBEW3GnCEmaqeCMNVHQPESoZgcxiD7tFTnKF8vcc/gipF65S
 kRvwm55QFItkywgeUfitwMI/7aM57uvHqRk8cTy/GTaJDPiX+YDCyBR+1VVL4wmCuck=
X-Gm-Gg: AZFdTZeZYZH075UF3aYnso7K3R2FCmPMZy4NNxWu51wfHUsIMp9//Ujc5Xquu3PhKD+
 6qWxAwrOId4/butdhGVMkexUPst5ntm/Ps4lRB7SCm0FSvfXk4rKjLCtXWo7We5yxQV5KzHNHZR
 Ix/s1wOTBkZuFlyQLBWpbThEnRsBse7MIcPqO+2JdEU1kZl0cVeUjMhaQ34EBPIfWE/49iIwIi1
 pE13x4+MpJQ5qWbfJ5RUdsVvVLW8DE6l8f/CR9NvHlalSLhWmUx1hOOrwDRRfifVuhzvdk8R+Wn
 eW3dOeTjTQIGBTgwImVKMykukzMOvL/PifZRK5Gp6voIIepRxUHGh7SuJyBXY1uvTHganzc99YH
 5VL1oIfsR/gwgpd6IUt8PgTeq0twf9T9xBVN7DyKgRFv1upVBbUt9NKwfzKxqmYi39ctQlcg/LA
 gXSMb/YNJLpMrp8g5I00QlgOczS+As81YxKOOD0hfJDmIMtE3Jxt3lp91/VyrprJaB31DtFLi6X
 KevhRLDlcKzy14iNffw3FnicvP5ak9v/xSK4yY0PxjoUiP97HfkROJLm4aM2ztM95f4n4XZ9a2w
 It/p3nfMm+7BjEa0+HWRuirVQj6JUGAwjuSqjbfX/Egn1HrxVZC/CFQ6eOTYSa7tJMWh/OSQCDN
 kOALLVECf6lVFDfCkPk3+jxSYZzXT0cFbtLavLRZOIirJ5zZJGNY34CQkRtp33MaqDTPr3IeH6n
 VURoi0dSb4EeriFqaoz3Iidp7GrbSzEJ0RgHA8saxdwnUcwyJAdRwrA2UMKUgxaLE17PByKiCs3
 KL6f17Ja+h9Cm359nM/teTHV2ZngIvGx945GkOUbN3p66lGHipJ8JWgtuWdHaGLyfHoMypPD829
 KT7eyTSlIxUDcb+9pZl/SFB4LSyZ0x88RESuNJavquU6mN0NHbDa1BByxG9zUoPksbwJUGrYHe5
 /PdNkv4kTg0HzFl+cRLLI2qgPrYilxbJlciTyHgl4tNvhRy/12vk4G4P0H6Ged0T97hNVtmW0tm
 eunSMw4X4HPw==
X-Received: by 2002:a05:600c:4e15:b0:4bc:1a45:73ed with SMTP id
 5b1f17b1804b1-4bdb257c95dmr17350545e9.35.1797673438937; 
 Sat, 19 Dec 2026 01:43:58 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:58 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 18/22] efi_loader: Move the x86 implementation of ResetSystem()
Date: Sat, 19 Dec 2026 11:41:03 +0200
Message-ID: <20261219094219.1582403-19-ilias.apalodimas@linaro.org>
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

Move efi_reset_system() for x86 from the sysreset driver to
lib/efi_loader/runtime/efi_reset_x86.c.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 drivers/sysreset/sysreset_x86.c        | 26 ---------------------
 lib/efi_loader/runtime/Makefile        |  1 +
 lib/efi_loader/runtime/efi_reset_x86.c | 32 ++++++++++++++++++++++++++
 3 files changed, 33 insertions(+), 26 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_reset_x86.c

diff --git a/drivers/sysreset/sysreset_x86.c b/drivers/sysreset/sysreset_x86.c
index c2f28c65280f..c91999fdb022 100644
--- a/drivers/sysreset/sysreset_x86.c
+++ b/drivers/sysreset/sysreset_x86.c
@@ -6,7 +6,6 @@
  */
 
 #include <dm.h>
-#include <efi_loader.h>
 #include <pch.h>
 #include <sysreset.h>
 #include <acpi/acpi_s3.h>
@@ -99,31 +98,6 @@ static int x86_sysreset_get_last(struct udevice *dev)
 	return SYSRESET_POWER;
 }
 
-#ifdef CONFIG_EFI_LOADER
-void __efi_runtime EFIAPI efi_reset_system(
-			enum efi_reset_type reset_type,
-			efi_status_t reset_status,
-			unsigned long data_size, void *reset_data)
-{
-	int value;
-
-	/*
-	 * inline this code since we are not caused in the context of a
-	 * udevice and passing NULL to x86_sysreset_request() is too horrible.
-	 */
-	if (reset_type == EFI_RESET_COLD ||
-		 reset_type == EFI_RESET_PLATFORM_SPECIFIC)
-		value = SYS_RST | RST_CPU | FULL_RST;
-	else /* assume EFI_RESET_WARM since we cannot return an error */
-		value = SYS_RST | RST_CPU;
-	outb(value, IO_PORT_RESET);
-
-	/* TODO EFI_RESET_SHUTDOWN */
-
-	while (1) { }
-}
-#endif
-
 static int x86_sysreset_probe(struct udevice *dev)
 {
 	struct x86_sysreset_plat *plat = dev_get_plat(dev);
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index ffcb82dde063..2551d5d10ed8 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -23,6 +23,7 @@ rt-$(CONFIG_ARCH_BCM283X) += efi_reset_bcm283x.o bcm283x-reset_cpu.o
 ifeq ($(CONFIG_FSL_LAYERSCAPE)_$(CONFIG_PSCI_RESET),y_)
 rt-y += efi_reset_layerscape.o fsl-layerscape-reset_cpu.o
 endif
+rt-$(CONFIG_SYSRESET_X86) += efi_reset_x86.o
 
 # Sources U-Boot proper builds as well, built a second time for the runtime
 rt-y += lib-crc32.o
diff --git a/lib/efi_loader/runtime/efi_reset_x86.c b/lib/efi_loader/runtime/efi_reset_x86.c
new file mode 100644
index 000000000000..c926ce1e2b31
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_reset_x86.c
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * EFI ResetSystem() runtime service for x86
+ *
+ * Copyright (C) 2018, Bin Meng <bmeng.cn@gmail.com>
+ */
+
+#include <efi_loader.h>
+#include <asm/io.h>
+#include <asm/processor.h>
+
+void EFIAPI efi_reset_system(enum efi_reset_type reset_type,
+			     efi_status_t reset_status,
+			     unsigned long data_size, void *reset_data)
+{
+	int value;
+
+	/*
+	 * inline this code since we are not caused in the context of a
+	 * udevice and passing NULL to x86_sysreset_request() is too horrible.
+	 */
+	if (reset_type == EFI_RESET_COLD ||
+		 reset_type == EFI_RESET_PLATFORM_SPECIFIC)
+		value = SYS_RST | RST_CPU | FULL_RST;
+	else /* assume EFI_RESET_WARM since we cannot return an error */
+		value = SYS_RST | RST_CPU;
+	outb(value, IO_PORT_RESET);
+
+	/* TODO EFI_RESET_SHUTDOWN */
+
+	while (1) { }
+}
-- 
2.53.0

