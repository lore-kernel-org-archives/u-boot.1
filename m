Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441D3606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZgcRdx/W;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GhbrgqDr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F4FD404EC;
	Tue, 29 Dec 2026 20:12:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hvJISSF1hK88; Tue, 29 Dec 2026 20:12:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0D71840500
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575157;
	b=OqQzYEWRBG6Y7oNqiA8mkvHOyspV8vnMTj4lJZTg2NwmfCxe7iC+vmTn7QX5Y7A4H4Hb
	 beuquNrSPdac1QVQEr4sjrpJ7EsnbrFUiTG3r6cHyXkN6SBa/NeC/NdgtAQGyNnBuZbV8
	 I+c1Dt0ua3fSFG5cgqLJfw7vV50mUoYkQ0LLZ1EjmKTO6svNFE/agLr8ygBOw/KOOIhAJ
	 ZVUylf2PEUxs8Sk3wNAteI5QtjWMxmM1BnLJMt3AYauSy0eU6rwcYPfvjx7BiVpQRPZNF
	 G2hMNBTYW5hhNlIGBk5wzqIcnVW88vvT8L7ip0dWjnQMd7GOC11p0jbpjocTVaTCnUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OHU7EmUfMDa7+RuLxzBEQZX+7zPKNWQSDjcf7/JW9n8=;
	b=OHmBht/qR6M+5qg2CssFtGWHkYqquLNdhzkWg84/+tn6KCXuRbxfdNyZ9jLQsD2Ru9Ji
	 m5VH6bvGUZTVu5WboM32r6DJ49Zt7AYsmMh67j26j6N3reueqK0emdYeaCluRSzHG69QD
	 6UdQt/0p/Tgmn2ETc1dHFgHxeeLg6WTUuEqMkKPyuT1S2iziLAbKe6OJdAdsMcZx8jQFt
	 xLwEQnPdVZ0JUFQ6Zoz94Gm59ZJmGB9JLHBY+fOBxbDTBCbkfG6O6XlFDRkdN7kVoXspZ
	 xpQt3W9ml6W56PFnKChsAL6sHU8tN311Xhu3uGkX/lisYs9xerrTkcmS+N4IsRHIWKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575157;
	bh=OHU7EmUfMDa7+RuLxzBEQZX+7zPKNWQSDjcf7/JW9n8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZgcRdx/WS0ndlKbQ6Gfck72EapLh1D4M7DqtPVdjTLXHJt9cxNwrtOff79Auz27PP
	 ywPcSIl6yIiMpnsObqgncMvOGAfkPASY0X/FxWm6/pL+jra6OseZdNTsHl6C86pn0P
	 st6GWkjR5qioJ5agygCJYVnqylY91bzFdHi8YnxikDUE7BSvXrx0xYWnV8F9I2g9DH
	 4ZRW18pXcJkioM+y0lOrtuAxGIgK4KLWQWdCXEKE8C68UqSMV4FsSv20HFHtMCGHg9
	 b26/goYg42i1hbq62L40uLmY/pYtCjUdkLYM1QDv1NA8HXL7yay9KNMmGzpZl3x4UJ
	 VBpMg6KHtfLbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D71840500;
	Tue, 29 Dec 2026 20:12:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 50C93296
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 366C8401CD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uA3494yDV18n for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:12:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 096B640127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=GhbrgqDr
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 096B640127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:12:29 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so44732045e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575148; x=1799179948;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OHU7EmUfMDa7+RuLxzBEQZX+7zPKNWQSDjcf7/JW9n8=;
 b=GhbrgqDrpDyNO/8vOBVBTKpqkRh41IWjChJsvvMsx3g4mbpYNDbwk1MnkF4GWWbTiC
 nwCCttjuExS2bcM4g+KQvf0AmEHwjKwAeDKa2q6acFIgjTIP+DLkdwlpYox+EgRKRHGx
 Ht68H4S50cyc/iMyHZhHvmqkXRgMgT1Hpfvcw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575148; x=1799179948;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OHU7EmUfMDa7+RuLxzBEQZX+7zPKNWQSDjcf7/JW9n8=;
 b=a0oZN0c2PLt9l+ypEVRa0aLN3ifEqs03jww/AKS4Kum1MikYEb3Yf4fZWXJt3WAOy+
 5eHQ46ta7LqcAOrQWvA5Y8ZMKsLpXj3F0pqOnAangr5B/AURghdI3Htrfs/o1v85J+ef
 F3NWP0LgbmuResFjk8TsmqdvN0gm/JqyLaC2XoOqoQkgGsizOWUndS1GUl8GsoI93W1l
 lc/TKtH9IvNfu1ka1Eq4CcdZSZSD8/zL0iTAlUhuTBSbNRAIKAP+akUXfyK8NDTqXQhi
 9a+EdVD9RvbMWIJLM0avC9tXF4EAJ+whANSJZIndHFQPgzlM1Oo2lPBBP18ONw+Q9w+C
 XdhA==
