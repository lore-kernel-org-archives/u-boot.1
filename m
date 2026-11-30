Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C349606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 15:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GOkBn8SP;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0i8bhus
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D851B80C43;
	Mon, 30 Nov 2026 15:38:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9i7m15jJ46i1; Mon, 30 Nov 2026 15:38:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 00C4A80B9D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796053115;
	b=jUluoCIXq2wCKiz1pkSeTgDhXmoswP123JLrH952v3nn8SZXLfEhrtBPT1GI8tjmmN1s
	 uhwiAIASNN8gC5HqDvOPukwUuAn8ze+FSpy3FI+vWaTzcFVulvus8YWf/7DN2tzwg+fNY
	 EKzVXeJkWcKmhL8Ip0wVN6LprJZsO6cgwBw88RgDzRkJe+rBFH0S6ybuhUADy1zisvXnW
	 FKxZ7kegM6/rj8C/oRfhbZKUoXTYiKeGGBggx1yvlV7iTigvTRbH0rY8MRdvv8aOnwZfg
	 YrLZ9CtHIZpUkJJXqumAoG5a1YQ4pgQH++AM2Gh8wrud7FwPhDF0av8DWtpNeT7/tgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796053115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7PiTcW5AbHJ1aLny92as+gTuLWij3cWbLReqTD1+KJU=;
	b=EPFCIv0nhnFOlcYFsCqS/hwLZI+kbEiBOxskkeceRZvhBFrxF7Ae2QWU++KRXbDb0yRL
	 ktDlXsSMhswQpCBSKbZp/Gyep/Xwr/ITItPG9q85GdbtZwe3TjQFbJ3f99JPNUmt6NgZw
	 L9TG7LqQRkcrEcNXQgCjdkXsO3ODBBJmY3Q/0DdjTidilAu2MwxU0QMjUBceB4tMjmIXb
	 PKT3bxnGCzD1Lbm2ktYoiaCmbPK3zUqpFhCC+CRmOoGUOki6pXX+4qGzfcVB6Bglc6R7m
	 pkmRLwrfJtNIltn5WJTvIW0mdB0blRNUEPm3Uy0cvc8He857hMUcpFJ3jt82Qy4326w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796053115;
	bh=7PiTcW5AbHJ1aLny92as+gTuLWij3cWbLReqTD1+KJU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GOkBn8SPDPpLyn1hK8YEApQQlCuhffEJX7sPGCh0N3VyFog8mcHRT20m2nP8P11Jg
	 N7r+FJP4gkHktWc9OS3756YK5NsqutuT4dT1aEMlp+CAjjBdpbl5M1nAThkWDoFJvV
	 AMJpyjKWZNzQl4pfKLF01sNWMZWQpl/l4y6naVP8oUkP8ObmWa069B+szxtAuh8dNN
	 kU6yeHxOoF734cxzjlNT8Hd36S+zKNAGQf3s9/PPZVxG2xujHTFU0X22/ZOSA8RsmM
	 6TSHBhR+8N5UJX8cvKJ1yjG1Vzd5q6wvUUjW893deMWLsLESfBEc+U0GmphQiyLkic
	 Kq5VSroQQrg1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 00C4A80B9D;
	Mon, 30 Nov 2026 15:38:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 79809712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:38:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 600D16074A
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:38:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hgm2HKBOoqh4 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 15:38:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8CB1660743
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Y0i8bhus
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8CB1660743
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:38:32 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-6df5e315bd1so8367941eaf.2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796053112; x=1796657912;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7PiTcW5AbHJ1aLny92as+gTuLWij3cWbLReqTD1+KJU=;
 b=Y0i8bhusRhKeILPzDw4bxNtUYX6ifHhMzugIHeDyDerzWMw0H+RoS/3wL8OgaKHxwv
 1gNaS6dZGsmeyI+jOx+fSpL0Z9bO7WSWkjrMIMuq827c+mnMIzg2pt1ueXd1LNUNdcyE
 UJCEK/qZa5zpADZJQGOurQFvE210pUHvR/+dw7c/AjazdowCy8OmYWxX79mfWDnfOSYp
 NLxpvfoDMEa1wASaTXoTmRbsf9yBNAO+S6HQb01yrSaS/X/5SHTrtT84oLgqpUBzkMDm
 +gor9/e+9V7pJr1/HfeMNRec/m99cK2jRy5Q21csSiW1SgURDxt3nH7sLpcELjFvhVcU
 I8Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796053112; x=1796657912;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7PiTcW5AbHJ1aLny92as+gTuLWij3cWbLReqTD1+KJU=;
 b=tK3XNvzqdPmbOOyaKpy405nUFMzeMYBgUULNwDzxr4C8r1M/3xHBzXEF+Ek1DTSHR1
 25rS2RKEGGJoiSZVNk0s3UOwdCLgu+7AVf9y2KgHgp0mKGuw5bDSFs/uSeoULurbSR8d
 ezIATLs3nHPzwfGJNB6gU8S5FCUudR2GVMPXGqcGfV4FhAmo5sRNX+42cRMQ9BoGc60I
 a70CJcksP0zqy40xE3k8fNXX/v6M5zwD1c2d/7TuWooshbyJGBfBJEXpjvvsbuugO1eE
 ykIJ2mfx4Hc9/GdhHxP4gAnHHyWHwb54tE/VPpgM9AiXk9veuycHwIxAw15wax/35xyf
 17kw==
