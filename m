Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3071F606A6B9
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VWAzvsyw;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=n0DGoTYb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89DEB404FF;
	Tue, 29 Dec 2026 20:21:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9n0h11nzyRHM; Tue, 29 Dec 2026 20:21:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 87423404DC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575683;
	b=NIoz/GaK4o10tRXcbCAWNiFyFVpB0PR2KR/9bOuBmo1BznfgAf90Qhp9t0kWDhtbTFNx
	 jCQoek5k+tyuz15k4Ts7jghERPHcxJruR1vfXlwJSoEz+yJgZ/xCY8vT71enEGtA68vmh
	 ZbincAIN2m+iZRmZRXO/cBFixVd+QVztkR7MTPHkPxxks0ansO1M9wC+5nqZznMEe4G9T
	 LqYHnr93yiZApjDWx5PcSJktbrUqYSJB35p9Urc6OFVT5Hwtp+3KBxv7DKohgsixOxIYw
	 q/6i4DngAlYGzak0eWEpT3J3ZfOzLLCX9wc0a9rsVALa5cSRx6trjaCui3t94pPKfOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575683;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=X2WUiAkBHLISwUUJSDsx264VqFv0Zcvips29gDthA3A=;
	b=ZKXFIvcpTrQBq7xxnOBajLDvJ/qbo57CNXOZ7Y6Hsfc+dTi9nDT4V64KyBuf+R1Vx9h9
	 dQ/3fDYYR9WnM3Etzfw4fgM10cxQHqwdXYa2s2V7A4WslYZAQVly17xVi41zCHZlrReIG
	 uFqx70AFENdPANcu6gQV35CGKuqefi34homeXLW75qpQENlpv4uQAh9yoSAKB0LuYQwiR
	 ibtkZnd+a6+GkI1F0/cBpbRh18/XTFtNciLCRCpJ32ym9zXiX3Sjs1gQRnsuLfUfZYYbL
	 XFG63WRxa9ukXORZgNI7SRCQfsoc1if16iPDducti+2FHjPZ3c4xMFAz2/eschofDnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575683;
	bh=X2WUiAkBHLISwUUJSDsx264VqFv0Zcvips29gDthA3A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VWAzvsywv4h7jVhuEr62vhyuhCD93JNU+21C4SAXJ43tBPvTTx0PAbZG8maOc6EyN
	 1MXnlsAH8GOIAI8H95Dg9T9K/nvptioeeoW5F6rSm5fxmbgvOn2b8IgJEflDVZK0rB
	 lkReZwpY8G+ZXyCgcew5pQo+VOEIEH2KQpSOgLnr6siX9gOKEATCTRuVGxVCMXb5jt
	 pz6xbmQvhdRQUPVhS3t6gQPhD0iP5XGBZdVWmC7HLb2B2dyjaHvP2b5u7OIyQ+l3Ef
	 W7mM7Ua5NRxy8NzRNOzSb8W9gHM9nX+5urvgdW6uIH3v0HO/shOVZ3IC+3CnXX6AJz
	 K/Xs4/VaniKkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87423404DC;
	Tue, 29 Dec 2026 20:21:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 90C7B91C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:21:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 76A8C80B3D
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:21:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lSMIYpnWLvIt for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:21:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6DD40808AE
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112b; helo=mail-yw1-x112b.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=n0DGoTYb
Received: from mail-yw1-x112b.google.com (mail-yw1-x112b.google.com
 [IPv6:2607:f8b0:4864:20::112b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6DD40808AE
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:21:21 +0000 (UTC)
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b7ccbd5fb2so56426537b3.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575680; x=1799180480;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=X2WUiAkBHLISwUUJSDsx264VqFv0Zcvips29gDthA3A=;
 b=n0DGoTYb4lnALbiPFzE4ycKGCBiRI5afT4VYdynWF8bg2Je+cQJdAKhj+/jM3tW84m
 bmyn/yzL7W3s6JV/S+CPtn9fYGaN8EsXTRZC60Sl/HH+lX+UH9Zj19JuPiMN/66R3/NQ
 GZh/zBYohyYaXEP9mEtao6Y5aRrSnQTyUuJbE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575680; x=1799180480;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X2WUiAkBHLISwUUJSDsx264VqFv0Zcvips29gDthA3A=;
 b=C3bIID5NUM8nzmgVEpjwTe9bPc/t5ZfF/WdMFHYMuaiol2kmr1IjRvX360E3RiZw0s
 OgfY2v9iNmwK/tNoQg8hf8clfErgAhN8gxE3L7jovuq4XPbVczumJuF4I+7HwsqLFE4f
 urWaEUTJcx3cHz0Gw5gnYLmvOLHfyO2q+w2U3RJKiR571nkGxwR/anY095lOA5zd3Ox/
 /fspOeHI1R6QCOZrGKQTqyPeo06aHjsa7hsTKFBcrs6ebJp45yEZusUNr4oZ36E1XQCD
 ZE+UFdwebSdSIRlK6J/bM2Da4Rc/pVBIjiobrpENMV65m7sBy2BDSrWBXq51CW0k8lLB
 Pqfw==
X-Gm-Message-State: AB4q+uG53AYpQywzs86oMZ2wgnCES/8dgJszI8Dhn0CixgL24IkmkXGL
 /kaEgxkQcF4DgboRBjCU3siUMbgkgQZxqkEhVW0xSnSZllDmWze/yrCXNERe/ixRqPaoEGGrMac
 JEU/8YYHqsV6d6mIoYmrrKrHdi+tENCxZd+hQFZ6wFA==
X-Gm-Gg: AZFdTZfhynLXL88Re/LjgljKvzjjCVLEWrdnNppO3cnmGzfnSi2IaYx77dAvtmTNrnh
 BCNPEGsF3MvW6xzTtxUYTDoLqKE1EohS+QKsvD4Op4gNOOqPMv6asTscFQ1uYy/GmsrOFhEj918
 o9+d5ed8Ih4oeQXBTYTLP+iJmsdHV9Pp+tDHb5/ujhD/H4wF+IUp2goWglG6NtqciEmRDpujZ2J
 Le925MSUXS41FiY6mgt5fCfYmvfRnw9sFvDNC2FjlrAXx+wlcQiGa4rdYkKsWf9FIkFLr3doMeU
 dg0TkXomjBRDLWlYX8l5dpd1A9lUGeu3IAb+PmKfkYpytICzs9UwT2o7eK3qgEeqVPvZ6gmHS0X
 Y5yG12eaw9gsMItEthd4oOUG1zBllf77MuPsn7ivLdVfEiT4BpyhDjTkXsezZgyiqmCGLCbzNfF
 kKnD99K/oED+2n9PcwPAL37RypFR7nstKP
X-Received: by 2002:a05:690e:168e:b0:681:e799:8826 with SMTP id
 956f58d0204a3-6820ebd4001mr7508735d50.82.1798575680136; Tue, 29 Dec 2026
 12:21:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-4-dario.binacchi@amarulasolutions.com>
 <CAOMZO5C=BD7nRC-DT5=snqaeQMpimLL6NNe-a-k9ZwK8LvNLvQ@mail.gmail.com>
In-Reply-To: <CAOMZO5C=BD7nRC-DT5=snqaeQMpimLL6NNe-a-k9ZwK8LvNLvQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Tue, 29 Dec 2026 21:21:08 +0100
X-Gm-Features: Aa3M54pNmT4B6WPQPVkvdXcJMeH_ZJ8gjRrzpNXG1rZgNvKIeAFUFM6sXTvMU_c
Message-ID: <CABGWkvrWjy-k=i0DoVUTtCjeo+bKHLgV-jBMc1-puOTCDnjQHg@mail.gmail.com>
Subject: Re: [PATCH v4 3/6] clk: implement CLK_OPS_PARENT_ENABLE and
 CLK_SET_RATE_UNGATE
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Mon, Dec 28, 2026 at 7:25=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
> >
> > From: Michael Trimarchi <michael@amarulasolutions.com>
> >
> > In Linux, CLK_OPS_PARENT_ENABLE marks the clocks whose parents must be
> > running while they are reparented or their rate is changed, such as the
> > i.MX8M composite clocks, and CLK_SET_RATE_UNGATE the clocks which must
> > be enabled while their rate is changed.
> >
> > Support both flags in clk_set_rate() and clk_set_parent(), reading them
> > from the private clock like the other CCF flags.
> >
> > Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> > ---
> >
> > (no changes since v2)
> >
> > Changes in v2:
> > - Rebase on top of the parent enabling now done by clk_set_parent()
> > - Read the flags from the private clock
> > - Add CLK_SET_RATE_UNGATE support
> > - Treat an error pointer returned by clk_get_parent() as no parent
> > - Reword subject and commit message
> >
> >  drivers/clk/clk-uclass.c | 49 +++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 48 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
> > index c503f6733907..4f7830a5c9c8 100644
> > --- a/drivers/clk/clk-uclass.c
> > +++ b/drivers/clk/clk-uclass.c
> > @@ -598,7 +598,9 @@ static void clk_clean_rate_cache(struct clk *clk)
> >  ulong clk_set_rate(struct clk *clk, ulong rate)
> >  {
> >         const struct clk_ops *ops;
> > +       struct clk *pclk =3D NULL;
> >         struct clk *clkp;
> > +       ulong ret;
> >
> >         debug("%s(clk=3D%p, rate=3D%lu)\n", __func__, clk, rate);
> >         if (!clk_valid(clk))
> > @@ -625,13 +627,42 @@ ulong clk_set_rate(struct clk *clk, ulong rate)
> >         /* Clean up cached rates for us and all child clocks */
> >         clk_clean_rate_cache(clkp);
> >
> > -       return ops->set_rate(clk, rate);
> > +       if (clkp->flags & CLK_SET_RATE_UNGATE) {
> > +               ret =3D clk_enable(clk);
> > +               if (ret)
> > +                       return ret;
> > +       }
> > +
> > +       if (clkp->flags & CLK_OPS_PARENT_ENABLE) {
> > +               pclk =3D clk_get_parent(clk);
> > +               if (IS_ERR(pclk))
> > +                       pclk =3D NULL;
> > +
> > +               if (pclk) {
> > +                       ret =3D clk_enable(pclk);
> > +                       if (ret)
> > +                               goto out;
> > +               }
> > +       }
> > +
> > +       ret =3D ops->set_rate(clk, rate);
> > +
> > +       if (pclk)
> > +               clk_disable(pclk);
> > +
> > +out:
> > +       if (clkp->flags & CLK_SET_RATE_UNGATE)
> > +               clk_disable(clk);
> > +
> > +       return ret;
> >  }
> >
> >  int clk_set_parent(struct clk *clk, struct clk *parent)
> >  {
> >         const struct clk_ops *ops;
> >         struct clk *old_parent =3D NULL;
> > +       struct clk *clkp;
> > +       bool parents_enable;
> >         int ret;
> >
> >         debug("%s(clk=3D%p, parent=3D%p)\n", __func__, clk, parent);
> > @@ -642,6 +673,9 @@ int clk_set_parent(struct clk *clk, struct clk *par=
ent)
> >         if (!ops->set_parent)
> >                 return -ENOSYS;
> >
> > +       clk_get_priv(clk, &clkp);
> > +       parents_enable =3D clkp->flags & CLK_OPS_PARENT_ENABLE;
>
> Is this safe for non-CCF clock providers?

Fixed in v5, the flag is now read only from a registered CCF clock.

>
> It would also be nice to have sandbox tests for
> CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_UNGATE, including the
> error paths.

v5 drops CLK_SET_RATE_UNGATE, no driver uses it. The test for
CLK_OPS_PARENT_ENABLE is not in v5, I will add it in the next
version.

>
>
> > +
> >         if (CONFIG_IS_ENABLED(CLK_CCF)) {
> >                 old_parent =3D clk_get_parent(clk);
> >                 if (IS_ERR(old_parent))
> > @@ -656,10 +690,23 @@ int clk_set_parent(struct clk *clk, struct clk *p=
arent)
> >                 }
> >         }
> >
> > +       /* Both the old and the new parent must be running while switch=
ing */
> > +       if (parents_enable) {
> > +               if (old_parent)
> > +                       clk_enable(old_parent);
> > +               clk_enable(parent);
>
> The return values from clk_enable() need to be checked here.
>
> If enabling either parent fails, we should not proceed with
> reparenting. Also, the cleanup path may end up disabling a clock
> for which we did not successfully acquire a reference.

Fixed in v5. The reparenting stops when a parent cannot be enabled,
and only the references that were taken are released.

Thanks and regards,
Dario

>
> This is similar to the reference counting issue addressed in the
> previous patch.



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
