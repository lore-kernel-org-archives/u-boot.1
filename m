Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8025A606A326
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kLxbCxi1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iwzH4OcC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4810481102;
	Mon,  7 Dec 2026 16:18:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jWgOqpqdZOpm; Mon,  7 Dec 2026 16:18:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38DD180D5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796660324;
	b=dLUjlKBjZLWr1wgwwYvyjBuPxZOfr5wn2tk1A+G05hyyPzSYAh0luyvwnrYLhOkES6PB
	 LeUu63TT6MC6foejbz9GOxZXHHrN3JkbI7zPsXXuSqA0LkMRZP2ExYGttnTvkdTo8sITi
	 O9r9+hluSQW0fxf3Z6GoK+RFfitGA3j+nr8C4qxR6AhoSxaW4osot6bd7GaUgtPQ7O2vb
	 O7O0k3ajS4yj/ly7+S9hphNvOhd+Uy0SxgEX7aZyLB30wquF81HqCrRhs9Wv+5CORGotE
	 yMzz5dLjI3NU8KAyZn7dRQQO8KHwOoRpEh6S9aZNiuGKv51YJMhgJJtThajp011zqjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796660324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=qqn9stAiakLZ4ljeGzUOZjVgmKx3MAlDBqMB18oCFE4=;
	b=iTUyRmWB7pDOCYI+vJXJODaLjkBxKi2GfynoLHI4YTpv/qznV4o88pDQEeX6VWLLokL0
	 aJsz8B4iqAhlH+38owLfu/Wv8mQo3dZYClXzQtPjqzKrRzHuk4L7CsOKfs8o5g3Lvn7CO
	 Go0Tg3h+oOZvovR/BKjn8B8ZGYJ1uRARYkn7H2q9SA7UGhEMnT2GuoJHIriahmYxlLN8M
	 D+LCmY8we893+5esNsGx2zrmVdYrt+FSuuBS0by1oG4576yZe7Pfr61124kpr7Zk85YXD
	 WD3oW3mRIeFLsQAKTZHw9oZQIMH0CbD63+WsUC2SDxMyIGHdy/DirfMe+ywCyYaY3ow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796660324;
	bh=qqn9stAiakLZ4ljeGzUOZjVgmKx3MAlDBqMB18oCFE4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kLxbCxi1m6hqVUsVmMVrsTSRiXtWnJ0oZvjEJNv479dHQ/wWPWmMjhQC35DyPI0Cg
	 3gmURJ0c6UqDd696EegGYOVLyaP8NUGKQ3GbiVf4KZhD87JNNiVnG6KByZ81MkQvNQ
	 3VIRhVzK6neG0Cb6gC6Et59+6lC6j4LbUi8LRhX39COHPXj5UyQGqOEXPMsH1igeCn
	 2I5tPvr4R4cqf6hpnNkSIAb9tLx1OHJ7W4LSwDnXI9qDt/m8k+oSgyYDMY2US8ZuZE
	 o4anVKnz/YLq26ZGblclEELek8qomtpa1MddgbRo9D2eGRSYPXTU2HZRi7zvxd67oz
	 9FXE0D/3yiVag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 38DD180D5C;
	Mon,  7 Dec 2026 16:18:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 08A5F2FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E99CB406E4
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oOOw2VtE8Ruw for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:18:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A2D384069F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=iwzH4OcC
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A2D384069F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:34 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so24538895e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796660313; x=1797265113;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qqn9stAiakLZ4ljeGzUOZjVgmKx3MAlDBqMB18oCFE4=;
 b=iwzH4OcCDpaxRAOzRVxN2UF0s1pzDIDbL69DGuNrsOIlvT7yUZSTFBs/38VSPupN7X
 xZve+NYaVRcmDyoz+2DkGk8efLYlqqeqYXtT8SzQYlyVJTmrGGgcFuBltt8ZSQLA1lsW
 u2rp2Wty881+eZWh7dT2GglgshcADL4E5KsBR2cFk3IsfRAlaaEQ1clqLRQqKHUBqSt8
 LN19/dxKXCurNzLpg/7NXxUBQE30r3HA9hENFxOfzzvSMd1lgiC+RhHiZqk2syJOyEFp
 dQBx87sfFchll+9SEzYoKb0lVJPIr/zc5qWoRHq0AJzt9d1rJMkmpMv2o4FzO2nua5wj
 4hYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660313; x=1797265113;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qqn9stAiakLZ4ljeGzUOZjVgmKx3MAlDBqMB18oCFE4=;
 b=H/QVhxj1MQNSOlPrTsm4pxQAazB3fTl/MIos8f+lsbF+LXAY3gDsq8I9Sq9A2XjImK
 qScZK7Ecr9MSkf/adlQ1MG/pJS5mLfpPyBWsOYFe2mlWFPoSZIl59lwZxcxy5O+Z3SEp
 WkW/aqqV1UszQr8jfAAtnIWSD6ZzKWiitnewLr4x+ruSdGHLn/aTixA2tv8fegp+hT29
 +FtQa2g5DsyDrv3Hq/Y+0H0MdCvf0/y6prZAUK6PMe35R7bTXQtbUMTZsyKg+GgI3cH5
 cX9etU71cogEAwvfA8c8u9Kz+QiiXJ9qZIuqgEfx35r+ghpl4LYQk1NvjakouoQdFAHE
 ctPg==