X-Forwarded-Encrypted: i=1;
 AL+hErG0mcNMWj480Pwgfk/xgUgmjn+zM5BFCElAOSqRw+O9a2AM4o5pGHBPhFUM6UcgYogLG27wZaQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9xIBS5mQtyLoeyCxQY1ASA/lK0k1xYqVlz8J72sZ3hLn+Bvt3p
 2CwCsJPY7Ah12NAy1vPcCnAokX/y12nsIP1ytperXSlmRRzwIguUtlluZTkNtb0dZGU2bNh6VQd
 7VBJ4283VC4i6uAvtRB3e2BtEj57fTZY=
X-Gm-Gg: AZFdTZewJiRZKZr42aLpHU4s7qWK+xgFLRnkajRpnRCS/SuFbz7z1ug5ojAbZkzI1Fa
 +R1RRDnuSABanRpVwcmGsp3i/OtOxJh8/EhcnEKbpYjxP3pcsVhbJTFqCQR4g9P3Qtf53zFtWsT
 y8T9MLpyf6B/vtrtTpPmVp3OpXyPz5jSVbVf5fI0k/qvq45fCumXPlVqOYAxkVJGIPiCPXlRQmc
 UDfcNiNUUMSG/hfQtdGx0/CxLuvPFL6nxRnNzy9iS9NLLgfsLbbQ7vAvhiQnF9AfFlF+jZNrZR7
 XGnCAkqDXjgqM7Fc/sJYVDs9rc6uzhCTzXyvryQ98yl1fjzU0KidJdQionLpfmyzN9fzURCsLED
 PlFF1XNFeLGHR3zY5n3iDco+01twtgFujANoUKg==
X-Received: by 2002:a05:6820:1507:b0:71b:c1a8:d01a with SMTP id
 006d021491bc7-71bc1a92909mr725406eaf.31.1796053111668; Mon, 30 Nov 2026
 07:38:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
 <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
 <d5622a2c-959b-444d-bc05-6c8713716bdf@amd.com>
 <CAN7C2SDjuDsN5Y1SuMPq1oKvgu24jih6A0DtBTu2wRA+QdWwKw@mail.gmail.com>
 <55ce4d1e-d0cf-478e-bde1-90e3a17592e8@amd.com>
 <CAN7C2SCYnNK82fp9wk0sQpPip63EgOLiVVju9pE2sWkhN3ps+A@mail.gmail.com>
 <472c3ce9-94e3-4d04-bc30-646e34ea38e9@amd.com>
