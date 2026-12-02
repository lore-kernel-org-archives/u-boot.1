Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FD8606A327
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 03:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=obWYxj2U;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=PBiBYBx7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D78FC60740;
	Wed,  2 Dec 2026 03:44:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gcflzbduwcit; Wed,  2 Dec 2026 03:44:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F8B9606F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796183040;
	b=erULM/67y1cxf3hEj8K6PUvPGQnBHAiEvYwTCA/NY3/V7J1nzEB5+maH4jBsZLxmpqKR
	 ul5gAIF6ic06C7b6OaoCLlg24TILylNQSQrTmlMZY4aw12qOi4zjuVnUvoZeq+Rs9nEzI
	 Jj1q5nogbk80Raf0p3ApijE7Mwh7r/+ij0Abow7J5loeilAQDbAVyvL5BSZeq1w5LV8tk
	 kiXbRw0s0mBHionX3VwTrFZH5gWcUnAGHPc1bH0lT6bnN1i+EO3NPY6yPvPkh2dm2dTXQ
	 xvxkBHqRtF5vcnsUgMgZS0zts8wkV4hOrHM1sFatQ+ZPaDevGa1bX1xhLTyZEDivjkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796183040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dZoCbDqPtliAn/pbB9tt9mDvpSFpGm4v79itubg5Ask=;
	b=GxuyYfHfGNWmBaD1TiVfyaRPwKoLB9e+0djiKRcLiu7Ml51yGlIhEtqoynTKWqLGVKsh
	 nP4vFzYrqQQnSr43oDYVBdhHcItms6L4UKH/V0uedvJ6rXX2l/HysUYgEUaQVDQjr7Hl4
	 yuF2qkghBCCed+vEij5BnIeS7Wntcv9EZuLFdmgWYvExmfUHYpD9clcxZY8ut3Owlz4xq
	 8eTlJXxc3NxtUzSXW8xYC5LJEAyEj+ys5Get3ik7tp5gEToJ0Fsrq1UtAwjN+A1WBbKCS
	 79JR08zK+BIaKSgibppT7Bi3hxjZVT515VF+qP44O+/bzYTWbMAC9NhO/csNZZKxerA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796183040;
	bh=dZoCbDqPtliAn/pbB9tt9mDvpSFpGm4v79itubg5Ask=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=obWYxj2UoZyVlYkJCILIESL9SfCUWT7/DI8EPgz9WOt9vOBHuTI7dwOByGMPZa8QY
	 af38Z4axEQLOIgxYXn1a0BM1vTjVXAOBIUK+7WJ7EqvdSNSN8BNUEL24ydEv+l5nqZ
	 4g/f7H2gT/iqyQUqTa+UkStZf0hgTJ3hFsQC7xFNibQIs4h1aIhR8gtadDeDFnEYom
	 XB0mEUVRQzzaGEO/0BDI9VmdO0zu7HVNb6xaWdIjQrM1AaMLaZZkCDg24F/Nfhlb6s
	 4bh/POmsqDl/HvqsmLAG+3F6LVOCiEgJ1YNME/4Qj1JDfBxlCXwLa6sgXGYF5FNQk4
	 J5dL5EGqyODQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F8B9606F2;
	Wed,  2 Dec 2026 03:44:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 254DD325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:43:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 16FB2400D5
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:43:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mJYjgjc0znCX for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 03:43:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 24D2B40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12e; helo=mail-yx1-xb12e.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=PBiBYBx7
Received: from mail-yx1-xb12e.google.com (mail-yx1-xb12e.google.com
 [IPv6:2607:f8b0:4864:20::b12e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 24D2B40082
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:43:57 +0000 (UTC)
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67db0791748so14390353d50.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 19:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796183037; x=1796787837;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dZoCbDqPtliAn/pbB9tt9mDvpSFpGm4v79itubg5Ask=;
 b=PBiBYBx71+CnSS7wcx3embtL25m9Q0zL+BXd/xNAhXkM7BZkKoT8bSajMee54G94gA
 Mmj9ZkgePAaW0f/E+TU8BF3+BOLaTiR7+DX3oKFkd33Dbtp4pN/D8unVA6ZZYD3lOqNF
 CpQ/YbZZOMXCPo8lV4ci7/f29zt9x7ernnFicIbNSqnv2WMlB6pUmQToUnKeaOGKd2z4
 nZb4Xpo+evEFT9O2Kxct5t6NG8XPqMFOWxdTlZRRoGpQBDzuexuYYi/WjF0gmeBqiGbF
 XL1eX2YyxquVEHr7/CN4DgZEvRkj3HnuQswWlXfSwPwDAkjh19+kVktGEi1cR6NdpKZH
 UF+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796183037; x=1796787837;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dZoCbDqPtliAn/pbB9tt9mDvpSFpGm4v79itubg5Ask=;
 b=W8L2kkUmJoKC4D5MuXjR9McSF/2bcZsM7TNipPOMJhk93jd0hGsX3lbHxZ6uJgiHas
 GtualtUrUN+y604tOWlenGqAILSeifbH+Vem7HS/ROF3dFGOeufD614jhs1rcAvZOjlS
 Sw7Q5uS10AVi5ALYkAinTw6noSsZCu8VYU1G7je4wY5WOTuxEuoRSOoujXbZRiVMQrT6
 XY7vxTJLChlW3RZmj2ZTd9q3Tn37eMLUI5z2Uj0ZfES/q1+Sl80W6EB/Cj8JcKtZobBf
 MaTFI6ikK6hct1SJMe6IJNE6pWcIpooodrNIWStSAMJb+H2BcMUnUEvp8d1jnwaNDErh
 /JJA==
X-Forwarded-Encrypted: i=1;
 AL+hErHiWyd7Xq7SG9gjI/tm8OeijRx+6Z5PnxPfN+6mr47BrdzM2aiDyQOdK6LSWN1csY+BoKX6aBc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/CHkFhYvIUFraKIVBAaRu1QUvM8jN1TbuVin4T5Qce+tnnP62/
 dOvaQLCTS9jZK1uZxkEkFoFFJ2MOQfkoCYbdI5exNIZf7qI4W10rQfDv9ysK5QlwPh0=
X-Gm-Gg: AZFdTZfSqr4CEWAa/9k9q5d5GM6KwgGUlUSz3mKD2FR8sHHUq3QxJMC6hKE2QBr+K2b
 TbmtDaluevypM50i8Sh0NT8qtoqsSD+hd0eu7nW/OqCB9kayAnAgedj3Rl4U2NujmtYrFyTUlyO
 NdH1MpDX/+5p+Xaz4YoSp8K80dH17Fbbr0cVlQ0pf9Lg+318kfaHM8pasOoyd1jLVX31ALBdYgS
 QhC19ZjKZxEjC2xrbsdGV0ZdihHGvkpk9uR4N7NWumCMTsVMkpyRJm+ngQLqLVPsQiEk+roRh8Y
 BUzPcUcp8WQsby8mXOryNZYqtO/G8lK1U4ZKUeI+BdN5xDDlG6st4Ezn/scX8vZn2Ilx3DShHpt
 mEMxBzkBPfJyVrqdSa2eYYJ7ossCkU9Uzq2iC0BWIkuJx+0+hjKULERncFYmqiP5t5osXt+bFkJ
 fUfs1UKczW4yyW5BCFIjjDMJ06bSrcnjxZcZ83cjmxM2vOpMKLJ4NOyZ1rif/C89zYdWu22bmxK
 LfV1vef/vR5CMpghvvffhVba+NLJJqMtkwXbIYXtKIUAyvYoXxe82eCg0q80iybZWrfYy2FXIzf
 w0UCFzUepTa+UF2gyhCCdgHw0AJpxx+1g8JqgawgxaJCOhDSDJhEyip1h/xdu1f36q/qvullc17
 10d1LOI0=
X-Received: by 2002:a05:690e:1446:b0:67c:1fc:2a4a with SMTP id
 956f58d0204a3-67df44556b9mr20418288d50.79.1796183036709; 
 Tue, 01 Dec 2026 19:43:56 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:f185:d25e:ebb6:9af])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df337bfd7sm18170689d50.15.2026.12.01.19.43.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 19:43:56 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 01 Dec 2026 21:43:53 -0600
