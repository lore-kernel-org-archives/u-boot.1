Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD7E606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 10:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CVvax8oU;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=QtJ2Mwcc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99B8B40A61;
	Sat, 26 Dec 2026 10:35:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id deKLsxTxsQrU; Sat, 26 Dec 2026 10:35:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5B78A40744
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798281320;
	b=KelQH4Pg0TSl4zol3/k3qXMYHM9T2ZJJaM/FjtxnwjA7ZfRhRQvcLmExPy3XM7om5O/Y
	 ZFrRbz7XkOeGdEVaP0dIbJkCHc9CsK9GB3eHIllnsv6JFuX55qwkGjQZ3al88T31UZvLY
	 CUPsotA0Yi1rQaI5RhQLvhZfIYkxVvMeCBaD9BTeot8lfv0ym4N1oLjVsBFy5wK5aQlhS
	 S5jJic2S9awmCs5lRBhhJFASKlWi0H6NB0e7ziipApkcPMQZKhPawX08uv+H3x8a8mlSa
	 ZG7RP+C0d7F8EiVfRKUfh46DiYW1vw7kcFDq0vOEeXl9Np/JYFBlm7fkS3faiHDdBaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281320;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+FzF1MJTh5LHZdRuvuuIMD9eT3umMzMJ3MuWbHY9kfY=;
	b=BmRnPGRU2rCLn5c+pfR6RTn19YD9H+ZOaqXfhwLVh5PRgEX/R8o2BdL3ksAVWj6JbNMe
	 3raJG6KBQGNwVtmyGr9m6sOBZPMPFZfoZTqGGDMoEfWO3q4MPbQGHroyDsxuhODbva1LC
	 suRHKfoShPWOdIPEQPNlqDkOIZZbM7hq2Cq8k+oASDzKJggLi5HV+X+MzeY1qDsyVenYx
	 1rOeao/us4KkteUBvf+gEZ9r2orzPwLPkq/KyBRsHxmf2/sY+qYtHx4oe+hYLYyPe8u0u
	 HysKazWSMoqRgH9CZjTAtVC+mrU12cTZs8C7fYLzI0P/08pfJN5YD8Jpj72tdkFjm1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798281320;
	bh=+FzF1MJTh5LHZdRuvuuIMD9eT3umMzMJ3MuWbHY9kfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CVvax8oUwjYi5lvJF1Nc1pAtpVE3/DkJxcfuEBkVZ7ucvROS4rVnwjgvQfJs089UR
	 /6cypgDKhjew8Zyv/leTrx+cU/YmfBIsgw9wRR5HHzuZqVaBvh43dGmeXpgHzoDbuH
	 2BxExFpo2MKuOfsIubTtixq7UX2oqlJ2pXmZ9yZpJPUS4LEnBagmHFBjaYaXI47GMO
	 sxozl3Yhm/4zbMvcyDdR5At5gXOyDROqs9vT6Buivw4WG9qv7Wr4vvBVrnzjnQCRpP
	 wNm8kovUC2nBqEnRxqmhYiZycAAYE3qZcPyrx1nzcqUm+pMb1OakVj4mVS96aKc5KP
	 xifq+vxq9ljfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B78A40744;
	Sat, 26 Dec 2026 10:35:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 12DF56C
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ECA3F400E4
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sy5cSby7txHU for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 10:35:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5C786400DC
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=QtJ2Mwcc
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5C786400DC
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:17 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=QtJ2MwccH/qP5sQeEAjLbU0T5cBEkuSFeCJtsF9KrVTrCOGV4zeKo4FWPU3StvLvxe6pZUEDC6HXP5Wz/YG1juzf3oLpkDHts9LDwvnH2fxD0Qpsqsb8vRrZEGkDLtgL7AmHWReKH1NEgljx5RaH7hSJgB1P7FZQPNvitbRo2mo=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=+FzF1MJTh5LHZdRuvuuIMD9eT3umMzMJ3MuWbHY9kfY=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798281289258595.5536500119102;
 Sat, 26 Dec 2026 02:34:49 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Sat, 26 Dec 2026 18:33:16 +0800
Subject: [PATCH v2 3/7] riscv: spacemit: k3: spl: Enable Zicbom cache
 maintenance
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-k3-fastboot-v2-3-9e0ea0249e6a@pigmoral.tech>
References: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
In-Reply-To: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

harts_early_init() already enables the hardware I-cache and D-cache,
but generic RISC-V SPL does not call enable_caches(), leaving
zicbom_block_size at 0 so flush_dcache_range() and
invalidate_dcache_range() are no-ops.

Enable CONFIG_SPL_BOARD_INIT and call enable_caches() from
spl_board_init() after BSS is cleared, so Zicbom cache operations are
initialized in SPL.

Reviewed-by: Yixun Lan <dlan@kernel.org>
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 board/spacemit/k3/spl.c       | 7 +++++++
 configs/spacemit_k3_defconfig | 1 +
 2 files changed, 8 insertions(+)

diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
index 7d03baca0c5..1022a39a8ea 100644
--- a/board/spacemit/k3/spl.c
+++ b/board/spacemit/k3/spl.c
@@ -6,6 +6,7 @@
 #include <asm/arch/spl.h>
 #include <asm/global_data.h>
 #include <asm/io.h>
+#include <cpu_func.h>
 #include <display_options.h>
 #include <dm/device.h>
 #include <dm/uclass.h>
@@ -116,6 +117,12 @@ int spl_board_init_f(void)
 	return 0;
 }
 
+void spl_board_init(void)
+{
+	/* Initialize Zicbom block size for SPL cache maintenance */
+	enable_caches();
+}
+
 u32 spl_boot_device(void)
 {
 	u32 mode = readl((void __iomem *)K3_BOOT_MODE_REG) & K3_BOOT_MODE_MASK;
diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index 571f1b8032e..04c2a20215f 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -41,6 +41,7 @@ CONFIG_SYS_PBSIZE=276
 # CONFIG_BOARD_INIT is not set
 CONFIG_SPL_MAX_SIZE=0x40000
 # CONFIG_SPL_BINMAN_UBOOT_SYMBOLS is not set
+CONFIG_SPL_BOARD_INIT=y
 CONFIG_SPL_SYS_MALLOC=y
 CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
 CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x102400000

-- 
2.56.1

