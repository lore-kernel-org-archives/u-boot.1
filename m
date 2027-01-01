Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBF5606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 20:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FTRkL3QM;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=C5BgpDfy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3431E40708;
	Fri,  1 Jan 2027 20:43:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3UirAHvWwGud; Fri,  1 Jan 2027 20:43:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 33930406DD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798836238;
	b=lcffrFr/6VXwSqktz49FLe7V5Vbe1KECs/ixjWgWRChBqZQdJkFfRsdoWofrWzt7zR/c
	 6nXfcFjQGaxfw1CUzecMt/c54w+rfkkEaIoWfFlochxC8CU9MobUiA4G1thutper7bMTk
	 8hid52jSLtQ7MXdKt4JYmXSXSwgxF28wi38nTj+cA2gkV2LSiCvIHYT1iaOO2CgapZ7+q
	 m51U/C1o/NQ8U7XDjmjJtd1inw4cUa79YeV1ea8zVBDoSo5VfTzn2K5ZM8iKCSEYHEvEC
	 Bc6iLcOwjiaMneFSNlFk+/5ur/HmRmUPOChNlTP+8BaSNUwdq+Bk7L6JLrrZcPEN3DA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798836238;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tTY3OvEK67mlUVlTn/KvQl+w2Mj7WWoBwaTLuWVJH88=;
	b=VH2MonzfB5fHek3ot9+mkl9AY0XdhoSXfMxYAaEr/dMTtAVVH+pV0jCB5Db+oIBWO/hA
	 8RPTB97YovBz/VzO8BU5VmsyhMreeF3TNc+LSfYWFEr9jv49osv3ZEc4s+RZMIVEc384z
	 usAOEAxCy2/R3pSTeptPOOLZieMH4DYRaP+8JMPEzaj3DhAlJlpNEvNTu7IZw+k2DCFXz
	 GLhmcBT7q7KYMheouxoLXn330hEmSuNEzQccW3GdRZUEG5hyZvbl3HDTv6+LqNkpaQSFx
	 Ppc5TAmoBtGEVjYttIVJqQisTasV1/e89IRIxHM7T5lsYfv5Krl0G2VFa2QwC49A7yw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=C5BgpDfy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798836238;
	bh=tTY3OvEK67mlUVlTn/KvQl+w2Mj7WWoBwaTLuWVJH88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FTRkL3QMZTldBVmjEKtLibY/q2oaWsMnlSmS4ruBK3xHntaWCeCKeMp/Ch+QmUWjp
	 2L9zfJZ5r8HeDYkIrPV6YpEyUWYLWcw5tNbDmFZgSGeBx5Xt3kN0xVjf/he1L/NAaH
	 sheJxj/+g0Dg8xDXwMvbRkfmCfZnsZHJgj+HUWOsunsCN2S7kTWHyM2k1C1AAEkA0g
	 RMjImBybjr2uCA+y3lAutpyQHrLiCKAIR4vUn0nlnMqczk4VqPuCLAf3Y+jOMo3y1D
	 8EdtnV/PAw03HvQYNOvdasP4TuY/UPPmJTXhYUW3TFJ82VOJPubFBNkF6Gd0fpstE7
	 cNVQgoKk+5Kfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33930406DD;
	Fri,  1 Jan 2027 20:43:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 33E86DC7
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 20:43:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 16925406DD
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 20:43:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M3KNhnTVPY1r for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 20:43:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 75076406DB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.121
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.121;
 helo=smtp-relay-canonical-1.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=C5BgpDfy
