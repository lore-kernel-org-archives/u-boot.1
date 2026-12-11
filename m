Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1086A606A6A8
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K4cEs6E8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OYMfQOUj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D937C60AC9;
	Fri, 11 Dec 2026 16:53:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VrCAmZoPq4_7; Fri, 11 Dec 2026 16:53:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33B4660B1F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008033;
	b=ieW3B8vSiUxJ2YgoAfekGskMVLBrJYN8WjHfmHO4cjCZqGnqr8Hr2P3ilKdlJAgT8R01
	 e99QDelWYoMvYv4Ms3aasoESY1+7lT/IkNO+iXowVPBmylmdEXvZW62IH5LJ8nBV+L8Jd
	 rfF0x+T17+bgDPkk6qEvOuD547dfSlffmjYU8Drxz5ccYodR+kEkVr6rVeVJ6ClvkeJCm
	 8ABjYFGlllqbmw4I1HDlO1ee9pXbwjYQnaixJZeh7bc2xlm3+BYYV8l7U6dX4jMX5u+NO
	 vCsF5wuEQ8ZfJTsCEp70ZsXniHJcWuV6WYIfuW95ILittsGeAdoSt6Z05w0H3uaU0/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008033;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mUCEMjdbeZDT2Y4EaD0BlCqAZsJTB/xoFEWtG/Os+UM=;
	b=SiSZJDSNvzwIRznRwVjR6BnPwjc1QaPwziubpZNcgG/YH9J6ZTdQW38+SdTv+5FQBuI5
	 piigIygTxaavP2O9KP4O0Btr8ohbGfHj1nake9Xd7IJcQhEoh930d+7xlR2thOU6Q83qb
	 CVMnmTlb13KO9VASpZtdE5hPS98M9iIqeRyHz2p3/J4ZFLxqHKIcbYo2xWFPpqs7GU4PM
	 ZOqRYb6TDNhX+BJ71Fvf2EUDNO4fydpeW2MsxRmHae3OsfaaDj3dkHksi3JpIfrrkQZgt
	 kJ6NcbrW9RXtwhS2mMnHnQI7ibTKeeCq016wNtqLAJDFtqVtLrRrXEk7bFXtbDvyq3Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797008033;
	bh=mUCEMjdbeZDT2Y4EaD0BlCqAZsJTB/xoFEWtG/Os+UM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K4cEs6E8uxwr1M2WYGMjBc4QbENHswF521qYQzQ7HfjWL+zM9OYs0LJtmy6vMt6lw
	 WVbjZA6b9twkblKhxeIRNYYM0XUzsR83dR5CTtxKKc/3sib/q+ezb0fgIDE/pnFLlY
	 ArkR0JExYsM1jvJHRU3Qbu8WKO+7XpmksNNtGDmMOnDdE3GzWTdUaWxI0prgsYUPYQ
	 cQXWbJvcL/hlFv6mvRiOsrFev9Uv2nylkm3bYNkL9Ez9P9h4n6gLrag6g1+pSQAfVX
	 gUpNpDgS9ube1BBPP1FPMuoHmUtsTxU8ubdVqoagLOkPw/ERXpzyz9+08cBPtveeyG
	 SE7h6vUfgIUNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33B4660B1F;
	Fri, 11 Dec 2026 16:53:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B4CC364
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 112F340560
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Osp7EMtUaGCr for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:53:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 60FA140554
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=OYMfQOUj
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 60FA140554
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:49 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-6b1afdf5196so504005eaf.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797008029; x=1797612829;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mUCEMjdbeZDT2Y4EaD0BlCqAZsJTB/xoFEWtG/Os+UM=;
 b=OYMfQOUjxtVs95w/tFLsd5wwlWzvzq9f3Od+ISxyxgDqKuEfxgwAQzkgeUqbqYIu5E
 6h3Ad1x6wRJHBtUSt+yD5bYvG7yEH15gtuEvlSOctmP6V5E8uJ6UYsbE/MCbLUSgwM8T
 CPupFJ8eDSuEvaT40OfERWLCgfeDZCQWkkwVC/z8WxzeCHM7/fBD0nf2KGCdpEADpIpo
 /33N7TGhor7YtfD19DgVcsQJZH9C3tWvkNbXhm+/6bXvp0TopDsr4QapS34qb66nSJzu
 gIG9kP//VHbMz9LzzQecOyTqLeD3a5a7RNmMesKNixcNYRzXtgDgI+7bzjBbpIfaU6PO
 PIVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008029; x=1797612829;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mUCEMjdbeZDT2Y4EaD0BlCqAZsJTB/xoFEWtG/Os+UM=;
 b=Rs8hup4MLszLk/ZaF4v0BA1S9KBwHX2zpQSqHUFei/6QZT13XPPlR+WNQ4iUPxnrIc
 tzTn+n5UmBtVmV+QqLs/ZP+tr0yq0dBzC4x9q8fIkwL+p6xWM/QlkO2jt8yXEWB/IBlx
 kQdEH22dUmdMtrC8rmu3AsbTg+BaOWJH8qJhPRT99ojLOq9clw6VxKg/uLua1WrBb+1T
 xWUKO4wBfCyO0A25soCFIcTwAm8Q/zfBM8z2xegFGK6ObqwrAF88geCZXz+fZjY7Fov6
 HSkQNoiIgbdtXy9IPcYVjzrcrJmYMKm26zj81Ao5+1nEKcQj6dLHvoHWAzW0YoZfV9zS
 bQbA==
