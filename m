Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B9C606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 22:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WNl/DF34
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 699F040A43;
	Tue, 22 Dec 2026 22:20:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id splZ-Fl5VhBu; Tue, 22 Dec 2026 22:20:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8165240A0F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797978056;
	b=kVvi7GWYSXGcQHVPOmx/S/VIe8lxCHZgdUpwKyu5mrCHa/f7SvMULg8rUEDqsCpDnIwb
	 iIzq9nR3VUfL6EJq1N3xZB8Ow9LSpKgP4yGzOLTRbY7tVxIRrCUhH6ZxI+KJkGMIbH7Pc
	 qEQTj2ezG+Y0715pHjn58s9mAwYONgVy5GkxG1AUNHtoRP+nnvQ2WzcfNAr+zFcALvCot
	 8hGzFJ4vsrsAyJg4M+mXhM5BBrPj6RRD0jXHKJmeura+qbr/igWGfdtVUFc1dGIQovk+B
	 tFdv89WMVMh9NDmDa4L+PlGsHD9uDJgC6Q745PGXkg8qvhOVKoWBIJOx41plDmmZETQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797978056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DX7uxERM+Hp8QzEHSmvjQWhwLtpyYi70ckkgA1gnxeg=;
	b=FwK6Od3IHGG2fRi8269vbwoHNmuypRwhL9UeCBHvlxNqLyMTMtqN+G5hha/SfJa5jcY8
	 6UVisyIv5LLmQISEYB91QPe0G2I9XSDDJoXozutBKeP/8/l+u/YCstTPRfOEkko/CAas3
	 sxaIGpDrdcyAx+E0cgmbtHSqaZ1bT/5C03+ys2/0CT3uMJwAT3oPVtM7v3Uw0loHjSK4k
	 ALqNyahk1ofM0iIHcDb7Zq3ZRxaT2C0PyaHUAXV7s+dbXaBm2V5q+FQCOAIC3t6CXiE7U
	 crePKfIgn7sCQdj+izZuLBWg0/JlItTfSL5Io35XWo3TduJjT0ScKIiEUqYNlK4YmBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797978056;
	bh=DX7uxERM+Hp8QzEHSmvjQWhwLtpyYi70ckkgA1gnxeg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WNl/DF34q9Xf+7n5x4X09IjaNAwMl0NxGmIlpd3XMFpN5Ndryu91rKivJXoAcAQH7
	 sJ6ruPP4B2k4Wdgxkaiokth+yHkeDTNpYaWf4QUcHYzN516ZRYwrJGVuEfq1OZUOrG
	 xk2+7/KjFgE/Uk6D9sKWjwHhUPZp01p7VusH3iZ5ixnbDg3ZpWyrHKrQEWOoVJJni3
	 2Rnqnt4kj9urJtEwLhYpAC6AKH3Y1o7uZgV0u55Yvdh1cTGjMbtUZCn1JxbssO5izq
	 JIABeEC2R9/1MjfqiB56m3Tr5NSQMCCW/qzhLOOQAZ8XpbvX/bLD0wm5k4HWFehics
	 VeVOF1pDt5YBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8165240A0F;
	Tue, 22 Dec 2026 22:20:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 84BAE6C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7731080AE6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A19VbBqAhvRW for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 22:20:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 77BE980AD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=209.85.128.43
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.43;
 helo=mail-wm1-f43.google.com; envelope-from=tanurelinux@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=linux.com
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 77BE980AD1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:20:48 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so7056575e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:20:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797978047; x=1798582847;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DX7uxERM+Hp8QzEHSmvjQWhwLtpyYi70ckkgA1gnxeg=;
 b=yB42AaNNJXJGlBsM/qhCB7j4r31+7XkTFcyr6aKOble/dzpDIUzXpnvdlTAMr9opkx
 RCjcSRpDZKVIe/fAn3o2RcBls5IafqJEfuseirCCecJHcOR0DrCDLbBbzM+0Ur0L7sgL
 7OTrWp3miWVv88coqh0flJsOjk/eCCKfS3PBEdCAKig/g/YgkNUZs9mzeCeDZpub0t9N
 BVc9rHK6OaJ9eePsDLJKbz0MmovBw4rYz7f3oz5Qol5EocbUTLi07+I41UkFq07OrYFB
 gBH7cDPKwCnk4RVUcMII8/LxgIcoLKbMqPjdiwvysdPtMVBBgs3T0pmPoXkDJR+UrVbm
 RWcA==
X-Gm-Message-State: AB4q+uEmQUBPcut6FV+KT2iMFeJPmJ4e7cxR7X+Z/Ge1Od4iD/WdUOLM
 fKvCVx+Bm4J5QE5YNKU2l1gKbBnl5pVV5RfhSUH3ebvjHt7LoAJUmu0bFS0q9Qsg
