Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B417C606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 18:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zrBkMqqp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcwRbLRb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D2C880E1F;
	Sun, 20 Dec 2026 18:01:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6q98A3m9gKdb; Sun, 20 Dec 2026 18:01:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5B95080E16
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797789718;
	b=kQpjtYpVtkmkj4MtKXe+NtHiITwaCqGEO0hatpqf7SmbaG4ptN+UEg7KoeT0wXCQ82I7
	 +HPfl0YuE1Jt7H2YBtBhYCnrcAWyWZ8OIMeXTq9pKYZOlBk6tLdTn9GOIoFTjITKEelhs
	 Qy7CDTDrNy0R6jQ1knw+lIJmekVC/5Lsy+aZtYN0NyY314WRlS7D3m/UeUy2FRjuKBSRs
	 ToPPaDFVHb4GXb4TPnv72LzcazGaqS7FBNsPHnqi7AzmCd/E+q5IjeWVGuVhBV9goU45Z
	 pkhdkXrZNKRAt0HF2LjlPa0DQvLfo4Y8yZ+qVBBMSci9IlLkRP45iIJsoM1l5AiumSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797789718;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EUfrNKt9dA5AAWWAklO7Ko4FiQYUmDvaiqEo8kcXIsw=;
	b=Aua819ZwEh8Ub8y4LsiMijH8NvxvWfZwZhwvP7nOa4IYeGYqmN4xujTag9fPln7efwdD
	 +cOHaNSr8Wltx5OuQAQ2u9cs70PhRZ5eGOSX5coRSNMhe9ltuJIlVnDoIv7NG6ookJkmv
	 P14HoLMnTGYMQZZa0urCtIxOURJXvLD4EINf/VOJb8R7MgSw5ILxSpcocr06TTzShVK03
	 m4ghii5mll7Btw+xQhH8Q5zcsq6zrD0Bz87SWLhZdPKX5L8FzoGhmd8wKxHbrs3oxGM45
	 A6M0BVwRGQcVdgnUrsLl1Lit5YUUj3ESukey9q5zRRWOVONarorFudR7vOKYNbpM7+g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797789718;
	bh=EUfrNKt9dA5AAWWAklO7Ko4FiQYUmDvaiqEo8kcXIsw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zrBkMqqpF9E3wfuaROBE34LEhBChWY75LpeJ+zolR+5y3FM4u1JwEiU8LQT5PtYlL
	 +5flfIOkIvzQqw8cKk8GFSA5SBygZAnMGccAW7O9qMIXcf8Wf2zbbpsS1PP67eogXv
	 aoIkcGLDgc2xkDMyXeRhZjeOao/S6E8SCDAia1KlX9ThHELNel+8id1x+b+ivUrma9
	 GSAqjH01zVA3G7vGxwF9RGG7NSggB/QT4ZJCrtTCRkBiU+/LAsln5FZ9QeSR5EtpmN
	 i4K7bSZv+7PBswUQWud33QV7AuknHZydQfB4flVw3IHr2ryMby8uqW2tVMQCi4LoOA
	 K6EqQnEjv2UZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B95080E16;
	Sun, 20 Dec 2026 18:01:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 78C0A9DF
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:01:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6A21B40081
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:01:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CnGenFaIyTVP for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 18:01:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6BF2440074
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::52a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com;
 envelope-from=linux.amoon@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=KcwRbLRb
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com
 [IPv6:2a00:1450:4864:20::52a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6BF2440074
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:01:55 +0000 (UTC)
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6bab377105dso4060356a12.1
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797789714; x=1798394514;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EUfrNKt9dA5AAWWAklO7Ko4FiQYUmDvaiqEo8kcXIsw=;
 b=KcwRbLRbUz23A7z960iZEWwE2Mfiq+I7Ch26eq+qzZTCMPJgKj4wD8XoDDwwgPM5Oh
 fHgNqdc+36OKCCZk9DUo4vp8P3igSHijyj+dbAcWTkGgvwgFbuplxDcUeBkXO1L7fz/X
 O7DMN/kYg9SpSRuVXeJHFkJUEXvitDu+Bwe/VTtxxFApeiJaA+sT7qypyZRqFYqN7+kr
 hHcz1uVC8Lut7MFCpHwEE6CBO+T3cJnGG4I6Phe4gKZ0yzHEPFQtKczwi7x6pTF4WJTx
 RfbLa9rDKKaMUVRpykkSfjLrE8sddQA/tmAH+H9pKmae9wDk6pK3swo4cig67fiq+qf0
 a5Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797789714; x=1798394514;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=EUfrNKt9dA5AAWWAklO7Ko4FiQYUmDvaiqEo8kcXIsw=;
 b=iQ74K04M60NgbiU8r6KR1j+9uZpyQPS4q1TsHB7dNZLC8gfthVhLFO+JXOST8WRuwk
 AdeJbI6m/3Vh0a0YYBa4Jzfdnkmo0U6JUFQgyeQNHehkbHsFsGz5IGxKosUcxHd07pfx
 CACIRjHw8T03aOIAKNoxa32uZ4bwOur/Y9GdvVXbQ726rXLOo6Kw+Wt1RXnZOmybih3s
 BV4h84EioVhaUcvP3pmyXWbg7z5TO4Vqz/pQAb3xAA/dzNc16n1JmUX7LFu8pLnFuDCV
 9K2mS3ree+0RDStsc+55n8438POz+CzWgeeJiXc5fTzBwDCv0SPIw2pAzdzFSce+GZYl
 Y0og==
X-Gm-Message-State: AB4q+uHvy/8og6QeUfRpmli07zx5U4Tpo/EZ72LafeX7g5UWlyMNEgVO
 XVllqUWzvoqvuzPSLiNS6hHIonpf645N0j8/VVOKYwn2rG6dOcNmq8stUI2QDlmfsMiPIOa0LPW
 OG0UF/vN9o7gCWvgZsdgFHiYGgtSbI+8=
X-Gm-Gg: AZFdTZdZmccvgEgPYAneB/hjbY8zCbR+Tmwxfll6a5b+1/3Y9hCn9mN7Neb5YF73hLu
 RLB75dR/IdZkTFcqQA7jTHHa/uGPx1XlC6CAF5ebsebTTgbKOqFauhugp0trJ2k8BKyPwRz3Syu
 KPFrWlt7b4PUt3wf5uPqNCgUXz3ihgVn8Eef+RsVb0z7djsdNw+FXtxY0yPjlsm87Fd0Je+cvNi
 Xr7cNEoPqdFlsUngRsy3nSAYjlG9Eu/LA4KNkRk42bNmrzAwEEZCYRGpG7uzCi5QhQ1Jr5h7mAk
 5ga1Z+QSqdYgbY8jo7hJkdYd/q2q61JCT3UYJFG+da+OEydULnDbNuAqf3fWxCC0Ifsxw6pdhCF
 W0xH8J/ttrabs12bnpsbb6zWI/S1dwea5dRMswFBRrG8oMnrDURPEQU4HExiOS7Pufn5qGRDTJ4
 Rr0Q==
X-Received: by 2002:a05:6402:2499:b0:6c3:d5a:a01c with SMTP id
 4fb4d7f45d1cf-6ce65341c30mr2348117a12.33.1797789713934; Sun, 20 Dec 2026
 10:01:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-9-linux.amoon@gmail.com>
 <179676114179.720960.10115480144016820707.b4-review@b4>
In-Reply-To: <179676114179.720960.10115480144016820707.b4-review@b4>
From: Anand Moon <linux.amoon@gmail.com>
Date: Sun, 20 Dec 2026 23:31:36 +0530
X-Gm-Features: Aa3M54raOR6S_EpyyyYnlUb-CiU_Qw-cXIKITp8aoIQ7Xam2CIx3Yqqr8tUtY8w
Message-ID: <CANAwSgS2m6MuYBHoYor3cxjW10bLa1-XOGBi5mkGtS0yD2Mnog@mail.gmail.com>
Subject: Re: [PATCH v3 08/13] mmc: spacemit_sdhci: Select pinctrl state based
 on signal voltage
To: Guillaume La Roque <glaroque@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>,
 Yixun Lan <dlan@kernel.org>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Tom Rini <trini@konsulko.com>, 
 u-boot-spacemit@groups.io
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guillaume,

Thanks for your review comments;
On Wed, 9 Dec 2026 at 01:49, Guillaume La Roque <glaroque@baylibre.com> wrote:
>
> On Fri, 27 Nov 2026 10:30:07 +0000, Anand Moon <linux.amoon@gmail.com> wrote:
>
> Hi Anand,
>
> >
> > diff --git a/drivers/mmc/spacemit_sdhci.c b/drivers/mmc/spacemit_sdhci.c
> > index 45acab38b4be..132bec8d1c16 100644
> > --- a/drivers/mmc/spacemit_sdhci.c
> > +++ b/drivers/mmc/spacemit_sdhci.c
> > @@ -341,12 +341,62 @@ static int spacemit_sdhci_wait_dat0(struct udevice *dev, int state,
> >       return 0;
> >  }
> >
> > +static bool spacemit_sdhci_has_pinctrl_state(struct udevice *dev,
>
> pinctrl_select_state() already does this lookup: with PINCTRL_FULL
> (default y in SPL too), it returns -ENOSYS when the state is not in
> pinctrl-names or its pinctrl-N property is missing. Ignoring -ENOSYS
> in spacemit_sdhci_set_pinctrl_state() would make this helper
> unnecessary:
correct
>
>         ret = pinctrl_select_state(dev, state);
>         if (ret && ret != -ENOSYS)
>                 log_err(...);
>
I will try to address all your comments in the next version.
>
> Regards,
> Guillaume
>
> --
> Guillaume La Roque <glaroque@baylibre.com>
Thanks
-Anand
