Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4B5606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FjqkWVdk;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HupKzuyn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B121540D1C;
	Thu, 17 Dec 2026 20:02:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wEmkSAkR-lge; Thu, 17 Dec 2026 20:02:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6E3940D07
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797537720;
	b=rBAVFEEpnp6xydYKR94LHhpHgkpoQlqucejxYPq05QIOo3C/JMu5OJgOvllopxx1omM0
	 G7QnUa5PK5n0Z8Mzb2YjzU6csTmszZ+fI3W6sblUYrbKW8bQEdpsd6eZnmRlV74nSO3NP
	 NtcisndD0dA1KGta4a0Ol374MTR167+NevNmKhdb7Q//9ScosNPMIvFVnCIqYBvKid9ee
	 tSk0CT8/0nnbPDL/Rjo8AaTwYFuVI6IXoRuOekp9pXj5jDPrCviDm3dgKH2C4Q0y8avkM
	 PTcmheegyIrnfiuPClXy5zmTyI4wOv3i8jaR1tha9F2YSln5DEI65zrJoPCjbvc3nlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797537720;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=p78zffhoJZqkSx9I0J5bD4fr36jCUwcG84HB4OrcU2E=;
	b=DTBlpJUdns0AtPyF0VJ113Mqjbi6Ywipr1l07pNp8+i/f4C+VM38a6HP8q6LvwNaku6W
	 9E2vXrrvKvpN8Tzc3QGPSRtBx5T3QMiyvL26HiIB4u7XiL85gYD7k25BtN0OugY/Y1CR2
	 vXPSUIYw8AUgrVtKpNsLTIfJ0HUvqgdVwoi1U5WIft2el8RnsuOpQ628wLgDbbXzKWE9+
	 swb7gb+4Iw6yf8UyAYNNen3OiQRgJy2j9TWDW2BV0BA34T0oJ0XV6HQbkMI1+qcevxW2L
	 awQFPzZ32A6Ao4WGsIpdaoS+2m3IVuz8t6E2GdUnloYW4NU3vMdjBLXdPZgVblyNGfQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797537720;
	bh=p78zffhoJZqkSx9I0J5bD4fr36jCUwcG84HB4OrcU2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FjqkWVdkD9SXLGVPRVVpHQzowkZnxlfmd1f5FgfsufgbY3U7YQKakwbUa75LbMkfI
	 TzpUl5Z1thndkfsmB1YVzHzaHt6+3h7PJSSZ5LrHfgZxZqfxBIlo03kH4ajq35IvXJ
	 WSrIGhn+2AFyEJZLs3eUNGWpcmLGtMMND1AcXMWzSkMKt9Bj/j5aqcaB60gwn52ns3
	 plYg4ZIOEj0f9RQc6ECAi+Mq7woYv00yDNJ+Xjv2reD5MU+UgAudsyHipUofutJQYI
	 uf9g8hYlrJJygDAAYC+xMqFMTNToQ36EjKa1xRhJx0VsDZC3Pe5WdEbK3FxtQVHKZh
	 X805xsrPjsksw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6E3940D07;
	Thu, 17 Dec 2026 20:02:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C04DB2A8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 19:54:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD7F081ED5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 19:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x1A1duGfmG-6 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 19:54:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 70C6881ED3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=HupKzuyn
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 70C6881ED3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 19:54:29 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6b896db8f9bso79981a12.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797537268; x=1798142068;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=p78zffhoJZqkSx9I0J5bD4fr36jCUwcG84HB4OrcU2E=;
 b=HupKzuynsxBUFs/BnsxZiMkr/VWVSi8aCv3IBzexsLWaqNMfTdXQc1QVM4z3hpFnVv
 YmEXsA5Ddou8wmkpskrF2LdXfkxeLO8e/sDqH8JtC3rdxLCF/N2jPEMtuRnnyEc9gKrV
 qdvLjabZZLPWxueKCIzfgQBGTRuDbIFdrGFoG5c+Ql3EADbZnQRV6IkvrzgovT/zz3uw
 Q/MJyyBBxRH5QI1wHQ063OG4vbT6megrYti8VDXoGLdRJmDWYu36h9RTHGf/76S085rH
 5DzVm+gNjee+azM5CebV9kIOX1wuZLPAupGek5gJwEjhcgLHCwz+bqkCS9cjphTBKIRi
 +bMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797537268; x=1798142068;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=p78zffhoJZqkSx9I0J5bD4fr36jCUwcG84HB4OrcU2E=;
 b=n9rq5AbCwUkwMDEeFmJrbKBYEAZPZ4CWXHrqCObJPd+SSi3HzULsnrhfaevIsxxkdv
 3V1oQG0YSmRAHsqZgkUF0Kpf9vnN7sPxjHgy5GQrrGOd4Jcz/zsKbu5X5eahR8eN8AY+
 BhtVjjPSqg3K46D0X8QYeIHcAgVzfEpfJwvnbg5aWEpSPk6ejlVNiWhJreKOIrqL5p2F
 A8UvQdfsYONBlLyjX7yV0r87Kf5wP1wNb7HlAXwW3YHoK27/UoRpr10a+Jao3oQRd89H
 iCIbowqFNedaPp/khyppp2eK4hCZidPp+S/kkcavFjjOXzkDKLzy51593+1LySksnjEG
 FBQw==
