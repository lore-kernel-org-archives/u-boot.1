Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BE0606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PYw+5+22;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFrP9I1c
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC40680BB8;
	Thu, 31 Dec 2026 14:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vkAICLTFiwYX; Thu, 31 Dec 2026 14:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DD53480BD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798726228;
	b=j/io5ROfEDazDurnZNKQiBHw3rJS330JzUJ+pr0Jg1bAWj6lSEhnjQ6fpLfi86n6YMYY
	 GY1iE8ZYwJM3GWLQD/742qhtSAt7oeve21Zv0fj65eWfprO2SyDL3KJz1WVNAnG0/3K7e
	 TSILqpbel4SFJCZPH8Q3JlsWMUzk58eaTy5Q0wvG+mYgMy1E9Nzszz42LG8cxU3/M217L
	 fdzlxoO5LQcsqmfT30csvKilAhbzOfmk09haCmqqmZWSAYfjC49967ue8DsX0A/G49DhA
	 OQ+BaKfjzZ33V2qH+wQG8rHirjR8awj6GxcofdEzsOW0r/m5U2z6Ig/1JSWyM+1QsCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798726228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Nqfwl3ijJOkcGliF9pRjydleBHIzdNbhTJBnCS3x3NI=;
	b=mF0k6/4+lYpfftnu53LhtWRDm4RjPjrZIm3xIi8OOjAbc1ZdmMWoReR4aD8A28MibY51
	 mfF4qrtIYcEQEWeqQmO/DnrhAvLsToGWok2fHrIcpmYYT8rRWySc2jjYST22FE+e5tuaD
	 Yo7qLA8UIl2RE/wypIaS3T06rO1ro5oPlkcLwyNVfJ0Fxl0txmpO7ZWPg9Ts4ztNLO/vj
	 0lUljEgozYRMDswVwxvNQcXAYsi1HX684nffPWZQ43HDExO8zHpuLw4hhPlrUlhVuikso
	 3GbjbdNpyaAVuudSGPdqkPSub0iHyOn31DQBZTP4xn9NqmPAoU9LvgzH8VjNWuSliwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFrP9I1c;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798726228;
	bh=Nqfwl3ijJOkcGliF9pRjydleBHIzdNbhTJBnCS3x3NI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PYw+5+22XvSxC737EaI/yJyKa91/ATrrZG9Vg+f1Dx3NpSKn1YRmWaFfib8MvxS8U
	 A/hL67/F/3EuMcPEf8wfxnX8dkS4lpUKL+hvInvN4ub4c8MmLV5/vI61nbfSP+0oQV
	 bKr4hIqkDBH9rFmii13kIIfmMpwAuvp5225Fsa5nsRvSHX7FjcKeSrsjwGjlmemuGY
	 kJ+obnAFktuzNn9twjF6/w0DXpbbcBhkGgQeeua6vceSay819D0Qf4R17DudV81Csx
	 EGzj/SFZmB9iJCQQSqNJbFvAFZ+YjUcciiU+t3IeH7uMZL41DU+6tmcV16yYn49S2t
	 /ZaCfxzx9gP1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DD53480BD6;
	Thu, 31 Dec 2026 14:10:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B801DE2E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:10:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B56D280BD6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:10:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zS_V9oij2E89 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1DDA480BB8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12e; helo=mail-lf1-x12e.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=KFrP9I1c