Subject: [PATCH 1/4] riscv: cpu: Add Tenstorrent Atlantis SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-atlantis-v1-1-0533117f3090@oss.tenstorrent.com>
References: <20261201-atlantis-v1-0-0533117f3090@oss.tenstorrent.com>
In-Reply-To: <20261201-atlantis-v1-0-0533117f3090@oss.tenstorrent.com>
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>, 
 Raymond Mao <raymond.mao@riscstar.com>, E Shattow <e@freeshell.de>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>, Guodong Xu <guodong@riscstar.com>, 
 Stefan Roese <stefan.roese@mailbox.org>, 
 Chris Packham <judge.packham@gmail.com>, Adam Ford <aford173@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce Tenstorrent Atlantis SoC, a riscv soc that will be used by
the Tenstorrent Atlantis EVB board

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS                      |  6 ++++++
 arch/riscv/Kconfig               |  1 +
 arch/riscv/cpu/atlantis/Kconfig  | 14 ++++++++++++++
 arch/riscv/cpu/atlantis/Makefile |  5 +++++
 arch/riscv/cpu/atlantis/dram.c   | 21 +++++++++++++++++++++
 5 files changed, 47 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 33af5ed3075..5600056a35c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1535,6 +1535,12 @@ F:	drivers/net/dwmac_thead.c
 F:	drivers/pinctrl/pinctrl-th1520.c
 F:	drivers/ram/thead/th1520_ddr.c
 
