Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA917606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 10:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HCYsUz9v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MWHzR2i/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 850B340E90;
	Sat,  5 Dec 2026 10:06:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UNtABbCntM0j; Sat,  5 Dec 2026 10:06:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BDB6D40E93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465200;
	b=OE5ev3TyiAqkVumXJuPVXuJ8wY0FDNfuIRdAVgILrzMVz4eH30nVCYZnnEji+YIbnFLU
	 omhP80Qlym/SCCl1K/ajX6JITw+1LamOWwkWzCo9rMIt+sD5dSBfAI75aPHTYCrjkFYCs
	 N+28O7MoJdmD4PBZLus2So3K19+zfmGOOgk/sAtrKU4MdpCeNu8p4YlX1DiYnVoh8hrsH
	 2iSgosYpx1wrXTAvR3qml1bC4GaFJjO2ZV6SNH6FQBjinYa+uCN6QPa4nvKEoh/kVkgce
	 itDgfQG6uRRtENV4DSXr/i24RZ2pE5kIy2rEVctm+xIWW0yofzWpL59x/GS74x7J5oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465200;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FdZlDpI8iIT4mTlUlZM0Nz7vgwBxWyaILwiz8LIYJEU=;
	b=b5/JyQ74qFr6GNDQal9/7yjBUgyT/j5V7cgcTcleYuN5admEla4DCPbYbQK9O49O1KuY
	 0UqKZH3ukqGt6aaGUdLKQLqZZkyC3PCcuFuTsm3bmggPwvchLrJR/B0B2x+nflli5Yp/E
	 rCLjPemi0JuO+ZywETdHLoKNe2bGwyUFrn1MHM/xmXHtMl5J6/VWKS+zWWeEMs1K4Zt7b
	 SdNhhUW/fEy8fu9zztyxjiWNe++RC6UckisBGtcs0aqyIXpe3BcpSFHrmfD3li2YTDUun
	 CnCXOgd+kJ8RCTP2ISMMaoasKAjOCrr/6+0cimPbEwLR5rsG2n+wCyy48DpkUcCdjow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	spf=fail smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MWHzR2i/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796465200;
	bh=FdZlDpI8iIT4mTlUlZM0Nz7vgwBxWyaILwiz8LIYJEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HCYsUz9v3q3od8YdBKvISHiv+dJtn5wQceyZNZ3yoB4EFqUaCxLNgywcc+pe5QdCi
	 p+KPCzoTuhyRPnwzypMvU7Z0jIOQxp+Fv1jtVWDuUOAFflZQbGR/gZxqlJsj97KV+K
	 12mgf/AT9V2MZHGEZFWfM2zhdF9PiS6RFuiZYu8uEwlY7+hzdSmsPmK2lH2yeyDT03
	 BoPDIWWlRiMTHdAObSRm1fm8+Sy8VMtm+yuxjzTvlTNKtsizQjTpi8AiAEjsSHN10v
	 VsU/FfXJAQ9jb9cA3C5FJsj5kJc/Uyj8H2banxT6PipNzkMbDioUIH7L/N5IgdBu5L
	 3WT39ZM8QfpQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BDB6D40E93;
	Sat,  5 Dec 2026 10:06:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 34B9A325
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 269F840E08
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jG2yIWp1gRkp for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:06:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C40E40E05
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MWHzR2i/
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2C40E40E05
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:29 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 73A7284717; Sat,  5 Dec 2026 11:06:28 +0100 (CET)
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 7DB29847F1
 for <u-boot@lists.denx.de>; Sat,  5 Dec 2026 11:06:21 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=clamor95@gmail.com
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c525b413cceso292193866b.1
 for <u-boot@lists.denx.de>; Sat, 05 Dec 2026 02:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465181; x=1797069981; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FdZlDpI8iIT4mTlUlZM0Nz7vgwBxWyaILwiz8LIYJEU=;
 b=MWHzR2i/9yGJ5JakxNQGTZ5M4DQ11DUHkFh9GlZKdu3X5AJ8dT/MhuWCswrpFtRLvy
 A/J6BO2/bxe33MK7q/51+ZrEEtDz1SZW0y1Z8iojCmgtNOsMrep9xjY1HmSrJz5sfNFc
 gKC6SiWIiLmy3HQxbMVqDdJ1ExMpJ5Z4TsWm8tGvSEpz81FLkquc4s/tEaSLRHLruzBo
 GfQjQS9tUeB4CLjl4Y5ve2/ipJ1PXDvCxyQz3PxY1MrVLUEYq2VUxF8UFnecWPYoplui
 3ATkgQOuXcF/SbWb1W/dhEeFAZ3Zb/UqBGKnXXJV95/TC86quq0YRJxCsbEqif/c5rpR
 RRtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465181; x=1797069981;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FdZlDpI8iIT4mTlUlZM0Nz7vgwBxWyaILwiz8LIYJEU=;
 b=IRFxcXlhsOwvqEM1u96AxsF2jGCoL3c+dG3X5sqt01+0g8R4aeVpJrMOWM9H2Ex4uy
 tbeZ5QzpGJv2RbS0CMNiJLJYoCfa0sHOhToEGnrbF62tvZObLHIE19EI1ptUdimkJdCD
 nLxWyDEBZ068Cy5RS8Y1icIQBu0htICSRby9ThBDEG/xLNYpSK+t9XxBlkjamMPnH6dS
 /KLGYgDHLGtBtzeaZmXVQvl/3t9OE0flaBmkl97Z0jBYVy2tTva6YXP5V3f1OvA3rFRj
 i5e71+BHn/MGlSuipDOMh33p8OECBsq2lk6MXvnssD/SQ+uXKnMwTY6bXjCoxIhUM+yY
 Gq4Q==
