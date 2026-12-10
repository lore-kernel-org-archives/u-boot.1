Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B77606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jiEG+jk0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6xNAgst
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2439809B3;
	Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ZIfSWbZI354; Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E7309809C0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942216;
	b=sIeThv01bHvbFg2fhij0lDcw5y23gdDAij8vs8ETURKb8afzncvNQywjM4V5Whr6/tO8
	 E/6sWZrPHbNj1Yy1zVgmH+pgnZngtYKgjzil2sQ3X5co7dNNdSFEE2cZu4BLP1Taew0fb
	 ptZDpCSAxbD8AWKPnb+MOrFsZwwLo4J0gQ9bB6SqnVNFteieqsXsGc/b6E+6bkz7GcH2b
	 iAD9oNbjIiNuCY/BVbLqLqBBgUDlrnPszq+ejJXRw4TEn48umim311HTRq7IxSsazI2M0
	 YFOqWpUReYDlgLaceHS/GX+WEDN+zItflS2VCsTBFfjmEmjxFSxbLgwry8l2vuvBP/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=6tnI5kzsZVZh/c3uDkZzJBQ9eVJ9XkpQkaN/8Hf9G3Q=;
	b=N0GnDgDfvqjr8TwpotMj6bZt299AM24SzdDaTsSqAomwEMe6NQ/m7JyKVy/Xpf+27pOG
	 S+SMcu03mT65EWX3L50NHdCRgYjzmeZqN1U/4ENbx7mFY6TxMPUSsQI2AD8ckD+3UPvJA
	 mROb7GeasNMWqoFmpfwz0+Cl2T9jqsapJuLG0EDCSrql48myGyEW6QLsHAEkVS9sOI7gY
	 wr0jviw5B8B+UpB9sncmXXP4UttnlWqBWxjehn+sEyITeZeGYDWfo55WFxyw915InENW7
	 Ua7b6jSCBqCB0WjbYa3UKNV6pqbX+pZKZltv5Q3lipUftu68nFnJZx00tUKL44ZGhpQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942216;
	bh=6tnI5kzsZVZh/c3uDkZzJBQ9eVJ9XkpQkaN/8Hf9G3Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jiEG+jk0jLjpEtUi/bUXyPhXjcOiT+g0v/18o27FQNYcL6tZx1mwp8JCstBPAzOa/
	 f/HrFXfnjfchwLhB7jSQipP2S2Uf7fqjIuIJ2uiBJVnNckn9M+s1DB6jPC6iTq2yY8
	 d5l9HCRnybcUl9JhXkjS+Wfjnd67hdCv/Lam9/n757N7cR/JrhyVEZVF4/IbKK+Du+
	 iOJO8lOSUi9hD37L3T6KQvxT6oaemBAxN0r3A22Vfd8o4Dhdq0G88RJ8ziGX1orMh9
	 uXZaxI0n0Tv02lP7mW5yU+RDJgURi9FG2YVqXt4K9BM2VkGJd9fz+n7/N2zIom5kk5
	 o7qxeOSv6jQTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7309809C0;
	Thu, 10 Dec 2026 22:36:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BE3DCD3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BAC3B60AE4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1z7zHq4b4LS1 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:36:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D993160661
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=S6xNAgst
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D993160661
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:50 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-4d113bb814eso95761fac.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942209; x=1797547009;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6tnI5kzsZVZh/c3uDkZzJBQ9eVJ9XkpQkaN/8Hf9G3Q=;
 b=S6xNAgstktRFhxRTE5uRgqxitjlp+712L/hZUQ4ND6G+canYnnSwC+73siT3m5JTuJ
 1LZQIzURqW4EHkNwWPr6Tm4CMYdtDaBtceuVLvaAZxiSMLWsXI3841Z/ioPQj+dKSPTb
 4f4nft07EHnKRRETWlbMvAYj59P/TF8x0fikdlkoyYvIW7x2h6jpDncFpcjpbL8hN6DW
 MU/+4CRvP4iTPc5bN4NI2YZ/oO+tKLvxo1Eo0J5GxThhrv6M4rKtG/rjr4p5V0AjuauA
 TNUOxel9rFhZOWRsvqDOsy1d+OQcVxbvjG2TbyoOnxNvRa9o+B1d+oghFa1ZAzUdm0Tf
 PaNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942209; x=1797547009;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6tnI5kzsZVZh/c3uDkZzJBQ9eVJ9XkpQkaN/8Hf9G3Q=;
 b=ALUOfLlePNFoC4/hI85h+WG3nHy4TUakZQ8ommu80yHb+2E09xGbKADqmrj1S90OiM
 ZTLpDE1xJKkqN6DU6QpBw600AASmcXIu8KVzaiBpop5qjjEdJAsh8vSSEWZU7cx7KrE8
 LvxeSLfnfqyRgqOI8rbZnEdeXSzV4Bw053fmchnfkTVtq7WR27pA/CKc7cPWgD8+dwyy
 YRQKysKccGgxpRWzqgd7WqaulGX0LIe+ygrGOZXmCqEr28fTou4j00xwcbvtVAPooKN2
 UnOG7g4ElX8iVtfw4gSu/lgbDUJUhGPVWuauCCVI9hmkjtSkoopA0WPUBBa+eGQTd7M9
 8OWg==
