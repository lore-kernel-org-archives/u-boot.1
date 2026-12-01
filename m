Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADEF606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sYLmW7Ig;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=evrt0Y8U
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AFBFB60A44;
	Tue,  1 Dec 2026 14:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HM41ntC9zCJF; Tue,  1 Dec 2026 14:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C636B608F6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135191;
	b=jl9CeoZrHJHWSHxwmJTldnCbVlxpSjF1AL5/i82ezT0fj8bUs0U68fo6H64fxVDSF70z
	 EOLTX66cHcnId07NLqqnffcHvEtOHt2x2KgDdRFdA5nD9tdWlXD3dXlWpLvqcFfzFaL5M
	 Y6QWMa/LOrgRlPxkdJxYIdu2/aPoMTgO5jgWlfCk5P+ra4goDLmFTnZ5aoCYWOEofznC6
	 DFeFm19aBg2NUKGABlYtnF6xtcVT/WQwAQm+b+H56zuKgtdOA0rtzQL5fOLVTAgWymElg
	 XenGkIBalp3MSMhqWdmROXHbr4Z2+6paHzfURc/y2TqT85RAbtsrykxVXZ/rymL7H3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135191;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=udXTr+1XrV06uH6BFDCZAsheLUwOT/tgTZYRMDFmWRM=;
	b=EiGV049QEhgiKqdvPcyo2VnAzsoObvgSKCGsLa9atq4WRIAR5JiUoGGCi5Ji/4gqLKoJ
	 PURAjNDWKVy1m6QmgSli083EiQ9TgBeU4LOriSG6fNrmPlNy66I+aApDGEexG86Ww41PW
	 bgoyrfrPmhJVYoinAsUKz9ptZ7jIB5xBPMBF+ocT9AqrgtD+Rugpn2B+9k95l/cUIBP7a
	 omx8NPs5THw+L8Pw4FA4YnnYaR/bXEvnXUePf4tKvcEmfjES9Ga+8oP+O394TNFaEPmKB
	 X4GKrI3PzXt1YettZ9UoQltW+FRrqiq2jiNLK/aKcDm7zqBYmr+Va5JdQ3fnm9IJanw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135190;
	bh=udXTr+1XrV06uH6BFDCZAsheLUwOT/tgTZYRMDFmWRM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sYLmW7Ig9uFm5VsOoACYP/mcjWU3NAaZ17lznFWA6eel0u2nzey990Zui+wMHo/Ve
	 /hEZtGf9FX6Ftunzt5oSlux6+l4QjutdIF9q44Cw4q8lLyDJWQL7SSr9UY8rcbn2Wb
	 YpN7BDlxfjZD1B0CKurBO5aKKK3hg1KL2j86xMzkX79C6Sv6/IZtwkCMADubEIFJwU
	 NG1gp3B7upyJJv6qWwvu6Bg8q6EJpYbaswyXMsJroJQNmqaSkW62XoRFOmmXieS61m
	 Hm5tPY9ralaf6uk3ScVnRbrtJCxztlh577JeDrSHbhOW8jfutJwHLPo9BgI0xR8agl
	 ppQyy5MteANVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C636B608F6;
	Tue,  1 Dec 2026 14:26:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D4B462BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C53A5810D0
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KDamfCOAPC6q for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:26:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42C36810BE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::a2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2e; helo=mail-vk1-xa2e.google.com;
 envelope-from=hfranco@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=evrt0Y8U
