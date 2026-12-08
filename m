Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2497606A33E
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vI2Va7b5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPzsN27i
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A928340676;
	Tue,  8 Dec 2026 12:50:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ki_zESEuDExV; Tue,  8 Dec 2026 12:50:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CD4A40660
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734227;
	b=OzWIQaM1HKz8XOSS3Mmdmdk6XU9JmroFBYvRSLbH2BIfhl3PxvBBntP2wkBN9oYg2dS+
	 z5nWmzlwxYpLcQkysXz/B3LvQKpu8t6J55I+3cQAaEqg1zixZ8RMvCOTeBglZyE7KtwFw
	 E4PyuuVw1Pmr/DhxntANkbmmu7pAPA8l/+HPQerXFMH5gYZ6F/QWagG1D0WkeoYCzpPsh
	 SBNiDlwWce/czeyBMo8zFCOy7jmwvB/WO0h2f5WgbVq6f9/uD6/BdPo3lxCiPnzI8EwBc
	 OrFttvaPEb1zK1dy2O6alHk6lF2fQfHAskJoBXp5oKMg1eQMpUpLsHcFAi5L8+T/4Mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Dwid8VXL75GQZZYpeDwk1zXp2LC0qTC1p5KuPJKIQ1Q=;
	b=WE3cH1V7h6SNeF6n/q1s/n4joVNSQndGGsIWeYigKgbl4+GZs4t9ecdGv1ka4EKnGMl/
	 03FOSh7CpK1Px53pAyugN8/SaAOb2p4PUTSTjNRDxdwJ9dzy6OinBja+kKDRKesCW/aij
	 lJQLchn9kPsVHzOytvmlBDd3FUtgzAq9n78URLsrBzPnsllIPAN8r4p1X03k4KAbN874q
	 s7oECtkfRLBcfsgKUc5PuL1LufAR/Y6foefV/5QUrlpNC80bfph1UpxUtzPZ67VymahSC
	 qpBz0g4TGj4f2E4e+nGK76exa0xFsqaHvZwPQUPPHTNKzmJga4f34sT//GHc1UAL3ng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734227;
	bh=Dwid8VXL75GQZZYpeDwk1zXp2LC0qTC1p5KuPJKIQ1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vI2Va7b5GS1wbr7DTcCSeQ8ZNh6oOPTwURrH3YrPwNsgJ2sMoX9MvBWAs+7C72lnL
	 tve2wl9iTBv24ZUUaebUL7DJUgNIQ3IDcbN1tYi3u6y33vbLBYCahHw+6FbcnSHiHO
	 1X02Uj9J7SzNey70NAQsEUlcEeCEWWeNatYaZhjsxiC0q43vqh9/sHWqD+mBySxR8P
	 fX8xf9pYBd+xgECMpza7gG8O23NDDxrAv3VPfGoplUK/tSd9l3YHKpJ9KB8IBT4pkj
	 6HdPxNAbtQfH82Hgp/5g6jzw7jQ6HWxTpXB3Fu+vxKzIgq35a5eLOb1CCVu8nV16v5
	 7sO+Pbxz3UqMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6CD4A40660;
	Tue,  8 Dec 2026 12:50:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A4AAF2FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9682880D5A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cvfpUk_kUZii for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:54:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 604BB80D5B
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=bhargavdas100@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cPzsN27i
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 604BB80D5B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:35 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 7EBF7847D6; Tue,  8 Dec 2026 10:54:33 +0100 (CET)
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com
 [IPv6:2607:f8b0:4864:20::122f])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 110AB844F6
 for <u-boot@lists.denx.de>; Tue,  8 Dec 2026 10:54:26 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=bhargavdas100@gmail.com
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1b589050416so4622353c88.0
 for <u-boot@lists.denx.de>; Tue, 08 Dec 2026 01:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723664; x=1797328464; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Dwid8VXL75GQZZYpeDwk1zXp2LC0qTC1p5KuPJKIQ1Q=;
 b=cPzsN27inrvbQFS9cKgTze7MlLWo47tvez62NQ0jxCI/Gwt7Hvfl6KySxa+cnd35h0
 QkL4nC3t3k6/jDI/CxdqcKz56mu5tJKVC0NrVUOfJwdbj/rm+sqyKbiDM+NKNqS6ueyS
 E+fkOVzKnnUn4K1x8aHBIxvEwCNA6Arec67jpEtvOUtzaQGRuc6A9b4ehL5DC+ItUD29
 6gDFL+W9f+T2E0Rr1HoBUfxI6pk5TiExMv+Dxdg8TmL1/pAw8s6nPPwo1PpVuCWxEXw4
 QEVsCKAaFpRKabarjD9qckOSbwwXfU47Iqfc42c2xT0do66kKmx70dxY6ESFj44qnAc/
 Bzng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723664; x=1797328464;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Dwid8VXL75GQZZYpeDwk1zXp2LC0qTC1p5KuPJKIQ1Q=;
 b=Z4NvrRRYs3R84TPtqpweaHmY7MDAMSURcc1MB+CZOV1Nx2gZLd28bM/cB1qcywx/bX
 sgM28zislEpFqX85fy7XyR31bm6InIpZ+CnqvLXk3ZDPOS5jRXt8m0hC+xGHDgydruID
 YgOeE2OCnfAJKE4fjYR4WfLt61DDGB9hESWiO7be2zq24PwOuFmGTSHQNE5qZsHEA0Hs
 X6NvixDGn+EMF7GWA2vseFoCBikgWaG5pDCZvmb0DEpCAbpbwOf0MvwnZI362vie81fC
 VickrQAZFRx6StEleoQu2hrICWYuOFBdy7vr4J+mYy5IXQkcqWxRA5wVSB4itlKae9ut
 ONlg==
