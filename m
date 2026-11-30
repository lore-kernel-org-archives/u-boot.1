Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2C2606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 18:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zTfhGm+h;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FYVVg9W
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3090960721;
	Mon, 30 Nov 2026 18:07:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OpaJpfdnrCuS; Mon, 30 Nov 2026 18:07:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 88E886076C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796062020;
	b=bLu/sxUz9cgqttpOgP1h4H5U7YIP1k6mDoBecLB9azQADgsZoVeX5QVxr0OOa1z6tBR+
	 xiCmKT1H0J5FLcAMDCEXl6loJJekxw8aBIz1TBuJ4jZSdbxveldbI3WnxbNOwEASR5V4D
	 giCgHl7FUlbkwzDzcc6RyLBQveDM3znGrl8XW5wq/Il+4yWOv5ZyCx7DK8t2uVnj7ymvQ
	 CHDThYAFrY+z1HPBXtnvRQ4HpCmoSgU1nT+AEzA+mmCcSrzzAIqH1ZlzPbXqhhbfTHlhJ
	 FdZ00/G+rvKGrXJWMxA0tB1rLh5HCPnBT0Nmj8h+7MRks7etWDsf442MIDFDyHVv0dA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796062020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=huZPGLSy0vSEMHgQuVEh+iFcy92LEnnVorj6Ze1MIJw=;
	b=CJAuvaeQgIPv0y2ixlH7igIy9a+x3zI6BqpKm0XDvoEPcNp9YASAPemNT8Ecb8WOIOog
	 L361nk6rMCHJKboTLezUUBfAgU3eWl4XR7rawDO3nDeDx8OtWPbK9wutJ/2rrmvPrcf9/
	 oauL1r1s6DpvActRAmbGqm5e6Ncr4srqlDhkEf9I5sEtDt14/ZwTHqIrrdfp8qozK2fpd
	 2xpRp6EtY6ZlT+EbQpl4aXy//VR24uvdVCfnKLChL4VqWnzP9AId7j+AP1Agv1+66jrZC
	 hgMSMGGvTLIq8VVZajWSD36E6+s0Mq1hR3JqsmA95EMBdmt+XeOshpkGeWj1vQeuz+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FYVVg9W;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796062020;
	bh=huZPGLSy0vSEMHgQuVEh+iFcy92LEnnVorj6Ze1MIJw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zTfhGm+hYEMviwvByX4HrMtov53a50IV6/LHqHpMJ+RKvTRXgb9XKB1bcaNnVjLwO
	 C8OB+pIOh7lYiRx0GRg3CfmfJKVBTEoAGpshCAc3B3Js5hILPNlypcHfb0ny+UjvCu
	 f1RYQH6ndr0YNC0xhcFUYRp97ihVFWj/21hB4MtOopu2Aq4XY6BOOkD7ULNQsTmxUd
	 cxVuDNtT3+VOcoDf16yVnEPZkY28uD9vp46sAJ6DvOJ2I059/n+pdB61S623Ki/uZ1
	 OefV6xOYVOys8hJ3fEiF0kpS2HjPsqRa/hnld8T5KkTni3R1KwW4tcq1mdW2YHOD2B
	 uNotgvaJ+yQoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88E886076C;
	Mon, 30 Nov 2026 18:07:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F79F325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:06:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6CC9B6076C
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:06:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ob1PVfc97Ys6 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 18:06:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CE9AA60721
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::102e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com;
 envelope-from=nathbappai@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0FYVVg9W
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CE9AA60721
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:06:58 +0000 (UTC)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso5253812a91.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796062018; x=1796666818;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=huZPGLSy0vSEMHgQuVEh+iFcy92LEnnVorj6Ze1MIJw=;
 b=0FYVVg9WQEWjKAkCv4vMQ0zhkfsf/th1TntHC8qsb+mXypztaInrkr+o0q/UeHFYKw
 5o1WjoDbq/+LsG0xhZiymVr5TiVqVmTceQvtVVMjlNUaUtgPGvPQLhcmr0+OZ72Ggx+8
 2lAxPjp15iYnuxjABgoOLFyJgjxW187aBlseCrJ0h1Al/qjuO3ORUHJ+dkcOGv/RnhFv
 6qnZj3XNLd6DDqxtS9McVNtCDx1Xr6RQ/ehSfWKfvAW0kcB+g5muviGJRMQ3CfqS1V6t
 BMSA3/5IFFzskcgnuAFZHXYSqLs/GWHy/x090Gdy4/94PQLTo9HpuHSehSmfUuDwmps+
 uwIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796062018; x=1796666818;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=huZPGLSy0vSEMHgQuVEh+iFcy92LEnnVorj6Ze1MIJw=;
 b=FXM0h6sLry/nqb7vEDUEVViM091x7tqdn0w7EsUpA0byALObU2ue3+yH8sj8wLJ8h+
 DqVJEZsEPC1cMeoxRJpi5vyZEcLu1qiAzkWfyddtjnjHeQlhFc2oDEUoPIjP2mlqhwXY
 PARCD9MtQxaH9MQOtdh1GLo0ejEH46S47AGpmBA+1qOsC/XF0lSEdtSDfDiH2LysuNrB
 Tf5G64nUXVs+2zYQF+D4NObY2lBk07ZQhYQIhKHzL3F8vuJTEuucuznaL5FF+C6eYEZr
 JcxrWPemFK3uEz2OkUtED0QcMP750jo9mO+0TAjVzrnl1SsjSPlEz89YSYJshuOA9g6N
 S8Hg==
