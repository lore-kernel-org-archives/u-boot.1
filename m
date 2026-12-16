Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C51606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sGK8RdeX;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NBLapbS2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0D7D8205F;
	Wed, 16 Dec 2026 09:16:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id un-S5up3mMYI; Wed, 16 Dec 2026 09:16:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 34D1382024
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797412577;
	b=PfgHO1cHZayBbff23eHywCiT3GJBBvjwaqbG0SXOmdryBSlwsXdlBFCq7Vg6oyxlgSb1
	 vuyKgpOd/+ti1rMH5l/h3qkYBVZkb1gBaySlTN6ym38W956glLfpx9zi5ImC4AnBgJp62
	 jO669pS5sUFynRVWPh/LHNenum1IS7eT4mxj0Z8EwK0TYpSt/76M/joEjho9jeGj3vVHG
	 vYC7YbBbGvXMrWk9NG2jxpOaZbiOHdWcHK9KaQagN8OAte6DBm/C+Jj0n42TperAqFSLM
	 GU3b1KBk2Vb5xFAIPjsWkpo83TXWX1G/0aGJIACRUTXITzdowEZ4yF+uRNUld3Ewssw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797412577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PauS9Fv4BYsCj3whl3+x7MLgn/gh1hqw7CdCO8ED1o4=;
	b=DusemiI/He510ktPc63RcYpeZLk7+t4SI5ed8SVup9mrd4Hl/h8v9rRvdgpGJHDzOap9
	 2CGpp9LXHM5H5GM8EFaYQtWkAjMKgsocr17yFrbySH4hBL7NDPCuaJTaMm66ePTCV44kI
	 Q2WVw2PsYjHbge7YUViypjAY24oZ4FvF4gtTqPYuDp4huulu7UzV8+o5u3s2ukYyALFeo
	 CPJ40YKYhdDnjEoUtGaE0LyHfrwzsLIIKA+OkITUnFtNpkriYHwwCzrjkeWlDamXfsyqu
	 +jLAf0JfGaNkSuIjibBuAOTpzKmf9NDlBcuJ/pj87kYJp+7CXho0a1Yzzp8wKGzXgnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797412577;
	bh=PauS9Fv4BYsCj3whl3+x7MLgn/gh1hqw7CdCO8ED1o4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sGK8RdeXELNxRXCFTVQYNOJniDrDtyKneuI8vv14qA12HAWhPdinU5ghZY2chd2dJ
	 Rxht3AsGgIfywk44zcHl5KG/zkzJLuifYRbEqfx+bwt12M9NKE4TIPwX4D46eMfvpL
	 ZxW1pTt2QTFp6ArbWcBWt1GYotiPEbT6iib1EuUE+5ScideHzS7HmmfIbCh80r9Ws4
	 LFPF2ytSDl7ARCa/8JkWpfLxXETw5cOVUIEd/rqdSd1DzvuJR+j95DgabJgC6lmmg3
	 zu6cLSRC8mIk/PNDwgSteYxpIpFvJgJ/Xc+sbn2XuBmNZXLj1PUXO+Z+xE7rTDWxd3
	 11Y6Vr22N9yAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34D1382024;
	Wed, 16 Dec 2026 09:16:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D3EA1E3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:16:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 53C0440DB8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:16:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5o07a_HoaKS4 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:16:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7542A40DB1
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=NBLapbS2
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7542A40DB1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:16:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1A3E4103931; Wed, 16 Dec 2026 10:16:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797412568;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=PauS9Fv4BYsCj3whl3+x7MLgn/gh1hqw7CdCO8ED1o4=;
 b=NBLapbS2wsjGvM8su/NTlSqTijXIoGn/BjmA9pcY6Ujjhro242vjsm+6FDc1AGyJB0Q0GG
 CR8DpUrA3hQcCRp9O11i6NDD7t59mdcAwkLc2hQHYLJ1Gbp76k+cCsMzWYq9b07jc2Rqn0
 X69etEJVbouYB2myCT4Zef2qu6b36BpioN0w589N8WxNVT42vXwY4nWUOOBefrOoBw/Y/c
 nxNnV5T2uY7IDBeFSIyfjWKqr1xrwIQuSMZ3jSIORHy+zsO/a3RFNOt1Eol13o/TOD6pKU
 j00FZLQzfNAtlH41v/gB47bYG5r+7pyGjO/QoB9iaGOkHAWc17In+yKUAfV/hA==
Message-ID: <f23e3c5a-a6d4-1423-4336-e6c205c9da4c@nabladev.com>
Date: Wed, 16 Dec 2026 10:16:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v4 05/13] powerpc: mpc85xx: Discard LTO keep-syms sections
Content-Language: en-US
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>, =?UTF-8?Q?Marek_Beh=c3=ban?=
 <kabel@kernel.org>, =?UTF-8?Q?Marek_Moj=c3=adk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>, Bradley Morgan <brads@mainlining.org>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-6-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261216083508.51959-6-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On 16.12.26 09:35, Josef Schlehofer wrote:
> With LTO, keep-syms-lto.o puts pointers to linker list entries in
> .discard.addressable to prevent the entries from being removed. On
> mpc85xx, -mrelocatable creates .fixup entries for these pointers, and
> the linker scripts keep all .fixup input sections, leaving
> .discard.addressable in the image.
> 
> Discard .discard* sections and the .fixup entries of keep-syms-lto.o,
> which point into them. Otherwise, ld leaves zero words in the fixup
> table, which start.S treats as addresses to relocate. With them, the
> Turris NOR build with LTO hung after the DRAM message.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Bradley Morgan <brads@mainlining.org>
> Cc: Marek Behún <kabel@kernel.org>
> ---
> (no changes since v2)
> 
> Changes in v2:
> - shorter commit message
> ---
>   arch/powerpc/cpu/mpc85xx/u-boot-spl.lds | 11 ++++++++++-
>   arch/powerpc/cpu/mpc85xx/u-boot.lds     | 11 ++++++++++-
>   2 files changed, 20 insertions(+), 2 deletions(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
