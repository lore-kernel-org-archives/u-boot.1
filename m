Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D244606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dtTa4pFw;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=mIGt4iku
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29BBD80724;
	Tue, 29 Dec 2026 20:26:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XQmrjkTdJNWf; Tue, 29 Dec 2026 20:26:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7B71E80798
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575971;
	b=Rg4jk2/dfISxh/oQ6KeaS1MVTGbl6i9Vxy2r/0aBpAWxUYdE9kQLOthFoM0Bi1gOBRmD
	 Rn3I/AD3Ai67Rt2K2MEpSrCuC7fs8cXEsbLzGnwPu6rU4hpwe8T2GLSe9Zz6lihpalkox
	 DReNFFCylYqgPiT3r0J4YfO3iAlOwh7r66h9AxftMdZue3Op9bOcyQN32d79wi3nrxeGr
	 SguLkJ+grhgwExA45XPIgG/nScTNApBDeShh12WZKH1aK8MQPvhB7kE7RgAI0r5VpS+ND
	 0ThcEZsJXL6tOZS/uIPi7NbEeUekbWdhmAi/zhW17QWU8j9g9VAbydVk7Vs5GrWBqVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CoD0iP9kIa9dw3iC51iyi1Pllen8W7zdbvKlMUoGWLI=;
	b=NVUf+4e6YHMwcwroCUZaRs6R98jkvvB/OGj7Cj0HwFvofZ9TMRa8cYOwyeUMYe73AhQv
	 g1yPpoQ5lpxitlGD5+2Fe8ZSt/qCE6KJw7zQDFLIVuuZ2cAkZQOtO1Rz5urrv1p1TxPuG
	 tkpy5zWBtPze1cQvqxkqXaoHulygitFrtrHiAIManPuzn/IQVs0yNFxETc7hMGING/gJn
	 I4P5Tk0Xdunhxs7gx9MkqpVInnQxkpjBP8/Ha0ytNBm8Jd9F4zZKWIE87LIpfXTzjIVAW
	 MciEveAj/taPGEABLBUXVIoy8XFDQpggrHYLMvYtUCvcvSlSBt3Z7a1kd0cO9d809ag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575971;
	bh=CoD0iP9kIa9dw3iC51iyi1Pllen8W7zdbvKlMUoGWLI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dtTa4pFwZxBP1M4b8H8RraRf25OvWUzFgy/gkhYcTDHKgQ7AwN3JVPtpIuncIIK61
	 QFO5pQ/bMG8ZJlesgdgpRduxIgakGYDTX12Sgk8fNpEi0E9Y/nYDm0v9kdYwZzdspt
	 J60+ef9099iKVFBS7UtaNhwXn+xhKP4cDp5pFhqpuxKYMlBjodLGS42qQ1KETRuypl
	 VayK/Q2x3YDR+4QAFLaksF1mb6NyGKQcjeZo2mIUyY9PI7sBDikk2aZUmst7fPFImA
	 rtFfJqJvmbn/ugfpHV6MSTU/r7AyXBPDsU4cLng5E5laVJp160892K3pfXp8/XQ0pe
	 rhcUMz/GmT3+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B71E80798;
	Tue, 29 Dec 2026 20:26:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 24C9B91C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:26:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0BC5060629
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:26:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XDTk4u840jvw for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:26:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1F6BC605E4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b132; helo=mail-yx1-xb132.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=mIGt4iku
Received: from mail-yx1-xb132.google.com (mail-yx1-xb132.google.com
 [IPv6:2607:f8b0:4864:20::b132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1F6BC605E4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:26:08 +0000 (UTC)
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-68254bbaa18so1814642d50.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575968; x=1799180768;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CoD0iP9kIa9dw3iC51iyi1Pllen8W7zdbvKlMUoGWLI=;
 b=mIGt4ikuZh0n+8vM4w87sq6RoR0Tqhl+Og3jISY/xCkodRWf+C8sosxi0kvobx66YV
 FV1K0RW2ts2FMJ/gfj8WUubLT3dWGHHH/K+l07I7qqrkg+Pe2uxKTBQ29eLIViHMlHei
 XtVGVgCeAZzv5lHJY4o6XJeQIzayIYxkOJyvs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575968; x=1799180768;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CoD0iP9kIa9dw3iC51iyi1Pllen8W7zdbvKlMUoGWLI=;
 b=ONEi3QE5bbiEc/BebYQf0sRCp6hTC64EbuatXg0NJFEzO/O1ku60acUvbZtY3kizQl
 09ufoDrFFZEdW6YbRILjc6o8DTs0wo6061GQQz+6cuqCh8/PWQLx4UnvrNr5eldahdk5
 aFMHQ7z7RalYcvlQLWW8/KTU9tTLnbKhx/tYTlrSF5WH3OgGsN6YLmjVXcqRWC15ryMj
 muOOxNEkEzY3lbfPSi5YeYbmqcdwnm1bmov6ZoqadWkdyx/QQyFtGwitkp6cgp0CZBIY
 VsD5apXJI/96hXyyfeNhMO8biwDz92jr/XoNzh3NuiYKAer5d8/t6uAbPweRyu52K0eX
 YyUg==
X-Gm-Message-State: AB4q+uHtrVKK1dV1l/DE1C+qwon71nZX+C1IIChrR9mky71W2GOktKpA
 oHJC6lf1ABgOqB8l9w5YwA6pyzi8uNS9YsCKPMH4ulodPSxceoktAIV9PSQ7wJ8XSXVdxOM2O/+
 BkAwFh7ZfuDSn8Zo0XwBvtWvX2006nb9DCM/YqshXqg==
X-Gm-Gg: AZFdTZepuYqOR5LOURFACSteYJjvAUVvqqiOxnMK4zhSysCDfy2COEYmxSGvqJ2zw8w
 iJkwdgs2FRCD5zSsGYKJ40QmvQwwfaW3bZDpnKGH9aFvOT+PvZPWcbj/4PRZ/WEPK7lFQi4et69
 u0exs+aVgx6OAe5OPAhQNClSINvyoEKHCj2VpyddejcOhte1WQOyipj0XsBY+m+v+fvQeBN9X/n
 ZdczvGN3ULTdnJNSoHB3Javbb98BjNcxHrTCApyyRq58pKzxTE5XAJTk9Av7nDEH/uJWOaPl0Kn
 oVCbg9AcHqqA/VTJhtf6o6+aO/3MF++eMQz9xZy6NI5GcK388k3fudlguuuQp6znLvvAjmRCXjC
 82RbHbv3f2MHhaj/I5wqyy0xhtLUdEoumNKYmlmQjAvNfFrF45czxw/d3rmdScLAdcVffnTZkSu
 Augy4G5MUWGHM=
X-Received: by 2002:a05:690e:118a:b0:681:f070:abc1 with SMTP id
 956f58d0204a3-6820ebd2ffbmr8356576d50.102.1798575967841; Tue, 29 Dec 2026
 12:26:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165435.1402468-1-dario.binacchi@amarulasolutions.com>
 <20261207165435.1402468-4-dario.binacchi@amarulasolutions.com>
 <CAOMZO5Df0HkGGMQwq=hehqsBKtGFa45xSEP5BXz+U34beB96Qg@mail.gmail.com>
In-Reply-To: <CAOMZO5Df0HkGGMQwq=hehqsBKtGFa45xSEP5BXz+U34beB96Qg@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Tue, 29 Dec 2026 21:25:56 +0100
X-Gm-Features: Aa3M54rjAPmPj8J_DhFacYJuZTjW4VkHDVTEnMM8Ra_GidSC6myX6JmRQJOGtGs
Message-ID: <CABGWkvqn1b9m7P8XGfFf5Gc2Z_ZxD2Pxa+SKxMbgFivfKBLWfw@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] phy: dphy: Correct clk_pre parameter
To: Fabio Estevam <festevam@gmail.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Mon, Dec 28, 2026 at 7:40=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> Hi Dario,
>
> On Mon, Dec 7, 2026 at 1:54=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
>
> > --- a/drivers/phy/phy-core-mipi-dphy.c
> > +++ b/drivers/phy/phy-core-mipi-dphy.c
> > @@ -36,7 +36,7 @@ static int phy_mipi_dphy_calc_config(unsigned long pi=
xel_clock,
> >
> >         cfg->clk_miss =3D 0;
> >         cfg->clk_post =3D 60000 + 52 * ui;
> > -       cfg->clk_pre =3D 8000;
> > +       cfg->clk_pre =3D 8;
>
> Shouldn't phy_mipi_dphy_config_validate() be updated accordingly?
>
> With this patch, the default configuration would fail validation.
>
> Both the Meson and Rockchip PHY drivers call
> phy_mipi_dphy_config_validate(), so the following change is also
> needed to avoid regressions:
>
> diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mipi=
-dphy.c
> @@
> - if (cfg->clk_pre < 8000)
> + if (cfg->clk_pre < 8)
> return -EINVAL;

Yes, that hunk of the Linux commit got lost. Fixed in v5.

Thanks and regards,
Dario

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
