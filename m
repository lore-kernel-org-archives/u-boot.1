Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394AD606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 15:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mEKaQrNB;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7HqEPhT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF93580981;
	Sun, 29 Nov 2026 15:58:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QqTGuYSqqJJH; Sun, 29 Nov 2026 15:58:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 513B180986
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795967917;
	b=bcsJuHA6LaBlMt0F471VDRei7w7veVes5cmD2ChGDigVFZNyu1dFEnJ0knDiEEwP+Ivx
	 ehau017lM1hjpZOVgI69snuykP7nqC97S78H9oTF+F+8bG1+WfRvkqN0O44HI2GGH8G1l
	 Tm3JBhWnkVHZMCcIwSb3JPHKobi9TxoYu1DDWGqfEkKWUHE1fMso62Vf6QUQmk2HoKmCy
	 JBn21vPz36MQwnYPZF3C+QeV0+V6tWLcjq76dIoQinml8lA7cy9JhW842CusHuoUQWORZ
	 y1WwH8YWPxTtkQmuc09YwXyKYkbykA2Nb+64OoMWav2mchaYaWsqTMwYyf76K+Y5eLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795967917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YuF7LsFibKPyq0msJNAmahQMwaWre5olQ4AUJXdBsd0=;
	b=Jf5JvFWTenmTKBLOP0wNx2G3AVtZ92DS9GTRuJ4SB+PPUEjQWrJ2cdKKDsbquYk6qFVr
	 X0I6EptT2GI7037nCTCcv3OVJVBIXL65H56ot0B3algEx67Ka2+Dp5KGgR9mWevn08buL
	 6DuCDgCZYiGOPxUFjmw+2rV5F0q5nOig4SYvw3G8rGw6T+wMt2zAD104yHkY2CUm4WTBG
	 bgMV93W9+WpOJLU6Wv2nEoTK1hkpKNZQs4VTPEMPBFtkGV22Sl8dGN7TOZKM5EkWXPbPz
	 wGB3SHHLAiN1vT+wO/9seP9XoJG1r6F0A/0Ef6GdM+AAJ1oKa8WZGrqezXGSqvse97w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7HqEPhT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795967917;
	bh=YuF7LsFibKPyq0msJNAmahQMwaWre5olQ4AUJXdBsd0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mEKaQrNB48eHgMqDTVKipkVWAZV6qLPvVBBP+BNAvUUCrq/IaqDXcZnz808z82Uvc
	 +3vh4e+EHhpsWwotG3pQUA3DHJJMiZeSHZw4zDBcjawZwQJXN98W0bP/78wF1PEixJ
	 cANofr7aLOecg87uTRw3Du18L6reA12BXRnY1v+qOPeqcN36e0R4uuWVx+IJza01GQ
	 zgmh+V0hrPwh3Qx+aX0PI+MdGQLIxfKKooEYLE6BSApGfqsi09yiFPPFIQ6AFUQdFD
	 IBtgGL2PP1qC1h4WeeS7r+9JNAu4HpbFRI9JWiLdJeu0RfUlR1J4XpkZVBG8v1OpcQ
	 pqgUuWSYv41Jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 513B180986;
	Sun, 29 Nov 2026 15:58:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 31DB13D9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 15:58:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2300F80986
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 15:58:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S-PlmKMtNgS4 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 15:58:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AFB8180981
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=N7HqEPhT
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AFB8180981
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 15:58:33 +0000 (UTC)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c5127c7abd5so1465373866b.3
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 07:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795967911; x=1796572711;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YuF7LsFibKPyq0msJNAmahQMwaWre5olQ4AUJXdBsd0=;
 b=N7HqEPhTY7AJtmCiVes/cfTZ0MJ+I52XMhxQ2PxLRemMivqWhS2BE0rY6SaW5I3csx
 xvRxkGsFXzRA/zgeayLWncbVMajvQyyw0KZZMqct6n0wssCS1t8DpdQHOqGGmzMLAD/W
 EYGHywOP+HNiRKcL3aojxcldgKJmRBPiPdivv+MaGlodBsPaez3aqEyobvsavAM9uNi0
 jWYo1HRtMOrcRKDNmGmUSGpOPDsNqzfqBC4FLt2E5I1Uapmh3f33uqNHoWNEEbra+V4e
 PAZgq4Rvbp+ntCS13AXo8phiuwrxVmdvNrP1A9U25FBsIeka0gMJ+ZCrYp/+u5BMq3Qk
 JOTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795967911; x=1796572711;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YuF7LsFibKPyq0msJNAmahQMwaWre5olQ4AUJXdBsd0=;
 b=WJpZBHbZthU5BG8UQ1GQOSxD4babXg3NY0yKN7AH+aYgP46P53o6ZsUg/1ccSe62UE
 o5JSRCfZLrY3VHA25OzUNqEi3UfjXI1gHAToPFLbvpD0eNJZuBPz2q2Cog2hc2TMx0Kp
 tmj33XJYamq2Yfn7CX7xsSyJKDuKwJpVIyvE1tgSayDtgoda+NKKkYJ3vtU0JW/W438E
 l+7yFSmLPJW5Urptnn/MdGS+tVktjdnvitf2FxedU/ywSUTGOCNV4DXSVi7WSaNR3cmE
 j/ZbBikY9B9cEYsdTZoCJ0WFhsU4Yhs/jzOZJGjhon6QG7kGJF2U9PCacOi9YZItvAys
 Nqag==
