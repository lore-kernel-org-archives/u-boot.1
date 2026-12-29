Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FDB606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h0wlD+Pp;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=m+CxJhFV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2381F40525;
	Tue, 29 Dec 2026 20:12:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TH_VLdsrBtm5; Tue, 29 Dec 2026 20:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 513D040528
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575151;
	b=SIf8lTAx0MMRHcPfT194ELOvdzu82I37S7iEDFRsOwDcZOf4Zrb1d7vEuHcWb9PiV5K3
	 14yUkfdObmIEONHoUCeRMepkcK8ZCko0CTu7vQ5/lGhVQyYK0BzZASl+CJiHdDSK6q1Pn
	 1iaFinZhirQg9prm5QAbv5VeuU56wovQP9O/cO0+nipi3vg/heQbcFf4TDQM8rLgg9LOQ
	 VfedQqqOcAs4RSFqa46/2i4Dc1goJr7f1/9NYEhYB/8aOoPXtrFS7Eh3hYHeG71SDxOtj
	 9gOyLpQmvi7lHcm1/wbXJEB3s4xfGjiJ1r47/14d4K2CUB/C/Sl3dhY4IUrNc67LuYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=j1HCAYoYh+vqUm2c3fTDbTb0oiKPVG2Nfb1gIHjtQYY=;
	b=neMg4cM0XaiY9BfGZvdECHutAsdQIBLnJnnHjK1HmRl4jG01jLR1x102axuH/ku+ricW
	 ZEOQnvgTvmYV27LOl9br/a8YcLcWGguEVYxrhxlSdf/+zVjbrwx4CHTeuZz94KREww9+X
	 yta8Z+IsbG20HEprSysbKzAMjpa7NgdcOyBOeZ82GXA8igZVCmYtstK8gUEPlfiYDIji6
	 rWVtG/GxwsAxzFTpZdGa5O8ZmklUOvJ7Wa4/o0yhc8L/Ec/cdphFMWmBzoZgWupj61Q15
	 sXTKNYRNNbTM7irKWXl7fQPzkdqz6JUOwmVNf/XSQrGEJdBEQlBgpNSJ+8by2aWDsTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575151;
	bh=j1HCAYoYh+vqUm2c3fTDbTb0oiKPVG2Nfb1gIHjtQYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h0wlD+PptxIvVjemdnbMKQd5ozCEe3OlDpz+U0IyNX9EWYMbnYUFwOLoAox0ZKm8u
	 VlxeECtV2sKCGqgp8FIuh78gfZIVXBCKhcNgdjaqvXvtBxpre48hNnV99MGLVz3cFo
	 uzEs4pJcltV6aKVD96UrnZNn+iRmVeP+zY0J2TfSnOPy0XagAG3+njpDy85eePupGA
	 jCU3mdvmWZ8S3Z6Y8tOT0TFv7r9Z2aXljSpVe4RWZZkSw6U07E3aOvFmq1bi8PSUC+
	 6zqWSrln7O0xltMJgfdQ1lJrUarcRVsPZZIzZSQZprg/jZ6DWF5GcZOKnbecjeb0fk
	 C4xlprrGcAzNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 513D040528;
	Tue, 29 Dec 2026 20:12:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A96AC43
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B073401CD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ql39S4olXx8L for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:12:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A77BE40127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=m+CxJhFV
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A77BE40127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:26 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4f13c94e364so2980689f8f.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575145; x=1799179945;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j1HCAYoYh+vqUm2c3fTDbTb0oiKPVG2Nfb1gIHjtQYY=;
 b=m+CxJhFV+q7aRIxrWSHvS0AaoSabNVS0KltSzOHVFFFqzYVswsO0ajnFXLevkSMyMY
 mjKbaNXYG8FFEGpvOhevH1Hiq3Agc/m0wx2KQFs207tdF4nGtVzxHZLqmfrc7bLQBDuH
 TFSr4HMqaqI7qbiuJ/9h7EFipY5in0VoQop9Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575145; x=1799179945;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j1HCAYoYh+vqUm2c3fTDbTb0oiKPVG2Nfb1gIHjtQYY=;
 b=LUvI2Q/VgeKzfo8P2M5WH/pL3nawxcbW/M4Ja/vWd18H03J3RWZS3jPkfSCOJs0u1e
 tpttdkOVt+K+HML5TPzPArPww11NW08q09jRkBVMawb4ishYk4yx0k/DwmOuLKyrBi8h
 p+RhkPNuM1XBESiIWhIFtKHeGMrZSyumFO1oe2gBJlDX+UE30RriFa6JzgfwMGxRrOgK
 qVfS6i2lncNLTVuWpry8NdUcDlVUrEDbp5KIe/sPFXdZGLKjttKTHB6PBbykn3rAnHJx
 ksuerhW2fbjvsW3nmNYEx1I+1r0hJsw0di4ug0cgM5DiDMN5+LzJMYrnLEKgquIk/itt
 UORg==
