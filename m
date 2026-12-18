Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FEF606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MZI8XGgk;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pJw7Wy5A
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA27C40CEF;
	Fri, 18 Dec 2026 09:32:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P3oeyt3Dp-7K; Fri, 18 Dec 2026 09:32:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 127FB40D45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797586359;
	b=tdtc4SeH3aeFUVQXQ9/n7zkgapqbGWssA9cnKBHhVUsC9foNFY6T3ad/KIij9v6qgc2O
	 og+TAMvH1HAWnWSu8F4J9HxRAXp6Rug3kpswUl19YhF0LOwUwgj6nDXCo+Yuxz8ymlGHz
	 E2Ak5pM2Ka+allzuJTibNxvAQW14J0a9HhNUXaNja6H/0JaQ0/9/kRWUx/8hnhVs4kUvx
	 zMT3ug7fzlZfxcoNNvCg9sZRQ1jYGzF/1usgrzIZRsTQZC7+Wi7S7zGjJ+zOt/Vrv02jz
	 tTJkIJEO5OcIM0pC7/RpgbnyScM6GMoGxLsXotammta+GVcEXC3STrixf9+dZ6CM+Dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797586359;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YoGJd3zugEfoL7hctkh8+x0I1cLftWEy6pVmgGz0Tt8=;
	b=UFZNd6c6hoN+v4SYWBz1YLPh9uvMm4E+yAPxtUyfgEYN8CnvtpSaqBmOpImtxtLkpiAX
	 sf4dAmRVLmu+G4qCmBLDIL56M5iDUR5vzAxeu6f7q/VjY2H7HgOW+3pxNM4CC6y7mx5jN
	 KSHOF/58nJS3cqiu9O7JHjZK5jvFC7WkreaXnCyC4JXKydps/D4Xq+o9NhWJHhi9Bo6mA
	 +MYmomiRfjIv/vXyk+mpqVDO5DBSmnowP/Mk9/LAWeZe2qeZnmez8nisic/FjywrxchmR
	 aoUTxIKkbN1bN6DkySw1X8kkug6aite8I1jUis7aliuRQSMFQtEZnWnynItsoTrewIg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797586359;
	bh=YoGJd3zugEfoL7hctkh8+x0I1cLftWEy6pVmgGz0Tt8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MZI8XGgkZoqMu4nGlZDk41xMz0errAcD7cG4eXqkybY4Y1dCjxpdme5Xf77Iz9srn
	 JY1oINv7RRG/Z++Xz/LOi92K+Y5tD1SwtCeCHX40innSjV44bi/ZxY9vY2/F+03Buv
	 tb0cvneY6eFTBs4yzHEOo2VFgcLzwSy9qlp0PMdWi3jRqxLTgOPoBTbbTVbjFArfpT
	 ghzubjOy/uvT7OJ70X9MUu505MPicz+CCcwHb8ozs93DzqYdxt8TV9oC4pvyyQwVQG
	 8coOh67jrHYtAf/yvA9VP2peD+05LmXhHZWMolhQ5xZSvcKERVCgg0W48FBMhuzUxY
	 Z7F3+GaAYZdiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 127FB40D45;
	Fri, 18 Dec 2026 09:32:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 390B1169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:32:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2AB7B82064
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:32:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XXnXQdanqFkD for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:32:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABA8D82053
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=pJw7Wy5A
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [IPv6:2a00:1450:4864:20::633])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ABA8D82053
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:32:35 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so279275766b.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797586354; x=1798191154;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YoGJd3zugEfoL7hctkh8+x0I1cLftWEy6pVmgGz0Tt8=;
 b=pJw7Wy5A3l7lwO3osP9yyl+MluOQogORleGqL7VV6zeuRTGbC635QNeV0fZBNq9Fvk
 cgWVn6hy0SRCKwyVkiGCgdaOgEqICPnxOcgWVz33Uw312L6gy9hjWL+7IlEutxdj0OdW
 krin6658YxHKdPDtwdTHDtdrMhh3m/qUDNYbf4cQEteGmFsSCGPFpLBR/W54UOyM/94f
 dcR97luN5H+LxKrO+A/hHFgv5wa8raWNWLZUxIVDFCJqc4USbQ/Jb0xbEBM5AxHp7pGF
 wzHChK8FObdbDq4ltcpXPjRg9ypMi3NUwRnAl8orI5qUn965CWc/OMcRA5cThb4saqny
 AIUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797586354; x=1798191154;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YoGJd3zugEfoL7hctkh8+x0I1cLftWEy6pVmgGz0Tt8=;
 b=nIXiRT7mPyV/iIQ0Q9HieUykkJuaM+tJojxInVZtZ/E6fVylLkKpyoEaAmNMdH0hR6
 I2V2JrUeUL9Rm5Qi1Qw5mwh0vii7F3jslaIWCfX9hNyawa6NdzDuJfcACZVfW/0YyvL0
 sAP56409/MOMXEGMXbCx3U3Cfm5YDpn4G6FAkWH1VitsBP7q/CdumB0Pqfpsi4E9ooEG
 0nvArhyC/5i/vuKiU9LWKVQioNis1wAGsvGmUqhZMraJpb2UU/eh05ECSwdDbG/P8R4l
 7Uf3yTCsP+CQVxaopmTwAZxv2dDZo8kLPwNe/yi84hp0C968VHVo0V2MAJERqNVQ8/gV
 kNbw==
