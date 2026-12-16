Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB660606A337
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Di74f7ub;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=CyBxHIvq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 85AF660B68;
	Wed, 16 Dec 2026 16:57:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3QALyrW4Sc2x; Wed, 16 Dec 2026 16:57:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5D39A60BB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797440248;
	b=VNci0mJKEhGhH0ZankMxTLl9eDSsz7P2U5gbI8Fy3L1eSjAEXFwbiNIatgBbBhc9bNPp
	 2ho4gTOmYfazvTiYaFNvhymhBHQ1Me+JW2jTpua656ocC+zfvPsrCQcRSqWK9XWfRN5Yf
	 gr4G8fT0gudFV+OAi0u9iBqECTpz1U+Q7vS01duKV5OWl6Qq9IA4YXurs03A5YZM1shE4
	 rzDXTrFW44oBKTxJ6LbfwEC/YlhHqa6Bf5NbsSEW2JbANIm3ImCndpdcjcQcythcayc4p
	 9DyqjAXKSsy77lO7f9K8f2jReT/6n1RH1WsQZO5lczn2jvk7We2CB3nvDOfhJp86iyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797440248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=lk1AX9rv3pk1u/e7zg2iHCQHfjKOOWpOOIG33dUFBFQ=;
	b=ZdPzjy5UmDzWuC1MwDDykv/olt1dcJzAJliBfS5A2O9HCH25EL8bNnS5KQx5m+nBzUSh
	 7o37ll3evO9mfMxUSIbZHfcVIGEQ2MKQWWiehcq2s+uOn42br0xxyHtbFpnh/tMnV7bfS
	 wktscuhdA5K6gDpwItXE7Lxhj/aK5/3bNgzzct6+copS07awdyNqWqrsE+LeoeqWBAhsl
	 8DwDPClIo2K8+iVEqd3khI3Jtai8rrvTeWQ80Oq+sczrQ92riWQiUIJb4Xm2F0SgOuIm5
	 ZLFQqQ5EXrJ1r/R/5vwTnbB/EIDH3DL0Ew5Kc6TcZUIX5pqWeR/YmIIkJesaXdnea2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797440248;
	bh=lk1AX9rv3pk1u/e7zg2iHCQHfjKOOWpOOIG33dUFBFQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Di74f7ubAzmAl665PASyWX3ZoulR/AzqgafjXrSbp+fkIKNhFoJbbkC/jYO65YLvP
	 MhJGZq1sEjfX6GyVw6ub6vYeoZnPF8sYtZdi4QnlWph51RpfuS/XCsP/DYv09MYcuL
	 C34HPJIk1uoNYVcR+rZD7qJopGne3IQ1Id1XkS5P8UK251JuorUA6YGTYOdK55BHiA
	 IcqmFb+NX0Jne2HdVsDnrhtYiSnINoZh7IsXxlcMpMncpMSXanQ58kRHRIlaSXDElw
	 sfoIwWReJeGRWBio0QC18JPXnIm5ADHYCB4tj9mPkTRTepo3D89V+rN9cGfK7H/K0l
	 5dwcvUfnhIveg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D39A60BB0;
	Wed, 16 Dec 2026 16:57:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CE09D2FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:57:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BE81281EC8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:57:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uZwjU8sSL8mR for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:57:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 09DBC81F0E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=CyBxHIvq
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 09DBC81F0E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:57:25 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-844a8bf7e25so1293811a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797440244; x=1798045044;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lk1AX9rv3pk1u/e7zg2iHCQHfjKOOWpOOIG33dUFBFQ=;
 b=CyBxHIvq8GYN6ofFt1OldCf85yGzErPH8akhrOswuyLBMl98Xb7MR6Ekr/hFybkhHG
 Y0UkLLSomcgwx3UCQB858xD8SjwCaOuUCGV/Nt7KLJUNSokhk4Ah35sBxsq8GoEQmGmQ
 aW5LZ5qVS62o9U5rhUCsjlFtdS2CFpunhYngI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440244; x=1798045044;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lk1AX9rv3pk1u/e7zg2iHCQHfjKOOWpOOIG33dUFBFQ=;
 b=ZhKCtHf3xIIaqttZYdYO+dgQF978aQ2yu2Hd8TD3GDJ2pzaqW6LjXj6zLNTRFPGXFC
 hPq7ovtwW5ZgWpItvNaH+wS4xSYYMmfNlt0mCtXmF1dMyNN34Efa0PzzISnFwfFcAabA
 4JKKuSgsMQOTT9oq2eVlAXVvNcX4kovCMG6e9qatQklJcMooQi4uRQNlDtJj/skJCor/
 sj826TULw9D8AL+crlYitCOST7DvGBrvqo0XlNFG7319OOTimAPIy3UwCti234n+q0qm
 IwVULknD8l4U7HFMR0j5qNFlcbnl+gNXPEZ/itqc+jPvsLqCv7lZh5OPJH+HY4b0wym3
 jPeg==