X-Gm-Message-State: AB4q+uEQK6H3WTJuR+YLjtUd+xAt0pF6+TiBOdu3dlbI0uAH8mYeTgMl
 TukQ1iHkN3cNHH0Kjq4Hd8JykQIqeF79Hma32L0d1jOUiNxXwAZima7QRYfC41ydg9iELfiKE97
 XJxWU3ZY=
X-Gm-Gg: AZFdTZe6Mcz9cWizNcHjtPvzHTDLjDfKisgbVcWqUmIpyiFePJX3IRvVgIOS2oT3L2b
 yT7/AQysp+K+5WUdXkQwfw/tfRj/tJ8GLENd7Ha1mrfe+5CKsi+ao201xSa72PzBZqFaVixY9LV
 9f6xklE6zeeIwUPVQdaA2yHWrHf2J0kiRQkeye+AcpacLU5rahnqBIUcmTk1vn0V0lR9h0lY10N
 pzA2mFxuNzA8QUADPW+WI2GJ3eABsRPxBOwUOH8cGJwWvaFNHQZdz/8EllHYRq1KOpYfn1e6FSd
 s361HmadRrC/DnNz5n8do1U9qPIipbPzQpWVA8BxNehNsZ/t0B5qLiPiI5YQjXB6lqMKec2DFkJ
 fXo26y3zrfYKLo4pCL2uFg/ZuxkhwKZE1sj5Lh4SOl7zPYvLyk7ehMxnhX+HTBaXnFvPgf+0GWx
 82F+dBytpR8TSXbUX7ABy56Aix09V/DRGIy8wStqNymopRy0L2/x7f7yuJXiT0gZlxVvLJD8B/R
 OU3bdq6jjhSqINq3a/MTnKw++UAX/8UAJLhpCyaLawuR6hsz/TZzqiqxML9TXz8BrQKp/Ogf9EN
 ObtzmoRat+xBERWgS90OglI4iXVUE2dmivje52oEosI1l+7XDriX4BJezTczw4Kw9LABACir0fg
 7ldvfkU1I+MKrnusPuYuhe3zEJb8RccpuhHvrqLHrobyj/kYX/W5+trzFMGrT0qIRi4xLtggJt2
 FvzFojFz6VRn4UftpTHmBMfSiHs6tOonrqDADoYUE37Wp+jla3wFuxy4X0EX2AMhWt0A==
X-Received: by 2002:a05:600c:1381:b0:4bf:3357:2eef with SMTP id
 5b1f17b1804b1-4bf335730e7mr138458305e9.33.1798575147890; 
 Tue, 29 Dec 2026 12:12:27 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm543121735e9.2.2026.12.29.12.12.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:12:27 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Liu Ying <victor.liu@nxp.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <narmstrong@baylibre.com>,
 =?UTF-8?q?Guido=20G=C3=BCnther?= <agx@sigxcpu.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Vinod Koul <vkoul@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 u-boot-amlogic@groups.io
Subject: [PATCH v5 3/3] phy: dphy: Correct clk_pre parameter
Date: Tue, 29 Dec 2026 21:12:16 +0100
Message-ID: <20261229201219.465980-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
References: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Upstream linux commit 9a8406ba1a9a29.

