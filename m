Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081CF606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 15:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gU6WYxaS;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=nUbnakIl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC52D810F5;
	Tue, 15 Dec 2026 15:03:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E1RB1Ccl3Uv5; Tue, 15 Dec 2026 15:03:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D88B6810F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797347032;
	b=kIy3EN8jk8hKMVZk6E7X/1MnnTu/fwXQBdYmZSBCrL14hSG8Dk32GGadQ58+MlPh1u0T
	 +uBj+BDlav+x6Ui36UOjtzdduS7+UEaWGPQPBdC6nhvdaqTPlT7qxmCeXN/RGm/A6uqrU
	 7KLM8mc8LiS2zrH1/sER9rgkStl86YMecRtulD7o2wzj5D0gPewqoC1NQ5j0jxNEYDnce
	 0T+MqppoNRUDNWwcY/R96qONXlKu1DsPQFkuACkSk+mjwklyLHjQnenpbwxDxTNqvJx3K
	 Lw9NwnXGjN8WXLdioR0rQrz9uS8dqrNDsVeBh+o5xrfEdCkFCWxWp0ZP3x/9J8f44sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BLWUKLBCYUw2AOWUHt7MuKgYalQ/37EYJPGwbFB44kc=;
	b=izepZWTVlPNzQj8g2MXUE3CJwG4AH9pEqyZq69pxywMCWhBQbSbdi7zTf/iYRe4CfMuq
	 lSISs8L0TDeUSzJq+8o6bBOT+NSZIgqV2E7DyAJRAhtFH16M4Iq8T7GNyc/B55uusq43x
	 T3cmJmA+ZTxOmQaSjyCjxo22lQNIh5h1fBRXYJ7x+DBAe/lten2W4sidaCD74jFudA0qd
	 onaD3fshM1jH4EINQVFz7a+MhOsNwoOeBsrqZO5XUIW3YQNVj2EvuG1HbZVi2M+wMOOWP
	 B6JMehTlqiNFR6Lb2A/VgW6PZxa9GMCfOtDk8pK2DRgKs4dJr1pH04ftkWJWWUKLBdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=nUbnakIl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797347032;
	bh=BLWUKLBCYUw2AOWUHt7MuKgYalQ/37EYJPGwbFB44kc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gU6WYxaSvaDny0ZJyLhGnYQOQCMfZ6gsSTZbTjc3KQb1UEtPSLwiu5twgppBgZjGL
	 kiMjVhispeRBCHKFd51oVBNnP8bRGGCdoOAkJMkp+ur0ZK+qElql/mJbRLakKTYfj0
	 uYKHy8cP54t2NJsHxCuxne4L7oocUlxHWGxPoyBn0BQ3R+UINMjEJKwnvmXam9EOJ/
	 nob4eVXPWpASdjzdgblz4puDQl2qUd5sJgz/sFnpmaqAnaS3k2WW5V1NkjCJsq06oX
	 1VXkQy3B3q+lctn7vV29BOGpmOMBmOn0UX05Anvcjpj8UDr2fuWU8BCHPSYb5FHW39
	 Cg6vu/TA3wEFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D88B6810F0;
	Tue, 15 Dec 2026 15:03:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 30D2A13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:03:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1CED4810B5
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:03:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F6bEnZTsQGvk for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 15:03:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 134F3810B3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:30::1"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:30::1;
 helo=mail-oa2-x01.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=nUbnakIl
