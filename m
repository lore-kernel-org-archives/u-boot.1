Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A94C606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=biZOJjEG;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WdcSGTlO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CAD6740D52;
	Thu,  3 Dec 2026 23:21:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n4Lm03rHI1LO; Thu,  3 Dec 2026 23:21:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BFF0140D43
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796340113;
	b=hs3zwzH4yEagbg1Ig3yx50w3bmPvZXxyJYtbhZP4KPk+teQSceumFLJaXGuyaKbi4zW9
	 CQKIISHtmY6xiAzx8E6jePzBLSgCFtDqB6v/sMML7KwdayvpAtUU/B5unQaaQTg1KK4qU
	 wlnloQKRiCdtYQDUugdgCUvvM1GQYWZFLAr+zMy0TqqQbtt5iVdW9OeTJfIKnul6qn+we
	 xwojPTEUUfoVaspJRoBaZZMA4FessHLAkdSOZ4bHB34UAAEGp/yAgJ6RKvqMvkGPjxRbi
	 R9xjyUhcmlKoy0TAWuCDoS7nqiX/MlnpAu6T1Qu+IeE4ieO9jNY4QH1eVuXuSG5jIRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796340113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=bpFQru3ExCpUGaaCUevwByVnH1OgBz4adjudc73VaUk=;
	b=Y0KXEZK7AdXrF5bY1Y3q+zfzmvNKHq7kJxSkj5GKAk6h9CmKoDaC0uHiF+6Ui1NRX3/q
	 J9hiJx5iy7JaeJdPC2kpUEq48x52VC5WRXUxSwIBgFE8CAd0QF7oe3jL4uaCp/VpT8xes
	 6UEr3FB5uvehgPkbI1KzHWLEtoIududiuJjxyrB7d4/DEx9K6mHdlZTBZj67f+5w3E4TR
	 xCI5i2yWbAxIAAW4m6tQ1tFUAPOH3ZOOII6ZPr6iXQ6Rk/WxWkX98t9BaPg4xssWjwzLx
	 EkZKLPboY1JYZy4fE1JRxilnLRbt8u3NEleX9jszUVUw5MEOafMKCTIO8of8A04GCzA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WdcSGTlO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796340113;
	bh=bpFQru3ExCpUGaaCUevwByVnH1OgBz4adjudc73VaUk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=biZOJjEGhn24iYQl6tvBMU0qQZWx57MSkG/D8wef9d/EigpnEPSA+z7XWIsXV/5gY
	 Xq2+ERNZ/dElkRSd7vrNPxALsTJFx1H6yE2ozhZAjpU/IMBq+3r1dI4IIFE1nOUv5d
	 3HHS1pFEZM0Gd0Zi2eJ4crYDEcpbWR1LQRxKubXfsed3XDbWBtRCfAjiFeHI6p3weo
	 aeqhyanmLnQ5cd+yL9dyYfKnzUN+yUMViZiunNo+XkK1Eyr6pnL5n3wEWTciVTJmld
	 0YzmsNi+YPaVzQKu2CdrMp1SSj1IaySJd3HjjF/LHpdM0y5hp0wD+GAXq3Mh08xbLe
	 JrzPQycyIZ02g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BFF0140D43;
	Thu,  3 Dec 2026 23:21:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 93CC8E0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:21:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 84FC040D43
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:21:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4WWaTJFxPAbS for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:21:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 669C340D41
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::8"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::8;
 helo=mail-oi2-x08.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=WdcSGTlO
