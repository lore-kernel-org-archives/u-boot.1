Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6158606A683
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fgrjsasj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQwB624f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C87E60726;
	Thu, 31 Dec 2026 17:29:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xXVYqP_kCr5n; Thu, 31 Dec 2026 17:29:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DA62A6064F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798738176;
	b=LyThfntBIFtGrvJCLWp15habPxIXTt2DGWTTOuywqnNacYK0W8VrfB6oWXq9kYZUklCl
	 0uJiwDMe+HUt+wih81aKaJ1Rg34LCLEcQ0Vp4cWz8GNMBQ6jtxn5LsEp6AUOC55zHQ7Jy
	 hYD7sgsFdMs1AxqrWh35N5EWikZ7hYpR6wPR7RadweueK0H+5k9ZHSWqjFjymEbE4Jwjn
	 AGt08Oz9CDFn0PWTLuTnHmj5HRYazLDjIa6TBIjCW0BJ2bNVpW7HlK5TYbqxr/jyiDX/6
	 lYjD3wbFy11t73XUVRnTB9cF9wipd/45jfxhX93dn415I4aGWcp9VX4Ryqams+W4Q1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798738176;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Erhdw7L5md+WQ8EkP+PotodpRpbvlKsQd/zDE5BpgQg=;
	b=UTrlsWLD/Z+YWLaNHvkBDkxtLUY/t0R3xDxlzK8Gx+YPw4T3m8WJbNFPeQNq/yUZMyI8
	 Is4AjpajpfWsUTd5qXDHzp4UoWC3za9R2Kzc1pTrTlaH9zPcCs8LSbM8+mnuFmwgijpId
	 QY4sFXrHEP2lETkAiGja2qN9+9PWtq1jB3YfOdZOtBwREEXmuqrpreQHgoZdFXjQ9BX07
	 IP39u/XpGCr4D+zY9sPF3n+OoaAB+BU0ScTr9BnrPlnxUb3Ct9Bsp3d6wWysuIQxO2p+u
	 V2KJPzM9WiexsDHKf5M8B0H7xZOSJ93gJpzuafu8/0WODm9sU1c+P3SCEiHtKQbO+mQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQwB624f;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798738176;
	bh=Erhdw7L5md+WQ8EkP+PotodpRpbvlKsQd/zDE5BpgQg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fgrjsasjjYDfIVMft3AjCUl8NBuFlA0DtdANlXNz6QajASuJXfEgKzKy0V7oZMlFj
	 kwyn/h4VGPileWehOgWDbTy9xghCya2EE5/27opa/1Gq5h6NZT2MpQ++H1ACGIS/yU
	 C7fBYN5R9E42Ql4O6ok6D0NWTPzRA5CCbpN9hkxS4phMl7bWoNGFg43wkYDwf47pDU
	 PPsYMIEGIbwPHTrNBRCcw6gONp5YAm5OALGG35BdqrNnMQdg1A66VJL4hrNK4SnLNi
	 ou0MF35nm1kIYkR8JH+MSwtsWMgFrF0WGw/6fLCWEIkpqlv9q5aSIHnv/Sc+OhR9IG
	 1avn/CPsPO6zQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA62A6064F;
	Thu, 31 Dec 2026 17:29:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AD734106
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 17:29:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 933B76064F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 17:29:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ov0l7PgWIWxK for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 17:29:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7292A605CA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qQwB624f
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7292A605CA
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 17:29:33 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c59f8a10782so936005966b.2
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798738171; x=1799342971;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Erhdw7L5md+WQ8EkP+PotodpRpbvlKsQd/zDE5BpgQg=;
 b=qQwB624fJRvrCdZ20K5cRav4WwneQ23N44M1nyin6mv5YfvfH7PvNSbbF6jiacuqeB
 W344eAqAGMODYVgMAxPr8hvgLk3ngchcqolpBfQ4bn6ljJAs1LmWsevRfhT/8/ci3AzG
 HMOfTtkoWYI6tIuRRer9x+u2T2naBmEc8mOgpcG5e/NdWteyPpbE3mo8OW4FwZcfFzIV
 BSRRTopWTDO+By4WUqWsadnD3WBeaFSXP9fOOmB5TzuiPgO5rcZF2FR9ewJicUL2d4vS
 IHsl4krjUK+6XLevLOTrTe5ysZ/ZOEsik5FK69yncIGmRgxdOGl2RfDiB32qtshHoxEV
 CA/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798738171; x=1799342971;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Erhdw7L5md+WQ8EkP+PotodpRpbvlKsQd/zDE5BpgQg=;
 b=rWM6TpRIP0FI+okevxi1DZKKKcY6UvGREthKyzd4qknMXJGKa3Qj/NcP8bomj0Ysh3
 XOUJaJlsaljve512EiEMjaD+uUbt/QiUjpL/4z5VexpPaObxJaX3rIy4HWl85aS8aDvZ
 Xe31Ur4lhYODqy38VWNDqRlvJAIxa9AYGYt+FIrHyyz3G6m/cwOUPAsE1VhXFoZR06h6
 bL2OyjpVO8vd7bsM9vpdSxhS3XPldhrpV9MGoh1S1iRglc3UFvrbufUQcFkCMGRrb3L1
 uYgbNeOt1TYE9Vdj2rJKrQ1qvQ0jgKo02cCITCT3PctLMXjG1iPUmlQ+Wb3MPIlOiwpU
 zO6g==
