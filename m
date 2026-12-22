Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60C0606A339
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 20:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mgoQzOjA;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=UOQ9pQLn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0A3340759;
	Tue, 22 Dec 2026 20:11:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9T_NXRuRHM-s; Tue, 22 Dec 2026 20:11:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E819E407C2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797970309;
	b=U9fk56MnfIMWNU7ZTQPKG/vCjHyZGXsNapLJP8bhpLBAP6Nfr7OwhGtgm0xNl8U/rdcS
	 AFBrNRhNtLsjk0fa9qjFVvLCLKs7Dmv+DQLVihbpSuXB4+1T4DTAMn1QAl91nLkZH/ZHr
	 amIPi8I1TWufA0QYxGR4nm4og6Bbr1e5QyJaJnVh8xLSuEHzMY8+YOjZtLJCd592/luP5
	 acy5fPNJVEg4Brm/THWYBT+Q3HTvxyTO4HTvZFZJLABFOVrjtvaZP83cQz4lFL4DAldR+
	 w2S0tGHaAaQwSoxktWOO1f3GO4UhH6El3/Cr3kbxq8to2/12t2RApXv8Aq/SE9p5vhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797970309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wmm4yNRG1OsKgdgWTv2xFwzL5+VF29ayULH0wQRoL1Y=;
	b=OSfqUM0Y/6Q5aEAXOsHwFfFMmJSHFEQAuUWQV97BTWJh5TBtuLem6sHLjATSYAdDTgBc
	 rEiFoGrCK2zRfjI6W6ySX1utZKre+LHFeq7ap4eHeZ4VKPUIClIx/H3fKyuDsYvefyCU7
	 TOVr9mS9CYBidLC5NHaeHV1dYVtmLlivZDaOF7qVECp5K+MsObGOqioIhuCbF4bzzBR0x
	 GBILuzJADvXHxoHEn90nbNBPfCiN7vRs0qPT9yOdsLavwD1FFPV4lWg4UlinsXClfTJAN
	 7TGjVwdrVRlP91hHOMHaSdjCcNuTQFaXfSQaEJ0DDfnGKlSEbO3W2Y0OuMwbhTQs4kA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797970309;
	bh=wmm4yNRG1OsKgdgWTv2xFwzL5+VF29ayULH0wQRoL1Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mgoQzOjA9jmRbykK3ZH34l66aRJZftse7BTFpjZNq6sx11GqurqHlIMQpNd2g7b9q
	 gjkYCM/dS1EFhSWRMNpmVoey+A8ANPBHqh2n8xnXA4i23Px8XAq0YJMQgXUuYrCrJX
	 /3HAce4MjtoviI1h1eFqCuu6vioQEg4KWa/O41XRBxXyeWBRhxSj8xpqJhpRnvsoe+
	 9+J3U71NbSrZ7mnh4r86TIAhH2YK5u9JxZoPYpmTF5I1hiU2MlBwBQcCTpgmuM5dv5
	 eHfmt6iDjNSlMwV9ALQclcqJAL367fWRbtGFgieg0XCFgxcJsJFRUyhRYg/d4QP+0l
	 QmBgxrqI+mc0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E819E407C2;
	Tue, 22 Dec 2026 20:11:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B37E30A
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:11:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 98539400FF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:11:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sg9GmYsUwUnT for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 20:11:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CBE6740098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=UOQ9pQLn
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CBE6740098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:11:45 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-7324cbf47c8so669410eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797970304; x=1798575104;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wmm4yNRG1OsKgdgWTv2xFwzL5+VF29ayULH0wQRoL1Y=;
 b=UOQ9pQLnb12O7SY8YrLhjEdWelsjeWDVzk8b+5WPYAgwsb9L3GV6vTU/ltsojwyig+
 dx3abLX+/9OaKMhv4PnJYiMuEkni20eXApqALqNBgIgEzNt1E9TZnfJzb702ZJ5F44cC
 jzYmHbnfmhtwd+tHvuYpCcB79i0cwItsTODc4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970304; x=1798575104;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wmm4yNRG1OsKgdgWTv2xFwzL5+VF29ayULH0wQRoL1Y=;
 b=MAzBwtkP/QYhbIUNMopyGl9b4TSAa5k/P/GBnfWX2fofn+0NBD+FgMsojWhWgTkEeA
 2OUnp9+XQPgk2XZVQgX1hnNlHc8LuYhjywsHPzTuciPZ/2I/hKHwJgqVas7C7XJ++AJ8
 IIqAtAaMzND0gytSxkXlerY/BD+ikDWs2nIvgioRrzkXdW27KJyM4GDCw7vf463Zwx+s
 8K//Qyvs3nnnTGnKI1YquQCIFm1BNHwS07vWnjQ9VEHmrVahFecVO4iPCY3kWOBJMwiE
 PmeuJXCyQKPj860J60y2Vn61bP+waVSsw7Cjd8di2fvRuY4cD/ts+fRDOpSP3vVufwHY
 hh/g==
