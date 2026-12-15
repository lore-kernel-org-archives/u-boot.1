Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D604F606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xkWbtCur;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=PhQ/8CgX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B301D80D1A;
	Tue, 15 Dec 2026 09:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FZbb9bt9S4Lz; Tue, 15 Dec 2026 09:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0B52780CEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797326791;
	b=V6w4AxIO2qb/1hk/QJw7aHeXqI6LQ86CcjujufGUvuUfBF+xLz+BV9iO/YUlOtEB+l+L
	 faYVE7tOLRm4Xy/ETXHYyI7LjlR/ZEWp9Wx/2m30NLoYyPVDdifo7ZUAsqLBEH95uUKnF
	 zBz/mhcKs8itGzU4C1Y522mjnNGZueBMgFIKH6VOruwIqwjR1oShtHlAn+Vlq3QeKGDaB
	 hLLFOp74o3kjI6rEOsTQALQe6mbMv6qf1rBqrRZD6+wbSomVEMy0xmW8HDLFarJUBPvfV
	 ZITdv0X36FnPI1FbLNLamLdHD34BANNiKon6G7017gqUnXjlQHVAPa/m1SxVTxApB0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797326791;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MG5xUsLmRm3VC4/SIdGftgwiMGsb+y9+NMYUjUoiSDA=;
	b=U2fxCjfBNgaHX8EezirRYxlQVXUt+PORaWRf4UCNYBAbpPQFSBuMCUj6OjXb8hAGW5NV
	 eXah6vQl4HrEthXKzazyBPxuA2W2bGoCmFlKrPxv1tpWs4fJe8CkdQF+JRXtdiAdCZtgC
	 gg2BNv1qJs7Pfho0yiQBvzGFT/tVuVdzZFSvSvG5O1Dj4yAqNGWG9RxxWyw5egjXaNR1w
	 M7pA1/4b/45slTxf5YLMK5tA6RczuFqgUilWDz46FkCRoE7pRxWTWCOMC5E/n21vZb4J9
	 oBNBVF7LzRj/wMtjyOv81ZCir7t2f+/BrpOaZ1CGPiO4irCGUAhFmJAyeZeUVLwG/GA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797326791;
	bh=MG5xUsLmRm3VC4/SIdGftgwiMGsb+y9+NMYUjUoiSDA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xkWbtCurork6vrFv2ThIboiNfAuPUppNwez/BOpp1/6wxPt3SSrmCVTq1zXHpwyLL
	 Nt6bHwfIrRXvzf5YGgggguyLGFeFOBjos7eXBX5I1a2TQ6r/uVlxtClUJAotl8L39F
	 Q93i9kNF6VMkj/V/shg+cNf5rqa1e8Pd7wfBRVkImkLl7ERXT82duVHIl0YAt/ajL7
	 LbGmPPxOlPiqzZkMZIcUtKna3V93sBKw1hrKTW9MzE3QM14z3w7zh8zkzHmWXc9irO
	 InWG4b1h+N/H43okdP2PmhKDLEuNS6NZG0kFnBjK+M99rz4hpwY8ZIvJlTH64hEuge
	 NUsMnhFb0kFfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B52780CEE;
	Tue, 15 Dec 2026 09:26:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D3B91A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:26:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0320640652
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:26:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZNhog9Y8VAXO for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:26:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E3C48405CC
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=PhQ/8CgX
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E3C48405CC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:26:28 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c55e81a5ecbso97758466b.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797326787; x=1797931587;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MG5xUsLmRm3VC4/SIdGftgwiMGsb+y9+NMYUjUoiSDA=;
 b=PhQ/8CgX6yeRaVrXip3ETxScK7XRQ6fFxj+0ra1ORMDv3vTxBDcG9T2QOGYOE3KZJS
 Xmo0wJNk3cJ93izthlUb56EYd5WJa7fEdaDyfjAURS70CWLEb+CLkLTdC7mtStbrNihJ
 Cf3TPLjiFMPlG9AZdRAWm/DBv037K+N4dJpmAHNnuizOqjFFRYNg/N49Eh81ehiXYsyw
 Gi++we+tshY6oKzUz5i2g7+Gp9qmwFqbTzlI15peNK1N8ci8cxWMn3VC4jkdxRJpxc1C
 nsKqjsgV0wncMUnkyZVH74W641f/Ns7ZRL4d8aFiFK7ZAyAEHec1rHKGItjwHcxay0p0
 SFdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797326787; x=1797931587;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MG5xUsLmRm3VC4/SIdGftgwiMGsb+y9+NMYUjUoiSDA=;
 b=xC+e2uOI0HnYwlBhBCzx8DaR8rMOdCiJdRyaEsX+MVewveMiOpEBxtaUCdyyoaVb4N
 24MKyiw6ozRkIXe+9lFlxkRwWDg+mCGDgPN+8ix3I8WWyrr9+xnxLsRqndTa5Jyrr0yF
 Q2dzXSdJszGnfOqfXpXFtUDGfbVf86zUEEUKsaiaeD5QrUrEmJ1c8HUUrUKW067cJc0H
 /5uKDmyV0NDDN3YQ++dFSr9oOLHy7QbzjRf+sanBGQtk1jldkFYzz1j7tSPcB/0YYJcg
 PbQtHemcaSO5vN1oWFsmWmIZ6fVrv7Oj7Nn/+62rszGQJfhkRK4WY4yX2UfQN+fFNEns
 Fikg==