X-Gm-Message-State: APuU4Z+g3sV2dIjpdMtO9ddHvkwH6O+M1qpkoioANwi7Q6V7WjZJO/uD
 om/S3yS+4diM1SiRXOkYupep8zGtR1EzXKbgVPW0Y2mqLBBcopNcFLb+fVGIPS28HAc=
X-Gm-Gg: AZFdTZeV0kWero70PdsRzYb7qyihx4G59uy8IaHgOWjCOH4l3+hSkrqAEWtaAT5e8i/
 rRlX23N8NinQu8MI39+Gy3hABkteSLNJJg3wWH6p9C4iwz/Ksok0Dlio7x4V8gM5EHoGtfNSIDY
 eact4wViNkk5AFf9Do6pl/KkcNtf8y4303Y5Uq/T4ywOpHsmhUyizC+jIn0YGE15JwpLSUQitx0
 YJ8H1F6H/gd7l1o0bIub23J+BoDG0WW6CsTqdJlDsBYiSoiPPVymtOFEBX5vZS3TO7LStzFfIMr
 rs0c040I5AjP1OZ8Ujg9bg12BB9Tm1F6xSv2LOc8ZlRcEG4hgipvWKbdKynO4WdvN0tgF6OO4Bi
 he0NrTFU8N2MKmpo9FFZsdZXR4knK0HU2/C/8lfMgnJVpPlVvNHK2rGcPOQdJOW7oFzEMpeLp/j
 VTQpURNqFiGj/n7rKRCK62f7UZrnI41zEFVARW9mkplknBF2AKWonjNKoJofGcMT7s8Q3K3RXP5
 h/qowa42pbIJlTJ1lL7s3gDTwwfoTo91CBxpqHluJJiACRHOw3/+QEM7CrdVD7BJndVr2UQSeEJ
 XAJh5r0bweRfrE6XznFGyHJJvT57fwCdE+YvZwUQdA18jY9+oK/bFP1cAQJ4usacn/ejvopDREU
 g
X-Received: by 2002:a05:6820:1c81:b0:71b:85a5:c1cf with SMTP id
 006d021491bc7-71c4cf0a8d8mr2604911eaf.26.1797008028966; 
 Fri, 11 Dec 2026 08:53:48 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507bcca3sm2137715eaf.9.2026.12.11.08.53.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:53:48 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 11 Dec 2026 10:51:51 -0600
Subject: [PATCH 1/8] mmc: mtk-sd: add mediatek,mt7988-mmc compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mt7988-bpi-r4-v1-1-92c9dd8019d9@baylibre.com>
References: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
In-Reply-To: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
To: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Sam Shih <sam.shih@mediatek.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1097; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=7ed9IiljWEO5f9D1LFxrioamnEvq4NeyBpjuI0JUHCo=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrHCp1ZD2CybCvXJpKTeMwZPaoxvljbj5k8UHGf
 WSHMzEOz5qJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxwqdRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AoHMH/0hItt+lGaGroDyLAav8JcKUBs4s6337niHpeO/
 pctIFqkbvwfIGiIGECcFC+F3BJJZzV6l9RS0K91g61REAxrQBYQh6klF/mAnbI2CSiNU9y+m8Oh
 hdya1iRsSYe5vzz7BIaFGq8BKQ6tOPJLIsoAXEVH5NppCyLGIirkYkcE9CzsT6Aq+Dvg982MZL8
 JhQ0dDRCfOUO4PgkJ0t5scKbZWiUaGs3xY+tY2r3O5CiZH5utbBXK8oGPr3+/kRB+xmMrsVN27w
 rL+dFt6+dJRuOGzFUuFpQRHbproZ03Cag4Mf9+BfqAh/7puKCzwmFZ9xKILURI29SkZ/DZFeoZy
 ZtvQ=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

Add the mediatek,mt7988-mmc compatible, using the MT7986 controller
data as Linux does.

The upstream MT7988 devicetree lists this compatible without a
fallback, so the controller is not probed otherwise.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/mmc/mtk-sd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/mtk-sd.c b/drivers/mmc/mtk-sd.c
index 51c9c0a3fad..1f8f15f6dc7 100644
--- a/drivers/mmc/mtk-sd.c
+++ b/drivers/mmc/mtk-sd.c
@@ -1998,6 +1998,7 @@ static const struct udevice_id msdc_ids[] = {
 	{ .compatible = "mediatek,mt7623-mmc", .data = (ulong)&mt7623_compat },
 	{ .compatible = "mediatek,mt7986-mmc", .data = (ulong)&mt7986_compat },
 	{ .compatible = "mediatek,mt7987-mmc", .data = (ulong)&mt7987_compat },
+	{ .compatible = "mediatek,mt7988-mmc", .data = (ulong)&mt7986_compat },
 	{ .compatible = "mediatek,mt7981-mmc", .data = (ulong)&mt7981_compat },
 	{ .compatible = "mediatek,mt8512-mmc", .data = (ulong)&mt8512_compat },
 	{ .compatible = "mediatek,mt8516-mmc", .data = (ulong)&mt8516_compat },

-- 
2.53.0

