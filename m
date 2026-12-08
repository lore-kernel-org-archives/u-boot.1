Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61C2606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 04:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TV+r0rIH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5g8Sqk9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B69898104C;
	Tue,  8 Dec 2026 04:35:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ToBWrV4UqvzW; Tue,  8 Dec 2026 04:35:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B94398103B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796704553;
	b=HzC/x/NstkqsY5JOYXDkivuNVGwlzX3x+oQHcH4HMwvxexkKIyrpNYktswx5p2T7Bbd2
	 SaWAEcqz+IYqHv5VzvgBtmkc/U2fYNYazMcIANJiUCRPQ/iYpXnVyZRz2/c3J/GclYCbu
	 TNpwpBl9tSeUKKth2ViJNE1jPg2RVCs0TJA5AkEmBXXOHCeIqT3obsfDS9l2+Qjxa7Eej
	 4LJGFZFDxw8hlrf2DATMP3QRXB2ECtuubnfd+ShnkK9FNfCaZ/Omr4m15T3H/n7zZEgbv
	 gvWfvrJzkvVFiGldSsYkbw50aOIWHQhsXoTTO9+q0yc1kURAP1jOt341d32mYbHEFVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796704553;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Kc6McSuPa4CXaafaS1kPtAJNnHdo27F5rEvWSRxFDnY=;
	b=YUG/rU3h8YUj/PqPFBZRmXLoL8w9rQD+H8rb81dXYYtP2k5nJwKII1VeROMgqZdglLc1
	 6W7+/XuYp0jjLZBNZnbD7oBoTd5KsguxdYUfMxBtemBG+73nnUuEq7YYeKhQiDyZAO2j4
	 RsPVgNckxYyMOE6A6rEfdpd4ODwnU6EgnvPg2KnsWyfjMTwX+QLLppAJSni7RRwr3AXTy
	 4mDS2KI2JfeWIQ0YHjemVx0GJJ+z0ikZRLku3hFsjALjgCTxDLQfbkaut7Dtl/bVRFqIC
	 idDr9GS8Kat0YeD0Y0Wq2HipcFNkwbtVOSwAJMmc6nJAJsAjUr3Vp+e/aaYzWfLa+og==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796704553;
	bh=Kc6McSuPa4CXaafaS1kPtAJNnHdo27F5rEvWSRxFDnY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TV+r0rIHjH5U/7oh4eaO3oTY7ycH6o4hTX9hdCXfP/q1Ab/kkZ4TSLdxdL3zbz8YL
	 DpIgsNuG8DefvVJ8vkn8tOE4vh9JdUVB2zMvqzpCn0hiKDxA/hb0cSKgYunXx3tL+d
	 NKuKZvWEpDnLmS7Sq/DjAVbF2M+Ynn6wYELBjQNZ+MASV2H+yENEJWXbGdixR1E8Wl
	 6Z3MZ/X9RtXkTKB5R5UjvwmPYGyG67PRk9tlas4BmmKzWQ8YIXpDQ09ANDqXhoTALo
	 dXkPQ2TKCAO3Q7O+JrSEkTkA+po1ENujG3zQjrE+3ctecEqXO8YB5v6huVbogwt6Zv
	 xyrtZgzrszj8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B94398103B;
	Tue,  8 Dec 2026 04:35:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 63F5C325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 02:40:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 564EA4059E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 02:40:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ElcxBSWj6R4N for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 02:40:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 45D9840587
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1231; helo=mail-dl1-x1231.google.com;
 envelope-from=asai.6265@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=V5g8Sqk9
Received: from mail-dl1-x1231.google.com (mail-dl1-x1231.google.com
 [IPv6:2607:f8b0:4864:20::1231])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 45D9840587
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 02:40:09 +0000 (UTC)
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1b59dfe466bso4728480c88.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 18:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796697609; x=1797302409;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Kc6McSuPa4CXaafaS1kPtAJNnHdo27F5rEvWSRxFDnY=;
 b=V5g8Sqk9P7mYR+OsTFpWRCKJ/3+AKu9AFIKi1YM665Pq/DnCqXx4KDFIRujgIK83lX
 TPc7gptgaJWu/KAZtVdZXm45ngZMFdtlQzvf5tE66sfEBzDIQdyJNgUKt0Z0VH+neK+K
 oiayBxSv7K/OnUj8J+WlTECtbyPjRL/e+Gwf/qaPhqWiLijZmxj/rG1h9WDN8Ty1qtb3
 CLWp+Zr099OAwqGY6fxxXzmxMc0LobCkoHTN/e4Uol2SBOVH8SigNLbxNnl4hiVTu/vV
 lF5gF6sE9jtD3YYfc0wAGdLj8af0ooh7WE1K5R2ZPEFFz+7nq2P9foEhZjfG2kWRi48z
 D8zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796697609; x=1797302409;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kc6McSuPa4CXaafaS1kPtAJNnHdo27F5rEvWSRxFDnY=;
 b=R/p9jiVlKtBHHX21qIDVWpOtPax7eY36z4RrZ6hLcuf8u97GeN0DIsMdDv41uEEKin
 no1i4z3Qtn1aMnGewpH5kA1uP2CaMcyF07m9H2UYJz2yU8uMwxE0S18f3r6HF5mFMIEN
 i0Rwah0vCAL6DuxWuXD9W3mFvOTDhvNX27I8HF5UHK1GumXvIfKvKk0s9Xrz8oCLNkyb
 RO9seobcAWn1L8AIn/M414alzeOHWX/+CgshvD/l+UH2Gd9XAtYTFZ/+nCVRlvqFUAwx
 zrDejD/QqBXDR0MzWvEy9DpNhc+NV9bQ05dcrZaTVVPB3aV+R3DR6xu/h1xOyJ+bViW6
 GAlw==
