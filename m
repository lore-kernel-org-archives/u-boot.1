Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4C9606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UVJv349l;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pfZikvee
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B274807E1;
	Tue, 29 Dec 2026 20:17:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z_JkPbr0ZIAE; Tue, 29 Dec 2026 20:17:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 67A54807EF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575434;
	b=iofCYBfaMGE7LPzAuA38PGj15y7QjBq7QWfbiy8vXRJ3D4RigDuPL/14+Pz2Xa425XDD
	 M+OlgVRvuiKzxgUtiD+v4okOatY0RWQETioCP0JOQomLjzL+fekfbMoV6ZoAWHLFbwnqd
	 Ni3+N/HmOjIIfGHtOcq+CA1u0E2ikAUcqXmM1tlE3RcWvLzQ0QrcmB0olhX1a7GaDkVF+
	 OGS/ofTQtDIaUc0eetS4hhXyyf3CroS/eSi0fAhztEnYt+25jXWNNDDGgs2LXYXHL5+zH
	 7k72q8Z42Gpcs60hsqUhVwqzuKslNSVonBLhSYqgeGhDy5a4z2bh64/u3hr2j+Xo7mA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575434;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XeVW5ej6zCZYMB/nx4nVdHM/0Omo0BGjd+ADxL/F/8w=;
	b=jEWDB1haBQ5fuy/d7dpRRnl+U+TbuUyVDT39kb+SinFrZMMNODMQh8WZi+ei0vwKsxbL
	 JTuorJeHhCFoQqBH6hfHFjgxXMWPzf6D1sFMzs5F/zgzV/gUkdQPTpUITUCPADcgEOv4R
	 LZpggAGyj14nSKD3uDXFriUfZaUehVf39KWYncyk7MynhhCE3kbJp4TFVmlYM+rAxEOHt
	 39uwesL5kak8AHr0wVFq/e4lIxBNewzGnFT+Jo2RrqQ1BT4WDVK+eKEofZdIZXjG/tDjn
	 n1XEetSxreoTtcJNErZYg8nhyEQFIt2aczlu/LGfmgKhjIxj6d5v5gycpxPm5Tn1ZnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pfZikvee;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575434;
	bh=XeVW5ej6zCZYMB/nx4nVdHM/0Omo0BGjd+ADxL/F/8w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UVJv349lU24aXCGZ6B8XhL5zwvch6JcUf0e1W23x2JpBAepEZoOA5zTrWtkrQxBF6
	 5SHT6c5toDmh7Oi0dQ6T01QlHag3nbPjATHfgsYl5QI6XUFd5EAZSCgY0NTz4Op+WJ
	 JfvrlyUV7KGDU4J/DHixPZK1b6jPfVr0Zn2THsEt0tY1jqh4i1GmQhu2s9z1J0qj+l
	 sK2EyqZSpVnFEMtiwXkIi+j0RCeDwdIDFIkkeb0efr6nrYPUdRNTEVPiA3YH9kGqta
	 iswME9oo0JClPP0v3orAaPF/2UY1oPDk2ZgzwSpgjbfPjTg4X0lEhm9lhOuJcLxU+X
	 v33fYZSHOQw1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 67A54807EF;
	Tue, 29 Dec 2026 20:17:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 16C6A296
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:17:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 08768807EF
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:17:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e9Myonre5v8W for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:17:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 00FAD807E1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12e; helo=mail-yx1-xb12e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=pfZikvee
Received: from mail-yx1-xb12e.google.com (mail-yx1-xb12e.google.com
 [IPv6:2607:f8b0:4864:20::b12e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 00FAD807E1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:17:11 +0000 (UTC)
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-68264140deeso1808351d50.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575430; x=1799180230;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XeVW5ej6zCZYMB/nx4nVdHM/0Omo0BGjd+ADxL/F/8w=;
 b=pfZikveeBKQMMsc7NF816XfBmRzdTZym9+XI8JIjyzgNidy/7Qm1pN5Z7H/m/++rdG
 Ltntqwew7FkjZz35/YoV+bpW98t/9A1TcXOWO5mOH2HVKCPFXuBSRYH6lW7PlSxRsRnK
 uXwWjctndosrobpw1wmyWv8yDwxNJiv/vBYeA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575430; x=1799180230;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XeVW5ej6zCZYMB/nx4nVdHM/0Omo0BGjd+ADxL/F/8w=;
 b=IApCRl3Jc0VLu53GwJK9KnCsdmvqIsq87Hz9sX2hVUNNvhVoFouVGLaaIesx2trn5y
 2r/xfUHHcL+G3ySnY+JRxHeUdJ+lbcUd9biUDbMUlgJUdox8yXqnGYdr8CHCg+huHgDu
 NikyLRRT56gjoUKHos6JVtFzX0AwJaVhyOwNugMtE1F+HnZOvEYbEx4dOu8tHfyfr6Hh
 2nPmDCeHMnmSLBwUt7pn3dqQDGL4Rl3NfjfWEoHqcW0sEXGvIGA6KW7pb2yvj7LrPhYe
 na9Dofj8G/VnsaLB11Qpowh3/VSXZOQdhvPHkulNxUWwF4RvCIcOTg8jSe05jP3Pfl9x
 OgLQ==
X-Gm-Message-State: AB4q+uHhukLTWDIaIEtgV8drRKHagjvP3Az9RuWgnALprYk/uikdNGiy
 obliD2NXe9HlnLYi+WR46P/XfIhzRvxifFGkzMvSj4U5oTc6xsyxEQKFXswOGnSQLAe6+jdoHj5
 rz9u+NtpdX86Tp5PvNjD5HcUTBrLcPklTEhza5f1C4A==
X-Gm-Gg: AZFdTZf7AruU7oo2grt+dmP55x8TME6alcW50Gb+cdtS5490p2Sd++RbXnRrb75W5Ya
 gWpPQsz991xSmdEzhY73wzOAWKMnsaq8llm0DkrxheevmYA3tfInUcy+Iz+aF3X99hUdZ/IfmAQ
 8alWj3ENzL7Zh9yQjx+k9l+hAom0hBS7FlPXZ/o9aGadBgQJFYKMiwgmR9OOXOCif0izgwbToGE
 Z269qI9NYwlycHhSJ694kb1810iG74U6MdCykblB+6e4/BKh4alsYzuWEnxOZmI3Ire552rSVMG
 IvJK/f1/Qta7CJf4gUqebAVDrSvn3J9lAB9tQ57zKBR+Sc08GG36EwQsVk9EWdYRhy2C+qKbpWQ
 iEyu/OGB0/m6klDPg7ooy8IszRJN5YHfkTMbO046nTQ0WNczbFGusTvQB9BHsSDU/kHWlKsAuPC
 igsVAplUddKCEehlA0s0c0jgFtXtGLOjf5
X-Received: by 2002:a05:690e:d82:b0:682:62bd:789a with SMTP id
 956f58d0204a3-68262bd7ab9mr2269332d50.53.1798575430485; Tue, 29 Dec 2026
 12:17:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-2-dario.binacchi@amarulasolutions.com>
 <CAOMZO5B6Nm5kA6f1+M=N_AMgbG3RvsvKFLPx3+YV+scRnpyLpA@mail.gmail.com>
In-Reply-To: <CAOMZO5B6Nm5kA6f1+M=N_AMgbG3RvsvKFLPx3+YV+scRnpyLpA@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Tue, 29 Dec 2026 21:16:59 +0100
X-Gm-Features: Aa3M54qmFHjEiYXOze7pLtpm-YJ2_lVhJJOsmUOQm30vk6od3OJO6KPLHqoCXCY
Message-ID: <CABGWkvopsJgb7-CYsMK2zVp_Jioc8fOJKzOHkNRinEJuayrnxg@mail.gmail.com>
Subject: Re: [PATCH v4 1/6] clk: ccf: enable the critical clocks when they are
 registered
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, 
 Brian Ruley <brian.ruley@gehealthcare.com>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Mon, Dec 28, 2026 at 7:18=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> Hi Dario,
>
> On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
> >
> > CLK_IS_CRITICAL only prevents clk_disable() from gating a clock. Since
> > nobody enables a critical clock, its parents don't account for it, and
> > a parent shared with other clocks is disabled as soon as its last
> > non-critical user goes away, e.g. on reparenting. On the i.MX8MN this
> > turns SYS_PLL2 off while the display clocks are set up, and the system
> > hangs.
> >
> > Enable the critical clocks as soon as they get an ID, as Linux does at
> > registration, so that their whole parent chain is accounted for.
> >
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> This makes sense, but I am concerned about enabling critical clocks
> from clk_dm() and dev_clk_dm(), which previously only assigned clock
> IDs.
>
> Is the complete parent clock hierarchy guaranteed to be registered
> at this point for all CCF users?

A clock is bound to its parent when it is registered, so the drivers
already register the parents first. If one is missing, clk_register()
reports it and the enable stops at that clock.

>
> Also, can these helpers be called more than once for the same clock,
> potentially increasing its enable count multiple times?
>

No driver does it, I checked all the callers.

> Given that this changes the behavior of all CCF users, could you
> please add a sandbox test that verifies that the parents of a
> critical clock remain enabled?

Added in v5.

>
> Which boards have been tested with this change?

BSH SMM S2 PRO (i.MX8MN) and Engicam i.Core MX8M Plus FE C.TOUCH 2.0
(i.MX8MP). The branch used for the latter is at
https://github.com/passgat/u-boot/tree/imx8mp-icore-fe-ctouch2-display

Thanks and regards,
Dario

>
> Thanks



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
