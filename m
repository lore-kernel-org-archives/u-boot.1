Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519EE606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FgiGb8hr;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=fnrRv3i1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3029D60B26;
	Tue, 15 Dec 2026 13:20:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uuG9qqAcnKPc; Tue, 15 Dec 2026 13:20:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58AE9608AE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340847;
	b=lcZweyonbvTU124kfFqE0tLWDXo0hjlzeuHuYt4WLziK7/l59+dZvrSleVO8ivIeoab7
	 kOaBWNETsWKc7J0ER7sNGvEO3eDgBFJsFTQpX8zzpERcs2aHs0Dv79eA6ruyatprfpav9
	 LJvqn6Miypc112b2szkgQvSjHKwCwmECE8w8NNQbUKKQPrsoHcYxwtsoatvIzEXWCXRVi
	 WrKjCoX84xOQ8V12GtU3TZuPaVwHICDPeMRH80hAIP3KmIMClLXe66qB5yZOovS9maUXw
	 5N9J1kmswMfszfuCZQc3l9qX0oGvGlO725dA88r1+iIS/JSEcdQwNVQKrOYY4FbkRWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Rb0DSLO4XgCfyHxCt4hUFoLKwtdeOAs9pXf7pzno9/4=;
	b=GNM6TqYp9soPvn3EfgmtKoRfJfuv+ktvkDmML1jpN9VrLVTQ6F92HIWrwWkRcodaakFq
	 D30ycIYQq6J7fH3X6VO6t/F4TNINLXm5ZIJxQ2awMu+1wZXjn4F3E4+Km6wmO6f2xuhRc
	 pPzVqP9m9t5cEPjrcI/UPbfwAvatypsOev3rouepJLfoMp1v2b7GWDXv0tWfUdRvExRlo
	 qQLGQbXa0/G5UpLshdwItzpwGnv4c1LTATGfCwysfwiqJgN2DaUG3MMA5DemltZ5ptydt
	 M1pZegCcINe37kVmufnR/tF3outIcKh6FdZnFsMCxWLX8DzSQnms7kJtcr1imcZe+wA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=fnrRv3i1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340847;
	bh=Rb0DSLO4XgCfyHxCt4hUFoLKwtdeOAs9pXf7pzno9/4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FgiGb8hrSEnAcYJ1m/rpBlVHi1zIvTx8cU5O4fH5vMAjX+0HiV7vpJSVjIpC9M/zj
	 kfvnI8HNkUxjKsJa8uP4Wl9cIjGXEvfbjc0q55a00oHRQNR8aYKiPm9Qyfk9imv0kS
	 525KXkX3x+xhdN58cO3V+k6z7Z1znYziFhB5p81dDmg2sz4EVxqBtLMMzdWx6vwY/n
	 4d8ssIDAjotmsxWBSksevj57sTodwEmfextmNaMVJ91igV38Pbt0IvPf+626UDX+kt
	 aKKfbmzuIu2cc4QjiQ8nXCrJaH2oj+RA2j07+bHsJYepdmRAkvh2WdvCDCAaAVrATg
	 oyzKaEfC7hSew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58AE9608AE;
	Tue, 15 Dec 2026 13:20:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 00F9C364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:20:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E6EDC608AE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:20:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yYuj3_9JZ4QU for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:20:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F007C60897
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=fnrRv3i1
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F007C60897
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:20:44 +0000 (UTC)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6c7f70dd51aso930495a12.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1797340843; x=1797945643;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Rb0DSLO4XgCfyHxCt4hUFoLKwtdeOAs9pXf7pzno9/4=;
 b=fnrRv3i1HOJyF54OmA35oQnZLOH/OVZPFoLYU0BikQ0Vy+rfLCKAB1KqYO+ZvO6ddM
 Evj87a+5yubZjkiu+gSnRTf3Ae+XTUrkL7d7XjNeGya028A4JM2V8L5BZuU0ow+2KNOw
 CNx0zsZg61Pw/wpw0BkEpgX3iFLuXB/RS1p07sbOE4LGGA5gJUj9saaj74X4EX24kU/1
 vnZ0Q/32SILr/bUwOs6Est757LoDCfZCezkcN0eCauKpIocc1hAe1ixMM3EwK+OXZm88
 05rWVEeqSOQJw9sMNYpy3Z+Xt5JHg6AxFDyTAIZsstEbFguIOfzpmBd08urdh6tz+f7s
 MYSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340843; x=1797945643;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Rb0DSLO4XgCfyHxCt4hUFoLKwtdeOAs9pXf7pzno9/4=;
 b=kdK7As1g69ccyEXAj2OrsbM6euQVYt8igedBzOVfYP3XmEsf762M7vGJi8ZLJRzgI0
 fUBYfP+xPlcd3lgSpeWmSq8JilY5UeiN/PYjmkLmEsX6siQBj6wxEGriU6LNXGs0eyuR
 3q4ZjfNh4ZBRlk4qifxwEWunXHlK4lfbnKN/qJZZShOg3U/xxjeUoZIfa3cI7OMaKzgk
 zhNbrHCp4mUgfbxYYxF3SaupngqOIhAwSgjRS2CQvnOmwgEEibl459bZX0dUoJJ/+wJO
 Gd3rX5FXgibO6ir7bPCtZs2rTpN/Rrie1PIFf+VXf7o3QcOduZRUFr6nLUhAMlQx0U3y
 CzTA==
