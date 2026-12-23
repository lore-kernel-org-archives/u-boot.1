Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E8C606A31F
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 15:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jaNmN/nR;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WNLRu7Kd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6466060AE5;
	Wed, 23 Dec 2026 15:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jbWpXLPyS1hX; Wed, 23 Dec 2026 15:28:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 89C4860AB9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798039711;
	b=B+9G6q3CVLnlN7CRVVhMPvKA455UaN2H8mmMU+pwQMjhYl+VWmFU5FapBIENgPe7dqxB
	 uGOJObnkLNTNtLRphtRis5zLvHefdPeyZ3CeAVlTpaoQ2k3AlFcvWqFjOTXlJLFm12wEl
	 RsuNwtZk3nSmo6SMXaIWlz+60WUdD2uX+kYUHGEwOg5C8spD0rGg04VBrSJiwskVbFAVc
	 qDwYnLlNxhL/ZM9UiXFainLUb5W1YkxhTwqZffswfFfnLZMPpF+4cCCzgT3Cl4aeTHB2X
	 PLg6/gwjc/nyJGv0ES/SdEQf1jG3SU7AfXP+dFMSARuZT+1j/jR2X30TmpWvRK0pN3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798039711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vQRBOduzYENQpiY9LxxKqOsBQrUPpfi+OWpb5u16FhQ=;
	b=JXQ4YaUd4sWoxtIN+jRIiM7nirCDAa+mMmo8s7E+uWEXhQdaTBIfWg5kgsdzoVjZr6X8
	 oBXIj3qP97OGVf7FEpUUWL3W2XXgThsAeYIbvBXEC5bPwY3f3qzaPqmRx1LL8NHV7jl4K
	 S7dSY7Op3M/B5CTMDcdwmcxW77m8bic+3Wg4+0U0MiZYZX1RDm7VmrIEMrD3I23sFbmow
	 cSgYqmM87YajcBF4POjWE6fP2JcgAd4Le5WNSt+2XlJkCuwVybiIPfaZMiAsWx6V1hmQr
	 f1JmZOMV+EwGukhdo+8CkoQpwDnBNYTTLEfXHMRQ/RZ7Dw2Ag0Ftpy64iMNsTO49UaA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WNLRu7Kd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798039711;
	bh=vQRBOduzYENQpiY9LxxKqOsBQrUPpfi+OWpb5u16FhQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jaNmN/nRUK7bBZ3YJ/UXh/F5q/4skuFNY5tSxgyRAHteouDiV4my3rmI3I/6mgpwF
	 yb8XG2m9Y1/g0OYEmMzys+TL2J9pdi8Z07442bR85WkcxLpKgdGaB7RLzR7PPFNc/9
	 98iFU2ZhBd6usn9p1gmbKwEK1EctO+z7moJJOcq3zlA16+HDkRjx3+r4MwF6Bqy0C5
	 oRN6yv/pnFajME9QvmcbSLHZm2qc0sLMIEKUhaMTjgg+rWUiUSf5jQSzpNT9qDL0pB
	 ZiqrtLLCYrbhDlA0fPaVJUIqydsZZIVcrQZu3ITVUxLutUpBAlfdZIXA+21S1yIaSP
	 fpfIfNXCfpuYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89C4860AB9;
	Wed, 23 Dec 2026 15:28:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BF6E22D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:28:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0E0D460AB9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:28:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id glYsH912tlYI for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 15:28:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 413ED60AAA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::29; helo=mail-oa1-x29.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=WNLRu7Kd