X-Gm-Message-State: AB4q+uFxTw2YijXdrTKP6uw7KlyWm3pXsvodcje0ebiuZhTaAwOexleR
 ndQHaFczXlFGvssNng5Pt+0cK4Qe0QwWmkrOWoixA42/KjJGrIiQkpcB8vnADgW2B4M=
X-Gm-Gg: AZFdTZc0yHKcJN5XBJWB12f/r0ogU8VNo9KShAjvgYYNdvfojGSaHKtQlXnS0Fsey/2
 IX1M3KCwFE8eVyAHEVrQuOHeT8Fh36zoCg+ZgvN59RDcy12L+n7Ent3Wqa+ej9WTmVFLmgqB+OQ
 FeveaIAc8zoZPctu+7gaG5UkODN9Ev96RiDM0HYlP6vxYArhiTWsT9UE9IkSfgQeDCEDWkSdZ/s
 NnptM/yZJNhTnmSycv+H7RkVd5J1xdoQy1ja2jgImE5lXmD8n8Kz/Mm9x0whJjqF706MvD5tLvV
 QGi5mvdRmkZztROiRMbZGT4LXGQF/SiA5xQwCCrCK+jBCavRf+Fi1xC7h+5eJi1NMhW+Gq6W/9T
 d8bXQpAO3uCtJRSMiqoScf4MDyJpX8ckGWbOq9ApXBSrg50sZqtKJhYH/gQjxp9uqg78Yqfl+uS
 eghvU8SNfcjTONcBw93JFwGjAoBndOjjfffQrJBkEu3ROtuv/RXFFaJPDdC/yVRLLB2vW71CVUW
 UxiX4pKqJ0qYQhKS3X6VlQZtezo6eKS2Cr1LNW7nB3Coi2PUS4QFOAwZTkPEG5BqtfS1gjL94WA
 NGPVarraYZgctExBE5eOP739A/ptAzYukFjOFL2+2KcC0sv3udDD4IsaZ0Odt1ZQ1z+vqrfiQa2
 8zKCbUoU=
X-Received: by 2002:a05:6402:795:b0:6ba:382a:57ba with SMTP id
 4fb4d7f45d1cf-6cb346cdf87mr1708145a12.2.1797537268126; 
 Thu, 17 Dec 2026 11:54:28 -0800 (PST)
