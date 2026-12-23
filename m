Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDFC606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 13:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tweASete
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3AE8D60B91;
	Wed, 23 Dec 2026 13:44:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yoJeM3R8ZJug; Wed, 23 Dec 2026 13:44:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5F24960B83
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798033455;
	b=j4NbN75vpSWf2Nv2hquPvAoGbIRIONLkEQJzej/qFkkG98SrmEYSs036lGAYniXCjZB9
	 GtPefqDuClbue2KEsyUa6/yEXEMkggj95D1G+65TzuU3M+8vngQLp8VGZP9op+gPcLI1D
	 UsieKAQkwe1pv5F/E29j3YpkCmX3IOkTTvQv9hWXBvuB1T4gLRAWO4MA0iijeW2QV8Yws
	 FqWiRd/smsOvvKTvZOGfK4AWhLBj/VlgD5+ctR79FmduARU6wcuWKGFFVixBIHWW+xyb5
	 iOc+c5abjKN2bq1LVDYW0prT/TpL0wf2b262l01lqPbWoogViivs8R6V4tAlekEe5gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798033455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:X-QQ-GoodBg:
	 X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HSvSBKRXsavK9wc9KjnNZ8ZaJtNkFdw3UvE82+NAe7w=;
	b=WhN/xvgbE0s+Z6SQhT7zBzOZ7S3IZDctaTHR1GKyPGIKIDi91jKyqvC2cq3a7PjeJ7+f
	 HWKnfqqKJyk1sfLsletnHmipxVHycbHIlqYXUptqEe9uIW4FuZShYtIroDlhfIjy9nu3J
	 VPi9ImxWeuxA65eaSrSVosYI9OhfcowZ6/n+Y0TL+xnEA5+GFH6gG+uZlxWAtXh03k51b
	 0wikLXa7S89TReYbmO2ydehCGiVZGsWmKKOmYCH94a9qxuDdJ9Ego9sx9XgAMuesUD0xN
	 pjHX6GEJDyc6Pnpn/Hk3R0/AwDEUgauQY5jSiTvRaIm7Bx2ztgSMoZvlT/pYFuKzX2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798033455;
	bh=HSvSBKRXsavK9wc9KjnNZ8ZaJtNkFdw3UvE82+NAe7w=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=tweASetezLwQVb7DTVsphPp4DYcXUZpy/GttpbJcI8kw2iM2xt0mUj3RA1louKyX+
	 qloOed/IMrqWSgIx2KoMrGpyKAn5YdJxS2xIkpkjj9xmNhf/S8aWQYjJfaSi5P/aFX
	 7WC9++TJGGoVGe3SRHZzPKd9IFh/xX9sJ2h/s2n8zt/XKj4vAIslVhIrY5e3dACwf8
	 HE9gpecQHl/7Ewa1zk7tzeP/BVDnNca4yRTtR+a8PBH+PwY8558JWKPYuy0eteLwLp
	 p5p5AVbfSjH53BCxUBojAX5PIvZ4wwRb1ImoQHH2Qss7B6nOmCuNs24/8IL2PFkuVL
	 n4exH7Y0TAvGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F24960B83;
	Wed, 23 Dec 2026 13:44:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D7C95105
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 12:17:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BD2B3402F2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 12:17:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RmGZRtNI1kg9 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 12:17:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 18947402E0
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=54.204.34.129
X-Greylist: delayed 87714 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 23 Dec 2026 12:16:59 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=rustsbi.com
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=54.204.34.129;
 helo=smtpbguseast1.qq.com; envelope-from=luojia@rustsbi.com;
 receiver=<UNKNOWN> 
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 18947402E0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 12:16:58 +0000 (UTC)
X-QQ-mid: esmtpgz15t1798028138t5af5eb80
X-QQ-Originating-IP: JQly8kQRrWLVuO7jaHWjjVXBcu9mZu2IC74cNnu8teE=
Received: from jiangzhouqi-ubuntu-4090-01.. ( [36.110.52.2])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Wed, 23 Dec 2026 20:14:20 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17579230162453877886
EX-QQ-RecipientCnt: 11
From: Zhouqi Jiang <luojia@rustsbi.com>
To: u-boot@lists.u-boot-project.org
Cc: Yixun Lan <dlan@kernel.org>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>,
 Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Kongyang Liu <seashell11234455@gmail.com>,
 Huan Zhou <pericycle.cc@gmail.com>, u-boot-spacemit@groups.io,
 contact@rustsbi.com
