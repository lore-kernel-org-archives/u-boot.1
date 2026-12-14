Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E9A606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 01:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oAH3yN/R;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/EApVAU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 20C7E406C7;
	Mon, 14 Dec 2026 01:09:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cTBoka6058fz; Mon, 14 Dec 2026 01:09:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2A4A6406E0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797210563;
	b=LUtxHpk4HDz02jBSbaGXxEAxVok9DKpoIetPTs8zOk+1aOxbYRoCdPSakQkWKUcY/Q0q
	 o5C9gAeknWKAGJQFkQdmb2sJylEu0Tb/VUQdo52buH3VZgaDbdl1KOudnZVWym7lbT1DE
	 wRetxdca6kkNHsv0QV4406oF08twmtBQFmKjaVDwjx+/czDgxD129FcdT+3Cjv/YK0ZwB
	 Z2DI4QPA0x/k7aXUYT2WwCNZMp64gFc9uzNCRzM29HpP9oij1mkw0MiQNYavAxlv51Zsu
	 DlUhNfX1cEo9QCk9cAOtERhI98rMJXYnV+VpYxtcmtGfTn4NZ584piMon8WSq7997zQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797210563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EzFPCCpbt3RVH3u1ut7XepooPbiwC2tc9/MJXt2ilhU=;
	b=dbJLwGEu4yK/PSmW6JUf0WEBPLd9fihdD4/b98/tUWV05BGhcN+n+QAISnOjiHoxd/xK
	 AiQ6nI5Ca1xRHz03tOWbPFveyuroTJDy0aF9QSPPY7hAj37pFL+Hp2pdiL3syfEjnWQxG
	 JbINQMvcfpcyLn3avvQIv9oECiWpLFW0Cc9ZOskwbLD+/Woeqdn0SdZuHsLlPGY/ppWO7
	 1A9xCzNjLxArMXXx7Wt9MwQAYHyflLpc/FTKGrFWMofutlTKG+4BLMxBeumBflY8S796g
	 s/3AXJD2NBOf9DhNJ5ZBIikerRf1jybOadNJNBv/h4dhq9CmVca7hXFezSXpaJQ2d0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797210563;
	bh=EzFPCCpbt3RVH3u1ut7XepooPbiwC2tc9/MJXt2ilhU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oAH3yN/Rbs3m/U2v6iSKlT7Ur83PbXqBeLx+/qj4ho/4fYR6sLAbuuu+APLqLfGjp
	 4CKNySnsTstLFAvJQpawgAXI76edxHC/ZiXSNn7OPIzS9iI1PISHoiFqSayDZ58vjg
	 X2flNwJQ/rEIeqA5gNQd7pVsA7g17Yi3MOrLohPo2ZbkLCDo2QcKV8RwFCHYvW/ulr
	 uDQyLafheitKg31gcScDlz77HCW08e9WjAJmaoYQdww12EzDJ+KL50uCbcq3aqi1u5
	 zSBo3oJkT6MfBgJDzNuMRLx1qemJWjrt04xjYEXeEbV3ftjw2FQ2PEclQryZMhWvrR
	 8RFpcot/Zh5hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A4A6406E0;
	Mon, 14 Dec 2026 01:09:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 22384364
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 01:09:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1385980DB5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 01:09:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IjZLpzPp_rV6 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 01:09:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ECDEA80DA4
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=V/EApVAU
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ECDEA80DA4
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 01:09:20 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-85a5455bd3cso1765523a34.3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797210560; x=1797815360;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EzFPCCpbt3RVH3u1ut7XepooPbiwC2tc9/MJXt2ilhU=;
 b=V/EApVAUxa3+M+cJUa5OxpkSoErtahhKPbDfA4SNokTvhXU0ce1XNGknseuUIx8OBS
 hYlUsPyg5oWRQk8TDVsJhxyrHVh6qKFodq7B9tvb3Fl3TAP4v5rhdGUgtESHpDPTLrIp
 el+HXcWF1c2nyIhQxfXQP7C8v6EBS3DpSV2cciVhKKb9aEbjcGGJknQ0Kt8HmOwbgOGr
 3hlbywhyBXkBYCYtMDso3AR5CivF97PeaB+0k3oSaORDYAMtTv+JRn21LVUCbMDVBuDh
 dBJsIFrqQPjKiSQhwmP1A7ghvQCQnTnJ5rswqqEH61lAOKQ4I4vPtHTQDBi19v35zPwc
 En4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797210560; x=1797815360;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EzFPCCpbt3RVH3u1ut7XepooPbiwC2tc9/MJXt2ilhU=;
 b=Ufqgu4/yiUk0sb8fM/0BVgIly4Bt1RUlfWRURcoHvUMk0WNjj5bWL5tqJKP68yNeVV
 RNE7QUP9OhKBlI6z9ZQZvFD3cuGc20Flqv2WayI5LIfDY5nBOqx36rNFOCG1SksQvvYk
 d0Iv7MVFf4wFj4KwJjfmSGbXkM8ERvSLwMN4P49JNUDisFOFBSbtj03W6gaCDoom3gg1
 RpmAVHKG36R2Qi82kZ9fB38FTtx1UEcQmqLcyyEPBBTv2F+okHfi7UgdOtmo4L+A3KC0
 byJgKAPthRhNKPsL4uuBhMpXDGaTFwdAuTqQ0kye7oXTTxZz1qCJrKc0EPZ+aN3fTI2/
 z6WA==
