Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0C9606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 18:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cbPGeDfc;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Cl0mNzby
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E75B4062C;
	Thu, 31 Dec 2026 18:01:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J88s_WbnoyP6; Thu, 31 Dec 2026 18:01:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2CBCA405DF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798740077;
	b=XaCkl3jjgI1Wjjjqi5X1e8TM++xHzj1p8O/N/ytbIQcK2qROwZDV/si7Rg87k24cqaK7
	 6HwAdUBnQqjQ+Cwq/kZ+Vy0v8HQUOhDO988L1TW8+V0y9jOUdVuxTYqy81dAINCJWVp7T
	 eQd2uDkqjZRA83dpn1ETkr4oKOfcFBO6KykqjA2cUWxlHYOoDna1JQTYb9X1ytu6lqhIo
	 4VjCFemc4rE7hl0731g1A5Va17SI0AiAA45nphllhiKiz3r1v3/6+nuc0EntprbVlpiCr
	 QWoz3QNyHKYSGPGEGx8qBNJWjgsHB+6nmZnOMdIOFW0HqL9ly2LV8v4Vn+v8OZNSOzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798740077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=O6/vCT/MYIYQbweDaoKZo81SusIZ5xDZiyQIL4DFL1M=;
	b=QUnt6DNdF0Zz0g8Zlbz5zebXkiw00Pe5pxuTb3fQZegLf+T3D7fj5rizORoa7w863TtO
	 q4fld9ElWEUF6r9HcjADbv4WDeixJ485zt9M41cSJ3sVVeWn7nkXA6e/ZaYlO49uD52y1
	 t6Q5GRUje0l0zCDa/G2bD5jGcNcO65g3HfYXE3szPXIzlMogbnkIj0QiEG6EsBSzESXai
	 KBKpNxKbDtDk6X51JDLDISWRTi7JG4zUYxNYodWdzeTPE8VHuhnxE/YUF026fgeswer6H
	 0uBXXcZhYxrIyhQqo7If1BDQKwOoL1tHD2/S5/622izYVFGXSroQ5Egwu+KsStnFfVw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798740077;
	bh=O6/vCT/MYIYQbweDaoKZo81SusIZ5xDZiyQIL4DFL1M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cbPGeDfcjIgmjOl6Otka1kzvjTdv7HRLzLqQPQW/g76WH12zMfB7h7x0zyDChdqXO
	 qfjhjwHhniqx70LLI4+QnGe/4A2FVcczx+F/SgA4kmZSrw7hQyJhaUSauDRgQZqMcz
	 aRduTuvmski7De2+2LRwXnASdNv3OGKDHNYGZydW2zhBiGotyKM48KA0t00rHEoM2n
	 t8aVfO5hiGlMAuu6pm/7oHD4lLoNyYQlHeW9u3zkx6UYm/x1a34tSnBIXp/YB6vqzx
	 2BL3ixWWN+ClVju4/ViEwgM0S95unXAKXCTpxBjlVZMJ/IM87XVCB4lGQz8rqlXRC/
	 bjCJ/lPAyl8jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CBCA405DF;
	Thu, 31 Dec 2026 18:01:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 528EA106
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 18:01:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 34CAC4008B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 18:01:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ZJ-495IfItt for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 18:01:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1C4E040074
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Cl0mNzby
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1C4E040074
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 18:01:13 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-86652a70a63so5445647a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:01:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798740073; x=1799344873;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O6/vCT/MYIYQbweDaoKZo81SusIZ5xDZiyQIL4DFL1M=;
 b=Cl0mNzbyYGj4amVIWcPAvAeXSnMD2o9Nyvpn8aCY1MyU9jYW12wZIfEfv4mQaqarZV
 ieMe+sJ4UwHYmkvrblX0DIDZfU6X+7DnMrd5cUoedP5CCStjy5+JOxvHgbOFWr3INP2k
 bC6q1KmeSZAcs1ZKnJKbz3ntxgAx/Pl3/syFg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798740073; x=1799344873;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O6/vCT/MYIYQbweDaoKZo81SusIZ5xDZiyQIL4DFL1M=;
 b=fnIVEgyDOppKUfyetaxNU0+gvx3RMg/XE2eC0cp6umZwH8gMYPSc1FhoQmANmwq/tQ
 WM56GmcpzzfaVZYJ7jRgLXPoiaEAUiTh9Pv4l+Ku2gtGKQ5ri1ZPgQ+tp3Ur+IR9aq8s
 J8jYtMvF+w30DUkZURZb+Qy+G1atGy+6Lmyj0btcBg4t2xUBXHrG+oXyj66KDEop+szk
 kX3yNn3zQ3LWeaBxhQK1B++bexTMYsXyAPsebj6FqWZxSCrJOQzZpWD34W5GDKFIxQ1g
 O6ubWK2lBLYqBt4a+O20Rt2oiQq2nUzAAnJWr7U8XETccvAUijHB1nj/aI4JmQCdNgjN
 OoJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFZosyeTTd4sVbVz5YIOZYFhGz6ruhRQdoV5KuvRqM71mfJevoiUqQvGmOwUx0p1Ehsitg/A6M=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE7+tL2hQpHMRb4rtcYwpPCqpIOyXdXfn3wkz0A/R2Cu9blCndz
 FtnQtwCXVciOWPPT4g4SFTuCwnYcQ34qkqBFc27KuLYFUG0FiawN640MpF/OOnRF9BM=
