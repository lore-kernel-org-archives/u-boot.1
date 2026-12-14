Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1B9606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 00:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F52ECT5x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkrC2e/O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7B1F40B9F;
	Mon, 14 Dec 2026 00:17:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gHKcSSwtaD_L; Mon, 14 Dec 2026 00:17:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CD9CC40AFC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797207464;
	b=YcHuG2EGrBfHa5ZYj3rxueUbmh/bJTg+rG63uWewFdTGT5GhrpFtp17u9FLIOsHcO7mJ
	 nHhDGpP//ag31b8xY2SNAixfYG9cEUmX3uhS0zGtHuDbDnj222GGUUvk04Kcm2UN69Njl
	 7DGPvS58C8gbjv0RZ+Ti4WvwTzi1dq2iE3sNHQiNBrKqLT9Yvv4Ywe+IZtzr5U9YzDqyH
	 HY19lp0VZqWJX5l055zcW7Lg2eY8leCV1/ej0Vxh1eWawHsD6Hr5/27yKcYuSeJXG8sSt
	 t7MvLXRrM3dIzU41ML2FpHZMNQHHCNP2TFi33mlNHRnu+S1e+wrPIn+pV36OmseC33A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/cc/Zkij7YMhDdx+tYGOuBaY2+2EnQCVn5lFzzq1xZ4=;
	b=K1StyqZ6O6l9jnqgC9g7I708call3l/JXk3dYJ0hwa1B1ODpFX/em/FPyYm9qAiZu2Ru
	 AkoBppKCc5950N7JcS9oFEmQXVsCkTh2zjocOJqjKICV2RZs5lC9enbhMk4PVrtihlvaQ
	 uyLgnCIlzEMXsQZbDdtoHULWX5wtC2xRE1wXBduv8ibr9o4K49nCOspsaiRhiZui/9xT+
	 tmB/VDxU4uokIapeD1q9auSlnWPXoOEpR77vR0vXLgE8SF5L8ALrQ+JuGpXEqbr3R6Pgl
	 6ermsg4sS7nX+N9EUkqV4a6Wnld+5ZtHEw44TzcREgs3dz1s29XRn1gs7WEDrZV1xqA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797207464;
	bh=/cc/Zkij7YMhDdx+tYGOuBaY2+2EnQCVn5lFzzq1xZ4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F52ECT5xfgxqTS4zrlE1YIYbcgSNOyVvj+9ZUjOPALgLggUz1Ni8a75qqqeEYAZmd
	 MyHD2rOsYAI8Rijwn9qdqhLPHV95kw2tKVWEW5hLYdbrP9j3gYq9iY389Syb0MX1Vg
	 mapaAol5VqPnWeLQUTGgQsRLncW5p9VQgVI93BT7cMqee7wxGj3z1RtKv0Ey8+2B2K
	 IpsT2K3WpQDr79oFg2CzpNWrIitC3yC6YMWQFvryGL6kL1kvZ80N0k2VCNGlIIcF5h
	 HFcTVLsCJlCmZxISrbzt58f8yD+Yv2xsbDW/ejVVaFLSdOFLo7VzWlXKsbnahL6Q+a
	 vf8rErSJTeXhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD9CC40AFC;
	Mon, 14 Dec 2026 00:17:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C35C3364
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:17:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B7A0E80E45
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:17:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2iRBNglwAKmn for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 00:17:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9E9480D8A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kkrC2e/O
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A9E9480D8A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:17:40 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-843cf077f10so3698224a34.1
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797207459; x=1797812259;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/cc/Zkij7YMhDdx+tYGOuBaY2+2EnQCVn5lFzzq1xZ4=;
 b=kkrC2e/O1v/rzJ8S/lJfOoiDYSaneE//m6oi03r2CIzR0WwsI0fcU3Rk9BA65DvCsr
 HVZbfeEn66gsys+hcazzdesY/lpyTJLN8XTkE5seQx5XvtqsQUfP9mFBvgj92Qvdcu4M
 5Da74UXzJJtz+ckwSBUani2TsFQXJzPOkakIFl3jZlUFChHZmVyK+wbNiOmJ8XHH+EG+
 CrcjKurB+CAmwP+x+n2sMN3xCxT+pyw+8VkezhurK0L5JxGV7T9d8up7I4ITDcE9WUJ5
 ioo5CmjkCXI2iOSPpk1sJELgF90J1j7bAS6bTrNGoXT9vCZYY7N0lF/LGog3rHQCdge3
 IBmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797207459; x=1797812259;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/cc/Zkij7YMhDdx+tYGOuBaY2+2EnQCVn5lFzzq1xZ4=;
 b=iOaNjC1I6nC9nCsV8ZWzDkJKNm7fV8ZZX9U5BKuTKgmTk+QDVBkL1kHACKuP8Krnxs
 CcNPeb1j97SO/gAi5wAG8RgVyQIWztSGbNdT8ALImGd38Z04XgS4YniTf1mzqCLw8Bxi
 k7T8iRnfi3iDcT1mLdXp6BO8QpcBotcO4KbSSl+ENncFXPhv9fCqtJJnfpSorN+W8baU
 cCcw6Ol3kEvomFveNVl+bi21zQVtVIMmmMuWSKSLTBeKRsHsKLutusMy6i1CNZYMTUHN
 8+3Sxw1WbNapvEipymRYRqx65eH3Hzmg5tejYPgLdw6fPPEYJORN5xjqOmnMP87piN9C
 9WWg==