X-Gm-Message-State: AB4q+uFsp9AMp84wiXC87EjgB4w4AlzDc2zJ9gtUJ1WUlySCR9sRMQYX
 3/YHSldLIkVkryG1eCd4GyEgZfaCzWscbGA2m1eVWnFfAGXqOS/da/xv8mVpVgOaZ4huXcxPBru
 bcSUwT9czcodq8L0JL1jA+kt3vsDBBng=
X-Gm-Gg: AZFdTZeFR/ycFofnSY8AQ9/ENvmH4jbYvlyVdHZGw3wuI6PSCJLfKYWOrGrxg0US5LQ
 ntiJMr+omltrQTztO6VdAo48VMFx7A/4+CU1JquoyDSfVjZLmoVvXZwKAeTIkjrMk2+CMNujjCe
 fQOUsmw8B2cej1BQ8oozXv162VPuc4EouCM4LbPdC4+Nk1LjniuSBZe35yzzdQ+7daFoYOUo0DF
 UsdDIBrqLicpZUIbMkJ9Mn5FW1jjFeJblfLINRnDsHw3z7Zn+LuhP3ondft5zjWWyaYfXwf94NC
 5tUgqI916S77ge/VxqpN/zDCKx/fTMb77j1G0Ab44am7Q9kmarRQ5ql+mhj4XIGRLa2yGuxmMrV
 qzXFbSzq4xYzO+qVPeF6Xdl4hbkYDSdoea25B0A==
X-Received: by 2002:a05:6830:44a7:b0:862:c685:84b9 with SMTP id
 46e09a7af769-8647500547dmr5707829a34.10.1797210559786; Sun, 13 Dec 2026
 17:09:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206091627.3296-1-briansune@gmail.com>
 <99d79090-9e85-436b-baa3-a52d5efeb0b5@mailbox.org>
 <CAN7C2SDfKTv9H2H8sJPPYjpWtSACMcdX5yUsXYC+qVYGoCyY5g@mail.gmail.com>
 <CAN7C2SBEfoohUO64J-ABtnpUp=2kCiDeuG=vwNuO0WQiLK760w@mail.gmail.com>
 <ebed1c71-2c07-4994-b59b-eaf2f4a837f3@mailbox.org>
 <CAN7C2SDs23pPFAHiAb7WGKrgFer15rQ=0HzcKHbLjHmOi_uhrg@mail.gmail.com>
 <CAN7C2SC+qSs+ug=9bU3xgHvXyVRewBXA_=d9+yhf1JDj84HnJw@mail.gmail.com>