X-Gm-Message-State: AB4q+uE4sIKHVZHlRUpKzHYQ6bikqRBUrb/zKZHY0VfuQLoJ6xFDhZJ/
 +BW+Tn5tJs7Hvmvx73OPMbMtqXE+Q9m3ZO5kVMsr70p7eAnXhotddD0T34P07Ap7owFkzNsm9DI
 2p6PAz4trxkoRr90PISkGzn+ytQVI2fBt5C0JsuRr7A==
X-Gm-Gg: AZFdTZdpv7sO8sA/AUhMcCuITs4SgRIOvkZKog9TDdCn9VnW61f+xmPP8vbbTnyd6QX
 KoeNosUgJvA2g1JBQhXEdslBurTMIs6cvvjgQDtC83icAQO59v6/QAW02FAMaQVYN/qHrBnH/B1
 56sNN+Pm7l4NfilJb2WPKGcplJBBcKfVmR6ACr531MO7fQbj3n6tb8jqdneSp8uTWDTVmN4+QiP
 cerKWEOPnoroMH4aBktEXGYaf3eh6/fFd+sAKrdpHwr53A4zGfK44vNd9zIerxec5iIhzosTocw
 ghWG6rDybSMBS7guOYFotycCxaX0cW3+kKE7u3hjaPDrnyLuhozJP9sfabEJk82fdcIjzaZlhKo
 ISULd8nF0XEsXpEJDSNgnoSuPPcyQM/Z41qZLMFHY7JFBvibWogzXUDBAzI7P4iW7r/OrmbKzne
 dtxNxRA+wAPr1ZOZbI
X-Received: by 2002:a17:907:9618:b0:c52:5e86:a973 with SMTP id
 a640c23a62f3a-c55f3864613mr580638766b.16.1797326786294; Tue, 15 Dec 2026
 01:26:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
 <20261215-spl_ufs-v6-4-4059f4af7bfc@oss.qualcomm.com>
In-Reply-To: <20261215-spl_ufs-v6-4-4059f4af7bfc@oss.qualcomm.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 15 Dec 2026 13:26:17 +0400
X-Gm-Features: Aa3M54qNQmBQJwV5vrqWQSKS_uMulSJOePAgyyebBfEUfFgYnokg0EFUC3MIEdk
Message-ID: <CAKTNdwG9+dV4bp2noxN-K8vy=RCn5ncEOxpA0+hDa3yM-eV=Ww@mail.gmail.com>
Subject: Re: [PATCH v6 4/6] spl: ufs: add Kconfig choice for U-Boot location
 method
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, 
 Johan Jonker <jbx6244@gmail.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 David Lechner <dlechner@baylibre.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Martin Herren <sputnik@on-the-web.ch>, Julien Masson <jmasson@baylibre.com>, 
 =?UTF-8?B?SsO2cmcgU29tbWVy?= <joerg@jo-so.de>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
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

On Tue, Dec 15, 2026 at 10:23=E2=80=AFAM Balaji Selvanathan
<balaji.selvanathan@oss.qualcomm.com> wrote:
>
> Replace the single SPL_UFS_RAW_U_BOOT_SECTOR config with a Kconfig
> choice that lets the user select how U-Boot is located on the UFS
> LUN: by absolute sector offset, by partition number or by partition
> name.
>
> The sector-based path (SPL_UFS_RAW_U_BOOT_USE_SECTOR) retains the
> existing SPL_UFS_RAW_U_BOOT_SECTOR option with an explicit default
> of 0x0.
>
> SPL_UFS_RAW_U_BOOT_USE_PARTITION takes the partition number from
> SPL_UFS_RAW_U_BOOT_PARTITION, and SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME
> takes the partition name from SPL_UFS_RAW_U_BOOT_PARTITION_NAME. Only
> one of the three methods is used, there is no fallback between them.
> Both partition methods select SPL_LIBDISK_SUPPORT.
>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
> Changes in v6:
> - Split the partition option into separate number and name choices,
>   with no fallback from one to the other
> - Rename SPL_UFS_RAW_U_BOOT_PARTITION_NUM to
>   SPL_UFS_RAW_U_BOOT_PARTITION
> - Drop Neil's Reviewed-by as the Kconfig layout changed
>
> Changes in v4:
> - No changes
>
> Changes in v3:
> - No changes
>
> Changes in v2:
> - Introduce SPL_UFS_RAW_U_BOOT_USE_SECTOR to clearly select between
>   sector based or partition based lookup
> ---
>  common/spl/Kconfig | 49 ++++++++++++++++++++++++++++++++++++++++++++++--=
-
>  1 file changed, 46 insertions(+), 3 deletions(-)
>
> diff --git a/common/spl/Kconfig b/common/spl/Kconfig
> index c837f831212..279ba237da3 100644
> --- a/common/spl/Kconfig
> +++ b/common/spl/Kconfig
> @@ -1660,13 +1660,56 @@ config SPL_UFS_RAW_U_BOOT_DEVNUM
>           SCSI device number, which might differ from the UFS LUN if you =
have
>           multiple SCSI devices attached and recognized by the SPL.
>
> -config SPL_UFS_RAW_U_BOOT_SECTOR
> -       hex "Address on the UFS to load U-Boot from"

This breaks bisection until patch 6, because spl_ufs.c reads
CONFIG_SPL_UFS_RAW_U_BOOT_SECTOR. Please make sure you also test
intermediate steps in your series independently, so that issues like
this can be caught.

Best regards,
Alexey
