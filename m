Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC52606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n7OlzHeo;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=P6vLIzOq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD28B60719;
	Mon,  7 Dec 2026 16:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7crIBnBYNpZI; Mon,  7 Dec 2026 16:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1B73E606E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662486;
	b=XH2GFIPQ1pACZ3vKuj5F6CXRap4VTNovzj0YKrjrXN5nGFb6B5bhAB4a5jA4H+qHokJB
	 +rTUzpuOObRkaRdvqZip/Eam2C/qxWHSYYWE1w5OLeJbaUKZyPmbhKpW/zsQrb/y7bHsx
	 5Eu4d3CucdrmMkt9uG4NYe6zMJniiet0EYCfcEfPpgUOkceZriYA3xHxPUpnD91IpikKg
	 EvbLKPQov2z1CmFvxB+fuANOqOnZEnKxEtppEiJVmnjNkuqD6Qs9iyw9WGt3XiYzWcfhm
	 e02RUbD7msx1dm6E+0zEQ2ltZbuZVj2rQWkB2STG9ZmKuCvg3ubgs8WRIbpEmmKLd8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662486;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=j1HCAYoYh+vqUm2c3fTDbTb0oiKPVG2Nfb1gIHjtQYY=;
	b=N11VEa4WbhBFU7kCEqoruZMUD5cGK5vfG1Z8MOYyaQhkYgVjtufW7Qf9+fpIWq84CZki
	 dnTbmrvCR5OtjciOSGpZliR3unQeJI5qxSUyfozdO+2hgg0nzPCCimqrA8TwkQdZyfc9t
	 /P7wZHaC46qvYLuU2vq9PO0YBrjOSfxu2IbtqFAQ9AndP2PSjx/ee7GVtPyOOfVj4rbrV
	 rRjK3CTroQvpf5oE3S/LfxLdygNB+Wv+jPisEsnvDitPmp0+6QBU7RDaT/IL6ebsqd0KE
	 l/oEgNsmnxqg9ovG8Cv+PT8FcbL+GUGmbiUMlJJnYyP4Z4W6bBKHp9arEX7TmiVmPFQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=P6vLIzOq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662486;
	bh=j1HCAYoYh+vqUm2c3fTDbTb0oiKPVG2Nfb1gIHjtQYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n7OlzHeoxU8Bpn9rZi8IZ1XYBIs0FrmUEwtqpSNdx8D54Zi3CUK9U4bx1zWhuru9r
	 3O3lfP8j2q+hcv1f62xk9BGpL90Q+1LdAtZyBt7nzj6+vUmc4cAjacMHHQ6qyq+dzq
	 4rlfQdDT7kyYIq7hCOqxgxCeEbfSz2L64R2Ml770xFA/wrkALoXl789/N8uz1yRqvD
	 z1GwNgjlgKiNnomwL26C8AxUzNWcpZDisD+mFAL1e6pH3qAfZd2Vv9GuIi3wDGWK+c
	 Ox5u53BXgQohnJPw6SHbRYIfzUztP7fUWNRPRDWq4NwNNTUGePU7NZKKGhTBRZuOB1
	 5QAwNrIpZQ/lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B73E606E0;
	Mon,  7 Dec 2026 16:54:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0818A158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E2C66606E0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hQFCmMv8Fk2D for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D33D2605DB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=P6vLIzOq
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D33D2605DB
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:43 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so24318875e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662482; x=1797267282;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j1HCAYoYh+vqUm2c3fTDbTb0oiKPVG2Nfb1gIHjtQYY=;
 b=P6vLIzOqRvsJE8TSLG2VFNZ+e4xZlr/8NJDFO3LwiQsxJtRfbTiN69qUN6i5QgLY8C
 LOPO0RbesSLDaTHFajBmNHqXROVg/KNf0CJcszuO5YA2Z6UyI2p9fmBtldBOJdVvDZYA
 u/PJxmRPksmdHPvKFq+pk8QWGLQZBQUw2zzZA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662482; x=1797267282;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j1HCAYoYh+vqUm2c3fTDbTb0oiKPVG2Nfb1gIHjtQYY=;
 b=KT6fiZePv7rpV+E8ff75gSkufAcZXnYYXoBNGEBQjjdz3AGQkjBvXucP/4VpBSzpsl
 OzqQrwXD6O9B8rdvzYEwridmBQF5tZCXdd0m3WqVRRdcj1YTrwi87NHTzYZJ+T0BI0N/
 zaSYikh0tiHQr/d4YtW6JKGKfZ15TVbILa4KwW6g5qtfZjY0kvpY3sXiu6o3unkunEyn
 Dj5CxwvZC1e0EfLbrXGiZPY1g57N1EmFQKYIfhcvoeNULDgiQOKM0uDzxx+z8AlStDEQ
 /l8BlGrGigeW1vbz7o+fm618EAbbB7Rk0uBvu4rdmek1lChlSUqzB1gBuhOfGkax3FAN
 gNYw==