X-Gm-Gg: AZFdTZffSQPK7PP6Ky/MNkaZcDpg8mZt6hYqntiiO4ZSOp5LfcmRTrVe8bVZOohaGe6
 M9YYWcvyOhi+mHaoBUdqP4o6wYLn+gS79BsjqiSsPQIOqzLx9p+JjvlnAdaFF20IeKEWin6wkU6
 XXXf7ANv57ROQqSZEkOpoCtZfMVPbzhy61hf+O75cZJwBCtqz1TC3RjWwrpdzKFRnrvGRyQ0XZg
 KXt+K9M517anFDFT/ZXP0KV/ldsHEfBDz3LNO21RkX/XC7Wc9/hGKCbmqFxZHr6+QHI2O6Np5Bx
 oJQ+oHE7LNoA4RIvyvCTQKAmQgPAIlHviTdio5pZm7R6iLCLBONKnbMAn429L6v/2wlHferttTg
 EXPUZn78ZEuv0rariNrDH26RDc2Hmz0ROIyF4ZKqURwQFnZE/sU0e8lvP40HsNWLYLsEOFStlxf
 29z2trxxw1NwNhUpRvZxOkfdcsaK+u0UwGmOojKsa34cWdxpdIKI9pY3UnI2TNv8JKyrNOF/PUr
 KnLmaSuqk8K4g7azF6NfwpUF8otW6qiKsKXqoKxGu5IFQpNc0kE+jmtZq5D+tgKoO3GayQ1z3rC
 /PCRsfr701Om0LztaOEOw9AQHQNugIluWVMXpSUZT4c/kKXUiMrnv5Qp/3gg2uKpyeFVgoCINAt
 EMukCg4Q5gHKBv4rjRmkIVJ+B3Sgn3sS41oI1F1iMAhlFPQ==
X-Received: by 2002:a05:600c:6016:b0:4bc:39a6:e418 with SMTP id
 5b1f17b1804b1-4bdcf8b9317mr46091545e9.28.1797978047042; 
 Tue, 22 Dec 2026 14:20:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm289335375e9.4.2026.12.22.14.20.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:20:46 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: u-boot@lists.u-boot-project.org
Cc: neil.armstrong@linaro.org, sanderson@brivo.com, trini@konsulko.com,
 ilias.apalodimas@linaro.org, funderscore@postmarketos.org,
 u-boot-amlogic@groups.io
Subject: [PATCH v3 3/4] board: amlogic: add Khadas VIM4 support
Date: Tue, 22 Dec 2026 22:20:41 +0000
Message-ID: <20261222222042.142681-4-tanure@linux.com>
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

Add the Khadas VIM4 (Amlogic A311D2, 8 GB of RAM) with the UART console
at 921600 baud, DRAM and PSCI reset. There is no storage, network or USB
support yet.

Take the MAC address from the efuse, where it is stored as 6 raw bytes,
and make one from the chip serial number if it is not valid.

The image is position independent, so the same u-boot.bin can be started
from the vendor U-Boot or packaged as BL33 in the vendor boot image.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../amlogic-t7-a311d2-khadas-vim4-u-boot.dtsi | 16 ++++++++++
 arch/arm/dts/amlogic-t7-u-boot.dtsi           | 14 +++++++++
 board/amlogic/vim4/MAINTAINERS                |  8 +++++
 board/amlogic/vim4/Makefile                   |  4 +++
 board/amlogic/vim4/vim4.c                     | 29 +++++++++++++++++++
 configs/khadas-vim4_defconfig                 | 27 +++++++++++++++++
 6 files changed, 98 insertions(+)
 create mode 100644 arch/arm/dts/amlogic-t7-a311d2-khadas-vim4-u-boot.dtsi
 create mode 100644 arch/arm/dts/amlogic-t7-u-boot.dtsi
 create mode 100644 board/amlogic/vim4/MAINTAINERS
 create mode 100644 board/amlogic/vim4/Makefile
 create mode 100644 board/amlogic/vim4/vim4.c
 create mode 100644 configs/khadas-vim4_defconfig

