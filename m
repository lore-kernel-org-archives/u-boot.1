Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10975606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 07:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0VVedJGt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvRRr5mc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CAF56810BA;
	Thu, 24 Dec 2026 07:06:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Udp_uBUikD4; Thu, 24 Dec 2026 07:06:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1BA65810BB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095979;
	b=SFxNXI9E8CHNKRyGHu1dbHYuuo8StotTx4z7panEun5O1MvmXWsjRh0sDLfDpnrD0HGM
	 jVwFJTdZh9duq6kkHkB75wuBVaC1z/JC0vH8V4oQj6RCZU5/UQ//wVk6tJMm3T905Ndh6
	 ICnCbMOCwEufuHk9yR9qwEaxuMmZOIC292pNiNbpvDvZuV4hGbMJCzB2u4t7PaqY5FL5j
	 EZXiX0BNP9Lnrbi3zWHjga3vBzfFSXUTOsKZvLaFpaDyL1IkOkI0SE7sxlot54nY0IC5v
	 S6JqOv1Y4kI7Wpe16L7FGTP65H2QZdlqEvHoiwL03vi2sZPuFIMc/5JvfbYIxyFbisQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095979;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HBlJUN9137UXzZkwViuWHtyXExVv63vCNqBGxQBL6cs=;
	b=sgO5nAhz/qXHQs7095ko/+4jc7k0rIlkUeupgPvLVnxmQdg2NuSDZ+Se+CgNnSBHwTG9
	 Ja9MVEI5mY0oiQAolZrkIUwszPYyXvMUuLTKljARAFleBZKkUCHmq6HZxMRSzkygLuPtx
	 2IL8UwJLx759b2R9GsWqYjncLMC519+bnYmJYPfJX8uJncm+RZ9vLyTwOGRoH+ngr177/
	 o56X+nfhdlzGILn2ASZ/HyO9DrNzoywJpspOJ1PLhEpKEoB/e/1cNVqjEWHzOqbSfJx46
	 GS+3+VnwxIUZQdyW8q7CRClQvIaih6HgftfjP1BuFKuPJuUpevLI9K9nbcZdi1K4M1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798095979;
	bh=HBlJUN9137UXzZkwViuWHtyXExVv63vCNqBGxQBL6cs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0VVedJGtHa3dRQR/UAKp47cmajBRQgEq2FBlCgx6ONoNzkA0+fY/h4j2jCqyKL1F+
	 z6U3ZCiPq7Pia9wD3Kua5X3Cj5aWQdGvX7/+p39nwPeAgw/MRxOXXvnhZAHEtApKqZ
	 jyrrfy0EqPKqkLv6LpgcGkp5vT4SC3wCPeLt2sQMkypTkuiavgV2PB3+rVOpbh1DM4
	 2O8qGXdQAbW+W9hnrQqXEhiWSMVtW3W/xH1drPkq6Kdo/16QG8KEDRjHcBKlzRoWey
	 CbdLvuBEWT1spBq6c0rHjyzKznLOdOg6CINToi8H40+UGVFniFWQGdJbDzoQyLhDrC
	 6vAt+8bwCMwuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BA65810BB;
	Thu, 24 Dec 2026 07:06:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EF5E56C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:06:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D563D40CFB
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:06:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SfhpDEl_sKqE for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:06:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 248E540CD5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=linusw@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dvRRr5mc
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 248E540CD5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:06:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ADAF740819;
 Thu, 24 Dec 2026 07:06:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671961F000D9;
 Thu, 24 Dec 2026 07:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798095971;
 bh=HBlJUN9137UXzZkwViuWHtyXExVv63vCNqBGxQBL6cs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=dvRRr5mcXL9mZWZfAmhRNVawp9lnCz+g6Zy6EBc6+FSjglmPsa2QAGMP1BnxEtFB7
 hcqlb5Gghro++rL7MAonXUltiPHn20VECGW0xXAqp6bj5s/llM/HomoTxh8npTmdI9
 aKCfKI+Bunjw/c5ae7nTlBIVDqEkAqCyO8khMVsmp54HDOZAhXN1A7F+UNc0v8Zch6
 tmT3flX9B5OhHHqLAmKdvi6m8eMuvsnScTd9R6tl4r5OjPXMKqknw9JXitzzdpzU05
 4hxBpVCjYD8t7tyQ4WNfdmnkqkbKh/4wayAuqhaM5h1h5MGvrPmSVsN9tQR3sHLZPz
 VteEoKCaf5bsQ==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 24 Dec 2026 08:06:06 +0100
