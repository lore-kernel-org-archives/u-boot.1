Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587D8606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rBhSRpKX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7gpL4hD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21C53410C1;
	Sat, 19 Dec 2026 07:24:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8lE_UOwyHOhi; Sat, 19 Dec 2026 07:24:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2B49B40D2E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665066;
	b=ngwcJ9gwrAElfBpM/CGP+6FLAL1+nZWn7TBlNNAzEBysTHzeF/sTyE0kGtrJwwaEFAP7
	 Cm3Oi9AF0q2gE4eVzyuHr0T3/PT4MjJa41Z8EIHMrEO+u0NSTp+SQ8f+iCdalhz/eIu/D
	 mA53lqpUEivkVQGSdNZsmtffkjAsu3MPAuXUVHQX2T6ZTXseQNbb/0Y19gjM83//o+Uzu
	 u/nL7xsLb/b0t7E/uASF2gr9SXqBHRlECGLyo8ftLVEVWOqX+GK/BgXjyA0M5h3xjPFNd
	 tp6m8rYbokm/Sm/HiPhZBS5mFVKoCgPWA46wjDKYsrH7TZSEfMHtR4qs4rYRKH+YMeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665066;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TcMJnW4aTKauUcVVo+rtQUw/6vxLhcbppmDro4tBQzY=;
	b=g4KJ/wnIg7Fz1c80rI1erz+nzZ1vOBSjRurSeC/S+0LTniOmqZVU86uEP/ndfjt0QD7N
	 gthPqtrBMNEqJV2IVYVjOsJf9FgIiWXxH4FSTkeSUbTZ5vsHTH4TBYqzxZ3U3qAv68Cnc
	 MCu/g8fzx8nQT841Avrwj0UFTSLM1hqBNiTXrXkdoe/1XtiVbzWqNo/G+JN7kml9hkugI
	 N1zMzc3n15q7q5Yx2lgZnUfZx4W0mQW6/ZlDOoe7LyX1MgQvbdBalp4/hi5JKnW4g+fEx
	 CdZ+fdnQMpW01FiTSFbVsD//8N1rPWKUuzu5Lquss9sQNNm5WKKSgNxjqq2iWSqN2Pw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7gpL4hD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665066;
	bh=TcMJnW4aTKauUcVVo+rtQUw/6vxLhcbppmDro4tBQzY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rBhSRpKXSUgErys6wG+Ztuuhpi5xvtxWoyWfXQv5RR5JMf1aeBNhsxYz0RiZu+yHT
	 Xn2DKGyrOZdMN8L+Bjv9uYShIIPUioyR06otQIZh5zmshjAtYpP0TboTgIN7ge5Qzo
	 uA/cotkDTiBa7HAN+YgeezQhsD2Ow7kE3MRreY4jsxf9ToTluJtAnUtO/uF26ip4wB
	 RwFDnjwfe5zpDEg7VXQKBuSbd4vOYM6EL4VmTaGe0sTgLtrsaKd7j6nJJz4O0IdSoj
	 5xBd5K+A+PN/Qyt5/zZxJChB2Ybq3Zq1eJph4BMAI/rTOeL0NlZmWSvJZWu8T8emil
	 M6aA5DX1sZ1aA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B49B40D2E;
	Sat, 19 Dec 2026 07:24:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C635364
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:16:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4226841182
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:16:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fdGgtyRvBdF6 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 01:16:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8611A41179
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=b7gpL4hD
Received: from mail-dl1-x1229.google.com (mail-dl1-x1229.google.com
 [IPv6:2607:f8b0:4864:20::1229])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8611A41179
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:16:14 +0000 (UTC)
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso5628581c88.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797642974; x=1798247774;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TcMJnW4aTKauUcVVo+rtQUw/6vxLhcbppmDro4tBQzY=;
 b=b7gpL4hD3lq/r/cbcSvu1Gnw/Kzp8TmiCkOi1ExPCWMuk1Ez8r8laWHoZkLseW7mCh
 OQjW0YIRTyAca9QiUGDSMLvSv3mdNlRgVh/sh1UClx0VEfc5nHpk2QA+SeXwTADoof5m
 d/zchqWgE4AodUXPbjJGDoDmpPbhRH/JTtzYWw8bdChNjyFlTdKKogPHBymcAJMO+y7Y
 AbTSfP/Lc8Vqbq37jv0XSP8dRVvL08+roT55lx7EHh3OvZPpkiCBkjZUbsgOoCK0ueqG
 gRyjufrYhC9tXVhL4sgpYqeV9jqOYL5k/f73Yn4vmjHO4W+AJueVu0wrW+jG3FjWelg1
 /j6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797642974; x=1798247774;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TcMJnW4aTKauUcVVo+rtQUw/6vxLhcbppmDro4tBQzY=;
 b=D41+DBR/kCNsX8uGFsl+47Y/G8nEfYUiVjLJr7XouyHBYxtZ3wN+ig0IUMzqHbYjCh
 w668C2eKK4Eiqko/c77LawsKsA0r+7Q+eo+qhH/CWMmWZk8ALyuAGOBI3b7gim7wSMiF
 TCXGzX86USLO45U/lgHVUhwMaKmMo55pbaatItqtTzBLxtQT+VYpmJpRcmVxW0IRkbPB
 smwT3IO3Ezs1ocJKxcewAdRjqb14g3iR0WZk24nnlr2ooZJXczN8QFzKj6nkL/MPSZFT
 szsP7hKMpB+cpXliyO0JSj+u4EHLcFbYP9IeUxBLgkOUX2F37SUoECb9m5UN5zpC1gPw
 BvSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGYToUybEUa4D+jGYvyP75JORNY3TD5yfN9j7/3ckN6XjrJmlePOsw3frZh4hqNIg9XcBAsBBQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHBfXzvfxBjAmpmbGC52DuCJpa+Vc4ZLbwoznIz2wln0YOm/mwV
 8pttXhfOIlWVpQIYpb3OMpBSKdMTjKK2IUVp4BSy9fGLWcrNrAyfUQIg5WgmVjAt+YXL11jE4PC
 sE518uglN2XwKa+Iij+LSvcVPJ5BGMQA=
