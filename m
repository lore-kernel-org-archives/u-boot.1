Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAB1606A320
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 15:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pgw4K5Ha;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NA/u2dve
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 95D2140712;
	Sat, 26 Dec 2026 15:23:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h-tVwjTSusTP; Sat, 26 Dec 2026 15:23:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C722F4067D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298584;
	b=X8qy7KtazzE3qlZg33RXLUJjTCzq2nqYwkYkbIlIz2S1O5pGTNnqwvXJ17tYWr0qsTNZ
	 uRGBdD0W8XKlN0I+C6uXuAij1dbH6/f71WPP44wWJ6bE1AFp6ZtuLuq6m+u9P6i/UuL+B
	 eb6+4m8Fo3/qgFgK392Xg6LNdlZKjpeSgonGbp55xcR/npjoQJYJ0H58ZTZ2FlP/68mNB
	 0KgAg/NmPFIlyv2QFYAWivDocYIILxqi+LoFOlwgaWo5fa+61CoHL35qmR26iLMFOQKIF
	 yRASvj0q+795chTP5FtERIeAs8dPlr/vaPOzB0J+tdBkDGNnEPAyUPs4Ce1olU08uSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298584;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=uD3J1Gkzk2hwTo1NcKNqHNbAkAtswchZfPN5+bUus5c=;
	b=Ej0FxJwRIUEu7oIYMWqX8RTyWWQkW9JKC78zgsM7eEWfWyXBw9lkugphp2UFpTRd5QXU
	 zBT16LCd9LJrb33XtZkbhWiIHS9th8+aFpezKDN+Bm82b6dPjYatr4qaqE9Co8lIsy/Xb
	 Om4+of4yJEHsbYQoFNYFJS3HyRpoUk+R756iSU1P6LdINjkLK989/En3DeUr9Y1ktNH97
	 qkC/VcYxjkl6/c/f4Mt4GYq3sdGu6hMvAU9x3l20PpOO1a96O8iz4WZjRkfeDTb0jX1bb
	 zXITcLFD56cI3z0YqzVebWAQNf+5OPsResOt2z9cB8QLO1F1oDNw5UC16lmSGTJgseg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798298584;
	bh=uD3J1Gkzk2hwTo1NcKNqHNbAkAtswchZfPN5+bUus5c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Pgw4K5Ha7xG9mGpZs1RZ9hNZN/+mfpXCHYAKFUEcYljRdxV27IHBJdp9lFhq2uuuW
	 sW3RCpqLmyMtKHdemYnhbnKTgo/9lwEe/9ir8l9WG1Yx9UsMqC/BVYAWhhdrdGpsjn
	 wCzZ8LWmfM0Cl8oS0Dn8EEar+4LNNWwaLPogGKzyYC53q/qtaHSeaTTHw2jzP/HaRz
	 QqAJjWybD7IqpyIFmwjHV+Ss/ZOITPGXPSp3CaQGX3GuQZ3HUmebyIWYx3JolHT7K3
	 OkW1GV7U0gndfYt3y5WngG1DFxYOB3sJ69VodDE7Fm4Q8UnrKo0z/bQ6TizCSgW8JF
	 sE+xEhuqgmIWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C722F4067D;
	Sat, 26 Dec 2026 15:23:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B0B27389
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A13A5400E5
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LOm9UU163QY0 for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 23:24:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5AD8140042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+ricardo.pardini.net@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=NA/u2dve
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5AD8140042
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7B1AC608FB;
 Fri, 25 Dec 2026 23:24:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 90C3A1F000DA;
 Fri, 25 Dec 2026 23:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241078;
 bh=uD3J1Gkzk2hwTo1NcKNqHNbAkAtswchZfPN5+bUus5c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=NA/u2dveT0DmcC0QhwGj7Mwi6TdO76s+/oZv0hm7B1yrLc71sMJlsWRPh/dmWWjfM
 SBTziD2PpSQ57lMkjAnltR5/n7thF7e/V2qceAxK+MiU1SszoCIOX/J9hiZYwNylgb
 LJgAQ65kD84ndwrYYCFFUWghHpDfrvQL+I1rXkLLhTuWs5WzsYyel+CsjhzzONanLb
 g7o4Z6edc5tTpqfuXJHmN10kfm4zq1R4UrbMuF9iwxe8ThYlFbfyWk46qtwe8iw45v
 7wuL2wkWmK2IJp4nTno5B71qSflmhxKHNzQ2VQypUkdn0u3szLMN2mGAMYgDMIfvYZ
 D0/QYwC5xh96A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2134757AAF;
 Fri, 25 Dec 2026 23:24:37 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sat, 26 Dec 2026 00:24:32 +0100
