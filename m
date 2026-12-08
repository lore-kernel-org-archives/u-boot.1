Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DDD606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YvfRBEHu;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mYzFHcrs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 83B2860AB2;
	Tue,  8 Dec 2026 15:34:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vgw-sMe18GFM; Tue,  8 Dec 2026 15:34:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 682C860AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744093;
	b=Z3tHCs9uQl/DzRlKasJhKd7JIBxSTPHVdgrUUjsWaFVm017Wt6shM6sns5Ve6HYnLkjH
	 nAWdnm/FRjXRq6FXNNj74YPiyAD5D3e+pcOPBPECYHGSc7DxIvJWcdDdc2yXimOkFWjFl
	 epnkUYrxPx/k7ASfETSFR1LmZ424TF8MISjy9mvRgJ9mD9pLZ/A3Z52cONGU1y4U9yE3Y
	 IFPN1oERSWGO+GLbQSltoGoCNza3q/Ed0jKaJ3DVJIFSxbQ5lFGtKvs1rNiTWP77iyOFT
	 7mcIJyTn0GUVoqbsnrYMNaOUdtLiOcJNDV/mMKM2SLSXzJ4GhkfijQiET3kn7nGU8+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iX5jpFDAr4773vD5p4JKHkH5nQ/85lyYDtXCwEvdTLI=;
	b=VhkAugm6emVBxTzocXWt7Dd9FOh87yIsYK+c2M72KMTJ53ksnrU7ocVBC0AxqhI4xSe3
	 jPr6gxWQeybXBzscOT5yj91zwUZNPYOEcGKKAUxiFBtRSCm0pGmPevax5toyPJTCxnjxE
	 ipdHmA2b8mpX8Wgb7xH3aVoadX98gXb4Zg73/e/HLBBZ6xJ1AdntujSseHfG5305De3KI
	 XhZHUN03YroXwyecZwOGGIFts3p2pNEVJ1nljZeQgqWGDKO0+yrNp1yrsjM8GOs/Rv8cu
	 dJaN6JDfNHWk6uwdKf3aQITtDXjxhddqmWd1ejYKPiItsdUlB0LbvE1r4352mjhRVLA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796744093;
	bh=iX5jpFDAr4773vD5p4JKHkH5nQ/85lyYDtXCwEvdTLI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YvfRBEHuLjOcstOsaCTKx+2CTwsqKADKEstFQ7pVWSFFumzyo/YOR+M0zn4rk1560
	 q38HKg18IUAKfXL3KzN556Wj3A9OlZPcLL4ioObsJVYxwX3rTpLg0+yW6I36qdmFdl
	 XZT6RFV1Z9i20AIFNGLgeesdk5lM1scN5fIukk+WYGXYs8lRwqO/zOzAc5xPf255at
	 VpxrfC4L8tO0OAY1Oo6yedmo2EdzJrPPquE7HzlXxOD4KjQid2YKbPqtEH6a65DSSS
	 Ceg1EcUV7C2KAtlcxo3B4FXnUkViZ6JKpSKjMKtCrFxcO8ptXNtYIVtReCDSEb2kzG
	 Uv+Vn6L3w3inw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 682C860AAA;
	Tue,  8 Dec 2026 15:34:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DE2B1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5FFEE401CD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DgRpHN-BvKap for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:34:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6866E400A9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=mYzFHcrs
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6866E400A9
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:47 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso39679905e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796744086; x=1797348886;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iX5jpFDAr4773vD5p4JKHkH5nQ/85lyYDtXCwEvdTLI=;
 b=mYzFHcrs7nG94wnMHU7fGWRcvZTKxHv1UJ+qrjcPfJh8h6m1Hq9Eu7lUZyQRWJam1j
 3I4pTGoFb/PDrFXqCphu7viCfQeGv0YxKZBVoL9g7S8SFrkSfppW+9vms5dNSxS2vQzb
 QngWfXj89YxkckPN5zTVZH4v/E9O4nzWVNfOG28ME2N+MXNnIrBHebEMxnpfe0Yu/Q42
 stVb0OYvQ+bdpkzxEdYJ1UUP4rkQQ89JUx2SxuOGsKeklKhPuJ0QauHoxJjuEaS3NEyQ
 ezaE1mrN1A+Bj8Zbl+O6IAHQZrF240XjRRB8mtV6jP1sEwdK8bwfFZbOS889VgR7eoFi
 en9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744086; x=1797348886;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iX5jpFDAr4773vD5p4JKHkH5nQ/85lyYDtXCwEvdTLI=;
 b=RmMM5xeThP3x0A3JNr1CBnKkHuJ0AE74MOj7WViIN5WJvKoiHRHJjPiKuMIX9egJdV
 aWWMgEm/nQJcez66WP2G5e+ty950xvUYEGeH/Hd/h8IWJ6V6QDRVmG8TRM6KAdsQXn8S
 O6j2VzjdIomqP+btclgTwENmc/h4ndE6MtdhuP0E3kla35pNy7FCBxmp5zIdNiseXXBT
 t8pmUBN4vUPomnAhbAAE28XHsahH4KAgEdODZer0GPy2u7T4mR1gPRjHrDh34P/fD3Sd
 xdMPwH021VpZ28EvJ8fCKBAxDKH82eU2zRvfp3p1sLBRlwjC4ixyhfNsiSK58TvT9Qjc
 4/Tg==
