Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9EB606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dyHhnQJM;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mC3B8djw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2FCB80E12;
	Wed,  9 Dec 2026 09:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dsTbOZ-_aFNc; Wed,  9 Dec 2026 09:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 07D2580E20
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796806998;
	b=TyZAMC47cs1reJ7Z2SkIMaTG5MuSGqVdAWWlsPvytccmo406Q+hLuA1VONjLD5pDyzIt
	 D22GkIbPt8FTRBj5hSUtNspKwukRX+GRFstr+z6BbGuMJf+9uJdMz6HgIgKVnnPN35M7u
	 5gXjSFlGD7bwTBAe1TUKurSjrOCWVW3njKeMIzzGz+7FrSRmpywg/NXGVLEK4amLmoJxs
	 aM8IqxQIqJsTzPK0yCXxkT2NFPZKCFzTgJT07WBA/0CT358A44tcO7n+F5sqn8p/N6oMx
	 j24Y4nSV960gri5O6N3TxJBp32sB3xRCl2VHXkXJI2d6e+DA6hOAN+I69iAUC7RM/1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796806998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=/K1PxDr0J0u6JX9sDuqLV5aBRO+4YKLdWncY7hJ2LQQ=;
	b=PW+2v9e+fCBCz4rfnyexekNAbBDbbOhX8XLVSE2NyZM73wjliPm1Vk0PRMAH8wNLwm3u
	 E9m38+EFAvnpW6198ANS2wvW/c1yzJCjh8/yI7IqOD5ijTkM6KW/TpBniQEykdW9jGirP
	 XBqkO5BXs6h49woed3mLuhNqVHERumytcxsfrnyMLPJA5KAq3pjrCsBCfHBTgH1aShCcm
	 XUC5XXPy3D2KvJg50DSXBpUq0U6i5oV6Tce1bZj92viUm9DkxQ2hSyFZgGf2LhZmuPt2n
	 7NITbFN/2AOvGitcMUzGEU+Jxvn1zuLD7ajh3WNA5ENC3zRPeQ7f43MAhbrV3V/tp3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796806998;
	bh=/K1PxDr0J0u6JX9sDuqLV5aBRO+4YKLdWncY7hJ2LQQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dyHhnQJMinZ8nzoEsuw9cuQtKq3nT18JDG84PfntDjaBGMeDeZDyv2/xmSHruLmIz
	 zobDLhYlkE6llg1wxP/xxJKiqY421lU1Pb81aVmPWCbLUrYJkXs8jOVbaa8bNbkqAU
	 /Cmzs6D2+Hu5srewL4BgbLhmjH74WwJ2VRY463Jc6OjPaCk5AfVjtlxomf6YFVrDu9
	 ovdlyIZS9MULzc3rf34DRgSjPJAn+e/P0RfpigYsPraadp5lgIfrgZ6qqewIFJ2F8b
	 zdokyPAuUyRg1v1bArlrUdGmgBToLtCjNv7a//GC/shhIHO9AagHoBokhZvHN9GtDx
	 DHQ45J6YpOmMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07D2580E20;
	Wed,  9 Dec 2026 09:03:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B62DA4DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9BF8640560
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T4RTN19cMJW0 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:03:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 59EAF40426
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=mC3B8djw
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 59EAF40426
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:09 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso522983f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796806988; x=1797411788;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/K1PxDr0J0u6JX9sDuqLV5aBRO+4YKLdWncY7hJ2LQQ=;
 b=mC3B8djws+yhF4SYu2n6ZkHGh6FJUi6iXIMWkbFPXTQADzbYnFWvtJY9c7owU/GKVO
 gEFn6ahXB86AEsIZIAZ05AF5n28+AeT5xaOdDse9Oj6oj1LDE7Y2aIxMwFeJEnL1bXwV
 VTOmPS66R4HgI9TZKS6ctvD16W5ju5byX1IIIYCfChKYp+w73xKsXhVTcDNY1InTcsC8
 2Z47kHM9Fwvt3ya94xnwYeK9fZHYmI8yrpM0QWW87z1JQxXVhy8Mu0KYBqfVrnv8TDNj
 kirVSYte7aZ//GAF9KmXOmLMcKF0sP0HsG+8Dlwjc4xZqW5rHmCXp86Jp0nlt1nIlABZ
 XmYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806988; x=1797411788;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/K1PxDr0J0u6JX9sDuqLV5aBRO+4YKLdWncY7hJ2LQQ=;
 b=gva5QVoXPYwFzoRcn/IXCzM+d4a5tHV260cM/LS+q1HE4QZ5zjujXDlrW7q6ocOK+M
 zZOvoxBKOGiSoSvZc2hsxOUMZZqcRma/BuFR2cSzHzOLyIz6QEBUkpG+uwcqriqyr/EE
 Bvce6M6X8BvZ1u4w8M9DkB7xR+ZWR8VK5w1NpJdChbWWIziJgl3hjrrcEFKcr9y1wVoi
 lSJ0YNEqMj9bjHuUgA255TCpIkbgwimLc2r1mfSEOdPS8fVpLbMtNrSYGhVW6PmJL4/y
 B8nfNqAFmQP08k4gxisKSm/Z745nwox11YRJmsdc7MnuS47EcCNtFKi73D5JCTV0pZAE
 sWEw==
