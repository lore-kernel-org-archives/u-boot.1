Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E03606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jHzGIiCG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkWek35w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC49A82224;
	Thu, 17 Dec 2026 13:34:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JGPDHb7MyjAk; Thu, 17 Dec 2026 13:34:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 24E968222D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514456;
	b=kcAgBZcfxTZm8UFDimrfmJQIhwtg3KZ4CxB4WcmImAezPn+1hxWq5gw9Iokr9AB3v2Ak
	 3vs0abyQCrcKbNExfEzJS+LsdldHWQ3+eAACXDwrzkeZ74b8b6Vd1TmfRmBrPZzX9T5fD
	 GMOP+mjCvgzsMsz07JMmBHhGt68aQZZrHBP0zCtTkDCmLrqhUnc2Laf5HpONgtmFg/wjv
	 WFPB4j7l6bS/Ll++6e5GiR6wyDvIZxFx9mAId+yKr4qKxY1vY2e+k1kCpepXdjY0Dz5n4
	 7arBn2s+moXAQyGcj70WgTQMBXh8Z9uPxXaacmAFp3Nm2TVaDPXCSbvSftB/c1Qd2Kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514456;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=+ym5TDcIy05RfS63OqkXxlL8Eqqs08KybOf6UYStYSg=;
	b=XhH3kpegCFjeP+vEbTC04df+F8T5MKECxrmCs9ouB5NPP8Rz5L6H9jAjTM9izyMNskhl
	 mkne7fSfHacNnmkXCXGim4cNSIUAAynpN5/DdgaWlj/y7MixI8s/MYB5kAh6GXoZAv13m
	 eI2SafPXd3BdBWqyZNgqbbZWuXk1UviWNRec0pqslBJgNEmrI9pz9b6+J01tqSf/G0K6e
	 ez52LjaeZI6EvlNgp0AAqIdbTs4f+kpKgGJbGgnif5exs2aKkL1FlPSz+fuunsDWDmT1W
	 eo1XQZipPEPBy6E78NavxlmXfPuYQZc4E4XcvjPpQKCsj71vzZmQu3FwxmKC//aOm/g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514456;
	bh=+ym5TDcIy05RfS63OqkXxlL8Eqqs08KybOf6UYStYSg=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=jHzGIiCGwLDbeP3dVxGWeK6a5ics/B6r4lILe1mjq10Jef1D4D/1vFW+cMq6aWj57
	 atcVcSHbhF4HBT+K1HWVcoVH7GdSTGRcY8234G4/6auEeFDFtLbudsDcmzjOlV3v4C
	 B7Y6F4UBgQ2lbDbE78xmhnHNJMGQc/nuciLab/9we1Ksl36jgnmEQ7MggQlaWxdZgj
	 bMVodUv60NCJ3xgbBYUh87Xz4SCvz8VPYxxZ3isLze7SQ6LuXyG0abBVMFGC1nHRXu
	 NtamULFPaua3AsH3ahjLt+LnepoAN4en64lyP5WPVg6AgHWK2HQfvmEz4KmFo/gUWE
	 bq0H1jyDedL+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 24E968222D;
	Thu, 17 Dec 2026 13:34:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 73200E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:19:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7079540C83
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:19:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JcUxkagWJ6Ld for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:19:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9952F40722
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+ghoker51.protonmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=AkWek35w
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9952F40722
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:19:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0EFB461FB7;
 Thu, 17 Dec 2026 13:19:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2072B1F00936;
 Thu, 17 Dec 2026 13:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797513545;
 bh=+ym5TDcIy05RfS63OqkXxlL8Eqqs08KybOf6UYStYSg=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=AkWek35w/SAA6Wq4FCg3FU8Z5eZwJqpmakFObp041EmnUF3hQXzaoE+IRIHjb9X0x
 mcjWXchJ4cDKsEAPspIPT3u6M75YIe5QE57ACSyxJz5z1/fJbUtV35/jKgR97pF+M6
 XNrCUbFVl6kZQXRav1m6D1EDVIvzxtNCyr4zsA3x3y+mvZ6GPc2kua2eyNSjbnFgEG
 K7e7A87ZmcrGfddPsAYtD/SgLZMRRhG0nntCFazzislyS09qfGCwn44uPxfMyKQCk+
 BlNo/z/pIyi3YGb8OV10yTVLRgyFjbR6muKytFR/ZZD50qriKOOyB/QxXEe8Mmp3E4
 gH54M/UeQj6Pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 722C454C71;
 Thu, 17 Dec 2026 13:19:04 +0000 (UTC)
