Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611ED606A33B
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 20:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eHPdZsPw;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=UGYJFdNR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 14046820AD;
	Wed, 16 Dec 2026 20:55:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u7Xspjt5eO_l; Wed, 16 Dec 2026 20:55:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2897981F36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797454547;
	b=BrCjD0ckLJAdyxNsjd/e+cbCbdXxo54B8DRSh5HxrTyuikHOJn/DZ30DO7Sbch3MoyNc
	 Yh/ugwMiPw3t558V4IDnNXqJhKc8SD/U5LYzcJxp2zRmmzyWe6F4Fp/MsuSBCJPGGdsKG
	 reKb5tDlpsgkS+mNU7AGW7Xm3ShQHOo44mKkGQBRbawJkBUmOSyDaaU6tA79V+mBSdDyr
	 uQiwjczwEPcjJmrnSRNEgY/Hz2A0QlvNZqvoXSLjI6STvwPQqHK7gN4EvcrhKIiBcY3mj
	 y8Qe8cbuOuN+QeMSf+uDXAFYGi797iw0+MeztXPrN0i9/Q2hqDA2iBqrtlTSyLzpu+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HXZFhxa3iNtFv8ZBw+gcDxy6tSKTDYSkLzRBcwbhE0Q=;
	b=AFb1MLMG1CUyaJ3j+CSCbiDB1Sg81NMZ4knZa6HQfBvPDi/ioxgPg39wwGPGyCcpazJU
	 gPfmRiMDfmfevTikxE00X7jPjXYPDcIx9JraPFNUTIkoAjm/3d5EwS5al8IqvTaeJQrlg
	 9vx6iQqKq5GhJqyoV+gycVEEY6RUHUIYJErZH92m8zJGXvqeRgWCU46dzqrmHFBUhZ5lA
	 uuauOiKHfc1nM0t41373kYqyIQTXerNtp1NehzJSWrbmOpO8jloksjYCGpS7AGZI/X4ww
	 mxfsrJI+Pwks2XgtxoTLSmrPsnaQI2B1js1xyaKSLBsoBVCf/5qqd+26CAYsgfWnG7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797454547;
	bh=HXZFhxa3iNtFv8ZBw+gcDxy6tSKTDYSkLzRBcwbhE0Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eHPdZsPws3imJ21FI0BTnyAvQmckzh3TbBGf75C+KBthJvP/d7CY6mypt3g99d51R
	 E6fOpocdJ8isf7XAkI5C/3oxON6k0PkzlNhg7cqsj4k+Ym7stBzgzs0zPe2ZzXys7d
	 4QWkQ0D5gYcxPx2to0Ru6Nmc36CQGfppwvARG1CDytRY6drggUxoApaDMhcWb54/oW
	 ZIB3uXUtQkZynyXKRhBT7ccSt7tMYvRF/Di6Nd4vtIWdKQUaA/1e0dgM5bwON3Rkbk
	 pRZFAO8lz7QSX4nBcj5HitdJmT47eANy8DyEoYkfcynyb+jJVzE/Z+ewHJFvMnI/8i
	 GRX2eE1+BmD1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2897981F36;
	Wed, 16 Dec 2026 20:55:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3905625C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 20:55:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E67840738
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 20:55:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UihSXVrzJRJa for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 20:55:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 348C6406C5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::a"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::a;
 helo=mail-oo2-x0a.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=UGYJFdNR
