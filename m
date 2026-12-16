Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65DF606A686
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K7Dt9mgu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vpw+h0Yy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 812BD60A8F;
	Wed, 16 Dec 2026 13:30:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ZfXnXC5p6Ov; Wed, 16 Dec 2026 13:30:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D164B6087E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427808;
	b=FRT0UFkXjO+qCE+3W8I2JCRtbdQe9LQkUB9MzeVCFaZc3Vc9+2JXQHJYe4WAnHmfI0GH
	 RUa5dFfFtBZUO4pNc0+v2AfXDn28IxJctTw1e9IzUotuB/MRG9A8PQ+0hYDuq+nGPNiJg
	 YQ/W53D3h+0VgVxQlkjRA9wq9MqCOijbjrcIi152Q2vZOQadT0guqg0/eVQCKxpyHKf7L
	 ox4PGKHmCC4fjt8sDkJRno1d5XwKqdHNRpq6KU35n8AnLy6EkN9ZRGgSEln8cIsl8CWAz
	 3hy/fzfDdrK2VBSI+jQ49UanvZixgtUYr4njcRdUMMqT030IEZAebwdCZAlxybiuoJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427808;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mbuDCICvAx+trT7Y7yzRZQlDNl0c4v2x76NoOjl0i14=;
	b=ajjinAKwUQsmKUWFSVSAYzvY6lOlNSq/co4Y0Lkb+Q71wWhP52SXCO5L40VKQXJLZ51o
	 Xf5Y02gflQKjsZeUQ/N7o8t4OYC3EVrGUKEuTCkdbIEa6ww2OQLuyIzbdZFml2XLITGLd
	 bSk6k83U4uvIGQ9mxXA0Et1tG/12mASSyb/xPjWSgA5zr2+KkpVUG2nbJJNYn2xfmM/BJ
	 vuGwcv6sXH5mcLYgc8MBPAoVT9zrP9l1nu/aLeyY4zbxS5TD5fnL8LvRnG3wf07j9PMzv
	 uRV/WJv4f224HppghjsA2KAk+y+3nQwfrRV9lup4NiO74pIotalNx04TUy96RRDpq8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vpw+h0Yy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797427807;
	bh=mbuDCICvAx+trT7Y7yzRZQlDNl0c4v2x76NoOjl0i14=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K7Dt9mgu3NJDO+/7jCTjNvIjJPIJgNxIRj8Q3no4toycYAPwB5nuoIse3tcPBmQtC
	 5M9v6rk57H931o7kSjCd7LFAUUBsTzxJGTA8XdgNsK0/nzoo4zWef92LpyHYZh5PEo
	 2CROk6QrzsYsj+14CYzi1g12tiJV7I5Vyy85vBjMIQKtaMEm61T1P4lg4Dj8yuNUd+
	 9FN/LAKRKvxIj3lzz8OGv6r5fTO35rm575Z+srtZhHj0LRmmm5IaglU8hxC2wsy4GA
	 OzAqYnBRHSKL2cjBhiIYgZBnkiQCarh+Gsab3W+mi64lDzyFeo9YE90+vEaY+3+hGx
	 ZGhVvm34CZJtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D164B6087E;
	Wed, 16 Dec 2026 13:30:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E56CF372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:30:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CBE846087E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:30:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pW4w1-yiDIBF for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:30:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A31060874
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Vpw+h0Yy
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2A31060874
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:30:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D52626223C;
 Wed, 16 Dec 2026 13:30:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 811DD1F00936;
 Wed, 16 Dec 2026 13:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797427804;
 bh=mbuDCICvAx+trT7Y7yzRZQlDNl0c4v2x76NoOjl0i14=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Vpw+h0Yyf7kiILJyFodosqa3/xmagzIW09ZvRaROWo7l0UapanXtf/g95ibjWQJsz
 QZZhPznLznyd4NRmz7JgGcmix4X5GXTCpvDVYlLpKAL++LTDweLE6rFvFH48O786tc
 XE/wsgruCUO1+nw86S2FJsR00eJBIhT/rSBnWZElkdrquLSLGJKIruLN+5DAPEIWrT
 X73st52u4sXq+3cg+guzF0iDQrQ8jCP0NOcDgZvwnBi2S+oZ94LqdMZ+f+LCkV4vvl
 0IsNNvWSSdJ8WrPxT4Trm+ETF0i787xABrrL7FV5Cw7jWj6DmqU2dcUn4SoZeVr959
 RFAiDT3ocbmZA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1] mmc: msm_sdhci: set f_min to 400 kHz
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com, 
 tanmay.kathpalia@altera.com, trini@konsulko.com, 
 varadarajan.narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261210115017.3929663-1-aswin.murugan@oss.qualcomm.com>
References: <20261210115017.3929663-1-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:59:49 +0530
Message-Id: <179742778938.2855751.5832251433214508973.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1290;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=tz87tIuJL6oMWyGNyOW63KNKNoxNXR975iWaTT2Ormo=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVJgU/vxeSfiJZN9/4mN905oiVGpV34rxO6dTdOuUq/
 ut0+GXZjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIql2MDHuz3NMYFppV/Lnb
 P9V49RpOrk+JyzaX/wi9MGuR+k1tsRsMf4WffPk8S7Zi2rGnMTz/P2Skc77ec/ABb1au+O20Nc+
 KTfgA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Passing f_min = 0 to sdhci_setup_cfg() causes the SDHCI core to
> derive the minimum clock from f_max / SDHCI_MAX_DIV_SPEC_300.
> 
> Qualcomm SDCC hardware requires a 100-400 kHz MCLK during card
> identification. The derived clock can fall below this range,
> increasing the latency of MCLK-domain register accesses and
> causing SDHCI_CLOCK_CARD_EN to stall long enough to trigger a
> Config NoC timeout on SDHCI_CLOCK_CONTROL.
> 
> Set f_min to 400 kHz explicitly. This matches Linux commit
> 80031bdeb764 ("mmc: sdhci-msm: Add get_min_clock() and
> get_max_clock() callback"), which uses a fixed 400 kHz minimum
> for Qualcomm SDHCI controllers.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> diff --git a/drivers/mmc/msm_sdhci.c b/drivers/mmc/msm_sdhci.c
> index 9cc11a5e269..b92035092d3 100644
> --- a/drivers/mmc/msm_sdhci.c
> +++ b/drivers/mmc/msm_sdhci.c
> @@ -38,6 +38,12 @@
>  #define CORE_DLL_PDN		BIT(29)
>  #define CORE_DLL_RST		BIT(30)
>  
> +/*
> + * Minimum SDCLK for card identification. The SDCC HPG requires MCLK to be
> + * 100-400 KHz during controller and system initialization.

nit: s/KHz/kHz/

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
