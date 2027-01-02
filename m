Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E712A606A685
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 13:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tdEt6jUS;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fzTNJbMF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6031540682;
	Sat,  2 Jan 2027 13:00:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EAVMDW4Urll6; Sat,  2 Jan 2027 13:00:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A7F4F40656
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798894815;
	b=KO22nRL4e6MagEb6h3HXTrLMDtXtgX9GzwqDzwBCf6nD9zosEosZd/Cw0nmY3yXq47yV
	 e/Yl7IFGYgAQgGuqf9dFyBFKgqVti8jM02OFFxztCbsD0kmyY3SxaVGWO9zsNmyoNjyRu
	 OOG+Avn2I+3TJBBaYMZC7zlisH6pGAiryC1GEDK+3XODik/20f/rJv6tAeB1/11Nr33Ke
	 MfRnH4QANw6wQQ3h2ElZqXaFovduAkvMfO/0fFj2ay0JeDoqQLujdeA5MmtleQZ++4rgg
	 BLBgxcRq1GFW1JcopCARQsQHX3BHtZLiAmzhHkOpnJgKPcTt4ixE9hkLaP7U+bQZbtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798894815;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wT2QnT31NmhSjbYu343tv7M0hnluvG9z6ZmomAom5n0=;
	b=RtajeEZZn81y5qGukh2pTU8J9hJ56ogVYcRrn1C9oawf4yPggw6wIVl5IpH648L9Ftrs
	 SZ93duXsLofn1PjIA3zWHUAkmnQKVVMbA87ZGAxFuK+X6/NEJxZirNSqjvu8yIWsE0NhV
	 ItFPVDOyuh+2qhfYcbcglkxNJEWeQQI67o+URaPkWHbeeZHbM8BRV497t2ivki8hSgpiv
	 5R3ID44A+3xb/R/u69LyopIiH+WnwmutKUplnCD2pzHsrdRGFw3oh4N2eVfd2Xc/OkbGs
	 nPGQuT+OihL0VVxJfWH9yOYIJCH1V4xSlHti4PyZcnP+BmE4o+0hAJax+J2JyxZcfMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798894815;
	bh=wT2QnT31NmhSjbYu343tv7M0hnluvG9z6ZmomAom5n0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tdEt6jUSLnVf/FiFbj7x0+2ijUfISFoTXqNtRafByg6RQV1mAhafUgABDrd9zRxB+
	 mmpamqTBv3NCshOvoaYHPWnnuHrudMGTXfaB1mhAPO28wi3kUA9Z0EgRpS/M96YBBd
	 FSKRN+n0wVJPyXi+eEirRE0jGlpkf5E+PGJ3hivkvsh0+I2cORWjkvGwqcHEjgOVXx
	 0GGCPjt/T+P/Y/QQvi+gs1FbzOq0Oojdyd8PLZ7qQq7riZSpBUKFDeQP9GIXymmQ6W
	 lGQiHhIorS8rZwXR5nSvQxqlcSLzgdExE7zVb3wrH5NXEJgmVaXYM+vwlHtQSyIQ03
	 1DA6WzM4MNlyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7F4F40656;
	Sat,  2 Jan 2027 13:00:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D43DE3D9
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 13:00:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D1CC680886
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 13:00:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UBM_lZTtCp3P for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 13:00:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CC07D80857
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1129; helo=mail-yw1-x1129.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=fzTNJbMF
Received: from mail-yw1-x1129.google.com (mail-yw1-x1129.google.com
 [IPv6:2607:f8b0:4864:20::1129])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CC07D80857
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 13:00:12 +0000 (UTC)
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b92a98d179so56802887b3.2
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 05:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798894811; x=1799499611;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wT2QnT31NmhSjbYu343tv7M0hnluvG9z6ZmomAom5n0=;
 b=fzTNJbMF+eVjzxuzCX0rBaWYRx9lv/r0y4Sy7ujLBxCEoT1ipjIx7iSAF3aH6KxwLU
 PwPmdnMDhkZ0PCaPI5Q/qW4eRp70izkzUp9a3tPJ43Lvf1tTi0aMWtWzn8hgmhdKa278
 cWmjjdvWxCUmE6eqs3pjYjLbT8tUya6c5TzFk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798894811; x=1799499611;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wT2QnT31NmhSjbYu343tv7M0hnluvG9z6ZmomAom5n0=;
 b=aTcKHLFkz3J2KkXKzcIqKaYocEkzjuOyhmDlP4+zA0u28zpegDcdAK+FwXnSaMPkuO
 8mtXSXxE+fQKcwhPRfO15hJ8oVwVZpyy67tLRn7Eqpm1YQq3lI3fLCqyhyvdS2ghHhdn
 aQ6LD4q3qMvIaOV0I4CWkJsxQWPWy3l8DKOXjRym0G7GfZU7YtH3eNB3gpcBI7raW5Km
 RA9y4t1nPIAl7ujwQmMYJNxgUmQ2fEtizuZc36bEoJMhC8JxkEFc/MWVlr/lhktD0B9W
 JHuBGAV4+16ePXRafXln28MHEd/cj8hxLlmOhd9UzsFbPpahWQnvsAWV/vx8tS8698dU
 XeBQ==
