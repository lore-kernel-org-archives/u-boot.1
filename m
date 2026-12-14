Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EBF606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 13:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JJs4RBBk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXSzHJYu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9AB4C80DDC;
	Mon, 14 Dec 2026 13:57:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jjwDjeuibJAM; Mon, 14 Dec 2026 13:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BFDB580DE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797256676;
	b=rBfIeXsmxYjsxXkqkK4ocnQ/MXo/zXN392MHIkgSSDNAY13Vk+FHcsBgW9B2GhBLQ4xw
	 HlKaAhdkgpgVOc/QUe7P8wOYJ96HBppjoRlwVig6WHcC3HPQ3JFdoijwhA8o42ucIOogg
	 NETxWVJsAf4B5x/h/HX1Ubpc1psloMbyO1FIioR2UcFk7x08WlVKaHCtkAIEFPSK3MQlz
	 DFKroqa2MyC22DNd/dOoes+KpbNHF3BcBTulogqbm9eq+NiTJ5W2qijiLKuuFFKdTyebw
	 5ycFXPWATNRLpqLwrkniSBrIMDF3iP5jwe4+yCbfKYKHXzHTDlFzqTORvWz6mjMQljA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797256676;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Wb1KLfGd01OWTmCePfegsxys4SUcu8e12zIesiMo8rA=;
	b=Vfanq9iDh1bqOlnkzzR9+wfVl7NrR/785S7KtC7Zsps4efaMSdFJUD2atmWy9q+9Vkih
	 K/4g3zu4WVAq/9scBuTFdZXFJZGdDGlJYeTpYiu/qjN2ot/g1Cb1jiGbwSSV2+Y67rxzL
	 Jrgk1sDlZlHC9Z8Gc0detUlFGtWgzZSsTae9RxUqBWJyKhIZ1nH8zGFN8EWhkZJQiLoH6
	 DmVqoUiF2rt+ITejdH7UoI9GDIgd5DjNMDf5yRSxTSX+siA9oA2OG0TcfPJNmb0dXzMYm
	 TBt1l36tLNmAg4xNUEaj1GZyDjK/a6AJAmrQIjFMKOPGe89V3yJTJUiTE1HmWjflocw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXSzHJYu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797256676;
	bh=Wb1KLfGd01OWTmCePfegsxys4SUcu8e12zIesiMo8rA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JJs4RBBkcFGF5adPwue/2kJaG9rjWzBkDeW7ilZinl69Xh0GtQc4DBqqAh1TCe1IG
	 hbBanpbMybFafA7G8NM9yEYKp99o+CI8aOTP6t6bwOavZ/EsmowONzc1Qe8ujdq6c/
	 w8ucMvTLQbXkDf6cBTlrOLj7xqo/WUKDxB857O3zwiWS5DqXZ/OqzTO8U31rH6SEvi
	 V90OtSeVTn1aVLLJtrSAEike7ald0zJy9DbDU1qndRaQy/76D7/45bz2qEMyQxYKBy
	 Comir22Zw0u5GysDdkpGzc0R/8QlKK1y3waQD6eiWUoK+0TglI7BtG/yRsta+ra/2e
	 OJpPkiCjKXnBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFDB580DE8;
	Mon, 14 Dec 2026 13:57:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D66964AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 13:57:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C84CE80DE8
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 13:57:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MDjaoWwXmgNZ for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 13:57:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 797AF80DDC
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::230; helo=mail-lj1-x230.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jXSzHJYu
Received: from mail-lj1-x230.google.com (mail-lj1-x230.google.com
 [IPv6:2a00:1450:4864:20::230])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 797AF80DDC
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 13:57:54 +0000 (UTC)
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-3b02ef6d3fbso34141791fa.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797256672; x=1797861472;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Wb1KLfGd01OWTmCePfegsxys4SUcu8e12zIesiMo8rA=;
 b=jXSzHJYuc/8F1R41Ll2Td9d9qH7Y+IF+ZTnDhZZxzDqd6vi3Wbwkrpm0gFnjKabk/r
 Gu9qOnsvm8vGyEI5NatIyinaXufODwav3FVlawBD3exZ2jXGO262YQxgAxdj+HkN3G/I
 q6pHv+cJkkkDYeHaB3KvYy0VaLR7PwHqqYH9atqGCJc7ZmkY4DdB5glqi7gOqa0GiBLo
 v5JwFv8XS0vTA9+yijdPI4NDHxjdrWxnehbEY6NR4Q4JewIVf6+tkmLiKCYtO2VFgcrW
 SDXpXMOyq/c0uhFmHJy4ET5BJS15Q5w+QwnjZVcn9l5VC4391o16Bxa3ZHpbI9Io3nB8
 iCsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797256672; x=1797861472;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Wb1KLfGd01OWTmCePfegsxys4SUcu8e12zIesiMo8rA=;
 b=dYCZVFIJS+iohVjwJBTpXV6Bd4IPX6QKDjk5gCt67WJKgjDozyCcchm/Xm9OfwIx1C
 vREOS+e3bASj4Hq6Wddzmi/88oJzdXA4W9+E1En8WMvaarY21JODWshkoWjNXwM26bOY
 x8UplEzruAugl5KrCoylQsQ8jHf/JUyibAxugkqPg719B8C9JF1BYvEHo+GP90xYD9cu
 +DDcHNawBxVaSCAF9Cjsno984KA9GqbRNfIuZxEIjpibMukPPXuVHKrkqPQiNYOTYCL0
 DgdI8BH/5eQjm2lmlROH+KQTWv5UAuCqxKYMivOAgB/3OMJe4tjrcQieBYpNU1LANvgU
 /oxw==