Received: from mail-oi2-x08.google.com (mail-oi2-x08.google.com
 [IPv6:2607:f8b0:4864:32::8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 669C340D41
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:21:50 +0000 (UTC)
Received: by mail-oi2-x08.google.com with SMTP id
 5614622812f47-56d3169ad31so53625b6e.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796340109; x=1796944909;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bpFQru3ExCpUGaaCUevwByVnH1OgBz4adjudc73VaUk=;
 b=WdcSGTlOfZgrbpBP1DTYXy8OBD0Fdt7VEavIPIKyDArkyzXqUqiuQSLqfziGwsQxOl
 2N8jbhAPM2qXcq0zqhJYLkIpupUQY12JAxVCxQSs4MlVsUdvYMFQ8jQ23c5nmolL0Y4h
 NnwXygbNc2nxsTpGP0MW0Hp+V8/p+93yPhiD0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340109; x=1796944909;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bpFQru3ExCpUGaaCUevwByVnH1OgBz4adjudc73VaUk=;
 b=WVlRKpTnL5VCzhbbMy5icZklyj8d9E+St7etoR8tEMIrBB3LUlYWbmftxHlPW+IsDD
 6STJ9djH+8LYhLCzB04Jd8sRFTI2YhA2YRL1ba5w8NzZF7daPfxiY+0j6IQjqygC6/KK
 2RIH/ELGU+GN8cXbcuq7gzg8QHWv353lRtg35WHTBteZp7vMRraY5/K46gjeRIxtgJTj
 x45TU2a3BibKoMGRezSRLkzOiCfyEs4y7XKnK9febxbwcnGEcjpZnvPkkY2+GwJdBYyg
 rz/6iT/jOUPvjdZNaLOVLVDGdNpG7sSd99/EDEPWqniZ5TykgEx+43qcSeOV19184/qI
 clpQ==
X-Gm-Message-State: APuU4Z/ZquCVVDDOc12ANAB8lcFHuU2o/3RCS3MYB9KWjIPWOF/DlcVl
 Kn/seiyvyV+Gnahh6Gu8eslj+FbJh51plxlFMJz0SyOP1314mSYXdnfh3ShsWy/Grxo=
X-Gm-Gg: AZFdTZe2vkJ/GZJ0uuSZq3hjW4b7mFsyigo2jqdWGFY7ByaSx/yfMhZWMcddUl/Xo3P
 /yUuhzAAO48XBE27BNAwyoh6RaYvjWSzui8nwEJ2rQkW/uBXp/1jVn65bLpikJN0hUdJsC5w+6D
 /ScvcDw6gcfeJLaAkwCyE7hpEy5ha3Vbfz3UvLjTkb8pqpBur8h7yMXjXZMZLI4RE9tMeU5iqz6
 3x51iNrODKZtP2Fe2U6MSj2g2odwtFG1Vq7/ijPhNZ0WQgbwsc9blhO1b+PHsdLBzbMjs5KhAzV
 xPKlyqN79F6x1UsiWETi3rJiezYWjadHQsA9v4b+ZtMxUGWj6HXsooFONdiH6HTEvb366qAWkNA
 L8nYDFU80wqUTjwl9HewTKBR5sSsSicLElGKL2duTKM6YW3gQWFu/xenK79Wy4+78u+pFYlHxZv
 uExhiNKdK8vmgrmhBFcUGq+LzA1SJEgO6XzXMAJZ2T7dnXMQtHtXpj9BoIMlifozRbiuf12mc0m
 uor7gDS6fDG48n64+9aU4rOVVHqzIN+OKfkYualgBtwoD6lTfAE1bSDHR9eqpj8IaJa48bjgot6
 S+V5BOFcvTi87ZosWoH2dVhQ41FbTD12ejsC61vQDHo483jxkoD+JkfANv853sjmNrFaBA2uNXn
 NSRcTvvyiI3r5HLNx680nwzkCB0lExliLWFIKL+LIfSQG0Q3hlaakAiV0OBzHsI5Yutw+ksSQTS
 n4qYZcE5QaJfhVx9ROWNZ0QP7bFMD1dA==
X-Received: by 2002:a05:6870:9f87:b0:49e:670d:78a9 with SMTP id
 586e51a60fabf-4e3d80b0ddemr69201fac.57.1796340109442; 
 Thu, 03 Dec 2026 15:21:49 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm128635fac.13.2026.12.03.15.21.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:21:48 -0800 (PST)
Date: Thu, 3 Dec 2026 17:21:45 -0600
From: Tom Rini <trini@konsulko.com>
To: Vencislav Atanasov <user890104@freemyipod.org>
Cc: u-boot@lists.u-boot-project.org, Janne Grunau <j@jannau.net>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Michael Srba <Michael.Srba@seznam.cz>, Johan Jonker <jbx6244@gmail.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Honbo He <hehongbo918@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Mark Kettenis <kettenis@openbsd.org>,
 Stefan Roese <stefan.roese@mailbox.org>
Subject: Re: [PATCH v3 08/13] New SoC/board: S5L8701/N36
Message-ID: <20261203232145.GA1913204@bill-the-cat>
References: <20261114-s5l87xx-v2-v3-0-083bd20d8ded@freemyipod.org>
 <010701a1dadd7890-e99508cf-cf4f-4a49-93cf-9b899353d12d-000000@eu-central-1.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="lm9yukOH3DHUnGJF"
Content-Disposition: inline
In-Reply-To: <010701a1dadd7890-e99508cf-cf4f-4a49-93cf-9b899353d12d-000000@eu-central-1.amazonses.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--lm9yukOH3DHUnGJF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 14, 2026 at 04:21:49PM +0000, Vencislav Atanasov wrote:

> Marketing name: Apple iPod nano (2nd generation)
>=20
> Signed-off-by: Vencislav Atanasov <user890104@freemyipod.org>
> ---
>  MAINTAINERS                             |   2 +
>  arch/arm/dts/s5l8701-n36.dts            |  26 ++++++++
>  arch/arm/dts/s5l8701.dtsi               |  62 ++++++++++++++++++
>  arch/arm/mach-s5l87xx/Kconfig           |   2 +
>  arch/arm/mach-s5l87xx/Makefile          |   4 ++
>  arch/arm/mach-s5l87xx/s5l8701-otg-phy.c |  56 ++++++++++++++++
>  arch/arm/mach-s5l87xx/s5l8701-timer.c   | 109 ++++++++++++++++++++++++++=
++++++
>  arch/arm/mach-s5l87xx/s5l8701.c         |  26 ++++++++
>  arch/arm/mach-s5l87xx/s5l8701/Kconfig   |  12 ++++
>  board/apple/n36/Kconfig                 |  15 +++++
>  board/apple/n36/Makefile                |   7 ++
>  board/apple/n36/n36.c                   |  19 ++++++
>  configs/apple_n36_defconfig             |  31 +++++++++
>  drivers/usb/gadget/dwc2_udc_otg.c       |  16 +++++
>  include/configs/apple_n36.h             |  15 +++++
>  15 files changed, 402 insertions(+)

This one introduces a failure to build on evb-rk3229 and other
platforms:
       arm:  +   evb-rk3229
+(evb-rk3229) In file included from arch/arm/include/asm/byteorder.h:28,
+(evb-rk3229)                  from include/linux/libfdt_env.h:15,
+(evb-rk3229)                  from include/linux/libfdt.h:6,
+(evb-rk3229)                  from include/fdtdec.h:17,
+(evb-rk3229)                  from include/dm/ofnode.h:11,
+(evb-rk3229)                  from include/clk.h:11,
+(evb-rk3229)                  from drivers/usb/gadget/dwc2_udc_otg.c:20:
+(evb-rk3229) drivers/usb/gadget/dwc2_udc_otg.c: In function 'usb_gadget_re=
gister_driver':
+(evb-rk3229) drivers/usb/gadget/dwc2_udc_otg.c:293:31: error: 'S5L87XX_INT=
MSK' undeclared (first use in this function)
+(evb-rk3229)   293 |                 value =3D readl(S5L87XX_INTMSK);
+(evb-rk3229)       |                               ^~~~~~~~~~~~~~
+(evb-rk3229) include/linux/byteorder/little_endian.h:35:51: note: in defin=
ition of macro '__le32_to_cpu'
+(evb-rk3229)    35 | #define __le32_to_cpu(x) ((__force __u32)(__le32)(x))
+(evb-rk3229)       |                                                   ^
+(evb-rk3229) arch/arm/include/asm/io.h:195:49: note: in expansion of macro=
 '__raw_readl'
+(evb-rk3229)   195 |                                                 __raw=
_readl(c)); __r; })
+(evb-rk3229)       |                                                 ^~~~~=
~~~~~~
+(evb-rk3229) arch/arm/include/asm/io.h:183:38: note: in expansion of macro=
 'readl_relaxed'
