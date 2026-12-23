Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920B8606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 19:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VfldZygh;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=CR5hoBko
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8348940B7D;
	Wed, 23 Dec 2026 19:50:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QvtmBkKzqLxS; Wed, 23 Dec 2026 19:50:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6DA2140B77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798055448;
	b=dLml8Lrqtc7YqCiBKqPTRqtT7/4TViaIYpjUlcw6lFDafbVTWR214cZVCwc4I8HoCv0R
	 3+HoS7diCaU5h4PDEz9diTs3JPdFU6fRZ0TXBVT1RLo9EBTlQfJgqjQMCpOG8aFixskkX
	 btTyAjUZqSUDvIwVcCr2o8clNztF/2nwHpVM96kG/wdCRPOiqq8jd2Zhqmln3nrWDA6k8
	 e+imLvEMhua3kamwGiFznsjPz2+DnFZ7hJ2NSlKpO1wuKTnACBO/tBSZJ/tWQrAw5J2xT
	 t8LoFnrYiDUtfEsJlbdJkX+vPbXLd1KrUkXll7oz+S1JOdYvWdXKKQuTsmx3mwaYhaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798055448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=p8acZd5YXyuoscI6zjhLK+3sPWIFgA2ttTrfgL0/w74=;
	b=jurRBCwnY1q1/9+/6Q6aM4z5n53tiZXr3qY745XFbMYlD+Sg8FhZGYWgZMNZ+johdm5l
	 nAylu90E/zqjpRayWAeGynE3fikfLCyST6OocWYDX4pzrCN5LxCm5VZRrjRBsiGYCqQF4
	 QVPYf7YQ4SpRzWhfJEMzK6G+1pFLuuFtMdP4ZRjUb/Zm/rDx2DuvmHqytT5yJHWYrppHh
	 wocqKwXyS+M5z6Io7NVc6fQ+4ldSVMcOiGn32JWcfhmNMD+wiHrj+8QiVoSve08nA9dLm
	 pbA2mTAoynZrJrKHP22QrQ6Ibujf1BYqZ4pITuzof6B+NQyJ8Hnmr2B4e0ollXwSOPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798055448;
	bh=p8acZd5YXyuoscI6zjhLK+3sPWIFgA2ttTrfgL0/w74=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VfldZyghALLAz+wEX8eHfsLVoL4v2eaDrq9xZBiDVJbqSoiqxGc4iPlVA5lzp2i+h
	 jd1dUmEQSeNr5ZqeR3ShCywGFm+IKnkYYw5UaIyDn2v4ZIZn1yyMNAiBL1IH2F3mW+
	 ULs7hx1PrlR3+5wpWU4WgHI7+IG1jxv0hDrfwTccYMDveCBM49v1E5btr3AfyMoGDG
	 gXIKY21uXQc0+LL+LAzNn0ToIgJnt9HYIySLRpQrtdWm0HlHFAL1SdfoiWJAbW39wb
	 VO9DZ2Ga9O9IcOpQICrgdCX1aR+jezZ/aNwZGWW8mD9i5vZ24g5LF50ooCEGhbq6l3
	 EZ2F213+7zPFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6DA2140B77;
	Wed, 23 Dec 2026 19:50:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 76CC4330
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:31:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5C48160B02
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:31:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mwwJ1IQVyTwn for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 18:31:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 27C1E60AD6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=CR5hoBko
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 27C1E60AD6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:31:45 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c59da68672dso330248766b.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798050704; x=1798655504;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=p8acZd5YXyuoscI6zjhLK+3sPWIFgA2ttTrfgL0/w74=;
 b=CR5hoBkoW1VG2Pqj0L1r2jm7maPseHZBbITiDKUeqfvuWrR2Rg0V/rrIvifWyPE+dp
 WkRX3+QOXzGXPvJJ6xgEQ9kG+FPS05dCSlqSDgcZRs8Op+LWMag+SU3sn9b1QRR+VCC8
 ZoQmbHOcjyhXBWQv1bmBUI5gZHSxQ9JxnElDMSzQC1ZMk1Wcnt58EGHLw5fmP8gvEZWL
 guwK5KOoSmiBXoaTXulblOmGV5wN4+5208xs6+/AB+AyJfQbFgMlceyNQ93q+B4o/0uZ
 FoSqUexSeOGKe+Hau9i/MxIKVgSr8BkPp4bCXe3ac3XA+az/OWsIObqE1p3NvvG5r6pF
 QRjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798050704; x=1798655504;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p8acZd5YXyuoscI6zjhLK+3sPWIFgA2ttTrfgL0/w74=;
 b=QOyHeshcPXB798wyGanm3nczwgagF3mJdlRDV0VQ6zsh4bKarowc/+p0p9jAvnuRNL
 irqnhJHrefoczPOr0j5x0c1VdKdvXgRpUyCLxZu3tTo5gXJopXmxWVMjIz5DuVHJoW2r
 E4RncO1eHKtLrlaE2v+W/CBZfkW+58hOOwemGICSw8ZJ1v9pAdVoyISYRMPb8wvJ6Y8h
 LbP72l8X/HwBwGP3yfhjFQHSlH04Pc7YLYuIQwahjf8af1bZFaNOgtbEj/PdlVyi5FXV
 kfxOoqe0xRxU8N4O0YR26gBYg7DwsgT/kMiA5mt6An7J39WaZSFDAUJRkFojdL/1nSu2
 febA==
