Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42BA606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 23:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CqaMNo6j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaLBP7/L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 603A181F17;
	Tue,  1 Dec 2026 23:22:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PJ63mdGaKBbS; Tue,  1 Dec 2026 23:22:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C33E981F14
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796167366;
	b=nhX7Ewnq+X31PuKb9NVQnxWc0HH8bj+OUS3R9bEBcb+8+tijWP6cd9Vh4o3Ry3kYYHN1
	 DypxGFYiz+mDjnOVwht48guw2ZOCKjSgboqwiA+1m+1YS4ZYGQ7m21w/xE2wHih7DOBTj
	 UlGnlBY6H6BExaAtqHm845G7uZatjR+dCVZtw6AlN1ylray2GJnGQ1Kn9rUS+G2me/sZy
	 l7QjDqFfYkftD1n18iY2AODgxP5FD51NCCUVvUJ0D2Xnp8DvCcLE87LeVZEOdOS0l3Zhx
	 0wqIuTdokBjX4gxXc0U0e6TNM0Hs92RxAbJ//laGPGTKibs+awwvy4dx/CoIRGyFj/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796167366;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QcUZgo0LaUzpn6bGj1iOM63jOBjW5r5cvwzQsXkg1/0=;
	b=tAYkYIbyTQStvHn4dX/QU1WMrVd4twYsdSBb8lK5CENWaOVTLM2VKyIkIMd+E7nLzNCz
	 oqDzbyYzGaCIUwKlJe2LHsag1UsAXKuP1Z93FQcS2ZLzvvmoTlBrGfDpNM3DvWn0zXsap
	 49o1AsdODuOt9alTjFgLaqz7Da75PFvy0MAyEBnJ4nUZgjHJ6mgSWf1WUx7rOnpM2Sc1p
	 SpeLnYlXeJYxaRjZcVurU1faT7nqXAEb3voiOlojP/QuKUo350XwRNjmdpr0DysUC5asP
	 vhF1mMjIjEgCi0x8sY25jRBRFJMedj8dNug4JnHKILeCQ/xzTeTwNNTHBcoQ+0Trqlw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jaLBP7/L";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796167366;
	bh=QcUZgo0LaUzpn6bGj1iOM63jOBjW5r5cvwzQsXkg1/0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CqaMNo6jGaW3JrJJS9bvMBRV3gnF/1YRsU7nY+lm8IjHqDg8GKZDhez2i02HIL4Y1
	 9Vk8PW8n9EeW/u/LyT6xBUXcLViQcLGFg9rgSnVDrgaGetlTInnrTUbbNjQTsHiAHv
	 2cwt/9lNQeES6EhSNbyNKHIX4+OdBwh0CSw09b67bPf8zzNj9H4/zdyB1hvtS1eASM
	 0Q6JZYMidSAXWGmW79ZDv0Dhr2/yv1QhKobToTU0hSSLojoveQq4SyYMt7PmlryN/I
	 6tNZ7eFfQFnVQ73bKS1aAMjdgf0BA+FkGC+fcGwR2YJq47UiC5m4KVdy9XRLUJdbyx
	 tBgXDd0nF+/1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C33E981F14;
	Tue,  1 Dec 2026 23:22:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E3391325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:22:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C96A281F14
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:22:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S4tOvsQ2vYdO for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 23:22:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 48B7681F0E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=linusw@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=jaLBP7/L
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 48B7681F0E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:22:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3681843CC7
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:22:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0DA1F0089A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796167362;
 bh=QcUZgo0LaUzpn6bGj1iOM63jOBjW5r5cvwzQsXkg1/0=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=jaLBP7/LmCnKiGHBpfaxPOJKSabw4uNqM0Rb+SN4lQLGQ/E4EfZSX3gSUjCcR0lW6
 c3oUbZTCDd31TbN1gY6NjhrhsXaXIiEN+Zknhd3pxHDmrsW/bq2gP+Js7kEZOQ66Vx
 bAOQr7ktUTsBpXGI+y4ggftVl08tAeWDr0ProviKCdUzMIHkzXVepn5Amx44R1oI6w
 4iGssPpRD7iABKFa3Zgl+2Vn+fyvp2MqkU7/ZcOKJ6LPan7Jp1caQF4CTrvkxibdrl
 KRzx8jCNN6037cpFsPosilJpScd8yq3lbmc5rz4DHoiOkoY+qn73zx9GddtIwGWf8z
 hzPxLVoBFdHwA==
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-5c10dc41270so12874349e87.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 15:22:42 -0800 (PST)
X-Gm-Message-State: APuU4Z/j483z2GuztJbI6HIS9v5H2hRv/39bqQdU1xVKVyNsMTG/pyOv
 3NyealgYMvc7Ch4tONZuQkji0A+KOQx9xzhN7WQokqe1Q3NSqoDpEpfZxMvelj3LJeiAuttfTtV
 JMymKtpVjhru8Ldtqk8/hwriPzJxMfeM=
X-Received: by 2002:a05:6512:3a81:b0:5bf:b27e:3fac with SMTP id
 2adb3069b0e04-5c1bc822487mr13597658e87.57.1796167361546; Tue, 01 Dec 2026
 15:22:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-ux500-ext4-write-v1-1-0ca250dbe845@kernel.org>
 <awnD4nTwKFBigGnn@linaro.org>
 <CAD++jLnV2POTu9hiSNzVNf8YwMJE=HjdLLrkCP-SC91eTSgebg@mail.gmail.com>
In-Reply-To: <CAD++jLnV2POTu9hiSNzVNf8YwMJE=HjdLLrkCP-SC91eTSgebg@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 00:22:28 +0100
X-Gmail-Original-Message-ID: <CAD++jLnBXA7wMHLC9JU5H2DtJ1OL98OQdM7tFbti3=pSYqe=Xg@mail.gmail.com>
X-Gm-Features: Aa3M54oIJC06H4co0z8QfZezeCAXtjO7Ar3w4wqnI3q98uLeLWhmjAIIFVEJj8g
Message-ID: <CAD++jLnBXA7wMHLC9JU5H2DtJ1OL98OQdM7tFbti3=pSYqe=Xg@mail.gmail.com>
Subject: Re: [PATCH] configs: stemmy: Enable ext filesystem writes
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 11:33=E2=80=AFPM Linus Walleij <linusw@kernel.org> =
wrote:
> On Fri, Nov 27, 2026 at 6:54=E2=80=AFPM Stephan Gerhold
> <stephan.gerhold@linaro.org> wrote:
>
> > I don't think a EXT2 partition is compliant with the EFI specification,
> > so we should probably change the Nura device ports to create FAT boot
> > partitions, there is an option for this in the deviceinfo file:
> > deviceinfo_boot_filesystem=3D"fat32"
>
> I just assumed Nura's build system knows what it
> is doing :D
>
> Yeah... I should send a v2 enabling FAT instead.
>
> We only need to read ext2 I think.
>
> > I don't think this change hurts though so fwiw:
> >
> > Acked-by: Stephan Gerhold <stephan.gerhold@linaro.org>
>
> Can I keep this for adding FAT instead?

It turns out FAT32 writes are already enabled. I changed my
EFI enablement patch for Nura to use FAT32 as root filesystem
as is custom instead.

Yours,
Linus Walleij
