Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D520606A331
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ORk4Dbbr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUSE91gP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E182440C04;
	Fri, 11 Dec 2026 16:15:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AuoGtlL60leG; Fri, 11 Dec 2026 16:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AEE3040BF7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797005729;
	b=KM1/VbRSocmrP6D3KF+tBTxLur0cZcG2T2DAnLyFfyhY5ICajTaITQQZ3+UWaEDJ89EC
	 khitsZ+beRgtnL//Ut3IhSkYzzIF9Fo0vglSxxRvAayDdBQtpgVnn+HXXa7uTZ3hMwI3/
	 h/Nm5JUTVBEr11tDjmd15WtrPGUks5IImeQ0iu2c6SXsJT3zLVf/EQ5Zo0ri6HRqHOqun
	 dSLYQV+ubpjYMQyauTKEHJr8QJefm1W9ZFsVAur8k/c1aLjw+oIdQJ2lGNnpIkOqIJ65l
	 yvr4BELY5ucPrxxkJyodvFd35p1EXwy8FMmnwucjJlnFzLACkintsCSdUZE2cfitdpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797005729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8R01cqikMUIybTE8W3t47hHlFdQFzFQuiU2NCQY8WAg=;
	b=RGhPKoT0ISX+5NVhsBNgR/TMr6LvLVxks4Ba8C+OoZYzFmwF7k3xWNbOicMvUuG/0KFc
	 RmKSvqlrEdNhEsO6XdKNCAJQNPpJ13xsHp1iSgDKDxEYovQYx5uvgUTLWuUAEm6qURxrV
	 Ca0olA4KFXP6n/v9f5mOhZg7+WsgxHW136a7cbKMLqA4BOXond5DF17zVBLHF4L4ASLsz
	 wIkJssGtjGmvRZG5YNurCq+FEnKFdmAzW+0kiU6TbSaH4io+hfTn427IQSGKTQxV393n4
	 3Zvi0aji5AUlTF3aMhjupAHB9PIQe4I680vZ+PqcTjDIiLE5knyElxCG3k0JH7Fklfg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUSE91gP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797005729;
	bh=8R01cqikMUIybTE8W3t47hHlFdQFzFQuiU2NCQY8WAg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ORk4DbbrOzNwhBdtW6VgLHb4JfmxS+ULasEbv70xngwv0kJuveyg6PVnBrMeccSAV
	 qsd007AKba5LPwWvY1kjiRFl1ASzXNyxLGaktq5r3bWgh5vgjy8tJRNX2Ak2Q8XYhx
	 k6g6sr4/O06lbcJ+IO7eU2L/vp6AsS7uMifmtIDXQNK+zyBGxLH4cMosykcl7drs/W
	 K/bM6T84Q7k7dgwK5COM02Rrn3WPLoQeZVjx2BezudqhlEfuEkvUnudvnjxu/IWnBU
	 hSYp0pxQefKwlgv2mu5AVmXYBRhejsqEjPzR5vCDzPfOwbn4DCOcYKGuqQ6DjHoUgr
	 qWHbc9yrcs64Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AEE3040BF7;
	Fri, 11 Dec 2026 16:15:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 494A1762
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:15:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2F21440BF1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:15:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id stSImkkwd4t1 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:15:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B01640BF4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::933"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::933; helo=mail-ua1-x933.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=SUSE91gP
Received: from mail-ua1-x933.google.com (mail-ua1-x933.google.com
 [IPv6:2607:f8b0:4864:20::933])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0B01640BF4
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:15:26 +0000 (UTC)
Received: by mail-ua1-x933.google.com with SMTP id
 a1e0cc1a2514c-99e0082c434so215129241.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797005725; x=1797610525;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8R01cqikMUIybTE8W3t47hHlFdQFzFQuiU2NCQY8WAg=;
 b=SUSE91gPsNYLzZHbclgqHppmP4MdEczxhAk0mty1nw6DF/CG2YYrmPaiIYZQp+3FaE
 sNnM1y5DkBNfr8biEyjXtZtjCo4Fg4tabSkk/TVHLyMucCcrUp7hD/80tL7DhIv8Jc/f
 8AYZ87BK55JLsPW4KAjq7pA/c9Onu/gRRMYR3J+7O9g3RHS80A17R4DOCbYTtlRBYy20
 RsDu9eJeYIGtBVeQ8z3NS3T95FJA8shuTwzfHuKMTYvQ0ik65nw3biS0jpZzyZNC1aBF
 dQk6YCieX3VrTbGWSV3CgYLixnld72Hc5RW8Pl3Eg6CqUWnlIzaW1TkEXDgTIo3POxn5
 PTNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797005725; x=1797610525;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8R01cqikMUIybTE8W3t47hHlFdQFzFQuiU2NCQY8WAg=;
 b=VAMxEEx/57w/3bckkzPTKy1YevQGL88ZFnQISyiwIzr+uVWlgF0VAVHOC/BcliEsiS
 KcqfkNUDO08AIXIRefwa0kpiYMZYvjas5fV96J09spluM3igWb2PHPPuG21m9JfA+BEI
 lCbjB/kniZs4YADqWr2Z057sCq4CtcG6Y/wB8mwoz44jEX+AniDU0l6r7b3TpGizLj4C
 nj7cEl0YU13pN4YaxEA0eXYAWKPmu2SABA7nAkdnkD0cWI2DfbSdqBMIEvEwA5vFgGfE
 sC5YiBoRZWuMbtom97G/NNIg4/sDFZgpcS8PmdNzvFzadpX25haCywBS3wm28CRGiBEH
 YpdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEmrItkrAJkb3vg93c/FUXAINCrFbQq2i8aHSTmVByxT2TR60SFJ6L6NrZR79J6iOD8efwnTIs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEYRXAGNSuQ2V4XfQIBdKHOna7U4S5oEDIqgd97Y7g+QWP5YLk1
 dhnvPaYuM+RAuzWoKK1bkiwv0hTvZViio+Vwt52kxAYHWrDTkQFSxOyfQ+8HCjnfUZVjOs1/5hi
 XLFpRarvuy5eX5g2c0FwCgHnPI7GPcnw=
