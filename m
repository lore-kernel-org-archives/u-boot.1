Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32669606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BQUvvBDM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gV0A3zoz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C877360F6E;
	Thu, 17 Dec 2026 22:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KtYBY6_ifmFi; Thu, 17 Dec 2026 22:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A443160BB9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797548312;
	b=fqpNAylblLDz1BCUzBjeShwSFvb0Etey5izXPpV3Az0gNrR3ZxRtIsby096l/nqL9d1u
	 P1zc7RTb2rSje4qHVE8Bw6hHHEHIR6IsUYtCDc76WTVcgub8Bsib978feapLJ9DQvDUYY
	 0I1bGN/jk78uqzWTRroNCHB2Q2xMK1qbhFnV4gp8OA83TIsEdseOxGHMyrYGxQ6P2UlEb
	 TPEF4z52U50PpNzBacBJYU1fx/N8OGSTIJ9feMNnslSpcURPAxQFF3vdEKRAM5zX4Bg/b
	 OEeGBfJxyLlWext8V62EGwkU6P1lgs35qutbVRbvxxUZgYZtixLOTWQgsd3ZAx4mQRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797548312;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jTMgEWxuLtK5Ha7wTlHgdRaP3Qtm2sQhCUoI1GhtenM=;
	b=aoSMrKZy2DaDZwHEtTm4LJgt2cwZ8rqbkmw47uWbTWzKU9ypDSovzAjrx0D1ze+FmwQH
	 XQRYMcO+rwsPFGYKjrryvmRWMKTMs+JUwNLU5BQKVowC8UDskjZHAT/RXfsEbs6948XuU
	 WPMgbuo3ll0SuK0taxp32gOJJqr8BCUkI7KKH6zFSVJqTzK/P1IHOvo/BaHdTT1AgF8Rf
	 UIJueYEK79BIYOiqRW9Ydd5EpzopB9u5UM3MZ7wq09cnXxirBBhgaBfSTMGUAWX0CZALd
	 SQi65W4WJCVmCw2s1kvW59wqprAx9Jpcrj35Q4v6iH0Xp5ZP3JOmm8FVXDmWPNQVw6w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797548312;
	bh=jTMgEWxuLtK5Ha7wTlHgdRaP3Qtm2sQhCUoI1GhtenM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BQUvvBDMv6i/WkC8IGwerE+iQg6SQ3C2Zn70wtUiigNAwA6MM86qMyxV/qyHvrGwB
	 y48xq14aW+wHf+f/poqLn1BMb/+2knOj8QahuOjfub1pkSwX3zfp3R3a15r5iF8mXB
	 wP9k4eky+eOMY/4htYtxVb2Dy0iX1a8TiH9GGPuOAabWH4qAXJdRldjS9NzutUAbyC
	 EqGumq5qml1avzyYi3oCc1gHgG1oTJ/JBAsa7Kf21Ov6SZ1HEUGZ070XXt0YXCoIRx
	 Y0QqbYXo6J7yNnQPIyhOW0dnFuCkZ31ZParQhV3lIiaD/bEqRD0CGjhYafQG1bvSl7
	 DYXZ89wFLplZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A443160BB9;
	Thu, 17 Dec 2026 22:58:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 851912B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:58:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7702C82134
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r2-DNsrgAZB6 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C2E282130
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::e29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e29; helo=mail-vs1-xe29.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gV0A3zoz
Received: from mail-vs1-xe29.google.com (mail-vs1-xe29.google.com
 [IPv6:2607:f8b0:4864:20::e29])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6C2E282130
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:58:29 +0000 (UTC)
Received: by mail-vs1-xe29.google.com with SMTP id
 ada2fe7eead31-7db7f87b82aso365708137.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797548308; x=1798153108;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jTMgEWxuLtK5Ha7wTlHgdRaP3Qtm2sQhCUoI1GhtenM=;
 b=gV0A3zozD0OnVN2cnFDAyDPmJCSAAM7i/TjYY7s/GrVDYI9Ckcv/uagqIKgDbxzfoo
 v1ae7r+vs9VrA1LEgFurBte4naUdNtoVZTPn5+ifuFXY3MLy8Ja9aXEGTvnKXZA+bZtu
 xI/4Y3YGDubOXykEFaV0VtpmhvLhFWRqkPFPhsatoTlW2PHStPiTRyD0+srLQs9xveOK
 5CKgYkEXgoVugExFxkzegQzgD3ROpNUZH3GeWjJZ0UVzBUczBwqY5JJlu393W2alCOF/
 V0aW20NGUUW0LGOhJviiG/DCzRojX1Fp3j33TF8FpvCSadQRk6KEYRRqPdqazX+lb+gE
 YYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797548308; x=1798153108;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jTMgEWxuLtK5Ha7wTlHgdRaP3Qtm2sQhCUoI1GhtenM=;
 b=iOiOcPE/3CJvsIDqSzSx3SCfK1IZRC8nyWQsx1S0f9A7I/VQOAWlnWek/QAiVfW3sc
 V4JitRjpijZYIC5VWEfVPgkhbtfGWtPH0Bc7uHAZFdHZo3j34Ne1WAZaXsMsTB692+DQ
 OPxC/Oyuf765QsBqsucSjzgS+u8W9f8zjRTLC0d0J36p0Ec5myzpL3yRAWcryewQJw/D
 kxq7/5FqWdqmFABpQONuo7DvHoBBXZlBhW2sgnxCb7pdYTa10/vtfBH1n/HwL+r62t5/
 AIFys+BLZkLU91XQtErSqNEN68fOPLK9eDbW/kxgYyC3iyplHGc9wkYp3nYay5VnEtPB
 UA5g==