X-Forwarded-Encrypted: i=1;
 AL+hErFfDKz0Gsb7TxQDENVlIfcup3HfCd9ZjVOl5ff8Khjj1J3hAvfUKCilfJbF8c+G91gcNfJC4pk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uExWvLX0rfpnBLlBg7oZVnK95SffGn34QRYIHPwn57k0OtR+g4E
 foRv0tU+DwQX6d8JdZh7CAgUz78YdA6HigDEKL5KbJPypMyh9iWn93N6QMhzmVs6H/U=
X-Gm-Gg: AZFdTZcQuPmPXECu+DMmHszhyQ8F2kKZLe7GMOPGj6v2O0/x9BkJ46+Fqo7BXJtfbDM
 kgrrVFg7Ti/HRBmmgxA/N0EM3n/t7qQ/8Sg7Ow1QVGrusO1AiosIVZgpaYJ9CQk5DRX/H/nF097
 BrLvSWGq+sDSnbTd8/v/UVgBnLIZL0QNFgoYIrGpIbyg/kYVKChjrVd+MIIeNp5I2MCCqC9rbFK
 ed1bg8wLBjVh/97YvkSlOLafFmjElGEHfalWUNetOyp93UBMFn8AguRlkNpi4VAm6+OYZXb0Dw6
 2aAO1sOgyIGf/aJBxwk1S02fZlxZauY1dM3Wqse4/tdZ6gRAjm97+9JfrnHSPKJpr33CIAKRoiG
 ElKt2vgp93J+NI9Af/LTN9W1rHDMoN8fYp5T2iCSkXKM6Qxse1n32PKtE6sFlQG38Cnx4awu6xx
 xPrEHA0dAJfPor77/+xJnZrUGf9BEu7fsPX+Q/7fVwNAiDxS4cyED5OkWxlhyl5JjgM0fljE073
 nYcGEIk6OHThlit/vFjCYnjhyw3mlWvS3eL37/2RErAu+892wGXm3OqN1jJFVcj3+G7m2sr5+S8
 Ogdgu6toODehEklaXKTnSNxtfMzRW/UbUbAO+wnYIhstaVxsh2SjaLvBa3Y+ImLrE/OcppHvLMD
 sYjy9PnyaDzv6iajmTJkPQ2ts1XrQSksfttQNDvdLTrnGkkBO+47L2qQ4voIpZfDmZf2btu5IOW
 Q9AK/z0+zVyWIiPaEfLSwU1aXGznY/teyqNwPd/d9EKOZgHBEheZkB
X-Received: by 2002:a05:6820:209:b0:71a:faf1:737f with SMTP id
 006d021491bc7-73abddb2f42mr2607725eaf.12.1797970304591; 
 Tue, 22 Dec 2026 12:11:44 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664cfffdf8sm12119661a34.1.2026.12.22.12.11.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:11:44 -0800 (PST)
