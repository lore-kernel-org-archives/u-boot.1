Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77824606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rN6NH9pE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2BzKXf4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0C54405B7;
	Wed, 23 Dec 2026 20:14:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bsc_FDmWg0P0; Wed, 23 Dec 2026 20:14:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5A0BD40AB5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798056869;
	b=P+1c6zVurByEbgVCMLNrQSbhyYgV18k1TcWrGIXrV2uzA3LjpzR9mccjCIan1TYxSGWl
	 wUEBov9lHSzNZLV7kKIfXvZM+NBpZ0jV8NxiGDn2ODL6szUg5URwPLpy0XG7kmyYS2LuX
	 idUJXECJrsg23cEVl1deIOFgpJugPi5jTg/D5RIGk3C8xDcpC/KuL2tUIjirpKhWGMj+9
	 HoKfsYmrarFdFBY67errVUWzP9vjfYWnocntkv94mYSI9JwaP01vshA4aUeJku3y9pZhb
	 QQfHTkDZwlj6RjdsiKUIb607iXDFheEIafA5b3K+l/Y+To64dfO/tqnkLydqghXA59Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798056869;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=KxnxaetQfXlWDp8KtjtEsejGfopTyZtk2K1o4EKnC4o=;
	b=Qun+bvfKKc6WKYn5e+4gz378pdP2GFnikDClu+Pn3Zgf/VAueaJKIcGbK1wDiFjtrnOH
	 zh7qnU2WeFiEPxYVtdnPMcDi5Jatu4vEo6G5YJhFzPCOZSfsPyijQSHtP8o5HdWIzjsj1
	 g6EcAwBbV9BBnXcIhggx5EbU9RCkKu3PQySYdZKi9gBQexLPEdFmi1kbbPNe6zquD7x50
	 +v6SN3uAjFd/voZxiD+j8hCCvzMeNiOIuJ3BYDxe63gJ4Qr3JcknPZTiUD0k7AojoB1C8
	 bgV/pr7Kizwt70j1Zs/fjpBoKKy2R3Nx8TzFrBSVkdeCm2FdQZis+++F0SgC2z+4s/g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798056869;
	bh=KxnxaetQfXlWDp8KtjtEsejGfopTyZtk2K1o4EKnC4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rN6NH9pElURe5HdYSUs2PiWzP94NC5OWmhMfbz1tuwhVCehJrU+/ibLPKfXo8fkPO
	 zvGkvx6dnF8TFlcu/3TgGfYWivL2VqXm/KzQDU01b2Hr3g1zBuhIUGLy4Hml8koE59
	 nLyBK/Vj6HlueA5FtjMiJgfLlm18IWKvSzCykTojiz8cHFUSLAU1uDXak9bK/1ciXO
	 nLbFT21ZZTFvvRvmvqimbljHwkvnteRyI2gbLyslgeKBsUFTYACRJzjmolvetcTeqf
	 5OsP1fPk1u8I1xyHF30JAYUr1KYf8GI8kgJQwvPc5EzKhSnIjIC8mGqFGosggMiLlA
	 rMU70VRHHhNvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A0BD40AB5;
	Wed, 23 Dec 2026 20:14:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 77FEE3C4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 665C3606ED
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8IutviuuE2jO for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 19:56:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 84E59605CB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+jerome.berclaz.proton.me@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=O2BzKXf4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 84E59605CB
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 17A58618C1;
 Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2D1571F000DA;
 Wed, 23 Dec 2026 19:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055802;
 bh=KxnxaetQfXlWDp8KtjtEsejGfopTyZtk2K1o4EKnC4o=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=O2BzKXf4puHONUlqMnsZG+KH7NMHCLxKZ0si28nxmmvvyR8XXCZJb5cs0exIYjljx
 T+d85/waFOB3O55ol0+jNUlGjMhqk169zrxEDO69roCsVCXSOmthOLdaIFhqow1du+
 CufrLsfPYHQYpd1kO24IAtAfi2G8iKH4kO8ZJ8UJ9FV6jBeFm8dDAUc+GgBNaqVfyb
 IqdSfqF3KyEvAjD2+APFbTQ5mCNsuMb00RQkVWw3yxCXZPvrKJ12LPHC9nMSBxqktA
 lc+O0afQfECskEcTXW2CUjp8iwDf4UZVUyCnxiVXKqZdZbotPpelawP1p7uiHdNixZ
 3nyJMJJI8vaVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A832D57119;
 Wed, 23 Dec 2026 19:56:41 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 11:55:33 -0800
Subject: [PATCH 1/8] ARM: tegra: clock: fix the Tegra20 and Tegra30 PLLM
 register layout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-tegra-lp0-v1-1-635d7889fcad@proton.me>
References: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
In-Reply-To: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
To: u-boot@lists.u-boot-project.org, Ion Agorria <ion@agorria.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Peter Geis <pgwipeout@gmail.com>, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3767;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=cyy4M37RVJUp7h150teIZduVh/TqrBeGddC+L4rqMx0=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNk66qXvzZ+a3PeXC9Ntbzx3Sfuj6sqdWrL9lmv/58XPd
 t3/uaK4o5SFQYyLQVZMkYW1wTB1/gm2gEL9eYdg5rAygQxh4OIUgIk8fc3IcGOz/j9W+Xnx0o+a
 /5xgml2hqb38u93Lt5dP9tx+xZsbHsLIsPuDvFeM1va+5X+apjrdds5XW/ZbY57w111fugLnrVS
 +zgAA
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 20:14:26 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: jerome.berclaz@proton.me
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jerome Berclaz <jerome.berclaz@proton.me>