The D-PHY specification (v1.2) explicitly mentions that the T-CLK-PRE
parameter's unit is Unit Interval(UI) and the minimum value is 8.  Also,
kernel doc of the 'clk_pre' member of struct phy_configure_opts_mipi_dphy
mentions that it should be in UI.  However, the dphy core driver wrongly
sets 'clk_pre' to 8000, which seems to hint that it's in picoseconds.

So, let's fix the dphy core driver to correctly reflect the T-CLK-PRE
parameter's minimum value according to the D-PHY specification.

I'm assuming that all impacted custom drivers shall program values in
TxByteClkHS cycles into hardware for the T-CLK-PRE parameter.  The D-PHY
specification mentions that the frequency of TxByteClkHS is exactly 1/8
the High-Speed(HS) bit rate(each HS bit consumes one UI).  So, relevant
custom driver code is changed to program those values as
DIV_ROUND_UP(cfg->clk_pre, BITS_PER_BYTE), then.

Note that I've only tested the patch with RM67191 DSI panel on i.MX8mq EVK.
Help is needed to test with other i.MX8mq, Meson and Rockchip platforms,
as I don't have the hardwares.

Tested-by: Liu Ying <victor.liu@nxp.com> # RM67191 DSI panel on i.MX8mq EVK
Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>
Reviewed-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-axg-mipi-dphy.c
Tested-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-axg-mipi-dphy.c
Tested-by: Guido Günther <agx@sigxcpu.org> # Librem 5 (imx8mq) with it's rather picky panel
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Signed-off-by: Liu Ying <victor.liu@nxp.com>
Link: https://lore.kernel.org/r/20220124024007.1465018-1-victor.liu@nxp.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v5:
- Update phy_mipi_dphy_config_validate() as the Linux commit does

 drivers/phy/meson-axg-mipi-dphy.c | 2 +-
 drivers/phy/phy-core-mipi-dphy.c  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/meson-axg-mipi-dphy.c b/drivers/phy/meson-axg-mipi-dphy.c
index 3f89de19970b..fb10ccca6ac1 100644
--- a/drivers/phy/meson-axg-mipi-dphy.c
+++ b/drivers/phy/meson-axg-mipi-dphy.c
@@ -237,7 +237,7 @@ static int phy_meson_axg_mipi_dphy_power_on(struct phy *phy)
 		     (DIV_ROUND_UP(priv->config.clk_zero, temp) << 16) |
 		     (DIV_ROUND_UP(priv->config.clk_prepare, temp) << 24));
 	regmap_write(priv->regmap, MIPI_DSI_CLK_TIM1,
-		     DIV_ROUND_UP(priv->config.clk_pre, temp));
+		     DIV_ROUND_UP(priv->config.clk_pre, BITS_PER_BYTE));
 
 	regmap_write(priv->regmap, MIPI_DSI_HS_TIM,
 		     DIV_ROUND_UP(priv->config.hs_exit, temp) |
diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mipi-dphy.c
index 79cab9125002..66d5f6b35348 100644
--- a/drivers/phy/phy-core-mipi-dphy.c
+++ b/drivers/phy/phy-core-mipi-dphy.c
@@ -36,7 +36,7 @@ static int phy_mipi_dphy_calc_config(unsigned long pixel_clock,
 
 	cfg->clk_miss = 0;
 	cfg->clk_post = 60000 + 52 * ui;
-	cfg->clk_pre = 8000;
+	cfg->clk_pre = 8;
 	cfg->clk_prepare = 38000;
 	cfg->clk_settle = 95000;
 	cfg->clk_term_en = 0;
@@ -114,7 +114,7 @@ int phy_mipi_dphy_config_validate(struct phy_configure_opts_mipi_dphy *cfg)
 	if (cfg->clk_post < (60000 + 52 * ui))
 		return -EINVAL;
 
-	if (cfg->clk_pre < 8000)
+	if (cfg->clk_pre < 8)
 		return -EINVAL;
 
 	if (cfg->clk_prepare < 38000 || cfg->clk_prepare > 95000)
-- 
2.43.0