Received: from mail-lf1-x12e.google.com (mail-lf1-x12e.google.com
 [IPv6:2a00:1450:4864:20::12e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1DDA480BB8
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:10:24 +0000 (UTC)
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-5c5c022939aso5597446e87.3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 06:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798726222; x=1799331022;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Nqfwl3ijJOkcGliF9pRjydleBHIzdNbhTJBnCS3x3NI=;
 b=KFrP9I1cZYqoSiJeMdzKncQflTMIxM0PbZ9L76R2iiW7YjnNGmXjNGdMpZFM0Doaun
 E35MuPyfXYHFhoctzTEyPVWBxme8n+o6AqCQPSf8CJbteNGGUuO74uC5ATHHi8y3Y+l6
 1oXU4eQKJu4UDlqhWF5Iw1YXae0JxEu3EEtXAzxxZ7y2G2L1g3HnMv8EHDTtzcf1OLF9
 j+rWIkz/ClIwYbCN23nwazYnTrMsp1hwJxcGINhv8C2iDf8iDEIvnZ4GAOtHq/YUd6np
 or4jfJDdwRrfxP/88xPgVBp5RaY+xxEeJmTys+UrjhAuYid3NjtADtPhkSBVCZhRhOxW
 U0Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798726222; x=1799331022;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Nqfwl3ijJOkcGliF9pRjydleBHIzdNbhTJBnCS3x3NI=;
 b=m+jsap1Dhz9Da2WHuV2mdFuYvdOD0IkA/ZfaBEzxx92neb06iTTgyDmOUK21kqe/ZM
 ez0ESsRXLqZ3JfA8RwLgQBIaICFE7Gx5j6Xa4blxUiSXJUxkRYw2sl2xYpbSvsRgTq1Z
 ECAIdEYh3oxb296sfFkkvMuTehifYAwG4nGwCm3NYeaeCFuXb8ZSvnCxMSU3JfZVG+xF
 grsVLTjy7a4WKfGRcZom2iQRPlVqHKpJDdk5rvccbAXABsNJzTVtxVMqWvkdFBv6m2cR
 j+FtZdqvzcKxycB8L1uC7gy4chwlbpvCEpQoHwcPBKhctmFVoVcjYpmHwI7kPswyNqF+
 XhSw==
X-Gm-Message-State: AB4q+uGyKaSRX+1iuJzAY07dBEYWDm2Y+uhzLA/ETNN75hnWp0n3U/ha
 3/XzlRwQHP3Aw/Xnd1kDETLmIvZyfpv7z+eLe/YHsEcZsZzbJ0hrTv6vXqf60tBeiRQVuhUtRVS
 SU6sbeJHyN2+MFmKKzHmi/9oXZZvg+1Q=
X-Gm-Gg: AZFdTZe/KUjKylV8LW57Ha8eWtCKB6duzN5UysiqazcBOONS+7KyczEp0dnYjPHPX8B
 niFtSubXiCDs9KlJ1R0PjsyuUhhVWL86Nf6SnhkMkBjnTJ3Dnfwsx+4G72wwDWARFcrg2jSJfAg
 SIvg0fH6iWlhqgy5rPAjI+leq3aBi6sNV5KuZdpm0Np2JKM/7hJMr501EgR1l/kYv0rg8fgv/xR
 GW6gSk8AGSW6UPKaZQB0LG7P3ho+wmx1OcyB6ldScYxZSkmXoKHxLSdm7XzR3pDBdkyzS34Ydtf
 01EoTBiMTq+1OWhrN8oWaba9d3SRBDjc9roufSp0oPPX3M/c3yVd3e87m7DnldOjA4yUqw9172b
 8SZLITC6Ec53Sh6TkEylfKREQCbrgN5fPaqPl84Ptcmwbad8ZC7XPr73BNlfBoVEmWLYJtuvrP8
 LvasdsZhAC3+a12WtRry+PKuTYV/a+i4gMprs+EyGwSuzpEC0=
X-Received: by 2002:a05:6512:6208:b0:5c5:1042:f306 with SMTP id
 2adb3069b0e04-5c5a3d2de58mr7250056e87.53.1798726222342; Thu, 31 Dec 2026
 06:10:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
 <20261229201219.465980-4-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261229201219.465980-4-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 31 Dec 2026 11:10:10 -0300
X-Gm-Features: Aa3M54o3lL4M5lI4RTXq6MvSVchFyUxw_bc_1vflZpLcdkDD2yHODLJsF5WIFWU
Message-ID: <CAOMZO5CsAizh93V=x-n8Myw-v9+K=yJRZigsBzgJCp8khKA+sA@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] phy: dphy: Correct clk_pre parameter
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, simon.holesch@bshg.com, 
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 5:12=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> From: Michael Trimarchi <michael@amarulasolutions.com>
>
> Upstream linux commit 9a8406ba1a9a29.
>
> The D-PHY specification (v1.2) explicitly mentions that the T-CLK-PRE
> parameter's unit is Unit Interval(UI) and the minimum value is 8.  Also,
> kernel doc of the 'clk_pre' member of struct phy_configure_opts_mipi_dphy
> mentions that it should be in UI.  However, the dphy core driver wrongly
> sets 'clk_pre' to 8000, which seems to hint that it's in picoseconds.
>
> So, let's fix the dphy core driver to correctly reflect the T-CLK-PRE
> parameter's minimum value according to the D-PHY specification.
>
> I'm assuming that all impacted custom drivers shall program values in
> TxByteClkHS cycles into hardware for the T-CLK-PRE parameter.  The D-PHY
> specification mentions that the frequency of TxByteClkHS is exactly 1/8
> the High-Speed(HS) bit rate(each HS bit consumes one UI).  So, relevant
> custom driver code is changed to program those values as
> DIV_ROUND_UP(cfg->clk_pre, BITS_PER_BYTE), then.
>
> Note that I've only tested the patch with RM67191 DSI panel on i.MX8mq EV=
K.
> Help is needed to test with other i.MX8mq, Meson and Rockchip platforms,
> as I don't have the hardwares.
>
> Tested-by: Liu Ying <victor.liu@nxp.com> # RM67191 DSI panel on i.MX8mq E=
VK
> Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>
> Reviewed-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-axg=
-mipi-dphy.c
> Tested-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-axg-m=
ipi-dphy.c
> Tested-by: Guido G=C3=BCnther <agx@sigxcpu.org> # Librem 5 (imx8mq) with =
it's rather picky panel
> Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> Signed-off-by: Liu Ying <victor.liu@nxp.com>
> Link: https://lore.kernel.org/r/20220124024007.1465018-1-victor.liu@nxp.c=
om
> Signed-off-by: Vinod Koul <vkoul@kernel.org>
> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> ---
>
> Changes in v5:
> - Update phy_mipi_dphy_config_validate() as the Linux commit does

Reviewed-by: Fabio Estevam <festevam@gmail.com>