Subject: [PATCH RFC 1/6] rockchip: Keep boot mode register across the
 download mode reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-rockchip-download-key-v1-1-8820397a9455@pardini.net>
References: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
In-Reply-To: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Quentin Schulz <u-boot@0leil.net>, Ricardo Pardini <ricardo@pardini.net>, 
 Jonas Karlman <jonas@kwiboo.se>, Johan Jonker <jbx6244@gmail.com>, 
 Tianling Shen <cnsztl@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4814;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=zEHdObE4zA54zQYq5avcLMh7LqemM3WTzpQPSMrx6k0=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrLvsxionGgdu7tQBzSL4Jy3OywJNsNdwVY/IHu
 MABlV3CZEyJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCay77MQAKCRA7Xj/jnsft
 6QtvB/9LfiZ4/EU3zndYtTE8VDDZe3wHr8qHZS0A3k/lnB3ucoulFTfC2wBPW2ScKZ1oWl0Q2u+
 BncoFxmLDubsTK+uWf8IHQs9YyfL1V51+YvS8GejO6g1srPjmfacM2X1IQw6Mi87jWIJoZQDzYc
 /Q0lykxwER0+1sMwYFIEr/G6xzjGukbefR7/nEwBduLw8tqQVrtlAKbbIv39mg4Ly8koWOMTQII
 dMdIkY/5F/bS80ph+FU5yqXVJnfghhYbLktO0HtZLkLG1zMYtmjRmr+jLSZM0AgaejfxPcdWDVu
 fPbUSR3abhi9m3mMcHs3lOP0YlFgWZaFvw4RnM8eEXTyV33P
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
X-Mailman-Approved-At: Sat, 26 Dec 2026 15:22:53 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: ricardo@pardini.net
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jonas Karlman <jonas@kwiboo.se>

To enter BootROM download (MaskROM) mode, U-Boot writes
BOOT_BROM_DOWNLOAD to BOOT_MODE_REG and resets; the first boot stage
(e.g. a Rockchip DDR init blob) checks for this value very early and
returns to the BootROM, which then enters download mode.

On RK3568 and RK3588 BOOT_MODE_REG is reset to 0 when the board is
reset after TF-A has been loaded, so the flag is lost and the board
just boots again. To fix this the SOC_CON1 reg value is reset prior to
issuing a global reset.

Add a weak rockchip_boot_mode_prepare_dnl_reset() hook, called right
before the flag is written, and implement it for RK3568 and RK3588.

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
Link: https://lore.kernel.org/r/20240202001221.531207-1-jonas@kwiboo.se
[rpardini: split the SOC_CON1 part out of the RFC, move it to a per-SoC
 hook with named registers]
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 arch/arm/include/asm/arch-rockchip/boot_mode.h |  7 +++++++
 arch/arm/mach-rockchip/boot_mode.c             |  5 +++++
 arch/arm/mach-rockchip/rk3568/rk3568.c         | 13 +++++++++++++
 arch/arm/mach-rockchip/rk3588/rk3588.c         | 15 +++++++++++++++
 4 files changed, 40 insertions(+)

diff --git a/arch/arm/include/asm/arch-rockchip/boot_mode.h b/arch/arm/include/asm/arch-rockchip/boot_mode.h
index 6b2a610cf4c..e9b7c760e22 100644
--- a/arch/arm/include/asm/arch-rockchip/boot_mode.h
+++ b/arch/arm/include/asm/arch-rockchip/boot_mode.h
@@ -20,6 +20,13 @@
 
 #ifndef __ASSEMBLY__
 int setup_boot_mode(void);
+
+/*
+ * SoC hook called right before BOOT_BROM_DOWNLOAD is written to the boot
+ * mode register, to make sure the register keeps its value across the
+ * reset that follows.
+ */
+void rockchip_boot_mode_prepare_dnl_reset(void);
 #endif
 
 #endif