X-Gm-Gg: AZFdTZd3LMovnrKcuKyOajKqLA/gUxTZA33TDxMVX96Wp2qiQHrAZk289O0F9Mh2hkh
 O8z9XOiVb0JQ4GCXzJpMFbT8/EmF/H+SN35LP2Jl6gKVUE5JhC+Hx/hDswL/x8dh6joBZr9sUfQ
 CMOIgLlXTttr63eRSmfpkPIUgIqlciU5qbd8sDa5JeC6L9sbGJTAw84ZFG1wSxQ/+Kq6Sz5c7ME
 1HQ1psWCrWDBGZzhC+GCPs9qK/o/wQjH4dXgph/myiYssxpXG0WFzl92VdHFGzEmfi/1Qfi88a4
 z789GYh1LUbmgDH+vCMU/jdxO+eiBwFuBS76vTI4ujLfZk0HKXZcj7QodnsaeMQ06UCymcYUDL4
 H3u/339enK8zT4uK0btPhBbFOWGx3v1SxOBSJynf4SrWf9TkbIdTW9Whxx/Zgu+B9wAHjdjd+BP
 T79lYC4vx6wKd04dVwLabPuzHm3CD7nPLyiUOOOR7+Jnc3OXeMAMH2g1lnl7TZGkpwQ7cR17jA6
 Evmf/ZugkgWGiK/ayENlIjzSHgy7fggN8SMdK+sqoDFvzVZmdwEGqKp40+cKtVW4Ty9iGBoQyDk
 7hocrrOR7TprQrFffocXzlLsKBhkgWfNxbLWGJgzibjlL4VVIB4Kr9Pz9HUotu3kLx71G1WSerN
 PKaz7Nx5O7BN2HiXEvmsWbtt0jnAIceJU5acL30pWuVUKvQmyDZO/Jv7RtP8exzAzQiHuw+XqSO
 +y5EMLz8WEJoVRiIixMCqdq9gBlTw3stqoeM2y6Pcpl/E4W9Hp1V+I
X-Received: by 2002:a05:6808:4f24:b0:580:3a97:636a with SMTP id
 5614622812f47-589a4a67a0amr26814440b6e.38.1798740072656; 
 Thu, 31 Dec 2026 10:01:12 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-51b31a3c9acsm23450337fac.3.2026.12.31.10.01.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 10:01:11 -0800 (PST)
Date: Thu, 31 Dec 2026 12:01:09 -0600
From: Tom Rini <trini@konsulko.com>
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jonas Karlman <jonas@kwiboo.se>, Johan Jonker <jbx6244@gmail.com>
Subject: Re: [PATCH 3/4] arm: rockchip: Avoid BSS SPL config options when
 unneeded
