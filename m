Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C426606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 08:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gltCHHRR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=QebgXnKa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0822181027;
	Tue,  1 Dec 2026 08:51:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qP2iHMarA0ib; Tue,  1 Dec 2026 08:51:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4DE218100F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796115064;
	b=Fh8UdkBLorLkmA5h60ShMv62YA8CBwtvRoLiRF59/VNyoM3g4YAaTLcE2yNwrl4IbzPa
	 pP6dFj53fAavkyffdSuME2xrbLPH8qK9jxc5ChSfpikqMFvM4fdoy2CuB18hXyDuQqDmz
	 cEGQZSNMu3UNyE4nl3pELj+hNP65jYUZtT8Oys/M3+QdMK/gErCNKlDLaM6JnH4dDsx7U
	 cl7owSW7VWA5vYTlubWeZrSgKi3nq33yQlRKXJTB3VAaKDWNBeSAKRtCmuqzUmyh8fHaF
	 Jr28ibaCFQr/SJCTNL8FSf6WK8u94PeQA1j8quEynDCWmiYcouXxLW2VeGMytvgOknw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g/iP4eMSVo6znjrn1tvM+ufWPdYuWBF4IqoLhj7iFJ8=;
	b=UKJJAYKlWux+c9HSzEaeHxyl8VfHNOuf00hDhCc5O/dC+KCSQvIt9DWwg00W5N37YBrP
	 rNKg0ZAwQMzGtGqKz+owR8pqYqqEhXb5xVX0UFul9HDJRI/V3ULwX5Tf+0gXQR0fo8Y7m
	 sKtbi7Me5ShUgEnzh+IOxXWBGRUiqYSKhRkgnUcGJltfFNnYrSUF4vNpTIliYkSDpmaew
	 uZaya3geypnCbX/5QePAaLmgtQZf9C9OpFbmF7LamFgf28kSrTd5BIhyTooC3SDzhAz+4
	 9fHSZQxo/GAAT+N06H/otVf3hg5OwJOYZyO/4mXCH6t2J5y9KTUQr14sXwGtzVFf4Kw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796115064;
	bh=g/iP4eMSVo6znjrn1tvM+ufWPdYuWBF4IqoLhj7iFJ8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gltCHHRRij/xM01RyNEJwUoUZX7tj9jDDJvZJuGbUoI0sTHLl00fSLt22Rhn9CISM
	 5f1TiBrZdcYnCHfwmWkmkvppo+sRlX57m7noa/OSgZFE1RCJZ3NUCVCJTmA3kpylMn
	 z3GEgxKcYXb8KqKYwX2uVYYCl73fVh3PREAg2+RVRPJsasKJsordDx1sGfTWSgU/Zw
	 iH39t4l++rML+oaRTu69d05iKOf5Sz+qQA3qLXICM6UTwTY5+/6CHu51o/D1Tgl2r9
	 kljx+oe4aSpxELVB2EfhJcvjR3ymukrz9FcRpAxO+62EWYMQdbh1f/FFYZE1BzhbOV
	 tWRbLl+5/IcDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DE218100F;
	Tue,  1 Dec 2026 08:51:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A09DE373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 08:51:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7A28140087
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 08:51:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QDaaAAA0R5H5 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 08:51:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 66CB14008A
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=46.19.12.180
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.19.12.180;
 helo=cp2.siel.si; envelope-from=primoz.fiser@norik.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256
 header.s=default header.b=QebgXnKa
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 66CB14008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 08:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
 Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g/iP4eMSVo6znjrn1tvM+ufWPdYuWBF4IqoLhj7iFJ8=; b=QebgXnKadJPvjKoLhNDfe9rsZX
 7W0sH/GI8/GRBx/7MzYSVd/Ca40hujujL6npaAIIoLlRQ0weVvxi+2KnlHu3tkfxsyDwhuXHqwx22
 h/Dcp2GJqKqhYRk4x/eeaiY0Nil7DKHTfowrecZUDYxOPn/j/cOWINX40DAb3Py1iIFdH8d/UHd7H
 52YScADR3cEhLXHThQP0Z+qrQ7g/aIuEiRnWuF2Rqdya1XITBLtpZUllGeaHq2Pbvi6ZJMYhlInlr
 MI8wRX9YHFaBilQO2Xo+FgdsB4sErg3pk8Q6U0Q86PFHwCEezmqTSf2eXZjgb8Cm39bMCcn6YDqAK
 9o37xI7g==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:33746
 helo=z840.taila37813.ts.net)
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.2) (envelope-from <primoz.fiser@norik.com>)
 id 1xYJZk-00000008jGE-2UQt; Tue, 01 Dec 2026 09:50:58 +0100