diff --git a/arch/arm/mach-rockchip/boot_mode.c b/arch/arm/mach-rockchip/boot_mode.c
index 55e9456668a..6feda78ce5d 100644
--- a/arch/arm/mach-rockchip/boot_mode.c
+++ b/arch/arm/mach-rockchip/boot_mode.c
@@ -22,8 +22,13 @@ int setup_boot_mode(void)
 
 #else
 
+__weak void rockchip_boot_mode_prepare_dnl_reset(void)
+{
+}
+
 void set_back_to_bootrom_dnl_flag(void)
 {
+	rockchip_boot_mode_prepare_dnl_reset();
 	writel(BOOT_BROM_DOWNLOAD, CONFIG_ROCKCHIP_BOOT_MODE_REG);
 }
 
diff --git a/arch/arm/mach-rockchip/rk3568/rk3568.c b/arch/arm/mach-rockchip/rk3568/rk3568.c
index 2b1eafee37c..cc593ac3224 100644
--- a/arch/arm/mach-rockchip/rk3568/rk3568.c
+++ b/arch/arm/mach-rockchip/rk3568/rk3568.c
@@ -8,12 +8,14 @@
 #include <dm.h>
 #include <misc.h>
 #include <asm/armv8/mmu.h>
+#include <asm/arch-rockchip/boot_mode.h>
 #include <asm/arch-rockchip/bootrom.h>
 #include <asm/arch-rockchip/grf_rk3568.h>
 #include <asm/arch-rockchip/hardware.h>
 #include <dt-bindings/clock/rk3568-cru.h>
 
 #define PMUGRF_BASE			0xfdc20000
+#define PMUGRF_SOC_CON1			0x0104
 #define GRF_BASE			0xfdc60000
 #define GRF_GPIO1B_DS_2			0x218
 #define GRF_GPIO1B_DS_3			0x21c
@@ -114,6 +116,17 @@ void board_debug_uart_init(void)
 		     GPIO0D0_UART2_RXM0 << GPIO0D0_SHIFT);
 }
 
+/*
+ * TF-A sets PMUGRF_SOC_CON1, which makes the global reset also clear the
+ * boot mode register: the BOOT_BROM_DOWNLOAD flag is lost and the board
+ * boots normally instead of entering download (MaskROM) mode. Clear it
+ * before the download mode reset.
+ */
+void rockchip_boot_mode_prepare_dnl_reset(void)
+{
+	writel(0x00040000, PMUGRF_BASE + PMUGRF_SOC_CON1);
+}
+
 int arch_cpu_init(void)
 {
 #ifdef CONFIG_XPL_BUILD
diff --git a/arch/arm/mach-rockchip/rk3588/rk3588.c b/arch/arm/mach-rockchip/rk3588/rk3588.c
index f69792670d0..4a23121bd88 100644
--- a/arch/arm/mach-rockchip/rk3588/rk3588.c
+++ b/arch/arm/mach-rockchip/rk3588/rk3588.c
@@ -11,11 +11,15 @@
 #include <misc.h>
 #include <spl.h>
 #include <asm/armv8/mmu.h>
+#include <asm/arch-rockchip/boot_mode.h>
 #include <asm/arch-rockchip/bootrom.h>
 #include <asm/arch-rockchip/grf_rk3588.h>
 #include <asm/arch-rockchip/hardware.h>
 #include <asm/arch-rockchip/ioc_rk3588.h>
 
+#define PMU1GRF_BASE			0xfd58a000
+#define PMU1GRF_SOC_CON1		0x0004
+
 #define USB_GRF_BASE			0xfd5ac000
 #define USB3OTG0_CON1			0x001c
 #define USB3OTG1_CON1			0x0034
@@ -175,6 +179,17 @@ void rockchip_stimer_init(void)
 #endif
 
 #ifndef CONFIG_TPL_BUILD
+/*
+ * TF-A sets PMU1GRF_SOC_CON1, which makes the global reset also clear the
+ * boot mode register: the BOOT_BROM_DOWNLOAD flag is lost and the board
+ * boots normally instead of entering download (MaskROM) mode. Clear it
+ * before the download mode reset.
+ */
+void rockchip_boot_mode_prepare_dnl_reset(void)
+{
+	writel(0xffff0000, PMU1GRF_BASE + PMU1GRF_SOC_CON1);
+}
+
 int arch_cpu_init(void)
 {
 #ifdef CONFIG_XPL_BUILD

-- 
2.56.1