In-Reply-To: <472c3ce9-94e3-4d04-bc30-646e34ea38e9@amd.com>
From: Sune Brian <briansune@gmail.com>
Date: Mon, 30 Nov 2026 23:38:19 +0800
X-Gm-Features: Aa3M54oXqL7YSb2_Hcvvv-ikQDqHSf4ioTWD1bkQorgolVnCh3fnTLQ9oFVsGfk
Message-ID: <CAN7C2SBacPjuEKzunJ1JRfa=YvE+KZGt-Kw9OctvHxS4Krjmcw@mail.gmail.com>
Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
To: Michal Simek <michal.simek@amd.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:14=E2=80=AFPM Michal Simek <michal.simek@amd.com=
> wrote:
>
> >>> Meantime the default setup can be a template for guidance but
> >>> customization is still a priority and config.mk is what's built for.
> >>>
> >>> I think my comments concluded here and if it is still not what the
> >>> maintainer feels it should be I am willing to turn this down and pass
> >>> on.
> >>> Where the patch history aka mailing will be kept and further-wise it
> >>> can be reference or reuse somehow.
> >> Extracting two files from zip and copying to expected folder is only o=
ne step.
> >> (And coding style of that files is horrible too).
> >> You likely need also different DT, bitstream handling, etc.
> >
>
> First of all. You sent me private email off mailing list and I have spent=
 my
> time to reply to it. After it you reply to this email and CC public maili=
ng list.

I think there is a misunderstanding here.
The entire mailing should always show to the public as being private
restricted others to trace what is happening.
There might be mispress on replies during the replies.
>
>
> > I would like to correct this DT itself is board based + user config
> > requirement under u-boot phase.
> > Which means it requires a template and under the prepare phase users
> > manually configurations.
> > This phase user may also have predefined USB or other i2c SPI devices
> > that require manually configuring.
> > So there is no possible automation in these bases !
> > Meantime if early bitstream configuration is required boot.scr would
> > also be required under the u-boot phase not SPL.
> > So as such the bitstream handoff also requires the user to place under
> > FAT which all these are not placed under the u-boot trunk but a
> > partition media.
> > As such your arguments have failed completely.
> > xxx.bit ->FAT / NOR FLASH
> > boot.scr ->FAT / NOR FLASH or even without boot.scr but env
> > Both boot.bin and u-boot.img as well must be packed by user or a tool
> > in u-boot yet this still requests the user to define the media sd
> > card.
> > When coming to QSPI-Flash this even requires an on board transfer /
> > programmer to bridge which even not what u-boot should handle.
>
> I am reading it as you agree that there is more configuration required to=
 setup
> things properly.
>
> > At the end u-boot only requires 1 file from XSA to set up the proper
> > system like DDR2/DDR3 osc freq. BUSs etc
>
> And device-tree.
>
> > I am terribly sorry to hear that the flexibility is not available to
> > all u-boot users on ZYNQ 7000.
>
> If you think that users should be aware what they should be doing please =
update
> documentation.
>
> If you want to have all in one solution use distributions/tools like EDF,
> Buildroot or whatever else you like. This thread is about the ps7_init fi=
le, so
> you clearly understand how to configure SPL. Two files from the XSA are n=
eeded
> to make it work. If documentation is missing something, feel free to send=
 a
> patch to improve it.

Try to see if any thing I can do, but at this point I am okay you're
okay everyone is okay GREAT~

>
> > I am also 100% not convinced how generic it is possible on current
> > "ps7_init_gpl.c" when dual MMC or ULPI or ETH is restricted on limited
> > MIO when different setup for ZYNQ7000 series.
> > However I am still okay that maintainer biases =3D]
> > While it is well known, maintainers had the highest rights to pass or
> > hold patches and sometime it may not require any reasoning =3D]
> Please keep the discussion technical and avoid sarcasm. doc/CONTRIBUTE.rs=
t asks
> for respectful exchanges.

I am never sarcastic, which is a fact that maintainers do have their
own biases on how patches should go.
Which is worth pointing out again and again =3D]
Adding a smile symbol means not being respectful???
I am terribly sorry if you feel any sarcasm.

Again I am okay with your final decision =3D]

ENJOY~
Brian

>
> Thanks,
> Michal
