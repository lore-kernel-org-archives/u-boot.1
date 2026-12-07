Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF5A606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NIpL/LPt;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=I9CIKyAB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2104660730;
	Mon,  7 Dec 2026 16:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0hJ_WV5MuH0y; Mon,  7 Dec 2026 16:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2C0CA60715
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662493;
	b=YQ71u4roXGuKm58Qs55B8oVa9JKP62B5yYKpevJpUYrPYw6xh3rsdAOo+ES2njyN5dcN
	 bXfkcr2oeYksQMA0K4Pm0jwZmdSvY2/hEChytl9G8KgKiFXHUDjsUK+fXf8/iKYTYNtsG
	 UtoSZNE5NeZD9u1tBuVa3Bkq0b2yu/NKgpaLEaiuoNY7EwoJ4DcnvhKSwqi1SkhTgNspu
	 //2NhR1EpxfED4vRmAmp+gjiqObrG1iKM9ktYtbR8uIKudvNxcXTII14KPC3Y8jXxGZL/
	 2QtXEgu7e5imbmI6CbPEvTxhWAAb+CmynzfePFeAGnPYZ/Jjv3UojkjJ0WSwwur+UvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662493;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=u0n+YNFcmMyOeqNS629GEoFYUxyDiF7wnnMtBbUZqLM=;
	b=EzXSilfgIntUzMxOHPkOxfYbxCAUjc4GKY6BJUTHe2RGdgoPgTQ8043toGqG1ge9jOuV
	 Aj5+kIsE8AZR2sejT18xF8dj/otJoC8/I2w/zlviDAOxWail9q5UXArcy52+gAkplNMrI
	 UXSBVeO6CfVWuIq0OinmwcpLrzdLBqiIW3CSHKqLWV3sNUcOeuDYPXrLMl29ZpTLKxi6y
	 gkxxVYRXH3c30kbRIu7+fyG7jZf+1uCMFhUI/3x/4Rs5bii/UEgMML7qWp1vga3P3f5Mk
	 GugxohkPK6IbK/QY0iyBykOBUF59JW3AB8OCnkxbGtAUWQmIJLuvtv1qKNJHEL4x3IQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662493;
	bh=u0n+YNFcmMyOeqNS629GEoFYUxyDiF7wnnMtBbUZqLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NIpL/LPtfKB7LjM5iSP5YnFdfYpLBN1lmM0ehEADMRzVPNvZJMlpJDkSvxlC0uQno
	 G7JCI9fa2q/z5WlRLIJN1dV9ws8iTO6AXWgafZ3WYo7JNr/ouoUpjhzkwfOTClIJT5
	 QhZPFRIFpp8r4GkFf5JF9ixoo38Qcnwwx9YelccSCSTmqJsrUVM0kGPvVkFX+Ckj1W
	 09Oy0/FMMIG6+5OP2ZkhS+sZw28L5679c5Us/F/dekfopH77w7PdnQS7Ra54bt148j
	 D3ln1cqnI78eIuYKQdaQWm1g29B/1z289c4fBFEKLQwIQ99w0VyaH/8lsyjEqhPT4P
	 FOKBshhFu5GuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2C0CA60715;
	Mon,  7 Dec 2026 16:54:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CF9AD372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B2C6A406E3
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GFqGuo5G2gHR for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7C62B40665
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=I9CIKyAB
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7C62B40665
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:46 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so35938085e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662485; x=1797267285;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=u0n+YNFcmMyOeqNS629GEoFYUxyDiF7wnnMtBbUZqLM=;
 b=I9CIKyABwh+vuj86QJDKwU1Bh073fQXjtbL0jpxN6HCeRmHrUtq65nqtEduOyGBQKx
 6igGJ7Dk+fvR/r/3dOn9lfjCa+eYYkpOBM7o3pbs5zhMiMQjb7ifqfhH+h5nmisijVDO
 y/MlrJNfP2KDHqtJYkDEFoX+IV/zosrQuMHzw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662485; x=1797267285;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u0n+YNFcmMyOeqNS629GEoFYUxyDiF7wnnMtBbUZqLM=;
 b=2B966pCgZ3xP7Vn1VuI256zBIiqMC4RjwWUnuzuTKP3LMlDPV/2jlDDmkBpRSii1uS
 W8LyvCZ3jPQgyA9xdcPTuB4bgvUocGSP23gQ7RxqJFEt5mG4ODWtPWsZkPyUdpTZk6ta
 ezOuZXknzMjF8fbXfvdloCX6wmpTOShhe9rCvmiZPLDODzb0wYjXl8s6iEPWc3h4E7F0
 G2yPTLRKt52nKwmaXiA4NASyzl4h5oENbS+CRzVVdd+HNBt9udhczsct1mSbsE4y80sC
 2Idf5JlOsTv4ob/I6b22+RzEGIDMNYGjEP84S0P2rhSZCdyVEwSH6kry8inat9ShmTCG
 VJ2g==