X-Gm-Message-State: AB4q+uFUJ4/js65T0i00CtekgBZRltSs5Jm8uIpA7VBCl32D0h2VwdfD
 0BYcB4ha6ofRQjHT2VzLX+zqMYpY3iCPIa4WjWW10TPJdVWfZVAMx3aMTKklbF7tkpXGpjd1/yL
 f6Zm0FG9KwAhSZ2hvsGKnUYlx94Z3DpA=
X-Gm-Gg: AZFdTZd+Io7NeWnN7AiWNtNK6TQL1jMQT19YGp7Ym0jKkFeIDhDL5ewpcVkics8Of8x
 eMm/SWm5Nor3+4VT5NH6lvXrrbY/is7xXt6rX1kBPA9RS+1X7/V7v6pgaLSg+gxZ+M94MAb2xuG
 1VUlCv2rVuFZB5/5zR0rwOHDWZCFOoWY7NQax9mkZm5GFPo4vU9F6TuUOjLwyaHiMx3hFn1AJGV
 f6kTP1loH+Ffjuu1pGMVSShZ22HInq4GnTKOFMUFwfnQgn0nqhDvhtpn09OoDySWIE5UV1fwGdb
 hnglV36FHlW0KshxHVbLGDqHZQ534Fv7ONItEOqqS7p+oruNguO+tGdCiM+GVqKheRVe902sSOo
 W00Dd0qUnmGypsvZ294jL1cgI68I1Bh3bnO1rFJCaI5u+/mBjJBi0aBhKbgnE2gHaOL8vJtSml/
 KLOw==
X-Received: by 2002:a05:6102:b08:b0:7db:867a:ef6d with SMTP id
 ada2fe7eead31-7dd6c1bc147mr1765858137.15.1797548307865; Thu, 17 Dec 2026
 14:58:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
 <CAMDkj5zFYSWdZv7Ry2awYkQ1oOOEUJfm9VenM4NcYo58aJUnKA@mail.gmail.com>
 <ayQ98iVf2GinvtDx@monster>
In-Reply-To: <ayQ98iVf2GinvtDx@monster>
From: Raymond Mao <raymondmaoca@gmail.com>
Date: Thu, 17 Dec 2026 17:58:16 -0500
X-Gm-Features: Aa3M54o3qXoUWPG-vyhfFwBzcpHMOHiHw6P7FCUyflSJscbzV_IX0CGKB5OeKmE
Message-ID: <CAMDkj5wZb1xaAuvFy3=oO53eJMkSdJzXHwDtDm1JsLh2z6Ck7A@mail.gmail.com>
Subject: Re: [RFC PATCH 00/16] lib/mbedtls: update to Mbed TLS 4.3.0
To: Anders Roxell <anders.roxell@linaro.org>
Cc: u-boot@lists.u-boot-project.org, ilias.apalodimas@linaro.org, 
 jerome.forissier@arm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anders,

