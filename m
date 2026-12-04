Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55400606A698
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 09:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lTpNu3L8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HokWZHNU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 274D585CC9;
	Fri,  4 Dec 2026 09:05:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ACW9MUUuK0v9; Fri,  4 Dec 2026 09:05:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5FB8F85CE6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796375126;
	b=eU8EG2A707wn2fHNeaE6QaP1MZo5mrcwsYnlFs0VsigJUwS8/btK/TJGZbYN0rjcbK2s
	 nxYkv33KB4DaPCAGxpumUUtbivBU4shCHuYivWGMpZyLnljWJA9cDt4EV361C6elwXHkx
	 jnwncUPQdSxJxHvVrVhZfIOihJs1QaPDHI55I0u/ex9zz8PxxgWSrmdFHWdSeXYdLKyL8
	 vsmLRudK2X9rPoatEOo3m+2XKnPEjLhS8I096+PUNs2zFpnnjFIOeCf+1BYWe8XuNUEUg
	 4k77EQAmfu/0k5OPiVHjNdfrn2S9zAoYq+47P3JGlTavgIl2nl9JoaLkCO0Sr5t7EaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796375126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
	b=A1KE3T3T2LLeBv/O5yzU8JWo9LYBNSB7SZcEybAPcDWQQ2N5+zJoRkRhW3cmFxBcNjcc
	 A4CKC7Z8akMw+UM+NbdTIYPFcHe1KGhXTY4Ej0QHy7sD45XRiF/7705XNJ/pmfz0OSsNk
	 I5eq8ivAEX7sI6KtxqhvG6CRoy1lenBlxGpcyr8PIbHjjzDhksayGNAZrU8AHj/R6MiAx
	 RtGuErNS2IPgANdcczJsgAwxn1IobiE47Yzgoyt3QOXcHHEHVQT7ptaYGzuqu2/V6uNxE
	 +w9XF6NViVyf6lqsBibDAtInREYALtooODR8l8NVJNXlKwHiNXa7tDsa84A1IHVD/Qw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HokWZHNU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796375126;
	bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lTpNu3L8CbAkDLkjOquY8uB+VEW6GrahrGW/Sm5sc2ytj2EaxTlfcE8RVAWSa+7WL
	 WMvp36JXEdQ+0tPicFVljJJWpmfYy2Wk3q+NdWbT5k6eem8iB4BntE1sAp5Lvmh4z6
	 BELLWbAQyVrY9plgz6n+Jtf83ocwgwd7aHaoG7Hml+Vj/I4sRYgiDG5+N39gt0vccv
	 FG4FRXwTz9qjdd1ozvolH8/Sxz2Apd3exqpX17a4EOw86LnE4C3dP75Yw9deeLZKfQ
	 kLUicWH3ujZ/S6vl6eaIAwwI2jRgPnqeVNtSycdpjLUss+amKwm6EPFChUenWeWdER
	 QInIDvsB4jBGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FB8F85CE6;
	Fri,  4 Dec 2026 09:05:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E69833E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3091B85C4B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hWvAC4YZk0eH for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 09:05:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 60AC885137
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HokWZHNU
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 60AC885137
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:21 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so422560f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 01:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796375120; x=1796979920;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
 b=HokWZHNU2MuL77uBRxO+YSvPv/85iXJVJzeKUdowu8/7qpz5nldldnOab+Pfs/1go5
 g67RDzGf1mV3+/Fj9tLlaksNl4WCm6NneJaJiOmoZ6zI+sdFpKBTtf5bozyIkb8Z7P7r
 ubNgeUU9NCHziX5BK+MyChPlBrl2K/RsRUFyQZEJvE5fMFk/p1XzGCX6rj0SbjvVmXZp
 Nqd7wvwvfZQ5NESdmjQfz1sWQOYjc7nU4Thfsf7Mcn6hi6iBvfiJ1rCI3Eeso8/+p/vT
 Hgm7aVt83+5Ry6dQanOBcDxoqMxk82VhRIcs+vOWC2q7Eb3WvhS4gBB5XwG7Eev09ZDe
 RidA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796375120; x=1796979920;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
 b=hCGcLg8GwTJ6Rk21/OWHlvFnT6Aj7YyVGAiDt6Jt2cVqz0ilLU7vX5e3ZskPHERweu
 m8Cz5Wh6865D7NUeUN2K5loVZhr/7vI25Nn7mmDFgX+Mvt/P988RkVsP9zU4P8zltASE
 sP7XUPMkW88QSRq1XQE585NxeUJcQJZNEOuvLOTIXHSX1p8Z8HXtyoVQChHN2DTyyU5D
 X72KWajUdOu2J6l7joizhU8t+AnuHlgL85NpNpcFTY/nv03VJfaO5jSEcI2pBa5YOoLn
 eyXNIdlVNLe1Sqs29uZuTGkTkZ8ZLgJQwRWHVhCPoiMIq0xW4drcJT3iK5zow8y6e2Ew
 C3WQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQRMqenSZfmACrTZt1OHtbBkvGz51rHWDxAD0gA/F1n+K0MYo9bPEEJegLqET+ZZj/+jnIfks=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9aqydgyxH8LCQv9UchFar548v/+p9uJJGhKnlGGkKqMI7/LnG5
 mSnNZ5Bom0YjZmXCiYyRlAt3Jqh15eWhdhUgEPEU+Z/tJ+aRTHi2HQCP