X-Gm-Message-State: AB4q+uEgotWyhUvGbFS8Nl34i5nc+0le1aw3jBZdxCPIKgfYYa/XexW+
 JZZYBEJeARyi3ZzEFNdP4aSeP2rMz3ae+GaoIRiyhtB5R7ugmqTZi4pCMTOy/6xY79BfGeI9klc
 kidKf7z762Qk8rcqAn84Qu9qTT6LF9y4=
X-Gm-Gg: AZFdTZdTqfcjv5PoxK0wcgQH77sS+Icw1NmpA22KDByikGvIXIk3kwxxENj0hWkiz+E
 RTlymbsUWu6UA57ndoOv0khHL3SWx7aO56ieAbeDAliaGycpjALklI8GwOv3r+hKd0G7al167Hj
 /VMkszZFHYysDnORpeVY4Ges31L8zt45urYjdIdBZOkluTB+m2XK2nsQ5e3VvEYAdvzEJcrcwhW
 f33Chssz+Dq/ZhwWeKRIWySEYG9m4duMWUemkL/KWFPr9xjiuNGTpEgMP0KUNcABCbJ7rttFLzT
 Fo9JOrxqWf9a6DqWLoV/Lvoec55Wdd1XdUW5dOODPS1TIhlKW+wyBq79cIkxZTZh6/P/g/TVRlR
 ZfnqNKBqMK0wZh4OGLguXgdW7JUQVQMe3dZmL+O6gcAOZCPRs6odXr76R7g==
X-Received: by 2002:a17:907:9622:b0:c55:88c3:bf86 with SMTP id
 a640c23a62f3a-c59ea5d4c4emr1944414166b.5.1798738171041; Thu, 31 Dec 2026
 09:29:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <tencent_B3C5B98C4C92DECBE03D0D6CBC8D1202540A@qq.com>
In-Reply-To: <tencent_B3C5B98C4C92DECBE03D0D6CBC8D1202540A@qq.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 18:29:19 +0100
X-Gm-Features: Aa3M54roXXe0nu75Q1aFf0aR-mQl6zUDguYtHKRTpSKjQFLCq7P97h0DWOz7Yzs
Message-ID: <CAC928HYWvEsfdUWfOPjOOeMkdmJjug-o4EYavgUOZ1r43USBqA@mail.gmail.com>
Subject: Re: [BUG] ram: rk3399: pctl_start() writes to the stack instead of GRF
To: Murlors <murlors@foxmail.com>
Cc: u-boot <u-boot@lists.u-boot-project.org>, u-boot <u-boot@0leil.net>, 
 jonas <jonas@kwiboo.se>, "kever.yang" <kever.yang@rock-chips.com>,
 cym <cym@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Murlors,

