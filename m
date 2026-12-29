Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F241606A68D
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O6s+Fmfz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zu5q2aNf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E630A6083B;
	Tue, 29 Dec 2026 17:33:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jEAkhsDNPpf8; Tue, 29 Dec 2026 17:33:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D631C608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565632;
	b=EY1Lftm68JPhpNZtALxXFdSgFqjfL6GC8vODC/ASPks6FfALVpH/Li1nCLfzjQHyP6qp
	 XGyFlZDnSgzf0P3FeGN7cHi3G+4y2rEFookTc+21b8yIY91do403/VhbmvvgQBwwggMbg
	 ljkBr1mNiY1wvwfvgjgBdZd3y63KnxOEMSgsQp7D2hMTnTLQFqvuYYnhmu8IKYjjSfy3n
	 oeortapw1QGyOriPb9e5fOJ18WcblRJy1DpFCXeM9iOOwIJBQkFDNUxT/G2Pe5KDcMMUs
	 Fwf/la/WRZ3wCDQ8klCH/UXfPOLvvv9bqSCJREJF+0bJJZAckuVaSApWDXOFcazhS0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565632;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HOw5mTLtlTSVJkxFXFV+cLpp8saP5C2VrbIedP7Vjt0=;
	b=qF6GRkDtlDObv9mN9IEQwQzl6htszaYjvoSrHe56VpuSCTpqwWGzahKZGJTOEQ6CCAoT
	 A0SI3ZYFCeQ8g5wcdEziuA+pXkpvPTn1r/MUX5m6Dw0JEeqSxWXDyoAb6C8498kLnZQfY
	 sgkYeukWNVchwZQ5YWTSzjf9SFNO6NKWKo/5v+mo4wOZQElLfUIM8dbQpSDyeAK71dy5g
	 oXca8sgVi3t/9kJqKnTFg3hf39/PWW79um88RpZGe5kyCnDWqgSSw8vLvefJ1NlUK/HqB
	 2s3pqep5Arb0ETOiuVaLeGeWcdZkYNmZ/gP+uWqmsvVDRnCxq1lTJWSPpTCYeD2YdUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565632;
	bh=HOw5mTLtlTSVJkxFXFV+cLpp8saP5C2VrbIedP7Vjt0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O6s+FmfzG/fmxaR8t5ruT5XF840pvoB07lXqdh0vdvyOlgMqgPM7bGRBVJLcOQ50w
	 E5CNvfd2Z6aWruuoUKeH0sF6Fv3VyhiP2KACfUtY7UF/qEZBuDMLCaJEXSOwUC+OL8
	 8za6r5kR/gjD2bKFEVsIZkjtM76pjtn93XdjuOoT/lTzLxCVAeJDDDkxDE5AxUYDzt
	 mXLAO3Xb6lc2rp/3anNK2ZFh/bGqZdAraZOOpBXgixtoMCIPzH+4eL7ihvbqX/BFwa
	 soPhy/gaeAmsKQuZbfyqe06ql/ueRlXZuy7h8hCmF0JIRg5CnXUErS4TFwh38uovpM
	 2Cz7X3XVLvunA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D631C608A8;
	Tue, 29 Dec 2026 17:33:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A5DD49E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 20A92401CD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yt9aXobVEMD9 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3B89A401A1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zu5q2aNf
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3B89A401A1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:12 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c598e30a5a8so911615466b.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798565231; x=1799170031;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HOw5mTLtlTSVJkxFXFV+cLpp8saP5C2VrbIedP7Vjt0=;
 b=zu5q2aNfy6nPvNzaajtnW+Euw07FFzeFrH7vDuOAJcthFk/jH2V6tZSJhoNQb9FrX9
 oSZwWSaneFpbEr3zffIGH2+rodf4lnWjtYizqkBzsT/I6iNR5iVXZD/LJQlrwOo7fy9X
 2FrwEuGo0GhfS6r8PsHQAyhXDwf+r0+hs81tGRJwQMItyN4J6HTVF4wkbQPXqQnlTBYW
 9Z3Dy1HpqGxxry1z7mK5YHTzx3PqAuEzaS9e4nQrJRDPMucZt2p9OHC0zM1ypZCtjFXw
 NAKWwVef4ssK0jPc+DvzetHz8syuSyaf6u+rxyDIHVdxCLNXDHBKjweXmYHoL65VFv++
 CBmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565231; x=1799170031;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HOw5mTLtlTSVJkxFXFV+cLpp8saP5C2VrbIedP7Vjt0=;
 b=ZI3ObEX/u6aJrT3krKYafFM6hNo3isHdA+63mJi41+LrssCLKTvOXOeJuSLwq+QN4r
 3CdALnmiTQ4fZZYFGe3bhSP2poXNF6HRUAyfiAcwHrMb91t0c0Xpt0LvnC1uXT3qvRQ8
 9RUZN9dSNP93qOjNmt9Q6dvkpESOHJsFtCkeEEEX0MP7JQdQoTJVKPCdjc5+36taQMVU
 nKUkBzy8FEy1793Y+tGhfmQruoSktSm2XsxwUdDyUW0y+ETZUK5d/hV/GBGs6Edu48ov
 RhmYPRRdK+/P97ZV+PfZGWhUvVxISsrv33WjIwiWFFEyRCKR7gfNcciN47drvU3T3zT7
 X00A==
