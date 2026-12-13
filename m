Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1042606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 02:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=koV6J+Yl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ix7LGs49
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1DA5360643;
	Sun, 13 Dec 2026 02:37:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sbp35cXzkZ_x; Sun, 13 Dec 2026 02:37:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 01E6360631
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797129444;
	b=XtJyJ5Ujwiy6sbvPrG/dFUg4IbeF4lS9HG5R70L7iswN/BRdiAJTcZFjYcjA//V31ubu
	 AT6YpFtl8d47pfYIhs6cZ8aF5X0tlKEFk+3vkaJtxuAfeCutT0Dd6awOoc7Tyv527rtgH
	 YPse5IibAN8YuqauD4aZZ/P7bdzOCPkw9W1M6hXf2BgLxIsGbqJaIHSIXNeNlL59Dn6TO
	 1ETvkzU8hHP/ehIXiKgKZjFTP4q8PpKxwbeeNuXl0GAH/8Dauwolsn8ZByF/qdDQ5pUPz
	 Co27u1sTIILXLVqwlGDs0UOOC6dSzVN/1n8AfPeCJBXNzmY4fOdtSFt453EpTariRcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797129444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VNWEXpoKfiwviT8Mz/0wMpGvEpDM1yzBrgY5LIagrqk=;
	b=ZigevRwr/kPSRrrQ25JOPCEGDyZeNh+LX8p3jmRztQm+Is1ARFFrOIv+h/WFX48V49sb
	 cXT1vqFWUFZDYdqMqydzE7ceKvdfv95PUWIscyVTwULq+nYuRYkVkKmYQo1rT4w9BuYl3
	 8bdWVWiEGDoTSxdMsEamNnot/KAX2YfzpvMy3c/b4g0U6J9HhzV5jDnoWBqZQ15mAfX8b
	 HglcuV3L5ppUCpsKbMT/9TFRYpLkcxWP2mzOGaCoMRvWpUNTR4nBPHWndVCLFsKR0RdpU
	 cN8G7sKhtKtHIQxnLKaXxOAPZNrDed67t2qT2XI+N8StfQK+Yg9lpInlu4mw1QX0z8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797129444;
	bh=VNWEXpoKfiwviT8Mz/0wMpGvEpDM1yzBrgY5LIagrqk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=koV6J+YldG3JGM00movHrbhRp3bW7E0VHoeBOu6LwO06kXq3Kp6pXnBGiF5BQVdLv
	 XZ6ONjXk0IEsqjoCwwVB3QCBFN/D3FEE+IKg5USLZvLsHviaUXpn1OWiFFMtUjhQyx
	 dMrIGtwruDpUD4t45L9U1iCGaCEZZuTSie/53RrqlQF5Eulit7ELiu0KZa0UepK56f
	 aOM2jCbE1KmZzVdTGnsIPtzo8+oWn3pTvs+Fgmv3OLYB8OakF1AzAKAI1z0HNElvtx
	 d5TZNfQwGYhxlQNYLBN+wuH5gE49rsREpawuFPDA0d51oBB3NAtv1EZMx7vJfwryrq
	 sjekPzvWPPmvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01E6360631;
	Sun, 13 Dec 2026 02:37:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08CA92DF
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:37:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 05B5080DEA
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:37:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BcHbPlQt3qzn for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 02:37:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C5BF480D66
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Ix7LGs49
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C5BF480D66
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:37:20 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-862bb0a189aso820025a34.1
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 18:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797129439; x=1797734239;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VNWEXpoKfiwviT8Mz/0wMpGvEpDM1yzBrgY5LIagrqk=;
 b=Ix7LGs49T4YKFW6RQxjzO7BdhzmwJ0uuiV8BoDdUgAG4e7CuZQ1d3Xs7Yo9dMN5ZtX
 Thtk+Rl3OqUqDV9lVaDOZMDenHeJHr7RNUkjxqMYwXOd+YGr1w+m+sRCDkpcmolMeJN5
 k3Ltikzng++MpcxRmHjFoNvYytMwEABbC3LueolvFrihMMOdBJzFMuinN4sQ1gPaQgX+
 SY4HZE12vvuf5phtC/BnfFJIgGSDkbw265PIKxNnHSXba1b6CPhZ2UMON3AhnRvAlDEx
 /Uw3ze9tLk3bAcuwc/bxTqM5TK7wmht9pxZKCdD/Dtw7F8kLWss2m1CPIrsPwuRyGA2B
 b3QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797129439; x=1797734239;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VNWEXpoKfiwviT8Mz/0wMpGvEpDM1yzBrgY5LIagrqk=;
 b=avJkxjhvXueS5Xj0C7bmRUJWISivhN5a0iBKb7ftRDDHCLx26KITeZYAD46127gXea
 5QXqPfKIMBQsXYNUO1JhS8Z4ZoGLkkDhcbNkQ5CP+chIwjk0p3bfgxMlaxUZpPbK8Ckg
 ehNyVYZ6Qu+sKytHcXaP748LnhVrfsu2eHM2G8GdozlPvdca1a6jyKUL2t4oKtuZwNct
 KnGhcBDvwl7lSAzyuxb2wigCMToNgBdDVJP5Yuoki17NuTCLQKLatrf7IPJoiCsQ3eSl
 Vx0FqhByolWJ7WA4FtHcZlDkEplmAbDYFEdq9XSTku8u5uYwg4xfaEJ/Aub9y3xKxHt+
 Uj/w==
