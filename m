Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86100606A334
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NZ6bZZlD;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=S01LiF9z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 242F26086A;
	Tue, 15 Dec 2026 10:43:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VFmEsJyGxSCt; Tue, 15 Dec 2026 10:43:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58DD46087B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797331408;
	b=CIjOpZolp+z03qWz85+m/Ul3yQ6yIUQ3RkQYIYSLrj0u3dP+lZPL0DjUeaOtA7zKy/bU
	 I7IvGpQ9dbDvkVyImN+vGTFPKn8ztpAl+e4Ql/pJLSlFxwbzIrIzV5jOxUGLOcdVXKnOU
	 +6lD5XnBUYnlsOJzRmmnRAN8x4Ll5jw7s45BoOdZnbQdvpUEvfmyCahfLlOyqDM58tT6L
	 PIbfxxNta+1sJg0OmA/8bTWeH0Q6g9IJv2+RG7NqlLJsQ/Yf4WUvnPoQgBY0cQzHWKq6z
	 WoPtFuvaWMm4CAX0Jln1sJsGwoXCrjDZ9A3X4XiI+gqfNC5EAuSyUJRk5J493D5UBsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797331408;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4UbPx20XfcWDk/SUchKBhqWVsvSygDL5PFg5bMZrYR0=;
	b=bOG3A+MzdSxGYU+nof4KaGMwF+McES2IxXVm6MtLxTQefy0TzTvYZIsDFwSR2m2tOHmI
	 v3VqUM5nfVyR8lhEJxixE7i+R7hWdGX9J0abTE7aoqaj6G/eUeY4NWNoWyNUE2q5p+w6M
	 5r2JPOD8g2BmUieFv5rD1eMRyPYsVBzyasn1JL8izecVk7TNnK4yV55WNQgvns2mm22iG
	 xYB+lOnr0cH4HcktnJ5GJAqOPJos7y4TpGJ8RUv4icP2WpkEG/RzcaEwHmaRcr/+7otI+
	 7roMDRomxRIyTchtE5e8IDijtaxJm1s962MPhcJLWvC//7c9U4bWRd3VyCHDKtbTTuQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797331408;
	bh=4UbPx20XfcWDk/SUchKBhqWVsvSygDL5PFg5bMZrYR0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NZ6bZZlDGJz6/2g8BJVsDercftC0yyYfGJKRR0eV/BfKUHjUNEwcNRitzSJvy5wGq
	 dDBJH5kuyowdZgP8RMreriRMlr4QmxCPQceWzZScjZ7I1lEpx2HyoVbCo1i8LbXqIA
	 hBbph27D7o+NAEBmcIzLtBju/nfNZ/sFY+7z8CIHltFDCsJ34lgWa4rTez6VnNfUo7
	 rm+/swoJeADLTQJplCItsca+ULj5zIAJC7Jji97z4J2k+EUhDZRqkCOUn4FQ1xwwTG
	 7TNaCQdmGV26Gzqekm6z8qw2+F9kqcDl1pERGffVcaoc1l52QW1mdwa/tN9kODM0CG
	 0E//Z3eOT1a0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58DD46087B;
	Tue, 15 Dec 2026 10:43:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B44D25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:43:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2BCB740400
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:43:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XFpFPDkcb1gG for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 10:43:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F8CB403F1
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=S01LiF9z
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0F8CB403F1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:43:24 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c5198302d38so101143166b.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 02:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1797331403; x=1797936203;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4UbPx20XfcWDk/SUchKBhqWVsvSygDL5PFg5bMZrYR0=;
 b=S01LiF9zjbYWheL/auJrPzX5zM6kQDK17y+VScm+bQTBGMwONFP2V40zuyRHBc90T7
 FPKSaT1sJyfaKTH7mHqXwRsltZdxe5SE1X1CFWMy7HDhYWxRwkz2rZeov18Q6/7ggVpQ
 roa7gPZyw9TsBJWfem7HPqmdIexa8dd2s0AnnA9lECLgbRvtqkVlm32BsQv7eGaWGHWh
 ihoi/XTiY9CHlqtAS3XqLBUzT/S21BlsKhI1qLViNDQrYmplV+XCxuLKWF1zTiGJpwLK
 HGr+ysw9+ejWVTDNgLpDXWaNlHQDN2iQg5NuWwpHbRHBq7c7M3Ny2x2wsjDyJERcdxBg
 /UjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331403; x=1797936203;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4UbPx20XfcWDk/SUchKBhqWVsvSygDL5PFg5bMZrYR0=;
 b=ZfeFJplFdD1Mr/p06+tB6/GtS2eU3WFUY4w+Bq4gAY2t55iHx18342PMKqA97n8R78
 nle0mzqzB+gUBRxSsu7+VOILEnRgMdM7fXj7N9e9wVkX+qbomigRUhSybDJB0ejcUpBe
 p6Pb3oPu6vd5QUzeFXU1rhodd5ogzuDp7bDbWW+gLuBu+vbYAv0uClbeXX5l3i3RXRGN
 DX2AkmMDu/HyPrisMN2R9tbRA0nMSjAGEFQwcc0RRLQSRXlQnLc27unYdm9jyqcK+EX9
 EmT4+pA9pQ1hxOJZEsCc4c6bRL9oCXglkGeY1kkOar8CQZMk5s9NlWwxOcXFSBasZ6e9
 Wq7A==