X-Gm-Gg: AZFdTZcEs+7+M8SP7ErKEe5MUF+knEla2VapycgM5FCrsJGum+ps4TujwuKo+5ZYmV2
 zhYN5PG2Hi//vKWPEUlehfOhcCdWWB9FXTHMNCFv2Sj/41tbesykjG/iAG1q+BFXJfwu2ekekyx
 gdvd86a7X1tPEDX/5xSqCvhWo3+fudhWSBU3LNIj8EOQvcrnDExtaC27pwiCgO92DYn59rBoLFr
 tpHkz+Du+9zJSl11lEPievKaLhU1FrH0ZYuK/icoH/Rmo3vlmvYS9lODjKwOctbkxMSZl6pvPbU
 Hx59Uilia2whG2qkrlx5onnbWXN9DooE3D2srOv+oNurCdIO08YseKXZB4hzHegCIQ4ywa2e8w/
 rwTrPKNwoLIXUeNor+Oc4zpO5d73XPwRyHYTn1aAOM4DyuVK8udulKJj1
X-Received: by 2002:a05:701a:cc48:20b0:1ba:87f8:1975 with SMTP id
 a92af1059eb24-1c1506b3e49mr454838c88.30.1797642973890; Fri, 18 Dec 2026
 17:16:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-mmc-uhs-user-speed-v1-1-7733999ddc9f@gmail.com>
 <aa634d4b-a5be-45c1-aa3d-b4aaaf8208e9@altera.com>