X-Gm-Message-State: APuU4Z/z9PaNflomr3ihkYVoReWlqvU4aR0GUqLh7yDEC3oFowauDB5b
 AshdGWQEaAfXXiSM6BNBOLmDaFSQNenBvW/3GsIBzZ1ItrTtDV9St/a8P3ZpBwRcA1Y=
X-Gm-Gg: AZFdTZcI0xgSesAkJXntnKostSeEwga/w/ShKDHFIcSj7F7B2uXa1MYdFTVSbGQRFsE
 X4XB1JOWvykLhkcLk+DMj1e9L1+dV/Y/V6tM1wGeL/CuVjUalQIPX9l3rxjx8ISYMQzt4y3U7JI
 fWf3nzYH9irkjQCHizDsNMTNxrbt5EqDFCwUoLgR2T3yYhcdd5kbOmpcCD+B+R/k058jp3BADOo
 HIpjd/Cvjv5oebeVrZVJ1pPiv63yFh+plQ0tsucpFqMuSa3CZrmLvQya6UGyKHeFOw27T3rTt9N
 OczHPMIYnRHUzkWyvQ0iY7xA5kBqRk+E83eSmEfEDo2uNW5VyPAU7QWdW9EEj2hDI7bnDPOXv7n
 DHeR4h+t4gfpXcRmFEOrmruv5kgmfwGDAo9yvgHKRP9WQJni538kmNHHYKgn06xquCAlKFvVLqx
 J3/GQYRdm7vk2AbF0UDa26guN0oCLD+ahEAQGcfjxmZSSwLv5cNTUhEL+cOmlKtskaQSLbjCq/K
 m1mtZX3kdHU86yKZ3sHRkH0iB0uM3vwEuU6qh30ZOWwCwPdFYFuqMG/UaAUaMzKGG2lstvmiGDA
 +Erse4wCtVVcRpN84bDVjdGgdrJoYZDNx0eVTi9YH0hcYf60Zc3c4loGlsu5w2Uarxg9H+R360D
 0dEYqZqW7wBtXoJsrPgNOSYRW/YFi/oQiwinJOvNmf2EYcbCIM8Z1kc3ViqJf36ZR7JSEtMDW81
 PHIEipANoIZg==
X-Received: by 2002:a05:600c:64c6:b0:4bb:9a6c:8712 with SMTP id
 5b1f17b1804b1-4bc0ed3325emr42318085e9.12.1796806988097; 
 Wed, 09 Dec 2026 01:03:08 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-f269-609e-a542-3b36.rev.sfr.net.
 [2a02:8434:7c41:c701:f269:609e:a542:3b36])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d90bb9sm16011565e9.5.2026.12.09.01.03.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:03:07 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 09 Dec 2026 10:03:35 +0100
Subject: [PATCH v2 5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS
 host controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-k3-pico-itx-add-ufs-support-v2-5-e56f07aec547@baylibre.com>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.16.0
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

Adopt [1] "riscv: dts: spacemit: k3: Add UFS support" until it lands in
dts/upstream, and enable it on the CoM260 and Pico-ITX boards.

Only tested on the Pico-ITX.

Link: https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/ [1]
Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 arch/riscv/dts/k3-com260-ifx-u-boot.dtsi | 29 +++++++++++++++++++++++++++++
 arch/riscv/dts/k3-pico-itx-u-boot.dtsi   | 29 +++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)

diff --git a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
index cce42122a01..a456f367589 100644
--- a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
+++ b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
@@ -7,3 +7,32 @@
  * riscv: dts: spacemit: k3: use com260 8gb memory configuration
  */
 / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
+
+/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
+ * riscv: dts: spacemit: k3: Add UFS support
+ */
+&soc {
+	ufshc: ufshc@c0e00000 {
+		compatible = "spacemit,k3-ufshc";
+		reg = <0x0 0xc0e00000 0x0 0x40000>;
+		clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
+			 <&syscon_apmu CLK_APMU_UFS_REFCLK>;
+		clock-names = "axi", "ref_clk";
+		resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
+		interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
+		lanes-per-direction = <2>;
+		operating-points-v2 = <&ufs_opp_table>;
+		status = "disabled";
+
+		ufs_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-1 {
+				opp-hz = /bits/ 64 <491520000>,
+					 /bits/ 64 <19200000>;
+			};
+		};
+	};
+};
+
+&ufshc { status = "okay"; };
diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
index 8995d5e137e..7924699b74f 100644
--- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
+++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
@@ -7,3 +7,32 @@
  * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
  */
 / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
+
+/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
+ * riscv: dts: spacemit: k3: Add UFS support
+ */
+&soc {
+	ufshc: ufshc@c0e00000 {
+		compatible = "spacemit,k3-ufshc";
+		reg = <0x0 0xc0e00000 0x0 0x40000>;
+		clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
+			 <&syscon_apmu CLK_APMU_UFS_REFCLK>;
+		clock-names = "axi", "ref_clk";
+		resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
+		interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
+		lanes-per-direction = <2>;
+		operating-points-v2 = <&ufs_opp_table>;
+		status = "disabled";
+
+		ufs_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-1 {
+				opp-hz = /bits/ 64 <491520000>,
+					 /bits/ 64 <19200000>;
+			};
+		};
+	};
+};
+
+&ufshc { status = "okay"; };

-- 
2.56.1

