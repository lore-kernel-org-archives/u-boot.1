Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBEB606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iKKe4dg6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwtFUuFY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 782E98209F;
	Wed, 16 Dec 2026 08:35:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tEOuI5MPSY7a; Wed, 16 Dec 2026 08:35:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E2FA082092
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410125;
	b=SZ2zERM13UoGrGoS9wE13N0aOV8ZZn/XQj4GOzfOyJhgu7M4Pn8mvq38dkzeFMHCgad3
	 9bt/HSKlyGgpQjdkt7dzywJlU4O0t/xM3p5uaymIMIHXDUeGZl4DTonRBsQqsBO9dn4/8
	 B3nwEFWuD+mV6yT93E0CyJR2oY3AjPvG7NM1gqJkib9G3ZsBaj/shroWkgNjEB+8CoZzw
	 wIFPDTerjaPMaXLJaaTJNhi21XcvJTEOVrb8JepHVON2/eWR/HaH8KKgleiZdV8b8j6XR
	 rTJOcjzuTg4VuoTTbRbMc2YGg1P0pb65Ouup9kI+VEEj6x6LAJJtlJp2Va7d1pqiwvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410125;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sgnlR/hnizHAycTmziYDg1wc3jlBoTP2tfJxM8qUsMQ=;
	b=CSzKh9KwHIuTniMyv0RksTq1+Ppeu6ad8x1v+pJIlbZgmZmjxynx7AvDQKlDhoWsHIB/
	 G8J7Xy7WU6elyn/QfUvUcbjH3YQ8v+zU3Qwjxgvn7UsB1wRjMZqA3VHg70i+P7OpoanWM
	 PIhG9+avogHMuXIAQbiJWIvlC+PSZOuYJFw0ZG3/sDdG4pKIFA/kkyVx4olxX8nGQn9f9
	 etxqAIzWorfS6ToW1c56ccFF4vcRAm9Am//UHPRqwpSnYU/gtdP3Sz3Fq4wPoTSGIvLY9
	 ds15voeayz0aFQymrSsJ5iwXcMlDOFFiWTKsvvSKitV64yr0mHwyzoN2WaoaLH7Gppw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410125;
	bh=sgnlR/hnizHAycTmziYDg1wc3jlBoTP2tfJxM8qUsMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iKKe4dg6756s480ZBCI11SSF4BsGkGDVfe1PlYRp0xbXWbenOwNCq1csmQISTAtKf
	 0oldmsGFezUR1kQOq+O22dd1NFQxN2XK8Wk/VEPXu+x/aDCecSrnodyVF9WEo+PJLE
	 88QA3a4jnhX0jg8L85HxPCXzfBVCsPoEO0U+zHhd765IuRg3cZbTHOe9W0YZEhfYGj
	 kcFAPbp+pQUDaGN/E942W5Hs90T50KV9bHNCHiRBtHCTtVPxU+7yZfdh+DeSQlXD43
	 Af7tFL34Dy/OHKn0RGLgDQrcAN+gzhGx9J4/HDjzVjB0rA/5H/c7g1WqOx+82GuHuu
	 xPRiVGIST/Rxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2FA082092;
	Wed, 16 Dec 2026 08:35:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 90A61364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 74A8640F0A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nMdQLwPB0nZD for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B530C40EC5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EwtFUuFY
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B530C40EC5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:21 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso9925965e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410119; x=1798014919;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sgnlR/hnizHAycTmziYDg1wc3jlBoTP2tfJxM8qUsMQ=;
 b=EwtFUuFYDVCNBVShu7+CXQeqslIuL6S1TMe3o2i/jSaj1RUQjw379ibiZsDc6bGb7M
 VBoB0vB9nHUC9XijlqGtf5b+fgDpS/MnnwBYvFyrkmMhfHAODhc49/9qw61wVjSbwvqm
 Zp6wIRtvKvvJYcVfOp8nfYJYIJCcPRPS0kqSaO7OZb/31iRhQytMOkMYj6r+fRqd1PW3
 TqPinUi3GtG4j3+8JYX7Od56VwXO5PAU3VagnAFpHxzzVfbgMUurlDzSCooIvplGQeJo
 m0GXdjk9SJszxAqrJom72oqTigYxGJLWcnv18MUJP0ECuCDi8sXGz2KOe/Rh/ItxvrTd
 8nAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410119; x=1798014919;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sgnlR/hnizHAycTmziYDg1wc3jlBoTP2tfJxM8qUsMQ=;
 b=WrjtqswaA5OiziWQpm2xRovHCYr3eO3KGxlTIJ/v1F0JuKrh0y8JgkbVhXx+M6p2P/
 zmLp/FC2FEa7hevSYj63+pevffnLzsk6NyaIChNt8Dxcq7+oljW1+RBwufAB53rHHpnk
 nU0XmjnTiZ1C9s4OL+JWQzpS5m0ttNxcnAnPvQeJ2y9uecyp2wQ6BfKWnyAEfJgGnLpQ
 tSL/pmUphMEslFvWCtEKNiZ2gsjznqFr4yYzWyrtNfs8yXF4ijGPVBHxC4cvk0Ych4lj
 KQxM6Hw6bRIshBG7devzUk5LjCGppvQMdJ8x14rWzAVY/NEh9K6tXs95e5aG7JUNKuIN
 gM6Q==
