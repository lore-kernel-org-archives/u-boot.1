Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74944606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 02:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e3jksD6C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mS8wsnlQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E0AB40A4D;
	Sun, 13 Dec 2026 02:47:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eJFuTt_naWWp; Sun, 13 Dec 2026 02:47:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 38E0A40904
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797130078;
	b=MF/2RTXoc7xX9Wx9FSuji9ae1o5xL86WN18FpwFpOCe7H9gkBvUf69OVJ09hdxKhKNjB
	 de/joqFuD4Ob1wsQ6U84+bcrQikvTPcJCNLGhExCFrjNg/tetR+EiAVu9kBx6uMuYQnVG
	 KWuIFM5dtf141gvQMyMFcq5jxNtmyHCmJEKx3r1TPZd02XF4YABgwUu5Y2DE1yBfQmmKc
	 Uv/7Bp1vQVFAFA4XdomblcAR0AZ6oMqE8IySuzjFDngwQzCj9vGsbM32dZdnB2+5C+zcg
	 pCmnwzMNWALkBfG+Y8SDJZZ0UHCGbLZed6Ji0PvNfhyqckESpddlVy00zTorZm4GxHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797130078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=d+xz+13k1NmhGkziKcOWa9bhWHTdM4wk3ES2OBsim4I=;
	b=E4uzPQ1M/1jcJhwWbjKVqX9A1y6NqmPZWo5Rz8B9juV10lioyOfiNOEqn61oEVy6J7Zo
	 I1RR1eUxAeLIie2VV3QoF0Y8SzxgDo/wT02q9yIr8VRBGcRFUBbhRhe2gc4LZ3tvh+CGB
	 2FmEO8ugh/pezNQuezJyKA8Rc7cMIPMNX9Rt7rppbSZYy37arj4U7pJoDoCy9EfNm/jPH
	 +rKE3szIU3n0ON8wAMqQfVMtEY8Nki2wtrNdiixc7BBkcNwLhRGaC5eIVyuySp0i1j93c
	 kLYxbaHrwj1EwhTBdt6kJYRdFNsOopqpO8wPOWhjzLE1gq8YfZjJ4h1Vb/Vj3CmM40w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797130078;
	bh=d+xz+13k1NmhGkziKcOWa9bhWHTdM4wk3ES2OBsim4I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e3jksD6CNsYFW+UuopRHccOuomogfya3CYPWAo3KF8fFlUb13gVgnZ/HEHLYyYQYE
	 +cGx5R3mug0jCSf0Z/vQcjQ4t3Pj9ZovelFXE3djosoo7HLJIB1gRJB8UvfsFZum5w
	 +UGreReZK+z6x6le1APWHON/ZUojigw13r745ggtTe86TRVLh1vb5savBOeSFi1CHA
	 Zw5Cvu7j59nqif6DmHPgtX0OqErCNus2BreAnCzFpFiZ5PI02EkJqFqW0lX2T9usLj
	 8X+1miBhtThq0uBPNzRQ9JHoaUBaaV2q0eP/f1vVyRVeFSpmki6LmXZu3ilidgscK1
	 TvT0OaqXjSeFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 38E0A40904;
	Sun, 13 Dec 2026 02:47:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 59E07372
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:47:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 57FFE60607
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:47:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4wiUYhZwbfZ5 for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 02:47:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54BA0605FA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=mS8wsnlQ
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 54BA0605FA
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:47:55 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-86428dfb8a9so1314203a34.0
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 18:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797130074; x=1797734874;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=d+xz+13k1NmhGkziKcOWa9bhWHTdM4wk3ES2OBsim4I=;
 b=mS8wsnlQB2kbnO3PUoFEwI716VS5K12bkLL3ax82amu5qJVLNS5JfCPEk57BDqRp1v
 wGqoegA3AvSQ8lMcrvUxaqT0NwdvolVbKicv/aAwGfZtFbNLMWahRExUK7Ai+qo3NcWy
 GaOQH3RXvtGTS8Uu4BbWPutsG3s10TxBdecvlQVLw12kvj8kf8fa7/cUfaLlDDLg7FEW
 RkjCYDeNlbzi/5CeWLVaHzECTOFnfXpqbqo+jyZwR2ry6MHd8H/TW+55k845JSADQv1D
 tzZbQEuJjkvbkIIkWhgEe/Ej8JbvT3q/Z1HgTRsmYkhGLdx7nORlA0KGhXKxdkcHdVu5
 3Yrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797130074; x=1797734874;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d+xz+13k1NmhGkziKcOWa9bhWHTdM4wk3ES2OBsim4I=;
 b=g99ONSu2VG17v6LFdukQdc24KwIhO3HegYKo0DQuHoZ5oge80UnZ3LBh6DUZIaQpXF
 FpBqQcAgao44r8ZO1x0b6NvKAfdTSTBBX93LbXkCRUbbGvvFV6sj71OmipvdVLztH+jp
 09XAa2L8aic1RiFMdlV5PEgu9gxzBtpVKQkvhxjT8+J4c3IVrfLtGamevg+k2jPZVjM3
 eKbcrCnByE+8YHDsd4nCmLHZR0szVc3ZGFEMmxCV1khd+MQd9FBDAHxiK3+X85x0oJcm
 ypSkxnilPS+bzNX4cn99obz661PUekMzgyaJsY/RKop+jj65WNW7nU42WFE41mqxZcFP
 0Lxw==