In-Reply-To: <aa634d4b-a5be-45c1-aa3d-b4aaaf8208e9@altera.com>
From: Zixian Zeng <sycamoremoon376@gmail.com>
Date: Sat, 19 Dec 2026 09:16:02 +0800
X-Gm-Features: Aa3M54prKec4sFl7pyAu0pTwIcca3Y8DVuRrvaT3acrjxuhThddep5RaU_81I-8
Message-ID: <CAKyUbwV0NotFr6DMEDcRYSSxSeumw2E_bijB-255aYRz0RX8xw@mail.gmail.com>
Subject: Re: [PATCH] mmc: core: disable UHS for forced non-UHS speed modes
To: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
Cc: Jaehoon Chung <jh80.chung@samsung.com>,
 Aswath Govindraju <a-govindraju@ti.com>, 
 u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 Tom Rini <trini@konsulko.com>, Eric Chung <eric.chung@riscstar.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Tanmay

On Sat, Dec 19, 2026 at 5:13=E2=80=AFAM Kathpalia, Tanmay
<tanmay.kathpalia@altera.com> wrote:
>
> Hi Zixian,
>
> On 17-12-2026 20:55, Zixian Zeng wrote:
> > When CONFIG_MMC_SPEED_MODE_SET is enabled, mmc_start_init() filters
> > mmc->host_caps to the user-selected speed mode. However,
> > mmc_get_op_cond() still checks mmc->cfg->host_caps when deciding whethe=
r
> > to enable UHS, so it may issue CMD11 and switch the card and host to 1.=
8V
> > even when the user selected a non-UHS mode.
> >
> > Disable UHS negotiation when user_speed_mode is set to a non-UHS mode.
> > Keep the cfg->host_caps check when no user mode is selected so boards
> > calling mmc_get_op_cond() directly before mmc_start_init() retain their
> > existing behavior.
> >
> > Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
> > ---
> > This patch fixes UHS initialization when a non-UHS speed mode is forced
> > through CONFIG_MMC_SPEED_MODE_SET.
> >
> > When a non-UHS mode is selected, mmc_start_init() filters
> > mmc->host_caps accordingly, but mmc_get_op_cond() still uses
> > mmc->cfg->host_caps to decide whether to request 1.8V signaling. As a
> > result, CMD11 can be issued and the card switched to 1.8V even though
> > the requested mode expects 3.3V signaling.
> >
> > This issue was observed while debugging UHS mode selection on a Banana
> > Pi F3 (K1) board: forcing SD HS still triggered 1.8V signaling, which
> > made the mode selection fail. The fix disables UHS negotiation only whe=
n
> > user_speed_mode explicitly selects a non-UHS mode, preserving the
> > existing behavior for boards that call mmc_get_op_cond() directly
> > without mmc_start_init().
> > ---
> >   drivers/mmc/mmc.c | 5 +++++
> >   1 file changed, 5 insertions(+)
> >
> > diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
> > index f9110c365fb..dfb8dc3d093 100644
> > --- a/drivers/mmc/mmc.c
> > +++ b/drivers/mmc/mmc.c
> > @@ -2976,6 +2976,11 @@ int mmc_get_op_cond(struct mmc *mmc, bool quiet)
> >       if (mmc->has_init)
> >               return 0;
> >
> > +     if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET) &&
> > +         mmc->user_speed_mode !=3D MMC_MODES_END &&
> > +         !supports_uhs(MMC_CAP(mmc->user_speed_mode)))
> > +             uhs_en =3D false;
> > +
> >       err =3D mmc_power_init(mmc);
> >       if (err)
> >               return err;
> >
>
> Looks correct. One thought: mmc_start_init() already decides the allowed
> modes on mmc->host_caps, so this repeats that logic. Moving the host_caps
> setup into mmc_get_op_cond() and using supports_uhs(mmc->host_caps)
> would be cleaner. Also, I am fine with the version as it is.
>

Agree, that's much cleaner and better. My initial thought was simply to kee=
p
this change as small as possible. I will move the filtering logic in
mmc_start_init()
to mmc_get_op_cond() and reuse the uhs_en deciding logic.

> Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
>

Thanks,
Zixian
