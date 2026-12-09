Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAD0606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g7s51AQN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8TJ1L4p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C265340C01;
	Wed,  9 Dec 2026 20:29:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id syByExB15Vlc; Wed,  9 Dec 2026 20:29:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B2D440BC5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796848190;
	b=TzwWZ6H09TcUZsnT79G2rghkf8UQRuvil6RgfXMizo1ojldzhNrTzZnPzGxHjKGsH89M
	 6Maq9stiCkRnACZPCH8KwZWUSmuHYuoMcwJq+c4nMEBH9YSyXyDdCzsOLkzM7sV0TP76k
	 ROYYb6tLA3OHno2qcW6t7xkOy2PlNX9weYP0ymN5XpOZrb7Y1sP6DGOMGbiC8IDuGHaKs
	 afWHXFy5brEaee5D64TBEV19Y54WvCL4yZf8m4PLtloo0HZYc1IylXlBmhrXK/f7Lli8r
	 i80LomQXOMIUgTfNy5UfxZkfeHrZRDkCgVX2bHzQf29vnFt0vU3iq60osTZJBugR0hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796848190;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jGjx5KoqnToC/eRPC7ESpt085vCvjzVCej6yekr+ruE=;
	b=iiJ/SzxrDzP4NdiqjbyXLFbFCYcyjENq23YAXqH2OqjcAFakkNZFsDFZxhWi9czHfnTD
	 SUn06PkQoH9bdDog4cDaHaruJP939Z8GzOL3HAB/+Vz+5hkPYBpiMvVoer89EkV2fBBmt
	 G941IB9DMLCuXhi1WFyrKug7KH2LVlcwnR+1Mbm1X3Rqc5J5FsZ8eV3++DJRF3EAixRZa
	 sjRRtiGIvYx3c2HVBPVxE/GiULlPXoA2ynvagEXMKZBp1pZONRFeUGH+qFai0++YUxjfi
	 Pb6qtDm/LMBSxnmanQokY/VWkgw69VcHVkEIZ7OvKk4kRVcSkzogd8D884q4VLSBGLA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796848190;
	bh=jGjx5KoqnToC/eRPC7ESpt085vCvjzVCej6yekr+ruE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g7s51AQN5wFl8u1eSGKjD4NQidkuPMVX4fA42yq26P5dYIt2RvYmyw78SpGHgtY50
	 lMo/9iwimi6dlQwNBXB1enX1DSXq21G8hbBwVxBBq2v/pz4VFieYfJMifwwnvRuBwK
	 4vjZdOdD9XI7ZDXhhgEe7lWZ7jbDFTqfaerpABLp22HA1xK5CzMmuVKuDBqvq6LOhx
	 wJTVa5oRrW48Q1oPxWCksayR9jgADJ6bfjhVvDy/HPswiNhrSUmUPOHJIcBA76vCzJ
	 rkZPSh8rnZuxr3P0WATDy1WscJFxEnMsKPKBk7+02c+o9+8XBGVwvvcxWiU4ce2lbt
	 bCTEm9c1Axxtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B2D440BC5;
	Wed,  9 Dec 2026 20:29:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E0E61BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:29:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 039D182C3C
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:29:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TAVsFrLEkAiO for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:29:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2E58D827DD
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::92a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::92a; helo=mail-ua1-x92a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=p8TJ1L4p
Received: from mail-ua1-x92a.google.com (mail-ua1-x92a.google.com
 [IPv6:2607:f8b0:4864:20::92a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2E58D827DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:29:46 +0000 (UTC)
Received: by mail-ua1-x92a.google.com with SMTP id
 a1e0cc1a2514c-996eeadfbeaso767368241.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796848185; x=1797452985;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jGjx5KoqnToC/eRPC7ESpt085vCvjzVCej6yekr+ruE=;
 b=p8TJ1L4pBFAw5AolNeQMSup4W1/I2vnI1vevgXiyZcY8NP66v2ggIVZhxnRfaktHEk
 FcSiiad2qsUKdrB/lUY/hYU/rIpymq3n4sJh78px1mqWkqjHtivZmYYRQsu144VyvrCW
 TOQRHQaU5tAXxTR2gGP9qEeQpfsap+5fgqkmAYZ5m4GPGVRQ6WFyt1bm4Rwy3nw5wbkX
 GhRpPtPweR9NFXBvPMchh5nq3D5wtOUxOnUR4DcELPo6TTMI4A99hgETMqVMqe4alQAI
 OGqVWZ1jIbmGFMkMzIkU4VMbtHWR+MCw+ZBRht9bP3X5F9elIaQEtE9daVnkv8vBzQs/
 MS7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796848185; x=1797452985;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jGjx5KoqnToC/eRPC7ESpt085vCvjzVCej6yekr+ruE=;
 b=SMNs1V1FmV+3akkHDClPPtYOn4WzQyb0kWG3V0UTGPPJu1gPVKba5oAUkRkvqx3fJB
 kfgba7AuiI1Yj1yEbaViE9ImZLOMUMkqxIi1svfg/d0QmU1Zs8GM6/A79CTk5yVjyLKL
 zxofpmhjEsR4z3RZbmNquQ73oG4YrwvrLPyD+3NSnSDV2uybbYMQSWPZq8QVtOuC56am
 sREQaJBQEcHfBGGqiBLJEpK4+wS1gzwSPs1ZG6rlpnYPDLkEqYYxK1c2Kfj6ZrUk5B7H
 +G+XU8al57AvCi5uQafco3CDPkLM8GqSzeg5K4yaKdBo9RKUAncgxZQCwqPIhhhg8q6Y
 9d2Q==
X-Gm-Message-State: AB4q+uGyYTVL1itRsZxyaI2hI/l5GdieUd5fBidpuyTt0+1xwBY/x430
 HD/oZ+2i03BDQJHcCCaI24yFhbf9TlRodj4WF2iOz+h/gFCGo8lcuvUkYv6xsfdFlScYD369bCN
 Q/stw0y/pj/eNlhlchgCbkpfkbuAqlrg=
X-Gm-Gg: AZFdTZciP2vkvdnDj6spzeh1dg3/DnEh0FYz15RuQCsAhJ3zPoheJvwDxTx+fMBJx+3
 BDLrSVVZY0nsNMJWiNZ9zUqqYXl8HMYFQ7Dz8Rb6mMK2TWIGZd/X4k951T+62u5lxigk8V+SRbI
 blPuqGDqIg1meevN+QyxQ7n8zq9omZYl9xffKj83dDp5eC86dm9A8qhonilOv+IpKSL8wEzKtgq
 X8prkIUG7hPfbYldKlFWoBVEAeUh1BRPXe9/uzFHF7VUGRBAoGUhw7CJx7VPDjdv1EzqChWDiDv
 08aAWA0ZNhoLbac4eGC8lGELy6SC/lzphKkqRaLe5vpfmvJk5SsJL0Y4lcnGMqvX2nCDRPTSrs8
 n2h4+10azxbPYg8yr+JwbBNctm6PMZOMrBZ1yrxtrlZ2RtvPb8W0Ip2A9Y5VgAr7XN9gKNU+Ayb
 2jZNN484Oc/4irS+zc2glqd36fqgCIV3uIsMuz4poUn/Qhd/YjLZckS7Qf6fM/qFS0BU/Dt0sc8
 7zluLzqZypjXNWOHag/bOeW85HrpVw=
X-Received: by 2002:a05:6102:3914:b0:7c3:c0b9:9028 with SMTP id
 ada2fe7eead31-7db48ff8ba7mr1876240137.24.1796848185506; Wed, 09 Dec 2026
 12:29:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208035249.264075-1-dolphine1209@gmail.com>
In-Reply-To: <20261208035249.264075-1-dolphine1209@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 9 Dec 2026 13:29:34 -0700
X-Gm-Features: Aa3M54oW3fg0avI7C6vWidRLkzjoRgCf0-4RDwsK94_0rkqbhfd7bVJBmgC8a0M
Message-ID: <CADvTj4q1OsO2qvXOqEzA+-REewMYh1EstAr878NumVhcxqQi2Q@mail.gmail.com>
Subject: Re: [PATCH] mtd: rawnand: fix Toshiba 43 nm SLC detection on GoFlex
 Home
To: Shi Liang <dolphine1209@gmail.com>
Cc: u-boot@lists.u-boot-project.org, dario.binacchi@amarulasolutions.com, 
 michael@amarulasolutions.com, trini@konsulko.com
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

On Mon, Dec 7, 2026 at 8:52=E2=80=AFPM Shi Liang <dolphine1209@gmail.com> w=
rote:
>
> The Toshiba NAND on the Seagate GoFlex Home returns the ID
> 98 da 90 15 76 14 03 00. The TC58NVG1S3H entry matches the first
> five bytes and bypasses Toshiba's extended-ID decoder, which
> previously selected a 64-byte OOB and a 1-bit ECC requirement per
> 512 bytes. The five-byte match instead selects a 128-byte OOB and
> an 8-bit ECC requirement per 512 bytes.
>
> Add an eight-byte entry before the TC58NVG1S3H entry to restore
> the correct geometry and ECC requirement for the GoFlex Home chip.

What's the complete model for your chip? Mine is TC58NVG1S3HTA00.

I guess I should also use a full eight-byte entry?

>
> Fixes: 1dee9a4539b7 ("mtd: rawnand: add Toshiba TC58NVG1S3H")
> Signed-off-by: Shi Liang <dolphine1209@gmail.com>
> ---
>  drivers/mtd/nand/raw/nand_ids.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/mtd/nand/raw/nand_ids.c b/drivers/mtd/nand/raw/nand_=
ids.c
> index 966972beca2..62ab77c0fdc 100644
> --- a/drivers/mtd/nand/raw/nand_ids.c
> +++ b/drivers/mtd/nand/raw/nand_ids.c
> @@ -32,6 +32,10 @@ struct nand_flash_dev nand_flash_ids[] =3D {
>                 { .id =3D {0x98, 0xd1, 0x90, 0x15, 0x76, 0x14, 0x01, 0x00=
} },
>                   SZ_2K, SZ_128, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_5=
12),
>                   2 },
> +       {"Toshiba 43nm SLC 2G 3.3V 8-bit",
> +               { .id =3D {0x98, 0xda, 0x90, 0x15, 0x76, 0x14, 0x03, 0x00=
} },
> +                 SZ_2K, SZ_256, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_5=
12),
> +                 2 },
>         {"TC58NVG1S3H 2G 3.3V 8-bit",
>                 { .id =3D {0x98, 0xda, 0x90, 0x15, 0x76} },
>                   SZ_2K, SZ_256, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8, SZ_=
512),
> --
> 2.53.0
>