X-Gm-Message-State: APuU4Z+XUYQk02zO993lCxuN7K1/Wnws6M+Up0rXrLgjzMrObYJc8rhO
 sURL/yveaYzNEclJY+GA6B4U/cOt/ahI1STyeQ9Gi/ZpUpBMiG7OHBNHKRbXuyz3ravu/a2+ju1
 5EeiE
X-Gm-Gg: AZFdTZcFpWqTlkDcsvIB/hvOAXcm4i0KaZn58GJheLVKOcJUcboVWea013xEawRGIk9
 kHUWaepAwRWdtNj6373ft0HRd21r/H6/Zp0ylv13BohZjI1y7/WvPyQtGhkZFHRF/wGtPzkTPaI
 k/3eOD/RV/FAKerlTRFqINpmvdMJHNqLFLNiycr0P5auiprPyyP1msMuOi3nPFnEPlRECU9b90M
 LOMm6jQBERgPmJa8AI0KxQZiPBO/fjpEAttSB1/wKqXj+XTP4BTPJ8SlQwALCeLx/5SW+bJ9NN2
 K6G4a1hMyRkjwqyUETjpzI12blHcFOjtzXftfwnIXUHrifW0gTNl5K7nIRoE2bE4TPY0yMfFzkW
 vyQ0t0thbXuRR7Vs8eqluTPib/MpFIvMQ4IdVCd0ABa/n4UgQh3vp1hBG0PSIu3jMWIxY1mFGW2
 rkN2tdFMnL6cDsRkWFwbPiUMZzz9Ta6MdsMcgrXEvPAS9aBAIq5jdIyum92NFp2Ri0hD11I+CEH
 ZPe9lCmWigQfDTwVMDCy1g1J1sjEWG2B6ZNiDdLSrTenjLjP2CeB1mNMCCHCMmEAHwFh3dimNBQ
 2pndAas2oXbm4B1p7QwUgugP+5LcVbYhdPwQN0fXDfMXh3gBtHej6rh77FjprJ0BYJLvpKIpkZN
 cLV8O9ZVRZ2PLjSthua/8/wYJI2mom6E6gwyHwQ0SFx716suMLH7W9DYBBb3fW7c90n2glHV+g7
 WNDSGNSAL9wLynuMOWMRSIVdZPc7IYTPaqIFNUiwsLhymCdLc=
X-Received: by 2002:a05:600c:a0c:b0:4a5:1cf1:b7bd with SMTP id
 5b1f17b1804b1-4bbeb8c97camr242022795e9.16.1796662481758; 
 Mon, 07 Dec 2026 08:54:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c01020sm939625e9.15.2026.12.07.08.54.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:54:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 Marco Felsch <m.felsch@pengutronix.de>, Vinod Koul <vkoul@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 1/3] phy: dphy: add support to calculate the timing based
 on hs_clk_rate
Date: Mon,  7 Dec 2026 17:54:30 +0100
Message-ID: <20261207165435.1402468-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
References: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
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

