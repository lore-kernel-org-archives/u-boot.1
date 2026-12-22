Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5824E606A680
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 06:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QyL1WwMN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfC5KZY7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34238605D1;
	Tue, 22 Dec 2026 06:38:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id reGJtUCzTG8l; Tue, 22 Dec 2026 06:38:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CE25605EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797921494;
	b=cr7N6IQ3H0fTk0jjal4z1c5/Co9t1aylNBF2jsIVkret2iYOox4YbxNiEoGr9OjHsqys
	 ulVkL9t/6uk2uTkPk2IyC8l+fbcCwDdZhMC3hrt1loAdkPG3MmpVRmKsEQCb4RnjrewnK
	 5eR7oq2KJTWThN8924HVhtncmq9f8U+kf0jndgRzXQplI6K+RQ2NDNRo+RuekuR8kgKuZ
	 VSyqVB8tVWG6HCHw6MSbMsVdEyAH9zzZ8JN3ahzSw4+AfmxQoIZasfwNHZD2OwJX3y4r7
	 dcbAsyct9pG8yfAAvt/PDZ/bIa6+XgsPcWJzJMNkqOcig50lTeIPxtkidDUh4bgplYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797921494;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GR4mj0BP5YOzXzOnzSomnhUzS++rpRV0YMqP2bezlUk=;
	b=cOrrLjfHkWVU7EGn4dk9rPMIGt3y8NM1uFQzW4OF8Sn2LTj0xgq91aeQo/1oqbfJoqo3
	 F6PqTUqt4z8di8Qwci95TxZiPs6cMmsOtFJPEa7QCQNgjgxUNAq/R9mLRmSg39EFTSCBM
	 LJlwxyRAhFqxgd/xAm1S8dLmzmLCDQW1eTVdYj7n3KtazRorBng+EDvERin4blaULHHKt
	 fZS5k7IH13n38Z78wwwmDh5KBKy+DbIZrL7do6iHJU35m0dHZGqv+KmX4AgN7+36/gMJ+
	 lZy/5PEiuTmCkDsEEJZbTgiwfuS3aN2Qc8mk03pYIfwkQbT42BRNXdh+6b5PErBTU9A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfC5KZY7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797921494;
	bh=GR4mj0BP5YOzXzOnzSomnhUzS++rpRV0YMqP2bezlUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QyL1WwMNmysnNsX7LfRMUkSD2xGahfNJSbuwE5/ayOWTsMEbO3+BbnbX+e2GmavTG
	 l9A7yucV+thqvJCR80p2m8RHBu8nQUMDQd6o0X5//6ut489X88EOvn67XEIL/DRax4
	 7CNVmYqqTcdFDZDM2OMky3G1oAXJZL7ZZbz+RgEkkHr1AsgsJv2WuN2B+7lS6Sc1FA
	 41zZqYLO7D0ElA7SCY8Fkw4whh+jMHeZLt5TIwD1uiiKpHCos3FIc16IVDbuxzykDy
	 RSDocfllEvQUPcu3+2gMig1rcwCj9Pvn8AqWpw2I7fZjszRTzAeVvqHZWNm3WprcuU
	 4cokNvS4TCINA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CE25605EA;
	Tue, 22 Dec 2026 06:38:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 69468EC9
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6714B605EA
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x5ifrQwd7pmQ for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 06:38:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A696C605D1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::536"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::536; helo=mail-pg1-x536.google.com;
 envelope-from=jim.t90615@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MfC5KZY7
Received: from mail-pg1-x536.google.com (mail-pg1-x536.google.com
 [IPv6:2607:f8b0:4864:20::536])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A696C605D1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:11 +0000 (UTC)
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-ce3cb325425so218098a12.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797921491; x=1798526291;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GR4mj0BP5YOzXzOnzSomnhUzS++rpRV0YMqP2bezlUk=;
 b=MfC5KZY7kWw2R4WKcN9YFE20ZdeTAccLdPZ6tuE/jwWWUzV5Z/fj+3DBCozAfrOM/l
 +JbN5ZgeoL+QI6il8vDeM2wX0Ir6fGp52xi6nwFGgPSWQvcRvhbhWkpxkSCmhE+zhi0q
 JvGBDSdj53vf5ZtXHfjSe/Ot7pbaiXuAQF4sdpVvFK6gdDG6If9D4Lu6EFm3+cuKAzN4
 8ePcfJ9ngVO48EmM+IFfXUwRWUdrsIJZJ95qxgAClDVAxMaZc/rra/yo22X8pOH+XSo4
 aoKCZtJ5wnRWbflPEius597LyEEVGvpc+RpilXJiYLAie+ah1s6ro/Q3JmlsbkRjAGfY
 B5RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797921491; x=1798526291;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GR4mj0BP5YOzXzOnzSomnhUzS++rpRV0YMqP2bezlUk=;
 b=urFGmZWfIKJK7nD6ch7Zn4sXkQdIchhMHKnky3z5hbJ+0zdfMGjKEhuCR31Sxyg9zU
 8l5Nvl/DrRVZa35HU6he3fdaF849YHZtdbW/puMO1vdSG4gD7TQrejPUxBE7AsoftP4U
 chiE06UhJ0oi96uKgf9dhpP+fzyHS/eVkFqBbcoan+wGP2Kv/S7G4XGRJwo+H/1SuzmG
 biKc9Q6rNN7rcfVllHyfaAEfA4VNGExTbvpGUJqm+L+vD03VJRNGa86T/IHnr+jIOoqp
 4nz4J8SvUgRC1NB95aP0lWoY8tp4QwOXaemjpAY0siYAIDOMcIcSNORFJzIQ2fUNPAvp
 VeUg==
