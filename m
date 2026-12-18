Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDCA606A331
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sVTy2G5i;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syfD/z7s
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B216E40CA0;
	Fri, 18 Dec 2026 16:44:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3FqRhS294H-i; Fri, 18 Dec 2026 16:44:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0BF9F40CA9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797612284;
	b=qAXzfDQ+JL2JjBU2Wrn144RKqy8OFriKHqiBxh0ZYEw4UARTtSM2BgctifJLlsXkPZFM
	 Jde6sSGRrVeSONbl3/ZDAjyhhDTc7LvXr3ppFfg/OgByuXzrLQ5/d6O4GAGef0cWLHXeL
	 zGsl14Mpll/kO2H6Ks2GtYj8VLWziXPfFPPJvHt/T+gXlowyyVD9GaJrBnIOy39tpZMmC
	 IlcK3aiNDRpxpS2rqiz1D6FxjYCJ8Q8oPnXQLSUrsh23c/MDgxLX83eaYCg/IUMFlH4g3
	 IAmknVEOTC/3Jt1CKHHWlx5vKTxsr6ibCN5jPOMgd4DlaUY1KQqqsVf9IkP2Hu/cR1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797612284;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZcualQEVivmGvxAaWQWop3F+0XD4y5+MaDwXrV581qo=;
	b=N3k8GuXPHTXNheWMT9qAvufkIYMQrLojx9OFDjFeCc7J1CISh6eQj0Lpr880P5uusMNr
	 /T7UNhev9lRNQFfxyTMoQMrgAZboU6f6KKaF2vNHS+bnBmyVDDg2KQ/P/tLqT2GapkfEJ
	 acbFJvRJ4tDeCY3CoS6Q7EutHVH8gVS7PmuNLN2KihwSlgcvCgUkNILn+YlAVDoGNd2J9
	 W9oP1ygYbR+j2xM0mQLJHquPwGG/2LjzBkTJYqeKD0KHiydcifyDo4/FIG4m0NjggMxbL
	 RXMWRZbZUkJ8o+1g6kP/SfdUJFUufm29VSeW5IqpHnYDWcU8duKZc5YVXYJVM8ZaDsg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797612284;
	bh=ZcualQEVivmGvxAaWQWop3F+0XD4y5+MaDwXrV581qo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sVTy2G5iBVQpzcknk6r9p/ZFazKfvCZdVHUxo4uAWF7g/wG4FOqsNSbziTSCoIvqz
	 dMH3IQ5Nw4sjBIxIWYGV7DN9m0dnAn3T1wZz6EyWEdG2YwGPnIjZgn6En9HkI7GfeG
	 4CIajwUMW8AV96sgL8SDv4NjEGNChmgBh/UGUUv6hPlXvvVBzE7yrVE92umIOLXw+W
	 8am4xDNX3fcWjikgkOvhhm3eYqpbTTWKOEtu9QmgiYqJe8vwUN4FVEjK/GyvPbcz1E
	 x+QzzU7sZkGmD5VtvSDh1yCi3WbksVVtq34dmNG7DRJAsbxF2NWuGV8v8ZCLUlEY2q
	 rIxYz6NOB5XFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0BF9F40CA9;
	Fri, 18 Dec 2026 16:44:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 77D48169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:44:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5DC9060616
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:44:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FZhZXF8SuyqB for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 16:44:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 623FB60658
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22d; helo=mail-lj1-x22d.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=syfD/z7s
Received: from mail-lj1-x22d.google.com (mail-lj1-x22d.google.com
 [IPv6:2a00:1450:4864:20::22d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 623FB60658
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:44:40 +0000 (UTC)
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-3b0967fbe4eso21265381fa.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797612278; x=1798217078;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZcualQEVivmGvxAaWQWop3F+0XD4y5+MaDwXrV581qo=;
 b=syfD/z7sYFcFDI8knTReztROgOCmW1A5CpbrUq8rUoVNAv2cohYBbbj8N15uNwUllI
 om4P3dJRwg9pN42PKgZ1iTGBEwHGgHQzwbyOD+TscDfaDqFFOmuaKCDsKNR6GNiMouyV
 OIaVo9AyaauVNtlzf4UZ4ezl530rrpJeqpWJonSvEmHRBiN+RlwX28yVDwPiuT1l0Ovz
 4L1zXuZ5MvPbUnrt0z4jEtAMy97Dju9ejR7sbmdSg34haV3BkbU1A91d0nxogUZ53kiZ
 ub/ZYXQqZF0dcfg6syFkTVBNFL7nTnhRRHoJQU9LC2RnkI2pxzNMmqm/oMw1DPNe/RKS
 8F+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612278; x=1798217078;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZcualQEVivmGvxAaWQWop3F+0XD4y5+MaDwXrV581qo=;
 b=moN8rU2cQZxszWzz+z5iqp+d+9nObgGsD87SWHgN0M6Gf7q04CU/X7aQiYB037khkp
 s4gdLpG3sg1uELd5FckKvdd7J7lhDy4fMddirpOFO1FksBqqaaobsi/QAOIWW6U/xfEu
 vl/i8e4uqSb/ST/SthPHRe9HcVCyo85tVRwAtz/kkCsgPULKrcXIjW8uvYQUe3lgxWp6
 J+wtXx4jbusXIOYGnm1Jdd4rF5BdQ71O2nYVgVFQAbG5zSObHSUpX48GAENFArCzJXdB
 w7IqxXJ6wpwU0EFGb1hxrOHoF40jLxePdC51ZdgJyMume/Cxb9kOXU8UJ4RIia3U/Ykm
 J/7w==
X-Forwarded-Encrypted: i=1;
 AL+hErETi2PUTLYUBBwvKoUHC+dZ2+RpKFBD5EylVHFbGhfemdGurBkpumxUiUcxl6QZDAibNCTzyS8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGsFQjVxQipe22bsZLinHDK8mBoa/Wg/GnDJnUHMf8N38sRBdDT
 Qu3P24x1SPfE3YnBWQLLzP5WKhwHOGhaKnX9XenL6+vtqGKoLy81cQtBatHa5ksz1nhXSkJ2eLb
 ijkuTy8cp1THVgp0SU96revoBhfU/xKw=
X-Gm-Gg: AZFdTZdHKrEgHWaCdtRxbY6e7S+FE3CsMWo1CTNILgx3Awu0klXand9WmhZSJAc4zTx
 YvaVwKMwFWCUEIHXO8aAQeS6pjFe1Y2c01Z8h3eOWKEgjMnmyU3WAQ74sCpI8z4c2dteunZmFis
 YM1otzWgIUFFRwXSbqV09GHJa5FQ5ZAItMvXhx0w2/z3fhgjsfkpjopRDeh8ftI4WRe2KkIlOpC
 ojtsFECDTE5CbGhoRwHMBctpjhcDcgRHEMAST9oeDrtefM97vO13MY/JfZVZ5O6kXcN2qWce/c1
 +FyF+f9dNGjvHFC7GXwgQvY95ifN8YfGjKIiMLJWdt6ltm3lPHhyrLoijyYN+aTHHZw/KG0+HRF
 WocdgD0W9Ejrmwh6KcLHoXor1yS7pXWr5/aNVxKSwycz9OfblGo7m3PXhHJG59b1rLUpKTQ8pLC
 fe8ITKwaitxurf2yX3wu293Sohe1AzkJoWC1cbEqHH2x0kTm8=
X-Received: by 2002:a05:6512:3b94:b0:5c5:6a89:8afe with SMTP id
 2adb3069b0e04-5c56a898caamr839335e87.17.1797612278007; Fri, 18 Dec 2026
 08:44:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-imx95-libra-upstreaming-v1-0-ae0b61c9e75b@phytec.de>
In-Reply-To: <20261207-imx95-libra-upstreaming-v1-0-ae0b61c9e75b@phytec.de>
From: Fabio Estevam <festevam@gmail.com>
Date: Fri, 18 Dec 2026 13:44:25 -0300
X-Gm-Features: Aa3M54p5bVzdTTwbEyHCT3x9l9cnemEQ6GOzFlV4Dj2nWDwaxslIX4-o-G7o_j0
Message-ID: <CAOMZO5CMAo4KNtpUL80LdJoZ8J1vnAecPazj_Pap3ZJngg2cLA@mail.gmail.com>
Subject: Re: [PATCH 0/3] board: phytec: Add imx95-phyflex-libra-rdk
To: Benjamin Hahn <B.Hahn@phytec.de>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@lists.u-boot-project.org,
 upstream@lists.phytec.de, Tom Rini <trini@konsulko.com>, 
 Stefano Babic <sbabic@nabladev.com>, Johan Jonker <jbx6244@gmail.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Joseph Guo <qijian.guo@nxp.com>,
 Peng Fan <peng.fan@nxp.com>, Alice Guo <alice.guo@nxp.com>,
 Ye Li <ye.li@nxp.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, Yannic Moog <y.moog@phytec.de>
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Benjamin,

On Mon, Dec 7, 2026 at 12:22=E2=80=AFPM Benjamin Hahn <B.Hahn@phytec.de> wr=
ote:
>
> Add i.MX95 phyFLEX Libra RDK board. This is our reference board for the
> FPSC SoMs. For this configuration the i.MX95 phyFLEX FPSC Gamma SoM [1]
> is used.
> For this board it is intended to use OF_UPSTREAM dts. The devicetree got
> accepted on the linux kernel mailing list [2], but is yet to be merged in=
to
> master branch.

Either you add the DTS temporarily in U-Boot or wait until it lands in
dts/upstream.

As is, your series fails to build:

make[2]: *** No rule to make target
'dts/upstream/src/arm64/freescale/imx95-phyflex-libra-rdk.dtb', needed
by 'dtbs'.  Stop.
make[1]: *** [dts/Makefile:86: arch-dtbs] Error 2
make: *** [Makefile:1439: dts/dt.dtb] Error 2
make: *** Waiting for unfinished jobs....

Please make sure to build your patches.