Received: from mail-oo2-x0a.google.com (mail-oo2-x0a.google.com
 [IPv6:2607:f8b0:4864:31::a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 348C6406C5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 20:55:43 +0000 (UTC)
Received: by mail-oo2-x0a.google.com with SMTP id
 46e09a7af769-8654beabcaaso822901a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797454542; x=1798059342;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HXZFhxa3iNtFv8ZBw+gcDxy6tSKTDYSkLzRBcwbhE0Q=;
 b=UGYJFdNRfcxDTkoseZ6WR4gAsrFFI4PKS3tUcgydr0C9DVa0qRwZbEcdANjVXKwean
 woY3saSTEvxC+37UqioOQC/GIIYG0o/Mwya8RCikQ00ff/X3hfdRs3IdsWZ3UqVXDzEp
 sJ0kVadFZGvf0bsL1QgW3zWTHsrPntgLjJtQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797454542; x=1798059342;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HXZFhxa3iNtFv8ZBw+gcDxy6tSKTDYSkLzRBcwbhE0Q=;
 b=fv2CQ/aYTvGJy87c5E/NDWxoRSeT98DutIptWqLIcNYKxP0w8eEZrXTySfXwvBKfDP
 CQLfYqIIGPE1UA3wakaAcKBYEB8+TUAZ8TA6wrIznzB4j6WHXOofzntg4GMtPgMlI5hq
 5MJBOcxvoUZl8X2tUgylHwzIhFj5N2OsavmyqOw//MjazBQ1S7JtEqwWJFLn3l90VcGU
 ZJ7zxBjUV20bw6RSebM9ugzGqI0fFVSgvvKLKF/+socc88zj1JVQdyE4eMuOPk1ZPUw7
 1VUy1qsTersp6cGNGRLeTYd3tAc+7oCplBkldQacvIkZjZyj3T6XBv0z75lkAULhWuyp
 TfnQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHcfvVZ2f4oURO+UasNCFefWB5kxul1GM+gpOZyp71tTkDSmyGpqCZ2fpurvqME4weMCkmIobE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFou9MrIx/kYe7cH4tdfEkK7CHfaWSJVmy7HhPHN0jo8j19zNmL
 tIZ9kvQyZEoyPd/w5O6HM45BzV20WJFnG47UqS0623PsnCVZYOmGhvkSraVs9VLrkN0=
X-Gm-Gg: AZFdTZd34oLd4Z6QbCv60z0g4YIDYgYRpeaNua7RkB3o14s3g7FckbzGe+7aTYpPLqR
 fhL0d2m+GPKnxT+c5qlUOa5z2Pb7fYFrrZBQLITNcE0PjR+8Wey4nBPad62GwaRePhI40nVzZaA
 HhQlBLgOgrDUobr+FaXcpNGPi8wCROa/YDzy2rs9HpiQJFjjCSJYbmFbeMy35pfrJj2m/j049Bx
 +1SvYtC9hVTjkeHrGCL+Gps2xd124YIXRJ/ezGlojim8Fd9zIeryEr0cQ6s0x0lcZcnuYcS81Ys
 07FXJXrfbWXPYB0IhxJeNBUlwzZcR+lETddPrj5EECeunK5F01UaItg+wBQqlsKSf7ryDSeAD2P
 1nXmFETwSWBR+3bNCr+MW0SZ/jOQRjmHJj3+CuZ7FbIM/sj3PHEV+QQ7Coa+UAk+kdmiyn1fk3r
 6evYrCuNNO/Tjd24pxVPc/Hac6eotA6u85yREcZuueZINUba+yqlDuV3evDMMSL2xVdi4KkeK/G
 168D/wmsgHp9kaid5aPVWoyL+MqY5PH8VZpiu80h7xuXrf/s+P/QLY4wxovZ+mOmvR3lxlml841
 /FiypWRcj+riYCxUIrNjWSro8/LKz8l5/hg+3sp0xHe6gb5lSvW3DaSBnZhrxNArmlCd04hvavs
 ExyFoEwD64okSrm9f1EKGDqZvOoqTkO/RWfRKaiGLjniidksx6qvqfnznKd0SWeSAS6HeGmSuyZ
 JPlOiCROt9/Fq2dh6lUpBRuHyQ2dY8HK0WEokOFsIlTyUphEw3amTC
X-Received: by 2002:a05:6830:6511:b0:864:4bad:2e74 with SMTP id
 46e09a7af769-8661cf2cdbemr3096082a34.15.1797454542331; 
 Wed, 16 Dec 2026 12:55:42 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8659614673bsm6811991a34.6.2026.12.16.12.55.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:55:41 -0800 (PST)
Date: Wed, 16 Dec 2026 14:55:39 -0600
From: Tom Rini <trini@konsulko.com>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v1] iommu: support variable-length iommu-map specifiers
Message-ID: <20261216205539.GA910405@bill-the-cat>
References: <20261123085050.3937034-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="qDGxLCPX7uM50Ti9"
Content-Disposition: inline
In-Reply-To: <20261123085050.3937034-1-aswin.murugan@oss.qualcomm.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--qDGxLCPX7uM50Ti9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 02:20:50PM +0530, Aswin Murugan wrote:

> dev_pci_iommu_enable() assumes a fixed iommu-map entry size,
> which breaks DTs using IOMMU providers with multi-cell
> specifiers.
>=20
> Determine the entry size from the target IOMMU's
> '#iommu-cells' property and validate iommu-map entries while
> preserving compatibility with existing DTs.
>=20
> Based on Linux commit ccb2fd725d41 ("of: Fix of_map_id() to use
> the correct number of cells") in drivers/of/base.c.
>=20
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
> ---
>  drivers/iommu/iommu-uclass.c | 94 ++++++++++++++++++++++++++++++++++--
>  1 file changed, 89 insertions(+), 5 deletions(-)

This leads to CI failures in existing tests which also need to be
updated, and if possible a test for this added as well:
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/180703

--=20
Tom

--qDGxLCPX7uM50Ti9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayL6xwAKCRAr4qD1Cr/k
CjOxAQCGdY9a4v5/cefMZraXl7oHSLWti15v+T42m3DvyHA2MgD/SGUZmIkL9rGy
TbgoKgdrWnUy5VaCS4daui1BE17haA0=
=PdO3
-----END PGP SIGNATURE-----

--qDGxLCPX7uM50Ti9--