X-Forwarded-Encrypted: i=1;
 AL+hErFhJN3JH5eeWBsUW06xEUB+LhWExGFG/dGP3r9A7DbEu/vb9WUbaoOK1thA7TzPy2LTm1DvPBo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF+oSuImHC2xL8CevQuWAgL9YIK/X5jTBQNDOnY3jIk6BM7RG9B
 /OupwPQnEl57CG4aF4oX4wW3Ec4GA1oMnCQE4NrGUDXm1LetHhCc5gfzMI+iMt1dm1ZLZA+FN//
 r8+6e1P3NIcH/lk5sQpgya367+4nymsgD1RlG2d2YiA==
X-Gm-Gg: AZFdTZd326POFrXLyexG8Q61Y8GRFpNJgMSwO5Xu/WfUJuJHtr2hjCbWJxz94gXKv4/
 Np1TJ2JSwZAQ+fStmovMCOagmP+G3i5XB87KXQUN3oXiCMMYwR8lsKu//DMUcUyFjSoqep3scf9
 63bzP4L3rkGoh5l1HBs/yutmqGzhDUk43hHXQkMNYRPL0mCa5PbIex5M4IXX+Zo+zSO6YTT6cbP
 CLoaKsQoTLPzQuegWeimWiLnph1JqPYIqhfqhk8ssnse8tz4msyioy6LSxfMBUaycAGLAjDqvwD
 9gK2ulmEPHs3ZJ3SZ85e5mTa2xRbIdT/wBxvhs+jctOYAz28zfhw890B5XYd341iECpHghNIGfo
 viHx4uV4YSptruaLBqnlD7T+p2cEXKO2LyFqOY2Wj2q7xUwr1S/ktVX3iWFGfp4socZ3twEChFI
 e8pbo/qF+n/mlEqp2r8vKCiYYQlpnzc9lBLzw5/0oLaAQ0X/oQXfglrw==
X-Received: by 2002:a05:6402:5111:b0:6c8:4534:b23f with SMTP id
 4fb4d7f45d1cf-6c84534b5c2mr1074917a12.40.1797340842652; Tue, 15 Dec 2026
 05:20:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-7-robert.marko@sartura.hr>
 <d5cc8d60-e202-402f-95bb-7d6b754d1975@kernel.org>