On Thu, Dec 17, 2026 at 2:54=E2=80=AFPM Anders Roxell <anders.roxell@linaro=
.org> wrote:
>
> On 2026-12-17 09:48, Raymond Mao wrote:
> > Hi Anders,
>
> Hi Raymond,
>
> >
> > On Thu, Dec 17, 2026 at 5:37=E2=80=AFAM Anders Roxell <anders.roxell@li=
naro.org> wrote:
> > >
> > > Hi,
> > >
> > > This series updates lib/mbedtls from Mbed TLS 3.6.0 to 4.3.0. In 4.x
> > > the crypto code moved to TF-PSA-Crypto, and PSA is the only crypto
> > > API. TLS 1.3 comes later.
> > >
> >
> > Thanks for this RFC. In fact I've also been working on migrating
> > U-Boot to Mbed TLS 4.x. My series is based on Mbed TLS 4.1.2
> > (LTS) and TF-PSA-Crypto 1.1.2, and I'm planning to post it early
> > next week. I think my series addresses most of the questions you
> > raised below.
> >
> > I would prefer to stick with an LTS release, as we did with
> > Mbed TLS 3.6, to benefit from long-term maintenance and security
> > updates. Is there any particular reason for choosing 4.3.0 over
> > the 4.1 LTS branch?
>
> No, I just took the newest release. I compared them today, and 4.1.2
> has the same security fixes as 4.3.0. The Mbed TLS code is almost the
> same, so I will move the series to 4.1.2.
>
> >
> > Regarding the subtree and generated files, I believe we should
> > keep the existing subtree approach. In my series, I use the
> > official release tarball to bring in TF-PSA-Crypto and the
> > pre-generated files at update time. This avoids introducing
> > additional build dependencies and the need to maintain a separate
> > mbedtls-framework subtree.
> >
> > Another difference is that my series migrates the hash and ECDSA
> > shims to the public PSA Crypto APIs and retains support for
> > MBEDTLS_LIB_HASHING_ALT.
> >
> > Given the significant overlap between the efforts from you and me,
> > would you be open to working together on a combined series once
> > I post mine next week?
>
> Yes, happy to work together. Since the RFC is already out, could you
> share your patches? Then we can pick the ones that fit on top of the
> RFC, like the hash and ECDSA shims that use the public PSA API and
> MBEDTLS_LIB_HASHING_ALT.
>

I finished the testing earlier than expected and have just posted my series=
 [1].

My series covers the full migration from MbedTLS v3.6.0 to
v4.1.2, including the build system, TF-PSA-Crypto integration,
crypto shims, EFI Secure Boot and lwIP TLS support.

It has passed the full U-Boot CI pipeline [2]. I've also verified
that EFI Secure Boot works on QEMU arm64 without an RNG device.
The size increase on qemu_arm64 is 0.55%, with a slight reduction
on sandbox.

Since we have now agreed on v4.1.2, would you be open to using
my series as a common base and building your additional changes
on top of it? This would save you the effort of porting your RFC
from v4.3.0 to v4.1.2 and avoid duplicating the migration work.

In particular, I think your PKCS#7 improvements would be valuable
additions.

Please have a look at my series and let me know what you think.

Regards,
Raymond

[1] https://lore.kernel.org/u-boot/20261217222424.834621-1-raymondmaoca@gma=
il.com/
[2] https://git.u-boot-project.org/u-boot/custodians/raymo200915/u-boot-mbe=
dtls/-/pipelines/2521


> [ ... ]
>
> > >
> > > The patches
> > >
> > >   1-2    riscv bswap helpers, drop the secp192r1/secp224r1 vectors
> > >   3-4    update-subtree.sh and .gitattributes
> > >   5-14   the PKCS#7 changes for EFI, one commit each
> > >   15-16  the Python packages and the port
> > >
> > > The branch also has two series that go first: 5 fixes that do not
> > > need 4.3, and 4 PKCS#7 fixes for next.
> > >
> > > Patches 5-11 and 13 change Mbed TLS, so they should go to Mbed TLS
> > > too. 5-7 are Raymond's Mbed TLS PR #9001, which has been open since
> > > 2024:
> > >
> > >   https://github.com/Mbed-TLS/mbedtls/pull/9001
> > >
> > > 8-11 and 13 are mine. I rebased all of them on the Mbed TLS
> > > development branch and added tests, so I can send them to Mbed TLS on
> > > top of #9001. Raymond, is that OK with you?
> > >
> >
> > #9001 is still pending upstream. Please feel free to submit your
> > patches on top of it.
>
> Thanks, I will.
>
> Cheers,
> Anders