X-Gm-Message-State: APuU4Z+SQt7GYAmy4/J7YN5D7z7TuituD+u1LzJclJwMBmBglLd4dded
 RAm+uOTT9Eprp7suyEQ7cO/UGnh+OiJ1DpX26CZtR8N+9VvY68V7Hoee8mwhX0n/
X-Gm-Gg: AZFdTZfi6k0uDvJzAJoK2un3pCn+bA8L6rO0inpiBcFiE2iOSH4Z+o3wgcbcEm7yYSk
 t79WDEyTGrDit6klbrlDxUgzSWgA+TfKUoAGOP1HxoS/IOMgQZ9srcmlHsvdzIEbOiikUP/myR/
 i6vUJnRQ9A9jOCZ3NvF/DVIS/K4j5R4gLtEU5AFWQZxyyTfhEjZQ/RT1CLa1CXIv8qIMtd8j5NU
 CxrA+NJFq4NLWHwFDYUpQUOAGCpZGMqBNnDZ0nYLK46upymA1NHNFSxtBHIiBXx3Nz6eqdMxN4T
 3fOCsToaXX+0zRp4gLaD9cSTVz9kvaRTxAe42KPzUjsoDLnuNFdZVfBJzhiFccpILMO6MWjV2jm
 CGGIlN0FbASuDAKwSEB+WmLA9lXttDcCjMBoCRfv6+wY/OOPuwyuxn7GoAEFTn+P1aH5lIO5CFB
 G8VyQRgoAKBXiGhQtONlSC0UAHsUP4fOjaDg2qijokxDygFeU9i1s6ilTkNUyrbPH/SR/ZeGZ9N
 a3IYuOTo/rYVe2lkMoHi+B1mmqcPsU+S+mMPtDocDCVQpVPqT1kxxvyYpQLWcYh5jJH7ysRmX4t
 NWsTW6k9THMayZVuz4RCzRTY1QxlKqkIBCwwZeoV6zFhHQ==
X-Received: by 2002:a05:701b:451a:10b0:16f:c9db:c5af with SMTP id
 a92af1059eb24-1b5d70cedffmr12223131c88.11.1796723663980; 
 Tue, 08 Dec 2026 01:54:23 -0800 (PST)
