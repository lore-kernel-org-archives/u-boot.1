Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E527D606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=USgLTou9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGb1uMRv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C94B440BD3;
	Wed, 23 Dec 2026 20:14:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U7qOCB-m2CIG; Wed, 23 Dec 2026 20:14:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9B51640BE0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798056876;
	b=hvhgk3IeCnxsuc4pUgGWB8BBHiud1gQXSgb4V9QWnYf6SulSMPEoGxDDeXH1ddLCqO9l
	 N+kOtcLniodZZHcUTFL72oTGopCZ6bjMwACxDuhetCbOwQInH6hRsgZNCXKrJZ8U73JUp
	 nf0CLMK1aVPcVs3g6VVqQG8fhN+D8PvSEs4xUhRumN7rkvPVoaRULfIHdif+ZDh9HJsl3
	 u5ZTUbFcACurOGrW6wiN4jR5nQWaIFcrCumY0Httv4hH6TrMzkSJCh0i5hyvfIqXtAJcP
	 61IYmvoN41GKjNbsCPyFrR1nNmtH3Mslx5Xdv14Pzsq7I/HRmfynJjjo7xJitnvsp3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798056876;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=n7D4yOqGGqmQpPnNu8Hkzy26suRJCZp9xn3tYG9rKSc=;
	b=dkByz1VE/8kDFNffW3qnPkwcoaH5evKZ1GgKUo47PcVcxNPhnQfYi5xYNHjQvhAANJQM
	 8jOwsYO/akjWGlGfqmEtrpfsQ2nbJkuxoelLNsoBB1DrgLO0EgWVLI/G0UiZIYwXbfgSz
	 4dG7mb6mZC/rJslxu4sXMOJ1VlsaMLaw6USTZRYf1R6k1f9sWFsmmKZWgd80yLXgA8hv9
	 AVmQHQKmfvTkOzIaLFo9GdGWHRdhLc4caG45DceHtPbceSioiwEhnzv4sDkDh8WPy8lbi
	 XbOZg3ZZA8oDxSUTyTwyluHkELkl8F/uhIhQu+OkuGMLtVDtADgQzfIOErcb4iiRhEg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798056876;
	bh=n7D4yOqGGqmQpPnNu8Hkzy26suRJCZp9xn3tYG9rKSc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=USgLTou9zJ5t4H+1K6mEUgrwYoApJddYoHfbldNHtDrxMy2gLm0XNDs8bkioJkoC1
	 T07xUXS37OEK8WNFJvSdnnRDJJp7glFEAeAnlA7+U1ci0WSiSdrLLgXBcwC8iHzhke
	 YD1mH/jk4m8oMbdCBeHDrDscx5HRlx7p8horCcWlyhFA5wgFa4NfQklbTN3pno2f0y
	 e/IDLBY80xUQblt5Xu7yzP5+58OIQWx/0IWyE1jshZC239XJaEEIZXknh7tv04gWSP
	 7rLNENLHoaH2opcz1W5JX2XA5wFLH1BL2Z32ZY4KPhgO0KAovW9GXhaH3GgzNeRFZ7
	 pDe2+1AXJmcAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9B51640BE0;
	Wed, 23 Dec 2026 20:14:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 42FDE345
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2997180FAE
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AjBM3AzfBkHg for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 19:56:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8FD2980E95
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+jerome.berclaz.proton.me@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=PGb1uMRv
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8FD2980E95
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 007B640403;
 Wed, 23 Dec 2026 19:56:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 50B331F000D9;
 Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055803;
 bh=n7D4yOqGGqmQpPnNu8Hkzy26suRJCZp9xn3tYG9rKSc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=PGb1uMRvrSqBH+nm4HQwfAYq1wSdS9kD4yLnGGeNFzJLzfmhpg1E9iACbzH/MwPIF
 nW3MQKwU1m7X8dMd1/0nJVArsuS2+87vbaplLxXLBjjN/2S3UjYKMNz8azJKzIfspp
 8rbDrFWDVOe7uqyr0QVYqEwWVAWSzlmcZ3EyvIgfuMBv3jWnOorGYlxQPkP6uDPWgx
 vSmk9G01iZIKbWWl7AIzh3dehm9rVPJR2MYj6sZQNh2PZdyydVpdb9ugzpY9Zo0Buo
 Uib4mBefREyZ0OAa3dT02CkZFiQMl7mhuz+sfRsflqT1N3hLEcXjyr679feI0AfTYF
 4nplxgUpWVVow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B83595713A;
 Wed, 23 Dec 2026 19:56:42 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 11:55:37 -0800
Subject: [PATCH 5/8] ARM: tegra: move TEGRA_LP0 to the common Kconfig
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-tegra-lp0-v1-5-635d7889fcad@proton.me>
References: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
In-Reply-To: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
To: u-boot@lists.u-boot-project.org, Ion Agorria <ion@agorria.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Peter Geis <pgwipeout@gmail.com>, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1568;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=J8KOBoGzcooj3c56nCeR2hOr1Hr8DiC5YvRMz34UCJk=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNk66uUuGQlaxo/UElzu7PLQ7f33TmFWyTmjuitXD/wu3
 7LH0fhLRykLgxgXg6yYIgtrg2Hq/BNsAYX68w7BzGFlAhnCwMUpABNp02Nk2DdX/tqa3Qf+XQv4
 bv5KxEDhhXmbv0H0+qlzNhhf/mi6/xMjw4QN4rf5Fu1cNHluMbtm7Ol7J9al63g3n5vyclvZCbE
 9IcwA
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jerome Berclaz <jerome.berclaz@proton.me>

TEGRA_LP0 is a hidden Tegra20 symbol, selected by the boards. Move it to
the common Tegra Kconfig so that Tegra30 can share it, and give it a
prompt so that boards can also enable it in their defconfig. Seaboard
still selects it.

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 arch/arm/mach-tegra/Kconfig         | 10 ++++++++++
 arch/arm/mach-tegra/tegra20/Kconfig |  5 -----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/arch/arm/mach-tegra/Kconfig b/arch/arm/mach-tegra/Kconfig
index c43192d38..240392c14 100644
--- a/arch/arm/mach-tegra/Kconfig
+++ b/arch/arm/mach-tegra/Kconfig
@@ -196,6 +196,16 @@ config TEGRA_SUPPORT_NON_SECURE
 	  Certain impossible actions will be skipped if the CPU is in NS mode,
 	  such as ARM architectural timer initialization.
 
+config TEGRA_LP0
+	bool "Tegra LP0 warm boot support"
+	depends on TEGRA20
+	select TEGRA_CLOCK_SCALING
+	select TEGRA_CRYPTO
+	help
+	  Save the SDRAM parameters in the PMC scratch registers and prepare
+	  the warm boot code, so that the boot ROM can resume Linux from LP0
+	  (deep sleep).
+
 config CI_UDC_HAS_HOSTPC
 	def_bool y
 	depends on CI_UDC && !TEGRA20
diff --git a/arch/arm/mach-tegra/tegra20/Kconfig b/arch/arm/mach-tegra/tegra20/Kconfig
index b07b5a155..9333ac421 100644
--- a/arch/arm/mach-tegra/tegra20/Kconfig
+++ b/arch/arm/mach-tegra/tegra20/Kconfig
@@ -1,10 +1,5 @@
 if TEGRA20
 
-config TEGRA_LP0
-	bool
-	select TEGRA_CLOCK_SCALING
-	select TEGRA_CRYPTO
-
 config TEGRA_PMU
 	bool
 

-- 
2.53.0