X-Gm-Gg: AZFdTZdBnpnAaaO2HqsVl9ruQAFTdc7vWyKUNkfgz4n6a7cQZkYl6Cj11Y//RhrlYwB
 81pj0ozKR0XkFY3O2FDiFCQjBty8P64ZRNStveER97BCwDSaugTgW9xMu5JXC0pHOBIb9S9RS52
 x9Ay01UssBjDai0D/fqqH+f8ehpQm9Ar1vJNAIFohm4Zf4bpNdSxiJFfOEAigldjGIf6fYAfMl3
 OxKkq6GScBgu8HwulunC4V1vxWQfdSt1zGlz0VeXBXCb4ohISNzpfqFDXZdfyn6zW22Ui678feX
 1wCVeRur9Ccyp2OdLfuLXFzSeBkop3TnN3Pr40PXVTlk2yn3ev7TmQH8ztcj0qOTVYTzeHauh9X
 2ohH2DQpwuU/Qea655bUlZx6ZkrFnYCgyB/wJ+3eXx+0oGFvh6KRJt0iCG1blfKBFdUBAxVmfJN
 jHytb7+qsnnhIp9N6LqBBmdWTtcHSRmh/Yza0v2jdruDGbmNTBw8rx6066En6+0aJxGqXk9cGL8
 TMN8vvnmhP09pFj8/CuXrVlX3a6w5r6kYOKfT7yP/y5S0X8C2El
X-Received: by 2002:a05:6102:160f:b0:7db:305c:90d8 with SMTP id
 ada2fe7eead31-7db73072ccemr2356885137.12.1797005725517; Fri, 11 Dec 2026
 08:15:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
 <xhkdbfqw4ndgu.fsf@mkorpers-koolstof.csb>
In-Reply-To: <xhkdbfqw4ndgu.fsf@mkorpers-koolstof.csb>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 09:15:14 -0700
X-Gm-Features: Aa3M54qLJlFJwYcW1MrZZgBk4vyzdqUZwWTw5uBjK8DzfDPXMcBCTRF57z0IVvQ
Message-ID: <CADvTj4qDLK+p_jNu_CqKokTf_nq7Q5kBTKM=OhC-ZeDvWVr5rQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/11] net: lwip: serve Fastboot over UDP and TCP
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 Simon Glass <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>,
 Casey Connolly <casey.connolly@linaro.org>, 
 Sam Day <me@samcday.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
 Alessandro Rubini <rubini@gnudd.com>, Julien Masson <jmasson@baylibre.com>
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 6:39=E2=80=AFAM Mattijs Korpershoek
<mkorpershoek@kernel.org> wrote:
>
> Hi James,
>
> Thank you for the series,
>
> On Mon, Dec 07, 2026 at 11:14, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
> > lwIP. The UDP server shares the legacy protocol handler so both stacks
> > negotiate a session and give the host one response per sequenced reques=
t.
> > The TCP server handles length-prefixed frames across segment boundaries=
.
> >
> > Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>
> On the 5 versions that have been send, I see that you've not responded
> on review comments.

I've responded directly to review questions in this series, for example:
https://lore.kernel.org/all/CADvTj4qwcCq1WENEy28BLdDQmADPCL3KG9Q=3D1o93Ycen=
ebnHZg@mail.gmail.com/

> Please consider replying to review emails to explain your rationale for
> these changes, rather than just sending another version without
> replying.

Oh, I assumed respinning with a review directly addressed is
effectively a reply. For those cases should I reply with a link to
the respin addressing the review as well? I assumed that was
generally redundant in most cases(i.e. since I note the change in
the changelog) although I usually reply directly as well for cases
where my respin deviates from a reviewer request or where I need
to clarify something.

I've been contributing to Linux related projects for around 10 years
and nobody has mentioned this as an issue previously from what
I recall:
https://lore.kernel.org/all/?q=3Djames.hilliard1@gmail.com

> This is documented here:
> https://www.kernel.org/doc/html/latest/process/submitting-patches.html#re=
spond-to-review-comments
>
> Which is linked in the U-Boot doc here:
> https://docs.u-boot-project.org/en/latest/develop/process.html#review-pro=
cess-git-tags
>
>
> Without replies, it may look suspiciously as AI usage, which is "please
> don't" in U-Boot for now.
> See: https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-cat/
>
> Thanks
> Mattijs