X-Forwarded-Encrypted: i=1;
 AL+hErH9PwoWCz13SSUyqtsn4Wzbx+/wbr5siPePPqjKv/aStLLH+QVncsdxaJ2m68mEYwuuvHTnmFs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z87CBsMKyexUSGB7IsOZEhZwoLEv799fzqnnpFZxAvhMeVwnPtM
 ul5B2m3XnbsU6i+/FG/6xsJhDj8UuNSDyGipijS+L34bCtx5UyByb/zu7hf2vLHI
X-Gm-Gg: AZFdTZfM8FrhcBMYdFtedj9e267EL/IYFKr/arMUzGHIGyshdquiDVjIcitE/aeZCCg
 BkumAvlz+KvVbbMkcB4+dbNemc/IE+2h2kEg8QeiQxZqkaURKOTRptzXcMaGTbE7j7Zxe4/y56/
 JNI0dggX3Y/6YkzisINWLSK8y12a+CJcwd4zEUjUaWxk2irzE05PLal++eH6ypLRrBiIRFeGHyl
 pWTscxp+ZnA7aBExPrdDuUMunXgCJzeJIV5ZsLxLZTmKlNtVQ0e9wgZ+lPLRVhARf1Q60EdJQyp
 6ORiIxPmSqnXkNyyoeJ6AUGeivmEcWCGW+XCNt+gm5q6/7I658BF1W6V1CgoWKXEoXvGHpxaCZp
 ekWgECpSCOC11H+Fnsb5aQzJIX16vpUBbDGBiB1LcIpfgjMm1Eq3YkbQuwk1c1DHkKse7SUG9MB
 Of7bfaamVUd6aPsFCQW3bQ4k/DDh8nxcgJgj9pC70bfb4pavkXQgyCTw5b4KDk2EasBhjUM/eur
 vaKPbBiRaQMXjlZpT5PkjCoujOqLASnr9F8OwheM3ClBhG0xW6r3d3Vm1lzwxkhYD03qzntTbKf
 aLfnkdkBVxRMFpySsKwSrLDdUEossVA+UZhzQI3x7A3uJTQJLoFdJaaxx0+dqY/s8fvF1S1wr1F
 cuAUl
X-Received: by 2002:a05:7022:b1c6:10b0:1b5:c353:7efc with SMTP id
 a92af1059eb24-1b5d70cee0amr11362608c88.12.1796697608845; 
 Mon, 07 Dec 2026 18:40:08 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com
 ([2400:4053:d960:1a00:580:6bf7:f37:7540])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646ce0fsm37028845c88.12.2026.12.07.18.40.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 18:40:08 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: FUKAUMI Naoki <naoki@radxa.com>,
	Quentin Schulz <u-boot@0leil.net>
Cc: Jonas Karlman <jonas@kwiboo.se>, Kever Yang <kever.yang@rock-chips.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
Subject: [PATCH v2] rockchip: rock-4c-plus: Configure IO domains in SPL
Date: Tue,  8 Dec 2026 11:39:56 +0900
Message-ID: <20261208023956.407991-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 04:35:49 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

On the ROCK 4C+, nothing is printed on the debug UART after a cold
boot until U-Boot proper configures the IO domains, so the TPL and
SPL output is lost.

PMUIO2 is supplied by vcc_3v0_s0, which is LDO7 of the RK809 and is
already enabled at 3.0V at power-on. However, PMUIO2 is in 1.8V mode
after reset. Its voltage mode is set by the strap on the
GPIO0_B1/PMUIO2_VOLSEL pin, which is pulled down on this board.
U-Boot proper later sets bit 8 of PMUGRF_SOC_CON0, so that the
voltage mode is taken from bit 9 instead of the strap, and sets it
to 3.0V to match pmu1830-supply in the DT.

Enable the PMIC, regulator and IO domain drivers in SPL, and add
bootph-pre-ram to the related nodes. The IO domain driver then reads
the voltage of the supplies and configures the IO domains early in
SPL.

With this, the output is visible from SPL on a cold boot. The TPL
output is still not visible.

Tested on ROCK 4C+ V1.41.