Subject: [PATCH v2] riscv: spacemit: k1: Use the generic cleanup_before_linux()
Date: Wed, 23 Dec 2026 20:14:42 +0800
Message-ID: <D2E094145C5CB5F5+20261223121442.1725277-1-luojia@rustsbi.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:rustsbi.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: ODmRr9XAsEUI4GhK5eTIHqEtU00LNdDKydPtN5tYUa2PryWMtMmLtuq+
 nFl0lKknUgSrzqhS4X5hd/zxyAAL6OHjx4xhLJ2UCzUVGeyBocaaYS4iVIETxOYyvIQdF/Q
 HI4EytFTIWzadcOQbGPO3ZsrSHzpKFYzEQxwhV1zdCcdGUlg0FFpreeIPtKl2y7phXzNRKo
 pa5gMBLa/EdU/RqQyK29LSB+L75aTX8uSxcv/B9AelAdy9xwb9fn5WhFQYer4ZXfJvi4TEg
 /G8lgDymvFAlcn6SNZUPPaXHuKkE8kRGQQMW0xsnDbv5qrKKi298+5icl1NwvkwP+A06V2m
 wHnzfFxvc3fYuAlr3qWo+CPXjfoplN7vZZGSox0PsL9+BmUSwA2c3IQDVNMIdSY4jSY6PIm
 xaPDT2k/gEi0TkebNEDQExyLNhzds4PgD7gBE0YIUy6U7BH6yuKSGGMY6ZMCGQEq2ahv/k9
 qR5zCmsBpqZbAEgK3tkXuGmkuDsYqDWKu2VqJUc51/gYGmILhe75BJIFpT4gksaT1PVu7lo
 FRPSjjljFC0Q5krW9flCGDTRe6U0oCxdtdmpbNDSSnGJG5UsJxECny1G570NYIejYSZ3JN/
 KzZIxRcm0mO87vNCqVvHYh2shRPifDlRs15e1FOLjtp8uXoPEIquQFtRG6C+uwiAHQrbEQd
 jynNP1KQCrFChtckzOqyOlzEliUj4QUrtTzBuY35kQDcSNTfBny0Z1Ocl+Yrt8nDiWEdmfJ
 OXyCQ65BP8X5tUZq2p7Pqv87Ml5yEScfx4bg15iOKgXflUPCf/fy689ssY3fa9DSt2Yhsu9
 +DRgUzHuH49Yg153xenPdjD6zIP56RQ6IVMHyuW3IUtLBN1uCQS33gfGOY3GgvO4rDF5VJE
 7eCJx050shCHdTykKB7P9QeS2C1UYme6yOCe/RN0AtRHm8olJyBq/WGV4plSPyB0ncqmTuW
 n1jX7fKkWsJXTAATpwupQAhdwqgr3fVJ2b5X1eQvDhM9oH+8JJKAFiaCf6CcX832OPqw=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Wed, 23 Dec 2026 13:44:01 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

K1 overrides cleanup_before_linux() with an empty function. This
skips the fence.i needed to fetch newly written instructions when
go or booti reuses an address previously executed by the same hart.

Drop the override so the generic RISC-V implementation synchronizes
instruction fetch via cache_flush().

Fixes: 1cd239f44438 ("riscv: spacemit: bananapi_f3: initial support added")
Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
---
Changes in v2:
- Drop the K1 override in favor of the generic implementation and
  move the test results below the commit message, as Yao Zi suggested.
  https://lore.kernel.org/u-boot/ayrQv2-auM44kkqw@pie/

On a K1 MUSE Card running OpenSBI v1.9, I overwrote two instructions
on hart 0 and called do_go_exec() in S-mode. The empty hook gave
stale results in all 4096 trials. The generic hook gave none.

After booti relocated Linux 6.6.63, I primed the entry point with
a routine returning 85 and restored the Image header. The old code
returned 85. With the generic hook, Linux reached /init.

 arch/riscv/cpu/k1/Makefile | 1 -
 arch/riscv/cpu/k1/cpu.c    | 9 ---------
 2 files changed, 10 deletions(-)
 delete mode 100644 arch/riscv/cpu/k1/cpu.c

diff --git a/arch/riscv/cpu/k1/Makefile b/arch/riscv/cpu/k1/Makefile
index bad4f4cf4..6f523735b 100644
--- a/arch/riscv/cpu/k1/Makefile
+++ b/arch/riscv/cpu/k1/Makefile
@@ -3,4 +3,3 @@
 # Copyright (c) 2024, Kongyang Liu <seashell11234455@gmail.com>
 
 obj-y += dram.o
-obj-y += cpu.o
diff --git a/arch/riscv/cpu/k1/cpu.c b/arch/riscv/cpu/k1/cpu.c
deleted file mode 100644
index 41a4a1b95..000000000
--- a/arch/riscv/cpu/k1/cpu.c
+++ /dev/null
@@ -1,9 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * Copyright (c) 2024, Kongyang Liu <seashell11234455@gmail.com>
- */
-
-int cleanup_before_linux(void)
-{
-	return 0;
-}
-- 
2.43.0