X-Forwarded-Encrypted: i=1;
 AL+hErEwF/xP5NGHOAY78knzF9OUAvTZdqXr50hHUOJeDKkEp9oWO/Pc6+eWEzcldwlmaQOxhOYZu/I=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHZyssJwuwYXNmMmKUcWgidm3JM1hfWwRURlgXbpIAMBLEM7lEb
 5iMC25I503I5o3pkAQWh1fsofBWE83uDPmc89nURLNWMmvLM9Br2t799XtSaID9q4oMTrGmg6+S
 hD6v1auy+ZAe5MsJGyqMwhWlHQJB2Y/szu2JktDCbyA==
X-Gm-Gg: AZFdTZfb/gYRVFsxukakDOwvMozvv0Wz/YV6MyMA2QDq+LqGkFbqZYZRNXVbRS7haK7
 7D9nPUxgnrrIVsDPry+XkzWrO7zznE6LpebVRNp3d89ob0tlmEyALMq9mtYusYr/2VK3WdUm0pf
 jKacWzQnLVTL2YAN+q3Mmju2Fa7w2JI5tLnZGPzDnXzoLfkQeLaTytvkSWFFp01I501YAAf/mIj
 rS9Cwxg0jDtr3kQO8L0R619aDY7ABNR43GX3WUCBayJ3JXaCyz0Ddrw51FQbrEVkpszVHZ64cJh
 hZN/mgAoOBFL5q6auzJZVfxiqy8gVoQBZqL4dvQnwjFoQrVv8rnBj2X9nlXz/9oTKnrdSwtYBSv
 gsQ3WtDmpnzeWfxGpSP7JKXfB23gw68I6O27twmVZdOloFQ1tACa+DdylgeJHw7MzZ5Yczi+t5+
 BHm6CDlWU/PQZD3Y0=
X-Received: by 2002:a17:907:3f9f:b0:c55:7123:77e3 with SMTP id
 a640c23a62f3a-c59ea80eb8amr471040066b.22.1798050703808; Wed, 23 Dec 2026
 10:31:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023-rk3576-load-addr-v2-0-d2a42a1e90df@flipper.net>
 <20261023-rk3576-load-addr-v2-3-d2a42a1e90df@flipper.net>
 <96b4a139-66b4-466a-ac82-cf6238b8a2a7@cherry.de>