X-Gm-Message-State: APuU4Z9ncmRLwdUSlClxzvW6JsOroluv9Sf8EZOzXx/fQc7Q8oL4PqlP
 eVb/FSzn+Km58qT7e/UVWTA1WcTAziFnuia2DYHvGL575bgduLccSVm6gnRrePdvzc8=
X-Gm-Gg: AZFdTZdK8T6H6PepdLl6gKdUJw0ceSXzTQS0VEDqyKvhqK3RraVoeTT2KaxELoIlZNb
 l2oxKphd+b2M1RVLujoxu+sqiI2DeZDH1NuduNYkPRc13yFCK8ayOEoVdNf7sZuuEgsDn9xRbNu
 y7iUmrd309Wmt2sjGqArcsfEVpsiN041io737pdD5tHmXm79gxlT5X7kaH2ZD20eO+kn7lVizhP
 ajHmh0mfjACAAnh5wwe11hFo1Mu6lk4essylap2rbCYH7J0iHco7VqutegGeBXRBSk52No0YxRZ
 zuD3OEdeZCRmGlr0/b2jDALNgBsBBKxgMFk7sH/RAbBLqgaPsFAO0jhyY9ptc2QmUMtjfbROV4z
 txJ8RkD+LXu5jA8xCkbQSrNDtW2PEwBYSoEdxKjGk4JUuQ8UDFrbsMRDGz6+z4VC1KyT2FMA2SJ
 k/xpNp4S9MRBzyM5GCx7JRVthbWscI6h3vj6rgX330FfFFs8SMclBpSGMDE3i/EKrr93KawY57+
 XDyAEDC3yON1QDrBHi6fT76pHj3avF3yN/zo3yxnkd0Z/660VrXTiG9W8sSH1dAhq/HCpmNjPCy
 TfNFet66HGAJPLGLDxNb5WDdnQ3VzL/vKYzusAjlMwFVJZDScO8=
X-Received: by 2002:a05:600c:3b04:b0:4bb:d968:7cd6 with SMTP id
 5b1f17b1804b1-4bbeb8bc0cfmr291102285e9.8.1796744086036; 
 Tue, 08 Dec 2026 07:34:46 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5ba8bsm102110425e9.14.2026.12.08.07.34.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:34:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/6] ufs: add a power mode change notify hook
From: Guillaume La Roque <glaroque@baylibre.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-2-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
 <20261207-k3-pico-itx-add-ufs-support-v1-2-d806b6d2db00@baylibre.com>
Date: Tue, 08 Dec 2026 16:34:39 +0100
Message-Id: <179674407998.208986.9285152143896503836.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744083; l=719;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=B0CEFZecEkgPg6AdRq7ZlCV4uDKHmT/fwXQcFmJS/L8=;
 b=h8AAO72gybUmmnxgtTYCAUr+ss+BEGWoVHzaneh/6j3/gcLr58oCtn0PF3J5qvKMYQBH/MCrO
 7FJfuVQ2yAZCXwT786KZxkr2i/xaCYIVQJDbmG3OdbJGcStTvboOy4A
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 17:18:56 +0100, Julien Stephan <jstephan@baylibre.com> wrote:
> Some host controllers need vendor specific configuration around the
> power mode change, e.g. to tune the PHY before switching to HS mode
> and to wait for its PLL to relock afterwards.
> 
> Add a pwr_change_notify() op, called with PRE_CHANGE before the PA
> attributes are programmed and with POST_CHANGE once the UIC power mode
> change succeeded. This mirrors the pwr_change_notify() variant op of
> the Linux UFS core, introduced in commit 7eb584db73be ("ufs: refactor
> configuring power mode").
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
