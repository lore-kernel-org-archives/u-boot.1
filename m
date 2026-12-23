Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F17606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 19:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cD7MeNHi;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Ddg/KpTX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 61AB281064;
	Wed, 23 Dec 2026 19:50:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C5UTNvGm2jbF; Wed, 23 Dec 2026 19:50:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6D31C80FBA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798055446;
	b=ZNwUztNXAHYDjkmbetw1gbD54BRnDtU7Quxa8YV/t87jGKztBGRsYJ+8/Ls0NUdy7H8q
	 bkHkT6D41Lr0tShoASCtIbNOY/hgm/n4+AUypb9NBDxyXSeVcsxnxDlxspZXYzmFcvTmC
	 B6pTEhZ26QpRiVaT4nGCzxeQV8a166P/elxx0ls7CDhwl8B2zQ3n0sXuYiw7KwvHhbEoq
	 LOKP/yrIpb7JH3s4O64TF8kQ3aRVEicsjh7AMj5l0Z0o3iDewCwjF3u09qfebtThIp1t3
	 +e1YFGfkuWZ3BKv7RqfLTJAOsbFWbGuAgOED9rUNBP5taqq586YuRUTAxC3XNIvlrBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798055446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ScMI3LPUotFWgbPGgvl1vx4El/fgXzfGs89En9hpOq8=;
	b=quYim7s17fgrhGiiU5F6TJNdpOX3nFT2PxIFa+qketPtElS6wKqS61THIEW1iv82cLEU
	 mo4u57kV6wlOLy2eRUwLISlDzW0oHTLqmj0rPq6FQF1CA/Yz+E3trGvrKCl04pMKpe3RW
	 DWFIBmXUbuYcnhuKKZ7wr2yEJQ2xVqauA3edzbiRtGOTCwHePOWeAon2V/AMnDU/5JqrP
	 zXdaKsqQ0J57wMtJZF6jHEgTLR8QQv5udedekldEubjVXFBKjhwWV5NL90xVhmAvlqnER
	 F0mM98cyTeXOWAVw/g6iF7ibcje+Sth+t7XloCMcqTQ02zvyiDb1xhn+mboHyf0K3ow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798055446;
	bh=ScMI3LPUotFWgbPGgvl1vx4El/fgXzfGs89En9hpOq8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cD7MeNHi6aomAiQMeN/ZHcczm291w9rlqvK6fahfGzdRSlN+POnQ9rOIOXiLSiAlO
	 3W187hVANMgI1INFGEBxMcTQhiavFXCTaCrmTv/HcAy63n/ojXGwmQz+NaZgr7oyhY
	 h0ZUo/dsGoOAAz+lww3kAUm+CWMxlsxyx6jzJXFSX5ziT4aGnCB2J3Qi8xPPxKT7b5
	 O9qMDuQ3MoDSdrNc7ugV3p7UF/sFl9WE1PhZhuIeWDwPHUeaIknGxsyv4gOFz5IeI3
	 /aNI8bIQo0yN8zPqeh17sbrIiB9Pe/xbuA6ZQ6mwSSMYO2tQQ6LQdp179Am72cv3ud
	 3t+67yjvlqgDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D31C80FBA;
	Wed, 23 Dec 2026 19:50:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 35BC32A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:24:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26DC540B55
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:24:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vfZL9Dlukgfu for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 18:23:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E8E2E40B2A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=Ddg/KpTX
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E8E2E40B2A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:23:58 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so346852866b.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798050237; x=1798655037;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ScMI3LPUotFWgbPGgvl1vx4El/fgXzfGs89En9hpOq8=;
 b=Ddg/KpTXlycHNH40W3evlE5LMNqZvOYBQKaLX2DI1uzUgFSssCJyi2aq0LfWb6PlFt
 xLv8o1gfLYlTCQNSlm3bykqGqh1H9tf9of7I0tnwe4X/Kd7/zHtsW1mTorCWeTcKjIsI
 yDaNSiuuGYbh7UiiNrswf3HBNgmkAfodSWayM942cMAPJByOvdoxnTIKS9Kvh2DHcONi
 0FtzfOL5KikkOr1FtssZyLC/oSbimZReKbX4cWZUFBSW5fuhfHswdaf6e5WOoMSEVndg
 aba7g2na54tIa8UT6zelnfnZqbuTATFR+r+TD/1DWi+vc3e9EDmLregBF71R3uOW9HqW
 rJ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798050237; x=1798655037;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ScMI3LPUotFWgbPGgvl1vx4El/fgXzfGs89En9hpOq8=;
 b=o0Xh/fofJUTwRj9y3WECuES1lS2dFY9E9xhmHmG/pOKMLqEhcoK4B/MChiMO1/+1fH
 9oRCtuSuZfXfaR0QvWqBZZAo0J4swa0hkE/YOxenxQxZEThI/wxwbExuuN1xFZc0kvrk
 6KwAQFc4OcSE5nWQ64WpmBW8G6+k7FdzeWnlWq6/14HYaDmNjF6fhV4zMr21ecowqwtJ
 yFYUaWFnyGhfC9QCpzrQg4STy/l5w1lI28eOF2yeqFx0j9N1eKnZOvIP4QZdePH8xcJg
 yVQN0cFJHdsosGru7N9SHMYGKD8bglTfN3aZWwrqiKfbSaCfPhC4yEE/4rILtp1sPezi
 MVmA==
