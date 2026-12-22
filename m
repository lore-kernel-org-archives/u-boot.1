Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931E0606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 13:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rtS/7+eH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B79D3608F2;
	Tue, 22 Dec 2026 13:57:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zEAo088SScOr; Tue, 22 Dec 2026 13:57:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7D10960902
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797947860;
	b=LwN729kd3dWRqPgv/c1WDFE7MrQIRj4vhmP9SwT0qaTjWIE2Ygp3/MfE35B3qfhHbsf6
	 E/w28JCSp3WXGaJOjhFwu2e4OJ6nzb+Um8Sq1/4/MJgbEMnMlYLl+x5rZNFvhFhgGl70z
	 9cVuAGGoaKdKZzsZcKAwrE/tJd5e8L1QsGCJkDarcRI/LFhMmtU3Sq2oRLQaHvSUv0sDd
	 TNbAzYkqe3lQ4eD8wKyb7g7SuNmhXmny7rBTDJDXZeWCddlEGqvNfKrXeU851R8yYK+Ef
	 fQ6ObMuGRzu156YTaxYxQRdiZ/325y9hEqp88Jy9i2BXA1WgrDFeAUbVZYhM1KOHg6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947860;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-QQ-mid:
	 X-QQ-Originating-IP:Received:X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:
	 EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ybhsuMFzhS2LH7ozZr88F1s+jGeV0r5gW3r/1V0/iT4=;
	b=VvnyUNIm8+TZBgH+7DbIrvAl2SqRREtq3l1EuUQydzoYobntObK4sSMQKHbXW5vKQJhb
	 jY65GVsC7bN2J0y1pSx/YtbxNccwR+05lK4NJcy1OBEboPrJgQAePmHU/Pcbg7h3g3cqf
	 F2FVcOAxuuG/XpscQbL/n6lfSdIWVbkaVwsHiC8/1alJticNt+yLPox2wxVZyj7W1cEwL
	 6gwpezjMghMthseK49phMURgwo7aDO2twLXOlfRu+fb1QLRfaGCtWlxfxROiWRV2z2OLo
	 1Ae/pFSpFLbdApi5SRwxEoOaocSTk5Lmi+U6in2d/kRtZS07xKRpGlE6mJNcs2kSHrA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797947860;
	bh=ybhsuMFzhS2LH7ozZr88F1s+jGeV0r5gW3r/1V0/iT4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rtS/7+eH2Eg8Hish5S81kEWn4BwnkHqtUy/qOhLUfWaIbtke+uJh5f18wBxXrHMQP
	 M/N9g2YzNrwab/Sz6CElak/HYTjEb+wwgezlF2cFf9bYR+qQQYKyHg6T+MB1P8p7lJ
	 ITBOLF5M6rkdbrM8gB1D4HzSxph7l8vsrGwY2/au/BY07p+IZvaYyivmL3qLg7Wk+c
	 JjBLI+wmTkarj4aVqxZHeRtCP0pOnjxQ5KgZS+xBIlvf3fTZiLOofOAfFV1K/9DpHX
	 YWGZ9eGJqvXoaps+vV3YjtfyvVS6JCWhjyDkeCkyeitScGgvDF2xFokHYt8PUSoTj5
	 5NaEKZMXagKag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D10960902;
	Tue, 22 Dec 2026 13:57:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A0F26105
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 11:55:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8678F80E03
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 11:55:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7dkQRE9Y4E27 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 11:55:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0334180DF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=43.155.80.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=43.155.80.173;
 helo=bg5.exmail.qq.com; envelope-from=luojia@rustsbi.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=rustsbi.com
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.155.80.173])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0334180DF3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 11:55:14 +0000 (UTC)
X-QQ-mid: zesmtpgz1t1797940398ta2c452e0
X-QQ-Originating-IP: B1NEWwB2pv8PLuOvPZJm+LobScSrcQvo9dfYshhb/qM=
Received: from jiangzhouqi-ubuntu-4090-01.. ( [36.110.52.2])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Tue, 22 Dec 2026 19:53:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7122520841312213642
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
Subject: [PATCH] riscv: spacemit: k1: Synchronize instruction fetch before
 handoff