X-Gm-Message-State: APuU4Z/BhXMVHoKNEdmOGlXcQO2LpjNhn1D3Xjw4cgJ0EMl7DJEeEFkd
 TKQHashvpHlM1KVz41OLUbbV8jKl1Nid7f5BtbeR1TST0Ql6mZOz4ac5+Wu2xL337kZN+9NKt1o
 WzZ4g39B2TwxmOZa1lfK6U/VWvrKy/Z8=
X-Gm-Gg: AZFdTZfnn0FlH/8KKZEnPwmQUq4Yav+DC+NC+NmQ6f8XKZV7v4akR1yUEjOSZNcVCLU
 or+wsGwc9jX32jo3LmANGHfEOTaWqKZx2Xlk8M+9QEDNjUl/LzjQlYooF+nGCUjwwlk6aNEECvV
 uTZKd+0bCtVkj43u53zsBM4JyP7BotrimPIEyrWRiMz3PdMt3WRsOUMY0GcqQq0s1KqLQ8ficSJ
 ZF0cAjjgDh/iyd/BIf4nnCObthVL/yXiYsUkdbw3SHRZO/Pwx7EIbpqTOmKa9qL1cdU9YAYfR8/
 1s+0e7bbnHjAwpeOYxA6Is8n94gNNnCTJS3p+AwCeMn0Q80kGB/7gagj4vtIuxj7RB8Gnt82ZAC
 Re3781JowoJ1JolzfgKLIpGGNGW7m6QzFchCCwrmlFDvF7dmODAOgjc6dwg==
X-Received: by 2002:a05:6830:440c:b0:821:a094:b26d with SMTP id
 46e09a7af769-86474facc9cmr2530393a34.13.1797129439591; Sat, 12 Dec 2026
 18:37:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206091627.3296-1-briansune@gmail.com>
 <99d79090-9e85-436b-baa3-a52d5efeb0b5@mailbox.org>
In-Reply-To: <99d79090-9e85-436b-baa3-a52d5efeb0b5@mailbox.org>
From: Sune Brian <briansune@gmail.com>
Date: Sun, 13 Dec 2026 10:37:08 +0800
X-Gm-Features: Aa3M54qeKH4y-8IdSH4_7itRefeH_zyIa-WIaieg5Cy_EhakME9uwr8zA8eahEE
Message-ID: <CAN7C2SDfKTv9H2H8sJPPYjpWtSACMcdX5yUsXYC+qVYGoCyY5g@mail.gmail.com>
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

On Sun, Dec 13, 2026 at 10:24=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.o=
rg> wrote:
>
> On 12/6/26 10:16 AM, Brian Sune wrote:
> > Add onboard hub supplies, reset for CH334 variants.
> >
> > Suppies naming follow datasheet WCH CH334 [1].
> >
> > PID_L in datasheet only defines as "follow mode" and default is 0x91.
> >
> > [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> >
> > Signed-off-by: Brian Sune <briansune@gmail.com>
> > ---
> >   common/usb_onboard_hub.c | 9 +++++++++
> >   1 file changed, 9 insertions(+)
> >
> > diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
> > index b94101be810..f397e0deb91 100644
> > --- a/common/usb_onboard_hub.c
> > +++ b/common/usb_onboard_hub.c
> > @@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3_data =
=3D {
> >       .supply_names =3D { "vdd-supply", "vdd2-supply" },
> >   };
> >
> > +static const struct onboard_hub_data wch_ch334_data =3D {
> > +     .reset_us =3D 14000,
> > +     .num_supplies =3D 2,
> > +     .supply_names =3D { "vdd33-supply", "v5-supply" },
> > +};
> Is there a matching YAML DT schema ?

Need yaml as well?
I can also format a patch adding dts example on it.
Split or join into one patch?