diff --git a/arch/arm/dts/amlogic-t7-a311d2-khadas-vim4-u-boot.dtsi b/arch/arm/dts/amlogic-t7-a311d2-khadas-vim4-u-boot.dtsi
new file mode 100644
index 00000000000..eaf9f073050
--- /dev/null
+++ b/arch/arm/dts/amlogic-t7-a311d2-khadas-vim4-u-boot.dtsi
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2026 Lucas Tanure <tanure@linux.com>
+ */
+
+#include "amlogic-t7-u-boot.dtsi"
+
+/ {
+	chosen {
+		stdout-path = "serial0:921600n8";
+	};
+};
+
+&xtal {
+	bootph-all;
+};
diff --git a/arch/arm/dts/amlogic-t7-u-boot.dtsi b/arch/arm/dts/amlogic-t7-u-boot.dtsi
new file mode 100644
index 00000000000..648685e1acf
--- /dev/null
+++ b/arch/arm/dts/amlogic-t7-u-boot.dtsi
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2026 Lucas Tanure <tanure@linux.com>
+ */
+
+/ {
+	soc {
+		bootph-all;
+	};
+};
+
+&uart_a {
+	bootph-all;
+};
diff --git a/board/amlogic/vim4/MAINTAINERS b/board/amlogic/vim4/MAINTAINERS
new file mode 100644
index 00000000000..f356c426eb0
--- /dev/null
+++ b/board/amlogic/vim4/MAINTAINERS
@@ -0,0 +1,8 @@
+VIM4
+M:	Lucas Tanure <tanure@linux.com>
+S:	Maintained
+L:	u-boot-amlogic@groups.io
+F:	board/amlogic/vim4/
+F:	configs/khadas-vim4_defconfig
+F:	arch/arm/dts/amlogic-t7-a311d2-khadas-vim4-u-boot.dtsi
+F:	arch/arm/dts/amlogic-t7-u-boot.dtsi
diff --git a/board/amlogic/vim4/Makefile b/board/amlogic/vim4/Makefile
new file mode 100644
index 00000000000..0cc4078c549
--- /dev/null
+++ b/board/amlogic/vim4/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0+
+# (C) Copyright 2026 Lucas Tanure <tanure@linux.com>
+
+obj-y	:= vim4.o
diff --git a/board/amlogic/vim4/vim4.c b/board/amlogic/vim4/vim4.c
new file mode 100644
index 00000000000..6fd84cb5fe5
--- /dev/null
+++ b/board/amlogic/vim4/vim4.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * (C) Copyright 2026 Lucas Tanure <tanure@linux.com>
+ */
+
+#include <env.h>
+#include <init.h>
+#include <net.h>
+#include <asm/arch/eth.h>
+#include <asm/arch/sm.h>
+
+#define EFUSE_MAC_OFFSET	0
+
+int misc_init_r(void)
+{
+	u8 mac_addr[ARP_HLEN];
+	ssize_t len;
+
+	if (eth_env_get_enetaddr("ethaddr", mac_addr))
+		return 0;
+
+	len = meson_sm_read_efuse(EFUSE_MAC_OFFSET, mac_addr, ARP_HLEN);
+	if (len == ARP_HLEN && is_valid_ethaddr(mac_addr))
+		eth_env_set_enetaddr("ethaddr", mac_addr);
+	else
+		meson_generate_serial_ethaddr();
+
+	return 0;
+}
diff --git a/configs/khadas-vim4_defconfig b/configs/khadas-vim4_defconfig
new file mode 100644
index 00000000000..1de95c20a69
--- /dev/null
+++ b/configs/khadas-vim4_defconfig
@@ -0,0 +1,27 @@
+CONFIG_ARM=y
+CONFIG_POSITION_INDEPENDENT=y
+CONFIG_ARCH_MESON=y
+CONFIG_TEXT_BASE=0x00000000
+CONFIG_NR_DRAM_BANKS=3
+CONFIG_ENV_SIZE=0x2000
+CONFIG_DM_GPIO=y
+CONFIG_DEFAULT_DEVICE_TREE="amlogic/amlogic-t7-a311d2-khadas-vim4"
+CONFIG_OF_LIBFDT_OVERLAY=y
+CONFIG_MESON_T7=y
+CONFIG_SYS_LOAD_ADDR=0x10000000
+CONFIG_DEBUG_UART_BASE=0xfe078000
+CONFIG_DEBUG_UART_CLOCK=24000000
+CONFIG_IDENT_STRING=" khadas-vim4"
+CONFIG_DEBUG_UART=y
+CONFIG_OF_BOARD_SETUP=y
+# CONFIG_DISPLAY_CPUINFO is not set
+# CONFIG_DISPLAY_BOARDINFO is not set
+CONFIG_MISC_INIT_R=y
+# CONFIG_CMD_BDI is not set
+# CONFIG_CMD_IMI is not set
+CONFIG_CMD_CACHE=y
+CONFIG_OF_CONTROL=y
+CONFIG_BAUDRATE=921600
+CONFIG_DEBUG_UART_ANNOUNCE=y
+CONFIG_DEBUG_UART_SKIP_INIT=y
+CONFIG_MESON_SERIAL=y
-- 
2.56.1