X-Gm-Message-State: APuU4Z8e3PD0INC7xaphD4QdtsL9n6Oy1kd5eYlKeTeBs6ajX/ScZxLi
 eoPUJ2JIh/3ysOFkahk6/e9I56azOsDi1mXxcACJBbPWUfMO+lySevGh
X-Gm-Gg: AZFdTZfmkRt8hDZyZW415uMm/wR1Zt5TEsI7UYw+qfbOrWBP3/4rWBHQvMTiptL8/1X
 U2qxdnrcdY6MrqbZ2Blhly4GaKE9cukiafRY8X3Cn7qKEFG7xPXBkNMwV2T/E6BvcPNaodkVjC6
 fNvF3S08D4T367OOBSI0VExmq6tMqYzdUmPn/XjMvpzWdE9iQvRYbkMW6eoNJV+lGDVQt/OR6nI
 7W0CWYdfAtgIhYK++JeVM7JqKyz51s1J5iQLdxrOIw05+KuW1N3bWetn++D6TcACNpdnaUWeQ9o
 2+CESoyUgW+xP+Dpf7eqNfwhCR+o9tiIgGAuqZ+HrmqevBGheTXLa5C3CFdXOgk9IbHl09qscn5
 F41FxoHIz/MVntnxIy7N8v+mPPWM+bbSicWL1IUl+vYbGJn025h01v9jSEIWfy6VukXarozeM9x
 Iw/HrvJo8zyVLT4R/zY/XRi6yjqVWmcgSjX4lUf+bK60KTPmDfTN07c7HvmMqxeN3JNpcRfNmP/
 1CbPwqqrd+A39URch+qRhYqHi2Vp278qDzwPzzOihT0/zsQtuw3zvy5/aHo8MBAZOR8nBphPF/U
 ZCsANjbCHJqyVuWUJRVLkvqAbBsLUbk/cM356K2Nv+01rwaNOpfaeaamRFlD7YVQhGJOTv5s+Zi
 qPKXkMpQ3nQ==
X-Received: by 2002:a17:907:2d93:b0:c41:6de7:7dee with SMTP id
 a640c23a62f3a-c5262002520mr312814066b.7.1796465180908; 
 Sat, 05 Dec 2026 02:06:20 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b64dd0dsm231759366b.83.2026.12.05.02.06.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:06:19 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Thierry Reding <treding@nvidia.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 =?UTF-8?q?Jonas=20Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>,
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: u-boot@lists.denx.de
Subject: [PATCH v2 6/9] ARM: tegra124: Add AES engine node and enable it for
 Mi Pad
Date: Sat,  5 Dec 2026 12:05:42 +0200
Message-ID: <20261205100545.106967-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205100545.106967-1-clamor95@gmail.com>
References: <20261205100545.106967-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ion Agorria <ion@agorria.com>

Add BSEV (Video Bitstream Engine) node used as AES engine for crypto
operations.

Signed-off-by: Ion Agorria <ion@agorria.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 arch/arm/dts/tegra124-xiaomi-mocha.dts |  4 ++++
 arch/arm/dts/tegra124.dtsi             | 16 ++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/arch/arm/dts/tegra124-xiaomi-mocha.dts b/arch/arm/dts/tegra124-xiaomi-mocha.dts
index 09b5c1eea05..71220a3f513 100644
--- a/arch/arm/dts/tegra124-xiaomi-mocha.dts
+++ b/arch/arm/dts/tegra124-xiaomi-mocha.dts
@@ -27,6 +27,10 @@
 		reg = <0x80000000 0x80000000>;
 	};
 
+	bsev@60031000 {
+		status = "okay";
+	};
+
 	host1x@50000000 {
 		dsia: dsi@54300000 {
 			status = "okay";
diff --git a/arch/arm/dts/tegra124.dtsi b/arch/arm/dts/tegra124.dtsi
index 1c62d1f6e7b..ff1d1e37e09 100644
--- a/arch/arm/dts/tegra124.dtsi
+++ b/arch/arm/dts/tegra124.dtsi
@@ -294,6 +294,22 @@
 		*/
 	};
 
+	/* Video Bitstream Engine */
+	bsev@60031000 {
+		compatible = "nvidia,tegra124-bsev";
+		reg = <0x60031000 0x1000>, <0x40008000 0x4000>;
+		reg-names = "bsev", "iram-buffer";
+		interrupts = <GIC_SPI 10 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "bsev";
+		clocks = <&tegra_car TEGRA124_CLK_BSEV>,
+			 <&tegra_car TEGRA124_CLK_VDE>;
+		clock-names = "bsev", "vde";
+		resets = <&tegra_car 63>,
+			 <&tegra_car 61>;
+		reset-names = "bsev", "vde";
+		status = "disabled";
+	};
+
 	apbdma: dma@60020000 {
 		compatible = "nvidia,tegra124-apbdma", "nvidia,tegra148-apbdma";
 		reg = <0x60020000 0x1400>;
-- 
2.53.0

