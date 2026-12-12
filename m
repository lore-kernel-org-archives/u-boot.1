Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A24606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 12:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZxN5xvil;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCnsmjeH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADA4381E75;
	Sat, 12 Dec 2026 12:44:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GXGKyWfafggV; Sat, 12 Dec 2026 12:44:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B15738168C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797079476;
	b=EvBDmV0oBQgQfHSCch0TsHvnoSJTwIu36yPUV2cKpTiCYrLZUyI2jNac9vdk5vMykWsJ
	 l2/PNddCFTeXiWxl2CCueCwOR6FVIOxyp3g3bzZ5d2mcvEC95sEk9OSuhevAmTMgMehhZ
	 8Uh22k0YdrwZ83GHJfyDKvLhO6lC5KnDU5P1zyThJgoh42Nuj4BzfiO93EivR3omxf7cC
	 8xFHhcpkjgHEIE+JfkWvcZVWKLZRFogNL4+T/aslJY8w7r32fOslBkNNzw0OWLAZLx8AB
	 1YFz7VWeBvg+4Ql5qgL+PsvFO86X6MUAaS7Vl5DbbPYStwSZ+Dxobe2cOJBLh9sYZwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797079476;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=BySZrrYfDlrBTXmbfYIjqM1i/KDkGMHEj+P02YQwB4g=;
	b=iZz2SngNfrXRcqj0vlJHKV+OWivAUv4uFBOdDUgVtQaSwP2hB7fH8Lw3iF/s2QOL9o43
	 Ea+mzm+2HNuzoInfV7VkmHBeor7TA8FGb9Hx7zeOFSYcE+d7AWyVBcy2B0lJJeZ3VHn6O
	 wIYHESGj8QghaFJIU9ZRI95WY9ifjmkVBIDQ4Hix2lPRTAckbPkDuFE2wi7eZjJTHEph2
	 wvzsTM8dpZvcsfsp/mywknC5F64aLskBD/bEpg1cYjHWpw8lPPIAkZpdZie2pTizycwjW
	 nsGdsP5ffjrAUhSxIfgzt1tKlUwRzHzhVJa6nJzVKHHldy8lpgQ+lpwFCBTTRfI+7pA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797079476;
	bh=BySZrrYfDlrBTXmbfYIjqM1i/KDkGMHEj+P02YQwB4g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZxN5xvilAC9sit132ol5lwIXp0Epur6qWYmjTiDOhBA+DhKRyziGHub2au9ESFYzQ
	 LxsSsQ7Rl0AWCnM71AKkj5cXk1CH3P5Zjgsan6+DviOKCaWQJcOzpVw1hJjcP00Gys
	 Pr9tpZKzBdz+7sp6mwqed17iNY2bxB88RGmoPDAHtJYWwXuYQL5n0giC2nkhMWgWQ1
	 qgAM2lMWG5/nEyy3Yys33M6SaMHh2bwPaZHIwTY4UI619AuD21kNDiwQBJ7rKzHh2v
	 go9KsJ6WiD63P6g8QbXDqmEAMpBH2xb1a4RziAMtz3Y5Bl5XIPRKxkRg5MXMGSDd+k
	 qPlFhtuSU4y/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B15738168C;
	Sat, 12 Dec 2026 12:44:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CA29525E
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 12:44:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BBA34400C2
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 12:44:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yGP63MWVl4vD for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 12:44:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9691840098
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=YCnsmjeH
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9691840098
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 12:44:34 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c521de65d01so300206166b.1
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 04:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797079472; x=1797684272;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BySZrrYfDlrBTXmbfYIjqM1i/KDkGMHEj+P02YQwB4g=;
 b=YCnsmjeHujKxE5SL1xZI8gam999ZcjeRpy575+XoLijOUUSznFZ3gqyP+fl/Tk5Mqt
 Dorh24ohr0DIXHuO15q60SendWAE9u6IzqpN24XVUeJrMAjIbKWQi6rk7m2OdJNsMKLN
 AEVrv7DVwwno9aGgFSK/jhiITJc10LO4B1HPCrYajlOiVELTTYHl1/ODem5kMqlbG2Bq
 e4nv5xItZAobFLNG12VWaYIO+8hJqhZc0soOo6x/wbPU9UdqHE00IGhHKCLETJ/N6TQd
 DbqMrzeglBadLPddE8XJsGSYYLgMVtTn/OzkqgP6WSgpmWTDYs1gxAIIXgwCi4LLxhav
 IdJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797079472; x=1797684272;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BySZrrYfDlrBTXmbfYIjqM1i/KDkGMHEj+P02YQwB4g=;
 b=v//79TJRg+gzbP8tAVy6OPKI5MsTFZXCI9wUSbGfEeBw99PHi9EsGVZARxV3bi7gMK
 CthG9mWSMDO0/ULdNgN2DCLI/SlIqYZGwCCjTBxvnDOQ9xo5ewIsGWnuCnbpnIdmBEDJ
 NLR3k46TlXD5RBDnqD45T3WcCQnl07ijFqpyYJXsSSSv04oDFWpXeerlOElzT680eP30
 ekTMXzQkKTBBdfUY68EaMq9yG19jibhlyemZYtiakCXx5jjnQq/oV6Vrcf8FpGuo6wuC
 /Gbo5z1yGdknZzHhU03Vu7hOiV8o5m3gFklbe91W6yIYkE9EnpmVKH8xIp+kkCQ+akA7
 MBUA==