X-Gm-Message-State: APuU4Z8JXqB9+4i9SpEDtFX/3Sc92YZc7x1r3p5sgBZYij2DmqdmH8MU
 /Y+2doWMYAtbdoOGdnEdmlPlbFruSqcRi8rRmnBNR/bDUxacgfeGHzuCqgLL81B4jaolflLzjVE
 pDTN23nHZsHYpAG8WvY+ZjTEH4bZf43k=
X-Gm-Gg: AZFdTZfQXCbIXKgZXJbKoylfhAgCdJtcxoRrVZx41K3Gu/UpR/PDf37tYWtOWNFb7it
 mH1wo/2MNqbdYT7JG2YdWzFCvWw43IOSRtrsH6bw6YDdReuS1MlYxZ/e5CBu9HgHTY81OEVKtg1
 r5ov2mq2E8lTV25XLRt65ElU/xLoV28bZVCdX2zrH5OD5/GKfzu0Stgoch34vK1iapYHMZHdCSC
 Pkaus4HyUxtPGG/pZMGHJEbNzJgR9114yf0FTMGLwOXKd8mT+gnCYUHVW0+94ez7o7lQfKhOqJD
 74IglkDNHELQrN8sj8MG/hE1sptW9FuoFTow1bme0kBygRAkarBcH1q68AxhbiPKsWfL+1w9jd9
 +WDVG/9PQUYXw/odbGz8Nc55q7kEwhpmk7Owwc7OKN1ZqSZhWxIoPbAlNhUs=
X-Received: by 2002:a17:90b:3d92:b0:3b1:2237:3c93 with SMTP id
 98e67ed59e1d1-3b41c8de8d7mr30459219a91.18.1796062017511; Mon, 30 Nov 2026
 10:06:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CALK-3m+C2d93zkDZmv6cMKKRmtusmFv5rS_E4x-=RJB1u7XrXg@mail.gmail.com>
 <CAC_iWjJov1Xtntiazygt6OcQ3nnzamDgMpKG4b70=7UmKKZgWQ@mail.gmail.com>
 <CALK-3mJzyvT1Mk0Wc2wCfQ4-74Byipssoo73609BKEvP0m7B1w@mail.gmail.com>
 <CAC_iWj+wLOzB-BXv+FDptX81nkRyJq9zhrhvKQTZhorwF+yOiQ@mail.gmail.com>
In-Reply-To: <CAC_iWj+wLOzB-BXv+FDptX81nkRyJq9zhrhvKQTZhorwF+yOiQ@mail.gmail.com>
From: Biswapriyo Nath <nathbappai@gmail.com>
Date: Mon, 30 Nov 2026 23:36:20 +0530
X-Gm-Features: Aa3M54pnoQU2sJWrFgiULblS8vVJvztpy-oFfF2N0adUrHw6M-lUdQDR94NNGUI
Message-ID: <CALK-3mK-6fJDcxeb=25v_5vmHXjizfEVoY6NBMjA3FZhRw4Bqw@mail.gmail.com>
Subject: Re: EFI runtime services fail in Qualcomm SM6125 SoC
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 sumit.garg@kernel.org, xypron.glpk@gmx.de, trini@konsulko.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:24=E2=80=AFPM Ilias Apalodimas
<ilias.apalodimas@linaro.org> wrote:
>
> So the kernel faults when trying to access 0x13fda50a0. That address
> exists in the u-boot memory map marked as 'RT' but lost its executable
> flag by the time the kernel prints it (marked as
> 0x00013fc00000-0x00013fffffff WB and reserved). Is there any board
> specific code changing the memory permissions?

Thank you very much for the hint. That memory address was marked as
reserved memory in sm6125.dtsi file. The issue is fixed after removing
it from u-boot and Linux both. The qseecom_ta_mem node is probably
wrong and should be removed. I'll discuss with other developers about
it. I apologize for the noise. The issue is not related to u-boot
directly.

Regards <3