X-Gm-Message-State: AB4q+uEXERutLFM+vh+AFEFvzZKWiCzriuQ0RzC66wh5AKc9NOhHoRZK
 yj8QvYMVkCuAtYF7IWe1XLc3aNXTeti4i5YwVSvT6uzqWyByAqTUstYrjmAuuRqkiEM=
X-Gm-Gg: AZFdTZeT61XxjzyoNHiUMAJMSpprdeuwv39xghcfxK0qqEOUyXywZV+u3RpTLu4jjiX
 BPsk8id21J6cshXJXZE+Nb3rs5HhFTaxAPGtrLFbhfOOOOUneiqHY/v0iDTMZ3LNFoEn+tSCwC+
 4JcIQZAY42rtD4eSMldTbkcZqimUNDutQMygQGC8KQblqKoaF1ucHu3etwnNHciRiWSHQBGvJBX
 j3/0uxUGwxhFxEbBqgTi/e4yH+RazhKLhm/fR3Ao+z9ahkeJeY9M5S+180oMM1P1hdabezjt3Hj
 ETOD1v47VIekM9fNOMJC2Y8h/slPnnO0vq0J7Yw2YCWCrq7jFpnpdewouRzts7YznlyxAW7KbkX
 WMJ9nJ1Nn3W9TIib3r/PDB8+dyAaBe6+7bNPGdn6/r/iUt7hwRRXmSsnjakz6k8mFj5kTpmMJGy
 NIzjUxylrjFbHDRF9MN/7T+jpJ+X/cdyoqCulLGePIPZ1gUO7DEbq/BcB/PRHU4lw76JSduglZe
 GLWX2cSGKq14Zk4/CXv2Kkt05VhW1Mhmeb5KNekQbvt8tm4Pf9qHsDcnci1aJTLvcfKbpH7eJ9z
 gom0bal9uY6ulYcbJhAC/RP73Q89IAEtz/LRd9ox4WhhRfxrGhFsiX/w56K2jSZcbCebZ8J1X9L
 IF6w3OjIUOVgwoGpSqhURAqeLGnxzgiFpekYa68I48606ffJGpp+7V5+PnT097425BV68+g4=
X-Received: by 2002:a05:600c:8b55:b0:4a3:12fb:1ef1 with SMTP id
 5b1f17b1804b1-4bd92e40602mr35219275e9.29.1797410119258; 
 Wed, 16 Dec 2026 00:35:19 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.16
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:18 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v4 03/13] powerpc: lib: Add GPR save and restore routines to
 the private libgcc
