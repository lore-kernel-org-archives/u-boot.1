Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6046606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v2aOPkvR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHPbLZHE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8445840BF5;
	Wed, 23 Dec 2026 20:14:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pa-pzGekboCD; Wed, 23 Dec 2026 20:14:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DDA9A40BFA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798056883;
	b=khn6T1nG4EZvasrPxSLVL7ifKb4OZK5c/tN/5tKvKa6szsImoXKxSezDj3Zr6Ls0LEz0
	 jOUqEEfGOiSRht5MCalWXZGo8I4odpnjqQGHSBDPsRmxxaUxqwzUEHtj7J3Uc4xLiast0
	 KsdVy/Kzu/YqenmYBuURUq4uIH3vx5fNFE32m41n0u16VJ3LjwWeIFaPlh9WOKqFBgNDZ
	 QsFPzrJ3d/gNE/1lc57tJOReIzco+D1CsHT9CLPUam5p74Ng2OvjmGI+AEGFJlovf2tQJ
	 LH0myhdfhIEYRN9c55t0hK1IxbHhPyfLQrQA8jHk98rsI71y5BWwm0sI1vn3ItWC/tA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798056883;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=WypctMrNlYJ95eDL/a3CyDty9doEGVvuZvjZz5uZV2A=;
	b=iLx02Yw7ynbsacFyeGaxzu9STFahoejDYs/sWDLEdPyQFaXLr3KwmxaMJjOQOYAv/gpy
	 WzwBiHCVch4EpdtUwPaesxT1vWyTR37DneJmywxlV/jcIDJTgQ7HJfT8a8pwqFQ4REDgV
	 HlO/yCjzDzyJgs186GWO+DTEYo2Q2nUJajy/FFJ25dP/zGlDC0liwWz8f+3XhF8xuEx5U
	 5vCB6OBO6djPmLrBVgj1KCq8u4cT2+D4JcQB15yGsuCR5RL2IgnjuLKw5ItbGeum2wYm2
	 hl4xKXOwGFJ/0pnAheLEsEROP1RaBwJiA6rRWtfwbDKy5N0t9hYn9c2zrG3UrcfxOWw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798056883;
	bh=WypctMrNlYJ95eDL/a3CyDty9doEGVvuZvjZz5uZV2A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=v2aOPkvR9Nu6p53YpyfRINwZA0ogibjTWaZ0grj9hPipSuahcgk+p5+B/z6nNljl7
	 BG1AWJry/zCgAJiUKyHZldeYhc93opHxn8aIkZOSGBlG2aMcmdjlBHp2KGzG34QBi5
	 6L02UDcCaxtHCMc1x3xdEBvLttmrcdH40oXMXMSOhsPQDsqOjVSo6bIHDdsX7gg2DG
	 XfzjzR4BQD1FelKaZeejpO4+kaVBgVG81iBNqF0oDtMeINDcRoCQuZ1e0zoROGTwjr
	 wnQFKwLVQvc9jKtZ+GTxzPf1bp7gdO6oQvsZ7iVqxZc4C8RxUVyBvBBpyNmAQczGpo
	 9Devk1L2emasQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DDA9A40BFA;
	Wed, 23 Dec 2026 20:14:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E192122D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D3B5580E95
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lIwVA2VeG8uj for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 849F080E9B
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+jerome.berclaz.proton.me@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bHPbLZHE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 849F080E9B
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0B9D4437AC;
 Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id EE2C11F000DC;
 Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055804;
 bh=WypctMrNlYJ95eDL/a3CyDty9doEGVvuZvjZz5uZV2A=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=bHPbLZHE2su+CZbNliTjGTaX9C+/15dymcD300vFsJf2fFB69eP6DjU619xw1wyRv
 Uy8Zi1T2OWPpMQ18yN4QFOWcsE95ucKWIrp7/+lvB/J3+nivaAWpGHp2x8t4b0fdP8
 +cWnAElQe2wcoMg/xkdnj6Fn7k2AVNIbgenlnMxa8duvghO1Ri/tBukIwe/lQiWGDo
 tckaIPCiZTyXJC5RwzyiLnHXnQSZTBYmOdvplk3r66PUlRiUrXCat8L5YBHoEnMkdl
 MpfuMkSeeCbqvq/kJycXBudUuA/3OmFhmcNbhIN84Bo8imCmD9EcKu7NUaWZdIWxMA
 LVr9VAWglYSfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7C09C57144;
 Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 11:55:40 -0800
