Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0AE606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z2dlMYCq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVP4cOPp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1029640402;
	Mon, 28 Dec 2026 18:40:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s6iY_eWJlefc; Mon, 28 Dec 2026 18:40:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 61A2840412
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798483234;
	b=BnKj5VZMgverz4W/E2hjt3Y47SKowexDd2TBKK1xwgPI1kk3uFczOEgNA1ceEzD7/MAg
	 ROzJXWvGtN3lev2x8LFtB1O0mEZGRlqry+j1uRuT1Lk6b6TpRzbuPZgrPHCysYtqeBp5g
	 wDK31ZQ35+PtW3w16MADUv3VLp6uqhygqgiTkreJ0H2tdIJ86Qk+obxj9taPMUUNS8jPZ
	 XbNsjo2WXbP+E7Ft8Xxsw/xntXntFJwVokj39JIzHBdGao+2iaV5LotskapD41AwsFhIx
	 Ja9NOBHIlh/3TmrdX4AfTlq3SFU1limp3DkF0bW+JwDqIlQufJVt+cMfJN2K0yxMr7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798483234;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OIQeav0AFq2paddOBkcA3/FnErh9ZGcf5qBVGarRXuM=;
	b=EyCzWsX3MqMHF6kwYGYxaGkkgUafnkpDGtzSQ1dRRscr9oORpM0TtveEttWw8+1uEm/G
	 ipgZ5vV636pZFWKMP5kMTYyMIgTlNMhAPa3JGpGKM/puBLertGHWJi9oFpqDtujNZfZI2
	 /0vP71MAK8aRdTs420VeTlLJLoduMgrakuQtmpf7D5Cv+1hynZuuNI8zjURu4WCRAAkyE
	 7gJuG4M9zQEwBOs2gFGKhbQS3MNKFS0WleGqaB/XllFKZV7zKVuvs+IMbatORPtY4pozY
	 kfofWss2EKKfjBpnpiVSqos5fp8KC0RHw4m7DPAUaPzht9QfXjwZ+QMJJiUD8zyUJMg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798483234;
	bh=OIQeav0AFq2paddOBkcA3/FnErh9ZGcf5qBVGarRXuM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z2dlMYCq7jbP1jpWZeZ8CjzWJqftnKjhthxPkTdxwIJFV6Pf9Qd356cAlfbCkfTFT
	 giPUktTgbFkJtd8Yy1gXfEwgNYLh0inWHdj400/BMMRCZvgdkfoweFeN8Wk4li2VVk
	 ENSf4aPwcFzT8CgOl8/scEfoB/T/ViuAlWSt128cqBjqnlxeDgX9uCLyFdHrivLF3z
	 1d1jJtwx+3isYWUuQxBKpvm/eR6YfrXbnY7Ejl8KlLphQ5RPpLIi7xidDvf7DaSVQc
	 KBCNmCaG3mRmFXY2lKFhja4E2sfvtk5+fOZMVzxjCg0U0TBihRBgsqwfyEcEab0rbO
	 L00TzD8LGJ/Vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61A2840412;
	Mon, 28 Dec 2026 18:40:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E639F43
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:40:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D82A860614
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:40:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mNe0U6ayngpr for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:40:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DE5C360601
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WVP4cOPp
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DE5C360601
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:40:31 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c5c110dab9so4665500e87.0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798483229; x=1799088029;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OIQeav0AFq2paddOBkcA3/FnErh9ZGcf5qBVGarRXuM=;
 b=WVP4cOPpSDopzt6TbV6vPoJqgdAwUT72L0fjPq6GLppr182z1qj5JGsG75GRQ2Twy5
 nRbxDdfMbNhXon2S/x8N0hNEf4g4cmgrE30NvCyviThWb/neftbMJ7KLxPuwvxWl2OIT
 ykP4kgBCl7iF3KDrJs9wB3A1cIf+3iE7oUVquNOSHcftl5H4QfCttT1wNqGl4tvMWcjc
 +FqwYkGUhzcJjMWu0NXoxwQY3o3ewWY6K4PrS/8VmDwmEPyWAGE6WsVXBUHb3h0G23Ll
 2HaFsEHBnYH2RBZiy395qNOOATi6ASFvrVPzOFwpI3qBkhiZY7SVtzdKad6Ad+5aJphZ
 3ArQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798483229; x=1799088029;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OIQeav0AFq2paddOBkcA3/FnErh9ZGcf5qBVGarRXuM=;
 b=d7m3MkUMUnqo6fLdlbCvE9TeWDZkdMOza2t8VEZeiqGo1Cm1SOQvTewdO3TcvMQyxA
 1yTeuKcBXx2pnB1O7Ke2I372pE9o3ekMkp9UEsgsXFFPqhy8pAf8q+ZNciQiTvxsss+M
 WuzLdTi1AKWDearWVGJhoJJnvYvumVMA+x/ixdtEcPm9aU8MrREuPWdoqUZ+NUzqB7PI
 C6EhXzFdXtbr44pQUzMfhMbE4rt/RkrepQlOpNd0d1far4Z+x1Rn4vQVCZVN2ytigDZs
 J0rxxFA9OMP+N9FncXKIYnUVZYBo6XFDB+4HJYAo8JblqL6S29nkXU39fnfwWzStDWyh
 TNpg==