Received: from bhargav-Legion-Y540.. ([49.207.225.166])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm38615854c88.11.2026.12.08.01.54.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:54:23 -0800 (PST)
From: Bhargav Das <bhargavdas100@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, sjg@chromium.org, Bhargav Das <bhargavdas100@gmail.com>
Subject: [PATCH v3 3/5] drivers: timer: Add driver for RP2350 hardware timers
Date: Tue,  8 Dec 2026 15:23:50 +0530
Message-ID: <20261208095355.99398-4-bhargavdas100@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208095355.99398-1-bhargavdas100@gmail.com>
References: <20261208095355.99398-1-bhargavdas100@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 08 Dec 2026 12:50:14 +0000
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

Implement a Driver Model (DM), timer driver for the RP2350 MCU.

Signed-off-by: Bhargav Das <bhargavdas100@gmail.com>
---
Changes in v3:
- Move timer reset and tick-generator setup into the timer probe.
- Initialize only the probed timer and derive its tick divisor from
  the device-tree clock frequency.
- Use the reset ID to identify the timer.
- Add timer binding documentation and a MAINTAINERS entry.

 MAINTAINERS                                   |   5 +
 arch/arm/include/asm/arch-rp2xxx/rp2350.h     |  14 ++
 .../timer/rp2350_timer.txt                    |  38 +++++
 drivers/timer/Kconfig                         |   8 ++
 drivers/timer/Makefile                        |   1 +
 drivers/timer/rp2350_timer.c                  | 132 ++++++++++++++++++
 6 files changed, 198 insertions(+)
 create mode 100644 doc/device-tree-bindings/timer/rp2350_timer.txt
 create mode 100644 drivers/timer/rp2350_timer.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 55e8effe209..b421290349a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1578,6 +1578,11 @@ M:	Bhargav Das <bhargavdas100@gmail.com>
 S:	Maintained
 F:	drivers/reset/reset-rp2350.c
 
+RP2350 TIMER DRIVER
+M:	Bhargav Das <bhargavdas100@gmail.com>
+S:	Maintained
+F:	drivers/timer/rp2350_timer.c
+
 SANDBOX
 M:	Tom Rini <trini@konsulko.com>
 S:	Maintained