This patch was written with the help of Claude (claude-opus-5-5).

Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
Changes in v2:
- Fix the description: LDO7 is already at 3.0V at power-on; the cause
  is the PMUIO2 voltage mode set by the GPIO0_B1 strap
- Drop &i2c0, &pcfg_pull_none and &rk809 (Quentin)
- Keep &i2c0_xfer: it is referenced from pinctrl-0, not a parent of
  vcc_3v0_s0, and is not in rk3399-u-boot.dtsi. Without it, I2C does
  not work in SPL and the output is lost until U-Boot proper.
- Sort the nodes alphabetically (Quentin)
- v1: https://lore.kernel.org/all/20261106000815.217889-1-asai.6265@gmail.com/

Tested on top of the series "ram: rk3399: Fix LPDDR4 tRFCab for
high-density devices", because this board does not boot without it:
https://lore.kernel.org/all/20261101185441.755448-1-asai.6265@gmail.com/
---
 arch/arm/dts/rk3399-rock-4c-plus-u-boot.dtsi | 16 ++++++++++++++++
 configs/rock-4c-plus-rk3399_defconfig        |  7 +++++++
 2 files changed, 23 insertions(+)

diff --git a/arch/arm/dts/rk3399-rock-4c-plus-u-boot.dtsi b/arch/arm/dts/rk3399-rock-4c-plus-u-boot.dtsi
index 7a6af430a6f..e748ab11cff 100644
--- a/arch/arm/dts/rk3399-rock-4c-plus-u-boot.dtsi
+++ b/arch/arm/dts/rk3399-rock-4c-plus-u-boot.dtsi
@@ -18,6 +18,14 @@
 	};
 };
 
+&i2c0_xfer {
+	bootph-pre-ram;
+};
+
+&io_domains {
+	bootph-pre-ram;
+};
+
 &pcfg_pull_none_18ma {
 	bootph-pre-ram;
 	bootph-some-ram;
@@ -28,6 +36,10 @@
 	bootph-some-ram;
 };
 
+&pmu_io_domains {
+	bootph-pre-ram;
+};
+
 &sdhci {
 	cap-mmc-highspeed;
 	mmc-ddr-1_8v;
@@ -46,6 +58,10 @@
 	};
 };
 
+&vcc_3v0_s0 {
+	bootph-pre-ram;
+};
+
 &vdd_log {
 	regulator-init-microvolt = <950000>;
 };
diff --git a/configs/rock-4c-plus-rk3399_defconfig b/configs/rock-4c-plus-rk3399_defconfig
index 0f6bdfdfb06..d3870586cf7 100644
--- a/configs/rock-4c-plus-rk3399_defconfig
+++ b/configs/rock-4c-plus-rk3399_defconfig
@@ -9,6 +9,7 @@ CONFIG_DEFAULT_DEVICE_TREE="rockchip/rk3399-rock-4c-plus"
 CONFIG_DM_RESET=y
 CONFIG_ROCKCHIP_RK3399=y
 CONFIG_ROCKCHIP_SPI_IMAGE=y
+CONFIG_SPL_DRIVERS_MISC=y
 CONFIG_TARGET_ROCKPI4_RK3399=y
 CONFIG_SYS_LOAD_ADDR=0x800800
 CONFIG_SF_DEFAULT_BUS=1
@@ -24,6 +25,8 @@ CONFIG_DEFAULT_FDT_FILE="rockchip/rk3399-rock-4c-plus.dtb"
 CONFIG_DISPLAY_BOARDINFO_LATE=y
 CONFIG_SPL_MAX_SIZE=0x40000
 # CONFIG_SPL_RAW_IMAGE_SUPPORT is not set
+CONFIG_SPL_I2C=y
+CONFIG_SPL_POWER=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0xE0000
 CONFIG_SPL_ATF_NO_PLATFORM_PARAM=y
@@ -48,6 +51,7 @@ CONFIG_ROCKCHIP_GPIO=y
 CONFIG_SYS_I2C_ROCKCHIP=y
 CONFIG_LED=y
 CONFIG_LED_GPIO=y
+CONFIG_SPL_ROCKCHIP_IODOMAIN=y
 CONFIG_MMC_DW=y
 CONFIG_MMC_DW_ROCKCHIP=y
 CONFIG_MMC_SDHCI=y
@@ -65,7 +69,10 @@ CONFIG_PHY_REALTEK=y
 CONFIG_PHY_ROCKCHIP_INNO_USB2=y
 CONFIG_PHY_ROCKCHIP_TYPEC=y
 CONFIG_PMIC_RK8XX=y
+CONFIG_SPL_PMIC_RK8XX=y
+CONFIG_SPL_DM_REGULATOR=y
 CONFIG_REGULATOR_RK8XX=y
+CONFIG_SPL_REGULATOR_RK8XX=y
 CONFIG_PWM_ROCKCHIP=y
 CONFIG_RAM_ROCKCHIP_LPDDR4=y
 CONFIG_BAUDRATE=1500000
-- 
2.43.0

