Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FCD606A320
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 04:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bej/ALCD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhCgdyEU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6AF5660B49;
	Thu, 17 Dec 2026 04:16:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8e-Lxzj-ZpN1; Thu, 17 Dec 2026 04:16:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F95560B1F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797480971;
	b=U1l9LAhWFbvjs0qXUZE9c3z9Q4PeW68kUmP62da3FJmne9hHxVlYgdqZ/39yr57mkKWW
	 Dc/f4SFQVnDgEwYD2G1FIJetb4cpq0mcqrJryL9qLpvtOUfY7WhuDmwOGvIrJOCefgG9w
	 IAcfnz40z6I7GQlS6j7321P8Ahz6NOHHgfL4TackYqbqmnjNQu/f6I+qLVAPbqLpjsMpY
	 9sa5aTGtReIqSGVtCT5XmOnSRRPx3/TEmaJGDR+koKC+nyHEq8xFiODCWKZyj28XN4xjK
	 iipu+0Mr8DeU0BwJXtzJn6rCGZrRSsHVhzgR53zbq3gcTSI17f0o4BJjs3k6U/m/VYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797480971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Mlzs3sJaeACyajtX65kSCz5BAiYEsEIyaBgsnLLoE6I=;
	b=IXjpuV7KzxxRlkjtekeXTiKWZv1JLOh+LG/0SJfLL1Poikc0MY8AAlOiJdEz6HEqKtxM
	 95LdqerWJpVjs81crP96mGgaaKbvuaK8DKCddl4aRJr6RgI3woL8pxG9wg5+jn8yCPreI
	 khmqsORwsFnpCL+KDkWJB2XOho+h1wbX6qyRVzBb2HyX3BDU7SNbVuiUtnlf+2xSFNrLX
	 Iv5zZDdiLR3ND2SN63iBUtOAqr4l7dwa/7EXQUoI7WTopVT8+9GK1/5/vECAQSSE/fvnj
	 GjtLEF3RJPjUj3/iy5IPzc3NQKp+KdpEkfLIjL2nPpxmGDslHSC8VY+MY6k/CE4/Pjg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797480971;
	bh=Mlzs3sJaeACyajtX65kSCz5BAiYEsEIyaBgsnLLoE6I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bej/ALCD8n2hKW4NNHi+atd9r/jJd/9pPFvJ2rFk4iKZ6LQVdejQ4lPxRV8cbzVYN
	 6RaQkHoSoN2fb0+PstYh+4USSf1+E7v5hRyBY5dbAIakS2lFVoZly4gt32FsWs8F1B
	 FHijZ0Ow+qr1jAHv0oEC7gFCi/nuFYQEoz3o4HP4S2Glmq7asDQZoiSqtDUZN51zwp
	 o57lV6nxUxElvZ16YFtoZ7wG1Wbg3FKI9BTHXjjtM1KfBgwQHySfLnPuBNzOeaT2Ov
	 iWkAcp0cSm2E9yog0h6H1hWsiQ+JyCPU7Nsjnu5ABXeZsTyuM8uX6G1g2XWFnpvgjv
	 Yc6EUGnMilFHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F95560B1F;
	Thu, 17 Dec 2026 04:16:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E6700169
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:16:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C9C2640C71
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:16:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x0Lv-iLPFLRZ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 04:16:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73AEC40C6B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=nhCgdyEU
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 73AEC40C6B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:16:07 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c566cf8359cso59377166b.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 20:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797480966; x=1798085766;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Mlzs3sJaeACyajtX65kSCz5BAiYEsEIyaBgsnLLoE6I=;
 b=nhCgdyEUyFJ1OsQqP3qotGAmrkm/KcGWfwc7FbQcpdeT5nuwKclHrRNxRwKlqhENWz
 WQq5m5QXZr+Skr0vbxIH3/93n+RaJoPtSCwXcK1yhbZvTWx0kLOWMzyOu8b19n+RYtFy
 rWChlZPlMzmzPPGPXUYeAS4vIFcKY245OJhusk3LT51Bytyxrhf3TVwsnnLsfPOhNhdV
 3c4ad8a04qsMRrsP+/tv7Yo2xGieChqqTGvpcn63T9gky9DUCDvlkfvGsKWU8bEbIXw1
 qsmBKnJtux7NcnlUQ3rj0kIZ9d0mjLFYrelNF7YbS9tCgbW3cDWfwTbkF/wEIAMOQvoD
 5PRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797480966; x=1798085766;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Mlzs3sJaeACyajtX65kSCz5BAiYEsEIyaBgsnLLoE6I=;
 b=x28bYesyKKuqX0MrRJ86B2R1he29KWzFafjqbsnpsFDZjY2ZXWYUG09xFv8okAS4lq
 FP7ZnNYe6w7YAUThXFDqLKezOg/wIG0KxsiUmFrWtTu9+hl2JYpL01Pj7EPgwTnJ5JxE
 qy7YyWRZKFaCUtKIysGYIhkuzFCJUS/yUCGMwV3h56U2QLoXNxN7dz9JibZ44YUa0ufE
 yDZBYgNeFk4DHUVs+wfESKskjZ2h0vJlNeerozMc/JqL1AVSeBWoGws3BXj/t2Sktfpj
 S+EYZsZGWSC2MT65HHh72oObtDX8PpXKxj5e3og7FyHc03S2sxNGidgVDcgd+iypnQe7
 ByJg==