In-Reply-To: <96b4a139-66b4-466a-ac82-cf6238b8a2a7@cherry.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 23 Dec 2026 22:31:33 +0400
X-Gm-Features: Aa3M54rfEzuCMLTvkEm8yqsWq0OcVNr7CfqizENPfc0hNgtKGJP7f_3_3eF89DA
Message-ID: <CAKTNdwERb5cvO0WY5wuaWnD3Q-L4z1je-0uapNmuOnGDOJFWrw@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] rockchip: Share one default env memory layout
 between common-stack SoCs
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Jonas Karlman <jonas@kwiboo.se>, Kever Yang <kever.yang@rock-chips.com>, 
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Coia Prant <coiaprant@gmail.com>, Chris Morgan <macromorgan@hotmail.com>,
 Frank Wunderlich <frank-w@public-files.de>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Andy Yan <andyshrk@163.com>, 
 Liangbin Lian <jjm2473@gmail.com>, Joseph Chen <chenjh@rock-chips.com>, 
 Tianling Shen <cnsztl@gmail.com>,
 Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>, 
 Chukun Pan <amadeus@jmu.edu.cn>, Klaus Goger <klaus.goger@cherry.de>, 
 Heiko Stuebner <heiko.stuebner@cherry.de>, Nick Xie <nick@khadas.com>, 
 Jiehui He <jiehui.he@foxmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Peter Robinson <pbrobinson@gmail.com>, Jagan Teki <jagan@amarulasolutions.com>,
 John Clark <inindev@gmail.com>, Deepak Das <deepakdas.linux@gmail.com>, 
 Alexandre Vicenzi <linux@alxd.me>, David Bauer <mail@david-bauer.net>, 
 Xiaobo Tian <peterwillcn@gmail.com>, Sebastian Kropatsch <seb-dev@mail.de>,
 Ilya Katsnelson <me@0upti.me>, 
 Niu Zhihong <zhihong@nzhnb.com>, Suniel Mahesh <sunil@amarulasolutions.com>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>,
 Tom Fitzhenry <tom@tom-fitzhenry.me.uk>, 
 Loic Devulder <ldevulder@suse.com>, Chen-Yu Tsai <wens@kernel.org>,
 Levin Du <djw@t-chip.com.cn>, 
 Fabio Estevam <festevam@nabladev.com>, Akash Gajjar <gajjar04akash@gmail.com>, 
 Maxim Moskalets <maximmosk4@gmail.com>, FUKAUMI Naoki <naoki@radxa.com>, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>,
 Banglang Huang <banglang.huang@foxmail.com>, 
 Eugen Hristev <ehristev@kernel.org>,
 "Matwey V. Kornilov" <matwey.kornilov@gmail.com>, 
 Jianfeng Liu <liujianfeng1994@gmail.com>, Lin Huang <hl@rock-chips.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>,
 Elon Zhang <zhangzj@rock-chips.com>, 
 Joshua Riek <jjriek@verizon.net>, Johan Jonker <jbx6244@gmail.com>,
 Torsten Duwe <duwe@lst.de>, Heiko Stuebner <heiko@sntech.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 23 Dec 2026 19:50:43 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