From: Primoz Fiser <primoz.fiser@norik.com>
To: Teresa Remmet <t.remmet@phytec.de>, Stefano Babic <sbabic@nabladev.com>,
 Fabio Estevam <festevam@gmail.com>, uboot-imx@nxp.com,
 Tom Rini <trini@konsulko.com>
Cc: upstream@lists.phytec.de,
	u-boot@lists.u-boot-project.org
Subject: [PATCH] board: phytec: phycore-imx8mm: Enable CAAM in SPL
Date: Tue,  1 Dec 2026 09:50:58 +0100
Message-Id: <20261201085058.3897979-1-primoz.fiser@norik.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.u-boot-project.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: primoz.fiser@norik.com
X-Authenticated-Sender: cp2.siel.si: primoz.fiser@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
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

Add spl_board_init() and call arch_misc_init() to prepare CAAM in SPL on
both phyCORE-i.MX8MM SoM based boards.

CAAM must be initialized in SPL for HAB secure boot. On i.MX8M, the CAAM
driver assigns job ring 0 to the secure world and instantiates the RNG
when running in SPL, before the next boot stage is authenticated by HAB,
which uses CAAM through the BootROM.

This aligns phyCORE-i.MX8MM with other i.MX8M boards, which already
probe CAAM from spl_board_init().

Signed-off-by: Primoz Fiser <primoz.fiser@norik.com>
---
 board/phytec/phycore_imx8mm/spl.c        | 5 +++++
 configs/imx8mm-phygate-tauri-l_defconfig | 1 +
 configs/phycore-imx8mm_defconfig         | 1 +
 3 files changed, 7 insertions(+)

diff --git a/board/phytec/phycore_imx8mm/spl.c b/board/phytec/phycore_imx8mm/spl.c
index a3879881eb7d..a86861baa8c0 100644
--- a/board/phytec/phycore_imx8mm/spl.c
+++ b/board/phytec/phycore_imx8mm/spl.c
@@ -115,6 +115,11 @@ int board_fit_config_name_match(const char *name)
 	return 0;
 }
 
+void spl_board_init(void)
+{
+	arch_misc_init();
+}
+
 void board_init_f(ulong dummy)
 {
 	int ret;
diff --git a/configs/imx8mm-phygate-tauri-l_defconfig b/configs/imx8mm-phygate-tauri-l_defconfig
index 77712355fbac..83629e8897a7 100644
--- a/configs/imx8mm-phygate-tauri-l_defconfig
+++ b/configs/imx8mm-phygate-tauri-l_defconfig
@@ -34,6 +34,7 @@ CONFIG_DEFAULT_FDT_FILE="imx8mm-phygate-tauri-l"
 CONFIG_SYS_CBSIZE=2048
 CONFIG_SYS_PBSIZE=2074
 CONFIG_BOARD_LATE_INIT=y
+CONFIG_SPL_BOARD_INIT=y
 CONFIG_SPL_SYS_MALLOC=y
 CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
 CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x42200000
diff --git a/configs/phycore-imx8mm_defconfig b/configs/phycore-imx8mm_defconfig
index a7e5bec0ec93..419719c326b7 100644
--- a/configs/phycore-imx8mm_defconfig
+++ b/configs/phycore-imx8mm_defconfig
@@ -40,6 +40,7 @@ CONFIG_DEFAULT_FDT_FILE="imx8mm-phyboard-polis-rdk"
 CONFIG_SYS_CBSIZE=2048
 CONFIG_SYS_PBSIZE=2074
 CONFIG_BOARD_LATE_INIT=y
+CONFIG_SPL_BOARD_INIT=y
 CONFIG_SPL_SYS_MALLOC=y
 CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
 CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x42200000
-- 
2.34.1