X-Gm-Message-State: APuU4Z+M/ZsDZznDw/lABcoySTgkBs2NDish+kn+8rPA9s3A7cZwYvPU
 QalH+Adi5Fpsp2r0zW9DH/siOl84NpwhlQAsB82iLbCiqX1E5ysT+O7+wezG0RJS6+Ct8/bt6WE
 rz/LJGMbsb7Kh/+G7TkTqSM46zFCfJYg=
X-Gm-Gg: AZFdTZexozb4VqcLSUt6/UYAn8BFpXdYX2o4O/trrvORHziNRP7u6qjyTtpmOpb6CUq
 VPug3hgKXS0PonzSixi/asZw314yRky3US73eED8t0DMCokgpy7pnBNs8Km7xL78k5g9SActYw0
 srYE6zpo2+ZLvlZvz1RU47gASTSiZyzp9vT/U3fRLVqErNO0Bpn8ySFju16+Yu+/58avqFCs+Mn
 V4Yx8k6Juq4cTmrh0+kNAx62Yail11mL1DmeyaDvl7X/2m6hgBk8eVLmh5ZJLI40pp8X0w3wMCv
 1HfDXXchqL6qjeeZ5eKAL4XJ5RBTF0fsxNPFxJws9e37nKamMawTiGMkhvAY/jgsmcyXJI5ez/A
 lT86MnA6fPWCsDoAeDeAgLHvG6HB3v/nDCrYJ
X-Received: by 2002:a05:6830:3496:b0:863:afce:26ca with SMTP id
 46e09a7af769-86474e80b78mr3173294a34.1.1797130074298; Sat, 12 Dec 2026
 18:47:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206091627.3296-1-briansune@gmail.com>
 <99d79090-9e85-436b-baa3-a52d5efeb0b5@mailbox.org>
 <CAN7C2SDfKTv9H2H8sJPPYjpWtSACMcdX5yUsXYC+qVYGoCyY5g@mail.gmail.com>
In-Reply-To: <CAN7C2SDfKTv9H2H8sJPPYjpWtSACMcdX5yUsXYC+qVYGoCyY5g@mail.gmail.com>
From: Sune Brian <briansune@gmail.com>
Date: Sun, 13 Dec 2026 10:47:42 +0800
X-Gm-Features: Aa3M54oFOGp9HR1U_hB8M7qQRnlcPxHpzZHUA69qPwciD9TMCdJqSMRvcd0UqSk
Message-ID: <CAN7C2SBEfoohUO64J-ABtnpUp=2kCiDeuG=vwNuO0WQiLK760w@mail.gmail.com>
Subject: Re: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org, Marek Vasut <marek.vasut+usb@mailbox.org>,
 Tom Rini <trini@konsulko.com>, Fabrice Gasnier <fabrice.gasnier@foss.st.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Alexey Charkov <alchark@flipper.net>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 10:37=E2=80=AFAM Sune Brian <briansune@gmail.com> w=
rote:
>
> On Sun, Dec 13, 2026 at 10:24=E2=80=AFAM Marek Vasut <marek.vasut@mailbox=
.org> wrote:
> >
> > On 12/6/26 10:16 AM, Brian Sune wrote:
> > > Add onboard hub supplies, reset for CH334 variants.
> > >
> > > Suppies naming follow datasheet WCH CH334 [1].
> > >
> > > PID_L in datasheet only defines as "follow mode" and default is 0x91.
> > >
> > > [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> > >
> > > Signed-off-by: Brian Sune <briansune@gmail.com>
> > > ---
> > >   common/usb_onboard_hub.c | 9 +++++++++
> > >   1 file changed, 9 insertions(+)
> > >
> > > diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
> > > index b94101be810..f397e0deb91 100644
> > > --- a/common/usb_onboard_hub.c
> > > +++ b/common/usb_onboard_hub.c
> > > @@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3_data=
 =3D {
> > >       .supply_names =3D { "vdd-supply", "vdd2-supply" },
> > >   };
> > >
> > > +static const struct onboard_hub_data wch_ch334_data =3D {
> > > +     .reset_us =3D 14000,
> > > +     .num_supplies =3D 2,
> > > +     .supply_names =3D { "vdd33-supply", "v5-supply" },
> > > +};
> > Is there a matching YAML DT schema ?
>

So far latest U-Boot only got:
./dts/upstream/Bindings/usb/usb-hub.yaml

There are no other onboard hub dts examples on the current YAML.
I think it is better to follow the old style and this hub is very
basic and does not have many fancy features.
Meanwhile the current YAML also only gives dummy examples on both USB
2.0 and 3.0.

> Need yaml as well?
> I can also format a patch adding dts example on it.
> Split or join into one patch?
