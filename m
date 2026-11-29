Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BD2606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z5KJCVIk;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Pt0EqCqb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CBDB80C76;
	Mon, 30 Nov 2026 07:17:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CXx2d427Ltxs; Mon, 30 Nov 2026 07:17:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 366FB80C6F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023076;
	b=Vpbc0833+zbGkCOSHKtwDV3aBt3/GG5SKqhmW5BOvmeY6RIE5jO5Y1kkw4++/AZBJo/c
	 sc/2z8rdm6bUPJzDItpyeEpzI9vkonyVQKd1cgzfrR2BWyCL4K5/iTmN2TYQQAImmoMGd
	 4b9zMFQiKG5mxAQ5ObpFY1yzkEQvgPLh5VF3TiHAVKjRjJPFc2p5J8YpkaErv4bnSXymM
	 5jJ0Ihv6gRp3q1VSIsLBm1U6hy62Y8b3pjE8wyWHcY9sqZbeA1Wwp0ofYRBAxQkC17LXB
	 qfsKKCjR0mMFLjaWYX8qUD6zUQ61FmgLOrci8G3b+HSo4EB/jOC4oAyM8cZhJvYjdlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=74wm0VD8sMOy//36+2JlUmblxLDMAtrvQZsS8zHYPCc=;
	b=ioZ1/BoGUQxmWUcEb79Ogq/DPfPTQRb+Sj8GXWUuJ7+IsgBfIJftDY1nqiG10wZuyILZ
	 EUmRGtfck0Wpu7FgyvAQEZWpwJliw8GOk5Bkof15rcyicYZZpU6F9Llo4FDJfZeM+Hfur
	 QHysOv2o8ODEO9iKfeteeCY9F+RQPTcNGeThoESiTf6fW94CmmTnnlJFMFZs+gOpWiHWm
	 fakrNYj4zna5ubkCJWsWmg/tk40XrvA/Gp1m2TvoRGvanUPcTrLdPio636njPikEKkKFL
	 FOx60BwFOa+qsxWdw5MwJ/bUAJusGcaK1FBv8cZSPhXkd4pi0aMl1zc6+ybrdqzrfLg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023076;
	bh=74wm0VD8sMOy//36+2JlUmblxLDMAtrvQZsS8zHYPCc=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z5KJCVIkuJkP5yNWJg8pdUfZbdthWjCbGM5XE2p2i1r9liG3G1+LEaWhAqv1HxSFN
	 SAiFaqfYRRu5BCyfR8MBnxivTWJFeCriR/FaRmP9uFkQ/YexU3hqrXq6YST2o3qbwe
	 paXHFCLjaW7rGbpXM3jEpUjl5jx4qLq/IFElMfX45fSFhjj/2oHdKL3cbCkuJZIG6g
	 zH8eCzOFypML2Yj5nlCfeNjgpy/tn464Hi7JiUxHIpk/k1PF0W3V9JCmP82FdqGP3D
	 wym0Zxp5CzLcyrcMmcmLWDHNG9iiLe+JB3viXlGBz1e6pq/vCQ5PN/fSFOBhbKaEMo
	 geUSunHbcVtsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 366FB80C6F;
	Mon, 30 Nov 2026 07:17:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EC2C22BD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:50:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DDE3A404E8
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:50:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qX4IU0CtAQPk for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 22:50:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9AAE44046C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.70.43.21
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.70.43.21;
 helo=mail-4321.protonmail.ch; envelope-from=jerome.berclaz@proton.me;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=proton.me
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=protonmail2 header.b=Pt0EqCqb
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9AAE44046C
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1795992599; x=1796251799;
 bh=74wm0VD8sMOy//36+2JlUmblxLDMAtrvQZsS8zHYPCc=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Pt0EqCqbKTO9kNU37Tu7r+RF9+dJ5Mae5SADrTBZBYqThAUnCP9vPo4C5hpyV/eKL
 fb+5H32V1rpM6NcZNFHMKzxY1DnO2f++ILJSFdfNLhfpKOsBBvI0Dkj0s7xQLWybr2
 liVDU4SsL/TZpGGg4kDygq3IK4HBG4/99zhuzbTcnXlgsNKIpHJJxa+chgn/+erjr8
 LiVu/g9/MEPTifvDBr5MQJVDpopwOo0ZxKKYOKTaKQzIL9KQFzwAiR1I/dvq38STcS
 CFWXsYk5WNnyNvg182Tn5PWIf4YisVHt53VvVO2ALJQonooZy93U8eNH75mzKTBV6/
 zXClxgrCJ3n9A==
Date: Sun, 29 Nov 2026 22:49:56 +0000
To: Svyatoslav Ryhel <clamor95@gmail.com>
From: Jerome Berclaz <jerome.berclaz@proton.me>
Cc: Ion Agorria <ion@agorria.com>, u-boot@lists.u-boot-project.org,
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Thierry Reding <treding@nvidia.com>
Subject: Re: [PATCH] ARM: tegra: warmboot: encrypt the header fields and the
 copied code
Message-ID: <UKh00TyzKVILAZelc2z6VKvvzYLxH6VcPcLPZf9a3dVBWGRp9k_qxelWHGWqctazA8pWZe4TCeLj9bxDQf4n76NGjaMbyH-AmgUrlUskMGY=@proton.me>
In-Reply-To: <CAPVz0n0U4CUh93PFgcZR9RBh+fdPC+dBGMvh1Zt-2MJdp4oN8Q@mail.gmail.com>
References: <20261129-tegra-warmboot-encrypt-v1-1-972cd7fcf791@proton.me>
 <CAPVz0n0U4CUh93PFgcZR9RBh+fdPC+dBGMvh1Zt-2MJdp4oN8Q@mail.gmail.com>
Feedback-ID: 47138331:user:proton
X-Pm-Message-ID: 4b5f2076020ec32b447d5cb52dcfd8f1d3d51213
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:34 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, November 29th, 2026 at 09:52, Svyatoslav Ryhel <clamor95@gmail.c=
om> wrote:
> NAK, you should not change tegra20 specific code especially since
> tegra30 differs quite a lot from tegra20 from warmboot perspective.

Understood, I'll drop this patch and keep the Tegra30 warm boot code
separate in my port.

Thanks,
Jerome
