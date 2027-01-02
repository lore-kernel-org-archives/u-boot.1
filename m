Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93DF606A683
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 13:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RpzD6t+Z;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=obZSgfI6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9194340687;
	Sat,  2 Jan 2027 13:02:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3xUf1h2_Hhx5; Sat,  2 Jan 2027 13:02:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DA07340680
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798894958;
	b=XTiMfcnjEq+XAq6ajYfSR3MxEMmWcVmLRMR7rXHPZbayXgDppEPhm05aXV4SKOgsFkSE
	 QPwYZTWvxSb/p5MtCOEfgtVh2Op8JFj5l1hEbtIkbvUlf6NSBz8FjGQX9XeGqVHEFY+qX
	 ++HwYiGUGfShIvxemMytKd41JAgGw5jgdICjDfCFBRYogt4gwWgVolpslxN/SWIzRHVUw
	 wqVpS0MiHFTWEUdSMlAOcHyBbMLPbFhhuW2M3fNHSajkYlcX47g3IzkKimNQiW5KfixhN
	 ozLzer9E37YsLUxhtGfnvQpA4kt3pfnedaQy/wFsR73h1ClWU63pgzO54IAMXtS7MaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798894958;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NceFPHeQOSMt8m/+7QoR8ZBgmqNfF7YLzkoRXOJEX1o=;
	b=G4dxM/4upqldiUhKjkkawQOsSsI/EJge6EWzRVNGvC67V2tpYtKrpuLBi3Fo3rdOH0PU
	 VtFgodhnP4Bt2my0z3sIlZQhwhoIKkndgFd/VUw2LH0Kzh1Sd6I3HswPDuHBroESRZqEU
	 lVdDiIbRLST2mT3PuikHPWQ1m8IUQiX8g/nCF5gquoxzsgP+3GqQtnSmteOGe0nRUW+n0
	 b6pjsYY/kiHn8XlfUV2i8wMsK0kW3ZVRKQkJVdVmReoxURof8q1Krf2iIDx+U/1swKjY5
	 NIgJLet6Vt2MkZOH8OFHUGbjEGeNFO6WaE3Sx+nS67ZZmuG2SgYo4vC8HnP2sgXIDag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798894958;
	bh=NceFPHeQOSMt8m/+7QoR8ZBgmqNfF7YLzkoRXOJEX1o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RpzD6t+Z7o3l9WBvs0v4/ZeXVLFFJ0WgKJf6X2bTz7rtDFRji6VzsuTLavjIhRX65
	 YCKzn2UFwXYeY56fka5WQTUsgI8P1WiU+FTYLQwqBge3gLoKfqp7H5H4qh3fSbvcpT
	 AwWwknmekPxs7FEVK5FrNQ1KPLSsrKO1elqsOdLDH5FmsdepEWbIRpq+FYNG13gakd
	 XS/tetIv1j9qxegkv38uhG2IwhL+NxGaFwkO5P0/ZlZIA8ghJEjMxMZjxOiMTPyjsy
	 ilvwskooroEq5KXL6QW8kMH8ePUuPdYV347jVjF0/U8Cjycc0Ex7fRWZZJIrprZzHl
	 FiD3ASrG2jreg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA07340680;
	Sat,  2 Jan 2027 13:02:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9447B2DC
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 13:02:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 86CCD605F8
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 13:02:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BaaHwcg7zMy3 for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 13:02:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 89DC8605F3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12a; helo=mail-yx1-xb12a.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=obZSgfI6
Received: from mail-yx1-xb12a.google.com (mail-yx1-xb12a.google.com
 [IPv6:2607:f8b0:4864:20::b12a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 89DC8605F3
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 13:02:34 +0000 (UTC)
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-681edb86d64so6641367d50.3
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 05:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798894954; x=1799499754;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NceFPHeQOSMt8m/+7QoR8ZBgmqNfF7YLzkoRXOJEX1o=;
 b=obZSgfI6MC+oFBXHR/LnSDhlzTSjNl+zPw5V9jv8Ncbh0CLUOH/OAw1yJn1kbgskx6
 uycjxMMOZdatjwt/w3Zn8FSuGNjuDunyIWzQn5t8cp3FIvGDIAXnWsHrRmm6w4yd1Xke
 5zKfvXXX9WZPIHppF1RMPre+05PosVbK0UOJ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798894954; x=1799499754;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NceFPHeQOSMt8m/+7QoR8ZBgmqNfF7YLzkoRXOJEX1o=;
 b=BJ5AjHz6Ys1LPi6ANOHXj96CwUyoKpExkCNtmzizcSdEdDronxcDKR6aqIdqte4B2k
 bnZzMuZFEyTJ1HXCsJa2YNYweVwMBHlduWBOY+RiWbMBYvw2dYMrs8y8meqr+CL9HQiE
 t+Zwsxc6Tr3/fL1TZctZOOzsnlU6ZYZ6eQF3r4xu24w9znSBzCkw0Ez6uPDjmvbqYz85
 4N5AOKP4moM2F3r7KYXlQ0hiMD2CD3yS13LqFwVR12Te+MES2+Skc8wp/m9qrLKP+Oij
 zFAg6SRV4LU1A+PCcZ3zuPKmxmyMDDYyFvgLVoKDmR3VoGJYoo4130dOd4G0Ejz58cn8
 3QoQ==
X-Gm-Message-State: AB4q+uFqp/6udMBd9LJga33dCpNy1BmN315I1MK5cGq8DPAaoIPH6ujr
 uzLilQpeSRC3xBrYMnacGzgvYPFpWU3En485xujuQVIwWQyYrk7HxtdC282Dk+kN7tyU11pf5pJ
 q5bnz4GDQK/0Gle4qGcTkCrzl7brdVePUS/cFXVSvdA==
X-Gm-Gg: AZFdTZcihz/m+tk5I4HPi/mIurAPXXXTz/DyI300aIBrLXpSZLmF/5+L1L8mReS918F
 hqs1DQCS+H03brzU112v/2Zl8nRwNs/RpLWYk1EAOYVu7xtFyfwnwEodj9NJ1o+8SfdFJ2JiVvR
 GUCiAVDoy2RQc87lG8ph2P3LdW6Tjylv4WgYqCxFqaBe/OciQZwZi/Gi2nnRaUMVIQ7lAPipaqA
 ttxuSXk+JzTK57T5OBT7Lo1bta6wgdkhxPsDluE/G5yK46BGiDeTxZNT1N7NgKjvKp+qNs1qRRW
 I9Be8AIKqXqwJb0Tb79rv2jHFj34FGf70w4dX3f0Aosyv+eRUjB4A8KW/0/oAxQmtfX17aOa1CF
 CODLRbivLYSR/NAUOBkGewhz8u4WqZpRLyTBflq8fZ62e1VvgkvT9AoRzfTTcDol36VQBnmwjz1
 ozus4PKVRBpHI8
X-Received: by 2002:a05:690e:4892:10b0:681:d7f4:124 with SMTP id
 956f58d0204a3-6820eb856d9mr7013889d50.98.1798894954022; Sat, 02 Jan 2027
 05:02:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
 <20261229201006.465386-6-dario.binacchi@amarulasolutions.com>
 <CAOMZO5AJuVDQxvxcJuYHfrF20yLJ7D8PHdLNb88jjxuW4XpW_Q@mail.gmail.com>
In-Reply-To: <CAOMZO5AJuVDQxvxcJuYHfrF20yLJ7D8PHdLNb88jjxuW4XpW_Q@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Sat, 2 Jan 2027 14:02:23 +0100
X-Gm-Features: Aa3M54pjt4p-u_2gu5W0euaEEDUEjQz44bFeAmWZgjHze5OHXa0AfDXx6znnMTE
Message-ID: <CABGWkvqysdOZcVA3RFx4rP5KvUd8bhyasOAFD=H9QCarcdso=A@mail.gmail.com>
Subject: Re: [PATCH v5 5/7] clk: imx8mn: register the main_axi, noc and gic
 clocks as critical
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Wed, Dec 30, 2026 at 8:33=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> Hi Dario,
>
> Thanks for checking the SPL size impact. An increase of 368 bytes
> seems reasonable.
>
> On Tue, Dec 29, 2026 at 5:10=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
>
> > +static const char * const imx8mn_main_axi_sels[] =3D {"osc_24m", "sys_=
pll2_333m", "sys_pll1_800m",
> > +                                                   "sys_pll2_250m", "s=
ys_pll2_1000m",
> > +                                                   "audio_pll1_out", "=
video_pll_out",
> > +                                                   "sys_pll1_100m", };
> > +
>
> Does the i.MX8MN initialization code guarantee that main_axi, noc
> and gic select parents that are registered by the clock driver?

clock_init() selects sys_pll3_out for noc and sys_pll2_100m for gic.
main_axi is left as the ROM sets it, on sys_pll2_333m on my board.
The three parents are registered in SPL too.

>
> I am particularly interested in SPL, since video_pll_out will not
> be registered there.

Nothing selects video_pll_out for these clocks. If a parent were not
registered, clk_register() would print an error and bind the clock
without a parent, as it already does for nand_usdhc_bus.

Thanks and regards,
Dario

>
> Thanks



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