X-Gm-Message-State: APuU4Z/Qugn+O6lwzFb8/BbAvyh4m5tl0FotjDCsw8lrSKaWiOVXGjBT
 H6f0WzpnCmI5Rv4pT/3yzkXW6ITBCKk5BVJ341zLGeDUajhv7SonYRw3ShQr923foLsYyI3wAcP
 BUI42xlrNJSFi4HNT0ASluf6HFxuOptA=
X-Gm-Gg: AZFdTZeUnmn62YS+akoVIXHtmgcciDOl1p7CIzmSWECBY93Iw2epRVGjSB5zYh2KPbl
 C6j6CLE4wfsw1f6WG/sBlf2HMhKX8ZxNPUNzhwZFVhWF8ckRXiydoCmahH7c+Okw0Zygf2QW5n4
 DxGHcc2TIspdCo/K9Pfp0YOuNlqaVaF8kEHLtI6ssQmF4a0g5SIlZDwnViaiyihjDVnlLpVn23f
 3oyMyz75T8yMMiBvDK4Z+3Xo8z5TqsaNZH6pfrRjN7obLF/qrnmDbiG/OHuedQges1Tj9aqDQka
 O2mmbv/fdVNxz7+nUZ0y9JTSLc5Bz+La/cSBTc9horBigY1Vbmga6CVX0bDHHUThD2KeMIQx9hJ
 3twiVzJ09ryAd3qFE98tk+HcBnyJcBCZsB97UoA==
X-Received: by 2002:a05:6820:c2c3:10b0:71c:6895:4a47 with SMTP id
 006d021491bc7-71c68955487mr2179058eaf.60.1797207459548; Sun, 13 Dec 2026
 16:17:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206091627.3296-1-briansune@gmail.com>
 <99d79090-9e85-436b-baa3-a52d5efeb0b5@mailbox.org>
 <CAN7C2SDfKTv9H2H8sJPPYjpWtSACMcdX5yUsXYC+qVYGoCyY5g@mail.gmail.com>
 <CAN7C2SBEfoohUO64J-ABtnpUp=2kCiDeuG=vwNuO0WQiLK760w@mail.gmail.com>
 <ebed1c71-2c07-4994-b59b-eaf2f4a837f3@mailbox.org>
In-Reply-To: <ebed1c71-2c07-4994-b59b-eaf2f4a837f3@mailbox.org>
From: Sune Brian <briansune@gmail.com>
Date: Mon, 14 Dec 2026 08:17:28 +0800
X-Gm-Features: Aa3M54qV60WvYaBSKATUzucWEYd5Ovt7o0VRyLUnewqLNThY30GHGqus8gjjebU
Message-ID: <CAN7C2SDs23pPFAHiAb7WGKrgFer15rQ=0HzcKHbLjHmOi_uhrg@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 7:21=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/13/26 3:47 AM, Sune Brian wrote:
> > On Sun, Dec 13, 2026 at 10:37=E2=80=AFAM Sune Brian <briansune@gmail.co=
m> wrote:
> >>
> >> On Sun, Dec 13, 2026 at 10:24=E2=80=AFAM Marek Vasut <marek.vasut@mail=
box.org> wrote:
> >>>
> >>> On 12/6/26 10:16 AM, Brian Sune wrote:
> >>>> Add onboard hub supplies, reset for CH334 variants.
> >>>>
> >>>> Suppies naming follow datasheet WCH CH334 [1].
> >>>>
> >>>> PID_L in datasheet only defines as "follow mode" and default is 0x91=
.
> >>>>
> >>>> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> >>>>
> >>>> Signed-off-by: Brian Sune <briansune@gmail.com>
> >>>> ---
> >>>>    common/usb_onboard_hub.c | 9 +++++++++
> >>>>    1 file changed, 9 insertions(+)
> >>>>
> >>>> diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
> >>>> index b94101be810..f397e0deb91 100644
> >>>> --- a/common/usb_onboard_hub.c
> >>>> +++ b/common/usb_onboard_hub.c
> >>>> @@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3_dat=
a =3D {
> >>>>        .supply_names =3D { "vdd-supply", "vdd2-supply" },
> >>>>    };
> >>>>
> >>>> +static const struct onboard_hub_data wch_ch334_data =3D {
> >>>> +     .reset_us =3D 14000,
> >>>> +     .num_supplies =3D 2,
> >>>> +     .supply_names =3D { "vdd33-supply", "v5-supply" },
> >>>> +};
> >>> Is there a matching YAML DT schema ?
> >>
> >
> > So far latest U-Boot only got:
> > ./dts/upstream/Bindings/usb/usb-hub.yaml
> >
> > There are no other onboard hub dts examples on the current YAML.
> > I think it is better to follow the old style and this hub is very
> > basic and does not have many fancy features.
> > Meanwhile the current YAML also only gives dummy examples on both USB
> > 2.0 and 3.0.
> How do you describe this hub in Linux DTs, so it would pass validation ?

I am sorry I don't familiar with validation.
The U-Boot would like require standard

hub@1 {
compatible =3D "usb1a86,8091";
reg =3D <1>;
reset-gpios =3D <&gpio0 0 GPIO_ACTIVE_LOW>;
v5-supply =3D <&hub_3v3_reg>;
vdd33-supply =3D <&hub_3v3_reg>;
};

On Linux it is similar:
On Linux the file : ./drivers/usb/misc/onboard_usb_dev.h

hub: hub@1 {
compatible =3D "usb1a86,8091";
reg =3D <1>;
reset-gpios =3D <&gpio0 0 GPIO_ACTIVE_LOW>;
v5-supply =3D <&hub_3v3_reg>;
vdd33-supply =3D <&hub_3v3_reg>;
};

So what you require here I am not too following.

Thanks