X-Gm-Message-State: AB4q+uHVHrCAlFlLWFz6W/G+uHwd9ly+HzKJsXvAG+V0Yfql88kmbQDs
 AnZyu6PNJnE3luno9PKN+GaY8Sn+uqRWAfV3G98kk64Ag4459W/3piHo
X-Gm-Gg: AZFdTZcR7to8IowDNx8HrGtG/5nV7gCJM/rEPOKDXeA2i8JT2c/fC/Vu1GIXlp1plXS
 T0Tp998EWqfY38kkwZNezNvMSoGkA9SwtNR80wpJhb3VkXVU5EM3cdjjG6qDbCjsO9diyJPmDjs
 El02zht2f8ak/Dg71ECnzoa4qZuvmaYWMJ4LcFYUCEc3zo4W1edxeKFslx0nFUzUylRB/sxaOAt
 L5L0pUO0a6VB71ESJNOwqgzFdYdArBvpDlk5TgWegziuCCTFdWI72OAdiT8eIshEJAU7RgvYhTf
 HhhZonX2Eu3obHU9nTP2KT9tWrC94FgohLZV/RBmuBDYxaawP33c+yj6WSKtCeE1Tg26wjHvFYf
 Vsi+ska++sIvD1szONzwlVWtoADGXFvXenlsQyaIQUUmiKgCQ3YHmm+XwMx6Grm5I8G+9MRKrj9
 8Y2Y8HhFQgo6wZjsPihji7NsVUW+8Er/VREFVSZ9vxtZuNkT0CRof23V4uz3CXTyV1cJL74quyz
 AuM3sucdkcIxKB6Qz7X2n7QfTDaFUC6bidEBGWGDm/rUNq+3MWKNmBFXsqAMN+t8o5nHw9pu+YS
 ZO4wuVvGFkF8Qn14+WRWTnfWwELWBffC7P5PThMhPxehbrfBPPwrjiiHrp8=
X-Received: by 2002:a17:906:478f:b0:c53:6d61:66a4 with SMTP id
 a640c23a62f3a-c59ea82e66fmr1439849966b.39.1798565230609; 
 Tue, 29 Dec 2026 09:27:10 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374fdsm879135866b.62.2026.12.29.09.27.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:10 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Tue, 29 Dec 2026 18:27:03 +0100
Subject: [PATCH v2 3/6] clk: rockchip: rk3128: handle the SD card clock IDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-rk3128-clk-v2-3-77bba1e6501c@gmail.com>
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798565228; l=1750;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=TjWVNlKJeHjTOscpDyUceD5W/8xiyqBfPNF+rXrW5T4=;
 b=mpXBrPZZ86JPm6tOJfiJ5sjDe12NSfdb64blxgxRuBc54zr7/RPYJXrJ/2NzRE+Dou82p2rv2
 islNw75yamHCm82M94xdGjlra/GjuboNxxXjzjwO2yYcOwPEWVEw06+
X-Developer-Key: i=krzysiek.sokolowski@gmail.com; a=ed25519;
 pk=qeeCHf+lXP5Q+6LakjbiVVxxcDVYb7Op1WMfhoaK2T0=
X-Mailman-Approved-At: Tue, 29 Dec 2026 17:33:45 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rockchip_dw_mmc sets the rate of SCLK_SDMMC for the SD card, but
rk3128_clk_set_rate() returns -ENOENT for it.
rockchip_dwmmc_get_mmc_clk() then returns 0 and dwmci_setup_bus() fails
with -EINVAL.

Pass HCLK_SDMMC and SCLK_SDMMC to rockchip_mmc_get_clk() and
rockchip_mmc_set_clk(), which already handle them. Add HCLK_EMMC to
get_rate too, as set_rate already has it.

The set_rate change was tested on a Powkiddy A12 (RK3128), which loads
Linux from the SD card.

Fixes: 9246d9e54194 ("rockchip: rk3128: add clock driver")
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/clk/rockchip/clk_rk3128.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk_rk3128.c
index 291a1cbf8..240bd1c22 100644
--- a/drivers/clk/rockchip/clk_rk3128.c
+++ b/drivers/clk/rockchip/clk_rk3128.c
@@ -496,10 +496,16 @@ static ulong rk3128_vop_get_rate(struct rk3128_cru *cru, ulong clk_id)
 static ulong rk3128_clk_get_rate(struct clk *clk)
 {
 	struct rk3128_clk_priv *priv = dev_get_priv(clk->dev);
+	ulong gclk_rate;
 
+	gclk_rate = rkclk_pll_get_rate(priv->cru, CLK_GENERAL);
 	switch (clk->id) {
 	case 0 ... 63:
 		return rkclk_pll_get_rate(priv->cru, clk->id);
+	case HCLK_EMMC:
+	case HCLK_SDMMC:
+	case SCLK_SDMMC:
+		return rockchip_mmc_get_clk(priv->cru, gclk_rate, clk->id);
 	case PCLK_I2C0:
 	case PCLK_I2C1:
 	case PCLK_I2C2:
@@ -533,6 +539,8 @@ static ulong rk3128_clk_set_rate(struct clk *clk, ulong rate)
 					      clk->id, rate);
 		break;
 	case HCLK_EMMC:
+	case HCLK_SDMMC:
+	case SCLK_SDMMC:
 		new_rate = rockchip_mmc_set_clk(priv->cru, gclk_rate,
 						clk->id, rate);
 		break;

-- 
2.55.0

