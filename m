Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B9E606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q3N3SkZf;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Yz7lBdNu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC8E46073F;
	Mon,  7 Dec 2026 16:55:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q4YZdwFhzLFz; Mon,  7 Dec 2026 16:55:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6498160716
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662551;
	b=GeoZ0sARDC6UC+syMkDX/E7AyNP93cm7SD/fs96G4SdokpjommBscuDdCSO3AzqZJpmw
	 cMaN/akYfhSDCB1m977YKyi3dHc1yQLzG8HQ3zmZJcFUrhJimvrzo1G7ZgFb0R/F9mWvl
	 ACCb/Pe/+vnegFzl3O2r2mv6RuVAsg3kgclqF7f8MSB4kVXX2P6A/FyxjLhsUrwhTtJV6
	 7Y6YMG0nzlRhh28BkEFAmHA4qpwPnaOo6zQOKjgzZUJkn7RTJnhWo6VRepg9cIibjvUnn
	 GRjmJXp7qD7CkomyZ9v3NUzlGP1ORYQGoSPI++lou9tdraGWBrhUDHXZMwC0ukmNcXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662551;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AMWFBrwqMVtAXu9DM6+ClrP3SyJUVx392HcrLEHO2uw=;
	b=K1KK5w06VOc8mHjXpyRbpYkXi4n7dKHfORughOjRsgjhpBp5PPhbUlwE/Ta2jXWzLMoc
	 OI/rX3gC1eP5Wzj44j+bCYi2m0zML4ydGKjTnvIs3iuFdwW0lpFEbEjcmJQIHfwkqV58X
	 hMMUgHk11m6m0dp2PKXYj82/CxeOVngwCxhQ2F69kn/aH9qf6fPtMy9EYRZ3mrjf1j7o9
	 Lc2Ddk+b70TLTBpKW3OW3kWt39JquzpozuoZ+krrA1lKNyMIsVQcP3Amh33R6uF0fpB+W
	 RHMPX/ql5xzUxPNySZoUj20slJMOcWwxit2uAmypKztb14n0kxb7HBQOZ0+5hE30Wrg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662551;
	bh=AMWFBrwqMVtAXu9DM6+ClrP3SyJUVx392HcrLEHO2uw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q3N3SkZfnwTGZt4UxpDQz/jPUh+vBAIXyqFoYA1p+ZIGGieQ0WKN2uApsnElhlN7r
	 LU6EawzgQnzdGshAkce1sm+enAYzdIwVP8yEAmjgDaUzjM4xFcDWUbW05iT3EHLQR1
	 z/3mD2ZWMp9iy0yZzGegngF39ASHRHk5rNW40+KnZ+IkhLtIczkDOIoT7YF2TkblJd
	 Hk7/XJIHobkXJyscx/B5hpeAQ0Gb006V36pvFjC16VYPpJTy+9wcW9R71rTzZ/q69K
	 QIVmX7FDT/q0yiUURPxV1hg8wT9XcMuu6LwIWSclpHq0cQM2FyAB7/YMLTXHtGez7m
	 pyOr0vVqvsNKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6498160716;
	Mon,  7 Dec 2026 16:55:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 475C5B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 396D380EF9
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D_03dpcn61rM for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 45D2980E12
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Yz7lBdNu
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 45D2980E12
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:46 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so37829965e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662545; x=1797267345;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AMWFBrwqMVtAXu9DM6+ClrP3SyJUVx392HcrLEHO2uw=;
 b=Yz7lBdNuOqARPbR6j9vwWFR8Z7UXdrxaKF26gAIXnKxrBMDy8N5GyEAhjLs2koOQiB
 +uoJtp+i5LM4qHDvtd/yN2lD7RnH+Yf0WhhglzgZrYhqpzTxF0Zh0o3k7Q+pMDZIe3RJ
 k+JZLC4mwcu6p/z3KBM6Vp9f5BcQakTW/Jb2U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662545; x=1797267345;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AMWFBrwqMVtAXu9DM6+ClrP3SyJUVx392HcrLEHO2uw=;
 b=PoDeYxScc/MbdChDYB/EieNZvU71CQzfnlVlPPjCezXSX1b8yYOgTFkuGH5vvr4o+C
 s85CqcaIYTeycQy/LBNaF/h9TeOf5kTDG7AEiA0Q5yrboMhL0/qYTVi4ZexgjPdhC2/8
 KVo5Q2e907ZvvYQpNUcF3D3QiNm5vbXFCUtUJPvctZcxRl8VKjkvFsETxlyFDoeiarNy
 KjG2hsvC5Dmxt0QAxu7uetLzMVPd8DHd6q9od+ObLJL8wzzwTXGqItQEbwEvGURH/hQ3
 eJdcwI9AsJSRVmzuQ9AxfTiuRyKNnMiQfra3THuPAika+Jz1qfTaHng2JQnyNUMJ9/dK
 60iQ==
X-Gm-Message-State: APuU4Z8VXrRUPRP/bVZWvFE0V0Y9f58O0B5ms6WDNzgfaZFWeQvugR3S
 I1yKuximNCQM6eSNKKxmrpi1NxJc/0R0CF6yEQfRLwFGHBfdn2iHdQT8Ec1R8Ip4iOhzcChYQIp
 3GZd9
