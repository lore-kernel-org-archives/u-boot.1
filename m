Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9066D606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RE+GfUnT;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D4Z7Qn81
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3DCBC60D7F;
	Tue, 15 Dec 2026 16:37:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VKeVr61TxpHl; Tue, 15 Dec 2026 16:37:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 63A9E60D5C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352661;
	b=eCchmfC+vt6U/s2hN7Cj/4uQtP1ZnfcpBai2MMqFlpZYZkerZlpUelsKll70UCsWVoVQ
	 m2vMeRuyBop+q8+/Qzc6G2GGUkyAL3gAenILHeTRMMGdFegqzLHCL9rs52bbj/STHH//z
	 3A/dPwE6AfOewdDB/G87Py6y+WZ7/++zJjyeuMxOSWc+Ch+Z8o60cPbatJk9w5niVwmJk
	 pGNrhO/UmyG5tOiupTqP7c+kodQz1MjMH1VCG+RKud2RUrNFW4daVtr+X/odTtSngvygF
	 0EsAUzM2sPMYeOEXgiOiFhectV4xmTZmp691vhpERjYkvdjO93G5wW3DQ/c0tnNLTXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YP6zZ8zsKwUW2AWZ3lmvk4CXeM4sR72XNQyUGYfRWYk=;
	b=dlab0jl4kdeSgRs+89opiN7G7MlM9JJv1W5fF7jNGbqUZl6NV9KKgupEJO6Xksjj0uyH
	 rmKWuzpjcg8n3x+nKnSUxYF1rPlkp1M8jUaq3SQg4xW4CA6fj2B/JxdY8I8cJ45qyUtpn
	 5LftuIUVsyHks5e8PNPZbIe+11VKqdgxyZx/ULYlJU3yzS/3shNDcgrw6FB7T13mPU5p3
	 yU4UaioNH3cGFa2dJqDQq7JOsDbFSORUvCLRwydpCK4rQMF/nPZpucc1qatVm38ATnNlT
	 6qI/KpAt0qOs6Ompt9p7nPRV23j9Ml5iCHxjHOphGe31N0ThbCjiHMVm/49qYd86tgg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352661;
	bh=YP6zZ8zsKwUW2AWZ3lmvk4CXeM4sR72XNQyUGYfRWYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RE+GfUnTkNvGODsu7xHaBRJ+J7nc+g2Oxlikx4W8hu2ygkWbvNE4/dLPJq+zcbF3N
	 xN7mbYcQ+jGAWbpImnr88ZydIL5quy+1IxMbHMAYP19h/wuJtrfDBkG+B9if/xwHQc
	 751k6iEKYMgzCfaEidxl4uB5ovqOF/YSG3enrU2/93vKBdWhQex8kNtlC9fu1CUgEl
	 wLy0zsGcSJVTqhOVNjNxDaM/VdSCG1OTsWW5rIYHWDwIK/cjAtOcd3FwUeZiJ5uLG8
	 zJajDccTlU6rofWx0O3VXtsM5mNBbrOeqcecyIMMXhaEfQBAK7/ZziX20z5awmAdrO
	 Ej/h6YPEK6OPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63A9E60D5C;
	Tue, 15 Dec 2026 16:37:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6739D13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 571ED40E0B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id py3mvmSUdv1k for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:37:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7DE4A40DDF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=D4Z7Qn81
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7DE4A40DDF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 016ED1A19FD;
 Tue, 15 Dec 2026 16:37:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C981B60080;
 Tue, 15 Dec 2026 16:37:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5F855103C1D38; Tue, 15 Dec 2026 17:37:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797352654; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=YP6zZ8zsKwUW2AWZ3lmvk4CXeM4sR72XNQyUGYfRWYk=;
 b=D4Z7Qn81PYOHsjgO/9zRRf05Gw8CAly/ushoiEkPqTyeMbGFFXQvYDY5NSwV8R37q+N1TB
 /f45skWGOJK+qbeibf5NYMer+66cR40oKfB6EcL6GO0A6wOf/bnxCNwfmr+Qp3FhY6CaV+
 hOvBVGyQcAVTErYfffxgpE4Z4hGESEcHfDVWru8kejyFqREN++SMBxnrVtHEC+uMZaDDum
 Wt+bp/RFjFLJmz5+8mksIAOHBnkRKobCxKbQqn1gVk+bk9rLWWTq8AMu6ydbqZlL7seQ1u
 O9kkK9dYkXLUYpx500l+zdgybPmcs42vc9Env6ZYo5Gq0ef+PTLfOUMFx1nnPw==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aaron Williams <awilliams@marvell.com>, u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, sgoutham@marvell.com,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
