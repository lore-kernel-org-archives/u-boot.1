Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72A3606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pgjDl/oM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvDMQUyv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B491C40C39;
	Thu, 10 Dec 2026 11:14:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sPSoyXNPEMbu; Thu, 10 Dec 2026 11:14:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3ADA040C1D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901267;
	b=SPb9FJdNhhUMyKyKLzBxUPCi3D7uXVCEkA97n/bdbnOkYXQjYVjH9blwLvuNnmBi/HMv
	 EgZ9v1mCpmbolDf1htj47l7zcT9l69n2N9+PbQpLp9WMEbe2SXG0nXQOhJu+aK0KxkROn
	 C6hDgH1Yp0X9+MEJ7Re+aRZ+hwD7gOVMVe/hREbNvRDTU1Lfst3tGiunZiqjdv7f0w9HW
	 TSqAyYh08PDMXFTLbCCG11GOG2RhRG9YIKxZcOe+M0FakeanE+lS1tz/xUFdm1mbCwPnm
	 xWzDHANJeQY8Fbn64p8RDA7IL828LL4BayeoxbwcKcQoUI120fbnpVqMSdXcUeV2Xzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901267;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kLDXbYeusmPG83ZIrdYV2M+bkGixN+rLl1PeRu5xmmc=;
	b=lgKKgHaVVk1d8Op8h3waZttxbdKMjdz31mcaZQihn0w/xKgOKbo0sUVEnwwVrWBBN4ov
	 YQY4EmQcJi5i1ucxKMWjXKkwcHVEGIg0vwfk9tl9E6k715+ehtlWBBHQy1Eh6mOLhANQr
	 s6AzOfswnsd9gVLiQCpeN3jZt/0q86eGChMrGL5YU86+bPqfLZ0ShkVpTjKIOPUvusBSo
	 actMH6LMPxPio8eaAn9yyL8icx90bqQQoVw2iZtrXSyq5Vjex3xszIxHsGxIDPaXtDOIk
	 SaR0vcsDxKlXbTgv/WSsl+Rqszt+tgIhN0HcvED5ne/hjbQBsRytgXtDB9aaJyDsG6g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796901267;
	bh=kLDXbYeusmPG83ZIrdYV2M+bkGixN+rLl1PeRu5xmmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pgjDl/oMiSealh/flsxIyDzBH5O+EIZydc/5WVNS/mx6LKh7b0foZ8hq9sp25rLo+
	 ZMaboVfOhzJYxyAc6yd/LY9nz0XO+rqIePiqcfByBVa845zKULMAMvpba/O8JZcSLY
	 gpndlVJbPm8jrcSTxmlq77AIXc+9i4HqMXWShSnSOdNX9ORfsYp0TC01k7YsrSUrn9
	 UCY6N1m/oHnc7IyUhXj6ii9AIzcg888GPrjLqiEgHTYQd4FwJeTYuoUK+arxdev9zV
	 xBm/yFmQhXwoD2ekD7tn/mhKbyaCd4bZwJphytpH25OwntETtbwW7f5KnRQKRclLAh
	 ofx53OvgMVRig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3ADA040C1D;
	Thu, 10 Dec 2026 11:14:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2100E76E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E96F40071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v_Z_CgFPKWcw for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:14:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3A1E6400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UvDMQUyv
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3A1E6400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:19 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo620257f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901258; x=1797506058;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kLDXbYeusmPG83ZIrdYV2M+bkGixN+rLl1PeRu5xmmc=;
 b=UvDMQUyvYb79P/FCQ8pQ36YqPah5NJvMyKZUcKGxS4N+VMm2NT0AoLwEdoiDdgU/XW
 L8qxUMKcUST1QUHuJUP1aGDYwnwLJgB0Pws9ZJEEhMbkhms+fFV8mKfg5MVWfniE8cRw
 sdf8N0BS4tSIxW4j2LecqlvmC52KA7pCFEBDOSfPKZdvaQgL03IKHVEnmd2bxHL+zKLA
 FPr/vj4JRPhaUO1t+UlmyLXKLLZQUI0HCiqcWKK7Ilnw4tTsicd2q/lQ6QWJ6s0jI9Ds
 JfXrZL1Q+zNsUqjoOu6ncuPkJPFaR7mJzfGYDfHK1SigzxEEZcH/HjhivoiRwccfskoH
 azzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901258; x=1797506058;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kLDXbYeusmPG83ZIrdYV2M+bkGixN+rLl1PeRu5xmmc=;
 b=dwVzSUcg9/dOpymITbdp095y75pLxswTo64mnwGouNgvDEF+/9Ihg/fpKctBLoRBEw
 FtX8segomqDidzqAH6R0UA8dPIfAqLxe2sXGCcQsPmLB8Yr6lYc+OG2euc2AvWqODYrA
 ZLcBPG0CJqM7gEDUDdcBD6RB/xBKYQgyOld5H5jz6K1/vsjPotBqPkvdaDbWczBCQBwm
 4iEB0LI3cdOwtJcNd8J/+XmDj5qwsNwKfFFMRbIoMZWvjYpEAKgRmVAIGJcbM+BrWUnN
 sOtC6WQgHTotf9t9vrRV9PDUtBLLuQU+13sWG6y6PtC4rvUCf09KRLTTzQerYCCmtUrn
 e+oQ==
