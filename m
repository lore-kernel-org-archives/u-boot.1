Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797E5606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=V8gj6kLv;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=MytDpXWS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5010A860B8;
	Thu,  3 Dec 2026 23:43:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BM3zEkQTuvnP; Thu,  3 Dec 2026 23:43:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A148D85F39
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796341421;
	b=g/z1/OQLtgwnQlaea0fpfFceNZBd40qcW7CbUxPSzM/m9PsutgkoEVtKb27jUX14+9rU
	 xE9HJANkoxtvsB05Aux6T8Sn/7rKMhdiJUDR20ueeSAyN9sLI2ZXuBVR+H6AQIaDRyk6J
	 ZIRBaUioGqUDO6c7vFjgnbj4zcSmKfsg6S7tm+1w7N+SbcDjqCAfC4WPj5hEtWfrvFSyQ
	 HrWbqfhZ3iG77Z8kt2BTMbgkk/m88ftop2FAKRhyZKpgzDTePauqgS1QGrKho5oc9lgMB
	 H9eZ++83juqTm6vSn0lW/LtMANr1D++oEJr5I5yI4ObJ6U5dmWVz4bqLotcJNFIVr9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796341421;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Ug08Hr6pI5C/kYWNrBMsFdiJ+VmZTDcLkqn8mvqNVVo=;
	b=paKQUMvz9wizLSnPpvFEF79c+yBYb4zjADz14qyLNRoN/dcMbMmcSmRNbFMKCzYav741
	 y151V5xqkNyM9+hsVmmZ00Kv/H9L0X++WWRnuHsM2T2qS+UrtxnEMGJwITB2i8tg4IMw7
	 6oFantSv7gT7/lL/YS+oW+a0fhYf/3Nh3Yw6qzSiN5jgYJ41dUEcNgZC9uWG9JSKAfPUN
	 c7wVuRihyKFj2Rpop33b9GoIA9Q84zFPfreIQ0Sct3wQZQLBv/YINe/5FfkIyqWZZAkio
	 M3zirQExJeEHB9nDBBI37XyKxJPbmuMMq21Ccpo+Ub3MubKFUTLW88CqO0QQWc1pOJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796341421;
	bh=Ug08Hr6pI5C/kYWNrBMsFdiJ+VmZTDcLkqn8mvqNVVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V8gj6kLvfCvbT6LFbUnsxLoHfB1l5b10paMR2oCUZrLS5SloNKnCP0df3Yiv2TVwO
	 uzpHXyz74/bM8RzTbKk0Bl+C5uYVBiu09uNiOarrdBiN7su8WDOMc04xSb3G34tTvq
	 cp/oAZvX56uHR7u1KEiBl2Xb064nMzHGEhG0vXofrSvITGCw6hMXF3zuSFlzgwWLvr
	 jh0S/Q09b+B5++sJI9sNfr5WLiZPP/8/ZaIHchIpLhW/rA28h4W5rxdaUHV+lTrrcX
	 zTDhRPH/0RkQplFkM2KV4YwAH43nCpDif+9Qy3i76SEvkSFf/DB5DM4Khn0LxMXW1D
	 0FZJdlGbQBHcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A148D85F39;
	Thu,  3 Dec 2026 23:43:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A5A3D325
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:43:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B58C40D52
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:43:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 98iQ7fju7go5 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:43:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F76840BF6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22c; helo=mail-oi1-x22c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=MytDpXWS
Received: from mail-oi1-x22c.google.com (mail-oi1-x22c.google.com
 [IPv6:2607:f8b0:4864:20::22c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F76840BF6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:43:38 +0000 (UTC)
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-4b28d7c729fso320792b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796341417; x=1796946217;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ug08Hr6pI5C/kYWNrBMsFdiJ+VmZTDcLkqn8mvqNVVo=;
 b=MytDpXWSJceS4KDO0CQWDRS+zu220cD15gZ/rOfeK9i8jGFNa4vnOYSdhWZWBIGTqt
 ECk+beB8T54oHWEtX50K1xbFppGguWOwkn5Wbn2T2aEJspgwbQZ9dpMl2tWJ+wOdHBS8
 aO7/mBc4yYJkiK5aGcwz1zaMH5mrsr5E7lKtk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796341417; x=1796946217;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ug08Hr6pI5C/kYWNrBMsFdiJ+VmZTDcLkqn8mvqNVVo=;
 b=Ttp3fm97u6OlUu1AXbjuywr5MHJo79LYDzXqGvcBuS8Ru8+1NMJurDL3CGNceYjTIj
 f0vwteD2mDBxJSbzrc9DnzX9J1Jgkq6SWxx6L0LallBkEwt7jEBTbO9C1VxNZriYAGtE
 JC/L8Qk8Du8F+jFfFCcqPnjWqpQTldBW9RGG6uWtuTI74GMXtNyL4v4F+A/FZqpi0Y9D
 1V1BcVV47g6bZVKuYLG5mSVo/iWJ9JaSXN3CztMZ5K2XA2oAEDKedwjZkwdRW7e32Spl
 Ol54Cnp3GOxzb6RJo1QDMjppYF+g0K3LMgBr9qBtex0snTY4K/XY8Y/DcRRoCo6umqbQ
 Jz+w==
X-Gm-Message-State: APuU4Z/OVIzueaut3dlGf7TMyuXgfUfCYYzHS0519/z/FO1YAqC1qj/L
 v/DeH+3JARMf99FwM6p53yrRK1mmIuuhQqBADICYj1Qr1MHvRNl+2OZwSt4Vq6Gz7UA=
X-Gm-Gg: AZFdTZdM86BinI1no5Ax06NXz8mNmkox3fsVNrRt086JwVG309BkFzFNieTKZVh0z4P
 22n0cnwaPvN4XaOOY7qW2NQx73kYOgixEDcLZCQ7RMMKoIi0YxjLeG3L8v4y4MY9W9o2mNUQpzQ
 +FSiieVdVtZ2lc9K2ywz5pMAX5mlhoKtfLsArG3pSLRceE4XoVX7rTdaHR6U6DZbaODZQDSZDSQ
 JXBin+sn/ryYVBYnJzwrHXyxgyp8A3rQ0A2sR4KFEbyONOZz0lPkNG55sBxO9Z3fL03L9aKfNcy
 doQH+MimqEQdMUDkYerP06vPKekr0Z8M9zC9+QQPqJYZMfLpnCPbjQQpliE4VNYHf9HRx90q5Xn
 xM6KSJtRLue10ZJsGvZLBGmSZgTHtsuxAybGiVz7qnKKCJ444fLly54BZAEemBDjeHLxKwoo1EI
 sriVxn5TrHsX//jWYvYnwBAuxXfvJN/+PBOqlT3MWVI947c6sZjk8Qz+q0H1KlcW+EhQmga0STf
 61omQNuzhbZgOD68rsp/UvdMgV4LFmD5EgeN8AdgbkGOIKC1wOxy9IDSkA/krDR6TutJ/WZtXlz
 8e/vVnNb8wx5sJ54FhHuCebBD4WROZC951l36A3DjdKOkikymopEwg2ec5TCR6EOwETRGmvRSCG
 +nh5bByJzl8JS/GPK3UhvXciu5oezi8H80D5PJsgntiU6m8TxDiYDqWn7w9fAoj4UCEVYwQ+UJx
 srqYf1yYROPMKeK5xjqwDk/wdNaZZuTOHqFLXYEY1mmwegvjKmgYE=
X-Received: by 2002:a05:6808:c1a5:b0:4f4:9314:af39 with SMTP id
 5614622812f47-57f207f56c0mr312124b6e.28.1796341417129; 
 Thu, 03 Dec 2026 15:43:37 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f16740bsm404112b6e.0.2026.12.03.15.43.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:43:36 -0800 (PST)
Date: Thu, 3 Dec 2026 17:43:32 -0600
From: Tom Rini <trini@konsulko.com>
To: Vencislav Atanasov <user890104@freemyipod.org>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: u-boot@lists.u-boot-project.org, Janne Grunau <j@jannau.net>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Michael Srba <Michael.Srba@seznam.cz>, Johan Jonker <jbx6244@gmail.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Honbo He <hehongbo918@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Mark Kettenis <kettenis@openbsd.org>,
 Stefan Roese <stefan.roese@mailbox.org>
Subject: Re: [PATCH v3 08/13] New SoC/board: S5L8701/N36
Message-ID: <20261203234332.GE3176972@bill-the-cat>
References: <20261114-s5l87xx-v2-v3-0-083bd20d8ded@freemyipod.org>
 <010701a1dadd7890-e99508cf-cf4f-4a49-93cf-9b899353d12d-000000@eu-central-1.amazonses.com>
 <20261203232145.GA1913204@bill-the-cat>
 <010701a23e3f4094-d3528dcc-ea6a-475b-a9f2-2eddbfaac361-000000@eu-central-1.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="vO8zfgix3Je3eUHG"
Content-Disposition: inline
In-Reply-To: <010701a23e3f4094-d3528dcc-ea6a-475b-a9f2-2eddbfaac361-000000@eu-central-1.amazonses.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--vO8zfgix3Je3eUHG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 03, 2026 at 11:31:02PM +0000, Vencislav Atanasov wrote:

> Hello,
>=20
> What is the correct way to introduce platform-specific code in a
> shared driver? I tried #ifdef CONFIG_S5L8701 but b4 prep --check told
> me to use if(IS_ENABLED(...)) instead, which is a runtime check and
> not what I want. How do you prevent platform-specific code from
> compiling on the wrong platform altogether?

I'm not immediately sure of the best path here, Mattijs do you have a
suggestion?

--=20
Tom

--vO8zfgix3Je3eUHG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxH+oQAKCRAr4qD1Cr/k
CthYAQDRA7FRDovd+jgJ77+1INblK6Fz4o2Z0tLmtp5kCwdC5QD9EJmPeSOPvFmg
xREj2BFQZx7Zj82HT4auq9lpvYjpewI=
=fPws
-----END PGP SIGNATURE-----

--vO8zfgix3Je3eUHG--
