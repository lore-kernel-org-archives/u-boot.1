Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DD4606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 00:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hA6gMCoa;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NJ8mwM8B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E4D380E96;
	Mon, 14 Dec 2026 00:18:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7M0INOitMMTd; Mon, 14 Dec 2026 00:18:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 46C9C80E5F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797207514;
	b=k6SKqBo8U839x8iXMUbE3/s3R3K8l6ZJxiu+6LuxOqFh4e6B0AWJT9vwbBXP3lz5eZKK
	 nGvz/MgYb545sQyPGnEUjFItf5+GdzZGFUlZZbhNgC4jL3WhsBrbvkiia7x/RqMmoFC2D
	 bTVH6jIZrso7WZ3fkcuRem2rX3/LPMkBTPhnyPA3q5fAQ/+rIhKARGt23IGe7js+GSD20
	 qkiG2uLCbs6AceLeUD1HbpsSvqGdRxWuMF4/w5IwjISasiS7grW0ogqiRgNWOkC5b45Pi
	 Ly/RQyCwc37E48qTD/8xWjuwuMY5RwHRWcEPR33H48Dncxzde4iSXJmaA/a72ooJ0RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lTuvY3xRhti7Bh+W6EUau3nUwyRs2k2yX5PX23pxqxs=;
	b=l1s5AwtrfmmcfqqmqRnrVsYiZctAYj+mRJX4ZUKaUVf2TICmxktdIWla7CSnl/7nV7LW
	 XYB5sSZt2mfwNckrvTVLErwGZq6OwqwIPu+o7yVcGOpudx3+N6+hnNuNI25YeXV5UaP/n
	 Nyh8JoKLpfnf81eBx/vv4W+d2JFu7jCzXNwTSkmpD8MEQeR2V2xYSOoWlXGNUeokWz34p
	 5pnoXhXEL26kOhHkL0Qu2CT0uNBCW1DCA9HnS38AVTkdupshZdpe5+UPejvu/rmqsPKda
	 uO9U0wd//y1pEHDQkAgtFvkzuUHDOiWQ60RZBSFreyOFQsMwYTaaI8GnPG4ln2aScMQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797207514;
	bh=lTuvY3xRhti7Bh+W6EUau3nUwyRs2k2yX5PX23pxqxs=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hA6gMCoaLYA7OZse4ovwOyj6dYAfQyXm6uq07nNB6hoIlQ+iFp5XTroe7Nb68NyF1
	 7EvAQcUnr7JnwwkGZMEnQczmPfh4Aqr3+lizvOI4Jk2S4FRvZHRsCCLrIZH5v0bk5J
	 f+yE2+GRl6bgZzRbEqe7uSNKhHCVaFuwM2l6s55l2y/xwd15fx9XUhS8NVykJbgSJ3
	 VbZF58V7ZGkfS0GXeYyYh3+wHH1IHPjCNk7jr08C5ak4XdX5sRt8aRG5ppfSQv3LtM
	 NWr+l4W8r3bN1ocpnsive32phY6X3uB7tUdtiI+Xbq1xrl0lrzfewASIZNeqyWyEL9
	 hW7STTrzBxHYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46C9C80E5F;
	Mon, 14 Dec 2026 00:18:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 42761364
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4072260693
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZaVvDqqzZzuV for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 00:18:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0932C6067D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::345"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::345; helo=mail-wm1-x345.google.com;
 envelope-from=31dufawkkbh06bfhkbggr9hh9e7.5hfn-4hhmeblml.n-4hhm-ikhc75m.hk9@flex--dimorinny.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=NJ8mwM8B
Received: from mail-wm1-x345.google.com (mail-wm1-x345.google.com
 [IPv6:2a00:1450:4864:20::345])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0932C6067D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:30 +0000 (UTC)
