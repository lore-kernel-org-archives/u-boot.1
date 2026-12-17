Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D45E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q7s5ekdX;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Dw92+dzl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1943C40F85;
	Thu, 17 Dec 2026 16:07:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uWKuSYHm4Taz; Thu, 17 Dec 2026 16:07:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 69DF240FBB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797523651;
	b=TdNNjK8S86hh+Hvlupn1+MYwbs9WlhEIiJeZPOOqeWBb9VnDXGJSd2d0Mdwfj6YCVpoV
	 1r5X2bvMpJsHIceGm19BmGL3JGBfylw4WfrYyHEQ75KGSwz6bLOt+sTxl/qFfgwXg2icK
	 3QmlONC6S09CG+KwwTX25MtnfnUV6JEC+o2Uu86SaS9i6lVv8E31m20DQfJBGPloirxdC
	 O+gjOztptNLX55OmhkdQPkBqHzyft81K8tRdxSoW34mprl8ZnfItxXbl0uXM159+61f9h
	 ZRP5y2SEsTBNfR18oY3IqdeB7fD9Rcfbx2Piyicgt25zeuIvoVCdFprPKb0R9L74vpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797523651;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZuLjmoN9UC1pGNS17QWpiNXE3vkYWTU24ZdYTUX0WTc=;
	b=hOy8IWQyP6XNFhdhjoUli8AIoOptD7LiLYyxYI91OIEOX2GbX+nwJTMpk5Xf94/3PAL+
	 Nb82FlFp2GcU7WOVGraEU+IJscPfKN7iD/SWFzRhCOixsexwVmkTSrx221MLQ6A7Ix1E2
	 Z8Czo2IocwS9PqAzDvHEi6fYD0peXAZVaklhhK1kq+2qVD7vH8coRifDJ0pNPmsEEw6Ry
	 FUtnikd0wi8zCnRuBYuKq28lTkpFjqJvkXFSiu9HSqLS/B+TpQVYuoxQ2hdoLsYBRUXYj
	 F4sM0BPChPx+oQy6ysyBf2OLlT1p8Hb28vSne2FAtwojUaqEPYbp5ShLDkHQRYYkv9w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797523651;
	bh=ZuLjmoN9UC1pGNS17QWpiNXE3vkYWTU24ZdYTUX0WTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q7s5ekdXM/JoYuqU1AMcVtTFg3BHKiKiC5uVSCjAKHvV4FtAeInOHCT3qBn9X08TM
	 nsqDH07Vyg25dcxmwOZ0RKvYkjI1bYzPQA3PLHQLPELmTi1jVL3pHbYuduDC6ltEaA
	 prj50j+PPNle/wbuo8V+bOG0VFHMzkyLW4PjniifAB+0CZkLq330VrzLIQKLAwlWxk
	 5Xt49cfs7oAiXE1FpzpQgl+b8LCuZ8eY03OwblqNPzTAT/ZF55yMkr+bdh6ijRDsyB
	 pTRM1zVuL7FJcEKqYonXVKUINvAguvUPRtFQ3bRaOt4mBWHSSfTTUx4MnIYuJrnYUo
	 BaiZpLAshGxdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69DF240FBB;
	Thu, 17 Dec 2026 16:07:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8185B105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:07:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 66C6860F39
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:07:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qWJiJnaZR52H for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:07:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9E75960F07
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::229; helo=mail-oi1-x229.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Dw92+dzl
Received: from mail-oi1-x229.google.com (mail-oi1-x229.google.com
 [IPv6:2607:f8b0:4864:20::229])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9E75960F07
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:07:28 +0000 (UTC)
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-4d198f1a591so587909b6e.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797523647; x=1798128447;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZuLjmoN9UC1pGNS17QWpiNXE3vkYWTU24ZdYTUX0WTc=;
 b=Dw92+dzl07IqFsG3x9JXvSVyL85SSwuq/wsSfWK771lAv2JMhogiVta8lXsc5fbG1V
 6ptyMkv5D6sdMgH88uZ1vl8NOIIB7BQyCNLLbISHqdgq1HgoueJkxcElga0iqYFI4pZG
 k3ii/wzwdGddx6+IrGm++mXJJxQ4c6qaJF7Pc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797523647; x=1798128447;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZuLjmoN9UC1pGNS17QWpiNXE3vkYWTU24ZdYTUX0WTc=;
 b=yOwqAcbr9/rSEDaaI0sxBNvsd10KT8sjggwo5wuyxpFvog5NrrQMH5w4bnrtVWoK4r
 l+O0F/KA3o6lTmkLzyGT+9/bY8UgTkD+GjTztfKG4H2rkpayvvEWRQsq/ldye/meBRuY
 CNzIP2iYhRfKcqBuOG5H4/WOFdcYJvmOqGlGLkpDJkc9ionnojOxS4au1LKa5nJF5pV8
 G9GX/Jvuj8tXOaHmAt/vsIVjMWrVyv+M2BbZjm8I+PcZXP+A/yhLRcjUuEP7LhRmUR2n
 Yo4cA2/7RgMPYr912W2N8X7Mn+1Jf0ndo8k6SdrkYSz8gnrFL8Sw0Y0omjv86kIjJTGD
 f79g==
X-Forwarded-Encrypted: i=1;
 AL+hErH5SlfPnfgwpD0yp3vp66SpqA1DMXQGzTcHk6d3tpLuy+a0TRgxEJOKudknoNsxRLaxUfDFEjE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGSzAm5rqxt+w9us8Z/+lQjWZu9H1ivX6I/IUy78nSavPVqGPSO
 0ix+WWvMylA/poKHfBL+Pjq3T089uUDI+btuUAr3rT+48EZdbq6TDSlzSYrau9sBdI8=