In-Reply-To: <CAN7C2SC+qSs+ug=9bU3xgHvXyVRewBXA_=d9+yhf1JDj84HnJw@mail.gmail.com>
From: Sune Brian <briansune@gmail.com>
Date: Mon, 14 Dec 2026 09:09:08 +0800
X-Gm-Features: Aa3M54pEiuBFWL_dal0xPgE9ReWTcSAvl--czdVu72AN-VYuSX5X05a_pthm-BI
Message-ID: <CAN7C2SBeNu+1qEKwgL2js_7kigL4vJSb1bHW+Y8TD2eVSUb4vw@mail.gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 8:29=E2=80=AFAM Sune Brian <briansune@gmail.com> wr=
ote:
>
> On Mon, Dec 14, 2026 at 8:17=E2=80=AFAM Sune Brian <briansune@gmail.com> =
wrote:
> >
> > On Mon, Dec 14, 2026 at 7:21=E2=80=AFAM Marek Vasut <marek.vasut@mailbo=
x.org> wrote:
> > >
> > > On 12/13/26 3:47 AM, Sune Brian wrote:
> > > > On Sun, Dec 13, 2026 at 10:37=E2=80=AFAM Sune Brian <briansune@gmai=
l.com> wrote:
> > > >>
> > > >> On Sun, Dec 13, 2026 at 10:24=E2=80=AFAM Marek Vasut <marek.vasut@=
mailbox.org> wrote:
> > > >>>
> > > >>> On 12/6/26 10:16 AM, Brian Sune wrote:
> > > >>>> Add onboard hub supplies, reset for CH334 variants.
> > > >>>>
> > > >>>> Suppies naming follow datasheet WCH CH334 [1].
> > > >>>>
> > > >>>> PID_L in datasheet only defines as "follow mode" and default is =
0x91.
> > > >>>>
> > > >>>> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> > > >>>>
> > > >>>> Signed-off-by: Brian Sune <briansune@gmail.com>
> > > >>>> ---
> > > >>>>    common/usb_onboard_hub.c | 9 +++++++++
> > > >>>>    1 file changed, 9 insertions(+)
> > > >>>>
> > > >>>> diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
> > > >>>> index b94101be810..f397e0deb91 100644
> > > >>>> --- a/common/usb_onboard_hub.c
> > > >>>> +++ b/common/usb_onboard_hub.c
> > > >>>> @@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3=
_data =3D {
> > > >>>>        .supply_names =3D { "vdd-supply", "vdd2-supply" },
> > > >>>>    };
> > > >>>>
> > > >>>> +static const struct onboard_hub_data wch_ch334_data =3D {
> > > >>>> +     .reset_us =3D 14000,
> > > >>>> +     .num_supplies =3D 2,
> > > >>>> +     .supply_names =3D { "vdd33-supply", "v5-supply" },
> > > >>>> +};
> > > >>> Is there a matching YAML DT schema ?
> > > >>
> > > >
> > > > So far latest U-Boot only got:
> > > > ./dts/upstream/Bindings/usb/usb-hub.yaml
> > > >
> > > > There are no other onboard hub dts examples on the current YAML.
> > > > I think it is better to follow the old style and this hub is very
> > > > basic and does not have many fancy features.
> > > > Meanwhile the current YAML also only gives dummy examples on both U=
SB
> > > > 2.0 and 3.0.
> > > How do you describe this hub in Linux DTs, so it would pass validatio=
n ?
> >
>
> You mean you need this [1]?
> [1] https://www.kernel.org/doc/Documentation/devicetree/bindings/usb/wch%=
2Cch334.yaml
> This was added to the mainstream Kernel early this year.
>
> I am not too sure what is needed here, terribly sorry.
>
> > I am sorry I don't familiar with validation.
> > The U-Boot would like require standard
> >
> > hub@1 {
> > compatible =3D "usb1a86,8091";
> > reg =3D <1>;
> > reset-gpios =3D <&gpio0 0 GPIO_ACTIVE_LOW>;
> > v5-supply =3D <&hub_3v3_reg>;
> > vdd33-supply =3D <&hub_3v3_reg>;
> > };
> >
> > On Linux it is similar:
> > On Linux the file : ./drivers/usb/misc/onboard_usb_dev.h
> >
> > hub: hub@1 {
> > compatible =3D "usb1a86,8091";
> > reg =3D <1>;
> > reset-gpios =3D <&gpio0 0 GPIO_ACTIVE_LOW>;
> > v5-supply =3D <&hub_3v3_reg>;
> > vdd33-supply =3D <&hub_3v3_reg>;
> > };
> >
> > So what you require here I am not too following.
> >
> > Thanks

Marek,

I think what you want me to do or what result you needs:

find dts/upstream/Bindings/usb -iname '*ch334*'
dts/upstream/Bindings/usb/wch,ch334.yaml

# 1. Validate CH334 YAML
make dt_binding_check DT_SCHEMA_FILES=3Dwch,ch334.yaml

# 2. Validate board DTB
make dtbs_check DT_SCHEMA_FILES=3Dwch,ch334.yaml

No error shows not sure this is what you need.
I am not too familiar with this validation, sorry.