Date: Tue, 22 Dec 2026 14:11:41 -0600
From: Tom Rini <trini@konsulko.com>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: =?iso-8859-1?Q?Cl=E9ment?= Le Goffic <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
Subject: Re: [PATCH v4 5/8] env: flash: Add an erase operation
Message-ID: <20261222201141.GI7757@bill-the-cat>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-5-65d35a7f7e67@baylibre.com>
 <6becdab0-d848-4e4c-9485-50e9a73018a2@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="VJ2ilXz1iTmmxyKr"
Content-Disposition: inline
In-Reply-To: <6becdab0-d848-4e4c-9485-50e9a73018a2@mailbox.org>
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


--VJ2ilXz1iTmmxyKr
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 08:57:04PM +0100, Marek Vasut wrote:
> On 12/18/26 10:47 AM, Cl=E9ment Le Goffic wrote:
> > The flash environment driver has load, save and init but no erase.
> >=20
> > Erase the env sector with env_flash_rewrite_sect(), and with
> > CONFIG_ENV_ADDR_REDUND the redundant env sector too. The driver only
> > builds save and erase with CMD_FLASH, so ENV_IS_IN_FLASH selects
> > ENV_SUPPORTS_ERASE only then.
> >=20
> > Signed-off-by: Cl=E9ment Le Goffic <clegoffic@baylibre.com>
> > ---
> >   env/Kconfig |  1 +
> >   env/flash.c | 16 ++++++++++++++++
> >   2 files changed, 17 insertions(+)
> >=20
> > diff --git a/env/Kconfig b/env/Kconfig
> > index f3a7a6578d64..0684246b24ad 100644
> > --- a/env/Kconfig
> > +++ b/env/Kconfig
> > @@ -158,6 +158,7 @@ config ENV_IS_IN_EXT4
> >   config ENV_IS_IN_FLASH
> >   	bool "Environment in flash memory"
> >   	depends on !CHAIN_OF_TRUST
> > +	select ENV_SUPPORTS_ERASE if CMD_FLASH
> >   	default y if ARCH_CINTEGRATOR
> >   	default y if ARCH_INTEGRATOR_CP
> >   	default y if M548x || M547x || M5282
> > diff --git a/env/flash.c b/env/flash.c
> > index 7697afa340e5..fbb66ac2a4e7 100644
> > --- a/env/flash.c
> > +++ b/env/flash.c
> > @@ -284,6 +284,21 @@ static int env_flash_save(void)
> >   #endif /* CONFIG_ENV_ADDR_REDUND */
> > +#ifdef CMD_SAVEENV
> > +static int env_flash_erase(void)
> > +{
> > +	int rc;
> > +
> > +	if (flash_addr_new) {
> > +		rc =3D env_flash_rewrite_sect((ulong)flash_addr_new, NULL, NULL);
> > +		if (rc)
> > +			return rc;
> > +	}
> > +
> > +	return env_flash_rewrite_sect((ulong)flash_addr, NULL, NULL);
> > +}
> > +#endif /* CMD_SAVEENV */
> > +
> >   #ifdef LOADENV
> >   static int env_flash_load(void)
> >   {
> > @@ -340,6 +355,7 @@ U_BOOT_ENV_LOCATION(flash) =3D {
> >   #endif
> >   #ifdef CMD_SAVEENV
> >   	.save		=3D env_save_ptr(env_flash_save),
> > +	.erase		=3D ENV_ERASE_PTR(env_flash_erase),
> Shouldn't this be gated by CMD_ERASEENV ?

No, because ENV_ERASE_PTR is the macro (and that we also end up needing
both of ENV_SAVE_PTR and env_save_ptr, for a reason I seem to recall)
that does that inline gating for us.

--=20
Tom

--VJ2ilXz1iTmmxyKr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayrZegAKCRAr4qD1Cr/k
CmqnAQCtonGLKrqaq4CRdYF21mk4fpYKyventC6DjqzpqrOxnAD/T7zuN5oDlGyx
ycBoWsYfcCTad6iQeuYeg6KJVY4aXQ0=
=rvt/
-----END PGP SIGNATURE-----

--VJ2ilXz1iTmmxyKr--