X-Gm-Message-State: AB4q+uEaxNvDCSnU5gQ+SksDw531uujqSGcvlT3GvuFV+OCm2nZmqQ93
 LMsosc5zqE7pKN/vgGUCGLIHbEoB11vIH00RTcjAQB5/vWnR9to8b3Q5YaUehX0ZdEvt87LsVZ4
 qFWFllbFtNcdOIVgrvzxZZ+gUiCRjxwOAGimI
X-Gm-Gg: AZFdTZdsjxQhwSbAkrl+7NfNDeRsguK8Z05ivfw+hbKU4vKM8hQrty2rWMkLOSKsjMT
 mnXy5Q2u5wQaJIw02rT0ZNgATomuqu58JmqBYC08XRCv0PFdI4P4ea/b/ItKqjBn/EH6y9Yhzo6
 3dLGNPsN+zmZ3OdT47+WMFIeumZD8DfOjVEOX22aoJHwLYVfB+lOFJD4ZmklOlhxdfTT1KLOYwa
 TaGjNu0cJ3pL+CTr/zqHqsEEclb6TN1neBXuHtTEp6Q31hIY0zqp+SacLICdve49Bb8viBwTL4U
 IwQ7vASVeTkBWi1G04oPhQK3Ypk7eBRKDgLMWBcx+TGo/p69njrPOVjrk9vMTQMTK7GkZvwmFUV
 g5FkX+t+cpdBjjK1sHX5Kp68/VqoaLYTKl149swETRP7j4Zogcr8oBuxLPkOyZq/H38bXMOY/eW
 PFyJgNr8Ujh0np4DoAmABmFJuehnfvX2bVsz/5+TqgKsM+wm4MM0PzLisifA+ecpz4v/+CNjGTc
 OxEXdriVh0tKaJi3xmZc4DAP+ieTlw=
X-Received: by 2002:a17:907:3f0f:b0:c55:8c17:379c with SMTP id
 a640c23a62f3a-c56a339a33cmr30613266b.2.1797480965840; Wed, 16 Dec 2026
 20:16:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208035249.264075-1-dolphine1209@gmail.com>
In-Reply-To: <20261208035249.264075-1-dolphine1209@gmail.com>
From: Shi Liang <dolphine1209@gmail.com>
Date: Wed, 16 Dec 2026 23:15:54 -0500
X-Gm-Features: Aa3M54qynAmdtyIL4wgdrQfVHAcdR48Ydxlp82DMwTa-JcVEiJUc_viARr7sEFE
Message-ID: <CAJDWMwSDO2NxSTMiDOHAmcn36dxqTcQS=odPmn5O53UDUetKOg@mail.gmail.com>
Subject: Re: [PATCH] mtd: rawnand: fix Toshiba 43 nm SLC detection on GoFlex
 Home
To: u-boot@lists.u-boot-project.org
Cc: dario.binacchi@amarulasolutions.com, michael@amarulasolutions.com, 
 trini@konsulko.com, james.hilliard1@gmail.com
Content-Type: multipart/alternative; boundary="00000000000075a5a70662cca644"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000075a5a70662cca644
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tom,

Please consider my patch withdrawn/superseded.

James Hilliard=E2=80=99s patch to match the full ID of the TC58NVG1S3H addr=
esses
the issue more generally:
https://patchwork.ozlabs.org/project/uboot/patch/20261209-submit-toshiba-tc=
58nvg1s3h-id-v1-v1-1-999b3cac40cc@gmail.com/
.

I physically confirmed that my GoFlex Home has a TC58NVG1S3ETA00 NAND chip,
with ID 98 da 90 15 76 14 03 00, and tested James=E2=80=99s patch on the bo=
ard. The
unpatched build failed to load the NAND environment and read data; with
James=E2=80=99s patch, both worked. I=E2=80=99ve posted the test results as=
 a Tested-by on
his patch.

Since his change fixes my board, my patch is no longer needed for that fix.

Thanks,
Shi

On Mon, Dec 7, 2026 at 10:52=E2=80=AFPM Shi Liang <dolphine1209@gmail.com> =
wrote:

> The Toshiba NAND on the Seagate GoFlex Home returns the ID
> 98 da 90 15 76 14 03 00. The TC58NVG1S3H entry matches the first
> five bytes and bypasses Toshiba's extended-ID decoder, which
> previously selected a 64-byte OOB and a 1-bit ECC requirement per
> 512 bytes. The five-byte match instead selects a 128-byte OOB and
> an 8-bit ECC requirement per 512 bytes.
>
> Add an eight-byte entry before the TC58NVG1S3H entry to restore
> the correct geometry and ECC requirement for the GoFlex Home chip.
>
> Fixes: 1dee9a4539b7 ("mtd: rawnand: add Toshiba TC58NVG1S3H")
> Signed-off-by: Shi Liang <dolphine1209@gmail.com>
> ---
>  drivers/mtd/nand/raw/nand_ids.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/mtd/nand/raw/nand_ids.c
> b/drivers/mtd/nand/raw/nand_ids.c
> index 966972beca2..62ab77c0fdc 100644
> --- a/drivers/mtd/nand/raw/nand_ids.c
> +++ b/drivers/mtd/nand/raw/nand_ids.c
> @@ -32,6 +32,10 @@ struct nand_flash_dev nand_flash_ids[] =3D {
>                 { .id =3D {0x98, 0xd1, 0x90, 0x15, 0x76, 0x14, 0x01, 0x00=
} },
>                   SZ_2K, SZ_128, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1,
> SZ_512),
>                   2 },
> +       {"Toshiba 43nm SLC 2G 3.3V 8-bit",
> +               { .id =3D {0x98, 0xda, 0x90, 0x15, 0x76, 0x14, 0x03, 0x00=
} },
> +                 SZ_2K, SZ_256, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1,
> SZ_512),
> +                 2 },
>         {"TC58NVG1S3H 2G 3.3V 8-bit",
>                 { .id =3D {0x98, 0xda, 0x90, 0x15, 0x76} },
>                   SZ_2K, SZ_256, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8,
> SZ_512),
> --
> 2.53.0
>
>

--00000000000075a5a70662cca644
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Tom,<br><br>Please consider my patch withdrawn/supersed=
ed.<br><br>James Hilliard=E2=80=99s patch to match the full ID of the TC58N=
VG1S3H addresses the issue more generally: <a href=3D"https://patchwork.ozl=
abs.org/project/uboot/patch/20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-=
999b3cac40cc@gmail.com/">https://patchwork.ozlabs.org/project/uboot/patch/2=
0261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-999b3cac40cc@gmail.com/</a>.<=
br><br>I physically confirmed that my GoFlex Home has a TC58NVG1S3ETA00 NAN=
D chip, with ID 98 da 90 15 76 14 03 00, and tested James=E2=80=99s patch o=
n the board. The unpatched build failed to load the NAND environment and re=
ad data; with James=E2=80=99s patch, both worked. I=E2=80=99ve posted the t=
est results as a Tested-by on his patch.<br><br>Since his change fixes my b=
oard, my patch is no longer needed for that fix.<br><br>Thanks,<br>Shi</div=
><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" clas=
s=3D"gmail_attr">On Mon, Dec 7, 2026 at 10:52=E2=80=AFPM Shi Liang &lt;<a h=
ref=3D"mailto:dolphine1209@gmail.com">dolphine1209@gmail.com</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">The Toshiba NAN=
D on the Seagate GoFlex Home returns the ID<br>
98 da 90 15 76 14 03 00. The TC58NVG1S3H entry matches the first<br>
five bytes and bypasses Toshiba&#39;s extended-ID decoder, which<br>
previously selected a 64-byte OOB and a 1-bit ECC requirement per<br>
512 bytes. The five-byte match instead selects a 128-byte OOB and<br>
an 8-bit ECC requirement per 512 bytes.<br>
<br>
Add an eight-byte entry before the TC58NVG1S3H entry to restore<br>
the correct geometry and ECC requirement for the GoFlex Home chip.<br>
<br>
Fixes: 1dee9a4539b7 (&quot;mtd: rawnand: add Toshiba TC58NVG1S3H&quot;)<br>
Signed-off-by: Shi Liang &lt;<a href=3D"mailto:dolphine1209@gmail.com" targ=
et=3D"_blank">dolphine1209@gmail.com</a>&gt;<br>
---<br>
=C2=A0drivers/mtd/nand/raw/nand_ids.c | 4 ++++<br>
=C2=A01 file changed, 4 insertions(+)<br>
<br>
diff --git a/drivers/mtd/nand/raw/nand_ids.c b/drivers/mtd/nand/raw/nand_id=
s.c<br>
index 966972beca2..62ab77c0fdc 100644<br>
--- a/drivers/mtd/nand/raw/nand_ids.c<br>
+++ b/drivers/mtd/nand/raw/nand_ids.c<br>
@@ -32,6 +32,10 @@ struct nand_flash_dev nand_flash_ids[] =3D {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 { .id =3D {0x98, 0x=
d1, 0x90, 0x15, 0x76, 0x14, 0x01, 0x00} },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SZ_2K, SZ_12=
8, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_512),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 2 },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{&quot;Toshiba 43nm SLC 2G 3.3V 8-bit&quot;,<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{ .id =3D {0x98, 0x=
da, 0x90, 0x15, 0x76, 0x14, 0x03, 0x00} },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0SZ_2K, SZ_25=
6, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_512),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A02 },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {&quot;TC58NVG1S3H 2G 3.3V 8-bit&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 { .id =3D {0x98, 0x=
da, 0x90, 0x15, 0x76} },<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 SZ_2K, SZ_25=
6, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8, SZ_512),<br>
-- <br>
2.53.0<br>
<br>
</blockquote></div>

--00000000000075a5a70662cca644--