X-Gm-Message-State: AB4q+uGEejM07aT1qNqbQl9gQvNdYiLv/UK/cN8pJKbS991r7LbFvHKU
 MEmPx4ulm8Fkjqd0T+BhXOHSa95arq7Lg9vtwBj1tB6TNBhaiQ2hK2XnZmtAAMzy/F3F/8lIrwV
 HTmqoAwLTNWkRaECsD8Vb+U8qB5Khn7GTNwCLJKAfGg==
X-Gm-Gg: AZFdTZcvhR5WA3gMDsWRpyUzgaYZ0fMrlGrNZNRWn/WRPqIVl+mKqDDRIzhi+NBFN6u
 dDni4FRHFhgRxVPXE7RQfeYTEafLXtgBZsUMDlEWBpomHodwN3gSigNVge6uhfnEArW9s+WPN62
 29nZ0w59xy05rBrEuf+ZGQJg0iP3Jxd/OtwvwhmeyXwtmoPZaRV8LvatrqPSFYdcFK03CVuJjlV
 xFKZXIXShIkWTrx4cBWDiDV7Re0x9uJ7/xjMdq7YBOJea9thi7hzOhXknINhlCV43J+0z3pnZOc
 18ynl3Nup2YB413j9b0c2Y6QW8YNsTI3sm67DQt7vCwavg21lYUt/BwI4IUHShZCYAGopr9Fau1
 i5wdhAwX9s7brs5XZmhonzHseakXIBvg6CjhNd4HkkKJgscJfefgwrPRm7xyZlLYUrIT9ud7chQ
 TtxlwQXWwu47WE127WFHNjwAuXwqzCR2xxNg==
X-Received: by 2002:a05:690c:d82:b0:8b9:3ae8:fd3a with SMTP id
 00721157ae682-8b93ae90365mr60904287b3.26.1798894811194; Sat, 02 Jan 2027
 05:00:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
 <20261229201006.465386-5-dario.binacchi@amarulasolutions.com>
 <CAOMZO5DgHea0Esch9Oj+q4MwV7P+P=ikMeZJTWK+0eCn28vCHA@mail.gmail.com>
In-Reply-To: <CAOMZO5DgHea0Esch9Oj+q4MwV7P+P=ikMeZJTWK+0eCn28vCHA@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Sat, 2 Jan 2027 13:59:58 +0100
X-Gm-Features: Aa3M54pYArMBHFylZXC4O39D2rJUUCeOpjhsT9E7Fwr_4-SCizGsm1EzDJ3wYNg
Message-ID: <CABGWkvpyPJVS5Tc9R4j_cEN+evKTPBFTfQNLAzB08UCXRzJC8Q@mail.gmail.com>
Subject: Re: [PATCH v5 4/7] clk: implement CLK_OPS_PARENT_ENABLE
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Wed, Dec 30, 2026 at 8:30=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> On Tue, Dec 29, 2026 at 5:10=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
>
> > +       if (clkp->flags & CLK_OPS_PARENT_ENABLE) {
> > +               pclk =3D clk_get_parent(clk);
> > +               if (IS_ERR(pclk))
> > +                       pclk =3D NULL;
>
> Should we proceed with the rate change if we cannot resolve the
> parent of a clock marked with CLK_OPS_PARENT_ENABLE?

I think so. A clock with no parent has nothing to enable, and Linux
does the same in clk_change_rate().

>
> Also, the existing parent enable path in clk_set_parent() tolerates
> -ENOSYS, whereas the new temporary parent enable path does not.
> Is this intentional?

Yes. The flag is handled only for the clocks registered with the CCF,
where clk_enable() returns 0 for a clock with no enable operation, so
any error is a real failure there.

>
> For the sandbox tests in v6, could you please cover both rate
> changes and reparenting, including failures to enable the parents?

Sure.

>
> It would also be good to verify that the parents are enabled during
> the provider callback, in addition to checking that the reference
> counts are balanced after the operation.

Ok. The sandbox clock will fail in its set_parent and set_rate
callbacks if the parents are not enabled at that time.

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