On Fri, Dec 11, 2026 at 9:41=E2=80=AFPM Quentin Schulz <quentin.schulz@cher=
ry.de> wrote:
>
> Hi Alexey,
>
> On 10/23/26 4:35 PM, Alexey Charkov wrote:
> > Each SoC with the common memory layout carries its own default load
> > addresses, in one of three variants. None of them suits every board:
> > the PX30/RK3308/RK3328/RK3506 one puts ramdisk_addr_r and
> > kernel_comp_addr_r in or beyond U-Boot proper relocated to the top of
> > 128 MiB of DRAM, all of them overlap the new SYS_LOAD_ADDR, and the
> > RK3288 one uses that very address as ramdisk_addr_r.
> >
> > Define a single layout in rockchip-common.h as offsets from the start o=
f
> > DRAM, and drop the per-SoC copies. Keep everything up to the ramdisk
> > below 96 MiB so that it fits boards with 128 MiB, and stack the windows
> > so that loadaddr overlaps none of them:
> >
> >    0x00200000  scriptaddr, pxefile_addr_r, fdt_addr_r, fdtoverlay_addr_=
r
> >    0x00600000  kernel_addr_r
> >    0x04000000  loadaddr
> >    0x05000000  ramdisk_addr_r
> >    0x0b000000  kernel_comp_addr_r
>
> nitpick: mention kernel_comp_addr_r doesn't apply to ARM
>
> This is above 128MiB, but boards with that little amount of RAM are
> usually Aarch32/ARM, so compressed kernels are self-decompressing and
> this won't be used.
>
> >
> > This trades some headroom on larger boards: the kernel gets 58 MiB, or
> > 74 MiB with bootstd, which never uses loadaddr, instead of 128 MiB, and
> > the ramdisk 96 MiB instead of everything up to the end of DRAM. A 32-bi=
t
> > zImage, loaded below 32 MiB, also relocates itself before decompressing=
.
> >
>
> I'm not too concerned about the size limitation for the kernel, as I've
> never seen a kernel that big. Ramdisk is another topic though, although
> I think we don't need to decompress it for the kernel.
>
> question: should we swap kernel_comp_addr_r and ramdisk_addr_r for Aarch6=
4?
>
> I think this would allow us to have an unlimited size for the ramdisk?
> On Aarch32, we don't need kernel_comp_addr_r as the kernel is
> self-decompressing. So we can move ramdisk_addr_r back to 0x0500.0000
> like in the above. This would mean a different layout for Aarch32 and
> Aarch64, not sure if it is worth it? All this because of RK3506 and its
> stupidly little amount of RAM :)
>
> > Require a layout from every SoC header including rockchip-common.h, so
> > that a board disabling ROCKCHIP_COMMON_STACK_ADDR fails to build rather
> > than coming up without load addresses.
> >
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
> > ---
> [...]
> > diff --git a/include/configs/rockchip-common.h b/include/configs/rockch=
ip-common.h
> > index d5550a46575a..ed2a026bcefb 100644
> > --- a/include/configs/rockchip-common.h
> > +++ b/include/configs/rockchip-common.h
> > @@ -30,6 +30,40 @@
> >       "name=3Dboot,size=3D112M,bootable,uuid=3D${uuid_gpt_boot};" \
> >       "name=3Drootfs,size=3D-,uuid=3D"ROOT_UUID
> >
> > +#ifdef CONFIG_ROCKCHIP_COMMON_STACK_ADDR
> > +/*
> > + * Default load addresses as offsets from the start of DRAM, the same =
on
> > + * every SoC with the common memory layout. Everything up to the ramdi=
sk
> > + * fits below U-Boot proper relocated to the top of 128 MiB of DRAM, a=
nd
> > + * loadaddr (SYS_LOAD_ADDR) sits just above SPL's own stack, heap and =
BSS.
> > + * Offsets are pasted after the DRAM base nibble, so they must stay be=
low
> > + * 0x10000000.
> > + */
> > +#if CONFIG_SPL_TEXT_BASE =3D=3D 0x60000000
> > +#define ROCKCHIP_DRAM_HI     "0x6"
> > +#elif CONFIG_SPL_TEXT_BASE =3D=3D 0x40000000
> > +#define ROCKCHIP_DRAM_HI     "0x4"
> > +#else
> > +#define ROCKCHIP_DRAM_HI     "0x0"
> > +#endif
> > +
>
> issue: do not provide a default
>
> Check for exactly 0x00000000 as we don't know what future SoCs will use
> as DRAM base address (e.g. RK3576 is the first one at 0x400.0000 so we
> could have missed if if we didn't have the proper check). If it isn't
> any of the above:
>
> #error "Unsupported CONFIG_SPL_TEXT_BASE, couldn't find appropriate
> ROCKCHIP_DRAM_HI"
>
> or something like that?
>
> thought: quite ugly way to deal with offsets
>
> I thought of using __stringify on CONFIG_SPL_TEXT_BASE + offset instead,
> which would be more readable, but that doesn't work as the preprocessor
> doesn't do maths outside of #if conditions :( Nothing better to suggest
> right now as we're very limited with what we can do to generate a string
> at build time, so I guess this'll do.

Ack on all of the above, implemented in v3, thank you!

> > +#define ENV_MEM_LAYOUT_SETTINGS \
> > +     "scriptaddr=3D"           ROCKCHIP_DRAM_HI "0200000\0" \
> > +     "script_offset_f=3D0xffe000\0" \
> > +     "script_size_f=3D0x2000\0" \
> > +     "pxefile_addr_r=3D"       ROCKCHIP_DRAM_HI "0300000\0" \
> > +     "fdt_addr_r=3D"           ROCKCHIP_DRAM_HI "0400000\0" \
> > +     "fdtoverlay_addr_r=3D"    ROCKCHIP_DRAM_HI "0500000\0" \
> > +     "kernel_addr_r=3D"        ROCKCHIP_DRAM_HI "0600000\0" \
> > +     "ramdisk_addr_r=3D"       ROCKCHIP_DRAM_HI "5000000\0" \
> > +     "kernel_comp_addr_r=3D"   ROCKCHIP_DRAM_HI "b000000\0" \
> > +     "kernel_comp_size=3D0x2000000\0"
>
> question: are we sure we want that little?
>
> 0x2000000 is 32MiB uncompressed, I wager most distro kernels are above
> that? Of the Aarch64 SoCs above, only RK3308, RK3328 and PX30 have it at
> 0x2000000, otherwise it's 0x8000000, which is 128MiB. Any reason for not
> going with that? (or at the very least, 64MiB, or maybe 96MiB).

It is in fact 32MiB compressed, not uncompressed. Even with LZ4 that
would give ~64MiB for an uncompressed image, while gzip and the likes
compress even more, so the real limit will come from
$loadaddr-$kernel_addr_r (or $ramdisk_addr_r-$kernel_addr_r with
bootstd). "Ought to be enough for anybody" (c)

Best regards,
Alexey
