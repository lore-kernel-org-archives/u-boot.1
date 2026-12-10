Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2A5606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 08:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Aae2frAN;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=irk2t3xl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B9A74051C;
	Thu, 10 Dec 2026 08:23:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id raRvUKpE5DvL; Thu, 10 Dec 2026 08:23:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7BADC40566
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796891003;
	b=NKs3iF2ljRa/iijvcvRK9lJfNC/pkRa8ZH8EkxSTCSUL+xB4//52jkzk/BiMv3PrjYrw
	 Q2emX5cDP7mebAe2O3VdSPIaY6kAhvgzU3zMEPSzf6TDBvzXCIqSXvHuoWzGlYHx2jWT+
	 C82j3Yg9m4rlYJ2KBGgFI5ybrWCxOIiUB4STzfKhjpN9bVd2kTKILgv8+nStGQ1ghg7ox
	 aQpd3VcbCMGmEyfUfTp8RcQb61wJ4yIT8m6+g47ppVqhParU/3M23gKxYjBh5YL6TIMa2
	 dGK4DXZBAK7gHB7k+bPz6Xocb3w4qU/ayoBihVx0V+Y0JmntqMmg3cuzD+QuuJprssA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796891003;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Hr8vcG5nBUYATt//PaGk+HcLiKSTwIqTn+OrhGwo87M=;
	b=koIuqBFII5BvLXmzSHcpqVIxpOwBL3XewJu9xxfzE/QG5UQX7Cd6VwVJOBAJq410Hlxe
	 keQHh7THR6p6peHjuKz6MCPsjUSGnGccI4MZ7VtzaLnQFImXRY3cMMvVyT79xZrgveZRi
	 19uJCSOeTYCfnbcXTMzCeE8LYcHqdWPgPMQ1yhb5ezrRDRpf1aGGntAWxlhepVaOFtR3S
	 YRXU+57DNWr1HaJg0F2Gw3kQScdi+j9go0yFW3c0+yAmirsccMjy6CdD+6GdqL0n+KVz1
	 DrMKRLnLrlKuOgEUje9wY4KxVTIN6O2zLqnb/aYUq7u6UbvQTOmnQbqVp0pAXNBU1Zg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796891003;
	bh=Hr8vcG5nBUYATt//PaGk+HcLiKSTwIqTn+OrhGwo87M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Aae2frANp9DJBor1JMm8vI6TdpuRa9WDcn/3pO0z6v+iMwJ1K340ClQI4C7zbiGVL
	 OvLZWOjbTXkTmA2Ma89+LiRBoejQ2xD12qhoPVxVBSOVgJ9yTUj6W0oh0GhOTr8be6
	 2HTXu/0/HP1U8Vr7fCAkaTH2D32s8fL+QYtbWnLuvgoPgktH7WOpvaiBNsSGSp1K5Q
	 y7/kZ/y4Ob8n5SIoQFXvWJBMwqZxz0xqW0fwu2kueof7n4xLI0ILi4LIDP8muMGXht
	 ncz0PAofA+9MZZE0slYS1MYF0c+ELng/8z3e41hq2nw/WFKxlfnhXdq3qiJ8rGxzIO
	 tg1PVYZi+BrXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7BADC40566;
	Thu, 10 Dec 2026 08:23:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CEA99317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:23:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B412981EF4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:23:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Na_Q7YON17LG for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:23:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9102881EF5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42d; helo=mail-pf1-x42d.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=irk2t3xl