The Tegra20 and Tegra30 PLLM entries of tegra_pll_info_table do not
match the registers. According to the Tegra20 and Tegra30 TRMs
(6.5.25, 6.5.27), PLLM_BASE has DIVM in bits 4:0, DIVN in bits 17:8
and DIVP in bits 22:20, and PLLM_MISC has LOCK_ENABLE in bit 18, CPCON
in bits 11:8 and LFCON in bits 7:4, the same layout as PLLP. The table
entries instead read CPCON from bits 2:1 and LFCON from bit 0 of
PLLM_MISC, and ignore DIVP.

On Tegra20, warmboot_save_sdram_params() uses clock_ll_read_pll() to
save the PLLM settings in PMC SCRATCH2, from which the boot ROM restarts
PLLM on LP0 exit, before it brings SDRAM out of self-refresh. On a
Motorola Atrix 4G, the stock bootloader stores CPCON = 8 there, while
U-Boot stores CPCON = 0.

Use the TRM layout for both. Before commit 722e000ccd72 ("Tegra: PLL: use
per-SoC pllinfo table instead of PLL_DIVM/N/P, etc."), CPCON and LFCON
were read from bits 11:8 and 7:4 for all PLLs.

Fixes: 722e000ccd72 ("Tegra: PLL: use per-SoC pllinfo table instead of PLL_DIVM/N/P, etc.")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 arch/arm/mach-tegra/tegra20/clock.c | 4 ++--
 arch/arm/mach-tegra/tegra30/clock.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm/mach-tegra/tegra20/clock.c b/arch/arm/mach-tegra/tegra20/clock.c
index 6af20e9c7..4c0436398 100644
--- a/arch/arm/mach-tegra/tegra20/clock.c
+++ b/arch/arm/mach-tegra/tegra20/clock.c
@@ -372,8 +372,8 @@ struct clk_pll_info tegra_pll_info_table[CLOCK_ID_PLL_COUNT] = {
 
 	{ .m_shift = 0, .m_mask = 0xFF, .n_shift = 8, .n_mask = 0x3FF,  .p_shift = 20, .p_mask = 0x0F,
 	  .lock_ena = 24, .lock_det = 27, .kcp_shift = 28, .kcp_mask = 3, .kvco_shift = 27, .kvco_mask = 1 },	/* PLLC */
-	{ .m_shift = 0, .m_mask = 0xFF, .n_shift = 8, .n_mask = 0x3FF,  .p_shift = 0,  .p_mask = 0,
-	  .lock_ena = 0,  .lock_det = 27, .kcp_shift = 1, .kcp_mask = 3, .kvco_shift = 0, .kvco_mask = 1 },	/* PLLM */
+	{ .m_shift = 0, .m_mask = 0x1F, .n_shift = 8, .n_mask = 0x3FF,  .p_shift = 20, .p_mask = 0x07,
+	  .lock_ena = 18, .lock_det = 27, .kcp_shift = 8, .kcp_mask = 0xF, .kvco_shift = 4, .kvco_mask = 0xF },	/* PLLM */
 	{ .m_shift = 0, .m_mask = 0x1F, .n_shift = 8, .n_mask = 0x3FF, .p_shift = 20, .p_mask = 0x07,
 	  .lock_ena = 18, .lock_det = 27, .kcp_shift = 8, .kcp_mask = 0xF, .kvco_shift = 4, .kvco_mask = 0xF },	/* PLLP */
 	{ .m_shift = 0, .m_mask = 0x1F, .n_shift = 8, .n_mask = 0x3FF, .p_shift = 20, .p_mask = 0x07,
diff --git a/arch/arm/mach-tegra/tegra30/clock.c b/arch/arm/mach-tegra/tegra30/clock.c
index 7d6112792..823325263 100644
--- a/arch/arm/mach-tegra/tegra30/clock.c
+++ b/arch/arm/mach-tegra/tegra30/clock.c
@@ -421,8 +421,8 @@ struct clk_pll_info tegra_pll_info_table[CLOCK_ID_PLL_COUNT] = {
 
 	{ .m_shift = 0, .m_mask = 0xFF, .n_shift = 8, .n_mask = 0x3FF,  .p_shift = 20, .p_mask = 0x0F,
 	  .lock_ena = 24, .lock_det = 27, .kcp_shift = 28, .kcp_mask = 3, .kvco_shift = 27, .kvco_mask = 1 },	/* PLLC */
-	{ .m_shift = 0, .m_mask = 0xFF, .n_shift = 8, .n_mask = 0x3FF,  .p_shift = 0,  .p_mask = 0,
-	  .lock_ena = 0,  .lock_det = 27, .kcp_shift = 1, .kcp_mask = 3, .kvco_shift = 0, .kvco_mask = 1 },	/* PLLM */
+	{ .m_shift = 0, .m_mask = 0x1F, .n_shift = 8, .n_mask = 0x3FF,  .p_shift = 20, .p_mask = 0x07,
+	  .lock_ena = 18, .lock_det = 27, .kcp_shift = 8, .kcp_mask = 0xF, .kvco_shift = 4, .kvco_mask = 0xF },	/* PLLM */
 	{ .m_shift = 0, .m_mask = 0x1F, .n_shift = 8, .n_mask = 0x3FF, .p_shift = 20, .p_mask = 0x07,
 	  .lock_ena = 18, .lock_det = 27, .kcp_shift = 8, .kcp_mask = 0xF, .kvco_shift = 4, .kvco_mask = 0xF },	/* PLLP */
 	{ .m_shift = 0, .m_mask = 0x1F, .n_shift = 8, .n_mask = 0x3FF, .p_shift = 20, .p_mask = 0x07,

-- 
2.53.0