Date: Tue, 22 Dec 2026 19:53:38 +0800
Message-ID: <2092ED2014B02E76+20261222115338.1530096-1-luojia@rustsbi.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:rustsbi.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: ODmRr9XAsEUI4GhK5eTIHqE0Se0SGwlREmlX9DPid9LovzhXONYXSlnp
 whRQPXm5tGpI0ckzGtrx3yK8xoUudI47Ken8lrY1GQpmPZ8gArsLTESqH7wugbBbXeRSp/6
 x2e5m6oehOk7IARQtxIDkQ1q2cuGUUcj7HLkUcAk3dgyOILy7QoU/4YzK9JTtct65jojy+N
 6l165v0hmnnNlhU2e4c8VmkDZzGs7kl7rom9oTY1+ZpOZx8//kpg8ldnAoqaZeytjN54h0q
 kG3QSocnVnDVYVQ3vECyg0+sgdC/lUeYLY5SlF80jgugO1MHYWoVtm/5nRyaaax8IHLL5G1
 dLzQNGY2jsX/5AK2lxY78wi67/pu0ZedVCjdTLIvybiulzgJ8/HW2rGbzBal3z8tx/C4Tbp
 7vVW7vrpGrvp9h+bc6oSOLJlfaJ4myui/6gLDJXPjT6bzxboQN4VLGqI9x6w6UnsihIfnSL
 9GnHhGYF/bv9f7vmRS7c+ah0bWU3fB5e5+3LSqnl11Fspuyyj0K2iB/BWsIBKtgTSA4b60R
 3X5nqoZZ00rrECKztzUFEUSHf6nfvBr4+oRjW6rx8ZJtYjUk1tz9VzVRYpB89QF/b8swhYj
 vTVVAx4myGD66iW3d621fpZRc1+ot6NAVgtM5FyXeFSETHcSWuoqwfxyrqXNaKMC9MSj0Oe
 7T2oKp+bkGH5kJtdbUrtchdvPEHOjQqnlapkCObbmBv0fIx5lYK2hjdD+3kB6IlEc73ap7X
 KV+hqWafVWUFSJ04kNhIvARBMmyI4nLPxh3CMYXqKZifVqwUUEQT6nqT/y5lI0f41aru/4X
 avvbmrptq10Z/Q4tJ6WNQhIiypVof0RQS6YSBHBz2xsj3OuepTN4OmmkquEI/l+2F5Qcjxt
 5aXwB5wfWmaa4b2lMPVmtOrg1oIwhBmyAD955V6L+Q5FmXh0jCIJRe6ai0Nr8y+MXxHyw9v
 vHycqRerEI6MIdlNR7nA3wRTN0aiYSgZROhO6OM4z9e/Tkg==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Tue, 22 Dec 2026 13:57:35 +0000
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

The K1 override of cleanup_before_linux() returns without synchronizing
instruction fetch. Reusing an executable address can therefore cause
the hart to execute stale instructions when starting an application
via go or booting Linux via booti.

On a K1 MUSE Card running OpenSBI v1.9, do_go_exec() in S-mode
returned stale results in all 4096 trials. With the Linux entry point
deliberately primed after relocation, booti also ran stale code.
With fence.i, all 4096 trials returned the new result, and Linux
reached userspace.

Call invalidate_icache_all() before handing off control, as the generic
RISC-V implementation does via cache_flush(). This works in both
S-mode and M-mode.

Fixes: 1cd239f44438 ("riscv: spacemit: bananapi_f3: initial support added")
Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
---

On hart 0, I rewrote two instructions at 0x2700bc. Substituting
a 32-bit nop for fence.i reproduced both failures. I also
confirmed both on the RustSBI 0.4.2 branch at commit 4ad51418.

I primed the Linux 6.6.63 entry with code returning 85, then
restored the Image header. Without the fix, the kernel entry point
returned 85 instead of starting Linux. With fence.i, Linux ran /init.

 arch/riscv/cpu/k1/cpu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/riscv/cpu/k1/cpu.c b/arch/riscv/cpu/k1/cpu.c
index 41a4a1b95..c10400d36 100644
--- a/arch/riscv/cpu/k1/cpu.c
+++ b/arch/riscv/cpu/k1/cpu.c
@@ -3,7 +3,11 @@
  * Copyright (c) 2024, Kongyang Liu <seashell11234455@gmail.com>
  */
 
+#include <cpu_func.h>
+
 int cleanup_before_linux(void)
 {
+	invalidate_icache_all();
+
 	return 0;
 }
-- 
2.43.0

