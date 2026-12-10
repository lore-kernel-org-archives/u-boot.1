Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C86E606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Txha9iRA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsX8uZmt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 092D340C45;
	Thu, 10 Dec 2026 22:37:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id blJeBLaBHvW4; Thu, 10 Dec 2026 22:37:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 88AAD40B76
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942219;
	b=iixBId9j86TIzkROIVXBkmGDrtXvOwcfroKa+0Bl1I42OH46bvT+l9+f9F1Zl6MS2mzV
	 gognzXoaLTppzb3J8ADR8sJOrLgBFWI0y5+KWEenaE3tZVPWh+W+pDXqDuekHcaDebm3F
	 4hr2sBK+kEpqCQd5E3k5EwrRlcm3Dbao9qC4JtlDR3OjDmp2ONG+6M8211LsYlQmgq7hk
	 cS1oGHtO1SisooY8TwtNbYaKMCuI0dbkNCqldhHOZ2JZnlgRVTh0JdlP1xqFsgGCS+YDQ
	 rC0FGZaxSerMWW2kHkTsarMEtkNH48x+QJxDkXQvOYgjyvvJnjOX8ylx0T8KRkQGBDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=B/pa0z5wxFqocCwMpJU6JHxYDqEcpsB0pxNJSO2/FrE=;
	b=HBFqKk+7CJg6a78+9iJkj4TExlqvFfV6/8CZrvouf0DnMDKjb54i7dFTMgX8NrsfQgr6
	 8drIrmizEdmj4f6t1YKebll951aBIsdQTjr3zA1Wo/r+MjxiVwiLsbKMLatR7pllfTwIF
	 wO3YCQrbinCGMvO+svryeEVEuYbXIXkJB69RavGc7SR/Fx4dwlO+Z6z1s2OkupaTRJY1x
	 PoyEuXCxvs6tjAM4WHPwbPJiayKNmIsD1k6v95zbXyeV1MogbOP74u7vyOTnO3cCcdumm
	 Xa4bxgmn9Iaj/rLaBK6QeN/EOARdp5z8vUPa1sXJB/N2P3whdJRsfO13RGRfvHpE+gw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsX8uZmt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942219;
	bh=B/pa0z5wxFqocCwMpJU6JHxYDqEcpsB0pxNJSO2/FrE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Txha9iRAFhTEQ/3Mt9aLP8o9kY2/LngHSW5JjYODjg/gw7EK8HlMCuuKlAFok6Sx+
	 GukoB1ahsR7Vg3M6OWgefBC/u5jVmv4tvdr2HLERUwXDgOU4JXegvYTEikD8bP9Ir+
	 9bF4kQv0zjOrLswbpvVCZfVKgBTVVcUBFXMvVf3dFUwfJTzGikY9xdD1bkYEtINpgC
	 khaRybHEhUIutk4UmxU1ZuADuut2DI3FW9xM8o5OYgJvV/kItRDRDwonUtY6Z2l3iS
	 MQcO+eP3HEFKICgbJTbM6a3Qp2wqIhvZRriqn5YRapFqhMCSi4W+Uthubc2RWN2w1S
	 gkLfJFNnTFkwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 88AAD40B76;
	Thu, 10 Dec 2026 22:36:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F3EBF317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E44D040BAB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PCVAp2FIG2UF for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:36:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DF47240BBE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=KsX8uZmt
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DF47240BBE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:52 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-4d3796f9f13so100235fac.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942211; x=1797547011;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B/pa0z5wxFqocCwMpJU6JHxYDqEcpsB0pxNJSO2/FrE=;
 b=KsX8uZmtQI7hAhpGh4I3DJEIZUSqfbXSsbeZzyaMJ8wfN5pg9jLrjeqJRKLPxolBRA
 UvcgDyB+jMJN7CaO9mXPzMZBfP2aUkRpGgBOAioIaARUumB5YjFl/eD4FXlrVkepg7Iy
 kwBwQm9lGHlwI6QQifL57XynKtjW575Ic7H1du4HpY+NZUKPoPFfRUsOUXoYxr9weZ0e
 gvN5TwwTy8XR1Pv671MXcnLPI0MrFXbyjo46WW7zDkx3VOOw7ywUdAwJtYl5xX/lWLRy
 4zNlsVzULvTKJdUxRzXiE9H7iFn3ljwUXBFPGxs+HSAmZ5+dKz0330To02UJrqHBm6IN
 kdTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942211; x=1797547011;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B/pa0z5wxFqocCwMpJU6JHxYDqEcpsB0pxNJSO2/FrE=;
 b=NeGbJTZ/6DDLujBCkqn9N3TrqPuAj8ZE9lJR3bUh6o5q5vrfbQToWFbC/NBIuT2VAl
 Ea+j+FUzb4tGbGB7NW+Y7m+nCqte9orq6tNwwtkgAOqWFPOKJhSglVDUnObmm4QAIFL7
 2X+4aiDatD+NPrGKUAyaX3WoNa5/qTn/6Yz3Hfehi8sp1Lhkam3elf0hJfbrb+EFasVu
 L8UZvm4Hs/pIonzM9WSsa6+EiVTR7cFUW71A1GWPWJbXXK6/G8ryWX6YeGpCvzCzaGEf
 IBQ8+nXYm7eZxaIULl58sMMqwBAS7O/XNJ2hP5b2fkINcNQukb9xcVgD3eUCW+Mal9O5
 4KJw==