X-Gm-Message-State: APuU4Z85CzMPHeMk7wXg6X4Lu+u8oT4jewqNXiYdpoX+98ffj1HyOoFc
 MDyleWXQy69Ar2jJRCJIryeVkCWI6IPAMRwhRKZqreAvl4Y7OJHwK5XdH8EOnkRZzSfH1VrRJYC
 led68Q/g04rGaWxoaptC/ziMAO2zJAIA=
X-Gm-Gg: AZFdTZerFuDpfVMwnRXKeoGM8vszPJlOLNuqq/MLj3n72601FUAyegdzCONPnyhFGFe
 nOJGxpQ+lmEwkebvfvU3VEJmEXVFlKjqhsUDCj/SLpcdcqOTdgdKOGVN6IcADh9qc4EUXLRzzko
 2Rk+6iA86xjvKF1sj4MRScHnJbx8RoqaE265K034IBSIQ4gSxwjrufYbjrpvsxF+cgar1QRGPUr
 AbNkA2KeRsU8Pfl2uyMzFww+vKJZBjcmX5+makTTqgG98UdxkksN/6Z2R7/+Nrj9oF8Ckk2vvOj
 HbZ83+yaB643znmsZ8h4J+5tpPzpB4wOUwfaiBpZ3uj6c2aV628W73VQ/seLEuvcLrEv5MinFJE
 1PwHos/lVJ6hfuAkw6ZZ5R2NoFNOwrb9535Qb
X-Received: by 2002:a17:906:3588:b0:c41:6de7:7dee with SMTP id
 a640c23a62f3a-c513a3ab1a7mr1797612266b.7.1795967911212; Sun, 29 Nov 2026
 07:58:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-legacy-block-tpl-v2-1-e8afd56d6aa7@nura.eco>
In-Reply-To: <20261128-legacy-block-tpl-v2-1-e8afd56d6aa7@nura.eco>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 29 Nov 2026 16:58:19 +0100
X-Gm-Features: Aa3M54o3H8OXAy9Nju9-OvInos9iqAeoafKw5c9rt4jGitwUtKjx70s-Che3n50
Message-ID: <CAC928Hbq=JERu1zm0jvYfwOs9PiF-c0MNyY3Wnv3_T-6ptZAOg@mail.gmail.com>
Subject: Re: [PATCH v2] block: add legacy block support for XPL
To: Ferass El Hafidi <funderscore@nura.eco>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Alexey Charkov <alchark@flipper.net>,
 Casey Connolly <casey.connolly@linaro.org>,
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>,
 =?UTF-8?B?SsO2cmcgU29tbWVy?= <joerg@jo-so.de>, 
 Johan Jonker <jbx6244@gmail.com>, Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno sab 28 nov 2026 alle ore 21:52 Ferass El Hafidi ha scritto:
>
> Legacy block support is only selectable for SPL. However it is
> useful in TPL/VPL too, where the full block driver (with DM and whatnot)
> may not fit.
> Add a TPL_LEGACY_BLOCK kconfig option to enable legacy block support in
> TPL. Note that it is hidden in menuconfig (just like the SPL variant).
> Also do the same for VPL.
>
> Reviewed-by: Tom Rini <trini@konsulko.com>
> Signed-off-by: Ferass El Hafidi <funderscore@nura.eco>

Acked-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>

Thanks. Regards.
Massimo