Received: from monster (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805b2868esm3226205a12.16.2026.12.17.11.54.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 11:54:27 -0800 (PST)
Date: Thu, 17 Dec 2026 20:54:26 +0100
From: Anders Roxell <anders.roxell@linaro.org>
To: Raymond Mao <raymondmaoca@gmail.com>
Cc: u-boot@lists.u-boot-project.org, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com
Subject: Re: [RFC PATCH 00/16] lib/mbedtls: update to Mbed TLS 4.3.0
Message-ID: <ayQ98iVf2GinvtDx@monster>
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
 <CAMDkj5zFYSWdZv7Ry2awYkQ1oOOEUJfm9VenM4NcYo58aJUnKA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMDkj5zFYSWdZv7Ry2awYkQ1oOOEUJfm9VenM4NcYo58aJUnKA@mail.gmail.com>
X-Mailman-Approved-At: Thu, 17 Dec 2026 20:01:59 +0000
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 09:48, Raymond Mao wrote:
> Hi Anders,

Hi Raymond,

> 
> On Thu, Dec 17, 2026 at 5:37 AM Anders Roxell <anders.roxell@linaro.org> wrote:
> >
> > Hi,
> >
> > This series updates lib/mbedtls from Mbed TLS 3.6.0 to 4.3.0. In 4.x
> > the crypto code moved to TF-PSA-Crypto, and PSA is the only crypto
> > API. TLS 1.3 comes later.
> >
> 
> Thanks for this RFC. In fact I've also been working on migrating
> U-Boot to Mbed TLS 4.x. My series is based on Mbed TLS 4.1.2
> (LTS) and TF-PSA-Crypto 1.1.2, and I'm planning to post it early
> next week. I think my series addresses most of the questions you
> raised below.
> 
> I would prefer to stick with an LTS release, as we did with
> Mbed TLS 3.6, to benefit from long-term maintenance and security
> updates. Is there any particular reason for choosing 4.3.0 over
> the 4.1 LTS branch?

No, I just took the newest release. I compared them today, and 4.1.2
has the same security fixes as 4.3.0. The Mbed TLS code is almost the
same, so I will move the series to 4.1.2.

> 
> Regarding the subtree and generated files, I believe we should
> keep the existing subtree approach. In my series, I use the
> official release tarball to bring in TF-PSA-Crypto and the
> pre-generated files at update time. This avoids introducing
> additional build dependencies and the need to maintain a separate
> mbedtls-framework subtree.
> 
> Another difference is that my series migrates the hash and ECDSA
> shims to the public PSA Crypto APIs and retains support for
> MBEDTLS_LIB_HASHING_ALT.
> 
> Given the significant overlap between the efforts from you and me,
> would you be open to working together on a combined series once
> I post mine next week?

Yes, happy to work together. Since the RFC is already out, could you
share your patches? Then we can pick the ones that fit on top of the
RFC, like the hash and ECDSA shims that use the public PSA API and
MBEDTLS_LIB_HASHING_ALT.

[ ... ]

> >
> > The patches
> >
> >   1-2    riscv bswap helpers, drop the secp192r1/secp224r1 vectors
> >   3-4    update-subtree.sh and .gitattributes
> >   5-14   the PKCS#7 changes for EFI, one commit each
> >   15-16  the Python packages and the port
> >
> > The branch also has two series that go first: 5 fixes that do not
> > need 4.3, and 4 PKCS#7 fixes for next.
> >
> > Patches 5-11 and 13 change Mbed TLS, so they should go to Mbed TLS
> > too. 5-7 are Raymond's Mbed TLS PR #9001, which has been open since
> > 2024:
> >
> >   https://github.com/Mbed-TLS/mbedtls/pull/9001
> >
> > 8-11 and 13 are mine. I rebased all of them on the Mbed TLS
> > development branch and added tests, so I can send them to Mbed TLS on
> > top of #9001. Raymond, is that OK with you?
> >
> 
> #9001 is still pending upstream. Please feel free to submit your
> patches on top of it.

Thanks, I will.

Cheers,
Anders