Received: from mail-oa1-x29.google.com (mail-oa1-x29.google.com
 [IPv6:2001:4860:4864:20::29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 413ED60AAA
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:28:28 +0000 (UTC)
Received: by mail-oa1-x29.google.com with SMTP id
 586e51a60fabf-510e2404096so1338051fac.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798039708; x=1798644508;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vQRBOduzYENQpiY9LxxKqOsBQrUPpfi+OWpb5u16FhQ=;
 b=WNLRu7KdbNMCUne5vSSLvXSt9o13aQd4uRb9+FqZbVizkh0lqzEYctrkkC52gGLalG
 fIsNeFDulS2QS8HsbBGYLRL9Sgw5XZ+DeKTpjK8AX3t/V0QePWOUPysxQ1LHnm1dAGsx
 St/sctnPS/YBaMP5rRSoNYyY6d8FJUFKJX6Jw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798039708; x=1798644508;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vQRBOduzYENQpiY9LxxKqOsBQrUPpfi+OWpb5u16FhQ=;
 b=CiAiOKlPo28Mq5CoLKZ/eUG+hNhthZUhOmC/D9WVuYqsYwH4AOdisXGPMH9Zl+/cyR
 MKEcRoNfQhMweZsleHhV0cG9mWKD+X4i1E9y44e0XyzX1Qh2L2K9uU9vN1f1lRpgjKrN
 oIwgJpn2I5hgMAy3xSkzeurx2Oa58ZvUhisonzjqkdR159ezWDwVerQX9usQuIg/Okr9
 OPBIoZKjclywtQ8aFEUj8+xqqTtiTCFqFU5TYToSA7BgqNI9vQF22+Btls2N80vcdjPb
 tg9GGoZlFaFNRB+Q0u3uG7T8L+o2XBitZa22dJTlbXseHik4EXjy9xmi4hmuMtcceA4k
 ijHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHSFaTGSxOR81ahO7pr3YjZhRWRzQNYCa+BZgU7cXZqVaiHlOrFrRwJIPH7g/Nsno01NSKkFeg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG0zEQFTJLWmcLShVAnsyNTP3DpcMQlpWdkUEk9hk1u5sAO0+el
 fUmEUdpnWRHon+sN4lr9PCEL6ee9Wji4hTkw+U1dZc4yvfapmOzZEnje8BGOAbYa7u5bXq3LbUa
 NQGznTmdlFQ==
X-Gm-Gg: AZFdTZcFylU2MU5SGsVDrofmJWN+4dWR+nuTSX49MoEu4yMWT0vX9m5XjnlQOqhhqoZ
 nA8v6G9j5pksd6Zm+z4MyT86oPQAABT+2vQre5w9w37NKZ3zgHgqYPD8ToM4zzsRz2UO60bTPiR
 mdlluuSzFkISoepbmlDFolKwRmQVZg2ekTs0O3cEJAofP/q5tEnGf8/D45fTmdzlY5JRV6/Rquf
 6LVxW6vGmAZglf8OWjEyIlEhMOLhM7hc2ta7uZQ8DooU9md+thDH07mu2F0sID+PwquphtxQ5/4
 QwDQUiFxnXdfigGJpkiKa/c4JEVNx7DolyPApqUzTbaaPsCF29xy98YShuAsQrAU6wezAzHymBv
 P8jB01JoO0Qe15232HlWFkYKuXSYCgawBpf25+pf0JWyk9GaPibTWRx3jU+ul61d6ZXIqcFcflQ
 0nVeH+m5nzJTLlIbuFoXGBqykBIVDX0eE6xoZm4nXaxe69ohn++1o+BDnzjW6l7g42FXJMBXiDq
 Q31NVrJh8c9ZuOX9LOYAZZuXnjRGRG+PTOU7EB2B145WHOOCxVspdIzQetGA+0sG+BEpv9h0zDI
 VEJuHvqzKlBwj3yCuJP4BDbQo6FkA7Pc3HPuuknTuSBg7n+YZcHKJPD9r+XiUzC7GqUZwMr/nl/
 xU1UwgvNp6jRyKHVg4PkYuKPd3YwI7SXJepdWDQfCcBRQccT6+Dr3MdffMKz/vNNQ5kvyukTvc4
 j+wFcKaGcu/zP74DvD7Qwl0KENsgr6t7lj/jCd6v7Dn+pves4M3BTvDMS9M8Rl22S7jd87h1rtQ
 w==
X-Received: by 2002:a05:6870:b2ed:b0:4a8:5c86:20bd with SMTP id
 586e51a60fabf-51a75c63067mr5206410fac.14.1798039707724; 
 Wed, 23 Dec 2026 07:28:27 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-513118217e4sm12420779fac.5.2026.12.23.07.28.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:28:26 -0800 (PST)
Date: Wed, 23 Dec 2026 09:28:24 -0600
From: Tom Rini <trini@konsulko.com>
To: Casey Connolly <casey.connolly@linaro.org>
Cc: Lukasz Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 u-boot@lists.u-boot-project.org, u-boot-amlogic@groups.io,
 u-boot-qcom@groups.io
Subject: Re: [PATCH v3 00/11] clk: prepare for adding Linux CCF port
Message-ID: <20261223152824.GA1146399@bill-the-cat>
References: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="fTjK1QWPdg2KnUnt"
Content-Disposition: inline
In-Reply-To: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--fTjK1QWPdg2KnUnt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 08:23:08PM +0000, Casey Connolly wrote:

> This series adjusts the clock framework in preparation for the addition
> of full Linux CCF support. Most of the changes here are standalone
> improvements which is why this is a separate series.
>=20
> Patch 1 deals with some tech debt by fixing the function prototype for
> clk_set_rate(), it can return a negative errno (and some drivers do
> this) but the prototype is an unsigned long. This should help encourage
> better error checking. Patch 2 does the same for clk_get_parent_rate().
>=20
> Patch 3 fixes the sandbox UCLASS_CLK clock, whose set_rate op returned
> the old rate rather than the new one. This doesn't match the
> documentation nor any real implementation, so the test expectations are
> adjusted too.
>=20
> Patch 4 moves the existing U-Boot CCF port to clk/uccf so it's easier to
> keep track of once the Linux CCF versions of the drivers are added.
>=20
> Patches 5 and 6 then move the basic (not CCF specific) fixed factor/rate
> clocks and the UCLASS_CLK sandbox clock to clk/basic, these may also be
> used with U-Boot CCF but are incompatible with Linux CCF.
>=20
> Patch 7 renames struct clk_ops to clk_ops_uboot, unfortunately these
> ops are totally incompatible with Linux CCF. I went with this approach
> rather than using a different name for the Linux clk_ops mostly because
> it reduces the diff for ported Linux clock drivers.
>=20
> Patches 1 and 7 touch every clock driver, so they are generated by
> scripts which are included in the commit messages. They can be re-run
> to check the result, or to regenerate the patches after a rebase.
>=20
> Patch 8 splits the generic clk functionality out of clk-uclass.c into
> clk-common.c, so that it can be shared with CCF once clk-uclass.c is no
> longer built.
>=20
> Patch 9 introduces clk_prepare/unprepare and associated functions. These
> are no-ops for UCLASS_CLK but will do real work for CCF_FULL. Most
> drivers should use clk_prepare_enable() but CCF will automatically
> prepare unprepared clocks to aid in the transition.
>=20
> While it might be convenient to remove support for prepare/unprepare,
> there are relevant usecases for it for clocks that can't necessarily
> be enabled or that need things like PLL tuning which only needs to be
> done once.
>=20
> Patches 10 and 11 move the uCCF clk-provider.h out of the way
> (leaving a wrapper behind) and move the CLK_* flags, which are the same
> as Linux, into the common header.
>=20
> This has been tested on SM8650 which will be the first platform to adopt
> CCF_FULL.
>=20
> ---
> Changes in v3:
> - Rebase on v2027.01-rc4

Can you please rebase this on next? A lot of it doesn't apply cleanly
because of changes in next and not v2027.01-rc4, thanks.

--=20
Tom

--fTjK1QWPdg2KnUnt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayvomAAKCRAr4qD1Cr/k
ClHRAP4y/VSrI78KJZ9AVLRQNQ1roQOdAl6fVsshtKy485M1oQD6AqsovSV9q4Go
QiTUHuN/GzB1B7UpA8WwyPwzkOwHRQM=
=5kvw
-----END PGP SIGNATURE-----

--fTjK1QWPdg2KnUnt--