Received: from mail-vk1-xa2e.google.com (mail-vk1-xa2e.google.com
 [IPv6:2607:f8b0:4864:20::a2e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 42C36810BE
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:26 +0000 (UTC)
Received: by mail-vk1-xa2e.google.com with SMTP id
 71dfb90a1353d-5ecde8e8e5bso3610941e0c.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 06:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796135185; x=1796739985;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=udXTr+1XrV06uH6BFDCZAsheLUwOT/tgTZYRMDFmWRM=;
 b=evrt0Y8UVKPHNqTCi+kT4mxFuyiB7ncWclVR/zKawquQOgEH3hMlCfwfuyCKNgLZE3
 NVLbLxTSyNeB2kcxgerHP9//LkrfSYiubOPItZH5qjaXtsnpu9EcIwmiIUzrJ+ej1BR3
 UU3vXJ2WOQIR99nJwhrU+5lCkCK22BLBLkdom7EtkdqwaN6sSEkoVx4/AGnMRq98K4tB
 4cUQeye4NU+DPY3DrTtf41EFrYpIg+471x+W7GMAkgZaDHiTzIXkEhUc1AJrHfFcQGEV
 2qgGRqROA2sMSKMky+2MEusHCHVeKQzinllK6W8j9iDZhhA/MKW0KUjq5OgZGLz7jr/7
 ys6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135185; x=1796739985;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=udXTr+1XrV06uH6BFDCZAsheLUwOT/tgTZYRMDFmWRM=;
 b=wfC17uVjElBaU0DzSHfNTLAtSxOwrmxKexdysMz8RbaWeuYOVHxI9qF/jX2jKsRo5t
 sPjJ0evFh3qd2P07CABW34XsXIaZH732SZOiEn7+rullH6Fv9A3PA67U/JS0HcmwhjCv
 2UdJYcBsQeE/0NOSZfF7gdEOa+Z0rFNZDeIUzRcGGqx0CXPGJLy55r5onN5JYCenFvW4
 mfwe7Me0m6P73WdlH5BA4IzbnP5/8oklTfdpa65cKOhhXNCVvRQCipXzWdRgxBX54NY4
 XbUzqCdOuXic00Gemw9ZIuVGEV+R51Ck+FmAXOSKaWz4JzcXtyOVLSVCC897+GQoD/c1
 na4A==
X-Gm-Message-State: APuU4Z+u19PHWsKZQrjxoZ2J91paU8npHJUN57xbuIKnyAmDQfwaLJ8a
 9v/sM9vl7FGeoitPfCfLszar+dJOgfGRmxMJiwRbQzHt2HhiCJFdqVl/OEBSvkJGa9U=
X-Gm-Gg: AZFdTZeiB01kc6m7cVihSAiuJhQFPdIDqeMQI9et9nXpHfpmCGSpVce17HkZ1GpIuRp
 semcqDZpGonoi0H+15lqzP4JkySlcw47iI9OX+iA+M0+NALTD0LjPSfcbZi4CY42oYLP05gB+SG
 QPcT6C8pxFdNqshaF4SqaGgraZZcmrD0BFrj69e6bzqYv366EILTonO27KFo1qXVDGQnwzSPbi0
 OtBt2AiAySPELPgpVR617wDt6bw9kbZQ8d2VYeH1D+BxVipBzsad7EOuo1Ilj58hMdXJd8uRi6N
 M3GG9bg6zbkmwct10x8WvDIvgq7r43VTJDGCrZpnZVQ+0ySW7JMkY8i00hkqZX/ELFqQQmpXps4
 TTuj7Z3xGne1Yf5X9pYnW8mALXiJp4UTNMh81qlEzOfhG1PXzVFn1mFw1vy1mg1G4VlG1yc8kX9
 2JFKb0BjJz7epwuqlfYwwwY6niFYkE4DhhlJ9DTE5VYhfTYyORPFHaqh/spj80UBKYVhD6QnsUZ
 99ps1JCGdsLwUYqETYOwwxms8wSUVxMrlwn6x7WuQwOpeiOhvp/WOmhqF7/8Q8aU8HO3mjQznb+
 ecw0mbCmpX68nmowdxKApRXDK7eQSKBYZC/Wl8Beq5pz9hYftSou6VmElkIUWD/XFxrFgCG9nI1
 ui+XN9lox/A==
X-Received: by 2002:a05:6122:181c:b0:5ea:d32a:16de with SMTP id
 71dfb90a1353d-5ee8af2495bmr25184790e0c.15.1796135185339; 
 Tue, 01 Dec 2026 06:26:25 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee91a4e0cfsm36130359e0c.13.2026.12.01.06.26.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:26:24 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:25:43 -0300
Subject: [PATCH v2 3/9] riscv: cv1800b: add SPL support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-milkv-duo-spl-v2-3-23f9131f7b73@baylibre.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
In-Reply-To: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, 
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
X-Mailer: b4 0.14.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add SUPPORT_SPL and SPL_CPU.

harts_early_init() enables the C906 caches, using the shared T-HEAD cache
helpers, and the T-HEAD ISA extensions.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
 arch/riscv/cpu/cv1800b/Kconfig  |  2 ++
 arch/riscv/cpu/cv1800b/Makefile |  4 ++++
 arch/riscv/cpu/cv1800b/spl.c    | 29 +++++++++++++++++++++++++++++
 3 files changed, 35 insertions(+)

diff --git a/arch/riscv/cpu/cv1800b/Kconfig b/arch/riscv/cpu/cv1800b/Kconfig
index 75cec6570fc521ec3231aa000b5b4a2a8de5e53e..7d3199c826c8a7c68cc411621694a35d11a7cc5c 100644
--- a/arch/riscv/cpu/cv1800b/Kconfig
+++ b/arch/riscv/cpu/cv1800b/Kconfig
@@ -8,7 +8,9 @@ config SOPHGO_CV1800B
 	select SYS_CACHE_SHIFT_6
 	select SYS_CACHE_THEAD_CMO
 	select THEAD_CACHE
+	select SUPPORT_SPL
 	imply CPU
 	imply CPU_RISCV
 	imply RISCV_TIMER
+	imply SPL_CPU
 	imply CMD_CPU
diff --git a/arch/riscv/cpu/cv1800b/Makefile b/arch/riscv/cpu/cv1800b/Makefile
index da12e0f64e1b8b6c13abafc89633f626c5ff739d..d16211f3a6042f3a3d3e71fd46801d81de6ee718 100644
--- a/arch/riscv/cpu/cv1800b/Makefile
+++ b/arch/riscv/cpu/cv1800b/Makefile
@@ -2,5 +2,9 @@
 #
 # Copyright (c) 2024, Kongyang Liu <seashell11234455@gmail.com>
 
+ifdef CONFIG_XPL_BUILD
+obj-y += spl.o
+else
 obj-y += dram.o
 obj-y += cpu.o
+endif
diff --git a/arch/riscv/cpu/cv1800b/spl.c b/arch/riscv/cpu/cv1800b/spl.c
new file mode 100644
index 0000000000000000000000000000000000000000..b87af791329f24ab149f75a3635029bd8f13c333
--- /dev/null
+++ b/arch/riscv/cpu/cv1800b/spl.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026, Hiago De Franco <hfranco@baylibre.com>
+ *
+ * CSR setup based on the Sophgo FSBL (https://github.com/sophgo/fsbl),
+ * lib/cpu/riscv/bl2_entrypoint.S.
+ */
+
+#include <asm/cache.h>
+#include <asm/csr.h>
+#include <linux/bitops.h>
+
+#define CSR_MCOR			0x7c2
+#define  CSR_MCOR_CACHE_INV		BIT(4)
+#define  CSR_MCOR_CACHE_SEL_BOTH	(BIT(1) | BIT(0))
+#define CSR_MXSTATUS			0x7c0
+#define  CSR_MXSTATUS_CLINTEE		BIT(17)
+#define  CSR_MXSTATUS_MAEE		BIT(21)
+#define  CSR_MXSTATUS_MM		BIT(15)
+#define  CSR_MXSTATUS_THEADISAEE	BIT(22)
+#define  CSR_MXSTATUS_UCME		BIT(16)
+
+void harts_early_init(void)
+{
+	csr_write(CSR_MXSTATUS, CSR_MXSTATUS_THEADISAEE | CSR_MXSTATUS_MAEE |
+		  CSR_MXSTATUS_CLINTEE | CSR_MXSTATUS_UCME | CSR_MXSTATUS_MM);
+	csr_write(CSR_MCOR, CSR_MCOR_CACHE_INV | CSR_MCOR_CACHE_SEL_BOTH);
+	thead_cache_enable();
+}

-- 
2.47.3