Il giorno mar 29 dic 2026 alle ore 15:25 Murlors ha scritto:
> Hi Quentin, all,
>
> In drivers/ram/rockchip/sdram_rk3399.c, pctl_start() passes the
> addresses of two local pointer variables to writel(). The helper
> get_ddrc0_con() already returns the address of the corresponding
> GRF register.
>
>     u32 *ddrc0_con_0 = get_ddrc0_con(dram, 0);
>     ...
>     u32 *ddrc1_con_0 = get_ddrc0_con(dram, 1);
>     ...
>     writel(0x01000000, &ddrc0_con_0);   /* line 812 */
>     writel(0x01000100, &ddrc0_con_0);   /* line 829 */
>     writel(0x01000000, &ddrc1_con_0);   /* line 850 */
>     writel(0x01000100, &ddrc1_con_0);   /* line 866 */
>
> Line numbers refer to main at af98660d5964. The same code is in
> v2025.10.
>
> In my downstream v2025.10 AArch64 TPL build, GCC 14.3.0 inlined
> pctl_start() into rk3399_dmc_probe() and emitted four stores to the
> stack. I verified that these instructions match the bytes read back
> from the board's eMMC.
>
>     Address       Instruction           Value in w0
>     ff8ca380      str w0, [sp, #160]    0x01000000
>     ff8ca3b0      str w0, [sp, #160]    0x01000100
>     ff8ca424      str w0, [sp, #168]    0x01000000
>     ff8ca458      str w0, [sp, #168]    0x01000100
>
> None of these four writes reaches GRF_DDRC0_CON0 (0xff77e380) or
> GRF_DDRC1_CON0 (0xff77e388).
>
> This looks like a porting error. Rockchip's downstream implementation
> (rockchip-linux/u-boot commit 8b36ec9feba3) wrote directly to
> &dram->grf->ddrc0_con0 and &dram->grf->ddrc1_con0. Mainline commit
> a0aebe839841 introduced get_ddrc0_con() but kept the '&' in writel().
> Commit 410d7863bc96 corrected the channel 1 address returned by the
> helper. The next commit, 0cacc27569f3, carried the extra '&' over to
> all four call sites.
>
> The RK3399 TRM (v1.4, Part 1, pp. 393-396) identifies bit 8 of
> GRF_DDRC{0,1}_CON0 as ddr{0,1}_ie_polarity, with bit 24 as its write
> enable. Rockchip's code clears bit 8 before writing PHY_DLL_RST_EN
> and polling denali_ctl[203], then sets it again once the controller
> is ready.
>
> I found this while investigating Linux "Bad page map" errors on a
> Fine3399 (RK3399, 4 GiB LPDDR4 at 800 MHz, native U-Boot TPL). The
> 23 reports spanned several processes and 22 distinct page frame
> numbers (PFNs). In 13 of the 23 reports, the low six bits of the PFN
> were identical (PFN % 64 == 62). That pattern led me to review DDR
> initialization.
>
> I haven't tested a fix on hardware or established any link between
> the missing writes and the Linux errors.
>
> Given how long this code has been in use, would you recommend
> dropping the extra '&' at all four sites? Are there any caveats to
> restoring this sequence on DDR3, LPDDR3 or LPDDR4 boards?

No doubt this is a bug: first, writing at local variables addresses,
instead of into a register, is nonsense; second, the corresponding
vendor code clarifies what should be done. It's a bug, and it should
be fixed.

I would drop the ddrc[0|1]_con_0 local variables and the unnecessary
get_ddrc0_con() helper, and I would use &dram->grf->ddrc[0|1]_con0
directly in the writel() calls. It is a port of vendor code, so let's
keep it as original.

>
> If you agree this is the right fix, I can test it on my RK3399
> board and send a patch to the list.

I have no idea whether the fix will resolve your issue, too, but I
would give it a try. Unfortunately, RK3399 PCTL/PHY DDR controller
documentation is not in the public domain; therefore, I do not know
whether not setting the ie_polarity bit to 0 and then restoring it
to 1 in the GRF_DDRC[0|1]_CON0 registers in that piece of code can
cause this or that.

Thanks. Best regards,
Massimo

>
> Best regards,
> Murlors