X-Gm-Message-State: APuU4Z8wxy7vFcWoGiy8drFQoiMYbfjPN4VSctmPvGfATLkELjzjaIgP
 N50upAaYWINeWRXfcRZNzB2SzyIP3drJfsZOKwwZtgELDBFKDmdxRb/x1F5pfQH/XrgGny/xLi+
 3XKcX
X-Gm-Gg: AZFdTZfFRNJ3LMZxvFaAnWGDJ6Ev/5DxzjrYaGlRYo4bftNqMGtl1zvSgp3gxvG3cn5
 3ssLwpiy6J3OEsOEY1MzIadJbPmZriWn6Hzpd8bkHo+w23aS6Tyt+479+c/tSOjTz4/gefTkfXu
 XgHuC/RDqnBNQHaT7oLQ75KzEKaM54bI9pJ2OX857Q07SgnfhMsRS0ncCBBEEe0ViEhg7dh3HoL
 zMIZjeIBL8ZlO2px9yTae3uXYBdjs1WOJa+hq/9il5woraSKHwBAu1TXVG+q2Yi02EPTyqEhFsl
 VYY2SgRdCs5LjzHLrBjTAoSqPDIzSTpUNWj/BDkBRegwo9OqOxbcHCSaNLYwrneirxlzOJRpERP
 6ZJcimcE+IjBFxvGgmKuXCp9GchxxGSK7BvqLLT9FArIwDo++pPM5H0bdGEWW6rsK2JqKwxkelN
 zpyT7fZi3DWSH615R1fsgoBQRp0ectfEEXN0CIftB9sAJCshZGJbIDq2sNXdM0OJF7XCH7LdHk+
 rD+7NJ1zRmCi9xz6Ao9s4rDqSQ6MMaX3rSc9KLmPdktzLG1ONEfd9iSnSvk/l0J8678DNGvaMwv
 VB6Xr+qd1hZ1t8214sWqJooS5iwYMmop+Bqp1EAR6EQZrgKgMcoyORgOdRmjDCQCeeZoRKSg1ct
 DHHWlRu10/sR0HTZOA0X0gyMSft+eC7LgwapAyZTPU8pWjfKzOrKehUPSXkx7jxADpMzz/lCfCV
 FGVHTnmM0nImbk/MiwrkbTq3ggnA==
X-Received: by 2002:a05:600c:3544:b0:4bb:5c5c:8130 with SMTP id
 5b1f17b1804b1-4bbeb8bf416mr226641805e9.5.1796662485041; 
 Mon, 07 Dec 2026 08:54:45 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c01020sm939625e9.15.2026.12.07.08.54.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:54:44 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Fabio Estevam <festevam@gmail.com>, simon.holesch@bshg.com,
 Liu Ying <victor.liu@nxp.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <narmstrong@baylibre.com>,
 =?UTF-8?q?Guido=20G=C3=BCnther?= <agx@sigxcpu.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Vinod Koul <vkoul@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 u-boot-amlogic@groups.io
Subject: [PATCH v4 3/3] phy: dphy: Correct clk_pre parameter
Date: Mon,  7 Dec 2026 17:54:32 +0100
Message-ID: <20261207165435.1402468-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
References: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

(no changes since v1)

 drivers/phy/meson-axg-mipi-dphy.c | 2 +-
 drivers/phy/phy-core-mipi-dphy.c  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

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
index 79cab9125002..27cff85709d9 100644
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
-- 
2.43.0