Subject: [PATCH v2 5/5] board: octeontx2: support CN10K
Date: Tue, 15 Dec 2026 17:37:13 +0100
Message-ID: <20261215163713.517731-6-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215163713.517731-1-maxime.chevallier@bootlin.com>
References: <20261215163713.517731-1-maxime.chevallier@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the Marvell CN10K family. The board file re-uses most of
the logic from Octeon TX2, with the difference that the DRAM size SMC on
CN10K does not count the initial 16 MiB secure region below U-Boot.

Let's add it on CN10K.

Introduce a defconfig for the CN10K as well,the UART is initialized by TF-A,
and uses PSCI reset.

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
V2: Squash defconfig + board in the same patch

 arch/arm/include/asm/arch-octeontx2/soc.h |  1 +
 board/Marvell/octeontx2/Kconfig           |  2 +-
 board/Marvell/octeontx2/MAINTAINERS       |  7 ++++++
 board/Marvell/octeontx2/board.c           |  4 ++++
 board/Marvell/octeontx2/soc-utils.c       | 13 ++++++----
 configs/octeontx2_cn10k_defconfig         | 29 +++++++++++++++++++++++
 6 files changed, 51 insertions(+), 5 deletions(-)
 create mode 100644 configs/octeontx2_cn10k_defconfig