X-Gm-Message-State: AB4q+uGaJtaEt5InjkYL4pLUL1TXs2bss3hFYpfufmVv70ixKMPMwv9i
 elAfcuzazbHFokKPNjb75EAuUV6q0r9HUV/6n+Q0+5X8j2dywoaN89T7eTn1oDYaqxjPBXhyWE4
 pivK807XsbQBTjt8KyUO1GWwOOc3i0MA=
X-Gm-Gg: AZFdTZerd/GOwFlxNPQHB55n0d110ZP5WB+syROQ1IeqbZyagMxuToNCEZek7qNzrzw
 cK8/C/MTWOkyuG6d7zLrjxeerit8zPxbVQK2TUPmKCRBo56NZgWt+XWeN4gXEtZyKSSnXut1kgE
 5djXc2oSg6RR/prjMacRQbdEZ36jgTuboEEvVx0IM4RFMepXgSlySxcFyXmTZH+4+2lcMlcmNwl
 EefDRkTAK6mcSe+BqLJXu6wKzDAWgEvhNAAFKJUVS3/XNMeiU6H3vnxoQaI91mEA936fpFZZa6p
 HMLIo96Y+jAtzuoftEb8yptB3Vn8fvv/AHxOOaPhyiv2v3tBH4Ig2bL+eattDftEF9L48BUNmci
 aVxQT6JxGGTUwyJi200+uodGYhRhnRT4feGtHzNgvQzwPe0yhIEyg5Htzv3yCZEu7oeYW78JTEr
 Eh9gHQfGpLDTEpXUGDG2/6v9WS
X-Received: by 2002:a05:651c:901:b0:3b0:29f7:f960 with SMTP id
 38308e7fff4ca-3b4c256a0f2mr16207891fa.17.1797256671759; Mon, 14 Dec 2026
 05:57:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 14 Dec 2026 10:57:39 -0300
X-Gm-Features: Aa3M54rtEfI8a6BDmvmIlJXDtuZP-DsCtSZGMNyWHIQpSn0NV82ebyWBNXVbzJA
Message-ID: <CAOMZO5D7o60Bzogd5-r_mFYLyP98mSC3uUAmGyxA295e9aaQTA@mail.gmail.com>
Subject: Re: [PATCH v4 0/6] clk: parent accounting fixes and i.MX8MN video
 clocks
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, 
 Brian Ruley <brian.ruley@gehealthcare.com>,
 Lukasz Majewski <lukma@nabladev.com>, 
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lukasz,

On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> This series makes the clock framework account for the parents of the
> critical clocks and of the reparented ones, and adds the
> CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_UNGATE flags, following what
> Linux does. On top of that, it adds the video clocks of the i.MX8MN.
>
> This is v4 of "Support display on the BSH SMM S2/PRO boards" [1],
> now split per subsystem as requested by Fabio Estevam [2]. This
> series does not depend on the others. A branch with all of them
> applied is available at [3].
>
> Tested on the BSH SMM S2 PRO.
>
> [1] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amar=
ulasolutions.com
> [2] https://lore.kernel.org/r/CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=3DkA0hzC=
FaAMK7DvHg@mail.gmail.com
> [3] https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v4

You are listed as the clock maintainer, so I would appreciate your
input on this series.

Anyone else who would like to help review this series is welcome.

Thanks