Subject: [PATCH v3 2/2] efi_loader: Lock down the PL310 on U8500 at
 ExitBootServices()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-stemmy-no-grub-workaround-v3-2-f72135b989f2@kernel.org>
References: <20261224-stemmy-no-grub-workaround-v3-0-f72135b989f2@kernel.org>
In-Reply-To: <20261224-stemmy-no-grub-workaround-v3-0-f72135b989f2@kernel.org>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Disabling the ARM32 GRUB workaround also skips the PL310 lockdown
performed by cleanup_before_linux(). On Janice this causes a data
abort in the early Linux physical-to-virtual address fixup code
after kernel decompression.

Only secure firmware can disable the PL310 on U8500. Use the
existing outer cache hook to lock all ways before flushing the
caches so that no new lines can be allocated in L2.

This leaves the L1 caches and MMU enabled for the EFI stub.
Linux unlocks the PL310 during IRQ setup.

With this change Janice, Golden and Skomer all boot to a login prompt
via EFI without the GRUB workaround.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/cpu/armv7/cpu.c          | 15 +++++++++++++++
 arch/arm/include/asm/u-boot-arm.h |  1 +
 lib/efi_loader/efi_boottime.c     |  2 ++
 3 files changed, 18 insertions(+)

diff --git a/arch/arm/cpu/armv7/cpu.c b/arch/arm/cpu/armv7/cpu.c
index 8082f369ed6b..7dd27af33d88 100644
--- a/arch/arm/cpu/armv7/cpu.c
+++ b/arch/arm/cpu/armv7/cpu.c
@@ -20,6 +20,7 @@
 #include <asm/system.h>
 #include <asm/cache.h>
 #include <asm/armv7.h>
+#include <asm/u-boot-arm.h>
 #include <linux/compiler.h>
 
 void __weak cpu_cache_initialization(void){}
@@ -83,6 +84,20 @@ int cleanup_before_linux(void)
 	return cleanup_before_linux_select(CBL_ALL);
 }
 
+void cleanup_before_linux_no_outer_cache(void)
+{
+	/*
+	 * On U8500 the outer cache hook locks the PL310 ways. Block new
+	 * allocations before flushing, leaving L1 and the MMU enabled.
+	 */
+	dsb();
+	v7_outer_cache_disable();
+	dsb();
+	flush_dcache_all();
+	dsb();
+	isb();
+}
+
 void allow_unaligned(void)
 {
 	v7_arch_cp15_allow_unaligned();
diff --git a/arch/arm/include/asm/u-boot-arm.h b/arch/arm/include/asm/u-boot-arm.h
index aef048708dab..3e3d33573f9b 100644
--- a/arch/arm/include/asm/u-boot-arm.h
+++ b/arch/arm/include/asm/u-boot-arm.h
@@ -27,6 +27,7 @@ void s_init(void);
 
 /* cpu/.../cpu.c */
 int	cleanup_before_linux(void);
+void	cleanup_before_linux_no_outer_cache(void);
 
 /* Set up ARMv7 MMU, caches and TLBs */
 void	cpu_init_cp15(void);
diff --git a/lib/efi_loader/efi_boottime.c b/lib/efi_loader/efi_boottime.c
index bcb01c92cf44..f2ea78ed5c09 100644
--- a/lib/efi_loader/efi_boottime.c
+++ b/lib/efi_loader/efi_boottime.c
@@ -2163,6 +2163,8 @@ static void efi_exit_caches(void)
 	 * 2.04 is still in use.
 	 */
 	cleanup_before_linux();
+#elif defined(CONFIG_ARCH_U8500)
+	cleanup_before_linux_no_outer_cache();
 #endif
 }
 

-- 
2.56.1