From: Michael Trimarchi <michael@amarulasolutions.com>

Upstream Linux commit 22168675bae7.

For MIPI-CSI sender use-case it is common to specify the allowed
link-frequencies which should be used for the MIPI link and is
half the hs-clock rate.

This commit adds a helper to calculate the D-PHY timing based on the
hs-clock rate so we don't need to calculate the timings within the
driver.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
Acked-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/phy/phy-core-mipi-dphy.c | 30 +++++++++++++++++++++++++-----
 include/phy-mipi-dphy.h          |  3 +++
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mipi-dphy.c
index 8fb985a1e682..727c2b040520 100644
--- a/drivers/phy/phy-core-mipi-dphy.c
+++ b/drivers/phy/phy-core-mipi-dphy.c
@@ -13,21 +13,23 @@
 /*
  * Minimum D-PHY timings based on MIPI D-PHY specification. Derived
  * from the valid ranges specified in Section 6.9, Table 14, Page 41
- * of the D-PHY specification (v2.1).
+ * of the D-PHY specification (v1.2).
  */
-int phy_mipi_dphy_get_default_config(unsigned long pixel_clock,
+static int phy_mipi_dphy_calc_config(unsigned long pixel_clock,
 				     unsigned int bpp,
 				     unsigned int lanes,
+				     unsigned long long hs_clk_rate,
 				     struct phy_configure_opts_mipi_dphy *cfg)
 {
-	unsigned long long hs_clk_rate;
 	unsigned long long ui;
 
 	if (!cfg)
 		return -EINVAL;
 
-	hs_clk_rate = pixel_clock * bpp;
-	do_div(hs_clk_rate, lanes);
+	if (!hs_clk_rate) {
+		hs_clk_rate = pixel_clock * bpp;
+		do_div(hs_clk_rate, lanes);
+	}
 
 	ui = ALIGN(PSEC_PER_SEC, hs_clk_rate);
 	do_div(ui, hs_clk_rate);
@@ -74,6 +76,24 @@ int phy_mipi_dphy_get_default_config(unsigned long pixel_clock,
 	return 0;
 }
 
+int phy_mipi_dphy_get_default_config(unsigned long pixel_clock,
+				     unsigned int bpp,
+				     unsigned int lanes,
+				     struct phy_configure_opts_mipi_dphy *cfg)
+{
+	return phy_mipi_dphy_calc_config(pixel_clock, bpp, lanes, 0, cfg);
+}
+
+int phy_mipi_dphy_get_default_config_for_hsclk(unsigned long long hs_clk_rate,
+					       unsigned int lanes,
+					       struct phy_configure_opts_mipi_dphy *cfg)
+{
+	if (!hs_clk_rate)
+		return -EINVAL;
+
+	return phy_mipi_dphy_calc_config(0, 0, lanes, hs_clk_rate, cfg);
+}
+
 /*
  * Validate D-PHY configuration according to MIPI D-PHY specification
  * (v1.2, Section Section 6.9 "Global Operation Timing Parameters").
diff --git a/include/phy-mipi-dphy.h b/include/phy-mipi-dphy.h
index a877ffee845d..1ac128d78dfe 100644
--- a/include/phy-mipi-dphy.h
+++ b/include/phy-mipi-dphy.h
@@ -279,6 +279,9 @@ int phy_mipi_dphy_get_default_config(unsigned long pixel_clock,
 				     unsigned int bpp,
 				     unsigned int lanes,
 				     struct phy_configure_opts_mipi_dphy *cfg);
+int phy_mipi_dphy_get_default_config_for_hsclk(unsigned long long hs_clk_rate,
+					       unsigned int lanes,
+					       struct phy_configure_opts_mipi_dphy *cfg);
 int phy_mipi_dphy_config_validate(struct phy_configure_opts_mipi_dphy *cfg);
 
 #endif /* __PHY_MIPI_DPHY_H_ */
-- 
2.43.0