X-Forwarded-Encrypted: i=1;
 AL+hErELLmDIjnj7nJHmJJS+sM3iugtuhHN+hIttFImvsU6c+ZOlehM6Dz/IwGoU5xG+4bRYxRIuwUQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8e8SL0hsaMlLqJSEHULF3WOTX62YQVLiDH1glr6Fka8Lqc2pGp
 ekktvAtxZxZ9uF0HHsCF9YrQL8SXKYjcjRXkFFWPAZCuDVsBCQoFOLFypjn5VbYib/pu715AtMd
 N5HQXbutuAKnzZTG5nnKo3ke75IAz35w=
X-Gm-Gg: AZFdTZdI/UkcChX0A92Fbk5YJ27vA9zKOqBBVSdBUY5NaW1bSXoNQC7KWZ39GGuM//Z
 iD4ct4fRc3W61i4AXRE02ksRG7YxtbAKRXqhVRRaPEYIBItHehdl7/i5c/QABh4ffO25sqkz+39
 seLq0l9uE4FHoFbklR8Wlk11B7gSRjvdpd7Hm04Uo2+g2OKapLQHhPs8sD86hLa5zqBRclsPk9T
 fgARSwRia0CeM+nzhLm4XKr3/+mgzfmR0IHziwVCM6O/ABG+ma2L632FruI6tO5Uzg/AeBnG/G6
 Ph/pqidPMSnfF0SM3jtVy1mdPY005lGwmLZ0t07OBxKayzEeYt58EwFDkUIBARFSYyH3hWTUtah
 gyBchoUC63bX2Mi78om1gyZkLdOsjuD/UiaIaiQWzJmJsEUJbKtk1WHZC1VQ=
X-Received: by 2002:a17:907:3f88:b0:c52:6163:706f with SMTP id
 a640c23a62f3a-c55ede195aemr102585466b.45.1797079472135; Sat, 12 Dec 2026
 04:44:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAC928HYcetZN874F9HB+BN6voyqyXdM1CTLDT7Noi=5SSc05nw@mail.gmail.com>
 <20261208125130.408950-1-asai.6265@gmail.com>
In-Reply-To: <20261208125130.408950-1-asai.6265@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sat, 12 Dec 2026 13:44:21 +0100
X-Gm-Features: Aa3M54pOzrQrVqFF6X4RbdhjLyjbpAX2VFwFpahYNHyDJW7P0CQze9jjVwCT88c
Message-ID: <CAC928Hbq3tLvM4kDKFoXaDaoToF3mGdbmFTSi5kM-yTm=9a8Vw@mail.gmail.com>
Subject: Re: [RESEND PATCH 0/2] ram: rk3399: Fix LPDDR4 tRFCab for
 high-density devices
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: Kever Yang <kever.yang@rock-chips.com>, Quentin Schulz <u-boot@0leil.net>, 
 Simon Glass <sjg@chromium.org>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, u-boot@lists.u-boot-project.org,
 Shigeaki Asai <y-asai.0816@docomonet.jp>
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shigeaki,

Il giorno mar 8 dic 2026 alle ore 13:51 Shigeaki Asai ha scritto:
> Hi Massimo,
>
> On Mon, Dec 8, 2026, Massimo Pegorer wrote:
> > > The cause is tRFCab in rk3399-sdram-lpddr4-100.dtsi, which is 180ns.
> >
> > Is this information in the public domain? I mean, the RK3399 registers used to
> > configure tRFCab value, and how. Does it come from vendor U-Boot sources or any
> > document?
>
> Thank you for reviewing. I did not use the vendor U-Boot sources.
>
> The DRAM driver for the RK3399 in ARM Trusted Firmware
> (plat/rockchip/rk3399/drivers/dram/dfs.c) writes the tRFC value to
> the very same registers, DENALI_CTL_48 and PI_46:
>
> https://github.com/ARM-software/arm-trusted-firmware/blob/87cc230066271910096e025cf07376dba6c361d8/plat/rockchip/rk3399/drivers/dram/dfs.c#L559-L561
> https://github.com/ARM-software/arm-trusted-firmware/blob/87cc230066271910096e025cf07376dba6c361d8/plat/rockchip/rk3399/drivers/dram/dfs.c#L1065-L1066
>
> The current values in the dtsi correspond to 180ns, e.g. 0x48 (72
> cycles) at 400MHz and 0x90 (144 cycles) at 800MHz.

Thank you very much for pointing out the TF-A sources as reference to
help understanding the issue.
I had a look at them, but unfortunately I have some concerns. The main
one is that tRFC
values used by TF-A are in agreement with those in the DTSI:

https://github.com/ARM-software/arm-trusted-firmware/blob/master/plat/rockchip/rk3399/drivers/dram/dram_spec_timing.c#L891-L893

#define LPDDR4_TRFC_12GBIT (280) /* tRFC, 280ns(>=12Gb) */
#define LPDDR4_TRFC_6GBIT (180) /* 6Gb/8Gb 180ns */
#define LPDDR4_TRFC_4GBIT (130) /* 4Gb 130ns */

Therefore it seems a deliberate choice by Rockchip (I have no idea why).
You would probably propose the patch and start the discussion in the
TF-A project,
based on their source code.

Moreover, without your patches, do you see any problem on 4C+ boards after
bootstrap? If, at runtime, on DDR frequency scaling, TF-A sets back 180 ns tRFC,
I would expect the boards to have further RAM problems.

I am sorry that I can't help further with your patch, but I don't have enough
knowledge of the topic. Maybe Quentin can help. Kever is not active in the
mailing list since months and is no longer a custodian [1].

Regards,
Massimo

[1] https://lore.kernel.org/all/20261109-rockchip-maintainers-update-v1-1-d8f568818a1a@cherry.de/

>
> The required tRFCab values come from the JEDEC LPDDR4 standard
> (JESD209-4) and the Micron LPDDR4 datasheet of the DRAM on this
> board (MT53E512M32D2NP): 280ns for 8Gb per channel.
>
> Thanks,
> Shigeaki
