Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50BC606A32F
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dlWam1R+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+TtGnbf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92D97606C8;
	Sun, 20 Dec 2026 16:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qzrdQ2OFAw3a; Sun, 20 Dec 2026 16:50:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 98FE8606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785419;
	b=GOJqx1VPFjOvS0oI8iASdFvrt7ddRfVjI07gsK5vrmVFR9kqoI0oVPyAqIyavFXcHvVk
	 hfVrYIZ9oJJvsG6mtIwsHntV7xlY0PrsczCgVDtdCSQ5Hs2oJG4G8OcxjYW2ZkTVjviE5
	 uvjgOM7JkV4WJTkJS/78ARmjWb54Dr/QLXTIbx7BCObWxo4MHwT82vPeUHY8fe/SdWUn0
	 2Hg1ARv1Ge4uVNM3vmkaykwASiJRhFY5F3Yzgx511Ivbr11740qn24jGLxY2rC3YHc8u1
	 3mxmZtq0tXDyanWczp6x/L4uJZZqls4rFaWweZL2S/8jv4A6BcKjkR2t2+9BWBw87qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TK+ZR9t2CeJE/TDCAHkUdC75hDviLUzsJiKxifYJQYM=;
	b=O5tmiXdzTXDvUFk3cWIqOuDT5L+hgNOkMjQEsbX2Gv8t0CyMjZAm1dP1uWLfUct+G7SI
	 SblrT+H7VNVZytY/xUJvKnR3c2+gfEgQ3aNB+P+H94XNn82InwgtHP/6Hrl5zIHQkQMRV
	 i0nIm90rvuja5EJ1nkx0g9PhShnQWRZaJhu7G6oqX8Vn5g1+HlJOm0IvAwZdWHOFUYv++
	 F/xTmKZNylam/UB9pFKa/Rd2139X0KM3t8nDWXot4oQaOE1gG/Dxrv/Eywg5bFW6oMJr3
	 8mWn3f5Ar9UyedeUmi288AhpEJGM8EZXbVX9MzWxE4L4JACnf0QTuI+TWHbjMtZ4TjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785419;
	bh=TK+ZR9t2CeJE/TDCAHkUdC75hDviLUzsJiKxifYJQYM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dlWam1R+VXGqyntiKk9y9ClCU8+rKlcpVNe0SCbW9RblFNc89pxh1LpBm7t0+wxUw
	 GTjf8nweJ5rcCbU3NbTU7YaXSECosVu/6H39cdm3wOE+yTBsT+Or+NH/oZpFqK/V6u
	 hATZbyy+3GDpLKTyTf2Bi8VuUukw7Rt5h9rbFqE7rMmqAqC20asVK1gVEU0I0JJllQ
	 Uk63E9FWgUJRYpbwjnhVz0tOrXdl8jqrg86NPdehLXRasAmWdL9TbDN5rAqk4SHBbQ
	 0q4xUET8Qa8KhxfTxo5s6Sm5pwZcbZkGsKBub25NIvnCF6NOSgYuSUta9gkUICpwo2
	 U/gB9TwluYSzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98FE8606A3;
	Sun, 20 Dec 2026 16:50:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1908C105
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:42:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8226580E05
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:42:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ys__PtEYfdSs for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 00:42:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 56BBB80DA6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132d; helo=mail-dy1-x132d.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=P+TtGnbf
Received: from mail-dy1-x132d.google.com (mail-dy1-x132d.google.com
 [IPv6:2607:f8b0:4864:20::132d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 56BBB80DA6
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 00:42:02 +0000 (UTC)
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-386ab9ab619so5570847eec.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 16:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797727321; x=1798332121;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TK+ZR9t2CeJE/TDCAHkUdC75hDviLUzsJiKxifYJQYM=;
 b=P+TtGnbfOuin5VYVkR0bcX0jkSZtyrRwE3n7ya3sLHPHc5zoKsoU1fOgpTGsugrA/s
 8wgMEk646fIPJhH/34C6h4fSRG3kwe74aejwR2TXHAwZtKhUSVA6B2hJlq0vy4GC2HjK
 UNjkmWEwqIACO34h9vMVJ9MXt5y/FteReG7h0VSphmAnfVkPmhSumQH/gsJNT8wSGSHe
 tSKiMbQHPsgyWdLMi9UVIhyZlq/nTJLDNw7R/Tc9m+lLxOyLsXonodA8H4RK+4KvlM2k
 RqXLTR14bg76MCYenM4onDkv8FQqEAu2xsEsVkKqu0BAzt/s47RgMn3VdAUyjkYwSH+l
 UXKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797727321; x=1798332121;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TK+ZR9t2CeJE/TDCAHkUdC75hDviLUzsJiKxifYJQYM=;
 b=ob3EbYFcRvkaC5fGZuoF1CIFVxcX1kZra3HFTo0K25/8pReDFGDaXiaODfsv/YG2qy
 7S1KqYD31q6t4gwieZnyte8hjW2RLArm7qf/uBFTlkHYfvuJgM+nT7254okrhYp6isLw
 dmP4blnJeEtcAFF1WokEBx/nnXtN+1MJoGeM8oTLJD6jVdEk7qx1AxfJ2GMesmS8PJZJ
 hWvDl3voFNh4lNHJEgF2jhQ3h4lnLt09uX5H8UDuntkqmu+bm/CDtMOLqAZNjTRCGsg2
 JHWTcNEJY7bCIA4xePN9M1Rii75RyvC4o1hmSokAiVvZS+5PW81/+8p/tD6SM2exodZM
 HF8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHkYa5q5RlsIJLf0MVa4gEXkR1ANq+2wyWvAr8k7HxkF4kGHFD0qJ2/RMXgtPONyGGMMyig2nI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFS+0H+mcIRNNnUce4kIKpVRChrw1SSVgIFocC8NMaRljrRrsro
 Pm2JCaWMkG+Kck5YYT6l9T2jUKFylazG8Lj3OQ2XqXLJanSwutqHdIh2ukxFIRu39WPz3hetp5k
 AqMnepbeSbbRwAqksYkafDOeCEFmZJb4=
X-Gm-Gg: AZFdTZesQrOtVe6s8EhnI2WDxY0G6cUwsJnXC7jOZUueD5uElBPDEa+7Uhp9PB6HHAw
 MbXCANVnGSUj4x6oG8C5eoFkOgR+MPsSC9lF5RgU6XukpZyNfcWmrJ5fjuujjsi5Qr0YKEeBdX+
 p6fFv38qG9vUP4ui3MoQHy6fOCJFgTrN14P7ETqvuLB+WcQbq6vI2LoUol4i6reRMY4urAhDjSh
 cpujxd0ztvtKcBvY+hOiFiVoxwOsMPFXlmv9+Sgk/Me+S9ZUvjanJvqXmmXyopjT5lzrgNDMkeo
 B0f7+tnxp1bdMnbNTMbZ/ZKt7EpQLdPFlPJIhR9ilKpjrnlCOu4LMVh6t+lARJdKjyHTCuCo2b1
 cNjCv0FdV//NjY/A2jUoXTEZhj1Y6y6C1Thx7eDvCfAws4s7Y7AUAsm6d
X-Received: by 2002:a05:7022:b154:10b0:1b5:25e:958d with SMTP id
 a92af1059eb24-1c1c1fdf482mr2465804c88.5.1797727321082; Sat, 19 Dec 2026
 16:42:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-mmc-uhs-user-speed-v2-1-a199c0d27298@gmail.com>
 <6fcae627-6255-4ab9-be06-a4180c67df0e@altera.com>
In-Reply-To: <6fcae627-6255-4ab9-be06-a4180c67df0e@altera.com>
From: Zixian Zeng <sycamoremoon376@gmail.com>
Date: Sun, 20 Dec 2026 08:41:50 +0800
X-Gm-Features: Aa3M54oasDvMvtKVY3vLXuL7v41WHbG0KRo6ChJLJICJ5OHh4u7egGQbAFqSVdQ
Message-ID: <CAKyUbwXaGJX7DSe1FBF2ruK6LJGZ-NY4HEm0xwLmzoJUL1VQwg@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: core: disable UHS for forced non-UHS speed modes
To: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
Cc: Aswath Govindraju <a-govindraju@ti.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, 
 u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sun, 20 Dec 2026 16:49:59 +0000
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

Hi, tanmay

On Sat, Dec 19, 2026 at 10:33=E2=80=AFPM Kathpalia, Tanmay
<tanmay.kathpalia@altera.com> wrote:
>
> Hi Zixian,
>
> Thanks for incorporating the changes in v2, moving the host_caps setup
> into mmc_get_op_cond().
>
> On 19-12-2026 06:54, Zixian Zeng wrote:
> > UHS negotiation must follow the modes allowed for the current
> > initialization rather than the controller's static capabilities.
> >
> > When CONFIG_MMC_SPEED_MODE_SET is enabled, mmc_start_init() filters
> > mmc->host_caps to the user-selected speed mode. However,
> > mmc_get_op_cond() still checks mmc->cfg->host_caps when deciding whethe=
r
> > to enable UHS, so it may issue CMD11 and switch the card and host to 1.=
8V
> > even when the user selected a non-UHS mode.
> >
> > Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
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
> >
> > Changes in v2:
> > - Move host_caps initialization and user_speed_mode filtering into
> >    mmc_get_op_cond() and use supports_uhs(mmc->host_caps),
> >    suggested by Tannmay.
>
> Could you add:
> Suggested-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
>

Yes, of course!

> > - Link to v1: https://patch.msgid.link/20261217-mmc-uhs-user-speed-v1-1=
-7733999ddc9f@gmail.com
> > ---
> >   drivers/mmc/mmc.c | 54 +++++++++++++++++++++++++++++-----------------=
--------
> >   1 file changed, 29 insertions(+), 25 deletions(-)
> >
> > diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
> > index f9110c365fb..2fb477b31b1 100644
> > --- a/drivers/mmc/mmc.c
> > +++ b/drivers/mmc/mmc.c
> > @@ -2970,12 +2970,40 @@ static int mmc_power_cycle(struct mmc *mmc)
> >
> >   int mmc_get_op_cond(struct mmc *mmc, bool quiet)
> >   {
> > -     bool uhs_en =3D supports_uhs(mmc->cfg->host_caps);
> > +     bool uhs_en;
> >       int err;
> >
> >       if (mmc->has_init)
> >               return 0;
> >
> > +     /*
> > +      * all hosts are capable of 1 bit bus-width and able to use the l=
egacy
> > +      * timings.
> > +      */
> > +     mmc->host_caps =3D mmc->cfg->host_caps | MMC_CAP(MMC_LEGACY) |
> > +                      MMC_MODE_1BIT;
> > +
> > +     if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET)) {
> > +             if (mmc->user_speed_mode !=3D MMC_MODES_END) {
> > +                     int i;
> > +
> > +                     /* set host caps */
> > +                     if (mmc->host_caps & MMC_CAP(mmc->user_speed_mode=
)) {
> > +                             /* Remove all existing speed capabilities=
 */
> > +                             for (i =3D MMC_LEGACY; i < MMC_MODES_END;=
 i++)
> > +                                     mmc->host_caps &=3D ~MMC_CAP(i);
> > +                             mmc->host_caps |=3D (MMC_CAP(mmc->user_sp=
eed_mode)
> > +                                                | MMC_CAP(MMC_LEGACY) =
|
> > +                                                MMC_MODE_1BIT);
> > +                     } else {
> > +                             log_err("bus_mode requested is not suppor=
ted\n");
> > +                             return -EINVAL;
> > +                     }
> > +             }
> > +     }
> > +
> > +     uhs_en =3D supports_uhs(mmc->host_caps);
> > +
> >       err =3D mmc_power_init(mmc);
> >       if (err)
> >               return err;
> > @@ -3062,30 +3090,6 @@ int mmc_start_init(struct mmc *mmc)
> >       bool no_card;
> >       int err =3D 0;
> >
> > -     /*
> > -      * all hosts are capable of 1 bit bus-width and able to use the l=
egacy
> > -      * timings.
> > -      */
> > -     mmc->host_caps =3D mmc->cfg->host_caps | MMC_CAP(MMC_LEGACY) |
> > -                      MMC_MODE_1BIT;
> > -
> > -     if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET)) {
> > -             if (mmc->user_speed_mode !=3D MMC_MODES_END) {
> > -                     int i;
> > -                     /* set host caps */
> > -                     if (mmc->host_caps & MMC_CAP(mmc->user_speed_mode=
)) {
> > -                             /* Remove all existing speed capabilities=
 */
> > -                             for (i =3D MMC_LEGACY; i < MMC_MODES_END;=
 i++)
> > -                                     mmc->host_caps &=3D ~MMC_CAP(i);
> > -                             mmc->host_caps |=3D (MMC_CAP(mmc->user_sp=
eed_mode)
> > -                                                | MMC_CAP(MMC_LEGACY) =
|
> > -                                                MMC_MODE_1BIT);
> > -                     } else {
> > -                             log_err("bus_mode requested is not suppor=
ted\n");
> > -                             return -EINVAL;
> > -                     }
> > -             }
> > -     }
> >   #if CONFIG_IS_ENABLED(DM_MMC)
> >       mmc_deferred_probe(mmc);
> >   #endif
> >
>
> A few other points:
>
> - Please add the Fixes tag:
>    Fixes: 19f7a34a4642 ("mmc: Add support for enumerating MMC card in a
> given mode using mmc command")
>
> - A few lines in the commit message could say what goes wrong: the card i=
s
>    left in UHS SDR25/SDR12 at 1.8V while the host runs SD_HS/legacy. It
> would
>    also help to say this only fixes the case where the card is at 3.3V
> when init
>    runs. A card already at 1.8V on a board that cannot cut card power sti=
ll
>    goes through the warm reset path in  mmc_startup(); that is still open=
.
>

Thank you for your suggestion and description. I'll add them in the
next revision.

Best regards,
Zixian
