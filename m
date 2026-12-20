Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D1B606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 19:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kp3lfQTq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWcVjJwL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A909C6061F;
	Sun, 20 Dec 2026 19:41:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8N5xwvFPC4LQ; Sun, 20 Dec 2026 19:41:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E537E6061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797795686;
	b=lE7NGIYkz1P4sLIYX6PrdEAoR2N2zqbw2EFAkCGUc1J3ql+DJUJSvecvpcSwF6pOGLQl
	 8ZvQRzERohX6l0hucuciIqqvm/cVyskGQ6bxq0UOpTDugxmh0fsbCta3KAnP/riu1LpZe
	 u7EDXuXgekxJfafQ+LP6bCtetH3GHIKlX5dnc/vjE5keyiMq57DLidGJmxbSo1+fUNSKe
	 Uk+49tWDFYDXH67tlwNsnfreIU1Y5EF72f4Xhcp2BSGpRIFX5CViNhDhuBN29kDCloiRo
	 GBXvY9opaNopxWeKv4K1+KxcQwaWLrbbGXFXlHBPYSJq1/RrSEcZMjJ9fcaYVJ+GELQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797795686;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SctrB4BhXtC+jt4t6/meiF5C2ltEDF/GawewFqn7CIg=;
	b=KXyCn+b5Ld30fr0QfNkDEdREWu6PMOSLQcP/eAoAqdZHDiovtxVDdYcNfpBTi91XRVqg
	 lnKQpXxjF6GiNgaeUJcQnPmXBS/qj9BnfYiMOP3oAIAdiA9gRahN0tN/4f0oTi0vKkaCV
	 6bFb46xd06vIFrlraeOI5RoLKpxkDlrrEzUxIKsYRk7e3ojRq2OHY0wXeaXWCA+zzzigq
	 27IJtyYjfadVLYUPrp3iTh9OA2BRz7NFn0qIE+Iy3r0SMcLdCajZ1cdF/XjPw/WivEyAl
	 7JV/KEm90TLd10+AHBbrdY1jyxbdER0TjAfmvnJpBaqrkV0bOoKUVwkeFaXS361pZ8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWcVjJwL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797795686;
	bh=SctrB4BhXtC+jt4t6/meiF5C2ltEDF/GawewFqn7CIg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kp3lfQTqcBrWL3SHLjGcvKnZIfyMlYHvJK8IkfKBAOqaf1GW+rS0jg6QiHroO0CSg
	 mIL/tjJSI/5ku5jM3/suDML23uyX+TYTbsc6vZYk8vfx7DXzQXMnkHPwrpq1oaa4y7
	 dEUsIELB+b+LO7chA3eMrRazm5zgtr3cDrnp6jgJaje1R1mbhUep7rvAO4MgWbWeXP
	 xlKX00jBFHH7W2Mzb2wsNNwCMZ6odtunm0l2WJ9LIVwrCjNV6Qx30NbvpSilp8y+Od
	 cg0aVt0Zs2YYxDv19R8TYgRReH0iJNSiKP9Bumaxf1ZZnCYktzcMDVDAsIMfZHCeZe
	 3B2rixWPmcQrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E537E6061C;
	Sun, 20 Dec 2026 19:41:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5331CD32
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 19:41:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 50A366061C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 19:41:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hs7XEjjUXWgu for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 19:41:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B2A5605FD
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EWcVjJwL
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5B2A5605FD
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 19:41:24 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c516a192844so516019066b.1
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797795682; x=1798400482;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SctrB4BhXtC+jt4t6/meiF5C2ltEDF/GawewFqn7CIg=;
 b=EWcVjJwL2xjnIzSExFPAPA4qC4IPS1ab97kjdq2O9kyFEKe7bVw6Ffv6Pj1bSZXSzs
 n1a//kALpANIoS+nnVkjQ1qeEt0oS631mqk6AiGz/fq0doHIMCxwcT6/RUA/H690wwK/
 ztxCu+PaPLZWzERNIHUt/A1Z+YnsDLeY4nOcKCKZuMbQms40UPAf42Sxpmf9qeMaycSp
 Zynav0LCGsFZmFewfX/WAKa0U5wmSK2//6x4WxcUhuCm6GcVW2gZv93bpq7ahb2FcsLT
 9BPlD9VdbAKvO7JIylc55X3ARUm/LUOlDw/vqjdUiJFMUL6lFziCgqRLRvom6B/dKsu2
 lbCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797795682; x=1798400482;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SctrB4BhXtC+jt4t6/meiF5C2ltEDF/GawewFqn7CIg=;
 b=UFQbHwPn5Ab0fgQimKekjvL70ueZitWGLxxev+TROY+fLJJmcIaw+kg5rkLjDpYr6Q
 xCMI87wML+RMAmvo/+qUeP9ndi7ptNWhDg1j4X7Hb/8CJs3EB0mPgHCqO45YAd13pn9v
 DtwHEMA5c+28dj+R+4Z+LAcfiksR+G7U4trHh3Dr65BRQLQzCkDbfDQxcUeLoviPj9s+
 oiLEKyoybolP/9hqF8nEnNYqx1Gbsuso0B62r8y2mv7yH8s0hZzW6uR6IOMolxG8uzhW
 XH2GdNoHAH1GwAx8Xnz16inAsIi4S01iYJMsH9PfXKW6OG7I8EvYF7MMjR15mCHHjDH5
 WMlQ==