X-Gm-Message-State: AB4q+uF6Yhgk44/PghX7w1+6iAB9GXEGWAX1vaqxruFf33WE4WUxn5sI
 kK/FG97vzTkV5cZaeo5d2WKwFIcMB9PkLRvrC07gVCPNVMbBSkTfnANr
X-Gm-Gg: AZFdTZegLUfJ11kDIvtesUQN51le58P7vHvVA1+aDnINVAvj+eSwJv0ki11oknLCFnK
 AoYSkamPBM9KKeBHWq0Rs5crAIJihMmwtOyjnSK3jyCdrw/oUJgmXA3gHM0+Xis60yP/2+mWRPD
 HMS8eoDEYgywmeMAfli8MmSRPoYjvuScfP8968vwpANQ4A04Y2KePgdDRdpLG4noohsVmWkDUiE
 4Xez04+VPqfPofBbucLtlfszfgD7xGf7J1+ObfFpTuqJE8iWHiv8umIHRGydZ0Qj3jfgrDN/as8
 Tqt+kmVLotU3IA9zZBKxjAdHg02X8BjMmciT8Ria2tojzayxRbV1hv9qS+WsEsiVNas3KPxjzti
 406/m8DdN/Pg3pAsyUrWfVEbE2/HU9C1Ipzh2if2uCzT/Y2Zl/qv/OXazjd++O2NvuxQ8SHUUGR
 R0uZlKKVXCR0l26PlginCJRnGfnWEXpEfQ2EFi2LQlzRBYeAhw+7DLynTDyjxVyHfjcN2yeASEx
 4Fv92mR/MEkKuPs3eTErfSrcOJRT0G5LLtsMvr9dvMSjWk7R7Sn/Skhg0blEMuTlFaR8mq4Wt3Y
 xV0c0g2EPKXGZGQteI/ntw+CFBOtxdq6Hbj/hMPIS7HoTT4/zXHi52V+xa6A+1+d75uveY/Y777
 f4sLO99JnDxBwBART1FB2C+Q3ZZIeUKfu6DmdTenljZA5ROWb4sdasnAPK/nQ8aWYuvcgSpc0Ko
 syQgCUM7hVtDQ+qFFO/iQQCVqWpX9pFVA3qV39lEArCDLhvprPYCCnCyWAOLdFx6lnIAQ7ndUlR
 w5q
X-Received: by 2002:a05:6870:b295:b0:4a7:20e8:8d1c with SMTP id
 586e51a60fabf-4faec8bdf0bmr264112fac.27.1796942209669; 
 Thu, 10 Dec 2026 14:36:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.36.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 15:35:01 -0700
