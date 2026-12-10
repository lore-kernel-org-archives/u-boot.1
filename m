Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DE4606A329
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rW2EKcVN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3rkmku4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0000F40C72;
	Thu, 10 Dec 2026 22:37:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qujDrhdTrbAN; Thu, 10 Dec 2026 22:37:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3CE1B40C38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942224;
	b=VV4DaIECnpGazxOVrpghFxrjLV9xZX246MbG0pN6NqS9xEuJq3X25ksprdFWZZfq36U5
	 icJQnV8E7z+0A8sCoOe3YTfdhf7rs6RPp2EGCeGc6icvmKAcVZKn8SvfxkPLBHl9zM4gt
	 qinR/MB24PAR6zERCIY6dUgP/Oqp1dQjnf0KycxmnBdF/zmVPaZWUswKZfn4u3VxU9Obs
	 LvCeTmjP57Zcjz7xMjJYakedYnAjUe3oo8mg5Vc/aBQDin3HTH5d9mpH1vOsXG842Y5fP
	 KtOQHSIK3C/oMrP7GeZsB0GblRoxp61B8IlPafdoduii/FPe0wqNaMbIvJlh/oCy7mQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942224;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3JbAPTy3aL6Zd4CyaCkOvd0Bmf0FvfYSApB0Pcfqsi0=;
	b=Q3qbde+/gXBsNci16ctqCG+BZsZvutaj2uuvFmEwMh7EtM1bgmJKcswcUO5Sks7C8RgO
	 d1wgI//Mb9jgxq7F6f9UwXo18BKO1GtxGigREvjIhNUIxtfc6I5MhzL8b1zCmyRxELSe6
	 /cuG843Tfa1k04ttcz0X/ZpXZCFy/sBuxUZximx8OB00AOkFiIVTJ3WgSFqpZLnzm/igP
	 hVO8oPS0s0S6kXybxBGKn1hgp/rvJ7v6KGrMQKbcbxcVxmcjCdsGAwhg79sdMCSTjhhfK
	 UqoT7kWWwrP53Yy+eQA6Wyx7qtX3wV5Jy/JwIYuYMiG0EbQwleTOCNHbbYR23PiH7+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3rkmku4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942224;
	bh=3JbAPTy3aL6Zd4CyaCkOvd0Bmf0FvfYSApB0Pcfqsi0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rW2EKcVNHE9gnM+pZauPuilQXCHLVQYdmXLFe1OMRfzfwwCErqrIDz0AxBmsDi3WC
	 USGH++jGCKvElOEAi+FrCQMNFeGihnPbSE/yTPAkPQroDlXyFuJvOZrBwVfu1maiki
	 rLiDSUrd3qOYkMdHo5s67HEB+Amn+jjwxGGOyAiY9y2mY53puTwp7Ux40/XFuWUikJ
	 eyks/ruUJ3AGrVa/oOVrX4cl9RlpWEgkLzpdtF1jN+Dxf4fgAx08ko+4Iy3XhvPL48
	 6WgMANda+mhvwFwa+NEm6rujqcXhetfM/OH0zWBOfcWcZSIMhOi0iIhT4MIaWY21OV
	 If1qZfRQjq6Rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CE1B40C38;
	Thu, 10 Dec 2026 22:37:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CE32C364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CBA0840BBE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S60ToOawNPYG for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 19CC140BAB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=n3rkmku4
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com
 [IPv6:2607:f8b0:4864:20::22f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 19CC140BAB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:55 +0000 (UTC)
Received: by mail-oi1-x22f.google.com with SMTP id
 5614622812f47-57728d859e9so210630b6e.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942215; x=1797547015;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3JbAPTy3aL6Zd4CyaCkOvd0Bmf0FvfYSApB0Pcfqsi0=;
 b=n3rkmku4xh2FEZ39lBh/emftembLcg4S6JGA5crrI3lNk7h4fZRcH7fM9yJZLcP7yk
 DUkMavJ3FjUT1JeL1SRq9+AbyH/s4nNWa6yfzA92zsM9UDARZ3aQMbAB8ygUh0imGxph
 d/x8OcHlfMryXPIhhyBHU57LAqgUqs3ohMKKum4Onqi5+HX0uOCB9aC3Qm3ZeqyiCfp7
 euBdAJvDHCH6m0pw8vKysQDy57ws+vqdJIdBX7pgSkkbptNgs0Myv1vJckq6gPU70uHi
 ilgCVdx1Y7Q7u+HDGGgPTk/AL6Ykx1iJo3L7WPRQPwdmkqTLO4diEWBr2euHb3Wwrj7w
 CKtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942215; x=1797547015;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3JbAPTy3aL6Zd4CyaCkOvd0Bmf0FvfYSApB0Pcfqsi0=;
 b=HXGO0vuNKBBMvUFQawaVjvlBCS/cQHEvf746NqL1/slMkE5WTiYb+ySTg6Kg03Xau0
 6P5On2kwdFKl+BFg9F38O2/HqQgCs7qf0mURqntc23HmhyNLp5eCRpXw5ZJbZ23v0IxG
 4L6Hfnhv4GV8/ai+5Z17Htw+i08ON9q2mdOXBqA0MgiAtuer2+EW8QmPm9+UCZhLSYkQ
 VUeEIvk1WHl6zQVU/9NnSjpRvbDmDB4yCFVntFq5HJQpwzYM2cDzF4PfJzPHA35auHlM
 0glQHymc3MfX1Lhlv1OT71eftICWxCeXPU+JSxrXULEjUFqVRKLgtNnVkB51qJY/ajhk
 e9Vg==
X-Gm-Message-State: APuU4Z+C1bGoSNAK7I5InTAB6WvaoISmAcYEpQ4LsQo6zLtHbIeUtPfU
 KJwFjC45fAJ7LQgthxYHcC3F2G9Q23jzoRl2o8iAm0AnlBPqKUqPov+Q
X-Gm-Gg: AZFdTZfi4gIHMWYLodU+uDZvKZwOBpMr1YfDwVS/JUDr9ZTsjGCfW1NwJSCMupl8CrC
 SXeY9k4aYCh3BslhNMVSAXJTXtH/k5umiV29vFIqADr9rYURjkoW6A/RbzycI005NaT9ZlPL/74
 UtbT15vyHe1MmVDuVIKNRnEaKLXUWtqjjxcba1SFeVOJRTFQnjDHOqPPATLyKGRN3vcWuwbamKw
 cTj/xIcQpBiA8Jpw/TxpWs/mkN8QMJv1u9iIyU+e637fRjzLnK3OeFnDP4Fq7UelFh38gDfZwUD
 bwyEHIMTfsfr1zlbn+pA3SRPYFdK2gD8h4V2Yp83wjHAPfFvVWUcgT+nANhKdsq7wSrse5BRm5x
 WEDhHxygvrkzeO0A/QJQSF1sTRgF9/QhGYDznrh6JRdvnltC/ASrl5YWXEfTucWHtITFEMXFu+Z
 ClTcxjtO6XG4WR7G2jpHRCRVFP0PSoBkDi5O2WMQJvqoaPDUibhvDNkfXOvQVtJhbxkkD7MzN80
 gsrzt0tPf14vYo7yWrMJuzNCQRQVXcuBJY2bxZv8TxJRc0CkWD95+VAclvnf6OBBB4EtmO8tRoS
 BC8clpXsQ3YHXkvNkrfbmivZQwBiA0b2ON1YrE2zCJy/x/kADzoTiEnaBhdirhXZhB4VqyQX32m
 OBB4cauuRO5hMjnJgOkVDVe8fQdMSj13HBwDal3YrmFRXQ/1H+VWCx+KBZJSNopJvdfQ7SJdXIE
 IDKLWm0bXtdlUfX84m88tADlyb0BapZEV5fBLX0Rv25PZJtQCRQM4g2S71ogWl9LF9CV92GARB7
 QQ2
X-Received: by 2002:a05:6808:c1fc:b0:567:bfc4:c94f with SMTP id
 5614622812f47-57fc63c317bmr894540b6e.67.1796942214751; 
 Thu, 10 Dec 2026 14:36:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.36.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 15:35:04 -0700
Subject: [PATCH v2 5/9] net: sun8i-emac: add H616 EMAC1 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-5-8a9d94a39df9@gmail.com>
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

The H616 second Ethernet MAC uses the H6-family controller with
RMII support, but its syscon control register is at offset 0x34 rather
than the first MAC's offset.

Add the dedicated compatible and variant data so Linux-compatible
H616 EMAC1 nodes can bind.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/sun8i_emac.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/sun8i_emac.c b/drivers/net/sun8i_emac.c
index 29562e14e16..30e3553647f 100644
--- a/drivers/net/sun8i_emac.c
+++ b/drivers/net/sun8i_emac.c
@@ -918,6 +918,11 @@ static const struct emac_variant emac_variant_h6 = {
 	.support_rmii		= true,
 };
 
+static const struct emac_variant emac_variant_h616_emac1 = {
+	.syscon_offset		= 0x34,
+	.support_rmii		= true,
+};
+
 static const struct udevice_id sun8i_emac_eth_ids[] = {
 	{ .compatible = "allwinner,sun8i-a83t-emac",
 	  .data = (ulong)&emac_variant_a83t },
@@ -931,6 +936,8 @@ static const struct udevice_id sun8i_emac_eth_ids[] = {
 	  .data = (ulong)&emac_variant_a64 },
 	{ .compatible = "allwinner,sun50i-h6-emac",
 	  .data = (ulong)&emac_variant_h6 },
+	{ .compatible = "allwinner,sun50i-h616-emac1",
+	  .data = (ulong)&emac_variant_h616_emac1 },
 	{ }
 };
 

-- 
2.53.0

