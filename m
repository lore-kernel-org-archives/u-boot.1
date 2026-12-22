Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD082606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 22:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s45zALLq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0EE28605D0;
	Tue, 22 Dec 2026 22:20:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wv8m1k3NHwDt; Tue, 22 Dec 2026 22:20:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B078260A8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797978054;
	b=DhT/cwU+qFHcGhd+mqgbl4IjSMDoqR+YQ7mpmmSzAw0y+i3GRj5PWfvhc8/n1zdx8sUi
	 iV9bP/1ApiFp3mC17eQQzQPDDJuncPicMPqRxJ7YfjXG1Fvpv9U4HcUPNzt+kXXP8Y/LD
	 ZumqocyvYNZTLUHcBWkcUQidBebHYEsRvDZf3+Bb2GO3rn1f5N7SzR2dE7ploPf0uV/WS
	 EJdANyi1xVBJGjE+5MOszDUbqVA0x6meXgtYMoSwWas2Ilugx99po+AwaG4w8ID41znE7
	 Roqyt699dKUZSINl3A4PsMCH8bPjrSj6A0XtqqSNNTgHmFoVaw5Y3wO4LGOnvIGquQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797978054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=litSXdWGmXfsp1DNzEx+n62J1VUg1xCV/4EQAcPrHqU=;
	b=oW25cHNKaYIftLjuHUa0H1xRcf99U+oFzb2QNWLXg0P4tI1OcCjAOFFBNNie3zZ3Yv/+
	 Cysf29lsmVuYCqgZhcJ9Dxu8rvbvPWWrJumN0VHhFv6bG8rpgTU75X0qKKsPluGS27L/x
	 MkcGOsQ0SqFAVAaqufrdFfvuIkqdXz9PW3qvvslzD4qYfmm1LjWU11EzkgiRMfNqDw6ij
	 2n6+8V1xMgUq9W8xgbNiLnhr8h+N0te6Rs1cwSqnVAl/CcP53MEKmI1dQmoO9f7Wz9FxU
	 NZNHxCXp/9aKZ8uJQg/z1HzwgiQMz0GXb3UCJncA5JdA1kNmWETM+mE4g/bSpby2hnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797978054;
	bh=litSXdWGmXfsp1DNzEx+n62J1VUg1xCV/4EQAcPrHqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s45zALLqgBsEedXQK9K4se0M3x10FPqj7v/QKGy6GI9It0pUXQOB37PlJdo9hc52i
	 nYVpMC5Nth1QavhIIix4sSyGSSAeJbMvB4/9j7xtffM2X3pL/DIDMju5FZbsUgwnrj
	 yMx2KmnnUsvZ5mwg4JmT5CoT7TciwWSYrQNLmfqp1LofYY9+lrySblJV3Xp4ZYpY3F
	 ntmvTNQCmnqC0rCjqa2KVvF5WpU3EeJyuwCydrybsHe1phqEzct8eHWedia6c2zrBU
	 q9ABdH0ZiMHkTtFIf76MtLGAle1muBs/VyL6wxnFXvE7agWCtRCrYW8t5nktKr2bzg
	 xKa8cGAWeE4Qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B078260A8A;
	Tue, 22 Dec 2026 22:20:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FB6F6C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 610D280AE6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9RxhHk5zVPcC for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 22:20:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7F28C80AD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=209.85.128.52
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.52;
 helo=mail-wm1-f52.google.com; envelope-from=tanurelinux@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=linux.com
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7F28C80AD1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:48 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso11093255e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:20:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797978046; x=1798582846;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=litSXdWGmXfsp1DNzEx+n62J1VUg1xCV/4EQAcPrHqU=;
 b=RjIuNEkLB+j+SzSvfieOBapcp3vXm1WT8ZP2krGRaKQRorLNSjaIFm3Vmk25g3P3sh
 mc6S4ZEjLbDTgo7r2z5UDNdv7UHIl2udM267OzxInO1SPGNNuQO7RGzsfoEIq2GUbXnS
 clGETZy3Ix7ovPyaCtVa2VxOj795riE3TqgvYWSmuC1CyY1xIjXa9Xz0ucsDqCx+yAvq
 YDeWQLMbFa0JTA/47BdxVVoZv7IHhcde7i4dVqHPc7ZEuY5i6PLo8sb5h8jbHF7B4M4t
 61PKrynKO1nlPO9BKWYlhWnJg+Atyv2U1a3tGyE0LpzUsi4x4O9H3fOChSbhJlMg7Xf4
 vPGg==
