Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2B9606A683
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 19:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KF9XrB/A;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXWtOS/R
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5803606D7;
	Wed, 30 Dec 2026 19:33:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QlxYLVXUxrYJ; Wed, 30 Dec 2026 19:33:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2F336606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798659216;
	b=FSIetz6sxy0N2lfHGnurbAFLKhyg3I+Mv/zTCfvXr8evDU3ze3iGQk8zPmac4gMGUPtG
	 hL06DmhHdvZqmmpX9UkFKmrkznyOLKX8jFCTGhKk1V2r/jroa/hwYHB+CjLQ7Ejeg7QKU
	 mlBLMJw0RYRt+cnWVM7exGPeX1aRMqzllkBMBY78RIfOlyflOznjuY13s1mWvfc3EdfyW
	 o8uf4blAj2NRrUW15nv+nINYHnrxF51ivLlKAsq75KiaHbz5yU7+zu+86p2po0BH4C0+F
	 eOq26UH9vLW2tYhZRM6C828+FjmtBPz51FcifsUJif1Cyz8mosf3gOJQu9VykieN41Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798659216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VmTm7Ia8Zk/4PgZJB/dF59GbhVXN7eKFwo9+zECU5IA=;
	b=H3GploYi4sU+/YNu9gCKYxDU7OhjMZ8RxZR6B9C/ZjDIqZYl3omoaMF/WnsjDcY6n0en
	 mPhvyud9lW+l8ZyTtHhfFh8eDV0Q6A6YN0Ky2n6aNmuyuVxx812Z4k59Mv9oQ1WKkGYTF
	 Eb9U/1w0DjOZXrgF25rbxkbUsFMuGg90cCZ1CYTiLMbbBBtAg1HG77gBEtIwo/WLpZ7Tu
	 iXinJY5x0mVsMQyCDM0b5lbM9mTZdY7j109DNec1iv+F/etyPdoyBWjRRv6Z47Kex1GMB
	 6Gsd5tFPTXGSOGR7Kjzj91jDKIf0SrdNdl0VfTW3cQT0kyS6HGhnHIAt6FrvSmw2VUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FXWtOS/R";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798659216;
	bh=VmTm7Ia8Zk/4PgZJB/dF59GbhVXN7eKFwo9+zECU5IA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KF9XrB/AA+7sOrRXO2g37OZq/OXN/o8a6inel/DaxWWgt/jZn75ZEoPQz5VYF8Hf5
	 QQTf0Y5MPZwi1IxSLzr5McsbbWsYFkoGvkEocKrtFxiPYPUuFy8vwdRPvU0xPvh73P
	 OIgZHk8tMNstlFMoSVNDsCM8j3vD7nLVmDYyMZYvntx1kXa0DoOPB7ICsqo6Z7iRHh
	 5TmhIZVkaW26B3PiUeS8FYApGkf0eesqn3jpOXzQlZaq0YTdTmIwBrtWvvaPvyM6uy
	 0JC6ukOwSdYPYJWYqjnm7oSkJofrOKR0ObnwbM7KB9XHBoDdmgt/VuQ7GDZMPWPIya
	 cqoe3GEELAmMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F336606BD;
	Wed, 30 Dec 2026 19:33:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DB746106
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:33:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CD0A9606BD
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:33:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g-f3sgfQQSqR for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 19:33:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DA2E360680
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FXWtOS/R
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DA2E360680
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:33:33 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c5c2755cafso5268761e87.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798659211; x=1799264011;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VmTm7Ia8Zk/4PgZJB/dF59GbhVXN7eKFwo9+zECU5IA=;
 b=FXWtOS/RLJbTlOKQi4hzZa2ohonp9DJ6E3MajtDM94ExTILHcU04gQmN3xMExrxqYj
 0maMFNqyX9/SVzKMgLuD/anaO44FYYL58GvoqLrSpSV6X9R5GajZDOffBRxtbA3Cu7X3
 5aSd+0YVsmPri9yEH+GPa4Blso4lNDDfnRAX3KPQTCNwLPrGfBZSCKIrF5t327AX1SB9
 L7SUF12bipIrAXofcik7/PDbcurNs/Q5fegZNh4AFMm05XPC/WAcQUXjTfk3/tpAI4nJ
 kf2nKnKS0w3wTvspHp/vdfPBWtKPyt1/kT9wjlcHIj7qoVK8T1RqyzaGnhlrvTNcFjb+
 hcsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798659211; x=1799264011;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VmTm7Ia8Zk/4PgZJB/dF59GbhVXN7eKFwo9+zECU5IA=;
 b=Ojwg6Apg1Z8OPxTbq2Cax3B/64TQDa9jpcjjC+FqkXKqasva33l3O4NwE/y++XCBJB
 dG4BvehXnLCJvm4vYv95H7BapOg1Ccz8qMUzOQCymVTRW+SFeuNcr8MuwXCnqn/PXF/e
 dJutpzUxArK8VfoavIoa8QZTq8jXmDD2bZ5moGbhZ+5Vx3byAGqmCH4OYMjuxx6vJgqm
 4f8p62CNgWDLAxyJ90xuggtMGUl10T2JOU8esc/5uH2xtZO+2i1YZCXihEVXNeUCI0xR
 iIPZkoYFISdrq9VnSc3sczNuNekVlfzHvS+DXNFdTyNPi37X6Bo8k7WnMApnanAVKSA5
 Cfig==