X-Gm-Gg: AZFdTZdpVBo3vXthSgB4sydvEDL558FuM79n4uMUNRHEjgO0DbxGNh4SMkv20wantQ3
 ffRfqyB+ORe64ZQSuzAeQ0yEbvc0H4YvAh2kTt8LwyPWgtOUeu76yhe3l27gAl+Gx5FcKgwJtqR
 aSvFdONGQzkCwTf7NC2YHviAX6qcj8ruVdP9ikMnlSSEqK3w826XAqop3jp335blbEI+x/cOWaS
 qb1zOQE3YQJS/05qu61FhVIYQIldONReZv7l1jbstTlfRkmbFvbdxFwE+WYGKJTMQiEA00RXQFR
 A2DbHpLJNT3zmVjQ7K1SStoyWGlScEyMw9QdNa7fWFvIlCCwFAoiAHyJukY7cMU8OKJWjixkdg1
 rQdxqIrzqs/ikK4fC1Cx+BIp8aikWeUrznbFsTqP6VFoqluAAVzL7LfSCd7WJziLXKuuja3L4m9
 Ec2edA1JJrrO9ISWxiU4PsLptn4DLfT7dVbJSk6UmBrQTSeUlQZNQexTk2EPybMGTfB9Um/+dLE
 tLJhiCXkM3p7kEvAtXPHxutO+K5Hdvz8jD2lWoeFvZl3X23bgAPcKnDhd439PNTg1OxodscRWd9
 pJY16qsyUf+7yFKsv5fHjVQ1UEZOoem1QAk=
X-Received: by 2002:a05:6000:2612:b0:4b3:b495:d5ad with SMTP id
 ffacd0b85a97d-4d1e8611e88mr2593767f8f.23.1796375119971; 
 Fri, 04 Dec 2026 01:05:19 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm4087946f8f.7.2026.12.04.01.05.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 01:05:19 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v2 3/8] serial: lpuart: take the ipg clock on the VF610
Date: Fri,  4 Dec 2026 10:05:10 +0100
Message-ID: <20261204090515.2230210-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204090515.2230210-1-mehmet.fide@gmail.com>
References: <20261204090515.2230210-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The VF610 device tree names the LPUART clock "ipg", not "per", so with
CONFIG_CLK the baud rate is never set. Use "ipg" on the VF610 as well.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/serial/serial_lpuart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/serial/serial_lpuart.c b/drivers/serial/serial_lpuart.c
index 00de1926023..e9e917c2335 100644
--- a/drivers/serial/serial_lpuart.c
+++ b/drivers/serial/serial_lpuart.c
@@ -111,7 +111,7 @@ static int get_lpuart_clk_rate(struct udevice *dev, u32 *clk_rate)
 	int ret;
 	char *name;
 
-	if (plat->devtype == DEV_MX7ULP)
+	if (plat->devtype == DEV_MX7ULP || plat->devtype == DEV_VF610)
 		name = "ipg";
 	else
 		name = "per";
-- 
2.56.0