X-Gm-Message-State: AB4q+uEWBEeuughWth4UXjsFnc5a2dJzAyZNzeQ43RerLq40lVBy1Rho
 rcAnUY4me4AwxnSLEP0HCDX9PiOUbphFBKQJBlHf7c9j/H4ZIniICTQ0PfE24at6a/ShBMOWZ3A
 IsHuUjmY8/cPj
X-Gm-Gg: AZFdTZdmR8vVzzZZD0h7M9XaJ1x8CQfP7Bl4qVY+QHnHRYK1Zaa7UBSZ78aZDGcjXJZ
 rarEwKmRPNiqIeRatNvbMhb97++ORDAMB6HhHlr83fZ1Zywwt/Jok5UEcmvXCFcwD2LlPe93VqZ
 7BzFP1la885akIjlQCM9yMDeQt2AY2DapisTijxlPvWfdoSUZA3hCVN3YrXL0NWzCLF/xiKO+7u
 cCM+yO1tU3SRA4OJU0OR/xTcLl7ebhOveIIUunE5v29KRl8siFP6Nz9vwkQKadBfAPZtHMI/erA
 iqkEI+7OtZdQ0Yzh/Vi7tHGl6GK/7xoEru86p6NPb0sKZg6XuHsMZOkVJTKgzLLvsZ1+dm0sDIn
 MzF0jB2Pc10KRWh4M7ig7idjFngEvnaesOrIASlkEJ17vah87c5b/zBiKWlGmBA69WCkOEYsmQj
 vKweHGss2ss9LbR6PTAZG1qe8O3C3TDlSdC9lkcvvsPcoZURUqyFpi1ZHEE87oiSU1qOxGs4Nl7
 j/6jeI4uxS66+OBQYBA184nDYFl49wyo1l+gf0FvAJO26bDPTxKitwXC1Q6AHbNCRnMT1izC2aY
 8vSvFP3Mzw2Sq1UOdLrkxrvn7SlNoJpFYJ1EgNbGIRNPqod9v1MZTIzglIrsPKWhB2wLrwqBveR
 7Uth5M++QcfzfBN13xd87TCJKZ48jNIjFqH7lbf+NCXrY4vQXfh2TkSyPtAFvB5EL9dQF8MI9lu
 LnpASUFkA+5inUuEaAHjKhwXCXawqsUGoUyLDqdi/RG3+ssjFpJFA6QA==
X-Received: by 2002:a05:6830:910:b0:834:b015:ae9e with SMTP id
 46e09a7af769-866196e3ec5mr3092280a34.12.1797440244472; 
 Wed, 16 Dec 2026 08:57:24 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865920d84f2sm6125659a34.2.2026.12.16.08.57.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:57:24 -0800 (PST)
Date: Wed, 16 Dec 2026 10:57:22 -0600
From: Tom Rini <trini@konsulko.com>
To: Behzat Erte <berte@netbsd.org>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH RFC 3/6] test: Exercise FFS reads on sandbox
Message-ID: <20261216165722.GA3263933@bill-the-cat>
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <20261213-bsd-ffs-v1-3-13c5c8d1240c@netbsd.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="q1wtVmTxeIx9dNvO"
Content-Disposition: inline
In-Reply-To: <20261213-bsd-ffs-v1-3-13c5c8d1240c@netbsd.org>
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


--q1wtVmTxeIx9dNvO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 10:23:38PM +0100, Behzat Erte wrote:

> Use a non-zero partition offset to catch disk-relative reads.
> Check both byte orders and a read crossing the direct block boundary.
>=20
> Enable CMD_FFS in sandbox and install makefs in the CI image so
> pytest can build the test volumes instead of skipping the tests.
>=20
> Signed-off-by: Behzat Erte <berte@netbsd.org>
> ---
>  MAINTAINERS               |  1 +
>  configs/sandbox_defconfig |  1 +
>  test/py/tests/test_ffs.py | 83 +++++++++++++++++++++++++++++++++++++++++=
++++++
>  tools/docker/Dockerfile   |  1 +
>  4 files changed, 86 insertions(+)

Can we integrate with test/py/tests/fs_helper.py and then
test/py/tests/test_fs/ as well please?

--=20
Tom

--q1wtVmTxeIx9dNvO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayLC8gAKCRAr4qD1Cr/k
Ch7IAQCYToZ7GWsTsgl6pQF1xoQFf87MT11ml3Pl+nz/tYKSJAEApKRaN5WFex+t
ciB6Fb+nQTsFjBvafMdJYAjWWyaTsAc=
=lwNB
-----END PGP SIGNATURE-----

--q1wtVmTxeIx9dNvO--