Subject: [PATCH 8/8] ARM: tegra: enable LP0 on Tegra20 and Tegra30 boards
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-tegra-lp0-v1-8-635d7889fcad@proton.me>
References: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
In-Reply-To: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
To: u-boot@lists.u-boot-project.org, Ion Agorria <ion@agorria.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Peter Geis <pgwipeout@gmail.com>, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7258;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=35FZrQFkaikQtMJ3Gxo8sntPExhfQI9Tn7q6+ALLJMo=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNk66hURG4J+qXH2+a7Zp7f22b2P77ijdnsFfX2xZcrmL
 QfVtz+d3lHKwiDGxSArpsjC2mCYOv8EW0Ch/rxDMHNYmUCGMHBxCsBEpp5kZDjF7vl+ivJe7h+7
 Hgpc+v7Ycq5LzMQ953LcVE/WmRTklgYy/PfNn2qe9u6fQtqtKVoqiUZzlT/rSHK8L9Dt9J/Nydr
 fygMA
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

Enable TEGRA_LP0 on the Tegra20 and Tegra30 boards that have the AES
engine (BSEV) enabled, so that they can resume Linux from LP0: the warm
boot image is encrypted and signed with it. The Surface RT did not
enable its BSEV node yet, so enable it too.

Tested on a Microsoft Surface RT (Tegra30) with U-Boot started over RCM
and Linux suspending to LP0, waking by RTC alarm, power button and lid,
and on an LG P990 (Tegra20), waking by RTC alarm and power button.

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 arch/arm/dts/tegra30-microsoft-surface-rt.dts | 4 ++++
 configs/endeavoru_defconfig                   | 1 +
 configs/grouper_defconfig                     | 1 +
 configs/ideapad-yoga-11_defconfig             | 1 +
 configs/mot_defconfig                         | 1 +
 configs/n1_defconfig                          | 1 +
 configs/ouya_defconfig                        | 1 +
 configs/picasso_defconfig                     | 1 +
 configs/qc750_defconfig                       | 1 +
 configs/star_defconfig                        | 1 +
 configs/surface-rt_defconfig                  | 1 +
 configs/transformer_t20_defconfig             | 1 +
 configs/transformer_t30_defconfig             | 1 +
 configs/x3_t30_defconfig                      | 1 +
 14 files changed, 17 insertions(+)

diff --git a/arch/arm/dts/tegra30-microsoft-surface-rt.dts b/arch/arm/dts/tegra30-microsoft-surface-rt.dts
index 77cd79cb0..56333c361 100644
--- a/arch/arm/dts/tegra30-microsoft-surface-rt.dts
+++ b/arch/arm/dts/tegra30-microsoft-surface-rt.dts
@@ -50,6 +50,10 @@
 		};
 	};
 