Message-ID: <20261231180109.GW7757@bill-the-cat>
References: <20261002-config-v1-0-11bb20983682@gmail.com>
 <20261002-config-v1-3-11bb20983682@gmail.com>
 <888f4840-7c54-4b24-85a0-b3cb645a94bc@0leil.net>
 <CAC928HZwf5yv0MTp42sFtZoMyW+ug44PFyE6HWftHQJb+CXXPw@mail.gmail.com>
 <f98899ac-148b-4256-a7c7-5ff23f535dd9@cherry.de>
 <CAC928HZzCScUNwCng5bEv_=yepf5z5i=eS2+D7yn3FpqGDd6uw@mail.gmail.com>
 <02f2ac16-6b4e-4b93-86f7-df202af21af9@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="k6bgWvqQ89Q8PMY3"
Content-Disposition: inline
In-Reply-To: <02f2ac16-6b4e-4b93-86f7-df202af21af9@cherry.de>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--k6bgWvqQ89Q8PMY3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 07:40:03PM +0100, Quentin Schulz wrote:
> Hi Massimo,
>=20
> On 10/17/26 11:02 AM, Massimo Pegorer wrote:
> > Hi,
> >=20
> > Il giorno ven 16 ott 2026 alle ore 10:00 Quentin Schulz
> > <quentin.schulz@cherry.de> ha scritto:
> > >=20
> > > Hi Massimo,
> > >=20
> > > On 10/14/26 8:22 PM, Massimo Pegorer wrote:
> > > > Hi Quentin,
> > > >=20
> > > > Il giorno mer 14 ott 2026 alle ore 18:25 Quentin Schulz
> > > > <u-boot@0leil.net> ha scritto:
> > > > >=20
> > > > > Hi Massimo,
> > > > >=20
> > > > > On 10/2/26 6:36 PM, Massimo Pegorer wrote:
> > > > > > The configuration options SPL_BSS_START_ADDR and SPL_BSS_MAX_SI=
ZE are
> > > > > > guarded by SPL_HAS_BSS_LINKER_SECTION and SPL_BSS_LIMIT options=
 in the
> > > > > > common/spl/Kconfig file where they are originally defined. Addi=
tion of
> > > > > > a second config statement without 'depends on' guard causes the=
se two
> > > > > > options to be put in the configuration even when the guard is n=
ot
> > > > > > selected, which is unneeded and sounds wrong.
> > > > > >=20
> > > > >=20
> > > > > I'm sorry, I don't understand the issue. Can you clarify or provi=
de a
> > > > > way to reproduce the issue? Multiple definitions of the same Kcon=
fig
> > > > > symbol are "combined" as far as I know so this shouldn't be an is=
sue.
> > > >=20
> > > > The reasoning is almost the same I've tried to explain in [1]. Sorr=
y if it
> > > > sounds like ancillary changes. But in this way qconfig tool is more=
 effective
> > > > and helpful.
> > > >=20
> > >=20
> > > OK, so I *really* do not want to start doing this, especially if we
> > > don't have anything to make sure we don't do the same "mistake" again=
 in
> > > the future. I'm sure there are *tons* of other symbols with a similar
> > > issue. I was under the impression that Kconfig would simply merge
> > > symbols of the same name, but this behavior seems to indicate there's
> > > some additional gotchas (or bugs). It'd be nice to know if upstream
> > > Linux suffers from the same issue or not. If not, then it's likely
> > > because we are far behind Linux for the Kconfig we use. If it is, then
> > > maybe it's a bug the Linux kernel isn't aware of and we/they should f=
ix,
> > > or the documentation isn't clear enough on how we can specify additio=
nal
> > > information by "redefining" the symbol.
> > >=20
> > > There could be some issue depending on the parsing order for the
> > > symbols, I think there's an importance for which symbol gets parsed
> > > first before it is "redefined".
> > >=20
> > > Can you try to reproduce with the Linux kernel? Does anyone have an i=
dea
> > > on how to tackle this issue maybe?
> >=20
> > My two cents: I think this is quite intrinsic to the flexibility of Kco=
nfig
> > language: IMO, it is a powerful language, but not strict enough to avoid
> > headaches and not-so-expected results sometimes. As stated in [1]:
> >=20
> > "A config option can be defined multiple times with the same name, but =
every
> > definition can have only a single input prompt and the type must not co=
nflict."
> >=20
> > Therefore, there is nothing special in the first definition, compared t=
o the
> > next ones, except for the config option type initialization. With or wi=
thout
> > an input prompt. On the other hand, regarding the if/endif sections, [2=
] states
> > that "the dependency expression of the if statement is appended to all =
enclosed
> > menu entries". In other words, it is exactly like having a "depends on =
TPL"
> > attribute under each of the config options in the if/endif TPL section.
> >=20
> > Having a single definition of each config option can help, but with some
> > trade-offs, as you have already outlined. I remember an email from Tom =
about
> > this point but I can no longer find it. Moreover, each reverse dependen=
cy, e.g.
> > "select FOO" lines, can break the game [3]: "select should be used with=
 care.