X-Gm-Message-State: AB4q+uFv5PqHJKKgzexXqM4etSe+Lgv/ehQmIzmu0Qz1k0ubfynIASE+
 VQju1HbTMxz0wgtbLLpX8hdhCEydK4DkzgFHfnSYKEi9IuzZ7TnltcXY
X-Gm-Gg: AZFdTZeYbvKn0wpaAdSQ8PrR/Z5C1l/MCFXMpuG2lhnuPAPzZfWdoZtcFTTJ+vlkZyN
 YOZYC74Z8FwFxIT36OsWL4aWf6zzCxBb4cTa3+TXgNv1K+prUtaeHJHU+fEAbjss04VsYzcrZTQ
 X9QaSuAURRVbZe3OkjMUjliijw0JT8KqUixqjtWdpIFtML7trETQCwFYDhw+YOOSFb/daqUBrDA
 qxHwiS627Mqy9b+RnSpns0hc4WdkLYhFtMn8rFiOu5sC235bB9KquInjkGGwISE0pUm5H+fL8n3
 2J5ABFDrOHMO1dxP6O7/EjPzaHF6ROA1n8paHeXrDYP33Wv+hvdojzH1OHD6DBiN75W+6TMXXqG
 Iih0BA5haL0OS3Fx9x06QSKpwM7DSqNO30da6kkfsL3ULhqhst3m/KLT4BXJr399fjG3Cr1wLvB
 03dAFqsxm2i0V7KdG6M+9rdlKrbasv0CDAc/0zasfLWrSUpoVDRFFnMocxA4rEMDzEieuEls0em
 LR3Gf9h+wppAJhpdNb9zduS9y5QlQJ3T+QjU2Y3x7g/uJPQMmy+9G7wXKalf+zhCPly5Rt3rhiG
 MG/F+6eZs8Cy9pPTDVIxDvXlFke++eEnGTQsYj+I3m+djbPUhKxeMmM=
X-Received: by 2002:a17:90b:4a50:b0:3b9:5c7c:d492 with SMTP id
 98e67ed59e1d1-3bbbb7c28d2mr1116828a91.49.1797921490776; 
 Mon, 21 Dec 2026 22:38:10 -0800 (PST)
Received: from cs20-buildserver.. ([49.216.254.11])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm16027996a91.3.2026.12.21.22.38.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 22:38:10 -0800 (PST)
From: Jim Liu <jim.t90615@gmail.com>
X-Google-Original-From: Jim Liu <JJLIU0@nuvoton.com>
To: jim.t90615@gmail.com, JJLIU0@nuvoton.com, trini@konsulko.com,
 jerome.forissier@arm.com
Cc: u-boot@lists.u-boot-project.org, u-boot@lists.denx.de,
 Stanley Chu <yschu@nuvoton.com>
Subject: [PATCH v1 1/3] net: designware: Soft reset SGMII PHY on NPCM845
Date: Tue, 22 Dec 2026 14:37:37 +0800
Message-Id: <20261222063739.2426436-2-JJLIU0@nuvoton.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222063739.2426436-1-JJLIU0@nuvoton.com>
References: <20261222063739.2426436-1-JJLIU0@nuvoton.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stanley Chu <yschu@nuvoton.com>

Commit bab54f5942c4 ("net: phy: Do not do CL22 phy reset before
ethernet phy driver probe") removed the PHY soft reset from
phy_connect_dev(). Without it, the first ping after an AC power
cycle fails on the NPCM845 SGMII interface (gmac0).

Restore the soft reset for the SGMII PHY on NPCM845 before
phy_config().

Signed-off-by: Stanley Chu <yschu@nuvoton.com>
Signed-off-by: Jim Liu <JJLIU0@nuvoton.com>
---
 drivers/net/designware.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/designware.c b/drivers/net/designware.c
index 08cd19bea78..8ae0a3c04b2 100644
--- a/drivers/net/designware.c
+++ b/drivers/net/designware.c
@@ -804,6 +804,10 @@ static int dw_phy_init(struct dw_eth_dev *priv, void *dev)
 			return -ENODEV;
 	}
 
+	if (IS_ENABLED(CONFIG_ARCH_NPCM8XX) &&
+	    phydev->interface == PHY_INTERFACE_MODE_SGMII)
+		phy_reset(phydev);
+
 	phydev->supported &= PHY_GBIT_FEATURES;
 	if (priv->max_speed) {
 		ret = phy_set_supported(phydev, priv->max_speed);
-- 
2.34.1