+	bsev@6001b000 {
+		status = "okay";
+	};
+
 	pinmux@70000868 {
 		pinctrl-names = "default";
 		pinctrl-0 = <&state_default>;
diff --git a/configs/endeavoru_defconfig b/configs/endeavoru_defconfig
index 3d91ba7c7..2b90f16d7 100644
--- a/configs/endeavoru_defconfig
+++ b/configs/endeavoru_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x82000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_ENDEAVORU=y
 CONFIG_CMD_EBTUPDATE=y
 CONFIG_TEGRA_FASTBOOT_FLASH=y
diff --git a/configs/grouper_defconfig b/configs/grouper_defconfig
index c329ced0d..82241622b 100644
--- a/configs/grouper_defconfig
+++ b/configs/grouper_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x82000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_GROUPER=y
 CONFIG_CMD_EBTUPDATE=y
 CONFIG_TEGRA_FASTBOOT_FLASH=y
diff --git a/configs/ideapad-yoga-11_defconfig b/configs/ideapad-yoga-11_defconfig
index 7160029a6..2b18699da 100644
--- a/configs/ideapad-yoga-11_defconfig
+++ b/configs/ideapad-yoga-11_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x82000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_IDEAPAD_YOGA_11=y
 CONFIG_CMD_EBTUPDATE=y
 CONFIG_TEGRA_FASTBOOT_FLASH=y
diff --git a/configs/mot_defconfig b/configs/mot_defconfig
index 4c96398f1..abb39489e 100644
--- a/configs/mot_defconfig
+++ b/configs/mot_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x2000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA20=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_MOT=y
 CONFIG_TEGRA_ENABLE_UARTB=y
 CONFIG_CMD_EBTUPDATE=y
diff --git a/configs/n1_defconfig b/configs/n1_defconfig
index 9aa51b3ce..57cf30141 100644
--- a/configs/n1_defconfig
+++ b/configs/n1_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x2000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA20=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_SAMSUNG_N1=y
 CONFIG_TEGRA_ENABLE_UARTB=y
 CONFIG_CMD_EBTUPDATE=y
diff --git a/configs/ouya_defconfig b/configs/ouya_defconfig
index 5ccecee4e..d6db62f20 100644
--- a/configs/ouya_defconfig
+++ b/configs/ouya_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x82000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_OUYA=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y
diff --git a/configs/picasso_defconfig b/configs/picasso_defconfig
index 0ae401c5a..8453ebe7e 100644
--- a/configs/picasso_defconfig
+++ b/configs/picasso_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x2000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA20=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_PICASSO=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y
diff --git a/configs/qc750_defconfig b/configs/qc750_defconfig
index 588f6a621..8687941fb 100644
--- a/configs/qc750_defconfig
+++ b/configs/qc750_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x82000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_QC750=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y
diff --git a/configs/star_defconfig b/configs/star_defconfig
index 04070d817..10a06437f 100644
--- a/configs/star_defconfig
+++ b/configs/star_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x2000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA20=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_STAR=y
 CONFIG_TEGRA_ENABLE_UARTB=y
 CONFIG_CMD_EBTUPDATE=y
diff --git a/configs/surface-rt_defconfig b/configs/surface-rt_defconfig
index 2eafcd817..77fbb34ee 100644
--- a/configs/surface-rt_defconfig
+++ b/configs/surface-rt_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x82000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_SURFACE_RT=y
 CONFIG_BUTTON_CMD=y
 CONFIG_BOOTDELAY=0
diff --git a/configs/transformer_t20_defconfig b/configs/transformer_t20_defconfig
index e4ece34d1..52c30f05e 100644
--- a/configs/transformer_t20_defconfig
+++ b/configs/transformer_t20_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x2000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA20=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_TRANSFORMER_T20=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y
diff --git a/configs/transformer_t30_defconfig b/configs/transformer_t30_defconfig
index 7324a24a4..a5520c2ef 100644
--- a/configs/transformer_t30_defconfig
+++ b/configs/transformer_t30_defconfig
@@ -12,6 +12,7 @@ CONFIG_SYS_LOAD_ADDR=0x82000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_TRANSFORMER_T30=y
 CONFIG_CMD_EBTUPDATE=y
 CONFIG_TEGRA_FASTBOOT_FLASH=y
diff --git a/configs/x3_t30_defconfig b/configs/x3_t30_defconfig
index d8123e7ec..c6ed287a5 100644
--- a/configs/x3_t30_defconfig
+++ b/configs/x3_t30_defconfig
@@ -11,6 +11,7 @@ CONFIG_SYS_LOAD_ADDR=0x82000000
 # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
 CONFIG_SPL_HAVE_INIT_STACK=y
 CONFIG_TEGRA30=y
+CONFIG_TEGRA_LP0=y
 CONFIG_TARGET_X3_T30=y
 CONFIG_TEGRA_ENABLE_UARTD=y
 CONFIG_CMD_EBTUPDATE=y

-- 
2.53.0