X-Gm-Message-State: AB4q+uEqu/JNj1/00z88FSw2eJqS0MP0V3xyfaQPfakNkhcxDi1SEHfs
 FqeFy4Gi419tCtlcD+VaJuxLL3QffNzzmaaLmKv6Llf8p1hHDip+UgZpZswX+cQn/tt0EqU6n63
 j/ir3+08=
X-Gm-Gg: AZFdTZeGSHTk80PvbTAqLWoIOXXHP+ZrIA3/Qvo0dojRdF6tqzH0cz6AVzPIHGL3IwL
 Pf8U1wVYC10JhxsCxt8E8J6Rkjx2Em1zUO6C5EEtGlZba6px67hcLI9MfTZfeuR5Tt8jSVUK3bD
 ixLOUcq8X8lEkfUx9untVrM/M9cjLjF4VOgChEMpC/8zNglNv2aU6utAgegJpNkZxrh9i3Z8XAw
 QJADNT1GrEu0+J9Oa74O/axiXuPJ0R1ezNdUjA1v9rR8nOi03xSsxG7Qlmg6FcsrTCmvumltId2
 BIKeONIC2YC4kzjmiWx30asSlL3SJ8Bt+t1lJCnWH5xLB/oFTMRB2DtE35uLxEwM+C79hGImL1i
 F5hTj4+BMfeksgE3jVN/Oq/jgfp5+Qewz53dqE8j3/UVasP8DyNwQIE7fWU3sFR4sGDVN8S2IC0
 PWmD5cgfb5pR08UW5WiFz1AjR9LtVBeO1CVcS/A8WM00Mn+wxDchJSgrmWHrqM0e7OYsbM/8ioj
 ZZKbQb/BAL+KuqMGQ6U14WYy7o8UXwTq/UEzUTa5H+cEv6ZtaJ7/VgACpMTQ3c8QZ5oH7f3dsac
 W257pR+JCJBAjEe/rauPcuYIRBYsFvpfuBf+/ow0zn1Ak9Le78W02hCIiUvt2Y//NPtkI/ea6R2
 nHLSOfiXOC6QU6+fxbVZoh5rvQlgqsh/oD3nP4FhevoLmbbmhBrewn8oY7oCYhXv2w9VuJocFGm
 8V7Ygoc7z3kruosg6AvYnMdH2AHvzJBjli+E6S88CKuk4zww==
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id
 5b1f17b1804b1-4bdcf8d76a3mr394174385e9.25.1798575144700; 
 Tue, 29 Dec 2026 12:12:24 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm543121735e9.2.2026.12.29.12.12.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:12:24 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Marco Felsch <m.felsch@pengutronix.de>, Vinod Koul <vkoul@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 1/3] phy: dphy: add support to calculate the timing based
 on hs_clk_rate
Date: Tue, 29 Dec 2026 21:12:14 +0100
Message-ID: <20261229201219.465980-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
References: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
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