diff --git a/arch/arm/include/asm/arch-rp2xxx/rp2350.h b/arch/arm/include/asm/arch-rp2xxx/rp2350.h
index db8bd66ec7c..a97ed48594c 100644
--- a/arch/arm/include/asm/arch-rp2xxx/rp2350.h
+++ b/arch/arm/include/asm/arch-rp2xxx/rp2350.h
@@ -124,6 +124,8 @@ struct rp2350_resets_regs {
 #define RESETS_RESET_UART1      BIT(27)
 #define RESETS_RESET_PLL_SYS    BIT(14)
 #define RESETS_RESET_PLL_USB    BIT(15)
+#define RESETS_RESET_TIMER0     BIT(23)
+#define RESETS_RESET_TIMER1     BIT(24)
 
 /*
  * XOSC (Crystal Oscillator) register map
@@ -320,6 +322,18 @@ struct rp2350_uart_regs {
 #define RP2350_SYS_CLK_HZ       150000000
 #define RP2350_PERI_CLK_HZ      RP2350_SYS_CLK_HZ
 
+/*
+ * Tick generator - see Datasheet section 8.5.1
+ * Each consumer (TIMER0/1, watchdog, etc) has its own CTRL/CYCLES/COUNT
+ * triplet. The generators are clocked from clk_ref, so a CYCLES divisor of
+ * (clk_ref_hz / 1MHz) produces the 1MHz (1us) tick the timers expect.
+ */
+#define RP2350_TICKS_TIMER0_CTRL    0x18
+#define RP2350_TICKS_TIMER0_CYCLES  0x1c
+#define RP2350_TICKS_TIMER1_CTRL    0x24
+#define RP2350_TICKS_TIMER1_CYCLES  0x28
+#define TICKS_CTRL_ENABLE           BIT(0)
+
 /*
  * Atomic register access
  * RP2350 (like RP2040) provides atomic set/clear/xor aliases
diff --git a/doc/device-tree-bindings/timer/rp2350_timer.txt b/doc/device-tree-bindings/timer/rp2350_timer.txt
new file mode 100644
index 00000000000..288d28b33c5
--- /dev/null
+++ b/doc/device-tree-bindings/timer/rp2350_timer.txt
@@ -0,0 +1,38 @@
+RP2350 Timer
+
+Required properties:
+
+- compatible : should be "raspberrypi,rp2350-timer".
+- reg : Specifies the timer register range. Timer 0 is at 0x400b0000 and
+  timer 1 is at 0x400b8000.
+- resets : Specifies exactly one reset from the RP2350 reset controller.
+  The reset must match the timer instance: RP2350_RESET_TIMER0 for timer 0
+  or RP2350_RESET_TIMER1 for timer 1.
+
+Optional properties:
+
+- clock-frequency : Specifies the timer counter frequency in Hz. It must be
+  a non-zero divisor of the RP2350 XOSC frequency (12 MHz). If omitted, the
+  driver defaults to 1000000 Hz.
+
+Example:
+
+#include <dt-bindings/reset/rp2350-reset.h>
+
+timer0: timer@400b0000 {
+	compatible = "raspberrypi,rp2350-timer";
+	reg = <0x400b0000 0x1000>;
+	resets = <&rst RP2350_RESET_TIMER0>;
+	clock-frequency = <1000000>;
+};
+
+timer1: timer@400b8000 {
+	compatible = "raspberrypi,rp2350-timer";
+	reg = <0x400b8000 0x1000>;
+	resets = <&rst RP2350_RESET_TIMER1>;
+	clock-frequency = <1000000>;
+};
+
+The reset controller is referenced by the "rst" phandle. Each timer instance
+uses the same compatible string; its reset ID selects the corresponding
+RP2350 tick generator.
diff --git a/drivers/timer/Kconfig b/drivers/timer/Kconfig
index 2b912302053..48a29edf423 100644
--- a/drivers/timer/Kconfig
+++ b/drivers/timer/Kconfig
@@ -353,4 +353,12 @@ config GOLDFISH_TIMER
 	  It uses the Goldfish RTC hardware to provide a nanosecond-resolution
 	  timer, commonly found in QEMU virt machines.
 
+config RP2350_TIMER
+	bool "Raspberry Pi RP2350 timer support"
+	depends on TIMER
+	help
+	  Select this to enable support for the 64-bit microsecond timers
+	  found on the Raspberry Pi RP2350 SoC. The timer is fed a 1MHz tick
+	  by the SoC tick generator.
+
 endmenu
diff --git a/drivers/timer/Makefile b/drivers/timer/Makefile
index d8b3f2b65d4..659b0b098fe 100644
--- a/drivers/timer/Makefile
+++ b/drivers/timer/Makefile
@@ -37,3 +37,4 @@ obj-$(CONFIG_IMX_GPT_TIMER)	+= imx-gpt-timer.o
 obj-$(CONFIG_XILINX_TIMER)	+= xilinx-timer.o
 obj-$(CONFIG_STARFIVE_TIMER)	+= starfive-timer.o
 obj-$(CONFIG_GOLDFISH_TIMER)	+= goldfish_timer.o
+obj-$(CONFIG_RP2350_TIMER)      += rp2350_timer.o
diff --git a/drivers/timer/rp2350_timer.c b/drivers/timer/rp2350_timer.c
new file mode 100644
index 00000000000..1b8f30ab49a
--- /dev/null
+++ b/drivers/timer/rp2350_timer.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Timer driver for the Raspberry Pi RP2350 64-bit microsecond timers
+ *
+ * Copyright (C) 2026 Bhargav Das <bhargavdas100@gmail.com>
+ */
+
+#include <dm.h>
+#include <reset.h>
+#include <timer.h>
+#include <asm/io.h>
+#include <asm/arch/rp2350.h>
+#include <dt-bindings/reset/rp2350-reset.h>
+#include <linux/errno.h>
+
+#define RP2350_TIMER_TIMEHR	0x08  /* Latched high 32 bits of time */
+#define RP2350_TIMER_TIMELR	0x0c  /* Latched low 32 bits of time */
+
+struct rp2350_timer_priv {
+	void __iomem *base;
+	struct reset_ctl_bulk resets;
+};
+
+static int timer_init(unsigned long reset_id, ulong tick_hz)
+{
+	void __iomem *ticks = (void __iomem *)(ulong)RP2350_TICKS_BASE;
+	/* Timer reset IDs and tick-generator blocks are both contiguous. */
+	u32 timer_idx = reset_id - RP2350_RESET_TIMER0;
+	u32 ticks_ctrl = RP2350_TICKS_TIMER0_CTRL +
+		timer_idx * (RP2350_TICKS_TIMER1_CTRL - RP2350_TICKS_TIMER0_CTRL);
+	u32 ticks_cycles = RP2350_TICKS_TIMER0_CYCLES +
+		timer_idx * (RP2350_TICKS_TIMER1_CYCLES -
+			     RP2350_TICKS_TIMER0_CYCLES);
+
+	/* Validate tick frequency */
+	if (!tick_hz || RP2350_XOSC_HZ % tick_hz)
+		return -EINVAL;
+
+	writel(0, ticks + ticks_ctrl);  /* Disable tick generator */
+	writel(RP2350_XOSC_HZ / tick_hz, ticks + ticks_cycles); /* Set tick divisor (cycles) */
+	writel(TICKS_CTRL_ENABLE, ticks + ticks_ctrl); /* Enable tick generator */
+
+	return 0;
+}
+
+static u64 rp2350_timer_get_count(struct udevice *dev)
+{
+	struct rp2350_timer_priv *priv = dev_get_priv(dev);
+	u32 hi, lo;
+
+	/*
+	 * Reading TIMELR latches the current value of TIMEHR, so the low
+	 * word must always be read before the high word to obtain a coherent
+	 * 64-bit value.
+	 */
+	lo = readl(priv->base + RP2350_TIMER_TIMELR);
+	hi = readl(priv->base + RP2350_TIMER_TIMEHR);
+
+	return ((u64)hi << 32) | lo;
+}
+
+static int rp2350_timer_probe(struct udevice *dev)
+{
+	struct rp2350_timer_priv *priv = dev_get_priv(dev);
+	struct timer_dev_priv *uc_priv = dev_get_uclass_priv(dev);
+	unsigned long reset_id;
+	int ret;
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	ret = reset_get_bulk(dev, &priv->resets);
+	if (ret)
+		return ret;
+
+	if (priv->resets.count != 1) {
+		ret = -EINVAL;
+		goto err_release_resets;
+	}
+
+	reset_id = priv->resets.resets[0].id;
+	if (reset_id < RP2350_RESET_TIMER0 || reset_id > RP2350_RESET_TIMER1) {
+		ret = -EINVAL;
+		goto err_release_resets;
+	}
+
+	ret = reset_deassert_bulk(&priv->resets);
+	if (ret)
+		goto err_release_resets;
+
+	if (!uc_priv->clock_rate)
+		uc_priv->clock_rate = 1000000;  /* Default to 1MHz if not set */
+
+	ret = timer_init(reset_id, uc_priv->clock_rate);
+	if (ret)
+		goto err_release_resets;
+
+	return 0;
+
+err_release_resets:
+	reset_release_bulk(&priv->resets);
+	return ret;
+}
+
+static int rp2350_timer_remove(struct udevice *dev)
+{
+	struct rp2350_timer_priv *priv = dev_get_priv(dev);
+
+	return reset_release_bulk(&priv->resets);
+}
+
+static const struct timer_ops rp2350_timer_ops = {
+	.get_count = rp2350_timer_get_count,
+};
+
+static const struct udevice_id rp2350_timer_ids[] = {
+	{ .compatible = "raspberrypi,rp2350-timer" },
+	{ }
+};
+
+U_BOOT_DRIVER(rp2350_timer) = {
+	.name		= "rp2350_timer",
+	.id		= UCLASS_TIMER,
+	.of_match	= rp2350_timer_ids,
+	.priv_auto	= sizeof(struct rp2350_timer_priv),
+	.probe		= rp2350_timer_probe,
+	.remove		= rp2350_timer_remove,
+	.ops		= &rp2350_timer_ops,
+	.flags		= DM_FLAG_PRE_RELOC,
+};
+
-- 
2.43.0

