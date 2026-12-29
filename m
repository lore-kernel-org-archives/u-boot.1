Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1996606A699
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gcs/IsWU;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=hJVLqd5a
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7124C606A0;
	Tue, 29 Dec 2026 20:29:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AcCnd7-oWUiO; Tue, 29 Dec 2026 20:29:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6A5A660629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798576189;
	b=DT2Fk2y8/Rk7Y4mg0aqxc+SOEV3qGj8GqkiDhXWiXSeeIhckBhvyNE3k219NKUNlYu4b
	 va374XCcZwyp3vsW9fvSHfdxbW/YQb0YpGLmuKKgJcYX2Khin0gaMx8EsbV4KE5U9GJ6y
	 +/R3JgjFyOX8w/plgfnwnJt1zFrw71LoNg3/D8YXVGMcWg0X+T9gu0JzAoYarLzc1NhkI
	 TD/qYwG1UJdCwl23h5Fik3BckAJARkHRV+o+yxpayC9d82Cl/HZwF3MxRGpsGMjt4k1fM
	 rRcJGMZO2A3UCzwz6zuQkhOleOfJdgS/ZcOwbFZh9+WpuffZXpSLSP8h0+1Gac3WV6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798576189;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=64mlhy3cy8KNWlkSvnWMmltR7o9Oi2AefuMPE5Yo6Gc=;
	b=J+axn8rIOlVSlS5SXU62GNjcR5OA+n0o0iovX6eRvNHQV3zBBrVp7IOuUJfVibyNlk5Y
	 nJIK3MELH8BW+/Upc6qasFqBK6S2rokKva6UlcUnFOsrNmHfEPThltb1zLO9L7Vg8tDy4
	 hz3JKa9f1jAxHo69C5/aeRzS14CmqZu4yQG2uqFukasYzLdry2EtFWaT5Qp3HhP80YB/q
	 GX4FIJwQTEX1lBLZ/GBwrPwyb4opeuE2mdyXV6TPcWOQkb7TfE4wxl5qlPeyOvVhte4VB
	 ZP630nPfS3c8Y1OU8AtE3/rLbbFA+dpjb+B2Vxz8kkiZE85h7X9v3dfpzdoOF8kpmHQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798576189;
	bh=64mlhy3cy8KNWlkSvnWMmltR7o9Oi2AefuMPE5Yo6Gc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gcs/IsWU940cIQY5xzihLSLHIGst69KbhtF+nYpKPkrlVpOq1/KA2R7dmN2DT1fA0
	 8yLNZ4eOpim41O5Fc0wrHODTAOfxpMZR5b4PNwIIVQ7ILCIuhBiELdmtcKy/BrMMTy
	 z4M5IEbDL9mjL3O30XWL40PfANiao33Ta10Df4sf98Izp2HYa4q/CX4AVhfLHWW96S
	 JkVvLpy9dWnGzFxYEDqCBjqmGRfaWm1Pe6gRK6i1C1bxwfzdOjLHyNtG0qElhXTrmt
	 1mRjRi1/FvNSlX81k0uvKKlMZfeU+ixRLrjxiC5irsprBOx8zZNYSjp7dpIG6LWZHY
	 mTPTTs6kUiiDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A5A660629;
	Tue, 29 Dec 2026 20:29:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B1C5D91C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:29:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A36EE80859
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:29:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BHWk1yGc_goM for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:29:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 98D6B80835
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12e; helo=mail-yx1-xb12e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=hJVLqd5a
Received: from mail-yx1-xb12e.google.com (mail-yx1-xb12e.google.com
 [IPv6:2607:f8b0:4864:20::b12e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 98D6B80835
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:29:46 +0000 (UTC)
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-682747a729bso1078664d50.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798576185; x=1799180985;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=64mlhy3cy8KNWlkSvnWMmltR7o9Oi2AefuMPE5Yo6Gc=;
 b=hJVLqd5aTWiUaRT0JuCtHbZDilF5r6b5S8lKxkrTX6eSHlYD9cxMk25dWAFgy45k5E
 8o9W8maZPPwCy2ezvC6SHcYijySHICCmKjXGdHaLcsI6dbiTsGMrhe/j72EiXDvLkfQe
 5mAg0usgVXW5AIE8df62FXXnruR7XEnqP4EcM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798576185; x=1799180985;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=64mlhy3cy8KNWlkSvnWMmltR7o9Oi2AefuMPE5Yo6Gc=;
 b=RxKYqzDpV5Dp99QqBSLpj8vfNNY7MrQ3BkPAQHTQsfkADo8t4zbhDEnzSv2/GHW/N1
 ePNlf4r9Ri8ARhLCcRdSY4g9PWGhGhEj4pNwKuwe9/fcDxR2mJMqguU1L+/g0B4p4UEL
 b7F+WMn/D0RQ+p6SaHfIfffGhrktWWjJYzDe6DHCh+qZKK0OZ+C9jJipVXAmBeUNbytp
 jLoMUScZ83Q9iubQims/ImEOG7l72Ngpublxo6ojZrRAN7mYCPNqF+rINYCWmZpRMUOD
 4dH/LuL2/Y0qiTzn75BYUcyyEofmXZ42ewT7xyQTAVJ1Eu0gId8C6BP0dan5ed1ir0dG
 gwqQ==
X-Gm-Message-State: AB4q+uG5Z9xw/p7lxKZRH6IG4e2+pgY1smIJzFCv77pPv+7OBx/F2+EO
 szaHXbLxHUBi8yJNBcJpesgQKAGvj3MWIYXVfV+qr8lX+h3n9odiAp9qkRsUScBJJ/BvIGl0OYr
 8M/U1+vQ+z8eGneWESIy3JZ09M8dyYsO2SBuvqs9evA==
X-Gm-Gg: AZFdTZdUz6vONNqUXT/whngtLYQTvQvyCikiPgKbBnHfogKEP0x90wtq9KjJmKqhs0s
 brqw54/weDnDF9HXH9ay/9o6v+8Wj2tZOrPkGt4HmrQzHm0UatIRZBjsFH0SwQJOMlZ6CEGv7uR
 ngq4oHcI8YEplt0cbsZ9dpbsziAdh5PqA7SF/OIUzbn7ZdHNaX1wnkrUyhSSc196JSX8PCgCUSY
 2MLIi/IMhhmHEdJRMxTgvk6+0aIG7K0ysN1G7JPwAJO1/OC7aZhbanohIwrVPKjNjych4/BAAmC
 Ty2I7SrLDuhnwhGSYgighyQN5IadXGZ6Lohm1n8zNSoBOYX9xxyRuc7Y8NxLkSAPvhAoy+RQbDR
 XodW/SEZef5HYDc9wd0Bw/DQe2OPrYATFEbDy1ToS5eaTkKBx7skuvPhR3NtXx8jsLNVv+441jt
 pI2VdRb+60eB8=
X-Received: by 2002:a53:d014:0:b0:682:db9:eac1 with SMTP id
 956f58d0204a3-6820eb90e3cmr5119022d50.129.1798576185217; Tue, 29 Dec 2026
 12:29:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <CAOMZO5Ba0ghJUQAXHsAvHGc8NTtFYhUn1FpD-iFk2=Oq1nWqHQ@mail.gmail.com>
In-Reply-To: <CAOMZO5Ba0ghJUQAXHsAvHGc8NTtFYhUn1FpD-iFk2=Oq1nWqHQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Tue, 29 Dec 2026 21:29:33 +0100
X-Gm-Features: Aa3M54pDLCenNAe4vuhVxOZMeYW90wt8G9XHszkvIby-mX6AMu44EliR5KDEti0
Message-ID: <CABGWkvrURsK+WzHnYUCMODTL64b7XU8kfr-c9GswAwxnt0KJ0Q@mail.gmail.com>
Subject: Re: [PATCH v4 0/6] clk: parent accounting fixes and i.MX8MN video
 clocks
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, 
 Brian Ruley <brian.ruley@gehealthcare.com>,
 Lukasz Majewski <lukma@nabladev.com>, 
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>,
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Mon, Dec 28, 2026 at 9:46=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> Hi Dario,
>
> On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
> >
> > This series makes the clock framework account for the parents of the
> > critical clocks and of the reparented ones, and adds the
> > CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_UNGATE flags, following what
> > Linux does. On top of that, it adds the video clocks of the i.MX8MN.
> >
> > This is v4 of "Support display on the BSH SMM S2/PRO boards" [1],
> > now split per subsystem as requested by Fabio Estevam [2]. This
> > series does not depend on the others. A branch with all of them
> > applied is available at [3].
> >
> > Tested on the BSH SMM S2 PRO.
> >
> > [1] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@am=
arulasolutions.com
> > [2] https://lore.kernel.org/r/CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=3DkA0h=
zCFaAMK7DvHg@mail.gmail.com
> > [3] https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v4
>
> This series does not pass CI:
>
> arm:  +   popmetal-rk3288
> +binman: Error 1 running 'mkimage -d
> ./mkimage-in-simple-bin.mkimage-u-boot-spl -n rk3288 -T rksd
> ./idbloader.img': Error: SPL image is too large (size 0x8800 than
> 0x8000)

Reproduced with the CI toolchain (kernel.org gcc 14.2.0). The flags
were also compiled for the non-CCF clocks. Fixed in v5, which adds 8
bytes to that SPL instead of 136.

u-boot-spl.bin, popmetal-rk3288_defconfig, gcc 14.2.0, limit 32768
  main      32715
  v4        32851  fails
  v5        32723

>
> https://git.u-boot-project.org/u-boot/custodians/u-boot-imx/-/jobs/187029
>
> Please make sure v5 passes CI before submitting it.

Done, the whole display series on top of v5 passes the Azure pipeline:

https://dev.azure.com/u-boot/u-boot/_build/results?buildId=3D13892&view=3Dr=
esults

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
