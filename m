Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E164606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 15:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JLVTD06M;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=hzIrfaQx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03D3E405DE;
	Thu, 31 Dec 2026 15:27:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F-4cBaHQC8FL; Thu, 31 Dec 2026 15:27:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 557D440612
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730847;
	b=V/1uDlpp2H7wzs9lZUsJTdHh1rImicy8m2F2VydP1vIaGDAN0giLErhJwfOc77zJT0wu
	 qPPI4zGx+yB30U6kIU9D5mRhOzMiAemFnA91pElcp3vMv8X/MrbaI5y2Pu7siGdIMI9FM
	 zzf8MivPS1XOV0gb7isug+LofDZz4OSWSB5nRatLrzbM/sNpbBnXM5zGKlZy8nPjVdu2h
	 W3H+qlUftqgyPVlMSPeui2E2U6HZqUEJIvNZK+uU4ATClaUWTqOwsaDOsIBVLBR4UhZOJ
	 v7j1BY7M3Vfq260rwJx2u+NbVAFEkpAmM+XqKsPJ/JgY3OKiZn6B9CsxWbKismw3NtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=hIuapZ8bQMa/ydRgWjhDPVHemHxXN/k4ScaUR9fRnSo=;
	b=sJfwUIq6lBCpp4QpN3cgQ0F/9PUGMzOEr9hJK/Rd0IGQZy68BhwwkmS0AgLuqWebkicv
	 PTHjf6kyaPtx/aEpyQoRX7jq6xKWB0RwHQVLsNOeHHveOxadRjUl+La5ycfcV7OM0mqzD
	 lSVsMG22DOD/HHVq+vsu9Qsn3/pf6nrFxPZcSJpSwC/6Kh9pTjDdTkumcfnjPArMikEm8
	 2VzbKHZOgnDbrgzsBjuUu9bdFd57w6bupCitzw9x4rchxXdt81wfGgM+nmqiJWKoYj662
	 8s/BxNmYfHa4pJ5KxgTezGnDSksLOXAVpoqZEVM3KSo/KCOXuuIeDNH36hjiLBi2wqQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=hzIrfaQx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798730847;
	bh=hIuapZ8bQMa/ydRgWjhDPVHemHxXN/k4ScaUR9fRnSo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JLVTD06MrFpjgIxdxmoma13Eom/F/f1O6lhy/aVzTmFbFxnM6YU4PJnwj6DnMvta5
	 1zUXTpsqTxyrWCquM1V5YuDjrXMxxq79hi3Nq+2X+QH3AJfCVczm2UqWqpdlj6kfKj
	 Kjx8loozEdORx8DQgr/vLdeU66dL9aGdMdTcX+JFdOJnPh5kzf2IPUzajzAP2DVyUn
	 Y5MYL67+KV24atXyZ0r+8ysBhkb5BDUibAKPLD/hP1p/fjCy5VbKCQimpyMrYwyuX6
	 mJhKBlb1RQm5hI++rPhEdJDru8ktubKpb9AF5BVXaPMszDcXQ35SFywDRZaMczw0+Q
	 EOo2nz5aG8QFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 557D440612;
	Thu, 31 Dec 2026 15:27:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B108343
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:27:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A362E4062D
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:27:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rC3ExIDdgMt6 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 15:27:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EACEF405DE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=hzIrfaQx
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EACEF405DE
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:27:24 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-702fd86d674so9531246eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 07:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798730843; x=1799335643;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hIuapZ8bQMa/ydRgWjhDPVHemHxXN/k4ScaUR9fRnSo=;
 b=hzIrfaQxj2ZirsSqnmEIBFJ+IyPw2nxm+Rp4+oyLdUxYawXsRIgBRj3H9bkU8L1yXZ
 wdZ/6VyP2Hkx6yvw7xI6w1NuNB5h9Lpy9AmWzr9oRxszzbqn8bAjJjfowSQZrtPZkCbi
 vjfEvTxcR8ytp8Ok1xj4kh3yZu+oVh50qB2xw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798730843; x=1799335643;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hIuapZ8bQMa/ydRgWjhDPVHemHxXN/k4ScaUR9fRnSo=;
 b=otTDIWLLq2KIczruZN2KBWzWNOA+8I+0v/dq1gZgvrgkwMLEktxjX/Q3NlC24z16ZC
 roxoCnMTzNTvVh5r3artpNCBixj4qSho+0YVkzSS3dW69Wu2m8M30EIL5+JJqrlhA67w
 rkAPdV+33qafeRPNTZ3yJLUEMJisuNgnfaT47UJ+YF/i2H4WB1IH5IIMx3DRroa9reW5
 ELr7PpqekKSn+KKxwSmIoN5aC88eEb46EQQxpoAIjwjQYqjkdqtZav5JX8zqV20Waiue
 mpm/DAdYo329NZzY3yMTRVxOlEMDh6Qam6vOiTwqKUdG0SsqegFG47qpf5Bo78fK8xjG
 CuPQ==
