Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27876606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NtCsmgTq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=ATkAXGxU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0767181FC6;
	Thu, 10 Dec 2026 11:33:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gApEkGfcoVty; Thu, 10 Dec 2026 11:33:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4ED4181221
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902386;
	b=HR8y45N+QUnKETDpl3RtsrHilSDYBzOCE2gbZ5iCduKWHoSKlFAqtc+xwZNxCuexok0L
	 sgLODrShLNmmMbm1aLhv6HKBs14Ic6gwb45BaDL+NQXZ9/qcaVGfq22ZDBKIzxgXsPk7s
	 CDOG2ra1ad2YhTd1eJHSwit6ZSNRBsoa2cZK8oa3OYKc8PsJjTy/pJAU/RGNz8OhZBJah
	 Ndgn2xHNIllBdxWnS0hXAcEhMkbsU0jUsRUE4B028AURHZ9Lo7nKYr20Bcc2oBRvmpkur
	 SQa8DOMrROYJ4e6QAGzTuNCf+/KltUa5MGFDW4pey4traEzFW77yaOhquOHl4yNRwXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kymqqtXBSM03WFO/oBC3dmH3cIV7JaJ4lx3A+oeIapw=;
	b=MYc2jqcclO/A9j7LEvZCD2Ch65l7mvBx6laRE/WnZu7Lyi4sSw0oF9Xt/uBXnbRoh8aI
	 Ktwun83Nckqn8ewcmIuNIkTQ+NURrB3He+5dRHl2PGGY9brPJnN578OqlaGahNMyTRqOR
	 9vXf89/Et93j8mcJ4x/fJnOsvm6UZ8NVpQFiPdpq0kJsZOHgmTVThKcg1XP7QkDoFCRPC
	 r/X6x+Kfhvx1qro+RCgeuN6EUBC1D/Osbg7S6acZczaliCWTYtG8F0amRNb4bQmahGaFS
	 9gLdjW2sjXg+1iHNp5+FstQo0Ympbed0AOyX9MFvnUbkvgtJV4KclgjHDQJDOD92RWQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902386;
	bh=kymqqtXBSM03WFO/oBC3dmH3cIV7JaJ4lx3A+oeIapw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NtCsmgTqVTFjv44GBlsLQeRr3W4dgEqSVrmLtU9FNDTT7K7WVEZ/xHwbFTWfvUaLx
	 mkJpda8kqT+ry42hXKD7MDnXnGZI+dqbE1+u9ZzQ5lEg8MfEX0z40v9mkKgSODAtTw
	 Ky1kIn5RkMChhCro5ue46xYdaP8RgBch1HM4TaJy18YhUlqJb66zlDz0nP0GspYTK+
	 FUdfDrTbWiNm45JN1l/9+xbABKa9e8uSAgFPuwrQ0ZhMUNcmhavI5MT/tGZb3j//oC
	 eU0ZxoXlhCXq1b494c09dpQ0Cm2aAFW4zwdg4xtGXhZwLdoxHvMcEYnssvCa0AcBwy
	 E81giOBzujJAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4ED4181221;
	Thu, 10 Dec 2026 11:33:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BB7C4111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ADFBD607BE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y0ijp_3_QVF2 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:33:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 45F3960668
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=ATkAXGxU
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 45F3960668
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:00 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=ATkAXGxUbx3FrmKBfncxsS1vTiud/rkb8X2s5X9S1wlSSEoskADdpgmLIjWgdaAs85D6xJ0N+c3vgeSnMtJ0I5fW0yfvVslHXW/qqEXP2mP6LK8QpvmdveE4uAgkRvboAgIXz1MBL1jPIrhqSXoKq+p/M5Xb8DGGyXVIdN6y1p4=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=kymqqtXBSM03WFO/oBC3dmH3cIV7JaJ4lx3A+oeIapw=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796902362332896.4019210722837;
 Thu, 10 Dec 2026 03:32:42 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Thu, 10 Dec 2026 19:31:05 +0800
Subject: [PATCH v3 2/5] riscv: spacemit: k3: Add SPL initialization support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-k3-ddr-v3-2-291af23695f7@pigmoral.tech>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
In-Reply-To: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io
Cc: Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7950;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=G9WnvcCz5vKX3HyxMib+pLuurU69CgYrlqiQtXPrH5A=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKleqdc/aOo/P2rUuW2yHVXvzxYc7AvS69BLbGq6RlHQ
 kA2G1dRRykLgxgXg6yYIguXv/g/ax2eb0cEWu/DzGFlAhnCwMUpABOZas/I8HXW9sNmMjU3Xhj/
 Fpq05lb5zSuqVxV5T82+/+HDbIv8bBNGhgNvJdkOqs+Yt2ZB94EupT+9n3wLDT79OLoodqrZh2/
 9LzgA
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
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

Add the K3 CPU and board initialization needed to bring up DRAM in SPL,
including early hart setup, M-mode timer configuration, EEPROM-based
memory identification and integration with the RAM driver.

