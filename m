Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D63606A334
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 20:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NR1dw58Y;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=q/V2NiMN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 550AD40759;
	Tue, 22 Dec 2026 20:40:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I7jv6WaLDFZk; Tue, 22 Dec 2026 20:40:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99C424052E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797972053;
	b=Xdoj6kdRI5ORxlart0oD/mM3anC1bOe4Bz6IS7z8wFxmt8U48l1u3EBDmQMK1oD+yZRD
	 0tmjCwvH0hUKSfnqMMl1fVKGL0TgK+7mf5i5p9A7SK+Zf1hMb1TOwE0DJparnSODACjOn
	 X/oPlea2W4YeFjJ1remfMZPpVOn//5mRJrgzef7Zk5YfWiz2C/H45L6hj4GU71D+4LbCL
	 6hU2RvcXZvkci2cYSmKUghltkSMRf8yMY5vsDQaGvAvXAs6E9dNuqrhFs5b1VMkpboaT1
	 dvwnMxCewSOe2/8CgLHMKjslttQQ6teFeK9f/n0Tv8+pgqcifCQjKvEimtmhNArHX1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972053;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=LYfpJjPFVecbFJOfMd6vPXQ6BuLOOmkqwVc6Cfmlvsk=;
	b=Eu1q/SO+CDLKjPOCBT+z8t1AKhRzcMm/nIuqAPJjCJX/YY/nNbM1XbQjCK/K117qSnAh
	 RQUv5qEIquRVSQOeiXYcdsrSmtxAczVkTBE2imAxeodrI9pWUJq1L4Q2WmEk/RIObQZVu
	 /aWaNCyqAZAJS9bwK5q4TdI07psjhj/izXg8l27GbUZsbPo3XuwZYswurF3U4AVbBwCPt
	 wGLyezII8iuKQU8Mq95KnBuPU436JKx0Gwx0bzK8nzLRF6YTfTTMPH7SzPyID/esVR7iM
	 CY9l+mVkDGxGbZUvFvbKe2oMiOgg8SFBWM/e57+jk/OPJbCg6A4CeZaKT4q8+aSxKJQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797972053;
	bh=LYfpJjPFVecbFJOfMd6vPXQ6BuLOOmkqwVc6Cfmlvsk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NR1dw58YxfpaJ7CWsZhERknZoq9kKwUo0F8vIsgNAK51lKKql1tY9JAzMHnRrYwNf
	 TuKpVOe9Y4+C9hEEvUq3dhCo57iN4ris4PDiEMJU2daf06Z7H9+u4tO1U39BvaonSb
	 M6wJEGrXqcb3gz/bpYnBU0Bm9ByDWpuZxRIdFO3G6nuiXa8k1VJdbBCHizvJQr4S2Q
	 ckU/Mbj9X9bcuRwgStODha555K2kwi5JkpgJ2vT4B3VVPv3TupE/wM9DNhNN6fIiaF
	 MI4DoyxqO0PXkamMg292inKsv0ZfnzeDjl1WXpQM1mNH3il8cD54qNsQseOHTygXej
	 i7Pl8+Eycc0hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99C424052E;
	Tue, 22 Dec 2026 20:40:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DC5A4105
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:40:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B9B1260A45
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:40:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id waTxRtWtti_U for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 20:40:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA693605DA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=q/V2NiMN
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CA693605DA
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:40:49 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-8654be80da9so765740a34.2
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797972049; x=1798576849;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LYfpJjPFVecbFJOfMd6vPXQ6BuLOOmkqwVc6Cfmlvsk=;
 b=q/V2NiMNqDcujeAw54KvshVEbGQYaYw3H6i2jvaoroeKZdwYuzFE4/l694zTdNAg0m
 2YtSooeFg6XvyxyBtnFvpO4rfV8xVL6+SjhrTH7I2UFTd3+AXKC5TmzlGhIVWdU5wEoh
 CeeswKfMVwVneoX/ocyIY8I2yq5rDvTbfOTn8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797972049; x=1798576849;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LYfpJjPFVecbFJOfMd6vPXQ6BuLOOmkqwVc6Cfmlvsk=;
 b=DYodEtZHSO3f93+Wu32dd0sb46Higk/SoMjr+H03M3LGkIIX2KecfKpMDeRJY+CIIi
 AHoBL1l2u64kgye1Q//pYGUcB5rY5uGgSoFIKqwqW020Y2RoiJF5z10ilx6LEe1xdkD0
 SHgCPy+EqSfMxI144J89pkcDMqAYzzAuClEKVJpqSRXfTemFST6QvKvKVFRozGnRCUxz
 Z5skbaRMGSiBIvJDpIZSEYGqfkPaVOV2fkTBPLVBF5usSnxvyXpdAtKVPbGwjJMCprNW
 UBjFRBdp3izXTRkNUtExDPzxYWD330+MawlAEa77KnM1OK7pFgkAmsyLjW4Sk7RZqUWr
 ti2g==