X-Gm-Message-State: AB4q+uFO3lNYCnZ5VRu0hZStHJ9HQX2IpW/0KPmS5xuU84S9YwXXRgUi
 SzPIpMEizHqXDg3D2V709nEe0ftwb/gHRmiZhsNmPJTPiJnRTZpfzBlUXzp7FKtabbM=
X-Gm-Gg: AZFdTZeRd9DYmGFzIRo4/j+EkloLK5/YhTu6sTLmDKHxQCkX+NWHllXRkHTHlRANeq2
 ocnTREgemhMbdxejy7P3g+aySr1aX51IYbcAzEjea6cbny/l0efBvxBYR6o8oOqRVXYRb+eLQ43
 A8xtCOuU6tExoatDjqnBByXQZMvU1IjCULvlOWlJvEnFF+6m6EyrWaHRBL9TIjx7dl+wToJoqSV
 FC9dlCCt3ZyQR4YVY1mByFl1pvaC/e3j5X7ChkFrkwGpuv6/RdWK5PPY+kEqL5dQ/FrMnkyROcQ
 kddPJjVH37nURZeD4ubvZBtBDma2G1u9ELpGPIK7XwES6JcGdmWxSykI53ShZsw1RchC41POpN8
 7SS2JuXahPflxJeNR5927lp7d2xt4kEZHfQjwPTic1B15oD/+VZLxvZy33NX3Cn5f/0yKAdrhAR
 LcT6olpcpBZKLXX/Yh8kbOZQy544isApkNwI50lQ8T9P85HBVs52JV6n6skzXXJ5SQMAlHkrLKO
 1WI4X8FeyxmS2IiY9Jv5NFzQTCg4d21yYf8KmQGGX4HEjfajmV4/BjnL5l5TfNFTwQcxgmOY0L+
 EteD4/MmYrE8RoboOIDekub+izsqv1wiaVXSGbhW3T+UkyCeD3E=
X-Received: by 2002:a05:6000:1446:b0:4d0:3569:698e with SMTP id
 ffacd0b85a97d-4e1b8c484fcmr4714743f8f.7.1796901257907; 
 Thu, 10 Dec 2026 03:14:17 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm12676324f8f.52.2026.12.10.03.14.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:14:17 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Simon Glass <sjg@chromium.org>, Fabio Estevam <festevam@gmail.com>,
 Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [RFC PATCH v4 10/11] luckfox-pico: Fix booting from the SPI NAND
Date: Thu, 10 Dec 2026 12:13:56 +0100
Message-ID: <ebc4146263a3ebc724623c15a2d1f9e06e507478.1796900951.git.angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796900951.git.angelo.compagnucci@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SPL fails to load U-Boot from the SPI NAND, as only the flash node
is kept in its devicetree, without the clock and pin controllers the
SFC needs:

  Trying to boot from SPI NAND
  Could not get clock for spi@ffac0000: -22
  SPI NAND probe failed.

Mark the oscillator, the GRF, the CRU, the IO controllers, the pin
controller with its configurations and the SFC with its pins with
bootph properties, so that they are available in the SPL.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v4:
- New patch

 .../rv1103-luckfox-pico-mini-b-u-boot.dtsi    | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi b/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi
index 968bf1dfa66..22b61e66551 100644
--- a/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi
+++ b/arch/arm/dts/rv1103-luckfox-pico-mini-b-u-boot.dtsi
@@ -8,3 +8,58 @@
 		u-boot,spl-boot-order = &spi_nand;
 	};
 };
+
+&xin24m {
+	bootph-all;
+};
+
+&grf {
+	bootph-all;
+};
+
+&cru {
+	bootph-all;
+};
+
+&pmuioc {
+	bootph-all;
+};
+
+&ioc {
+	bootph-all;
+};
+
+&pinctrl {
+	bootph-all;
+};
+
+&pcfg_pull_none {
+	bootph-all;
+};
+
+&pcfg_pull_up {
+	bootph-all;
+};
+
+&pcfg_pull_up_drv_level_2 {
+	bootph-all;
+};
+
+&sfc {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&fspi_pins {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&fspi_cs0 {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&uart2m1_xfer {
+	bootph-all;
+};
-- 
2.53.0

