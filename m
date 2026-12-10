Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B7E606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 08:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e/HP+7dt;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ezSm8MSY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E12540B5B;
	Thu, 10 Dec 2026 08:28:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1bm3sdz37hYg; Thu, 10 Dec 2026 08:28:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8126F40ACA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796891334;
	b=SMwrpzfLCiuoTY2C27HqZYDS5F5NQyD0wTjVGCvUgrX84Or/QUh8JvaBXq7JUyiHOAAp
	 lxco/j4TmhbQBM/3nBvKB/RDYLJDkXl6qtfFD9lDQDCv/M7YvfNhCnM+Yqe7fLhjqUC0E
	 4hk/Lj/YThT/zlvCNUtPb4eJMClLokM7k36Mzi0lYP1W4Tu1Nl2oSb0yjeobzD/ZLlDw2
	 Gw/6wZTrQRiuqbmErlOMJJIVM7ahpY6HQ90wF5IqALof5rNYQQn3xw7YLvaF2j+Y9ssDI
	 OYtH7kGf8YakH+PlRKcCkblHEB7hnx+JT4188MBSc2WotZTLhphe8BmBJFJRx1pMojA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796891334;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=twqvVfxTTS+tTty3ldy/ExC/iYjT96OeME9NxIz0UmQ=;
	b=Trh6wbkG3k/8jYlIlUcD3vuK259C8V87zHpUgGf0acnl6LEsG6nKmpsQ0kJu6h/oNjgV
	 MQbSWkMc4Ros7rVBu95ph7Wde75450BkRMShGbEr8pFD4cKCFDYFJnJFRMMdFkfiTOGws
	 qGKYd0s+x32TWdpdeN4NTYRBQthj7NPFF2GgLrgdQWL7zK5G2k4XE62pplR/OYuX4Nvge
	 mtMY0eq3S4qVJhbWA64FWKS+XL4idLCh6Ux+uOcBuy6cRKBGAcgSTojwllsHUVHo6CT0q
	 Ek7kkX/y+fA82d+BCMgx1Iq0mICvPhlV6b4u05dZwqugfb6lncAZh7gw8PNyNeVgrvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ezSm8MSY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796891334;
	bh=twqvVfxTTS+tTty3ldy/ExC/iYjT96OeME9NxIz0UmQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e/HP+7dtOJ7l0GWXLHrNz2TmaG1J21bubeWwD/M96VleCvO4+TDVK1fsVWhEUhb43
	 kJWrm6np6Gqmu6jMWRd41eMrlS0GVF7Ik0b/HY758ImHqRNoXSLkA5ZSnMf6zLBxU1
	 RX3/pmA/cuRdwTG+dR4ld8U9/4O9UMcSIcBoNtR1Ez0mSOjpW26FiLLgwHanvmvlku
	 QjcHmshmhIZBGV6vmHTcvO2RVyY1gMWi0okM5LEJunV0Rhylwo5mnvOHTJMbE+OQ83
	 wGUlxz/NjDv57T8+9MlfvQWhE1s3AumjuOWDxxrkukYsUTu4aLt243Bar5WmDr1M8y
	 yOi20gROP+PNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8126F40ACA;
	Thu, 10 Dec 2026 08:28:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D3173317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:28:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C4F1640ACA
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KbVpxF4bqXw8 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:28:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B02B540AA6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=ezSm8MSY
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com
 [IPv6:2607:f8b0:4864:20::534])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B02B540AA6
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:28:51 +0000 (UTC)
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-ce13249fff8so354270a12.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 00:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796891331; x=1797496131;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=twqvVfxTTS+tTty3ldy/ExC/iYjT96OeME9NxIz0UmQ=;
 b=ezSm8MSYVb9d3rb0Qs+GSnDNS6B56UpjkYDhgOcOEMnbi8cKHmIQZ8UURNb4VZ7reG
 ct1uxMeeoeveCkyKURv21aq5QMjdjUUHDNlwRLbr8Rm3XJESDzIBbq7kqN12u+CsKOd/
 TBldMeVLKNZhfyQp5m74nRR+U1Y9o1xemo+iP7cN2ituYF8XoaE5CIociypQhv1NDZ21
 d4lkFNEIddBPVNMe+6jWXkxIrQ0YhjqK/BppBo2AOGLOCyjxycgTu378FqD5+RKSNq/g
 umdkpFGxS+xCVXhLbO8+0mDeO8Lhl8uTHbrlOvCtsrTbn91MsKHSmjTsNqTSNf5wX9+P
 J3zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796891331; x=1797496131;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=twqvVfxTTS+tTty3ldy/ExC/iYjT96OeME9NxIz0UmQ=;
 b=VWdgPEGx5KE02T0KMFpJ5YmoOGqtAX7+6hEuYxyuzINU1AuDvlqXznXsVX+Qmvb2Z/
 p7lI780G+rPYVi/ZkwQdRUpA7HcoO/9JGsGmtS1vmmINY4gi5TxMRPBdAzDpE0LLUyAI
 QR/UnbY4ZO1jICPg2nZAZ3NZo4PjgiiU2szLJVzpaoSQlgjAYlpvYYS0opdKwIZ0OHyv
 nCnEj0Mm1aW4KL3qZxGMczhu4pRTOfhT80jUt8IqkMzkzIwB+1ghmaf637OMQscdzvwm
 Zayk5OkXF1PX/halDXgBbjB3C4OsNnljrNkiZpxHgC7mSyadtFTxyKtaNl+ylv1vlv9C
 OAcQ==