X-Gm-Gg: AZFdTZd9xWKDSu9zPeMexcf2uJoDnKISaBO2+ljz6dGIWgW9n7qtmVQwAyScBKIXarh
 RwSCryJGCq1TVNXBMOhpjGtYpq4meRU9DpgQ005HCwvciZ6cLPNmlKEENZ1Z+dahf6potl8dMnA
 DX4fRXyxFmInhxxNYRYMTkeg3EbYDKPgBqiotch0ZBN7KTGGKSKH2Cg4M0yLRyrXn84wmykbDIr
 fJE6HuPF2hDTFvwodkLklZJ0vovLQfVv20DLPRBSuRmklS4MBhVgQE7q1rlDBDXIvyEsOohm/BS
 w9ZYyzABw4d6hG7ndF+7g7PiKDyUgiHujNHzYhw6Ok+PSJ0QNadiVk7//mM6MuF48JQ0pfDFkY9
 FE0QwR6BDvYveqMfA0z6L3AK73lBx3TGUVu8boMBwwzy5A3nj9EOC7T+QrBRNcSr+IEaP8OVm5k
 CMwkE2JoY191dX2qPNIWs6VA4XXH6b7wjwaJhjMbbJTSy+fFlovL/kbq86Bi033fI3xungfKNSc
 MFqhXVBMV819x1O+iRFxoHWRdLZy1+f2W6mfW8FFW/jJ6r5uxgy33tY/AljWBVR9aby3zlxxSqa
 JXXI95X3hLaFMfzL9GrE/fPubJr87DI1NiWlqkpr+fLYlFCi4EmGDpFbwj3WH/Mt5P85DfRy1d3
 L5bA0RFi70xzjT7eqZ+/aBtDTJq25JflpjF6wWlMfqmLqcaLbBpsahLj3ySbC+oBMN3mnXKFsZo
 gL/PPFAJV+sdmPQaW+Zjot6Kes1J4zUKtuJUN3LhspKDyTGUZ0q03f
X-Received: by 2002:a05:6808:1b2c:b0:574:82cd:a022 with SMTP id
 5614622812f47-582711b1d2bmr1556315b6e.15.1797523647174; 
 Thu, 17 Dec 2026 08:07:27 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043cf607fsm6986053b6e.5.2026.12.17.08.07.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 08:07:26 -0800 (PST)
Date: Thu, 17 Dec 2026 10:07:24 -0600
From: Tom Rini <trini@konsulko.com>
To: Eugen Hristev <ehristev@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 cristian.birsan@microchip.com, patrice.vilchez@microchip.com,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] arm: Remove gurnard board
Message-ID: <20261217160724.GA1157319@bill-the-cat>
References: <20261113154504.1213229-1-trini@konsulko.com>
 <c866b80f-81ca-4192-a128-19b3f9de76ee@linaro.org>
 <9a0761f0-f16a-4dd7-b197-5502dbec8d7e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="p3D8wFN+9yhnCwS8"
Content-Disposition: inline
In-Reply-To: <9a0761f0-f16a-4dd7-b197-5502dbec8d7e@kernel.org>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--p3D8wFN+9yhnCwS8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 14, 2026 at 08:53:08AM +0200, Eugen Hristev wrote:
> On 11/13/26 19:31, Neil Armstrong wrote:
> > On 11/13/26 16:45, Tom Rini wrote:
> >> This board no longer has an active maintainer. Furthermore, it seems to
> >> been untouched, aside from global changes, since introduction 10 years
> >> ago.
> >>
> >> Signed-off-by: Tom Rini <trini@konsulko.com>
> >> ---
> >> I'm not sure how popular this board was, so if someone just wants to
> >> pick up maintainership instead that's great.
> >>
> >> Cc: Eugen Hristev <ehristev@kernel.org>
> >> ---
> >>   arch/arm/mach-at91/Kconfig            |    1 -
> >>   board/bluewater/gurnard/Kconfig       |   15 -
> >>   board/bluewater/gurnard/MAINTAINERS   |    6 -
> >>   board/bluewater/gurnard/Makefile      |    9 -
> >>   board/bluewater/gurnard/gurnard.c     |  426 ----
> >>   board/bluewater/gurnard/splash_logo.h | 2619 -----------------------=
--
> >>   configs/gurnard_defconfig             |   63 -
> >>   include/configs/snapper9g45.h         |   65 -
> >>   8 files changed, 3204 deletions(-)
> >>   delete mode 100644 board/bluewater/gurnard/Kconfig
> >>   delete mode 100644 board/bluewater/gurnard/MAINTAINERS
> >>   delete mode 100644 board/bluewater/gurnard/Makefile
> >>   delete mode 100644 board/bluewater/gurnard/gurnard.c
> >>   delete mode 100644 board/bluewater/gurnard/splash_logo.h
> >>   delete mode 100644 configs/gurnard_defconfig
> >>   delete mode 100644 include/configs/snapper9g45.h
> >>
> > Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
> >=20
> > Thanks,
> > Neil
>=20
> Adding to CC some people who might know if this board is still being
> used or not.

Is it OK to drop this, then? Thanks.

--=20
Tom

--p3D8wFN+9yhnCwS8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayQIuAAKCRAr4qD1Cr/k
CjfmAQCRZxTpnJeoa5mKKzvDe45kljMNJPeXyIyhFZ4LCG7UrAD+KxT8zPjx4PHt
OR4uaf7mMsQ3p1D49KAVVDKECtNCBww=
=txrt
-----END PGP SIGNATURE-----

--p3D8wFN+9yhnCwS8--
