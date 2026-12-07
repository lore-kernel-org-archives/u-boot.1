Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7527F606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y/h/QWMd;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EjJEIlgt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4CC77406F0;
	Mon,  7 Dec 2026 16:57:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0l6Tkcg_p_JV; Mon,  7 Dec 2026 16:57:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9888D406CD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662675;
	b=TUU4mNOgBGCLULDuaRpQuViYHw+Hc+UrZ1tIBFL/X0FvgViXGqS2pLK+QgiWfDPPNGuU
	 SrHTkJgzkPrQv0dI/Qp9JiXXCEagzFyfwR0BSMaFtq4aS/py+SKH6eyzJ6lIukbBYZmsh
	 RZbWTt+0lSPxyamtvXqPnveJjibmEK/jCHC3S0eQEcg4UTxgym01x10SlSYA30u4ahb38
	 ED2q8JzMkno4mARanJrwh/x2zgNmKjYm+8zbhPQeUkV9BN8MFBjy6kwBI56AGdyE5afGt
	 qBVnXCHoDQSnvIb0rpqvUoWIJYWiu7I6CukvDSEiozcQkCiWajtPznbFbdheESYMs7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662675;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rLrnYRh6i0rXvK+zGPfkKTRZjcGDvnzblGSAlkEs5v0=;
	b=s/X3NAYuwGCRRo5G92rgCkgY1EelUXYcA5BKJUsmBd5AbaMiYkC3Ra8fswYMc66QOLKs
	 ht9hZgM+45XV4the0v0fOwK4I1AO+9ulziDKEAiswae17ig4V9n5Otx2SrMWDAC64M846
	 UQAEWo32IvtBnzPho5aGaSgwU1Uzrg9cYwC8lLtpE6wdqD4dzzQEjWb5xiScvmDUscdEw
	 DlHvOlXbAdbKWGvOeJPiv/uEcdjwzcntG/QEqB8/ubIWTi4e5eG44jLInZVI339zrt/tN
	 /TEF3kgArJOr5IwvPATNF/+QjxjYz1UsqwF/TJZNMaBOEkm4seQqUyP3AtgzJ/8z88w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662675;
	bh=rLrnYRh6i0rXvK+zGPfkKTRZjcGDvnzblGSAlkEs5v0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y/h/QWMdp3DcLafiTVQRPClA7LrY0XL6Zz7KBN6lV+Jk+njp1k2qstuYdL0gYWfKV
	 LTio0WaUQ9oOf3DGzVu1bMtIGynQ9oUjzTXawfelK8KzFyE/zlh9//xdZeeAHxv5CZ
	 ExSh0T4xjXF+WbGSzTAMXY1oUdwVeq3CoqR33CnXwoUn1URGvJDlAqMeWZyIYG1saX
	 0YQ47gpypsUPOOzpzMkLVcvJOBm8/MyZCYlAe/6hQOsfBHs6pLkxtu6G1c24KmT7I5
	 Hlx7JUt/nsNAlk3JkDSsM2byuBzEfBvQuX3BstFoQVkbSR5HVP7PX5QkGKEzKwLcPQ
	 DXkq7kIjxaNZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9888D406CD;
	Mon,  7 Dec 2026 16:57:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 330B3B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:57:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 30DCA400C1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:57:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o1qqN1EcsjQK for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:57:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5D08740085
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12b; helo=mail-yx1-xb12b.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=EjJEIlgt
Received: from mail-yx1-xb12b.google.com (mail-yx1-xb12b.google.com
 [IPv6:2607:f8b0:4864:20::b12b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5D08740085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:57:50 +0000 (UTC)
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-68016b3c93eso182851d50.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662670; x=1797267470;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rLrnYRh6i0rXvK+zGPfkKTRZjcGDvnzblGSAlkEs5v0=;
 b=EjJEIlgtMD/zxOhSDgJH28dXNmgUiyxiSSoaLsr/Ji5UGJoU30kXdxwrgBFM3q3Q4W
 ummec8m7U4ttWCnDNsjSSzHPFEA+DXZzPv2ewPVQcqDfhmpLo7iYhrzMHpEvjl2Kfdh9
 TpQ71T0DS+m12OVbKPKHABeM7kYmYFVj/rYfo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662670; x=1797267470;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rLrnYRh6i0rXvK+zGPfkKTRZjcGDvnzblGSAlkEs5v0=;
 b=pRlG51RV9qBEYsN1cCPZw76JQi5iqgnHBcomXNmHUlJVanJrGTqCsGBJaGpENELihP
 5xJBS1/hauvNSN5fjtwnLNtD8G9/w++s+jb/BH8AHhrRl2BxtZL0ZWiNONHp7XIDVbq+
 iTB86PM3qJ1w4ckl70/sZF7TlkNf8ww0fbWiKE2xJczqXRpW3UQdNIZcPdK9Zn7ITaBI
 llxIS1PXqpHSj6B98zERTbY1JUeenNwIFXh/N+soHLPq3w7tB7rZuzzKdrQRC0dir3VZ
 edRzkHhToPUFUkBrtJ6zM2QApL3S521jmzFNFqvOdHc21w/c4WYfBL4Eo2PJXbSUmiS0
 lqhg==
X-Gm-Message-State: AB4q+uHy9rCoDFFD2HYDves1JbOo53UteeSHYXsRVqP8bgZhkzF42j5O
 cFer0L6Mc6QTgUwKxO2koDE5XcLyaEfm4XpTsHK16tquClgsuBM8jXdJEVgQqu0Qja/DngQwwdm
 KuuJUtaIoh6vdHxs321/EbDX9flWS4npS0BMeX6Hr1g==
X-Gm-Gg: AZFdTZcd/TU2/ii0HFIpI3WOgqjn8CJvsGlsfouMyLRRLXyN+f1TxjcREI02eNtbeNW
 V+58AlrFtYDjVRRgDLWBP/5HXGyGQA37kUM46+Ejwl3l0vkS05pa5bJc66GbENP0pg5yauoLr2a
 y3MGY8gQkFN1X0+88PLQG4QgTVZblWYuDOZTrsZxnFo7JRh+2Y4aWmBDp0yTNRZwQz8T7OPK0ve
 WiHetCFBv8DgOEHON+dzl1QntFTojhnYfHBshz/xoBzyxSsu46rVZx+qqVGI4vLMwzbbcWq2HGR
 sWovozzjLSLGnr9k50dlFOJZXuXb6cqk8WhPoFlOht90kjcd6m91PsnPwvnIrP1nF2oGOi9eRzJ
 tlqi7go95NKnCqGpmBYtwFfDzWXTEme+E3A5+pDvp7j+GKmDhZIokENYzpZfl0xtrAw==
X-Received: by 2002:a05:690e:1181:b0:67e:a0b9:92d with SMTP id
 956f58d0204a3-67f724c060amr3815705d50.113.1796662669780; Mon, 07 Dec 2026
 08:57:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
 <20261202102716.572884-14-dario.binacchi@amarulasolutions.com>
 <CAOMZO5DFr1DBuJE86Qf8qufkY_ovijT+Wa7QOMueNWMrbp3Y_Q@mail.gmail.com>
In-Reply-To: <CAOMZO5DFr1DBuJE86Qf8qufkY_ovijT+Wa7QOMueNWMrbp3Y_Q@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 7 Dec 2026 17:57:38 +0100
X-Gm-Features: Aa3M54p0J5JPf7nx06n8m-iMJY3YEeTlkI3TH2Xu8xhWjtcUVo0xICuU-UKAx3M
Message-ID: <CABGWkvpA_jfQGf-eybsQspPn1V9oyn9MbacQqxvxSKGcwzWZ0A@mail.gmail.com>
Subject: Re: [PATCH v3 13/26] video: Update mxsfb video drivers for
 iMX8MM/iMX8MN display
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Heiko Schocher <hs@nabladev.com>, 
 linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
 simon.holesch@bshg.com, Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Valeriy.Yatsenko@bshg.com, Leonhard Hesse <leonhard.hesse@bshg.com>, 
 michael@amarulasolutions.com, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ye Li <ye.li@nxp.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Sun, Dec 6, 2026 at 4:55=E2=80=AFPM Fabio Estevam <festevam@gmail.com> w=
rote:
>
> On Wed, Dec 2, 2026 at 7:28=E2=80=AFAM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
>
> > -       plat->size =3D timings.hactive.typ * timings.vactive.typ * byte=
s_pp;
> > +       /* Max size supported by LCDIF, because in bind, we can't probe=
 panel */
> > +       plat->size =3D 1920 * 1080 * 4 * 2;
>
> This change significantly increases the framebuffer memory reservation
> for all existing mxsfb users,
> including memory-constrained i.MX28 and i.MX6 boards.
>
> Could we retain the existing framebuffer size calculation for boards
> using the legacy display binding
> and only use the maximum reservation when the video link framework is nee=
ded?

In v4 the framebuffer size calculation of the legacy display
binding is kept as it is. The maximum size is reserved only when
CONFIG_VIDEO_LINK is enabled and the node has no display-timings.

Thanks and regards,
Dario


--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
