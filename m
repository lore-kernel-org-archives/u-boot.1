Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC448606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 05:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JaI19N7a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=jqfljFc/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3D658207A;
	Wed, 16 Dec 2026 05:10:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0b1m3pJWH351; Wed, 16 Dec 2026 05:10:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 70B2B81FD5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797397856;
	b=K2SMN/bEd9+S7COji2hdFydbD+NNAd2Ju8g0IXdDletqo9K3Yd2G10JLVtj6qbTht3LW
	 lKz57to8C+OHXr0auIntgud35vrjzVkGlEWn5Ct9N/LQJiJTmsNW7zysS8xbt+s8/OB57
	 QqVIKiaFgAkDJDRIFYDk6eermH2lgZotJwAmp7bbD9bAxvtPCJS1UrsM0G5L48l/mIyo4
	 XL6lxOgVRg2M/YTz5RErSZc3flo3zh8bQh2gEW8LgOAUBXECAPuY5UX6JIV+cuiJIUwRW
	 N5AtbtapWj/nETCoIGyqwLSmeA1Z1VyBDjPNGDjj0Fn4R0Ovi4RrsBnk4utfloyb5dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797397856;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tcKz/VncxFm9aPEPB55C97Gs0kucE6iFdOFIJbGEPd4=;
	b=fSvoGriLO6DOxNpF9xXs7O3/bRR9o7eN8QLWfKt71QUYfjbCcQc3b4v6jBZGPDVF4Nhd
	 pJr0tufuuryAXN/m0MDzP9rL4dLG0e0LZ96oBCTQSnOBkv11fZeSqwMxQPGf8gdh1M+eF
	 fSpaRg5vVkADVPUbLgCSASKi5bZShbEseRT1miKhFZD5Qp27yQuJhoyDVK04pPZPJg0hb
	 38slgG9UcUu9VhiJJPYxZb4O/NN+E9q/LU5KYoRCeM1MQhJ+13KWtZUjCJU6pBgfl7IZ1
	 DSArDJABbm21qf5rSXiKI5RciiYgqS+9E0gHVbRgN+JrsddrPBlF49+9buJWjAqSfKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797397856;
	bh=tcKz/VncxFm9aPEPB55C97Gs0kucE6iFdOFIJbGEPd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JaI19N7a6r7exbeZOqZlQQR3lMz6r0r5oMglBym1SMkaMvefmefZbooX3Wz8lCa1j
	 2aYJQC+xK4SR/fx5uJ4pXcf/56DMSdA03DjkDuW7CoHHinAmJKYI6RSwnPUccWBBh1
	 yqixZTjsl1HJoao+vhXkRNcK66mnRcbxcEdlO5OOhrK4Ui4ZXQsa4D0OOrYfpXFm9J
	 jQuDk2w0hF+Zfr67Ip1jDz7F9QWpK4/IUkWBVMNQjNapRYIraRPCt3sVs3+0jP4DQb
	 u294FFbGEfLSSs7XRUYnQFiLCrqkaTgEKJqIAazOh2XTMgh3kcewh+veTrDHf1n5NR
	 B+95r9PG6YC7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 70B2B81FD5;
	Wed, 16 Dec 2026 05:10:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A94CFD7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A732640EBC
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q61dV5wuTg6U for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 05:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 08D2240EA5
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=jqfljFc/
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 08D2240EA5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:51 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=jqfljFc/E5o3NJVS0yu9Fq105HqN75XKRpcdKZAPNsp9Qe4yutMAw/n8COn6X8dirKU+QWsfYPt9RwitIwXQqEY4iMgOdOCMEYcJV/AzB0WOnm1XmSiZ5/v2JvYAHrKmMA+XBvUZ8HegHbYGWyGTZoEKuWeC4uZ0tgv6OaoM1Sw=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=tcKz/VncxFm9aPEPB55C97Gs0kucE6iFdOFIJbGEPd4=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797397830046249.38716857333736; 
 Tue, 15 Dec 2026 21:10:30 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Wed, 16 Dec 2026 13:09:36 +0800
Subject: [PATCH 3/6] riscv: spacemit: k3: spl: Enable Zicbom cache maintenance
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-k3-fastboot-v1-3-52556f105a5f@pigmoral.tech>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
In-Reply-To: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1677;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=7Kwq5u6+HJFmBYEZgjkvjCyap2WLxWarnHxVhEzluLA=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVZCXEr5633uxxSqv26bbF/JrFTfuyDaM0b3mxZtsF7
 /WzU37UUcrCIMbFICumyMLlL/7PWofn2xGB1vswc1iZQIYwcHEKwETmHWJkmK/95Yz9cenj2WtM
 FzjrqBfb/prT6nYoSU8+yf1H1do5vgz/E34vu5gbfEZ/8i/1a+Zfc9SupG5YvW5ZUGXxO2+bb9s
 6mAE=
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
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

harts_early_init() already enables the hardware I-cache and D-cache,
but generic RISC-V SPL does not call enable_caches(), leaving
zicbom_block_size at 0 so flush_dcache_range() and
invalidate_dcache_range() are no-ops.

Enable CONFIG_SPL_BOARD_INIT and call enable_caches() from
spl_board_init() after BSS is cleared, so Zicbom cache operations are
initialized in SPL.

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
index b06c3273151..f84f209660d 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -41,6 +41,7 @@ CONFIG_SYS_PBSIZE=276
 # CONFIG_BOARD_INIT is not set
 CONFIG_SPL_MAX_SIZE=0x40000
 # CONFIG_SPL_BINMAN_UBOOT_SYMBOLS is not set
+CONFIG_SPL_BOARD_INIT=y
 CONFIG_SPL_I2C=y
 CONFIG_SPL_DM_SPI_FLASH=y
 CONFIG_SPL_DM_RESET=y

-- 
2.56.1

