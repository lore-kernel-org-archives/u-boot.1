Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE13606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sujo0VX9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=o0V1iwEp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F7A86066C;
	Fri, 11 Dec 2026 10:11:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qlEPg8Qe42WX; Fri, 11 Dec 2026 10:11:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5E7CB6083B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983903;
	b=PlexMy30F3/1/IOa1wN2XCbK99ckD3S8I/pElpB4K/09OaIP4g+UwAVPWblO1CYRVvOv
	 GMa7LWQJVmiQsjGfZqPtBBh1u19+2MhfkCnXf/m7j8QBh8VTBT9OeEtRbx2K14SQRKs3i
	 zDVnbU77MtCBDnkrJdz3GByzu1hflscmsJr1/anjQXk2n27ytnQEasoCu9O9JcDe88pgJ
	 I2R8Zt8lvdMBqN0ahvYCzeKNK5+JvOqblAYu2kHVOuUjJeMxW6KAovM62pUn7HwjVYBQQ
	 JV5xG8Yqm6hWV2AwMLP7p0c5Ir6D6IxrqmdJkIXHXOGCkBU2DcPDui6kBg8VFdEL3Ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983903;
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
	b=DjQne94BdNm5AyZjEU2y1jMsMOdkoThWX9BiTGrSBXyPN7Z2gTzyJrXG0WeQYxrcI6EN
	 SfmkcNAWxNnwYd0YunURid5MqTvuaF4Yb4oh8A59O1jaDlrbhUZmfi0Ejs3RtvyE3Kh/p
	 VeJz8jO7kTvHcC06k/x1ulF8zx0obsfIYcAY+PgmCC5spC96SKBS6Q0A31bPt72igfmr+
	 oge8/cpsXHN28L5T/G/r8s5edVR18YsivTvT4sQu3aPaU8M066M/UsQKJQMKYncgkLdEo
	 TXRCz4dcZMQTGh8HJTyFBX9TDzAWl/DYQ4pAAYf2+cDAW7x2uIP+1p+BiA3SN2o4LkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=o0V1iwEp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796983903;
	bh=/K1PxDr0J0u6JX9sDuqLV5aBRO+4YKLdWncY7hJ2LQQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sujo0VX91eR+Fgj9BN3R66933g86X4jL+hDpBjJxO6tKEVPax+WSG9a8ejRuZm3rK
	 jJlS2BEMT85kS2obOabrbGfgumeKaC9UhfKQr70AiN+/gEGB47QjfAtmFLtCwobh9h
	 KzeXOwwNKDGoQy0HFLHLtWlf3m0jyh9+VXn7A1lVydzwg1vnOGPKgIiu1/0I9XdfQJ
	 LQBUM78Ks8BAfR9q0CyJ+MIJfx7PVGHwggZxGUgKRUaZN8p0kibOx7yCw0uQTM4Pmk
	 4jd7taIZPCsT8CgyXZPkHHP4ij7Tj97krJjGgNwZa3RRfi6DQaydYsB1l9mIj56+Il
	 jJsZKpHOk4Icw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5E7CB6083B;
	Fri, 11 Dec 2026 10:11:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 975A42FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7D6F760627
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W_LlnestNJp3 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:11:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6844B605D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=o0V1iwEp
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6844B605D4
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:35 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-48e47347279so408564f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796983894; x=1797588694;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/K1PxDr0J0u6JX9sDuqLV5aBRO+4YKLdWncY7hJ2LQQ=;
 b=o0V1iwEprPtAiJU6m7afZdd/JUhJOx/MERtZ4fYwcYyMzMf+KyW3a1CiP0X3ut/I1z
 qlpdyW3QDhXnNCXCOtXvwPsjMIDbKn6kACpqdo0ZepBvgJxjXsGkS1Mlmu5aUiX8j7JR
 TZX5SGlsP1c24r2t6E6JjqnMpYC/G9cCSDajxkitD9JFHqt8VtzYysgAZSyyw99N4xgE
 rreBImp98g51JodZTD09Y6jJGsEEGe7+l+HcXZPuoMoLuDegxLBCY2zbfGbmaYnqXU+R
 28ANlBlFfBO+bbLAtJRk8SkpvIkhLoDHLC7Jpee3HLYRkQXV2CJWxqWUU6X0QzE3vy+h
 rctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983894; x=1797588694;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/K1PxDr0J0u6JX9sDuqLV5aBRO+4YKLdWncY7hJ2LQQ=;
 b=Tz+N2Ptzy+gBVfB8unC81gKWFDkT2QrUtbpQUlQ5B/gVgz9cK9+DhkM0sExZWVViMy
 U6mfYTISX5ooWtIoQjTIIjb/JO6Tu51PdWW0uRfiHbDGmzCJamDeibO6TcEDWPqK86wL
 7dBDj8Tn6JtiptrMG6k7RxDJ9PYGFoKqA1Dqz/YpCDpbYnXeJhHHr2DU2pkEWtN7Q6VW
 cgNljF7VgKeuBvoIPHj8LwhY5VnbU8Y33o7d+qEs080sB9fkNjchlQ/beEkHowj1bJdv
 jOCoOMM6qNAWPi/4sVA5AFsy6GPedA7oD9LsMnjJioZLIG6cyEDeZPTeJ1iL3+Zy1XC5
 6Wkw==
