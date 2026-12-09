Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AB6606A334
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b33Xw6BO;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1PwtdueH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C432D81EA9;
	Wed,  9 Dec 2026 10:10:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RKXQY4GSPzwv; Wed,  9 Dec 2026 10:10:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97BDF81EEF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810999;
	b=E41c5IdyzLjv9vorbX08fAhK9ntlXZnez3U1jnqqVU47XxhAGktLAI3Z+M+6XJguEDzK
	 VtpYvdd5V0VuF6NnlXeGLVqUHsaqP89FK6AjPl4Igv4US8cJHx9FDQCFO7XBsjSLWyj+7
	 s+ZTrw/1H0u1zSY5Dx3yYg9IBFqVAx/QBKHNJ9RfTAvXsoqP3M5LdzoJp+lDiWwLcykFm
	 LbQxIushJ211fAQ6Yu3fNDol3N5x0E9yuwwqRPlMplwpp6XpiC5lnRlyUl2wB+Z1kL6Eq
	 bIqbZ59sHnqDsLkVaMXDbS/Zc8UdhumXQtxrJMrNBlsRuTFT8O4r/7QXHIr1P7pTrGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ByKLMv5FDDafC5E6Az4/w8Y04WK392yfW9xHOjNHBp0=;
	b=XDjI3HmUXTVm3oXfmORlYQE2WjSHwbMEc96QeoZCykBYSditOgjbty+W9D6WF2uCmkQb
	 HtOabX0R7pSlFKdvmt2UemoCLLHqhPCzTqZKqKtSrFSRvZB5/l+vGbnxsi6lbo2u2XIrU
	 JJkP9iUbu/fGAvezupGyG6dEmLdnBcw2I0ShPfac2oJ4se6i7ymSU+zP5MS0Oj70TJr6v
	 oDVKGtsKC0GfqXcU6ANvPWV4FmGtLG5TAXoqbtm5OoAHj5HPpmSvfHWhEqQTTuMOqRdTA
	 I1nXMKlbjph3jezHPsTJhfovgaBZon7o9xCOW1zinsjEWXkVxpz9sO4zvjtNVVch73A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796810999;
	bh=ByKLMv5FDDafC5E6Az4/w8Y04WK392yfW9xHOjNHBp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b33Xw6BOB4bIpZWFHhGVQWlCDS/RWKlT/YjpIcS3mB5Lvd5Pmgj9uc3AGPOSMNkbd
	 GeXhx6zfjPz3vpE8aPnhWsIfqUGFm4B1nnfD7GNC7sC5fcnl0mob0n+Wg+4BZL9e+K
	 NiTr2YqvyAlG3AhVKly7KdsdT8U2YceBsYl3vr0I2B3imWE9HhrghjJP+9zE7uosGI
	 5xaaJKh6K5X3Z11jzGRiAcjWDezvzW3NU38WHmwbb+/MQXmEyUpIAb9PZW4Me8No4F
	 bp+EZMU6LzJcLn8ZD0eDayDAW7gIL8PYHEGsKBTXrFcGChAF8Q+Vc4itRUImd8KFdr
	 WPocBHkWosfuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97BDF81EEF;
	Wed,  9 Dec 2026 10:09:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A1121C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5C0C260877
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0nLqi0aIYtok for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:09:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8432A60860
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=1PwtdueH
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8432A60860
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8057E1A19E4;
 Wed,  9 Dec 2026 10:09:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 555EF601DE;
 Wed,  9 Dec 2026 10:09:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2060C11ED095C; Wed, 09 Dec 2026 11:09:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796810992; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=ByKLMv5FDDafC5E6Az4/w8Y04WK392yfW9xHOjNHBp0=;
 b=1PwtdueHAkPcnphyvAvm3Q+myz4oqn5c/KaBFwFh4A8LRYuxktDTyO/C9f21vK3AJ2H8dP
 hYSD4KHdJNmodaojCjV9xiJrbw26K1aJhFl3UkjuylfkLM31ZVUzBse4BMqjstFFfOdhT6
 t448oo2PNoVOHBW8wu23n70rhyZAYDcYvKt5R0C9jCGew1D8s09eUfZOKvttxWmm+jf0rU
 oyzHUracMV9OEeWFVo7Q2E4fOIzdiVo0V8EgnSc5NLdQVA1IGZVAsJJro6jnVdOrP8GfwI
 N6eyqvDNPwuZYDOZByfIcLxo6NaHYvvC/np3153w+szxFs4nrfqb4D427jpR5g==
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
Subject: [PATCH 6/6] configs: add octeontx2_cn10k_defconfig
Date: Wed,  9 Dec 2026 11:09:30 +0100
Message-ID: <20261209100931.71325-7-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
References: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce a defconfig for the CN10K. The UART is initialized by TF-A,
and uses PSCI reset.

Tested on a CRB106-1U (CN10KA).

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 board/Marvell/octeontx2/MAINTAINERS |  7 +++++++
 configs/octeontx2_cn10k_defconfig   | 29 +++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 configs/octeontx2_cn10k_defconfig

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