X-Forwarded-Encrypted: i=1;
 AL+hErHqCsVihXkdAeyc6u7uGxstuM3EdD50WTdof1En2YgZaIQKQ+0tnENRMvTNq/C5qKeIdprdUUg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHoaooGdsAS9wZPaPxi5bUyunYnoLL3k2bORBvmB4J4UujPi4yX
 rrO0+iW9LYls+P+NehmIN2zc2r1Gx0gmHOvy2GAkwpPhO8UOgyWuwYRPxdQ1poCA4BFmrIEHm1m
 J0DUKGlVGH8G8WREZnBTIvHFamQKT7ijfgcp204Cv1A==
X-Gm-Gg: AZFdTZfLi5n2GeCo0+bNbYXt/48FSQsx5/Jsm47xH3vAmhzVusbwHywLSTPaWFq4pio
 LbuaHZWxSFlEvhgAChwwjIiE9nyXo1hkHsWAtO5VgOu/09ZnSRuXo+El9vVEgeRB+otix3EiRmZ
 8d4p9mlEcNlZiPsSp+l0VhUJnkp0ARsB24DmWZBszUjXtof9m/eXtLzWfdFVDUdFOMoly2DC+cr
 UpUJwYsBd8dS3xp8Zm7teKzaZIv+YNp+U5PQZJ/Hy+CiLmFoIzp8GNFXGFaY8aRrXDRAWkdwLMY
 PG725Nar6/D1c6OZadbCk+tZ3K5RF4M8ZOIQSyID+1gwQmbdJjcQLt8NDOU0f8JPEZAHF2WB3pd
 7/ZdDziSu1u4r8pPkB+9w7g02CHlyT/dWEFcanZdNcx7lcHTYfPffpaRXbx5uFD+jjx9kbu+pjF
 AZJf8njCV9wgFZPMyU
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id
 a640c23a62f3a-c59ea82dbb0mr512398966b.45.1798050236607; Wed, 23 Dec 2026
 10:23:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023-rk3576-load-addr-v2-0-d2a42a1e90df@flipper.net>
 <cc9d7e17-1ed4-4b3e-b40d-7ab7f7a7aa57@cherry.de>
In-Reply-To: <cc9d7e17-1ed4-4b3e-b40d-7ab7f7a7aa57@cherry.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 23 Dec 2026 22:23:44 +0400
X-Gm-Features: Aa3M54rS7SjHs9Uv9h-QCpzRxp8k1Bc_OINRgzAPiwpcsLiEwAnGTMejmLiwQDs
Message-ID: <CAKTNdwHFRC9b3ijwdGM+b3gLyhJV71nk-M_4J8pmRsHD3gmQgw@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] rockchip: Use one memory layout for the default
 load addresses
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

