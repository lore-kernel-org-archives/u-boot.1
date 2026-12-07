Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F26606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 14:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BtysaN8u;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=joto9Pk+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6BDA60715;
	Mon,  7 Dec 2026 14:52:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0vmZwJJnqXTR; Mon,  7 Dec 2026 14:52:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 22D86606D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796655137;
	b=pQvHqdNCLgJ1eMK+O8PSr64ka/FoqEpmmNhnscrh+vtw6q0O24EKmHne6L+kpuQ8qG4w
	 iDYT6+BMBJ1acO+ooI642DUBqVUsWW0GhEqDUAWbCogBM86pvaopUOQAiAClAaYVxX+82
	 uXTJjqe8Eb84azL5eOywN86AQQ37lNCH7q9tfnVotHw+KSAyLQS0hd/xxu4Stj/VG1BCk
	 4GJz3Gr/8r7DJBp1IhcWOiUre1LcjBlw64fqDKwidZ66omSubcVsSjbUNQ6gQW8IYu+P+
	 PMyZaH40QgL2QejTGnU6B+5qGyTiyMkAqgikPgN+ErhXzYeHtpaGFtjmLfwFiq4TwEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796655137;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bqYCdClewQLLba8LxEbkz2fDUH8wUOZ+GvCtPTTX19o=;
	b=S54UlyGgsNNWCQZ25UGwNQkVBlkaCaQTMUvoktagvYpzXwagANEdhmxpykUIjhV8Z9gM
	 2v40y0d1e18T9BXyY4Nx+1N2u/5D0sg3wN63rIhhdSpfobiJLj9aoC7MaN/j5S/TkPWn2
	 hKdFsXxFrzlmbI/vJEQM+q76M4n+KJy/jA5wDN4vIiiJLdot6314cSDCgPjaaCK+ZZ18H
	 mCfz2kndNMoIKUi841rkgtN/sLy7ZosI2hjFLqYRcG+9Tp6H+2UMaIropmgykCBsPqtT8
	 GSA7rdOfq9igteFuIPMGb2m3p6OwCcKe+2sOpclv1ZrtJwf4cSzc/LXWXuShAR7KD1w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=joto9Pk+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796655137;
	bh=bqYCdClewQLLba8LxEbkz2fDUH8wUOZ+GvCtPTTX19o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BtysaN8ujKD6GGWYNpBvNTikvrVqjFU58z+lZeiHboFj6Y6zhBu2q0ZBA+FnCnvzw
	 /GdDJKUd+ZCkC81bFHdX8KGnxSAK23unaoRL+/B3UDqyGNC2bTb1T7GEo47eRhaaOY
	 UwnuARITwDHDhJCwBZRGB5W4/4IR3yjB1rRvbgKPHgXjhokpVFQ8v+ekOIFuF0L+sB
	 SPDq29JNY5GyLfuvit+kxX2kUDKCpAYRaidNqGvwQIL/JqoGtI8TzNCuZoHiVWGGLO
	 N/P+wCE17x7kQ7GGmS+CJKlmOqJznPZZwfN4zD6sl5PL8Gtm8oXyabnw3ENb1JhsL4
	 F8AYzwHEq4+GA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 22D86606D7;
	Mon,  7 Dec 2026 14:52:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CC5EFE0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:52:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BE240606D7
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:52:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZVRerslVq7Zi for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 14:52:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 918BB606A0
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12e; helo=mail-yx1-xb12e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=joto9Pk+
Received: from mail-yx1-xb12e.google.com (mail-yx1-xb12e.google.com
 [IPv6:2607:f8b0:4864:20::b12e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 918BB606A0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 14:52:13 +0000 (UTC)
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67da69e7c31so3402697d50.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 06:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796655133; x=1797259933;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bqYCdClewQLLba8LxEbkz2fDUH8wUOZ+GvCtPTTX19o=;
 b=joto9Pk++glIpYFSgitg5XVHZkRzwInu4FcRApXGFaSVP2vAZ4M9Q7WViarc1W4EP0
 hQNthY3GhNuAQEwhMcMuv9jU/sot2aitBXYifuPqZSafBikyzfzLUxm9NU6FRKal6kgA
 bqj1PoYNTCW4hILPD6Q6BXgWT+TaWb5S5cJ1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796655133; x=1797259933;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bqYCdClewQLLba8LxEbkz2fDUH8wUOZ+GvCtPTTX19o=;
 b=DCxjfpqsQXQj8dRMmCFxfLYvUU0+OR1wo40FQrzSzJ3yQNEziAosaNwyYFHaULFviB
 3J7Pk4bqNmzwtww3b+BQV/iDiP2pOClvAFY1DxtA95ia2YgqPQiKjAka/teiNewEaLtX
 qwBuvhnOrzdrN6XFspWZSX/26VwLqhLFSdbsQHvxfE3rG0HQuExqpGjF3DXCwQ0UIW5Y
 qjd5ZVNQKoYm6cVR7q3mhcm/zUJaju7a/I3XnfYasciatm4UWyrlvPz8asQ/9HRmP+tE
 ItbYZOM281y4CVgh+8g9ZuwwxeaOPiYfocydk88/lRTKpg84WxaWt42lw3QFmi6dsJq1
 Zd9g==
X-Gm-Message-State: AB4q+uFJvuW1upk+5JrNZcEDNUnn/GtRte31+B3XiBibUKbftMyCNiSC
 ZDsMr9O3KnKoF3XNUlVpQpcjoqPMZyv8/5StgeCREozirTW1HQJs+dEJnExvpjyD3XyDF/OSBKC
 SI5BzPusDMAXCozGsqst+VCZOG0mSXVF4A4KVZDi17A==
X-Gm-Gg: AZFdTZe/W/xpwoBc+sb7XcCPry5HRElJsRtBpo7JjdQHtW3W2ojJGUhXzuPslGibZj4
 ZcnCoVtoCGXd09xr6nDK72uOBdJHO+6L6NBgh2oHLM1XaaP1PHNz2U+0PCSH4D2gliOolTc8MJJ
 AlLYthLHhjGPV3WE1wImaqhrRT3kq7fGsKZ/ym5pnlVReknlhnpxoXLRgfuVxAeimVCWZKHb3+U
 mH3cM76igziBcPI8w0saD19Q6P89dbzxn1HrSOyj0Ffb3O8d6iX9pH7KjTTyK8OA1Jq9I64GX6J
 KUQzD1O3/rqCrsZu3VXov3DNmXYHhFh3Wa9b2Z4G0EPzFpFO78lSspyyeKBMt6EZYfBBQETiLC4
 UHmJJw4B0ZWf4Xs8MKLutbJNLAGjYsrH0SfpAottAYi58js26LkUhA43UeWSzKtVHtw3XcPb+JA
 fb6iYFwdWyjhg=
X-Received: by 2002:a05:690e:118f:b0:67d:bc89:3005 with SMTP id
 956f58d0204a3-67f7242aaffmr5314424d50.37.1796655132836; Mon, 07 Dec 2026
 06:52:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121123451.2471185-1-dario.binacchi@amarulasolutions.com>
 <20261121123451.2471185-20-dario.binacchi@amarulasolutions.com>
 <CAOMZO5Cnkw_+e7wL4fg4X+-XP6XxWGXG_Qfw_iVskwDRk13JrQ@mail.gmail.com>
In-Reply-To: <CAOMZO5Cnkw_+e7wL4fg4X+-XP6XxWGXG_Qfw_iVskwDRk13JrQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 7 Dec 2026 15:52:01 +0100
X-Gm-Features: Aa3M54rU3xxFBxLhc2pVleEVMFyHGDFca-4VkcY-Y2AH23VpuqqoBxF79UzYVo0
Message-ID: <CABGWkvoOh3Ktq17Y24mmE50DCCiavBbQUZk-p_G+VwYQwNJL6Q@mail.gmail.com>
Subject: Re: [PATCH v2 19/25] imx8mn_bsh_smm_s2/pro: Enable display on
 reference design
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Heiko Schocher <hs@nabladev.com>,
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Mon, Dec 7, 2026 at 3:38=E2=80=AFPM Fabio Estevam <festevam@gmail.com> w=
rote:
>
> On Sat, Nov 21, 2026 at 9:35=E2=80=AFAM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
>
> > +&lcdif {
> > +       display =3D <&display0>;
> > +
> > +       /* panel is r8g8b8 */
> > +       display0: display@0 {
> > +               bits-per-pixel =3D <24>;
> > +               bits-per-color =3D <8>;
>
> I don't see the 'bits-per-color' property used in the Linux kernel.
>
> Why is this U-Boot-specific?

It is not used by U-Boot either, it is a leftover. I will drop it in v4.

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