X-Gm-Message-State: APuU4Z9h/sYWe+MskOECJKPg1tAmj3PY0ATRwUyah5GuoJXe/VXxQuGR
 wmaxDPpH5oDpXPAMgrQCliSAfDXOodE1pQK271yLEOy9Y1vPFRoYEO5Hybsyz7A6fXM=
X-Gm-Gg: AZFdTZe5s0NwZWOATeTHXRUtGW5fWaTqFWW+6gQoppRytLUcoSzhXkQtUUwrf3q2lIi
 wWD5E/QKN843NKrmem3bKDciRdii7qf/3PDMPi99veyp1Fv/dPNywK3PkUJQbwMtzs/sCgw+ZVB
 sIw8P1wtaYhKzYZHd7i0xpbLTOBrSqNdVzBwpzB/fsVkHaITF/vIqTpLSZdqeeW8A0x5rmycq9z
 iiLKTTpv6ZlN3cQSJHg7G4zbgb1qPeMyUYuX7e2l3y+HNAQq9uG800zOZX2dAVZHkOsQJd6M8ZS
 7oiN27DXG0CzPHdwAxh4Ku//jNpnBqC59jw7Jo42AuWzaBs2MGFbJdLoWNzKufi3VuHp40X67he
 FBJrEyJbf8Wjgpel/wGFs4b07f4TtED8M8SoZPBWYCDx0A6GaB7kd2eOu5O22rBSG0pouAvdOJf
 ue42DSEbAwg4se6ho1Q4m9dD98JXil+zlP0RGNV2WhbmsIsV1akmC3rrOKnjpQKuJ//Z3uoC8gf
 3Sy6wr0S2Tsu8TnLlCt5veOKO2KLMF/FNF/ewnIOum6ekPhJQmdVve0okWP2nMTdPDoIWjgdlGv
 J26sZgtT0Mh4GLVdRFNgPpmLlBhj6sjBOg7ptwyKn1aDf/NchEUOgcaqy/phtVFCiPy8nLNTM6k
 NnnKFqyWGX5O44ryuZy+9Ihk=
X-Received: by 2002:a05:600c:c8c:b0:4ba:761:c0c5 with SMTP id
 5b1f17b1804b1-4bbeb8bd834mr227155445e9.5.1796660312793; 
 Mon, 07 Dec 2026 08:18:32 -0800 (PST)
Received: from [192.168.1.103] ([2a01:e0a:a2f:12b0:658c:929e:76f5:3d64])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm688344255e9.11.2026.12.07.08.18.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:18:32 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 07 Dec 2026 17:18:59 +0100
Subject: [PATCH 5/6] riscv: dts: spacemit: k3: add UFS host controller to
 Pico-ITX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-k3-pico-itx-add-ufs-support-v1-5-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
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
 Julien Stephan <jstephan@baylibre.com>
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

The UFS host controller node is not in the upstream k3.dtsi yet. Copy
it verbatim from the pending Linux DT patch [1] into a U-Boot specific
dtsi, and enable it on the Pico-ITX board.

The dtsi is included from the board -u-boot.dtsi as those are pulled
in before CONFIG_DEVICE_TREE_INCLUDES. Drop it once the node lands in
dts/upstream.

[1]: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 arch/riscv/dts/k3-pico-itx-u-boot.dtsi |  6 ++++++
 arch/riscv/dts/spacemit-k3-ufshc.dtsi  | 34 ++++++++++++++++++++++++++++++++++
 board/spacemit/k3/MAINTAINERS          |  1 +
 3 files changed, 41 insertions(+)

diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
index 8995d5e137e..615ab4fc326 100644
--- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
+++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
@@ -3,7 +3,13 @@
  * Copyright (c) 2026 E Shattow <e@freeshell.de>
  */
 
+#include "spacemit-k3-ufshc.dtsi"
+
 /* https://lore.kernel.org/linux-riscv/20261115195112.32120-3-e@freeshell.de/
  * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
  */
 / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
+
+&ufshc {
+	status = "okay";
+};
diff --git a/arch/riscv/dts/spacemit-k3-ufshc.dtsi b/arch/riscv/dts/spacemit-k3-ufshc.dtsi
new file mode 100644
index 00000000000..3576876b372
--- /dev/null
+++ b/arch/riscv/dts/spacemit-k3-ufshc.dtsi
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * SpacemiT K3 UFS host controller.
+ *
+ * Copyright (c) 2026 SpacemiT (Hangzhou) Technology Co. Ltd
+ *
+ * Not part of the upstream k3.dtsi yet. Copied verbatim from the Linux patch
+ * "riscv: dts: spacemit: k3: Add UFS support" (v6), drop this file once the
+ * node lands in dts/upstream.
+ */
+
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
diff --git a/board/spacemit/k3/MAINTAINERS b/board/spacemit/k3/MAINTAINERS
index c37ca985b46..f144d73edf2 100644
--- a/board/spacemit/k3/MAINTAINERS
+++ b/board/spacemit/k3/MAINTAINERS
@@ -7,3 +7,4 @@ F:	configs/spacemit_k3_defconfig
 F:	include/configs/spacemit-k3.h
 F:	arch/riscv/dts/spacemit-k3-binman.dtsi
 F:	arch/riscv/dts/spacemit-k3-u-boot.dtsi
+F:	arch/riscv/dts/spacemit-k3-ufshc.dtsi

-- 
2.56.0