Thanks a lot for the feedback here and at each of the patches
individually - it all makes sense, and I've tried to incorporate it in
v3.

On Fri, Dec 11, 2026 at 8:50=E2=80=AFPM Quentin Schulz <quentin.schulz@cher=
ry.de> wrote:
>
> Hi Alexey,
>
> On 10/23/26 4:35 PM, Alexey Charkov wrote:
> > v1 moved SYS_LOAD_ADDR on RK3576 only. As Jonas pointed out, the other
> > SoCs using ROCKCHIP_COMMON_STACK_ADDR share the same DRAM layout, so th=
is
> > version gives all of them a common SYS_LOAD_ADDR default, and applies t=
he
> > same treatment to the default environment, which so far came in three
> > different variants.
> >
> > The resulting layout, as offsets from the start of DRAM:
> >
> >    0x00000000  SPL, then TF-A from 0x40000 (first 2 MiB reserved)
> >    0x00200000  SPL: RAM boot FIT (SPL_LOAD_FIT_ADDRESS)
> >                U-Boot: scriptaddr, pxefile_addr_r, fdt_addr_r,
> >                        fdtoverlay_addr_r
> >    0x00600000  U-Boot: kernel_addr_r
> >    0x00800000  SPL: U-Boot proper (TEXT_BASE)
> >    0x03b00000  SPL: stack, heap and BSS, up to 0x03f88000
>
> Where did you get 0x03b0.0000 from?
>
> For me, SPL_STACK_R_ADDR is at 0x03e0.0000 and it's preceded by
> 0x0020.0000 of SPL_STACK_R_MALLOC_SIMPLE_LEN, which means 0x03c0.0000
> here and not 0x03b0.0000. What did I miss?

Nothing, but the stack grows downward from the start of the heap
(a.k.a. simple malloc arena) :) Give it 1MiB for a round number, and
that puts us at 0x03b0.0000.

> >    0x04000000  SYS_LOAD_ADDR (SPL staging buffer, U-Boot loadaddr)
> >    0x05000000  U-Boot: ramdisk_addr_r
> >    0x0b000000  U-Boot: kernel_comp_addr_r
> >
> > SPL stages the data of a GZIP or LZMA compressed FIT image at
> > SYS_LOAD_ADDR before unpacking it. On PX30, RK3328 and RK3399 the old
> > 0x800800 has sat inside U-Boot proper since TEXT_BASE moved to 8 MiB, s=
o
> > enabling SPL_GZIP or SPL_LZMA there makes SPL unpack U-Boot over its ow=
n
> > input. Elsewhere, the old values cap a RAM boot FIT at 6-10 MiB. 64 MiB
> > is the first round address above SPL's own memory, which already caps a
> > RAM boot FIT at some 57 MiB, and still leaves room to stage into on RK3=
506
> > boards with 128 MiB of DRAM.
> >
>
> Thank you very much for taking the time to write this down and explain
> where you got the addresses from, I learned a lot from it and will
> likely go back to it regularly :)
>
> > The environment layout keeps everything up to the ramdisk below U-Boot
> > proper relocated to the top of 128 MiB of DRAM, and keeps loadaddr out =
of
> > the windows the other addresses need. On larger boards that trades some
> > headroom: 74 MiB for the kernel in bootstd flows, which never use
> > loadaddr, and 96 MiB for the ramdisk, where most SoCs had 128 MiB and
> > unlimited respectively. As far as I can tell, this is the only way to
> > make the layout uniform across every board with the common memory
> > layout, the small RK3506 ones included. I'd like to follow up with an R=
FC
> > series that sizes the load windows at runtime from the available DRAM,
> > so that boards with more memory can again afford larger images.
>
> That seems interesting, eager to see how this will look like.

I've just found out from reading Jonas' patches that RK3506 can even
come with 64 MiB instead of 128 MiB (ouch). That doesn't seem possible
to accommodate with any sensible common fixed layout, so the dynamic
one (at least for the environment part) might become even more
relevant.

Best regards,
Alexey
