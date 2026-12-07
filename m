Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B79606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L3F6XOBu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=Npi/iR/g
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06E8540733;
	Mon,  7 Dec 2026 18:11:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ZLO-2qzA0xE; Mon,  7 Dec 2026 18:11:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B5E8407FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667068;
	b=BRzSTGHtTSyMkYkUwwQvmtU0XK99ZYTIIjhhUX+JxbUDohbeqELgjjcXYMZKO1ZwqXtT
	 x0QQ1sl44FqbpTWkWIgM/G+ptTvDkI6ECvamxNpbHC/pAZspPPzpod/puTwkIP0sk5rIb
	 PklOH6AAurgSL5AXtoBnW+VdRm1tdCF73xGkENsKIBjoHAeLenXWV0UPjII1ewq6G9LG0
	 Nw1HIVycnAf2i5i7X7LgOJoFtnZlHxxRr5tWVjq100J8pvTxN7Ct4AqSeNKNTMVlQYn/H
	 3u1D/fXiSrNB94r9GI4gleSxvshkTx/pkmvlP8+QHwNjUM6ZKT+CWygW/w1ak1K5jrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=piI0ugvNqKgNm4ybzy+YiQ/8HeJNLEITPTUqXqGheEA=;
	b=EyZi2on7oGSCdIBEuEheAr1m9ZNqAXTsh/+WYdgtQQTb/N4FU5yNyb689CHsDCIkWzG8
	 BT5+EyLk1f3nkQcnau8uav4hJfs5uDm/eOjfyj+ql59ZSboFwazVYdlMhq4iya/cbszOm
	 AEUzywVLB6WyA4827kpX7s/73qJb/flqvzLkEVCivjDvhukyXDecvea0dPJXza7+h4W1S
	 zR4PYAAvIvkwHMB5HS2JPHhJpHVgiaL97k47uJhgT9DInhGqaRI82P30fmN4X+LpHBOA4
	 GKZKiFqjZk5tkdGsiN0CLkx1Y1z1JeaOJTdaD/xytNkEyS5hhItBeDGAgTfmG7c9V0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667068;
	bh=piI0ugvNqKgNm4ybzy+YiQ/8HeJNLEITPTUqXqGheEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L3F6XOBudJG108BN+ICrhQ/WiKRg0CdKiupMnTjPuGfW5a7ft1hImWElwn0FbIaIK
	 MFfIHMEVfTWdLmLYBLWnRKR+M3KnUEdTvnlfleJwX+dhTlHzxdGhpFY0a7dwdNvJ5N
	 iIQ4YEjZfdn1zVxi77wAa/G28f34y5IirruFsmxoLscdsetxnSw+1il0aj3y5BuoNv
	 USvyifCqy0952JTGkgyjbeqIJw773lq3NSYGEAcQJ3PllWhIxOBW64LIZF0t6mPr1Y
	 HendJoPHCYAwTRdRNzZJwB4oXUg4mbqByp4Jnj/oZnx2dFJOrffd5TZZqh6S9FLkiz
	 JPLX36Vo9cBSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B5E8407FB;
	Mon,  7 Dec 2026 18:11:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DE28158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:11:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F3DD6810D5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:11:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TnDnt3chOhQ9 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:11:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 20B26810D1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=Npi/iR/g
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 20B26810D1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:11:04 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Npi/iR/gPZpk1bpocI2/9G1lHZv5lSEmQB3o2z/g/Rg/jFadFpcDYX7fxjy4MJVPWaDD5SD6nlhfhSNUzHRk8ESlFPwb2F9jo1Xmr5d8AFUnhNAwQo3mw+0isFxytKTTdacCHNe8g7hRbWJwSQOaK6FTW60Ad0jA20a4i6znTrI=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=piI0ugvNqKgNm4ybzy+YiQ/8HeJNLEITPTUqXqGheEA=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796667054763499.76792895074107; 
 Mon, 7 Dec 2026 10:10:54 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Tom Rini <trini@konsulko.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v8 18/20] doc: arch: Add documentation for LoongArch
Date: Mon,  7 Dec 2026 18:07:58 +0000
Message-ID: <20261207180800.860744-19-me@ziyao.cc>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207180800.860744-1-me@ziyao.cc>
References: <20261207180800.860744-1-me@ziyao.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Add a brief introduction to LoongArch architecture, some notes on the
implementation, and the toolchain supporting status.

Signed-off-by: Yao Zi <me@ziyao.cc>
Reviewed-by: Simon Glass <sjg@chromium.org>
---

Changed from v5
- Improve the documentation

New patch, no changes since v3
---
 doc/arch/index.rst     |  1 +
 doc/arch/loongarch.rst | 31 +++++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 doc/arch/loongarch.rst

diff --git a/doc/arch/index.rst b/doc/arch/index.rst
index 60c93b3b6640..10903b806d2c 100644
--- a/doc/arch/index.rst
+++ b/doc/arch/index.rst
@@ -9,6 +9,7 @@ Architecture-specific doc
    arc
    arm64
    arm64.ffa
+   loongarch
    m68k
    mips
    nios2
diff --git a/doc/arch/loongarch.rst b/doc/arch/loongarch.rst
new file mode 100644
index 000000000000..93eed74fe666
--- /dev/null
+++ b/doc/arch/loongarch.rst
@@ -0,0 +1,31 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+.. Copyright (C) 2026 Yao Zi <me@ziyao.cc>
+
+LoongArch
+=========
+
+LoongArch is a RISC ISA developed by Loongson Technology. It currently defines
+three variants: a reduced 32-bit version (LA32R), a standard 32-bit version
+(LA32S) for embedded devices, and a 64-bit version (LA64).
+
+Notes
+-----
+
+1. Currently U-Boot only runs on LA64 variant with the highest privilege level
+   (PLV0).
+
+2. CONFIG_ARCH_LA64=y selects support for 64-bit LoongArch variant.
+
+3. U-Boot requires hardware-maintained coherency of different levels of
+   instruction and data caches. It determines the cache topology by reading
+   CPUCFG registers; L2 and L3 caches, if present, must be unified or
+   instruction-only. This is true for all commercial LA64 hardware. Refer to
+   arch/loongarch/lib/cache.c for further description.
+
+Toolchain
+---------
+
+LoongArch is supported in upstream binutils, gcc, and LLVM. GCC 12.1 started to
+support LA64, and GCC 16 started to support LA32.
+`kernel.org <https://mirrors.edge.kernel.org/pub/tools/crosstool/>`_ provides
+pre-built toolchain for both 32-bit and 64-bit LoongArch.
-- 
2.56.0