diff --git a/arch/arm/include/asm/arch-octeontx2/soc.h b/arch/arm/include/asm/arch-octeontx2/soc.h
index a406cd24012..e7fe08c82ec 100644
--- a/arch/arm/include/asm/arch-octeontx2/soc.h
+++ b/arch/arm/include/asm/arch-octeontx2/soc.h
@@ -33,6 +33,7 @@ enum platform_t {
 struct cnxx_soc {
 	const char *compatible;
 	u8 partnum;
+	u64 secure_size;
 };
 
 int read_platform(void);
diff --git a/board/Marvell/octeontx2/Kconfig b/board/Marvell/octeontx2/Kconfig
index 8664b3e3e50..085e7646a33 100644
--- a/board/Marvell/octeontx2/Kconfig
+++ b/board/Marvell/octeontx2/Kconfig
@@ -1,4 +1,4 @@
-if TARGET_OCTEONTX2_95XX || TARGET_OCTEONTX2_96XX
+if TARGET_OCTEONTX2_95XX || TARGET_OCTEONTX2_96XX || TARGET_OCTEONTX2_CN10K
 
 config SYS_VENDOR
 	default	"Marvell"
diff --git a/board/Marvell/octeontx2/MAINTAINERS b/board/Marvell/octeontx2/MAINTAINERS
index 0941a5269b2..6b713c69be7 100644
--- a/board/Marvell/octeontx2/MAINTAINERS
+++ b/board/Marvell/octeontx2/MAINTAINERS
@@ -5,3 +5,10 @@ F:	board/Marvell/octeontx2/
 F:	include/configs/octeontx2_common.h
 F:	configs/octeontx2_96xx_defconfig
 F:	configs/octeontx2_95xx_defconfig
+
+CN10K BOARD
+M:	Maxime Chevallier <maxime.chevallier@bootlin.com>
+M:	Naveen Mamindlapalli <naveenm@marvell.com>
+M:	Subbaraya Sundeep <sbhatta@marvell.com>
+S:	Maintained
+F:	configs/octeontx2_cn10k_defconfig
diff --git a/board/Marvell/octeontx2/board.c b/board/Marvell/octeontx2/board.c
index 1bea5a60513..23154671cb3 100644
--- a/board/Marvell/octeontx2/board.c
+++ b/board/Marvell/octeontx2/board.c
@@ -100,7 +100,11 @@ int timer_init(void)
 
 int dram_init(void)
 {
+	const struct cnxx_soc *soc = cnxx_soc();
+
 	gd->ram_size = smc_dram_size(0);
+	if (soc)
+		gd->ram_size += soc->secure_size;
 	gd->ram_size -= CFG_SYS_SDRAM_BASE;
 
 	mem_map_fill();
diff --git a/board/Marvell/octeontx2/soc-utils.c b/board/Marvell/octeontx2/soc-utils.c
index 38d695333c2..cf98b5bd3bb 100644
--- a/board/Marvell/octeontx2/soc-utils.c
+++ b/board/Marvell/octeontx2/soc-utils.c
@@ -10,6 +10,7 @@
 #include <errno.h>
 #include <asm/io.h>
 #include <linux/compiler.h>
+#include <linux/sizes.h>
 #include <asm/arch/soc.h>
 #include <asm/arch/board.h>
 #include <dm/util.h>
@@ -37,10 +38,14 @@ static inline u64 read_midr(void)
 }
 
 static const struct cnxx_soc cnxx_socs[] = {
-	{ .compatible = "marvell,cn10ka", .partnum = CN10KA },
-	{ .compatible = "marvell,cnf10ka", .partnum = CNF10KA },
-	{ .compatible = "marvell,cnf10kb", .partnum = CNF10KB },
-	{ .compatible = "marvell,cn10kb", .partnum = CN10KB },
+	{ .compatible = "marvell,cn10ka", .partnum = CN10KA,
+	  .secure_size = SZ_16M },
+	{ .compatible = "marvell,cnf10ka", .partnum = CNF10KA,
+	  .secure_size = SZ_16M },
+	{ .compatible = "marvell,cnf10kb", .partnum = CNF10KB,
+	  .secure_size = SZ_16M },
+	{ .compatible = "marvell,cn10kb", .partnum = CN10KB,
+	  .secure_size = SZ_16M },
 };
 
 const struct cnxx_soc *cnxx_soc(void)
diff --git a/configs/octeontx2_cn10k_defconfig b/configs/octeontx2_cn10k_defconfig
new file mode 100644
index 00000000000..c5114cbe37b
--- /dev/null
+++ b/configs/octeontx2_cn10k_defconfig
@@ -0,0 +1,29 @@
+CONFIG_ARM=y
+# CONFIG_ARM64_SUPPORT_AARCH32 is not set
+CONFIG_ARCH_OCTEONTX2=y
+CONFIG_TEXT_BASE=0x04000000
+CONFIG_SYS_MALLOC_LEN=0x4000000
+CONFIG_SYS_MALLOC_F_LEN=0x4000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x4fffff0
+CONFIG_TARGET_OCTEONTX2_CN10K=y
+CONFIG_SYS_LOAD_ADDR=0x5000000
+CONFIG_DEBUG_UART_BASE=0x87e028000000
+CONFIG_DEBUG_UART_CLOCK=24000000
+CONFIG_DEBUG_UART=y
+# CONFIG_SYS_MALLOC_CLEAR_ON_INIT is not set
+CONFIG_BOOTDELAY=5
+CONFIG_OF_BOARD_SETUP=y
+# CONFIG_DISPLAY_CPUINFO is not set
+# CONFIG_BOARD_INIT is not set
+CONFIG_HUSH_PARSER=y
+CONFIG_CMD_DM=y
+CONFIG_VERSION_VARIABLE=y
+# CONFIG_NET is not set
+CONFIG_DM_SERIAL=y
+CONFIG_DEBUG_UART_SKIP_INIT=y
+CONFIG_PL01X_SERIAL=y
+CONFIG_SYSRESET=y
+CONFIG_SYSRESET_PSCI=y
+CONFIG_ERRNO_STR=y
-- 
2.56.1