X-Gm-Message-State: AB4q+uH5IFv/kjJwQYzhIPm56ol5S23/BEPjVRFlvIus17Zfa/FZjkX6
 6XJKF70+mLqiy1BBbThXguJBq3W6Gr57NGNQYKPbrTgpcbnxfTszTByD
X-Gm-Gg: AZFdTZfow0MtZ6l7vfCfaqTjzQbIo2JazD7OBAdjEX3WhBzCMYst4tvUp+tWTac+Xax
 sIwT3N1bUAZf40B9Rcpdu4ZLaRi1XHpovs8RW10xPxl3vTPRsn+HJThuYr/3Z1bZoy35kqKjCo3
 Xd3nQYq2NeKmlVUSUovaM4vQohTg5VUgSyGL/U3VotnUHKITiE+Zm0wjP5Sjb2rCxN22ieVzjex
 Ikg96m0sQDgZbWhNnc0pcFR57swpvjla04dXAngIW9XA2bk+v0+SPQ2ctai1XzunyFwKNDZcOR/
 TdhtGMqaJ7qv1vvmpEYnexBY6xkQbiqqiTMEAzc8W0f5pfr45AN1Zkn/hfuKdJ2nPGZiKksC4qq
 4ncLWEb7fXu6hGyxgeTgs7U/u/qHxln92kKD1QfXFCBa16Ho96/WdC7KvLPa2MmGH2oRMUMnADL
 7kuJdN6KfH+Vbwf4ddGwGj6w5DANgPDp/lOcxxi5L1gLj4mtQmc91mgouHoXClFQ5lxeq4OjjSV
 pAm33AFspk2k+Is/J0RYWCClwcwDnEO58khxUl0mN1nP7th/aW4poMWgDJIuhJOaOeYLw2nzqlF
 8FzIAB/s9hjjszVGQyPfawzN5TyRDLQQxK+0W0JppPoDAb9RobZ3+7jr7tBRLxwMpuF7ZUEihvS
 NSwnfzn77djySl0MMFxLzBS/Ds3fbDeSMo4GLE4hnue+CHvGe3+4RGNwNqdssAhCPTS4CLqwDbL
 LeDSstNSyyEKGVnRto8SbLXptSmYq4egtRVzJYCZTqwFQILacszKsJMPPA1HakzS8hIPksumrC7
 RtY
X-Received: by 2002:a05:6870:702b:b0:48f:e107:317b with SMTP id
 586e51a60fabf-4fac484bdcdmr590966fac.46.1796942211427; 
 Thu, 10 Dec 2026 14:36:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.36.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 15:35:02 -0700
Subject: [PATCH v2 3/9] pinctrl: sunxi: add the H616 EMAC1 function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-3-8a9d94a39df9@gmail.com>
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

From: Richard Genoud <richard.genoud@bootlin.com>

The H616 second Ethernet MAC uses PA0 through PA9 with pin function 2.
Expose the emac1 function so the pinctrl driver can select the RMII pins
described by the device tree.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/pinctrl/sunxi/pinctrl-sunxi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
index ab4e88c9918..099280ef76b 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
@@ -738,6 +738,7 @@ static const struct sunxi_pinctrl_desc __maybe_unused sun50i_h6_r_pinctrl_desc =
 
 static const struct sunxi_pinctrl_function sun50i_h616_pinctrl_functions[] = {
 	{ "emac0",	2 },	/* PI0-PI16 */
+	{ "emac1",	2 },	/* PA0-PA9 */
 	{ "gpio_in",	0 },
 	{ "gpio_out",	1 },
 	{ "mmc0",	2 },	/* PF0-PF5 */

-- 
2.53.0