> > select will force a symbol to a value without visiting the dependencies=
=2E By
> > abusing select you are able to select a symbol FOO even if FOO depends =
on BAR
> > that is not set." And "imply FOO" lines, in some ways, too.
> >=20
> > [1] https://docs.kernel.org/kbuild/kconfig-language.html#menu-entries
> > [2] https://docs.kernel.org/kbuild/kconfig-language.html#kconfig-syntax
> > [3] https://docs.kernel.org/kbuild/kconfig-language.html#menu-attributes
> >=20
> > To make the game even more puzzling, note that there are several nuance=
s of
> > dependency: we can build and run with TPL_LDSCRIPT and without TPL, the=
refore
> > someone may be wonder why TPL_LDSCRIPT should depend on TPL. There are =
build
> > time dependencies, run time ones, and logical ones (this is our case, h=
ere), and
> > just one way to convey all of them at configuration level.
> >=20
> > If I am wrong, I would be happy to learn something new, of course.
> >=20
>=20
> I eventually came to the same conclusion.
>=20
> > That said, I do not understand what exactly it is that you *really* do =
not want
> > to start doing.
> >=20
>=20
> I don't want to start maintaining a list of dependencies in multiple plac=
es.
> Nobody will remember and it'll keep breaking. I was about to say that nob=
ody
> really should read the .config and use the defconfig instead, but then I =
had
> to dig deep into the database from qconfig.py last Friday and I was upset=
 by
> the same things as you: there are things in there that shouldn't be there
> and make finding boards with a specific config unnecessarily harder (and
> error-prone).
>=20
> I think we should try to reduce the number of redefinition of symbols,
> project-wide. It is however a bit nasty to shove all our Rockchip-specific
> stuff in the Kconfig file where the symbol is initially defined, but maybe
> that's for the better in the end?

It is why I have long pushed for the definitions to be in the main
Kconfig file, even if it's a bit unexpected.

> What I don't like about it: many people will be in Cc of those patches, a=
nd
> they don't necessarily need to be (at the same time, they would then be
> aware of our (potential mis-)use of them, so general awareness increases),
> you'll get in Cc of many patches for the next 6 months if you change a
> high-traffic Kconfig file and I hate that for me (so for contributors, ev=
en
> more), potentially very big amount of dependencies in the original
> definition. For Rockchip, I would like to see us move away from
> redefinition, but I'm not sure whether it's desired at the project-level =
or
> worth it.

My wish here was a way to exclude files from get_maintainers.pl or
otherwise only match on the directory part. For example, never match on
**/Kconfig, but arch/arm/mach-rockchip/Kconfig would be caught by the
rockchip globs. common/Kconfig would not. Then manually CC people that
need to know about whatever.

--=20
Tom

--k6bgWvqQ89Q8PMY3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazaYYQAKCRAr4qD1Cr/k
CgHOAQCaapaCjEqhZxvxReHnFQl8g9TEQDKHgAwaKjoNO98taQD+PPDu4uItfOnD
DVBcJpYy/qbrY2Ni2M3fTcgmk1nm6Qs=
=UrJv
-----END PGP SIGNATURE-----

--k6bgWvqQ89Q8PMY3--