+(evb-rk3229)   183 | #define readl(c)        ({ u32 __v =3D readl_relaxed(=
c); __iormb(); __v; })
+(evb-rk3229)       |                                      ^~~~~~~~~~~~~
+(evb-rk3229) drivers/usb/gadget/dwc2_udc_otg.c:293:25: note: in expansion =
of macro 'readl'
+(evb-rk3229)       |                         ^~~~~
+(evb-rk3229) drivers/usb/gadget/dwc2_udc_otg.c:293:31: note: each undeclar=
ed identifier is reported only once for each function it appears in
+(evb-rk3229) drivers/usb/gadget/dwc2_udc_otg.c:294:31: error: 'IRQ_USB_FUN=
C' undeclared (first use in this function)
+(evb-rk3229)   294 |                 value |=3D 1 << IRQ_USB_FUNC;
+(evb-rk3229)       |                               ^~~~~~~~~~~~
+(evb-rk3229) drivers/usb/gadget/dwc2_udc_otg.c: In function 'usb_gadget_un=
register_driver':
+(evb-rk3229) drivers/usb/gadget/dwc2_udc_otg.c:330:31: error: 'S5L87XX_INT=
MSK' undeclared (first use in this function)
+(evb-rk3229)   330 |                 value =3D readl(S5L87XX_INTMSK);
+(evb-rk3229) drivers/usb/gadget/dwc2_udc_otg.c:330:25: note: in expansion =
of macro 'readl'
+(evb-rk3229) drivers/usb/gadget/dwc2_udc_otg.c:331:33: error: 'IRQ_USB_FUN=
C' undeclared (first use in this function)
+(evb-rk3229)   331 |                 value &=3D ~(1 << IRQ_USB_FUNC);
+(evb-rk3229)       |                                 ^~~~~~~~~~~~
+(evb-rk3229) make[2]: *** [scripts/Makefile.build:272: drivers/usb/gadget/=
dwc2_udc_otg.o] Error 1
+(evb-rk3229) make[1]: *** [Makefile:2218: drivers/usb/gadget] Error 2
+(evb-rk3229) make: *** [Makefile:179: __sub-make] Error 2

Please see
https://docs.u-boot-project.org/en/latest/develop/ci_testing.html for
how to trigger a CI run for v4, thanks.

--=20
Tom

--lm9yukOH3DHUnGJF
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxH5hQAKCRAr4qD1Cr/k
CkOFAQDqeMyJduEvtPeTktVNwOOF/XqQLYUPG9G8N20XQ7K0HAD+Px/gW1iU8hbo
qRZcFnr+WXEHv9PoHw/Od/1861a2gAo=
=kVy4
-----END PGP SIGNATURE-----

--lm9yukOH3DHUnGJF--