From: Simon Meng via B4 Relay <devnull+ghoker51.protonmail.com@kernel.org>
Date: Thu, 17 Dec 2026 21:18:56 +0800
Subject: [PATCH] arm: meson: enable caches before relocation on AXG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-meson-axg-early-cache-v1-1-e9ac946a5ddd@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBBFr9LM2olCGxq9inEx4BTGWDCgpqbp3
 QVdvp//3gqFs3CBU7dC5rcUSbGC2nXgAkXPKNfKoA/aKK1GtAPOXFJEWjwy5fsHHbnA2I9HQ9N
 ARrseqv7IPMnyS58vfy4ve2P3bL32sFQYbaboQptSFi9xP5NE2LYvivz8W5oAAAA=
X-Change-ID: 20261217-b4-meson-axg-early-cache-3796af4a62c3
To: u-boot@lists.u-boot-project.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>, u-boot-amlogic@groups.io, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Simon Meng <ghoker51@protonmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4986;
 i=ghoker51@protonmail.com; s=lx06-pgp; h=from:subject:message-id;
 bh=Ixqx6ssXOjKtmNPWqKD5KDqgtZ9nZsgX7YVQwPyBARg=;
 b=owEBiQJ2/ZANAwAIAbb8b0UVDum0AcsmYgBrI+FAQ6/o+qPHb2uLEvvpC/xZDX/icOxjGVn+Q
 6aModH117+JAk8EAAEIADkWIQQqIafb7oLS167ZbQ62/G9FFQ7ptAUCayPhQBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQtvxvRRUO6bRqVg/+OWYX9cf95y5MEN7djTAugfDSN2d5Ysz
 W/Dc+uAn2tqT6l9vUqm35IWbh8/wd9WylBZww7+atdWYaAnrgAO1uDpiDfBK3lnV+0S36Qdi4su
 z33AUShTQJjRDKYdDLA9Ta0D+hzZJSPdXC8iw4lc3/SqNXtQvXfsV1aIPSb8/foSDL0KK3w+wEt
 nGQytq2Lso7LjhAElGzGLwDCKMhqz6Yxy5hfm3C6IIjXhqk4DaUx4DBi7RHCUmeiSGv7EKKETaA
 VEAGplBnJznRQ/pwiISxBHDIfRytZKog3pN/pKnidIecLRGfUTbCAH34FxV35Vw2t4z0g4x2S8q
 xYIO0vnV2F9/UbBnLTBrcGsF955R3b0b/JwU1isU5JKiAzx+WBxIBGQhY+e/Ig4btq1DGeYzeEi
 JEyttTz5H3fEzyecJj207jivV1D6Eij3iNxa0FjQk3ntwIaZ9wlP6t8s7pm7sebx7cJSzkhdpzi
 gFiEOrRi6Bjgz1ixIKqAj5Zu7Apweu3wOPQnmc41AZFWvUmcYzLQ+rEL1fI2Zh0payg3HB5MzwC
 VygIlvxpDted+vfvZIlKtd9ocuQE11EnYO0cNPtwL3GRyVLqFzrVyUJ2iVncrNfBl10WLruM/MT
 rYZquzvXyd87CjWlHz1lv0fkTtLog5MPrcL4XDR807QsTlAHOsas=
X-Developer-Key: i=ghoker51@protonmail.com; a=openpgp;
 fpr=2A21A7DBEE82D2D7AED96D0EB6FC6F45150EE9B4
X-Endpoint-Received: by B4 Relay for ghoker51@protonmail.com/lx06-pgp with
 auth_id=1910
X-Original-From: Simon Meng <ghoker51@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: ghoker51@protonmail.com
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Meng <ghoker51@protonmail.com>

On Meson AXG, driver model initialization and serial console setup
walk the flat device tree with caches off. On a Xiaomi LX06, the
serial driver looks up its baud clock during probe and each time it
sets the baud rate. Each lookup visits 920 nodes across three linear
phandle searches in a tree of 333 nodes.

Enable the caches before driver model initialization. Allocate the
temporary translation tables from the early malloc arena and rebuild
them at the reserved address after relocation. Skip early setup if
space is tight. Also skip it for VA-only cache maintenance since
arm_reserve_mmu() changes tlb_addr before the early cache flush.

Increase the AXG early malloc default from 8 to 40 KiB to cover the
24 KiB table allocation, alignment and existing users. This keeps the
arena above the relocation destination even on the 512 MiB JetHub
J100, where the initial stack starts at the top of RAM.

Tests on a Xiaomi LX06 (A113X, 128 MiB) used U-Boot v2026.10 with
board-specific patches. Both images were chain-loaded with caches
off and used the same DTB and early malloc size. The median interval
between the board_init_f and board_init_r bootstage marks dropped
from 1429.3 ms to 33.5 ms (five runs without early caches, six with
them). This includes relocation and rebuilding the tables. The median
dm_f time dropped from 183.8 ms to 3.2 ms.