In-Reply-To: <d5cc8d60-e202-402f-95bb-7d6b754d1975@kernel.org>
From: Robert Marko <robert.marko@sartura.hr>
Date: Tue, 15 Dec 2026 14:20:30 +0100
X-Gm-Features: Aa3M54pwsEy8RLusGLJ1eBG__P3-4OXYcCe1gH1zMYWzvjSeqdsXHMNcWREZoBU
Message-ID: <CA+HBbNEX5Xu-obd3JGx0CVfLR5x=kvpjNuFurH_YZQLFD2k76w@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] mmc: atmel-sdhci: set GCK rate based on
 compatible
To: Eugen Hristev <ehristev@kernel.org>
Cc: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com, peng.fan@nxp.com, 
 jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, 
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org, 
 luka.perkov@sartura.hr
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

On Mon, Dec 14, 2026 at 1:00=E2=80=AFPM Eugen Hristev <ehristev@kernel.org>=
 wrote:
>
> On 12/11/26 15:36, Robert Marko wrote:
> > In order to add support for LAN969x we need to set the GCK rate based o=
n
> > compatible instead of defaulting to 240000000 Hz as LAN969x uses only
> > 100000000 Hz.
> >
> > Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> > ---
> >
> > Changes in v2:
> > - Patch unchanged.
> >
> >  drivers/mmc/atmel_sdhci.c | 9 +++++----
> >  1 file changed, 5 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
> > index 0b265196f02..f3a030ffde5 100644
> > --- a/drivers/mmc/atmel_sdhci.c
> > +++ b/drivers/mmc/atmel_sdhci.c
> > @@ -96,6 +96,7 @@ static int atmel_sdhci_probe(struct udevice *dev)
> >       struct mmc_uclass_priv *upriv =3D dev_get_uclass_priv(dev);
> >       struct atmel_sdhci_plat *plat =3D dev_get_plat(dev);
> >       struct sdhci_host *host =3D dev_get_priv(dev);
> > +     u32 gck_rate =3D dev_get_driver_data(dev);
> >       u32 max_clk;
> >       struct clk clk;
> >       int ret;
> > @@ -119,7 +120,7 @@ static int atmel_sdhci_probe(struct udevice *dev)
> >       if (ret)
> >               return ret;
> >
> > -     clk_set_rate(&clk, ATMEL_SDHC_GCK_RATE);
> > +     clk_set_rate(&clk, gck_rate);
> >
> >       max_clk =3D clk_get_rate(&clk);
> >       if (!max_clk)
> > @@ -163,9 +164,9 @@ static int atmel_sdhci_bind(struct udevice *dev)
> >  }
> >
> >  static const struct udevice_id atmel_sdhci_ids[] =3D {
> > -     { .compatible =3D "atmel,sama5d2-sdhci" },
> > -     { .compatible =3D "microchip,sam9x60-sdhci" },
> > -     { .compatible =3D "microchip,sama7g5-sdhci" },
> > +     { .compatible =3D "atmel,sama5d2-sdhci", .data =3D ATMEL_SDHC_GCK=
_RATE },
> > +     { .compatible =3D "microchip,sam9x60-sdhci", .data =3D ATMEL_SDHC=
_GCK_RATE },
> > +     { .compatible =3D "microchip,sama7g5-sdhci", .data =3D ATMEL_SDHC=
_GCK_RATE },
>
> I remember the GCK is connected in devicetree, so it's better to request
> the rate from the clock connected, through clock API.
> is that possible ?

LAN969x uses assigned-clock-rates in the DTS, so generic CLK code
already sets the desired clock rate.
So, I will just make the clk_set_rate optional for those compatibles
that set ATMEL_SDHC_GCK_RATE and drop it from LAN969x compatible.

Regards,
Robert
>
> >       { }
> >  };
> >
>


--=20
Robert Marko
Staff Embedded Linux Engineer
Sartura d.d.
Lendavska ulica 16a
10000 Zagreb, Croatia
Email: robert.marko@sartura.hr
Web: www.sartura.hr