X-Gm-Message-State: AB4q+uEf442GzXvPFjktAZUUNNorCHZ14djfWPA/RBlk7NEbhGsQOWRz
 0Lp3fYqJVgs0Z1SfqCQdWhG+ScFlj3L8kzOdO9+/+ytPISdLboMxHrJn9XTHmv3+nmE=
X-Gm-Gg: AZFdTZcXoh/hlhVeFqDddvFyU+3d/4l5uSMQtsVau8Qe5mHjyELtx0xNzqj43dlSbRO
 VMSxUfrsP1Cj3Xy/0aHfjFJhkbh1TvYvXXmJ/+hzL+5tRmGqbQp7o3OIHCR7bTvbsHjNLowBcBI
 UUvyNO5FIM8sPkKvz8xvDrPUN/P0adC0foX8EGGft+RRN2eqgL6pW9PhEgBANP/i8LW897BAmoO
 Y4yfYeFpIX9tMKGpWF23SFaWuyym/hb+Y4ooVVru0cbdGJIWARQDXmmrqf8ZwBIs+UGTLg6DKo+
 T+/kvn4ZnRZy9Rgn4cB4qz3Z+WiTSHJ8h3X8O95Nwry1PMinzBRialrY9g+pM/BcD4KEHTY+AyW
 7Q2rgqRVBWBQPr2dYTowsQVUf3Ac0ALv0DDcnwTney4J9G00/ON6jn9zbfaomhE6crmwBU39fcl
 sBju1l3z8CnOUG+1inebKFyBBHQIjVYlasmNs5Cf1Rl19G7YB21bhuCpOeZpJXv3PBOx3Iam3Rk
 ndu4lcn1+LNccf6hEVmq6+gfthW6YdqeIvm9ZcCE09CumCSJ51FCZjBnt7M+fBqO5xFYxDOEgLM
 oXbk5epoYeP1buyGVmdehteP3BwMHHY0Ndxd/LEUIigEuwtHtWOcPKRN62uxzSAkk8tD6noKceO
 qIEm8QMJSmmK1mzOb5XYGbf/TD94VuTBC0P67d4kVXXA6KOtMmKTmBvGVIcRIM6KxiJVbqu/Zcw
 RklVdBBZVYRQ==
X-Received: by 2002:a5d:4d47:0:b0:4aa:ba0f:c1a with SMTP id
 ffacd0b85a97d-4e33fcba018mr2662306f8f.40.1796983893988; 
 Fri, 11 Dec 2026 02:11:33 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3f7dc4089sm1268727f8f.42.2026.12.11.02.11.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:11:33 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Fri, 11 Dec 2026 11:11:32 +0100
Subject: [PATCH v3 5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS
 host controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-k3-pico-itx-add-ufs-support-v3-5-5623243c47e6@baylibre.com>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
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