X-Gm-Message-State: AB4q+uEeYL37mX2UUnnuLNWi0L0Dmy/kK5qtJ7B7Ebr5rGKmm4ljnDQy
 n/Ar2D0yg7DDmy7K9MR27EQL1SpcjXlLqVaStOGMYyLf7AMKkiK+8WMYiZDMjXmiCe8=
X-Gm-Gg: AZFdTZeu5lVDvKzxWgG20KEBQwi9nsMhnC+TZlPLBQbuIPBPbc+ZGUxxN5JOU/Zt/Ah
 qaoBgsqSrTm60cLBFsUAZWbRll0BG+SYGhab5o6bTENVQpM2PJZWdOj6qXSiFrBx8BJHtb4h7t3
 EjfJOzcM8d++ZGTdi2GdNN1S9xAV84j3oqEN3h8Cj/qBEgq3I79GTKR7rfnVD3ToX9rT/8D0jy9
 USh50uIdgo00pew3q7o6xz4MllmpNlvJSbnLx04DiIaAPcrik03B87zfd483ELQy5ZEw0zkANLX
 EzQ6C36O4ufZedFKS5pxFCpbunkhQuRD1eh09DnV5i0BhJH5dbQdwDLIZu0l29fkzlOsr/63YV2
 WD2oLB9Pvl/0SewM25qWzUHN/OQyK3PltFKvM6c0LQLFlkiHXe0bcxu2rmrEl8vEFkhqu3XwZsv
 /2mwHIOrJKECNNt6vlzwNQBkqRCseAAAny+W1sDqiP+V8MjDZc2rbQkGSKigduWAYacrrv5eU0U
 27O2oYr1kz41Cg/v4w0w0EtucqeTk9aMZ9XDfxXwHBt5AHrKXKsIcwkNj5pW9K/jKxEo3u8jSgE
 CB+S0x4sZcMY+T0bvNgqiDXuR+rDTLGaWreEQLI0/C2MVGFduSiS2AynPMNojWgxmRBUs0eLqiO
 SUb2HstxnJgM8TyRZ/QsfrSr0JUALz9hyBnZjG+QWE0nigQ/AIEcrPP6lg61fklPMc7ixNqJvF8
 h1M5OMdW7SMn0xkqbPF8StcK+5o6mD01YD9Rzb2mxPMkEPU7WZSAd7
X-Received: by 2002:a05:6820:1c97:b0:761:957b:1541 with SMTP id
 006d021491bc7-761957b1991mr1748107eaf.33.1798730843596; 
 Thu, 31 Dec 2026 07:27:23 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-866540e8e91sm34926052a34.23.2026.12.31.07.27.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 07:27:23 -0800 (PST)
Date: Thu, 31 Dec 2026 09:27:20 -0600
From: Tom Rini <trini@konsulko.com>
To: Anshul Dalal <anshul@vominov.com>
Cc: u-boot@lists.u-boot-project.org,
 James Hilliard <james.hilliard1@gmail.com>,
 Greg Malysa <malysagreg@gmail.com>,
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Suraj Kakade <suraj.hanumantkakade@amd.com>
Subject: Re: [PATCH] Makefile: make maybe-uninitialized exclusive to GCC
Message-ID: <20261231152720.GU7757@bill-the-cat>
References: <20261231-compiler_fixes-v1-1-1d05064136d9@vominov.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="hDyWSlrnlIcHo134"
Content-Disposition: inline
In-Reply-To: <20261231-compiler_fixes-v1-1-1d05064136d9@vominov.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--hDyWSlrnlIcHo134
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 02:31:43PM +0530, Anshul Dalal wrote:

> When building with CONFIG_CC_OPTIMIZE_FOR_DEBUG, the Makefile appends
> '-Wno-maybe-uninitialized' to the cflags for HOSTCC and target's CC.
>=20
> However, this check is only supported on GCC and leads to build time
> warning for an unknown option when using clang.
>=20
> Signed-off-by: Anshul Dalal <anshul@vominov.com>
> ---
> Encountered this error while doing a debug build for sandbox on clang, I
> see that this was already addressed in the kernel commit 78a5255ffb6a
> ("Stop the ad-hoc games with -Wno-maybe-initialized").
>=20
> Are there plans to sync with kernel's build system?

Right, so this needs to more closely follow the kernel and then yes, it
would be good if someone picked up where Ilias left off and kept pushing
a kbuild sync further.

--=20
Tom

--hDyWSlrnlIcHo134
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazZ0WAAKCRAr4qD1Cr/k
Cm98AQCSGGFKDVVFkrG7MjlPcX8/olZKZfxq40xc6eiGLw3+hwEAyPWa4NQUDX9I
c3lvJ9m/R++JFY/sxHsFpPJxPjDSlAg=
=m/yP
-----END PGP SIGNATURE-----

--hDyWSlrnlIcHo134--