Enable dcache and icache in harts_early_init(), and enable snooping after
dcache. With dcache disabled, the hart lottery's amoswap.w triggers a
Store/AMO access fault on K3. With snooping disabled, SPL has been observed
to encounter a Load access fault during early initialization.

Read the DDR part number from the board's TLV EEPROM, relying on driver
model to probe the I2C bus and apply its default pinctrl state.
Pass the part number to the RAM driver through platform data before
probing it to initialize DRAM. Set the DRAM PMA boundary and record the
RAM base and size in global data.

Loading the next boot stage is not yet supported.

Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 arch/riscv/cpu/k3/Kconfig            |   6 ++-
 arch/riscv/cpu/k3/Makefile           |   1 +
 arch/riscv/cpu/k3/spl.c              |  52 ++++++++++++++++++
 arch/riscv/include/asm/arch-k3/csr.h |  20 +++++++
 arch/riscv/include/asm/arch-k3/spl.h |  11 ++++
 board/spacemit/k3/Makefile           |   5 ++
 board/spacemit/k3/spl.c              | 100 +++++++++++++++++++++++++++++++++++
 include/configs/spacemit-k3.h        |   3 ++
 8 files changed, 197 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/cpu/k3/Kconfig b/arch/riscv/cpu/k3/Kconfig
index 5474ac11243..dee79644b87 100644
--- a/arch/riscv/cpu/k3/Kconfig
+++ b/arch/riscv/cpu/k3/Kconfig
@@ -9,10 +9,14 @@ config SPACEMIT_K3
 	select BINMAN
 	select ARCH_EARLY_INIT_R
 	select SYS_CACHE_SHIFT_6
+	select SUPPORT_SPL
 	imply CPU
 	imply CPU_RISCV
-	imply RISCV_TIMER if RISCV_SMODE
+	imply RISCV_TIMER if (RISCV_SMODE || SPL_RISCV_SMODE)
+	imply RISCV_ACLINT if RISCV_MMODE
+	imply SPL_RISCV_ACLINT if SPL_RISCV_MMODE
 	imply CMD_CPU
+	imply SPL_CPU
 	imply OF_UPSTREAM
 
 endif
diff --git a/arch/riscv/cpu/k3/Makefile b/arch/riscv/cpu/k3/Makefile
index fba4e4b0a3f..6afe6caac69 100644
--- a/arch/riscv/cpu/k3/Makefile
+++ b/arch/riscv/cpu/k3/Makefile
@@ -3,3 +3,4 @@
 # Copyright (C) 2026 Yixun Lan <dlan@kernel.org>
 
 obj-y += dram.o