Received: from smtp-relay-canonical-1.canonical.com
 (smtp-relay-canonical-1.canonical.com [185.125.188.121])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 75076406DB
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 20:43:50 +0000 (UTC)
Received: from LT03.fritz.box (ip-084-119-040-110.um24.pools.vodafone-ip.de
 [84.119.40.110])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id D929F3FD4B; 
 Fri,  1 Jan 2027 20:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798836229;
 bh=tTY3OvEK67mlUVlTn/KvQl+w2Mj7WWoBwaTLuWVJH88=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=C5BgpDfyfLVyc+2vtCRzfqMtvNuKGSLtd9otXPg+CbN00zV2Wt8pBDQeMnEXEtene
 rB217ucBmEf+DKTcS0lnZn12pPtU//QVVhMPLPXSgYB99moWfHkdavGjXFxMkcvIRz
 fi5rN0O9bI3ZwPRJm8cADZQu6QO8WTqtsvpDjfXWLtFharfghZykTzoupLG9k3ud0w
 ydVsgqMzsTdrZhzTadqehNtqIpGqIvFD2/BG/1HinKvD/3bAk3/3pjHQQdH4CwSrvn
 n8zOSOz1HzBjTOtZgJAfFukTVA5YcuKFtbOLo4UU3ulySMjFBY1MEBq9eVclCXI7P+
 ucSLvN4Ai2i9mqRfZFm9zdiPNWjRAUGPnebMde6CW/6ZMuJR4l5EF9ITj2AhWLkzAB
 Rt4JWv9UKHgwxVL0SMkj8WRkyCaGfT02bkZ7HuAxWwnARJA/n5eRmYlrOrPv/uyy08
 4jEJucWRGSMWAfM/9/XMg2hTs1w7DBwigZgdNqXZaDLGMfiIDz92sJLhzllWiYAwJW
 7piiy6O+uLJq+d4pDnEtPAQldJksJCoo9BEH7TTNbImW/BNjOlckvKvondFq+vyxNa
 fZHjWZ1FZYWhNaqvddDJwKzmqG7EdJqlohpqIASC4xadHmgz8utATSBBLhZwAAzyav
 8YYd9F/Eo00U86O/EczNIZ3Y=
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Tim Ouyang <tim609@andestech.com>,
	Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>,
 Casey Connolly <casey.connolly@linaro.org>,
 Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 2/2] riscv: restore boot locks before system reset
Date: Fri,  1 Jan 2027 21:43:43 +0100
Message-ID: <20270101204343.2681171-3-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101204343.2681171-1-heinrich.schuchardt@canonical.com>
References: <20270101204343.2681171-1-heinrich.schuchardt@canonical.com>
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hart_lottery and available_harts_lock live in .data and are modified
during boot. A system reset does not necessarily reload the U-Boot
image. QEMU, since commit 971851b04638 ("hw/riscv/boot: Warn if a ELF
format file is loaded as a binary"), loads an ELF image passed with
-bios only once.

After a reset hart_lottery is still 1. All harts lose the lottery and
wait in secondary_hart_loop, so U-Boot hangs.

Implement sysreset_prepare() to restore both variables.
Write to the image at its load address, as this is what runs after the
reset, not to the relocated copy.

Resets not passing through sysreset_walk_halt(), e.g. by the QEMU
monitor, are not covered.

Reported-by: Tom Rini <trini@konsulko.com>
Link: https://gitlab.com/qemu-project/qemu/-/work_items/5300
Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 arch/riscv/cpu/cpu.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/riscv/cpu/cpu.c b/arch/riscv/cpu/cpu.c
index a65e6951384..7ec216b7a46 100644
--- a/arch/riscv/cpu/cpu.c
+++ b/arch/riscv/cpu/cpu.c
@@ -13,6 +13,7 @@
 #include <init.h>
 #include <irq_func.h>
 #include <log.h>
+#include <sysreset.h>
 #include <asm/encoding.h>
 #include <asm/system.h>
 #include <asm/hwcap.h>
@@ -24,6 +25,8 @@
 #include <linux/log2.h>
 #include <linux/ctype.h>
 
+DECLARE_GLOBAL_DATA_PTR;
+
 /*
  * The variables here must be stored in the data section since they are used
  * before the bss section is available.
@@ -727,6 +730,22 @@ __weak void harts_early_init(void)
 {
 }
 
+#if CONFIG_IS_ENABLED(SYSRESET) && !CONFIG_IS_ENABLED(XIP)
+/*
+ * A reset may restart the image at its load address without reloading it.
+ * Restore the boot locks there, not in the relocated copy.
+ */
+void sysreset_prepare(void)
+{
+	ulong off = gd->flags & GD_FLG_RELOC ? gd->reloc_off : 0;
+
+	*(u32 *)((uintptr_t)&hart_lottery - off) = 0;
+#ifdef CONFIG_AVAILABLE_HARTS
+	*(u32 *)((uintptr_t)&available_harts_lock - off) = 1;
+#endif
+}
+#endif
+
 #if !CONFIG_IS_ENABLED(SYSRESET)
 void reset_cpu(void)
 {
-- 
2.53.0