X-Gm-Message-State: AB4q+uEmtaGmwHSsbZewOF2Y6YO6yubFjReUKe9elKCX+e90dmi/YV2N
 AbQckzbFYnp5NWLhpci9Qmnb9OQG2km0BtNq5aN3Z77dOIl/+PSU2rO/IUNd5SPPkO3l4UgRk1c
 DLoANVbVWOBN3GXJOhTcHyX5j5fN/zqw=
X-Gm-Gg: AZFdTZcJ0tlPiXovQSJrfkumoGdkKaGZifZSGUQwZtHB7459zYlLARffV/TEMFYLIOl
 rPFsO6UJ9KE9CIZ3gnn1ZhM7j6k4krPqTZG7KLmzVJq+KmF3QzFSiPzYAR6fgW1SSsrDyonLHlb
 LA0Ec+UA4CWFB7W/v0rZifKVGXygPMyvysKKz4n4K60sS9f8GuJPBtd7OEgTlWvkR+2ue1Sc1tr
 FnPbW+yvvat42MmK00IXImD6eYtG3/Z+QNCdjDkvTiwrLgjBu/ZxdQxWOELD7UomlkJQjBXYjmk
 SpMmHJ6jPI4yjSA0rO7VMH00TJwB7ZmPItKWvDsKjYUircUpNgqdholqkAzZHaAch8KlP2zInEe
 mDe4RjM7MAo5WqzDC9vlTPko/ma1lOw3SrEZHFCmtIiI3ZPDC8FijW79qNw==
X-Received: by 2002:a17:906:a348:20b0:c56:8583:6322 with SMTP id
 a640c23a62f3a-c599c7714a3mr190045766b.39.1797795681980; Sun, 20 Dec 2026
 11:41:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-legacy-block-tpl-v2-1-e8afd56d6aa7@nura.eco>
 <20261219000638.GA1927641@bill-the-cat>
In-Reply-To: <20261219000638.GA1927641@bill-the-cat>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 20 Dec 2026 20:41:10 +0100
X-Gm-Features: Aa3M54r8S2EUen2TC4El88KtnzukIp8lUmzy9aZIDEiSGZt-pKDgoDIzlzNyhco
Message-ID: <CAC928Haas_STjsr-x_wW6s3uiV+snYTHDa4MRFJ-w1mHQ+Eo6w@mail.gmail.com>
Subject: Re: [PATCH v2] block: add legacy block support for XPL
To: Tom Rini <trini@konsulko.com>, Ferass El Hafidi <funderscore@nura.eco>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Alexey Charkov <alchark@flipper.net>,
 Casey Connolly <casey.connolly@linaro.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 =?UTF-8?B?SsO2cmcgU29tbWVy?= <joerg@jo-so.de>, 
 Johan Jonker <jbx6244@gmail.com>, Denis Mukhin <dmukhin@ford.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno sab 19 dic 2026 alle ore 01:06 Tom Rini ha scritto:
> On Sat, Nov 28, 2026 at 08:52:22PM +0000, Ferass El Hafidi wrote:
> > Legacy block support is only selectable for SPL. However it is
> > useful in TPL/VPL too, where the full block driver (with DM and whatnot)
> > may not fit.
> > Add a TPL_LEGACY_BLOCK kconfig option to enable legacy block support in
> > TPL. Note that it is hidden in menuconfig (just like the SPL variant).
> > Also do the same for VPL.
> >
> > Reviewed-by: Tom Rini <trini@konsulko.com>
> > Signed-off-by: Ferass El Hafidi <funderscore@nura.eco>
> > ---
> > As I've been working on some TPL support for Amlogic I noticed that I
> > could not choose the legacy block driver (while I could choose it for SPL).
> > Given we only have 44K available, DM is a tight fit there so I'd rather not
> > enable it where possible to save space.
> >
> > Adding the ability to select the legacy block driver in TPL seemed like
> > a good option for the same reasons it is already available for SPL
> > builds. And indeed it works just fine there too.
>
> Unfortunately this leads to sandbox_vpl not linking, so the logic isn't
> quite right.

This is due to the fact that not all sources that may be compiled in the
drivers/block directory are compatible with the reduced implementation
provided by LEGACY_BLOCK.

Before this patch, drivers/block sources were built only for proper (with BLK
option) or SPL (with SPL_BLK or SPL_LEGACY_BLOCK or both): you would incur in
the same problem of sandbox_vpl with any configuration that has SPL_LEGACY_BLOCK
but not SPL_BLK, as well as SANDBOX or EFI_MEDIA_BLK. Right now, none have. BTW,
having both xPL_BLK and xPL_LEGACY_BLOCK is possible but useless; the result is
the same as having xPL_BLK only.

There are a few things that can be improved. First of all, xPL_LEGACY_BLOCK
should be an exclusive alternative to xPL_BLK. Then, clarify which drivers/block
sources rely on xPL_BLK specific interfaces. and therefore must not be compiled
with xPL_LEGACY_BLOCK.

I'll take a closer look in the next few days, if that can help.

Regards,
Massimo

>
> --
> Tom
