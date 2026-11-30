Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113BF606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 12:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YTO+Dk4+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkM8Jjvv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DC59D80D49;
	Mon, 30 Nov 2026 12:24:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Kxb2cF2h4ys; Mon, 30 Nov 2026 12:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4109180D13
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796041443;
	b=ctg2A6GQEVqVaytRpR1pQmQsis4xxWh7Y7pEAJIAf7QBwsh2rItA2HCGCRJF0gCa9OQu
	 dMIY7O4Ddda28XB92X9YFTmTJQEXZ818BinBjsdUAQQK7URMV2E4msKiwtKs2tDTRHedK
	 HbsahOyD1TfoO9o5fOu7Z+4wVPCWG/M0a4PRtqTxmuKlbUQmGDbQ1ZK1Jf5KQFBDdk9sL
	 Fylc7YMh452+eRl9xusHfW1HPgV70neAZl037NjCKtCGG+9xLdGTHRh4pr/IyKagUMbni
	 aMgcQP4Q+0jMVUWhbwmdfD38gucP35/ot3rlgPag+Jv1sxowWKET4J3OlqSasWKSWBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796041443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9FQqGLLDXUd1F7jb/OjdYMFwW5pGOGvdH7X0FHd5Mjw=;
	b=a5r4lOacj18FpWq8fUj/iyBcCZHZblnsdeUnz9pGNWV4P8lTTzqFPe0YPhp7wa4NY3oz
	 vbaSWduXnx118l+KBodptqls+oIlicP6UIyKHzrP3ViDU8uhRd1EX9MsYh99GhRMfC3PP
	 vtDU51QN8wKps6zmuLfXK6nhrCWUkm3edoqEA7q0QcwCpjse1urgc7JX4RUheZ50cTveO
	 2dVjqR/3Dbix0dHtcXAUYM2OFU/y8yjUpRfbkVMwITZyQunNvZwb2OFkUH6Ancaz9FE7X
	 SIlUVxyks25GZyqzjhtujo7QSTKt8/gKgPawnMhcXA7MPJzwrAIqsg6SQwO3m6g3B9Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796041443;
	bh=9FQqGLLDXUd1F7jb/OjdYMFwW5pGOGvdH7X0FHd5Mjw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YTO+Dk4+HATeCG35wfJDTvGN7K9wY04094R8I6yp+AL/zdc02tSFWMZZwejp3/vED
	 35QDvsPMwbImYTvFakg6TXfjRwSM4grLNSa4FN4hqPzjcYLRZkOYY1tvillBjX35qj
	 P3Ep/m9YzoKLPqBIYDJ7SWmiLzm9H9pWjJXEtJxgUbfMteE9xoEmiUSjIiAYDpmFRQ
	 o6xALcZiF/AH0Avf2dLNr/d5T4C5sWsemL14enHVnKyxLwBEBKcX9vCIoS0Yd7WcdJ
	 hUGJ+P7BJMcK3Td14J8OBXU4V9YK3GdH2csIUGOswrTVT9tgvUsVguGF5Oq15L8MIt
	 qsLj3H1PBV9SQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4109180D13;
	Mon, 30 Nov 2026 12:24:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F2A81712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 12:24:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D89A1401E0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 12:24:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H5qC0GFOUa0s for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 12:24:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D594640198
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::235; helo=mail-lj1-x235.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=TkM8Jjvv
Received: from mail-lj1-x235.google.com (mail-lj1-x235.google.com
 [IPv6:2a00:1450:4864:20::235])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D594640198
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 12:24:00 +0000 (UTC)
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-3ae85e3685cso72976601fa.2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 04:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796041438; x=1796646238;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9FQqGLLDXUd1F7jb/OjdYMFwW5pGOGvdH7X0FHd5Mjw=;
 b=TkM8Jjvv0UK7j8DoL+/XpzBXnySRa5xlYHWks9pZfCF8eynhyyrN8O1Ca2gEaANHUf
 NOHiHJu6382rL6iYAOxRjPXRnLtEeRqS9q1W1i0cOiZdxPPVg94iCaZKca3dv0G9SKC5
 1jFu51gKZgfxMujVlzpOVdZJq1gVTq2M3FQtSX038la/MrB+//zRRsMk+pkuqGClUqNx
 Eddcbk2FkplnmhQbSWBt+13n9GuUwKAIiVVLnEZF8e9ixEseWqFYcIbQoo4pktB29qA1
 4MjI/gcYjFJOjj5l0sJH2sB7jrdeKkgEGcf6MCXsqF7Cz35hbofzve0aoVrUEazEfZK4
 kwrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796041438; x=1796646238;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9FQqGLLDXUd1F7jb/OjdYMFwW5pGOGvdH7X0FHd5Mjw=;
 b=sMLKXlc3O0BJPxx5DtLvuU2e7wHw5AFOxOElXMiibGcgn3G703x9xqvxV8GsRZn+z8
 OE5IU+VEnrFGR+67XTaJIhPi4JXnKCZDY2U8kN+cggL8yT5S3KyY5Z/hHcaFHVXTmkcV
 EvmcukLTNoGdBhfkoWhmERX4fP/SOFMo8rPI/T1YC4nxWBY4PtHRVP4Pq05LuwRHDDFF
 fJns09N6WuuRyzRjjcUPLgkW9If0mNgyy9u1z2aW3JIhBqsrZ/+1kKgIVHrz6qTUf9Bg
 UXTgrYzZP89su9gDhAIAAm5MwmVfNfH5oL7xUph1Z4pJXW179k2RGlq64ylvriYWMo3q
 2Nug==