X-Gm-Message-State: AB4q+uHAkI6MnB5Xi0KNKwbsJ4g75fbauG/Uq9J7WzdZhw/QiYFydda3
 o9Jxr7vrMyhSuQj0sn4FtW3y+iHk8LrTMAldUkYC2mPisvWgwIGDUsmkrQj4yjF04sXQIqRGHEg
 ecGy8L5v3QnLshyOwPiLstatm6YvFs5M=
X-Gm-Gg: AZFdTZdwUZr/faaE7n10Tp2O8mEsUlZdTA6mMZzN/gJxhRhjKuKtuwmoGZZ2ESqE+pE
 ev/mRRQPS1Ko1T+28WWpKP9fFjl8UWqpRdJ2jD9nMTsDFsNE9ras1pxnB5AVLYvypj32XTrok36
 WTggS7Lac+0Cxlp0xaRWIwFbOB2EJwfv/E0mZJEez2I0e9zu2iYcipEJqf5y6W/bQ2zXlu3CZJ2
 UUA/cLZ9Yw6U4n3hYYlqubL70CqCI+3RIcKAC7ELgA55kabKE0YPSrVzCqTpR4YxExczNgiWKra
 VkbNtOlBRhRlOvRV1jwVM9N5zqppzvpVKr35lvI3VUreTXARHfbMOpt7DBtfvJZ6UqXvEup9w9q
 Iwjywh3tDeoANJoazbLSJ+wHAizhMnpSp0gi8x58tXwzk2hX6I3anQ4MFZysrwZ4HKvU8V61ju9
 AyswTQObo4mlLYUtz3xpf2KysiOj4wZr6koOstJwoTgIjRrUH8IuFuVhgjvog5Mkd+ePZ8
X-Received: by 2002:a05:6512:2525:b0:5c5:4fe7:f470 with SMTP id
 2adb3069b0e04-5c5a3aec0bcmr4987306e87.2.1798659211317; Wed, 30 Dec 2026
 11:33:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
 <20261229201006.465386-6-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261229201006.465386-6-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Wed, 30 Dec 2026 16:33:19 -0300
X-Gm-Features: Aa3M54roMxyTq6_01J6c6mvDlj-xcOV1G49hEctzLyByJ_o81tmNef7qbD6lXGA
Message-ID: <CAOMZO5AJuVDQxvxcJuYHfrF20yLJ7D8PHdLNb88jjxuW4XpW_Q@mail.gmail.com>
Subject: Re: [PATCH v5 5/7] clk: imx8mn: register the main_axi, noc and gic
 clocks as critical
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

Thanks for checking the SPL size impact. An increase of 368 bytes
seems reasonable.

On Tue, Dec 29, 2026 at 5:10=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

> +static const char * const imx8mn_main_axi_sels[] =3D {"osc_24m", "sys_pl=
l2_333m", "sys_pll1_800m",
> +                                                   "sys_pll2_250m", "sys=
_pll2_1000m",
> +                                                   "audio_pll1_out", "vi=
deo_pll_out",
> +                                                   "sys_pll1_100m", };
> +

Does the i.MX8MN initialization code guarantee that main_axi, noc
and gic select parents that are registered by the clock driver?

I am particularly interested in SPL, since video_pll_out will not
be registered there.

Thanks