X-Gm-Message-State: AB4q+uHo4HzdlMgj4WYAhKmCEyR/Bne1CMzjDa065Do9qf/3UjyRIOyp
 wCm9Dj0LBZ9rTDbGiGJ/q0V8GcdmRNxhS5zlNMSpjgRlOHfShIK053MJ/G4TMPHuus9q4Ydoron
 JSeLh3Dq73/J9/qEslJKcvrBr4uddYcE=
X-Gm-Gg: AZFdTZePH766vacx2+q0Q4BCTZ9Pb7AepVHviqRm0duBJjDL6IIb9h6euPGxEemOhXV
 djgLGieratUFlDE6Cy4cR2NTg1EwhcuSNY2DZGYxTn2FxEkew7MUSTpIsnZbHgdzdXYApeNunXc
 YNxF0g/XfNr3P2G6D5FuXV4HizrMuy64zXvs7Hrbf6EN3RSXnH9a+dFdN+16sSdjFOTyy9lc+J+
 EMoDWsID24+tcdVOXHP7IoSG7T9Gxa9YBviVmUhSEeqT7l3MlDdwswrolppBeHJaofXVIVpkZCb
 DnpqXjGfyDHumgvPHJcueWpNDnLk5E2djpgB0GNI4KcT4sFUluZZoqO1UuhwDCaTFBakUBwFN1V
 gw/YpqOORjnrfj8ab0C6URRzgHNmxB6F2rasEKNPANPUsVzsYWhnIg3PFYgaD4whlWCbz5Jiqk0
 jRWk/Ja9JwPAgoxazgxlB1/Jlo2he4QLGWyghs9mjmwxeKKA==
X-Received: by 2002:a05:6512:124d:b0:5c5:7edb:d51a with SMTP id
 2adb3069b0e04-5c5a3d2c839mr4211823e87.62.1798483229039; Mon, 28 Dec 2026
 10:40:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
 <20261207165435.1402468-4-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207165435.1402468-4-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 28 Dec 2026 15:40:17 -0300
X-Gm-Features: Aa3M54pmN8RzCqhtDqShEFqU14o-V8sjC0zeQomQ3pDZdro_elAVm-6nQ_j883c
Message-ID: <CAOMZO5Df0HkGGMQwq=hehqsBKtGFa45xSEP5BXz+U34beB96Qg@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] phy: dphy: Correct clk_pre parameter
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, michael@amarulasolutions.com, 
 linux-amarula@amarulasolutions.com, simon.holesch@bshg.com, 
 Liu Ying <victor.liu@nxp.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <narmstrong@baylibre.com>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Vinod Koul <vkoul@kernel.org>, 
 Jerome Forissier <jerome.forissier@arm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Tom Rini <trini@konsulko.com>, u-boot-amlogic@groups.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

On Mon, Dec 7, 2026 at 1:54=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

> --- a/drivers/phy/phy-core-mipi-dphy.c
> +++ b/drivers/phy/phy-core-mipi-dphy.c
> @@ -36,7 +36,7 @@ static int phy_mipi_dphy_calc_config(unsigned long pixe=
l_clock,
>
>         cfg->clk_miss =3D 0;
>         cfg->clk_post =3D 60000 + 52 * ui;
> -       cfg->clk_pre =3D 8000;
> +       cfg->clk_pre =3D 8;

Shouldn't phy_mipi_dphy_config_validate() be updated accordingly?

With this patch, the default configuration would fail validation.

Both the Meson and Rockchip PHY drivers call
phy_mipi_dphy_config_validate(), so the following change is also
needed to avoid regressions:

diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mipi-d=
phy.c
@@
- if (cfg->clk_pre < 8000)
+ if (cfg->clk_pre < 8)
return -EINVAL;