+RISC-V TENSTORRENT
+M:	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
+S:	Maintained
+N:	tenstorrent
+N:	atlantis
+
 RNG
 M:	Sughosh Ganu <sughosh.ganu@arm.com>
 R:	Heinrich Schuchardt <xypron.glpk@gmx.de>
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 386241efd4a..db5eb110e4d 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -134,6 +134,7 @@ source "board/xilinx/mbv/Kconfig"
 
 # platform-specific options below
 source "arch/riscv/cpu/andes/Kconfig"
+source "arch/riscv/cpu/atlantis/Kconfig"
 source "arch/riscv/cpu/cv1800b/Kconfig"
 source "arch/riscv/cpu/fu540/Kconfig"
 source "arch/riscv/cpu/fu740/Kconfig"
diff --git a/arch/riscv/cpu/atlantis/Kconfig b/arch/riscv/cpu/atlantis/Kconfig
new file mode 100644
index 00000000000..51890ba5917
--- /dev/null
+++ b/arch/riscv/cpu/atlantis/Kconfig
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Copyright (C) 2026 Tenstorrent
+
+config TENSTORRENT_ATLANTIS
+	bool
+	select ARCH_EARLY_INIT_R
+	select SYS_CACHE_SHIFT_6
+	imply CPU
+	imply CPU_RISCV
+	imply RISCV_TIMER if (RISCV_SMODE || SPL_RISCV_SMODE)
+	imply RISCV_ACLINT if RISCV_MMODE
+	imply CMD_CPU
+	imply DM_RESET
diff --git a/arch/riscv/cpu/atlantis/Makefile b/arch/riscv/cpu/atlantis/Makefile
new file mode 100644
index 00000000000..5c787d25417
--- /dev/null
+++ b/arch/riscv/cpu/atlantis/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Copyright (C) 2026 Tenstorrent
+
+obj-y += dram.o
diff --git a/arch/riscv/cpu/atlantis/dram.c b/arch/riscv/cpu/atlantis/dram.c
new file mode 100644
index 00000000000..b09123a5a12
--- /dev/null
+++ b/arch/riscv/cpu/atlantis/dram.c
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) 2026 Tenstorrent
+ */
+
+#include <fdtdec.h>
+#include <init.h>
+#include <linux/sizes.h>
+#include <asm/global_data.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+int dram_init(void)
+{
+	return fdtdec_setup_mem_size_base();
+}
+
+int dram_init_banksize(void)
+{
+	return fdtdec_setup_memory_banksize();
+}

-- 
2.43.0