X-Gm-Message-State: AB4q+uGANxbtg+IX1IX4obyC6MTY23GSA25bj8euTwUQHwdSuI+cJ5e/
 0/M9xOom63F5BFqjunt8xpTqzgDhvI5XzEYwWBbFP9jD8slbPhnWc1qbGaiXhySn
X-Gm-Gg: AZFdTZdSO3Rn1Nv4IMHHrIjeF6m3UtEM7dd88xxu43c+O+TyMelY4eQ+/4FY9sY6LWi
 qnXimBVfdMBLqS6NMLZbUPo16I/e4BQFDpw7clNphloYA1XY4Vd9s3t/wXsH5ZGOIJmUDq2yUXO
 5rQHfz2iJfQSyMtrMLgiTb67O8AiLvWMZT4CgnlC06adW7T6CGOG4S5//WO4g1EasWkeLVfF8zO
 D1rnYbuCc4hs1k32oCk9rgEMKvvEPYlfwXigksYkoDoeDP+FkBbbLOwNjjhP+fyYFn2aCApPLXP
 zBmpo8RTP4RcMOS9VvDz2nx8Y/VPJrODGDipMWIcch8GPPGcqRUD/x6PH5GflY03j3dWMOVryp+
 eGbznpLB4sXxaGJTWk3ezlGjaXy84IegFiib22oHT4aKfF2rtsRZwYAW6QQjGC0zdds4b3db6w2
 MJ8jItZbhCx3+BCgNhETUcNxLjOrS3DjsJRr8vBFJEEioWUKoSameiEbymgNfa0Zy5WRWAUPONJ
 WORcWvaMCCrI6vqbS6N0DEdQ1uSW1O5oQeGP5Qcbrb6kynTAFEP5NZ6kySduQoL1AI/3tTnLTNr
 qHbpYdxl6iW4oXP/rWOt9+w3PL/O3gDycssn9bHCZiK7JZ87rvmlJVMzDiNAffnPWsqRC9HF5Zm
 D+3CS3LfVhUBM8LN5ZWl8UzVdtQEWmE3H0UDezkpaGKK1hA==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id
 5b1f17b1804b1-4bdcf8d60cbmr62914535e9.19.1797978046278; 
 Tue, 22 Dec 2026 14:20:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm289335375e9.4.2026.12.22.14.20.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:20:45 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: u-boot@lists.u-boot-project.org
Cc: neil.armstrong@linaro.org, sanderson@brivo.com, trini@konsulko.com,
 ilias.apalodimas@linaro.org, funderscore@postmarketos.org,
 u-boot-amlogic@groups.io
Subject: [PATCH v3 2/4] arm: meson: add Amlogic T7 SoC family support
Date: Tue, 22 Dec 2026 22:20:40 +0000
Message-ID: <20261222222042.142681-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222222042.142681-1-tanure@linux.com>
References: <20261222222042.142681-1-tanure@linux.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Amlogic T7 family (A311D2). The vendor firmware starts U-Boot as
BL33 with the watchdog running, so stop it, or the board resets after
about a minute.

Leave 0x05100000 - 0x09000000 unmapped, as the vendor U-Boot does: the
secure firmware uses it and access crashes. Writes to the top 8 MiB of
the first DRAM bank can also fault, so keep U-Boot below it.

DRAM continues above 4 GiB. Pass every bank to the OS, but do not
allocate there, because U-Boot does not map it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm/include/asm/arch-meson/t7.h | 19 ++++++++
 arch/arm/mach-meson/Kconfig          | 10 ++++
 arch/arm/mach-meson/Makefile         |  1 +
 arch/arm/mach-meson/board-t7.c       | 73 ++++++++++++++++++++++++++++
 4 files changed, 103 insertions(+)
 create mode 100644 arch/arm/include/asm/arch-meson/t7.h
 create mode 100644 arch/arm/mach-meson/board-t7.c