+obj-$(CONFIG_XPL_BUILD) += spl.o
diff --git a/arch/riscv/cpu/k3/spl.c b/arch/riscv/cpu/k3/spl.c
new file mode 100644
index 00000000000..e8ee32e37fd
--- /dev/null
+++ b/arch/riscv/cpu/k3/spl.c
@@ -0,0 +1,52 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
+ */
+
+#include <asm/arch/csr.h>
+#include <asm/arch/spl.h>
+#include <asm/csr.h>
+#include <asm/global_data.h>
+#include <dm.h>
+#include <ram.h>
+
+#define K3_DRAM_UPPER_LIMIT_ADDR	0x1100000000ULL
+
+DECLARE_GLOBAL_DATA_PTR;
+
+static void setup_dram_pma(void)
+{
+	csr_write(CSR_X100_PMAADDR8, K3_DRAM_UPPER_LIMIT_ADDR >> 2);
+	asm volatile("sfence.vma zero, zero" ::: "memory");
+}
+
+int spl_dram_init(void)
+{
+	struct ram_info info;
+	struct udevice *dev;
+	int ret;
+
+	ret = uclass_get_device(UCLASS_RAM, 0, &dev);
+	if (ret) {
+		printf("DRAM init failed: %d\n", ret);
+		return ret;
+	}
+
+	setup_dram_pma();
+
+	ret = ram_get_info(dev, &info);
+	if (ret)
+		return ret;
+
+	gd->ram_base = info.base;
+	gd->ram_size = info.size;
+
+	return 0;
+}
+
+void harts_early_init(void)
+{
+	csr_set(CSR_X100_CACHE_CTL, CSR_X100_CACHE_CTL_ICACHE_EN |
+				    CSR_X100_CACHE_CTL_DCACHE_EN);
+	csr_set(CSR_X100_SNOOP_CTL, CSR_X100_SNOOP_CTL_EN);
+}
diff --git a/arch/riscv/include/asm/arch-k3/csr.h b/arch/riscv/include/asm/arch-k3/csr.h
new file mode 100644
index 00000000000..a6c3e6af9f5
--- /dev/null
+++ b/arch/riscv/include/asm/arch-k3/csr.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
+ */
+
+#ifndef _ASM_ARCH_K3_CSR_H_
+#define _ASM_ARCH_K3_CSR_H_
+
+#include <linux/bitops.h>
+
+#define CSR_X100_CACHE_CTL		0x7c0
+#define  CSR_X100_CACHE_CTL_ICACHE_EN	BIT(1)
+#define  CSR_X100_CACHE_CTL_DCACHE_EN	BIT(0)
+
+#define CSR_X100_SNOOP_CTL		0x7f0
+#define  CSR_X100_SNOOP_CTL_EN		BIT(0)
+
+#define CSR_X100_PMAADDR8		0x7e8
+
+#endif /* _ASM_ARCH_K3_CSR_H_ */
diff --git a/arch/riscv/include/asm/arch-k3/spl.h b/arch/riscv/include/asm/arch-k3/spl.h
new file mode 100644
index 00000000000..7dda93cfda8
--- /dev/null
+++ b/arch/riscv/include/asm/arch-k3/spl.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
+ */
+
+#ifndef _ASM_ARCH_K3_SPL_H_
+#define _ASM_ARCH_K3_SPL_H_
+
+int spl_dram_init(void);
+
+#endif /* _ASM_ARCH_K3_SPL_H_ */
diff --git a/board/spacemit/k3/Makefile b/board/spacemit/k3/Makefile
new file mode 100644
index 00000000000..67f30a40e6c
--- /dev/null
+++ b/board/spacemit/k3/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
+
+obj-$(CONFIG_SPL_BUILD) += spl.o
diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
new file mode 100644
index 00000000000..ab4ea247c91
--- /dev/null
+++ b/board/spacemit/k3/spl.c
@@ -0,0 +1,100 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
+ */
+
+#include <asm/arch/spl.h>
+#include <asm/global_data.h>
+#include <display_options.h>
+#include <dm/device.h>
+#include <dm/uclass.h>
+#include <errno.h>
+#include <linux/string.h>
+#include <soc/spacemit/k3-ddr.h>
+#include <spl.h>
+#include <tlv_eeprom.h>
+
+#define K3_TLV_CODE_DDR_PART_NUMBER	0x45
+
+DECLARE_GLOBAL_DATA_PTR;
+
+static int read_ddr_part_number(char *part, size_t part_size)
+{
+	struct tlvinfo_header *header;
+	u8 contents[TLV_INFO_MAX_LEN];
+	struct tlvinfo_tlv *entry;
+	u8 *end;
+	int ret;
+
+	ret = read_tlvinfo_tlv_eeprom(contents, &header, &entry, 0);
+	if (ret)
+		return ret;
+
+	end = (u8 *)(header + 1) + be16_to_cpu(header->totallen);
+
+	while ((u8 *)entry + sizeof(*entry) <= end) {
+		if ((u8 *)entry + sizeof(*entry) + entry->length > end)
+			return -EINVAL;
+
+		if (entry->type == TLV_CODE_CRC_32)
+			break;
+
+		if (entry->type == K3_TLV_CODE_DDR_PART_NUMBER) {
+			if (!entry->length || entry->length >= part_size)
+				return -EINVAL;
+
+			memcpy(part, entry->value, entry->length);
+			part[entry->length] = '\0';
+
+			return 0;
+		}
+
+		entry = (void *)(entry->value + entry->length);
+	}
+
+	return -ENOENT;
+}
+
+static int setup_ddr_plat(void)
+{
+	struct k3_ddr_plat *plat;
+	struct udevice *dev;
+
+	dev = uclass_try_first_device(UCLASS_RAM);
+	if (!dev)
+		return -ENODEV;
+
+	if (!device_is_compatible(dev, "spacemit,k3-ddrc"))
+		return -ENODEV;
+
+	plat = dev_get_plat(dev);
+
+	if (read_ddr_part_number(plat->part_number, sizeof(plat->part_number)))
+		plat->part_number[0] = '\0';
+
+	return 0;
+}
+
+int spl_board_init_f(void)
+{
+	int ret;
+
+	ret = setup_ddr_plat();
+	if (ret) {
+		printf("DDR identification failed: %d\n", ret);
+		return ret;
+	}
+
+	puts("DRAM:  ");
+	ret = spl_dram_init();
+	if (ret)
+		return ret;
+	print_size(gd->ram_size, "\n");
+
+	return 0;
+}
+
+u32 spl_boot_device(void)
+{
+	return BOOT_DEVICE_NONE;
+}
diff --git a/include/configs/spacemit-k3.h b/include/configs/spacemit-k3.h
index 39d10059926..ae481a0c7ba 100644
--- a/include/configs/spacemit-k3.h
+++ b/include/configs/spacemit-k3.h
@@ -14,6 +14,9 @@
 
 #define CFG_SYS_NS16550_IER	0x40
 
+#define RISCV_MMODE_TIMERBASE	0xf1810000
+#define RISCV_MMODE_TIMEROFF	0xbff8
+#define RISCV_MMODE_TIMER_FREQ	24000000
 #define RISCV_SMODE_TIMER_FREQ	24000000
 
 #endif /* __SPACEMIT_K3_H */

-- 
2.56.1