Received: from mail-pf1-x42d.google.com (mail-pf1-x42d.google.com
 [IPv6:2607:f8b0:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9102881EF5
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:23:21 +0000 (UTC)
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so1157222b3a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 00:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796891000; x=1797495800;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Hr8vcG5nBUYATt//PaGk+HcLiKSTwIqTn+OrhGwo87M=;
 b=irk2t3xll5ul82pB04rmdF3wGxtDI7sNg8k3UoUJXJXPUKus/jd42/wT3d64GMiH9O
 4toO32GfxjzgBgVLeQoZNa73ddK4t+FlGClQdaA6GWkJJaBUCYqYfG4FV6VbmuUYULGl
 cFekdeF357+MmGnWdgLBE1d5LotBp7wcHZUUPLiYr4SIKNPhU0urTZev8Gpg+u87IpZ4
 iFsDSSraoosUrpXsZIxTJViJQ56qzfDKRfzsqpZEn6E+iZCNm1TPJL//XEUPhWzEuT/g
 P8Sew0gHyFRcXbQIkXxpu7VEgUJuEVhpS7UkMivO3f/7Uzkh+fLgMK0E6ohKO477snuz
 6KyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796891000; x=1797495800;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Hr8vcG5nBUYATt//PaGk+HcLiKSTwIqTn+OrhGwo87M=;
 b=SJz0DcasKAIbaSmX6ZV6o2i/Tdr1D71sJCYL/T73YXd6Jm6yNSER1JrWntXoZEVHfr
 snbWGKbaAldhMIG2Qkzef1kYAxmmL+iKx5OtYy7iFrpcE0VwkOyY+qr9aPU8o9gmhKjc
 ciorwc3YEiUB0irZ/Gr8OUaO6nxZXzKePcz6LmAJepry5fJbS1ieBDpGNHwt6CMhhpxu
 2ElFjwHOkjjrfj/ghBoswi62ZmxymYwXwLB2f1oAhSV6vx6EW52jGdXb/Ik43e39pVYl
 gBewB/C+B9yslj/44qjMb5jDf7tRh6uU7fKENzpRJ3vrnSQmSWYzX9T9RTTEwo922ycN
 FPSg==
X-Gm-Message-State: AB4q+uHBlICwYzWvF46Wy5TFVjTpKz4WX11vLwEl7lwLiUkrulzdMUO5
 SX6bEqzV9Ija9Z5IpeCXGq5ZSNEXnNkF+kG8DJD1S+6K61m69iH1gn4kLssU2ZfaTf0=
X-Gm-Gg: AZFdTZeaRBVWsIwWQYRqgnFeKhZiuglzLxQO5cOkVJ3/CjTeZiMdfBOZQqK4n9nj3/z
 OgCS7fnjoYfr7OAgFtIJ1AzLa4Smcobu0vT4eBhdSU2KGxSGCVoT/nX9uVDG9aICEDI4P36m/8v
 gsLtBhso9nASs1BBXShJl/qvErrQHnyffGgMwAWfpABOnQAAg9ee6fUFzHYlceXfJjaMduujOmg
 XuSBzvJm3SA6pwRrttLUm2LXLdWd8b/mQk98O5Qtze3uglAnqobbCVz/prxif8OWLVuhinUARNy
 p/eW/e7SrgHIQzNhbnCLyyx3xLX3xo0OWWp8ZX6DGsR8eKw8yutowPgNLEwcd5i14hYjlWR8bEq
 2VEDHOi9SJXcPrHvFs4pa6MvnOTLExIqwQeLb6tsApq0t6AQBLQyAdzrPuejqwvcqhoqNamOkZk
 kO/frc3cJ3O8JJ3DnPs0SDolrKFLCQcWo1NYMuDIvpdFfH73IdnXRjD1ZFcg1xmGBTCHCeXw1LJ
 CVYUGjMcS2TSSNxfmTKw5QxXSv6ktur5RlWr0k0WuaC4AJZRHWbxuk1JN4qfpkQuUe14bQ2z40N
 Kq5snXf/x3hbByjMRV9ab7ev72g4kcVSwOpgLYtt0m6Dt38=
X-Received: by 2002:a17:90b:2886:b0:3b8:4bca:bb1f with SMTP id
 98e67ed59e1d1-3b86f587151mr5792598a91.67.1796891000276; 
 Thu, 10 Dec 2026 00:23:20 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.187])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8a0663d7esm2312537a91.17.2026.12.10.00.23.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:23:19 -0800 (PST)
Date: Thu, 10 Dec 2026 16:23:15 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Dave Klotz <DaveWK225@protonmail.com>
Cc: u-boot@lists.u-boot-project.org,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>,
 Eric Chung <eric.chung@riscstar.com>
Subject: Re: [PATCH 0/7] phy: spacemit: k1: fix the PCIe and combo PHY driver
Message-ID: <axphcz0bJWIle2wt@lliang-1876.localdomain>
References: <cover.1790975597.git.DaveWK225@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1790975597.git.DaveWK225@protonmail.com>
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

On Fri, Oct 02, 2026 at 09:29:45PM +0000, Dave Klotz wrote:
> Fixes for the K1 PCIe/combo PHY driver from "phy: spacemit: add K1
> PCIe/USB3 combo PHY driver", bringing it in line with the Linux driver:
> 
> - enable refclk and take the PHY out of reset at probe, using the clock
>   and reset the binding names, instead of fetching them unused;
> - calibrate the termination values the way Linux does, without starting
>   port A's PLL in PCIe mode, and put port A back as it was afterwards;
> - clear the termination fields before writing them, set EN_RTERM, set
>   CLKSEL on every lane, and update the PLL control registers with
>   read-modify-write instead of overwriting them;
> - add a power_on op that brings the combo PHY up in USB 3 mode (select,
>   test control, timer adjust, SSC, PLL lock wait). Switching the select
>   bit alone leaves the PLL unlocked and the xHCI reset never completes.
> 
> Tested on an OrangePi RV2: NVMe on PCIe port B (link up, EFI boot from
> the drive), an empty port C reporting no link, and a USB 3 stick behind
> the on-board hub enumerating at 5 Gb/s through the combo PHY with a
> DWC3 glue driver I will post separately. Not tested: a device on
> port C, or USB 3 on other K1 boards.
> 
> Dave Klotz (7):
>   phy: spacemit: k1: enable refclk and deassert the PHY reset at probe
>   phy: spacemit: k1: don't start the combo PHY PLL to calibrate
>   phy: spacemit: k1: restore port A state after calibration
>   phy: spacemit: k1: program the termination fields properly
>   phy: spacemit: k1: set CLKSEL on every lane
>   phy: spacemit: k1: don't overwrite whole PLL control registers
>   phy: spacemit: k1: power on the combo PHY in USB 3 mode
> 
>  drivers/phy/spacemit/phy-k1-pcie.c | 270 +++++++++++++++++++++--------
>  1 file changed, 196 insertions(+), 74 deletions(-)
> 
> 
> base-commit: a000f2af240eaa996cec92f8d44bad96fdf3f898

For the whole series,

Acked-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
