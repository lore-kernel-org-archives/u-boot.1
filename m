Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D1C606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pXI1e75F;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=NIp53IcI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3A6582144;
	Fri, 18 Dec 2026 18:16:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5J-fdp5WVT31; Fri, 18 Dec 2026 18:16:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3A042820D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617819;
	b=MkqaMtwsIWBdFBAn/Hq4mKiLCjb2RKatDbXrZt5P7QYjZNbB3b1ep8S1kI69p+o+vG0f
	 Lia37rSkXJOJ7a1fUvxmd+HCHqtBrfwXLq/6WTgjbibwYge3Wav7PfgX/mjGSvwshtsVt
	 BEG+CuFA9SvV3TmhKDWPDxvp9bukpLj8aOVn20FNiX6xei4QvB0EFHh9pBat7bV172vRU
	 c25nKQYNwvVBTSlvSCDYHKKKalWDrjzQSliMg68yHLTHLMzBMyFH/hvwuGQsMWuTBJ9Rn
	 ZPD7h+xRHN4NMMv76it7W803x5l4tZKedBgzZ08fKSLF2SZnePlvG40ZG5Fz/TE3HzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617819;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=sk3wUzSODXbmQrVzPEqHOpArsKxUS7xfFtbAuIEPyHA=;
	b=A/ON/fbwEYcq3OTSBNWAd5I0bRXkkofVTBExUc2ZbuZi/UKv1knjXSIRxIRYjN2zi5iL
	 AU6TWR0NuAMDiLhYJVlnT+4l7W71c+qm+z9up1YB/GyN9o+WMwCz7c8X41Q7zFNJQDo2Q
	 qPk0Y9KK6TYOMiEHvTnYYeCfAkRzMSKwMVTbKZkLYGWMAn4kufcLHazaJG4cYrpIMMOb7
	 U8gs1AwVa8O3s5kiNhdYVjjdQOAyCqtPUwCBsXW7V9TkBtC2qQLJb9Pe7MCAXw1DOl5xN
	 DkNk963SF97fLItTOZKktNA2eUIIXdWHeRVaickBMilSgxw11tVMSTCqopculybb7dQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=NIp53IcI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617819;
	bh=sk3wUzSODXbmQrVzPEqHOpArsKxUS7xfFtbAuIEPyHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pXI1e75FoioGfTkbqAclgaMzP/AokNymdP2Qr9hv+dC69xaju/XPtJ5MXV2nB2qEs
	 ozkiqMRfQvFMYIZjdp/sUZnEzRoDJU8znyVPxjPWiLxsoy6VXg25/XuXIW2v/3oNsO
	 if1LpwBfup6vmOy/KijVeR1Zjion4uatZRU66j/1XRcalP2gkQMtpowst0rqUqqVFq
	 SmkmB1bn3cnocOEZgNr+AGJ9wOQm1Tn/jI4Ejsx5n5Gavow4rBYQarv3dkqUVUvK30
	 5npiryF7ekPjNdVr2vtr+ixd7GLD2EuHrKjrkind+vrzkhyRsqJF2ZTPbC8+O7D7ov
	 HOxQldZ8MRHvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3A042820D3;
	Fri, 18 Dec 2026 18:16:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A50B8364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:16:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8B4D78213F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:16:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WLREnLHH3CDj for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:16:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1AF4D82092
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22d; helo=mail-oi1-x22d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=NIp53IcI
Received: from mail-oi1-x22d.google.com (mail-oi1-x22d.google.com
 [IPv6:2607:f8b0:4864:20::22d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1AF4D82092
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:16:55 +0000 (UTC)
Received: by mail-oi1-x22d.google.com with SMTP id
 5614622812f47-4d7034a99a9so1302521b6e.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797617815; x=1798222615;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sk3wUzSODXbmQrVzPEqHOpArsKxUS7xfFtbAuIEPyHA=;
 b=NIp53IcI76IfQNrjyWhkzv18VPCnGB9Z5Y966cIVJdttQ6p0hEZFovNeRCoFOicHYu
 RnN0USvvw5N1qjM7vvIyAqGNyvTnDvbNpbLc10q6zYJp9bvp7OFunjE46RJSR/pfncpo
 BTaoN0bXGK0GCHaDa6QdOpIlfvxhzlOFC7g3g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617815; x=1798222615;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sk3wUzSODXbmQrVzPEqHOpArsKxUS7xfFtbAuIEPyHA=;
 b=TBWDB0eHj6CXUbjqkUhZpqRlcKIn+LSaNx3+ThmtC/6mY6dPV5Y2QvJi65tMcs0o9U
 NlQMAI4b/0/aHrJCC3VPEoXGiTqbyVAUnleWfkEJe6jKJ9RvglRULe2Rb1XwDIaGEil2
 oKnUOsKIZ6mCB7oq/+GQXmIaB/3cWBvFHbxa+PfPXGRL3/BCpSY+2Y6jtkPVrNVrOOrp
 kgQDvn5nn6E4KxIZAf/1TrWlfe11Isf1htt73gDwUWzNPpVQ47whDTiww68w9himXeqN
 nJjQ/rAh3kMJQOuqm19GvREpLqv3G/iLCZr2dULcCEQF8bYJeYV0+098CenxZA4OynbF
 Ogkg==
X-Gm-Message-State: AB4q+uEucVn2fqTr46iy4wwvRMaOVAyEtGD/rENslHEHQP1t/r1BhB7w
 hDKMCFvRcTxA+3BMvne7pyA4Oz5NIKeiS4dqJwhIgNt9oN8gxLMOKlU6hHV+vLxG9oE=
X-Gm-Gg: AZFdTZfgOwFHi097xjuXZNtRD1X8ivHWgnzsuhq1aCoZv5XhyDXIQHqQq+SMfQshG7d
 4skWUoAZwFeWSYub2gqbY1R4oGXpu84nqrjjL/Hyg0DLSP0cAv0wY3Ox0VPLQEbdtRlQyZ3SYoz
 lIi6QACXDzaaUJxKhQY4btnnPalsTXjBq2h0+UcXc5x33rp9mQ9B+9TvuqBzrMCXyR4dN1AxW2i
 g3HAW/yrQQfTRhiIR6NkCmjejz2UL0Hx9GV0VIIxBV3ni1Jnng9KI5nf6ryH6TG6QdMPz5pT7m4
 /gr13iiw8teOsI3oPflPxSgtn8A8gvqT9fOXMRZBRbqoLxlxuKu1w8cKFwzF1NQoos6SLrHy5j3
 Lyehd3Ei1Wt9D/VfgSsR1Tjr2EdamabWRwSvlvqmdbS1w1dEtMUcRsFp9whk8nC1HWb5zFCVVQC
 KRcCnmO0vbfumdeWlTHWSpdhKEuWiAqycuD58ZkDU21vws0lSxx/O5nDdC1Fg7LOMMMEIGjmRtD
 nxl0pBLnmrYlSxD3w4IA4c+J6oN+E3qsJkTVgFAkuLVk/DdXFFogPSWznSv9DcU8ogleJv/cv2x
 fQuumUMDnC2Kuol5B1rKxJdWBfHbHsK4D5l1xhbWk8higoy6VgaH/dCgKEeX8z45GckUz3+rt4i
 bSPUKmC1ygMA8FVkvJNWst8IeSlzP7HodCO4vRe5AtCtu4QHGkRiwbYlDQLclc/zZWo0veiwanj
 U2f5BiaEV+oaOGWdS7mhbMJg4IZu9n2Yj57Ds7mnM66nWrp2KE//al
X-Received: by 2002:a05:6808:19a2:b0:53b:ccda:fb8e with SMTP id
 5614622812f47-58270fb783dmr4370999b6e.23.1797617814724; 
 Fri, 18 Dec 2026 10:16:54 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-5827b8c0b86sm3946915b6e.4.2026.12.18.10.16.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:16:54 -0800 (PST)
Date: Fri, 18 Dec 2026 12:16:52 -0600
From: Tom Rini <trini@konsulko.com>
To: =?iso-8859-1?Q?Cl=E9ment?= Le Goffic <clegoffic@baylibre.com>
Cc: u-boot@lists.u-boot-project.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
Subject: Re: [PATCH v4 5/8] env: flash: Add an erase operation
Message-ID: <20261218181652.GX3263933@bill-the-cat>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-5-65d35a7f7e67@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="pSfNYvzirSALofgd"
Content-Disposition: inline
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-5-65d35a7f7e67@baylibre.com>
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


--pSfNYvzirSALofgd
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 10:47:52AM +0100, Cl=E9ment Le Goffic wrote:

> The flash environment driver has load, save and init but no erase.
>=20
> Erase the env sector with env_flash_rewrite_sect(), and with
> CONFIG_ENV_ADDR_REDUND the redundant env sector too. The driver only
> builds save and erase with CMD_FLASH, so ENV_IS_IN_FLASH selects
> ENV_SUPPORTS_ERASE only then.
>=20
> Signed-off-by: Cl=E9ment Le Goffic <clegoffic@baylibre.com>

Reviewed-by: Tom Rini <trini@konsulko.com>

--=20
Tom

--pSfNYvzirSALofgd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayV4kwAKCRAr4qD1Cr/k
CpMUAP4/25t/6q6OrR09YgPo7igK6lYrc9emwHgS5txsHuDGoQD+OVFFq1FQ/P07
6lZCxghRPt5zira/uXWfzMdkROX3sQI=
=Aase
-----END PGP SIGNATURE-----

--pSfNYvzirSALofgd--