Date: Wed, 16 Dec 2026 10:34:58 +0200
Message-ID: <20261216083508.51959-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When GCC optimizes for size, it branches to libgcc's _restgpr_N_x
routines to restore non-volatile registers. U-Boot's private libgcc
lacks these routines, so builds with CONFIG_USE_PRIVATE_LIBGCC=y fail
to link with Debian's GCC 14.2, for example qemu-ppce500:

  undefined reference to `_restgpr_31_x'

Copy the 32-bit integer register save and restore routines from
Linux's arch/powerpc/lib/crtsavres.S (v7.3-rc5), following the private
libgcc's existing approach for shift routines. Put each group of
routines in its own section so --gc-sections can discard unused
groups. Linux's CONFIG_CC_OPTIMIZE_FOR_SIZE condition is then not
needed.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>
Cc: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
Cc: Marek Behún <kabel@kernel.org>
---
(no changes since v2)

Changes in v2:
- new patch

The routines assemble to the same code as crtsavgpr.o, crtresgpr.o and
crtresxgpr.o in Debian's libgcc 14.2.
---
 arch/powerpc/lib/Makefile    |   3 +-
 arch/powerpc/lib/crtsavres.S | 213 +++++++++++++++++++++++++++++++++++
 2 files changed, 215 insertions(+), 1 deletion(-)
 create mode 100644 arch/powerpc/lib/crtsavres.S

diff --git a/arch/powerpc/lib/Makefile b/arch/powerpc/lib/Makefile
index a3048975ae7..90f0e1e5fa9 100644
--- a/arch/powerpc/lib/Makefile
+++ b/arch/powerpc/lib/Makefile
@@ -5,7 +5,8 @@
 
 ## Build a couple of necessary functions into a private libgcc
 ## if the user asked for it
-lib-$(CONFIG_USE_PRIVATE_LIBGCC) += _ashldi3.o _ashrdi3.o _lshrdi3.o
+lib-$(CONFIG_USE_PRIVATE_LIBGCC) += _ashldi3.o _ashrdi3.o _lshrdi3.o \
+				    crtsavres.o
 
 MINIMAL=
 
diff --git a/arch/powerpc/lib/crtsavres.S b/arch/powerpc/lib/crtsavres.S
new file mode 100644
index 00000000000..8c35eedecb6
--- /dev/null
+++ b/arch/powerpc/lib/crtsavres.S
@@ -0,0 +1,213 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Out-of-line integer register save and restore routines, which GCC calls
+ * from function prologues and epilogues when it optimizes for size.
+ *
+ * This code was copied from crtsavres.S in arch/powerpc/lib of the Linux
+ * kernel sources (v7.3-rc5, last changed by commit 699d53f04829
+ * ("powerpc/vdso32: Fix use of crtsavres for PPC64")): the 32-bit integer
+ * register routines, without the CONFIG_CC_OPTIMIZE_FOR_SIZE condition.
+ * Each group of routines is in a section of its own, so that --gc-sections
+ * drops the groups that nothing calls. The source file copyrights are as
+ * follows:
+ *
+ *   Copyright (C) 1995, 1996, 1998, 2000, 2001 Free Software Foundation, Inc.
+ *   Copyright 2008 Freescale Semiconductor, Inc.
+ *   Written By Michael Meissner
+ *
+ * Based on gcc/config/rs6000/crtsavres.asm from gcc
+ */
+
+#include <asm/processor.h>
+
+/* Routines for saving integer registers, called by the compiler.  */
+/* Called with r11 pointing to the stack header word of the caller of the */
+/* function, just beyond the end of the integer save area.  */
+
+	.section ".text._savegpr_14","ax",@progbits
+	.align	2
+
+_GLOBAL(_savegpr_14)
+_GLOBAL(_save32gpr_14)
+	stw	14,-72(11)	/* save gp registers */
+_GLOBAL(_savegpr_15)
+_GLOBAL(_save32gpr_15)
+	stw	15,-68(11)
+_GLOBAL(_savegpr_16)
+_GLOBAL(_save32gpr_16)
+	stw	16,-64(11)
+_GLOBAL(_savegpr_17)
+_GLOBAL(_save32gpr_17)
+	stw	17,-60(11)
+_GLOBAL(_savegpr_18)
+_GLOBAL(_save32gpr_18)
+	stw	18,-56(11)
+_GLOBAL(_savegpr_19)
+_GLOBAL(_save32gpr_19)
+	stw	19,-52(11)
+_GLOBAL(_savegpr_20)
+_GLOBAL(_save32gpr_20)
+	stw	20,-48(11)
+_GLOBAL(_savegpr_21)
+_GLOBAL(_save32gpr_21)
+	stw	21,-44(11)
+_GLOBAL(_savegpr_22)
+_GLOBAL(_save32gpr_22)
+	stw	22,-40(11)
+_GLOBAL(_savegpr_23)
+_GLOBAL(_save32gpr_23)
+	stw	23,-36(11)
+_GLOBAL(_savegpr_24)
+_GLOBAL(_save32gpr_24)
+	stw	24,-32(11)
+_GLOBAL(_savegpr_25)
+_GLOBAL(_save32gpr_25)
+	stw	25,-28(11)
+_GLOBAL(_savegpr_26)
+_GLOBAL(_save32gpr_26)
+	stw	26,-24(11)
+_GLOBAL(_savegpr_27)
+_GLOBAL(_save32gpr_27)
+	stw	27,-20(11)
+_GLOBAL(_savegpr_28)
+_GLOBAL(_save32gpr_28)
+	stw	28,-16(11)
+_GLOBAL(_savegpr_29)
+_GLOBAL(_save32gpr_29)
+	stw	29,-12(11)
+_GLOBAL(_savegpr_30)
+_GLOBAL(_save32gpr_30)
+	stw	30,-8(11)
+_GLOBAL(_savegpr_31)
+_GLOBAL(_save32gpr_31)
+	stw	31,-4(11)
+	blr
+
+/* Routines for restoring integer registers, called by the compiler.  */
+/* Called with r11 pointing to the stack header word of the caller of the */
+/* function, just beyond the end of the integer restore area.  */
+
+	.section ".text._restgpr_14","ax",@progbits
+	.align	2
+
+_GLOBAL(_restgpr_14)
+_GLOBAL(_rest32gpr_14)
+	lwz	14,-72(11)	/* restore gp registers */
+_GLOBAL(_restgpr_15)
+_GLOBAL(_rest32gpr_15)
+	lwz	15,-68(11)
+_GLOBAL(_restgpr_16)
+_GLOBAL(_rest32gpr_16)
+	lwz	16,-64(11)
+_GLOBAL(_restgpr_17)
+_GLOBAL(_rest32gpr_17)
+	lwz	17,-60(11)
+_GLOBAL(_restgpr_18)
+_GLOBAL(_rest32gpr_18)
+	lwz	18,-56(11)
+_GLOBAL(_restgpr_19)
+_GLOBAL(_rest32gpr_19)
+	lwz	19,-52(11)
+_GLOBAL(_restgpr_20)
+_GLOBAL(_rest32gpr_20)
+	lwz	20,-48(11)
+_GLOBAL(_restgpr_21)
+_GLOBAL(_rest32gpr_21)
+	lwz	21,-44(11)
+_GLOBAL(_restgpr_22)
+_GLOBAL(_rest32gpr_22)
+	lwz	22,-40(11)
+_GLOBAL(_restgpr_23)
+_GLOBAL(_rest32gpr_23)
+	lwz	23,-36(11)
+_GLOBAL(_restgpr_24)
+_GLOBAL(_rest32gpr_24)
+	lwz	24,-32(11)
+_GLOBAL(_restgpr_25)
+_GLOBAL(_rest32gpr_25)
+	lwz	25,-28(11)
+_GLOBAL(_restgpr_26)
+_GLOBAL(_rest32gpr_26)
+	lwz	26,-24(11)
+_GLOBAL(_restgpr_27)
+_GLOBAL(_rest32gpr_27)
+	lwz	27,-20(11)
+_GLOBAL(_restgpr_28)
+_GLOBAL(_rest32gpr_28)
+	lwz	28,-16(11)
+_GLOBAL(_restgpr_29)
+_GLOBAL(_rest32gpr_29)
+	lwz	29,-12(11)
+_GLOBAL(_restgpr_30)
+_GLOBAL(_rest32gpr_30)
+	lwz	30,-8(11)
+_GLOBAL(_restgpr_31)
+_GLOBAL(_rest32gpr_31)
+	lwz	31,-4(11)
+	blr
+
+/* Routines for restoring integer registers, called by the compiler.  */
+/* Called with r11 pointing to the stack header word of the caller of the */
+/* function, just beyond the end of the integer restore area.  */
+
+	.section ".text._restgpr_14_x","ax",@progbits
+	.align	2
+
+_GLOBAL(_restgpr_14_x)
+_GLOBAL(_rest32gpr_14_x)
+	lwz	14,-72(11)	/* restore gp registers */
+_GLOBAL(_restgpr_15_x)
+_GLOBAL(_rest32gpr_15_x)
+	lwz	15,-68(11)
+_GLOBAL(_restgpr_16_x)
+_GLOBAL(_rest32gpr_16_x)
+	lwz	16,-64(11)
+_GLOBAL(_restgpr_17_x)
+_GLOBAL(_rest32gpr_17_x)
+	lwz	17,-60(11)
+_GLOBAL(_restgpr_18_x)
+_GLOBAL(_rest32gpr_18_x)
+	lwz	18,-56(11)
+_GLOBAL(_restgpr_19_x)
+_GLOBAL(_rest32gpr_19_x)
+	lwz	19,-52(11)
+_GLOBAL(_restgpr_20_x)
+_GLOBAL(_rest32gpr_20_x)
+	lwz	20,-48(11)
+_GLOBAL(_restgpr_21_x)
+_GLOBAL(_rest32gpr_21_x)
+	lwz	21,-44(11)
+_GLOBAL(_restgpr_22_x)
+_GLOBAL(_rest32gpr_22_x)
+	lwz	22,-40(11)
+_GLOBAL(_restgpr_23_x)
+_GLOBAL(_rest32gpr_23_x)
+	lwz	23,-36(11)
+_GLOBAL(_restgpr_24_x)
+_GLOBAL(_rest32gpr_24_x)
+	lwz	24,-32(11)
+_GLOBAL(_restgpr_25_x)
+_GLOBAL(_rest32gpr_25_x)
+	lwz	25,-28(11)
+_GLOBAL(_restgpr_26_x)
+_GLOBAL(_rest32gpr_26_x)
+	lwz	26,-24(11)
+_GLOBAL(_restgpr_27_x)
+_GLOBAL(_rest32gpr_27_x)
+	lwz	27,-20(11)
+_GLOBAL(_restgpr_28_x)
+_GLOBAL(_rest32gpr_28_x)
+	lwz	28,-16(11)
+_GLOBAL(_restgpr_29_x)
+_GLOBAL(_rest32gpr_29_x)
+	lwz	29,-12(11)
+_GLOBAL(_restgpr_30_x)
+_GLOBAL(_rest32gpr_30_x)
+	lwz	30,-8(11)
+_GLOBAL(_restgpr_31_x)
+_GLOBAL(_rest32gpr_31_x)
+	lwz	0,4(11)
+	lwz	31,-4(11)
+	mtlr	0
+	mr	1,11
+	blr
-- 
2.54.0 (Apple Git-157)