Received: by mail-wm1-x345.google.com with SMTP id
 5b1f17b1804b1-4bc2948c6a1so19025445e9.0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797207509; x=1797812309;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lTuvY3xRhti7Bh+W6EUau3nUwyRs2k2yX5PX23pxqxs=;
 b=NJ8mwM8BF0FYZh8iUy4Q52QvhQ0vusIvko3ZcwXieAzK4XfLy1OaNQlYyYigIFKpry
 /aw87j8nOhAKAbkD2fWbYRTJbyqs/5rkZvCDUF1qcDAYaUzsuBAOaNQIW7UvIky5d1QX
 HEoDh/q1Djs8PpbLfRqOvuN8holOAGAQEjDoH0ZDL9iNbFyZt86MaggfUHRK44Nd2QKF
 82g/QNi55l1kpRnyS23KcSCwzvWiXo6G/3zwhl451TaQ0HXcdRH5rCaxHOM3j10gTSvt
 k1iq4t0XEBpJc3W653NLESV7WYigMBj6oHi6QsNCuFvLwwA1a2MhAzFVpxGYSEGGvLy/
 uGfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797207509; x=1797812309;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lTuvY3xRhti7Bh+W6EUau3nUwyRs2k2yX5PX23pxqxs=;
 b=PLtOp9v8pyqYrmSiamFKc+68mN+AOvAcdJauB8+DCD7e2A2NdUrtvRdSul+BA3f3dC
 LE6AFCiad+DNCfPE9u4EoYNgAoB8SGL8DO1dn+jAAwEnO2PG/xhOErcYDo2ffISnUM+n
 a2nO8oBKx56P435hKQdHMkmUKbgtNUc5VWJwWOSoWNzPqaZFLaJB5vJcE084oSl0dvdY
 A5vpRge75nsIil0yMNIlXE4PpX7DDhk4AfuLY6wF5gELl1OaXbsO/hyQwpW/JBituRRP
 jwJRyRippWnVdAF9RStu3hlygP9Jq1XTzVbEAUw6ekK8TUgXuFrNgZV1alXp+4y50jIS
 HYGw==
X-Gm-Message-State: APuU4Z8TL5HpBtWk7A54fd9/+8mTe/iDKJFud+r0iRIoSCffVmMGzG72
 8E9MDBTOF3iocH2osSdjxOhBM4sN8dF/tKjswNNo8uShaUyzEulcpi5SYmebxJByGAx09bZ2QbB
 rOsd1mL/oeoXaY8JJKQ==
X-Received: from wmbjj5.prod.google.com ([2002:a05:600c:6a05:b0:4bc:239b:8416])
 (user=dimorinny job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3e0e:b0:4bb:6847:791f with SMTP id
 5b1f17b1804b1-4bc34d3da67mr89655325e9.7.1797207508772; 
 Sun, 13 Dec 2026 16:18:28 -0800 (PST)
Date: Mon, 14 Dec 2026 00:18:27 +0000
In-Reply-To: <xhkdbik1d4cjr.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261124211914.3088229-1-dimorinny@google.com>
 <CAC_iWjJ88Qm3zWomm40ZQbwhK3Homm4Ye87j-cpbTt-U=LY1vQ@mail.gmail.com>
 <xhkdbik1d4cjr.fsf@mkorpers-koolstof.csb>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214001827.3160077-1-dimorinny@google.com>
Subject: Re: [PATCH next 0/2] efi: gbl: Introduce Android GBL protocol
 definitions
From: Dmitrii Merkurev <dimorinny@google.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Tom Rini <trini@konsulko.com>, 
 Ji Luo <ji.luo@nxp.com>, Ram Muthiah <rammuthiah@google.com>, 
 Dmitrii Merkurev <didika914@gmail.com>, Dmitrii Merkurev <dimorinny@google.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mattijs, Ilias,

On Tue, Dec 01, 2026 at 09:42, Mattijs Korpershoek <mkorpershoek@kernel.org> wrote:
> On Thu, Nov 26, 2026 at 08:50, Ilias Apalodimas <ilias.apalodimas@linaro.org> wrote:
>> I am generally ok pulling these in. Are there a protocol
>> implementations generic enough to allow us to boot cuttlefish using
>> GBL?
>
> Ilias, I think Google has support for that in their U-Boot fork.

Right, AOSP U-Boot implements most of the GBL protocols, and Cuttlefish
boots Android through GBL with them today:

https://android.googlesource.com/platform/external/u-boot/+/refs/heads/u-boot-mainline/lib/efi_driver/

We will reuse as much as possible, but most of our implementations are
Cuttlefish-specific, so we plan to build them in the GBL tree and ship
them on the ESP instead of relying on U-Boot. Our end goal is to move
Cuttlefish to upstream U-Boot and keep our fork minimal.

> After a bit of hassling, and following
> https://baylibre.com/blog/android-gbl-bootflow/, I managed to get GBL to
> boot on the Khadas VIM3L board which is well supported in U-Boot.

Nice, thanks for trying it on real hardware!

> thought: Since GBL_EFI_BOOT_CONTROL_PROTOCOL is mandatory to be
> implemented for GBL to boot, should we consider submitting an
> implementation with this series?
> It could be based on the generic BCB implementation from U-Boot.
> (Using bcb_find_partition_and_load(), bcb_get() and ab_select_slot())

Agreed, Boot Control is a good one to start with. Production GBL builds
require it (dev builds fall back to slot a or a slotless boot, but that
is only meant for bring-up).

I will follow up with an upstream implementation based on BCB and
boot/android_ab.c in Q1 2027. I think we can reuse it in Cuttlefish as
well.

Thanks,
Dmitrii