diff --git a/arch/arm/include/asm/arch-meson/t7.h b/arch/arm/include/asm/arch-meson/t7.h
new file mode 100644
index 00000000000..a9deb8affb0
--- /dev/null
+++ b/arch/arm/include/asm/arch-meson/t7.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * (C) Copyright 2026 Lucas Tanure <tanure@linux.com>
+ */
+
+#ifndef __T7_H__
+#define __T7_H__
+
+#include <linux/bitops.h>
+
+#define T7_WDT_CTRL		0xfe002100
+#define T7_WDT_CTRL_EN		BIT(18)
+
+#define T7_SECMON_RSVMEM_START	0x05000000UL
+#define T7_SECMON_RSVMEM_SIZE	0x04000000UL
+
+#define T7_USABLE_RAM_TOP	0xdf800000UL
+
+#endif /* __T7_H__ */
diff --git a/arch/arm/mach-meson/Kconfig b/arch/arm/mach-meson/Kconfig
index cf98f4941d9..d4b7823be04 100644
--- a/arch/arm/mach-meson/Kconfig
+++ b/arch/arm/mach-meson/Kconfig
@@ -74,6 +74,15 @@ config MESON_S4
 	help
 	  Select this if your SoC is an S905Y4/S905W2/S805X2
 
+config MESON_T7
+	bool "T7"
+	select MESON64_COMMON
+	select ENABLE_ARM_SOC_BOOT0_HOOK
+	imply LMB_LIMIT_DMA_BELOW_RAM_TOP
+	imply OF_UPSTREAM
+	help
+	  Select this if your SoC is an A311D2
+
 endchoice
 
 config MESON_G12A_SCPI
@@ -107,6 +116,7 @@ config SYS_BOARD
 	default "q200" if MESON_GXM
 	default "s400" if MESON_AXG
 	default "u200" if MESON_G12A
+	default "vim4" if MESON_T7
 	default ""
 	help
 	  This option contains information about board name.
diff --git a/arch/arm/mach-meson/Makefile b/arch/arm/mach-meson/Makefile
index ff9effbbc9e..43430ecb893 100644
--- a/arch/arm/mach-meson/Makefile
+++ b/arch/arm/mach-meson/Makefile
@@ -19,3 +19,4 @@ obj-$(CONFIG_MESON_G12A) += board-g12a.o
 obj-$(CONFIG_MESON_G12A_SCPI) += scpi-g12a.o
 obj-$(CONFIG_MESON_A1) += board-a1.o
 obj-$(CONFIG_MESON_S4) += board-s4.o
+obj-$(CONFIG_MESON_T7) += board-t7.o
diff --git a/arch/arm/mach-meson/board-t7.c b/arch/arm/mach-meson/board-t7.c
new file mode 100644
index 00000000000..366ae2bfde2
--- /dev/null
+++ b/arch/arm/mach-meson/board-t7.c
@@ -0,0 +1,73 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * (C) Copyright 2026 Lucas Tanure <tanure@linux.com>
+ */
+
+#include <fdtdec.h>
+#include <init.h>
+#include <asm/arch/boot.h>
+#include <asm/arch/mem.h>
+#include <asm/arch/t7.h>
+#include <asm/armv8/mmu.h>
+#include <asm/global_data.h>
+#include <asm/io.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+int board_init(void)
+{
+	writel(readl(T7_WDT_CTRL) & ~T7_WDT_CTRL_EN, T7_WDT_CTRL);
+
+	return 0;
+}
+
+void meson_init_reserved_memory(void *fdt)
+{
+	meson_board_add_reserved_memory(fdt, T7_SECMON_RSVMEM_START,
+					T7_SECMON_RSVMEM_SIZE);
+}
+
+int meson_get_boot_device(void)
+{
+	return -ENOSYS;
+}
+
+phys_size_t get_effective_memsize(void)
+{
+	return min(gd->ram_size, (phys_size_t)T7_USABLE_RAM_TOP);
+}
+
+int dram_init_banksize(void)
+{
+	return fdtdec_setup_memory_banksize();
+}
+
+static struct mm_region t7_mem_map[] = {
+	{
+		.virt = 0x00000000UL,
+		.phys = 0x00000000UL,
+		.size = 0x05100000UL,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
+			 PTE_BLOCK_INNER_SHARE
+	}, {
+		.virt = 0x09000000UL,
+		.phys = 0x09000000UL,
+		.size = 0xd7000000UL,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
+			 PTE_BLOCK_INNER_SHARE
+	}, {
+		.virt = 0xe0000000UL,
+		.phys = 0xe0000000UL,
+		.size = 0x20000000UL,
+		.attrs = PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) |
+			 PTE_BLOCK_NON_SHARE |
+			 PTE_BLOCK_PXN | PTE_BLOCK_UXN
+	}, {
+		/* List terminator */
+		0,
+	}
+};
+
+struct mm_region *mem_map = t7_mem_map;
-- 
2.56.1

