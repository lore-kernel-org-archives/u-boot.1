Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E2E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u8ntjn5w;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLfPKmUM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F23A960B64;
	Thu, 10 Dec 2026 23:20:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id amI4jkz6qZkO; Thu, 10 Dec 2026 23:20:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3430060B69
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944831;
	b=betFfOfiGovbXJMWk5IsTxgATjdaWJ+AmOYLymn55o4oA/T6AgJ95LW18mjOzE1aBFt9
	 JY4NcNip+N1iE/5t9wcBCTWkKJEz914SqV/sCR7SnazEcbQAODhF4YeWwYIgJC+NPlJCu
	 EHseZzuBT07p/jroKOnBy8Q193tLhafnv0OE8rHJFRJYYSQp/8W44Api3RvmpC6xuOv+I
	 iOAKPiMIAtnRpAMN9sbDXYXAxd48VHe5QxabiULuU0RiYDfzK28gtODPMQatpK1a7t/ea
	 CQOZj/jzEVKxkxcLHBFLYD6AUoIKPN/RWgbeuk9kPTy1ybQ/9vZusLRSrjZShGR11rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944831;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ag6izV+tCjDhiOCzXhYGpQLTbA7ULHYZIR+bMWEbzOg=;
	b=PF4tPWIJs+oCDk3jd2Gadko2fEYeqcVSnuW6H4yEn1ZBEADL/kKsTeuu2jjsq54G2ZAL
	 G1QU4159O/TlNEzgaSv7scL6J5bH99X5laulQHhIDX6U3l/xwFs1B6vMyBBIsF7lXkGqh
	 yl8w4l8QjDoXAEWpZOxO5PmwkT2e/II13ikKeLcJMadwvDSrQ8bTdEF29eEh9cJ8MBevN
	 fxEjBoWxpovMmIwi2L+eS2/0BAsyvUftvFzaNqpZc9Q8KezWd/GptmtZvrCNFPbHv3hrI
	 F6bnmfcjRJbrdhwzeSfK2PmcqyqJEJYL92xOEOTZ/ptawIBDOhfRufbg/zDQPigTwKw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944831;
	bh=Ag6izV+tCjDhiOCzXhYGpQLTbA7ULHYZIR+bMWEbzOg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u8ntjn5wd6URLkoeboYlwHcuNP5w2pRlSJDztuiKM4u+l928a5IirA8eJ7K0BEtWi
	 h8kfVm+j+7neahaZoGijrhvTeiZzp49ILJzkp3RDbu16pxE/oFaOysor/fRHm0N1J6
	 RHcgYFHa7NOoQsgoaN/CilHln7PEBRA5Dr3xPy73DUrCx/roPd92Sx+KBv2mkpmjZZ
	 sE2ZpaEKnJpOHG4aPyXSotTaIGtsPv8SmyIogaUrYfAQV/oPqMxC25+Gj4WtiizTq/
	 nARe/6CcbfaK5uVHmAfwOjKR68rt1qwmfTWVWC5+7C+mKwSECfFq21CmE+Go/y+j7o
	 jxMF5od8JrGNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3430060B69;
	Thu, 10 Dec 2026 23:20:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AFBA364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:20:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F10AC81EE6
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8iRWioOD_dAZ for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:19:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0421A81EE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FLfPKmUM
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0421A81EE1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:19:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF15760E3C;
 Thu, 10 Dec 2026 23:19:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F128B1F0092B;
 Thu, 10 Dec 2026 23:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796944761;
 bh=Ag6izV+tCjDhiOCzXhYGpQLTbA7ULHYZIR+bMWEbzOg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=FLfPKmUMSWI11dNejHu2MUjqQnWaLv5z42uvhC78N3KVT95NmQ96eSFrZ6EDR2QMD
 0J2TWhnSQFwb/G0mu4gdzkAzprA4cxVxEMBsxQTdU7p/a3bzaeUoF7OsLrLeBy2Ti6
 7JFN2vEGuc3cKZmaCx1hdQgiTJYWWDGd7XppaZvtEvt6u9tfnh5nYthfl0dh9UQJJp
 J3hHLYtqTnqE+YWk8E8cKk58FEreeq4cDmNyHhpBZKgH4wavTAWZkvguap5gOlpSdp
 1xWx/k7gezk5kAx/1/TXBuEUub0rc7MDzBRh01K3woialdL+G4Cs/fQSYmqe5S1Iuc
 ViqVewbToD3dg==
Date: Thu, 10 Dec 2026 23:19:19 +0000
From: Yixun Lan <dlan@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
Subject: Re: [PATCH 0/4] riscv: spacemit: k3: Extend SPL boot support
Message-ID: <20261210231919-GKD92780@kernel.org>
References: <20261203-k3-boot-dev-v1-0-d4170d0250ee@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203-k3-boot-dev-v1-0-d4170d0250ee@pigmoral.tech>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junhui,

On 20:44 Thu 03 Dec     , Junhui Liu wrote:
> This allows K3 SPL to select the next-stage loader according to the boot
> source recorded by the BootROM, replacing the hardcoded SPI NOR selection.
> Enable YMODEM loading so SPL can receive the next-stage FIT image over
> UART.
> 
> Also pass the detected DRAM capacity to U-Boot proper by updating the
> memory node in the FIT devicetree and using that devicetree through
> OpenSBI.
> 
> This series depends on the v2 DDR series [1] and the SPI NOR flash
> boot series [2]. The DDR series in turn depends on:
> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
> 
> [1] https://lore.kernel.org/u-boot/20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech/
> [2] https://lore.kernel.org/u-boot/20261122-06-spacemit-k3-spl-nor-v1-0-33beb921011d@kernel.org/
> 
> ---
> Junhui Liu (4):
>       riscv: spacemit: k3: spl: Pass detected DRAM size to the next stage
>       configs: spacemit: k3: Use the FIT devicetree passed from SPL
>       riscv: spacemit: k3: spl: Detect the boot device
>       configs: spacemit: k3: spl: Enable YMODEM loading
> 
>  board/spacemit/k3/spl.c       | 41 ++++++++++++++++++++++++++++++++++++++++-
>  configs/spacemit_k3_defconfig |  3 +++
>  2 files changed, 43 insertions(+), 1 deletion(-)

Looks good, thanks for working on this

Reviewed-by: Yixun Lan <dlan@kernel.org>

-- 
Yixun Lan (dlan)