X-Gm-Message-State: AB4q+uFRNgP4/uMNXH4A2QaekFypzuEyfq3W4sow3QOKyUiSBw6+v/re
 SH2jShxuvdifIdQ5aqBlSGPd2ZePIcwaI001BauesLDVt3i2k1c9VbYP6Ce4LeMOjYz8SBf/PLk
 W4oQfrZcCBp23WrLG4yPggFRcRDrRmw9jGsnKieG+oA==
X-Gm-Gg: AZFdTZfeVXJdvcDl9LwzfmiYePQKQHUvcx5p0lIYTBbJPD59Jwri5pd1G/hZRXXIt4+
 0+xXablrPoJCATEc3mD9d30Jt1vmDlQFKUw5029YDbn9HWSXgyjJC/p7cUZbhv4o9ocxXq7nfh4
 rNdOwdm6XVBwcfL3ETWd5plaZN4Iw6z/N7dvPq1cS7/K//o+NNyS5WbnZClyeV5mW+Wvp8orWfL
 GcvWUcwtWv+BAREPu081t0Kq31Wqthtu0C+/bmOffRB1KD3k99zUe/J5B9zHNxbePvhPxDYCQVi
 84gPwkyZtPcaxIX1trfjXxiLeQc7AJsPk4P/6CMhl1RHT9yYFgnhP+FoSuC1wkSVzQZqeht5hGz
 Vug0NY9peb4o7pZKhnyfg1cTF+pupN6NG4/gvKRk8oeRY2npq+UnPqUTQEDGq0ohHyQxcX3gBLs
 I12YGphvE1VG2Ky4k+GV3HFkhVUIZk1KIz5S3XdPylJTpl9zKN8fsus5zNQmeldkEZsHY91pAWk
 wGGiw==
X-Received: by 2002:a17:907:9482:b0:c52:590f:5919 with SMTP id
 a640c23a62f3a-c56a359fb00mr297781466b.13.1797586353699; Fri, 18 Dec 2026
 01:32:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-clk-dump-display-error-v1-0-b8e6df0e7247@baylibre.com>
 <20261216-clk-dump-display-error-v1-2-b8e6df0e7247@baylibre.com>
 <20261216145028.00e4f36621e55352@analog.com>
In-Reply-To: <20261216145028.00e4f36621e55352@analog.com>
From: Julien Stephan <jstephan@baylibre.com>
Date: Fri, 18 Dec 2026 10:32:55 +0100
X-Gm-Features: Aa3M54rR7W_QLAWKy9h3b7ddIWyhsuImqudfZyGStME_sv7sO0sLKBIatIrUTy0
Message-ID: <CAEHHSvZMGD_iwMU9vjv7zEL1-M-3Vj5xRrKphcVaS5iT8owASw@mail.gmail.com>
Subject: Re: [PATCH 2/2] cmd: clk: Print error codes from clk_get_rate() as
 signed in "clk dump"
To: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Qasim Ijaz <Qasim.Ijaz@analog.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le mer. 16 d=C3=A9c. 2026 =C3=A0 15:50, Nuno S=C3=A1 <nuno.sa@analog.com> a=
 =C3=A9crit :
>
> On Wed, 16 Dec 2026 15:41:30 +0100, Julien Stephan wrote:
> > clk_get_rate() returns either a rate in Hz or a negative error code
> > encoded in an ulong. "clk dump" prints the value with %lu, so an error
> > shows up as a huge bogus rate.
> >
> > This happens for instance with orphan clocks, i.e. clocks whose parent
> > has no provider, clk_get_parent_rate() returns -ENODEV, displayed as:
> >
> >   18446744073709551597         0        |-- <clk-name>
> >
> > Use IS_ERR_VALUE() to detect errors and print them as signed integers
> > instead:
> >
> >   -19                  0        |-- <clk-name>
> >
> > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> > ---
> >  cmd/clk.c | 6 +++++-
> >  1 file changed, 5 insertions(+), 1 deletion(-)
> >
> > diff --git a/cmd/clk.c b/cmd/clk.c
> > index 43be9294676..01be9e26b4a 100644
> > --- a/cmd/clk.c
> > +++ b/cmd/clk.c
> > @@ -9,6 +9,7 @@
> >  #include <dm/device.h>
> >  #include <dm/root.h>
> >  #include <linux/clk-provider.h>
> > +#include <linux/err.h>
> >
> >  static void show_clks(struct udevice *dev, int depth, int last_flag)
> >  {
> > @@ -25,7 +26,10 @@ static void show_clks(struct udevice *dev, int depth=
, int last_flag)
> >               depth++;
> >               rate =3D clk_get_rate(clkp);
> >
> > -             printf(" %-12lu  %8d        ", rate, clkp->enable_count);
> > +             if (IS_ERR_VALUE(rate))
> > +                     printf(" %-12ld  %8d        ", (long)rate, clkp->=
enable_count);
> > +             else
> > +                     printf(" %-12lu  %8d        ", rate, clkp->enable=
_count);
>
> IMHO, printing the error code is still odd. I would do it as linux and ha=
ve it
> as 0. So:
>
> rate =3D clk_get_rate(clkp);
> if (IS_ERR_VALUE(rate))
>         rate =3D 0;
>
> printf(...);
>
> - Nuno S=C3=A1

Hi Nuno,

Indeed, I was hesitating between 0 and the error code. IMHO, since clk
dump is mainly used for clock debugging, keeping the error code seems
more useful.
I can send a v2 switching to 0 if preferred. I'll wait a few days to
gather more feedback before sending v2.

Cheers
Julien

>
> >
> >               for (i =3D depth; i >=3D 0; i--) {
> >                       is_last =3D (last_flag >> i) & 1;
> >
> > --
> > 2.56.1
>