X-Gm-Message-State: AB4q+uG5DdMsrGyEQw9LTDyVB/BSkwgVzssUvwkZckh2OYDiH+swOvHE
 rSE10PtLqunglfNLaPWxkWKwOUdiTzDZBreoZuj1rbUvDwfWuCA+jT/UmzAd0AuWCNY=
X-Gm-Gg: AZFdTZezKtnQSGTEundX7y+CyvFK0NGkqfodAIU7NJLDF0PHaHue85ILGDjcSAaowEc
 BHERzTcMRS7z7jwoGC3piR7RbAlkn5zCf2UfbXpr5fuivHzDY0nK7nDcGflNpdkycrUAYiX5Cus
 qQb0Z1WFtt8ebi5mOePKwJvwmOSgDhDOAHyPOzDSLe61M20VXEU/o2jFWv7LL8tXUlKpl5XSDuA
 BHNURkWNjkUCNFv61KrQ+oIIY3znMPFsWBVJiJMILls6Jz/9OSfBu5ys4BEjQoC9Kt1doDmp2KM
 v0OYqrDrN2gPIuEWqSLT86YPspYMMNlQUQdLtUWZjmW1L5q8P1JLQTHMcXArhxQM8UMqSD4iUwo
 OC4CeJuJMf5grhaFMZgfobKhEK4LjxhycPY+yw5aKxIbssk/OohGQWHPANIcMqkdURkIYpYmGJa
 7fp6E/wfby0bWhjdboCYmYeoQidKHGqGIiliuHnqku7WgGQ6T6KL1XF6Gtd0NHlrnBK1KzHAYbY
 /4ti1ElJYqiOu8Vqf7L8Amk31UjeoLJTWo2Do5glDLVWJdLL5sbWXukDL7uTaxBeE3ff7wSnHUn
 5l3agoBktojmfiBGzI2yP2Zmp70/hAIw2f7z6GJhoT65f0qMV1+WqZG5zLlnF3laTnLrmQbttXU
 QtbMQuw4BUmIDNqGZek/8LjbkOPbL/tBUcjLlwAdC4OfEp/umme5N6ZWs8uS8Ad0Loq7ta3J91o
 yAN/uaWCijRUf2S72WFcl6CwHbYLv5TXM6MP2e0edHeya038Jdj5Xm
X-Received: by 2002:a05:6830:4c0e:b0:862:c685:84b9 with SMTP id
 46e09a7af769-86683fe3f95mr2627580a34.10.1797972049054; 
 Tue, 22 Dec 2026 12:40:49 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d202636sm12016822a34.21.2026.12.22.12.40.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:40:48 -0800 (PST)
Date: Tue, 22 Dec 2026 14:40:46 -0600
From: Tom Rini <trini@konsulko.com>
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: u-boot@lists.u-boot-project.org, quentin.schulz@cherry.de
Subject: Re: [PATCH] dm: read: Return u32 from dev_read_u32_default()
Message-ID: <20261222204046.GA876152@bill-the-cat>
References: <20261209084007.3181029-1-joshua.yeong@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="XBcAAjWszziwbNry"
Content-Disposition: inline
In-Reply-To: <20261209084007.3181029-1-joshua.yeong@starfivetech.com>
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


--XBcAAjWszziwbNry
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 04:40:07PM +0800, Joshua Yeong wrote:

> Commit b4b66e2f298e ("dm: core: use u32 instead of int for
> dev_read_u32_default") made the out-of-line dev_read_u32_default()
> return u32, but the inline version used when DM_DEV_READ_INLINE is
> enabled, which is the default without OF_LIVE, still returns int.
>=20
> A property holding a value with the top bit set then comes back as a
> negative int, so a caller that checks the result for an error sees
> one where there is none, and a caller that stores it in a 64-bit
> type gets it sign-extended.
>=20
> Return u32 here too, as dev_read_s32_default() already does for s32.
>=20
> Fixes: f11c7ab94d2d ("dm: core: Add device-based 'read' functions to acce=
ss DT")
> Fixes: b4b66e2f298e ("dm: core: use u32 instead of int for dev_read_u32_d=
efault")
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> ---
>  include/dm/read.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

This leads to failure to build on r8a779g3_sparrowhawk

--=20
Tom

--XBcAAjWszziwbNry
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayrgSwAKCRAr4qD1Cr/k
Ci8XAP9kmb7pdPFIc7u1pwZAcF21N060xmoIGMmrCVdTmW6hGwD8C+IA+HjhQrLS
SyqLQxW+RYz6ztQEZGc9aEpdmzJ6zgc=
=UZye
-----END PGP SIGNATURE-----

--XBcAAjWszziwbNry--