X-Gm-Gg: AZFdTZdilZdmpSLfZ3LM5IlpgeRFP6Sfbo4rEveqCl6CzrImgmuwInBXy9AI9FQVbm8
 jtAmh5AcgDn0nFVToKMMwAPjFNvdBCk6wJHGLEBJwLW1xZGWHTnbBgkbZsKjnP3+lhFLRNccJ1D
 CRrPW4JwtTF2W5rsGKAbsmH3PsIPk4jM9972KsOwsPSwAxT+9JKcP5tGMK+sKFLFXjRJv1nrYr4
 ODECrdTC86ICy5SUmj/Ygzl+fElIKihEbKY1ODOACvUo5KH/DRuILLu6p7kqQOtFYf/ZkuTwAKg
 E4ej/91kV2o8LcAmFBGycd2XApHPth2976PpydMgcexnyBhgSY6S+C3OQpJdyn6U/pBJ1B0kC8Q
 8sbhx25Hj0PKlDo/haUBi6s0vj5nxyqS5iptRfVRqbg3aqjPlyXIKs/SI1LTAtNI4TKTG8gVvyz
 sxFA5RnC3GOiu09uvip42G8vVq1La7aZvRWGk8YzSyGMmk34U/Lxz8Y95nJZwDm5DDak59xlnaR
 qDQ7BiiWOtcj+vNebWerSWA9453eXNDegsh5SKSiGyBobSowSquxDJJouqzJFZav9EFWKWMuH7p
 DbXj5FKuMfzKpCOHViCcTTrdyzenv3hoqPN7xMj3NLARxYoC0ZU/PjS/dFoEkqpnlMb6SwWJFgs
 2zHRc0aC27kV48QG8fEMphVx5WwqO8SM4+MP3NI33zYJrs2GYIeLSMlVmMrbgg0B3UKaC4MdIWM
 TVa7tgj4HLjmFBM5SwGZ731SwVJg==
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id
 5b1f17b1804b1-4bbeb8b07ddmr210223475e9.18.1796662545196; 
 Mon, 07 Dec 2026 08:55:45 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aa8ea5sm3017505e9.0.2026.12.07.08.55.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:44 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 3/4] imx8mn_bsh_smm_s2/pro: enable simple frame-buffer
Date: Mon,  7 Dec 2026 17:55:32 +0100
Message-ID: <20261207165536.1403238-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165536.1403238-1-dario.binacchi@amarulasolutions.com>
References: <20261207165536.1403238-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Enable the options needed to pass the frame-buffer set up by U-Boot
to the kernel as a simple-framebuffer node.

Co-developed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v4:
- Add commit message

 configs/imx8mn_bsh_smm_s2_defconfig    | 3 +++
 configs/imx8mn_bsh_smm_s2pro_defconfig | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/configs/imx8mn_bsh_smm_s2_defconfig b/configs/imx8mn_bsh_smm_s2_defconfig
index f63948806ed0..fd463981d91f 100644
--- a/configs/imx8mn_bsh_smm_s2_defconfig
+++ b/configs/imx8mn_bsh_smm_s2_defconfig
@@ -28,7 +28,9 @@ CONFIG_FIT=y
 CONFIG_FIT_EXTERNAL_OFFSET=0x3000
 CONFIG_SPL_LOAD_FIT=y
 CONFIG_DISTRO_DEFAULTS=y
+CONFIG_OF_BOARD_SETUP=y
 CONFIG_OF_SYSTEM_SETUP=y
+CONFIG_FDT_SIMPLEFB=y
 CONFIG_DEFAULT_FDT_FILE="freescale/imx8mn-bsh-smm-s2.dtb"
 CONFIG_SYS_CBSIZE=2048
 CONFIG_SYS_PBSIZE=2067
@@ -122,6 +124,7 @@ CONFIG_VIDEO=y
 CONFIG_VIDEO_LCD_SYNAPTICS_R63353=y
 CONFIG_VIDEO_BRIDGE_SAMSUNG_DSIM=y
 CONFIG_VIDEO_MXS=y
+CONFIG_VIDEO_DT_SIMPLEFB=y
 CONFIG_BMP_16BPP=y
 CONFIG_BMP_24BPP=y
 CONFIG_BMP_32BPP=y
diff --git a/configs/imx8mn_bsh_smm_s2pro_defconfig b/configs/imx8mn_bsh_smm_s2pro_defconfig
index 713121eda886..304e8dd0266b 100644
--- a/configs/imx8mn_bsh_smm_s2pro_defconfig
+++ b/configs/imx8mn_bsh_smm_s2pro_defconfig
@@ -29,7 +29,9 @@ CONFIG_FIT=y
 CONFIG_FIT_EXTERNAL_OFFSET=0x3000
 CONFIG_SPL_LOAD_FIT=y
 CONFIG_DISTRO_DEFAULTS=y
+CONFIG_OF_BOARD_SETUP=y
 CONFIG_OF_SYSTEM_SETUP=y
+CONFIG_FDT_SIMPLEFB=y
 CONFIG_DEFAULT_FDT_FILE="freescale/imx8mn-bsh-smm-s2pro.dtb"
 CONFIG_SYS_CBSIZE=2048
 CONFIG_SYS_PBSIZE=2067
@@ -111,6 +113,7 @@ CONFIG_VIDEO=y
 CONFIG_VIDEO_LCD_SYNAPTICS_R63353=y
 CONFIG_VIDEO_BRIDGE_SAMSUNG_DSIM=y
 CONFIG_VIDEO_MXS=y
+CONFIG_VIDEO_DT_SIMPLEFB=y
 CONFIG_BMP_16BPP=y
 CONFIG_BMP_24BPP=y
 CONFIG_BMP_32BPP=y
-- 
2.43.0