Received: from mail-oa2-x01.google.com (mail-oa2-x01.google.com
 [IPv6:2607:f8b0:4864:30::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 134F3810B3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:03:48 +0000 (UTC)
Received: by mail-oa2-x01.google.com with SMTP id
 586e51a60fabf-4511f6a63edso89332fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797347027; x=1797951827;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BLWUKLBCYUw2AOWUHt7MuKgYalQ/37EYJPGwbFB44kc=;
 b=nUbnakIlq1qWk7iRJBlmUtO9EX9+C6AE7KbJ8fuvQFPTqZMEX/MQYQ3GThlkxvWz/b
 n/HYQg7RP184MAF1lh93NGnHyr8Diy3ya1WYnH0GeWwoHAAZIiWRsTQsDlzAvtVXdQnN
 KQ2cdtSEVhQqAOk7rrxi6u2LNBcf3tTd6INjI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347027; x=1797951827;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BLWUKLBCYUw2AOWUHt7MuKgYalQ/37EYJPGwbFB44kc=;
 b=hCV/FyHFq46ZEbbzrQOHU33NvYe5fmcOvpR7vR1UO407vdaxH5XSkvLXQeY8rCfWwI
 oNxrMsadPqKc/w6skzxkaYD2DBLyC/nHprfNUcH6DYRtvdHgeotNQPn78gUuysM1UWjL
 wZLWX2H8EeG3CoXm9Doo+hqnLM/VgJI+E7XPoONy+UhnAdyrizmKPCExS6XLwfEwmI8u
 6vP75rOk+GLAfusK8EHdllbkHrfwuNNsXG5RSUvUGjJ2dwnOKJEdaWWUmLLXAin1i091
 7av8KGe0OY4KAM0ZTEKZiE+J3eYDRYANuBSHKpf4t+JDR++RT4sfG7ts5qzUQUiKZG3d
 fsbA==
X-Forwarded-Encrypted: i=1;
 AL+hErFDXmx7XzHeTI3iGxQPT48yhZndolTAKhS+LUXajc2vrY+T/YnCKLhFxQXyWWVTOIUVmBgfD20=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFoTmF9/uTLVN1SGbiTyeaunHDkVncRRR/JN03oSsEarln+KrNq
 PayTei08esCagByxVWA6vW/n70XmFaAIujbInfc0bMruCddl/iTkL/dfyMk5mpgX8to=
X-Gm-Gg: AZFdTZetxfMwimDKRkdcrgqxEgSEIBpc5z3Ix8z9i4YcIuUTwNmkB4S30E+wsDfYN9M
 /YAF45U10EUx0cTYm/vYIf0kieBnOHc0JsE2A2OxXRfh+gZmdFO23p7muT2wWTpKF9FN7EqNt0E
 rovP6MDijmZL+/RwsbifMGlDIHMVPS3eAS6EZC0ylgAV3fZVIv8ZvajWWxUpsE1UbKE+7wEhqer
 fjcD1jUqF8PYkY53k5K44kgZwYi8EgIyaVFTjSDce/T0WAFD650pHJTIdO9ymFCfhHKquqzLShW
 x1UQObTXuIcfV/3IojiwyrYwEibp5hfDgc7XKDesVcMbrQtbkVGPngKkJhJPbMHcski2LTROgO6
 7WQWL5tJ89BULcbfo9QdebmCjvjyOTavx1Ue1mOsn9IJZuU9QS4Ab+QQILVkiZAUuaVORARnaP/
 pbaxIaVgWnTka8YJf80xx/T9vDPCS2alpWi2VDZStJE/1zEALYnFbu+Rhjq3sPa3UR4Np6yU9+F
 xqUBxtYGgZTI3xFMfwfDnq5CsaxiRxerlg+U3eNZKxHXSc4Ck/Hs4Gp5cpfe1/QPZ5qDSLEaXVO
 KmIFeqrP1isYNIg3QXg3LiYfgfOpGW1I7nLvQbCpSXSnEz18TSjXuiDg78DiqIFpzwY6f10DC8J
 XAD7v6mzK6apAYR62t2cdY0s2I3abIwvHjsF+dW5acPPne4bIstHU2oH0QTDb7gfVwImk4gQWSI
 OZOhpnaPrlD5fPDUWZpOxdFQgfHLU3b2Q=
X-Received: by 2002:a4a:e905:0:b0:71c:5dc6:e375 with SMTP id
 006d021491bc7-71c62364c18mr8304664eaf.16.1797347026369; 
 Tue, 15 Dec 2026 07:03:46 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa29b71esm1817612eaf.8.2026.12.15.07.03.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:03:45 -0800 (PST)
Date: Tue, 15 Dec 2026 09:03:43 -0600
From: Tom Rini <trini@konsulko.com>
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: David Lechner <dlechner@baylibre.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] test/py, buildman: Update filelock package version
Message-ID: <20261215150343.GN3263933@bill-the-cat>
References: <20261210153013.2975022-1-trini@konsulko.com>
 <b2ffedea-8113-4736-8fc8-b0b5548a87ce@baylibre.com>
 <db5d67c4-6ae1-4f22-b434-0638613eb327@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="pjcDHIk4fTixbTAA"
Content-Disposition: inline
In-Reply-To: <db5d67c4-6ae1-4f22-b434-0638613eb327@cherry.de>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--pjcDHIk4fTixbTAA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 03:49:02PM +0100, Quentin Schulz wrote:
> Hi David,
>=20
> On 12/15/26 3:40 PM, David Lechner wrote:
> > On 12/10/26 9:30 AM, Tom Rini wrote:
> > > The GitHub dependabot tool has reported 10 moderate and 50 low priori=
ty
> > > vulnerabilities with this package. Update to the latest version as the
> > > package once again.
> > >=20
> > > Reported-by: GitHub dependabot
> > > Signed-off-by: Tom Rini <trini@konsulko.com>
> > > ---
> > > I do wonder, if for the few places we use filelock here, if there's n=
ot
> > > some python standard functionality we could use instead.
> >=20
> > I had a look at this. In one place, we might be able to reorder things =
so
> > it isn't needed. For the buildman parallelization though, we need it for
> > cross-platform support. If we don't care about running buildman on Wind=
ows
> > we could use fcntl from the standard library.
> >=20
>=20
> For buildman, we can simply remove the code entirely. The logic is broken
> and is only applicable for people running binman multiple times from
> different processes, which the introducing commit (5d679f801d05 ("buildma=
n:
> Add a way to limit the number of buildmans")) says it's mostly for CI. We
> use containers and cgroups to limit the number of CPU threads so this is =
not
> useful (and probably doesn't work as it would require being able to detect
> processes running in other containers, which I would hope doesn't work).
>=20
> https://libera.catirclogs.org/u-boot/2026-12-10 for the discussion we had
> last week (and I didn't follow-up on it, nor do I plan to right now, so
> patches welcome).

It's also on mine to see if we can just revert it more or less directly.
And I assume the re-order comment applies to test/py/ (or just switching
to fcntl).

--=20
Tom

--pjcDHIk4fTixbTAA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayFWywAKCRAr4qD1Cr/k
CtruAP4/rYCW3gMrE5Zz7OtbmVtTvAIrxTZEcLRiZq7k6FbzfAD+JJ2oJaenVuIk
1bszEaFmFbaeLcHHG7ezfOTomAqXYQw=
=33hc
-----END PGP SIGNATURE-----

--pjcDHIk4fTixbTAA--