Signed-off-by: Simon Meng <ghoker51@protonmail.com>
---
 arch/arm/mach-meson/Kconfig        | 15 +++++++++++++
 arch/arm/mach-meson/Makefile       |  1 +
 arch/arm/mach-meson/board-common.c |  2 +-
 arch/arm/mach-meson/cache.c        | 46 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 63 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-meson/Kconfig b/arch/arm/mach-meson/Kconfig
index 91d1e834..d67f73f7 100644
--- a/arch/arm/mach-meson/Kconfig
+++ b/arch/arm/mach-meson/Kconfig
@@ -79,7 +79,22 @@ endchoice
 config SYS_SOC
 	default "meson"
 
+config MESON_EARLY_CACHE
+	bool "Enable caches before relocation"
+	depends on MESON_AXG && SYS_MALLOC_F && !SYS_DCACHE_OFF
+	# arm_reserve_mmu() changes tlb_addr before the early cache flush.
+	depends on !CMO_BY_VA_ONLY
+	select ARCH_CPU_INIT
+	default y
+	help
+	  Speed up driver probing and flat device tree lookups by enabling
+	  caches before relocation. Allocate temporary translation tables
+	  from the early malloc pool until the final tables are available.
+
 config SYS_MALLOC_F_LEN
+	# Leave the low 24 KiB of the last 64 KiB for the final AXG tables
+	# when the initial stack starts at the top of RAM (512 MiB J100).
+	default 0xa000 if MESON_EARLY_CACHE
 	default 0x2000
 
 config SYS_VENDOR
diff --git a/arch/arm/mach-meson/Makefile b/arch/arm/mach-meson/Makefile
index 2157c35c..7cb26c5f 100644
--- a/arch/arm/mach-meson/Makefile
+++ b/arch/arm/mach-meson/Makefile
@@ -3,6 +3,7 @@
 # Copyright (c) 2016 Beniamino Galvani <b.galvani@gmail.com>
 
 obj-y += board-common.o sm.o board-info.o capsule.o
+obj-$(CONFIG_MESON_EARLY_CACHE) += cache.o
 obj-$(CONFIG_MESON_GX) += board-gx.o
 ifeq ($(CONFIG_SPL_BUILD),y)
 obj-$(CONFIG_MESON_GXBB) += dram-gxbb.o
diff --git a/arch/arm/mach-meson/board-common.c b/arch/arm/mach-meson/board-common.c
index c34b81e5..5bfb743e 100644
--- a/arch/arm/mach-meson/board-common.c
+++ b/arch/arm/mach-meson/board-common.c
@@ -45,7 +45,7 @@ int dram_init(void)
 	if (len < sizeof(*val) * 2)
 		return -EINVAL;
 
-	/* Use unaligned access since cache is still disabled */
+	/* The FDT property may only be aligned to 4 bytes. */
 	gd->ram_size = get_unaligned_be64(&val[1]);
 
 	return 0;
diff --git a/arch/arm/mach-meson/cache.c b/arch/arm/mach-meson/cache.c
new file mode 100644
index 00000000..2d182e18
--- /dev/null
+++ b/arch/arm/mach-meson/cache.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <cpu_func.h>
+#include <init.h>
+#include <malloc.h>
+#include <asm/cache.h>
+#include <asm/global_data.h>
+#include <asm/system.h>
+#include <asm/armv8/mmu.h>
+#include <linux/sizes.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+int arch_cpu_init(void)
+{
+	ulong size;
+	void *table;
+
+	/* Allow for alignment and leave 8 KiB for pre-relocation drivers. */
+	size = PGTABLE_SIZE;
+	if (gd->malloc_limit - gd->malloc_ptr < size + PAGE_SIZE + SZ_8K)
+		return 0;
+
+	table = memalign(PAGE_SIZE, size);
+	if (!table)
+		return 0;
+
+	gd->arch.tlb_addr = (ulong)table;
+	gd->arch.tlb_size = size;
+	icache_enable();
+	dcache_enable();
+
+	return 0;
+}
+
+void enable_caches(void)
+{
+	/* Rebuild the tables at the address selected by arm_reserve_mmu(). */
+	if (gd->arch.tlb_fillptr) {
+		dcache_disable();
+		gd->arch.tlb_fillptr = 0;
+	} else {
+		icache_enable();
+	}
+	dcache_enable();
+}

---
base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261217-b4-meson-axg-early-cache-3796af4a62c3

Best regards,
--  
Simon Meng <ghoker51@protonmail.com>