X-Forwarded-Encrypted: i=1;
 AL+hErHjsytwo8YfhMt3Ayw/QxY6ot6VXyl4cGVhXvbQ7teTuSEFTdDRgCGkQWmPlsR+K4K/jB5JeVg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEBnljn5dmZN76ah3VqvZ3/KpHMOm+ZyVMmQ9ENV23QTVCC70+T
 47qyvsfc5GEQDyzgcrwGzcBCRQY2sHAcmv+xGdInwGy97pEJSJxJ+IFzUU9JXFurtNOfpe5/liD
 0Ii+kDFR6N5s3CWf4rMgXgp1y3zgQ/R5gZaOPjfIFRg==
X-Gm-Gg: AZFdTZfpXZTYMBTah/eTA7rFkph3IbEAOGNW3bbM0JRn0Nzrn0ZEbWYto+0g6pd6ukN
 6v51P57zo8+uM2rK/r0Yhf9uf6lnKqY6kbv3n61jDuXfxHGspLPR2wS5dkN0I2r30lmVeCV3d2M
 Z2QrZ8K8+lw3uV/srQiUKmBDnZJ7cb2evohEIyk4s7ChRiR9zYegvqDmqf2T/W5EZbimP/RUsr0
 9SO6xDxC08n8U5paUL6OXFS4fuh2BsQXvS1eNGFMCOq4vRTWa8gSvQWhUYejS9Lad9pb0KYDR//
 3WHfe0jH38iVg1KRHdp0e1LYVF0qd8EJFCJXJnaocKAoI0kwbB2d+ggpwHDa9l2xi0S4hnJGtcF
 FmqpAEplMaV8zySX2I2FDD9HnwirbgBEZAObfjtaAIp2PODUnhbpd06ri+UJDXs9/mMOLLjPNx0
 6emrY3LcJ08dxF3Oo1mL8Dg43+Xup08hLI2ARCJYVX7RzeD02XNvEZ3Kki7fttYG6OwhNd2x7Pk
 /k=
X-Received: by 2002:a17:907:da1:b0:c2e:2252:6ddb with SMTP id
 a640c23a62f3a-c564b323187mr136992466b.10.1797331402608; Tue, 15 Dec 2026
 02:43:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-8-robert.marko@sartura.hr>
 <2d1fac84-e07c-4656-8e3d-0a4542ceca3c@kernel.org>
In-Reply-To: <2d1fac84-e07c-4656-8e3d-0a4542ceca3c@kernel.org>
From: Robert Marko <robert.marko@sartura.hr>
Date: Tue, 15 Dec 2026 11:43:10 +0100
X-Gm-Features: Aa3M54pCwoa_42itI4t2WTv436snm57QxIb-nEpqdZj3Qxa0smLFDvebz_hhZGY
Message-ID: <CA+HBbNHH5tz3BNqc=oP6EkqHjzaTDM9+x3e1tV0OyBHL2f6yKw@mail.gmail.com>
Subject: Re: [PATCH v2 07/15] mmc: atmel-sdhci: include arch specific clk.h
 only for AT91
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 1:04=E2=80=AFPM Eugen Hristev <ehristev@kernel.org>=
 wrote:
>
> On 12/11/26 15:36, Robert Marko wrote:
> > Microchip LAN969x will not include any arch specific clk.h, so in order=
 to
> > support it only include <asm/arch/clk.h> when AT91 is selected.
> >
> > Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> > ---
> >
> > Changes in v2:
> > - Patch unchanged.
> >
> >  drivers/mmc/atmel_sdhci.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
> > index f3a030ffde5..2b6d64d1425 100644
> > --- a/drivers/mmc/atmel_sdhci.c
> > +++ b/drivers/mmc/atmel_sdhci.c
> > @@ -8,7 +8,9 @@
> >  #include <dm.h>
> >  #include <malloc.h>
> >  #include <sdhci.h>
> > +#if IS_ENABLED(CONFIG_ARCH_AT91)
>
> This is weird.
> It is not recommended to include conditionally. The header should
> include conditional stuff inside , if AT91 or otherwise.
> if it's a dedicated at91 header it should maybe be under some a generic
> header, or it is a generic header , in which case it must not be
> included conditionally.

It is an AT91-dedicated header that is currently shipped under the
mach-at91 itself.
If you look at it, it's not meant to be shipped as a generic header as
it exports parts of
mach clock symbols, or helpers that are used for non DM support for AT91.

So, I am open for ideas that would allow compiling on non AT91 machs.

Regards,
Robert

>
> >  #include <asm/arch/clk.h>
> > +#endif
> >  #include <asm/global_data.h>
> >
> >  #define ATMEL_SDHC_MIN_FREQ  400000
>


--=20
Robert Marko
Staff Embedded Linux Engineer
Sartura d.d.
Lendavska ulica 16a
10000 Zagreb, Croatia
Email: robert.marko@sartura.hr
Web: www.sartura.hr
