Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D92606A320
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 05:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VP8taqMh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1FHDif3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D331B82097;
	Thu, 17 Dec 2026 05:55:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oHHOPdp1kTky; Thu, 17 Dec 2026 05:55:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 287098209C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797486956;
	b=lDSW3Z7OOafB2T+ai+kzzqxe4UjHsmzaH2A0kk6JlmnUXLHB0qwM3RLsNebbqYA+EA9M
	 k3B6b5QhPYzUV+JrG9i7jz1pNTmmBq/otUvi2fURBx6/vwbLh/XhFiz5C73jstYIfn/rj
	 yCIimGR28myRS7ghUQoP97043wQRCzFeOhnfyQXHghQtqD865kyS6FOX18G8t3hLpgvNc
	 cebRgiYBWBu1TNOfRqNRr05yQiMbLby/1yLSImIdHYrDaDdAO5hPp1xp/kiQo92PsbNoB
	 5LHIBbjlZQDxE46HZQYEqjf5YhCNen1KXhwH5OwLP1++RcHymtRfU8mEXqIw4DvNB4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797486956;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=obuX0p37x9oNwW2rDN1f0uQzocWc8B6TvZk4isDv6Sw=;
	b=b9mip24lATblSrlrd4GzrNIZ6n9hGjYMkXa3J5cVMDNQtG34NzRxIjvCBiaR9Ime7Gd4
	 iWtWftPAFsm3gqDLqyFFcnK64PoEr8EHPHNeau0FpuKL6L+Ub5eNSDW+qXlLx4YPz7F5R
	 B39I4SonE6epyZtO0oYOk8pzsia16EYXWLZ9M6PJ/JF7aM95F7GmnT6IxCw6KFx9kLAfY
	 bRUCrf0u0IkdZ/2kBvFdGoRZ36m9KWReFe6IE95HkqHxRZf9V0oaY27uZEBNEJunRfny0
	 p9xuhHQMacryrHnE6eFWu4eA7QxsV6Bnub1aXO+rV6glmLIO5cNxRO0sPk3LXZdtlxg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797486956;
	bh=obuX0p37x9oNwW2rDN1f0uQzocWc8B6TvZk4isDv6Sw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VP8taqMhlidh4oL7uKnCYxeoxum39sbPw2zC7/5VtzA3NhPLrkRc7QbuTy5DLQdCV
	 98c3pr79VuVARCG/ZnDXt5nB2NK+u/w2ghD48LEg0OyGt9LVYnEo+/eSMEQJGnepSs
	 XJQOS9wY0cWeddfXV3mkoLpd5emOX2mkrUdBIb1Ow/b6HoBOcg0QQ6oAwwC/kiYQRv
	 f85h8Tc+/ayl96fntCQknF2OGhWRPb12R+i/6ng1lbA4jppkkS+Wftpuu1NzP9dTPN
	 /o2Y5l1hO6whUs59YuJk8U+t8CzHBSocuWvpXo2hf3WzNZ+pf6RycuXpm33i7O09lF
	 50sY5rpQHYa2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 287098209C;
	Thu, 17 Dec 2026 05:55:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 29B31105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:55:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1C01140DD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:55:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FEdZ5EJ7caR9 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 05:55:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 611CA40DBD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=E1FHDif3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 611CA40DBD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:55:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3B2A0403A6;
 Thu, 17 Dec 2026 05:55:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9051F01564;
 Thu, 17 Dec 2026 05:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486953;
 bh=obuX0p37x9oNwW2rDN1f0uQzocWc8B6TvZk4isDv6Sw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=E1FHDif3huxNXxvkthGyrPwD/6PGEAZG+YeG9abr9w8GBmA60qjYpRgEbW4JgdQ6R
 hE94hnB1f6/oE3VMqH75+4xFonzVpQvFOKTS15+0KJVp74B8ekUSCCtA5BsncAPAa1
 4o/RyqiLD8FxKe3JHF6FI9hkThJJwJf16OnxyhSxs7o47xZi7XwFoJnW3V1IG1D2/G
 6/L3jorJRYZCXAX9Z7ROWLWoSSr5UB764fFdA2Pf8CF2040bzbhJIRqfq+ltIF7qfu
 tdLV9WrkM+90WV3EKkNW//9PLs4jJDqiO65jstxYSiOGRdMfa6EbVIOFjg/yg6r5nG
 L5yd2/3Yp8sIw==
Date: Thu, 17 Dec 2026 05:55:49 +0000
From: Yixun Lan <dlan@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>,
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
Subject: Re: [PATCH 5/6] riscv: spacemit: k3: Read serial number from TLV
 EEPROM
Message-ID: <20261217055549-GKF253862@kernel.org>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
 <20261216-k3-fastboot-v1-5-52556f105a5f@pigmoral.tech>
 <20261216131248-GKD284469@kernel.org>
 <DNMNY23EO21H.3CMSQZW8JL7Q4@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DNMNY23EO21H.3CMSQZW8JL7Q4@pigmoral.tech>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junhui,

On 10:47 Thu 17 Dec     , Junhui Liu wrote:
> Hi Yixun,
> 
> On Wed Dec 16, 2026 at 9:12 PM CST, Yixun Lan wrote:
> > Hi Juhui,
> >
> > On 13:09 Wed 16 Dec     , Junhui Liu wrote:
> >> Read the board serial number from the ONIE TLV EEPROM so USB gadget and
> >> fastboot report a valid device serial number in both SPL and U-Boot
> >> proper.
> >>
> > Does this mean it will actually show a valid serial number instead of
> > the string of "???????", and it shouldn't affect fastboot functionality
> > even without this patch? I think would be great to mention..
> 
> Yes. Without this patch, fastboot still works when a single device is
> connected, but `fastboot devices` reports "????????????":
> 
>   $ fastboot devices
>   ????????????     Android Fastboot
> 
> With this patch, it reports the actual serial number from the EEPROM
> (which also allows selecting a specific board with `fastboot -s` when
> multiple devices are attached):
> 
Would be great to mention multiple devices support with this patch
in the commit message, thanks

>   $ fastboot devices
>   HW3MPK3161280107     Android Fastboot
> 
> I can update the commit message to mention this.
> 
Yes, please

-- 
Yixun Lan (dlan)