X-Gm-Message-State: APuU4Z86+i5JVfSamr8miSjuqmagAEGIndRZcDhpWGpWdu68j9wG0t4C
 KlP2TWEVCj0KIRC309PMipXPCF41sHcfT+KAh89yBr+lskbOh0/qn6a4tJQ7RQYCRWP1U3xuAp4
 tE7x6DLM=
X-Gm-Gg: AZFdTZcHHQP12qdChRxWb4A+FTj+szi20MSCVeLHrI3ziqzdVrR9spHZnfRgBSruqDh
 rtqqPIuWD+0RMtDf0DzQy6ndWYNf/DBT+jXqhMLLEBK+KTFwjMv94oc3+g56o9N0/4kPFBcVeK/
 seD3Ow+S2xUXKyPyTI4sje8kZTuCHSqRmIqRLMu9rNDZ/3tk8nHfs4s+TDvvBUOtA7l4n5WB4Y9
 HKveovL9iVlhCH75W+WeybkW98uyGXWF0RboH5rMGhJeOMPxDAb53NKYBlx3Q3Ue7/6YldTDMql
 TtHDXNMAHEmHWVaCx+nU86u8NWuAcj53jnRMedRCA2qLSVwvAkdPHLYOM9ABVR8RM7aGqo4zT1T
 NnXPpw2yfHXtMqbVkWZnAiSdLUKHKE2RqT8fjIcq0HJrr3onKprK4RT8SgR0+pOCYRll1Kbs3BO
 VKlKDqOriqjpi1lPy6bKklD3oM0eks62r0Ok6eTYG/6G0bG7dYm4MrpEQ4MBp9OzGX3SegdoqvX
 u6a9h5kTfFhMDIlAlFVd6fiGtouKf9rj7yCX6OsEhkb4pL+TXpmsrNnqBbD/e/BDHGPb1SkZp45
 1HsFCAzL5SQP/N70gqdWLBSDrIZzX3sck3AjCVJK5J7ry4W38WgRWwMQZ69xNIrpCQ8=
X-Received: by 2002:a05:6a21:2d92:b0:3e2:d2d5:68c5 with SMTP id
 adf61e73a8af0-41db2bf4a6bmr1661262637.49.1796891330756; 
 Thu, 10 Dec 2026 00:28:50 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.187])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce174704b59sm3105202a12.14.2026.12.10.00.28.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:28:50 -0800 (PST)
Date: Thu, 10 Dec 2026 16:28:45 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Dave Klotz <DaveWK225@protonmail.com>
Cc: u-boot@lists.u-boot-project.org, Huan Zhou <pericycle.cc@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot-spacemit@groups.io
Subject: Re: [PATCH 0/9] pci: spacemit: fixes for the K1 PCIe host driver
Message-ID: <axpivUxsXVJFIci3@lliang-1876.localdomain>
References: <cover.1790975598.git.DaveWK225@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1790975598.git.DaveWK225@protonmail.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 02, 2026 at 09:30:32PM +0000, Dave Klotz wrote:
> Fixes for "pci: spacemit: add DesignWare PCIe host controller driver",
> following the Linux driver and the bring-up order that works on the
> boards I have:
> 
> - power the slot from the root port's vpcie3v3-supply (the vendor
>   k1x,pwr_on property is not in any upstream device tree);
> - keep the PHY interface in reset until LTSSM enable, and soft-reset
>   the controller before bring-up so a warm reset starts clean;
> - check clock, reset and iATU setup errors;
> - report link up from the SMLH/RDLH bits in the link window;
> - leave the link speed alone unless max-link-speed is set, instead of
>   writing Gen1 into LNKCAP and LNKCTL2, so the OS can still train the
>   link at its full speed;
> - drop ASPM L1 from LNKCAP as Linux does for NVMe drives;
> - set the link width from num-lanes;
> - keep the probe successful when the link is down (an empty slot), and
>   answer config cycles behind a down link with all ones.
> 
> Tested on an OrangePi RV2: an NVMe drive on port B is found and
> FreeBSD boots from it by EFI; FreeBSD then retrains the link to x2 at
> 5 GT/s (with the Gen1 cap in place it could not). Port C, empty, reports
> "Link down" and nothing hangs. Under U-Boot this drive still trains x1
> at 2.5 GT/s.
> 
> Two observations about the RV2 device tree, not addressed here:
> pcie1_3_cfg and pcie2_4_cfg mux CLKREQ#, and with CLKREQ# muxed the
> controller gates its DBI clock whenever the endpoint leaves CLKREQ# high,
> so the next DBI access hangs; I run the board with PERST# only in those
> groups. And port B needs num-lanes = <2>, which the tree does not set.
> 
> Dave Klotz (9):
>   pci: spacemit: power the slot from vpcie3v3-supply
>   pci: spacemit: hold the PHY interface in reset until link start
>   pci: spacemit: soft reset the controller before bring-up
>   pci: spacemit: check clock, reset and iATU setup results
>   pci: spacemit: report link up from the link status register
>   pci: spacemit: do not force the link to 2.5 GT/s
>   pci: spacemit: do not advertise ASPM L1
>   pci: spacemit: set the link width from num-lanes
>   pci: spacemit: do not fail the probe when the link is down
> 
>  drivers/pci/pcie_dw_spacemit.c | 231 +++++++++++++++++++++++----------
>  drivers/pci/pcie_dw_spacemit.h |  12 --
>  2 files changed, 162 insertions(+), 81 deletions(-)
> 
> 
> base-commit: a000f2af240eaa996cec92f8d44bad96fdf3f898

For the whole series,

Acked-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