X-Forwarded-Encrypted: i=1;
 AL+hErHKBpUGEoB9/ouDAB7AFdvaklZ/U8pFgH9wrzHHwY2GFwako8P6/H/F+0hgUMGt/9ti1VUxpXA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8xNlWlxKbDktjVC7nPjtqzJI4Gq7ZSXdctS4R6+MaGeClTEsfE
 qlN+y2a5ul0nvuVbZ0ncv9zxzoOODub40kKWcW+5B9zZLf6tZBMPkmp784XVGrILxAn+AcwpCr5
 7+54qiZLlHeRQ4owESl/7rRnumim1naE=
X-Gm-Gg: AZFdTZc9GvBkIIBxII4xuwUnPDRjbpJmp1/G8Jc3yRKJaO3NgyLn4oV9GEC2rZOHkC6
 FNFxu4veSwO+KvB0KIqFbTzO/4b7HM3Hcz0f1G7+6r/ACoOC1XC1D0ZmQhzylNEXUGua80K1l9x
 aN17JMp1xfIBK5lFEGwECVB8OLS9+m3oqoxhg4BH2KWJ/V7lT/LjqyI7qQLRZAbbYnQSf88SlXZ
 /oARDrcmLYKLTHNkbcA/E6nou+HH8CBZ8x+G/X6+Ws4nvTHMt4dDVQ6jmuNcHXN7FTsKcSujVG5
 XLNjPYJDEPtGSh1uzO8pShOLTRTJ5lEp3NPX7L64DSel2Ulf0K2oo/TNmD/vjXplxs4BzCx0oQE
 H5M6VWZJSe5ZlygeWxZ5xz6RTOCQZ9Np8E/wRhr/c2povhe93ydO57sqAVlbZ9sgNvpAdWfN2Ob
 xiv3TGVDDPx5i19s4lhNGwsM/xZg==
X-Received: by 2002:a05:651c:1615:b0:3ab:522c:dacc with SMTP id
 38308e7fff4ca-3ae7fa392f6mr90471181fa.18.1796041437918; Mon, 30 Nov 2026
 04:23:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114-91qsb-v1-0-046293559467@nxp.com>
 <20261114-91qsb-v1-2-046293559467@nxp.com>
 <CAOMZO5Be6ZrFPJJEg=oQeXb-Erh0G=KUsUdnVjptu+36W7PKgA@mail.gmail.com>
 <AS8PR04MB8721165C7000B6521E995163E2452@AS8PR04MB8721.eurprd04.prod.outlook.com>
 <CAOMZO5C2Hdtk8w+6O6qfa2nWRiT1Pif4fb4a1T_f=65CR-WBSg@mail.gmail.com>
In-Reply-To: <CAOMZO5C2Hdtk8w+6O6qfa2nWRiT1Pif4fb4a1T_f=65CR-WBSg@mail.gmail.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 30 Nov 2026 09:23:46 -0300
X-Gm-Features: Aa3M54ofOQNkWs_hPy5SdyZWmZjL9ykN5jmAwqiyRbJjoSd3pptf3O4oihNaKZk
Message-ID: <CAOMZO5BjoZQnyx24O6rCbCRp5H8kr_a+W5jpNDiWKCd5Ypb2LA@mail.gmail.com>
Subject: Re: [EXT] Re: [PATCH v2 2/3] arm: dts: imx91-9x9-qsb: add U-Boot
 specific dtsi
To: Alice Guo <alice.guo@nxp.com>
Cc: "Alice Guo (OSS)" <alice.guo@oss.nxp.com>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 dl-uboot-imx <uboot-imx@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, 
 krzysztof <krzysztof@kd-solutions.pl>, Joy Zou <joy.zou@nxp.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stefano Babic <sbabic@nabladev.com>, Ye Li <ye.li@nxp.com>, 
 Joseph Guo <qijian.guo@nxp.com>, Johan Jonker <jbx6244@gmail.com>,
 Vincent Jardin <vjardin@free.fr>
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 3:22=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:

> > - u-boot,off-on-delay-us
> >         This property is only used in U-Boot.
>
> Is it possible to avoid using it and use whatever solution the kernel ado=
pts?

The kernel uses off-on-delay-us. U-Boot also supports off-on-delay-us.

Please use off-on-delay-us and add it to the upstream DTS.