Subject: [PATCH v2 2/9] net: sun8i-emac: propagate MDIO and PHY setup
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-2-8a9d94a39df9@gmail.com>
References: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
In-Reply-To: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Pranav Tilak <pranav.vinaytilak@amd.com>, 
 Sean Anderson <seanga2@gmail.com>, Andre Przywara <andre.przywara@arm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Simon Glass <sjg@chromium.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Loureiro?= <joaofl@gmail.com>, 
 Anshul Dalal <anshuld@ti.com>, kongchen <3305708832@qq.com>, 
 Chris Chen <chris-qj.chen@mediatek.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 "Lucien.Jheng" <lucienzx159@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Daniel Golle <daniel@makrotopia.org>, Peter Robinson <pbrobinson@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Lukas Schmid <lukas.schmid@netcube.li>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Heiko Schocher <hs@nabladev.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

sun8i_emac_eth_probe() currently ignores errors from registering its
MDIO bus, and sun8i_phy_init() ignores errors returned while configuring
the attached PHY. A failed PHY configuration can therefore leave the
Ethernet device registered even though it cannot operate.

Return both errors to the driver model. Retain the newly registered bus
directly instead of looking it up again by name. Free an unregistered bus
if registration fails, and release the PHY and unregister the bus if PHY
setup fails. This lets a later probe retry without a stale MDIO bus
referencing the private storage released after the failed probe.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/sun8i_emac.c | 36 +++++++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/drivers/net/sun8i_emac.c b/drivers/net/sun8i_emac.c
index 41c52f56d7a..29562e14e16 100644
--- a/drivers/net/sun8i_emac.c
+++ b/drivers/net/sun8i_emac.c
@@ -353,9 +353,8 @@ static int sun8i_phy_init(struct emac_eth_dev *priv, void *dev)
 		return -ENODEV;
 
 	priv->phydev = phydev;
-	phy_config(priv->phydev);
 
-	return 0;
+	return phy_config(priv->phydev);
 }
 
 #define cache_clean_descriptor(desc)					\
@@ -635,9 +634,11 @@ static int sun8i_mdio_reset(struct mii_dev *bus)
 	return 0;
 }
 
-static int sun8i_mdio_init(const char *name, struct udevice *priv)
+static int sun8i_mdio_init(struct udevice *dev)
 {
+	struct emac_eth_dev *priv = dev_get_priv(dev);
 	struct mii_dev *bus = mdio_alloc();
+	int ret;
 
 	if (!bus) {
 		debug("Failed to allocate MDIO bus\n");
@@ -646,11 +647,18 @@ static int sun8i_mdio_init(const char *name, struct udevice *priv)
 
 	bus->read = sun8i_mdio_read;
 	bus->write = sun8i_mdio_write;
-	snprintf(bus->name, sizeof(bus->name), name);
-	bus->priv = (void *)priv;
+	snprintf(bus->name, sizeof(bus->name), "%s", dev->name);
+	bus->priv = dev;
 	bus->reset = sun8i_mdio_reset;
 
-	return  mdio_register(bus);
+	ret = mdio_register(bus);
+	if (ret) {
+		mdio_free(bus);
+		return ret;
+	}
+	priv->bus = bus;
+
+	return 0;
 }
 
 static int sun8i_eth_free_pkt(struct udevice *dev, uchar *packet,
@@ -707,10 +715,20 @@ static int sun8i_emac_eth_probe(struct udevice *dev)
 	if (priv->phy_reg)
 		regulator_set_enable(priv->phy_reg, true);
 
-	sun8i_mdio_init(dev->name, dev);
-	priv->bus = miiphy_get_dev_by_name(dev->name);
+	ret = sun8i_mdio_init(dev);
+	if (ret)
+		return ret;
 
-	return sun8i_phy_init(priv, dev);
+	ret = sun8i_phy_init(priv, dev);
+	if (ret) {
+		free(priv->phydev);
+		priv->phydev = NULL;
+		mdio_unregister(priv->bus);
+		mdio_free(priv->bus);
+		priv->bus = NULL;
+	}
+
+	return ret;
 }
 
 static const struct eth_ops sun8i_emac_eth_ops = {

-- 
2.53.0

