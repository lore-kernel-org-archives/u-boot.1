Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F66606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 07:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VRyrKx0p;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yoSEXh2R
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 420A580F29;
	Wed, 23 Dec 2026 07:54:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j-6mBbe6rVlG; Wed, 23 Dec 2026 07:54:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D5BD380F07
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012473;
	b=ouKDiJzHJitoxM0Nx+aYQl/20+SgXNz4Mp/2v9D5ZTUkPpHTqwYNYeDWD1QQPfspoIBC
	 kmFcjnGUkbyUe0GKJjOSLZ2lZw3xClqqsr/5fnKhEsMCfPbrWpjLzIdCczh43QG47It/a
	 Oh3FpI8EZjJuEUkmFn/IxhxnVFxslUB+MJCkdjGfBef+J6WQjdpD7fPVXuFm+H0DaZ5ju
	 WyQzvGXZ85wK7p0soCoSwRx5Pfdgz+QEsUU5/hNKfy2MeaHVsIpqGwo1UyFAQP2qKyjUb
	 eZo5epLPe43gUkPsGwW9QpDy1Uvg9hnpn/8qFPqFT6osuli8sCkuPvZvO1AhN/GPy0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012473;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OjB9asnCvrlYY1H3KBKa4mQjW/r/twV+ex4UGBBjMLo=;
	b=Hf6cFJyKEmn2/2txF6RwPET8emLHOXsmRkSOYu8NPFuATtO4h99keAS1gnuj+l+cC/Pz
	 VQQnrtBofmaoe1GAinTGjQNAyENXUMRYjN0rd1y7hvUTOOIpDSBClgQoS1ewau+0f8IH0
	 Ln9eRCtsWLe3BFYmOmGOMLRqwWhVwQLSwap5sWmUIo68D7VfCyf94fzloGo+EISdvhZXt
	 ed5cQKQKC1ZiBFBmDOSGnw6ix99W/NMqn8PFATVEPU4udgtnt0WTWnZtwASz8PXtKyLxT
	 ee9ChXmM2hg3PtU0owHRBXxeZ0xejbztCc1ExpsX6WxlxB1orO0u+R+ZQDqg8eNPeTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798012473;
	bh=OjB9asnCvrlYY1H3KBKa4mQjW/r/twV+ex4UGBBjMLo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VRyrKx0pv2XC79qmwHEfHcqP040Ga216sWj4rcFYd42pT4QO6OIo0OGCWde8lzueA
	 DS/uebxsdRlGnLbcABvTqG0ZUL+0czh+ID0lxZF4nxgNARPMfzJirWs87bVYirbtQA
	 tke2SY9YO7DTAibY30uUjt00WX1PgjgHAwoNgzqR8e5bnvyk6srGy11wVQwXELISkw
	 saSc9YCoZgD7LFaAcmDnkpucU7lXh2qH/dKnzej973ymOFgafrJ4CdQihuSWmFxJJD
	 G/+fafjpB5CxyAdX/PRIY0zab/R6uS486RLvh/552YGdo6d9ETWTgQ67hB6gWftHNc
	 IQeuNfjXZb2gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5BD380F07;
	Wed, 23 Dec 2026 07:54:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 86728105
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 783B560A9A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nqTSvgji1RQJ for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 07:54:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 56975608D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=yoSEXh2R
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 56975608D2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:29 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8C7FBC0D605;
 Wed, 23 Dec 2026 07:54:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2D43D6088F;
 Wed, 23 Dec 2026 07:54:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2A322103C1941; Wed, 23 Dec 2026 08:54:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798012466; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=OjB9asnCvrlYY1H3KBKa4mQjW/r/twV+ex4UGBBjMLo=;
 b=yoSEXh2Rd7ibuSBmbG6h/s/fujWRMisbpFv1OHEzL9a/W481b6jydeR+v9L8tPhksXsqBx
 xbDNNrFpjdxE1JW+DVWl1r7vlsFRhQbAxMOeqFWgG8RDUr2ZkKFJElTTRTNL+l0FjI7NiW
 uCYxG3LC/eubRB3qKtDPZjVMZlxIBxYoOsxsVuUQwpuLhWKy9WEyTGAH2+wDNhPn0Ra7Xj
 OH8yoW3KIoXEo4J6NN7j7+XKh23NZjug/5TKlhg6RTzAo4uArwTjECv1CmDdaY8RJQsfxi
 GNd9sF2iq2kiJobAoEFR490q+BbYoJISWGRae33j/ZvA5YU8SR/ySQyo5+t1BQ==
Message-ID: <1fd17b04-7b6a-401d-ba6d-6101bf4e9c43@bootlin.com>
Date: Wed, 23 Dec 2026 08:54:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] mtd: spi-nor: add generic flash support
To: Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>,
 Cheng Ming Lin <linchengming884@gmail.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Tudor Ambarus <Tudor.Ambarus@microchip.com>,
 Cyrille Pitchen <Cyrille.Pitchen@microchip.com>,
 =?UTF-8?Q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/2/26 16:57, Bastien Curutchet wrote:
> SFDP provides enough information to successfully initialize a NOR-flash
> chip. Yet if the JEDEC ID of a NOR-flash isn't listed in one of the
> manufacturer tables, its initialization fails, even if it contains SFDP
> tables.
> 
> Add a "generic flash" to be used as a fallback when the JEDEC ID isn't
> recognized. The initialization then relies only on the SFDP parsing.
> 
> Also add support for parsing the optional 4-Bytes Address Instruction
> Table to be able to support generic flash bigger than 16 MiB.
> 
> Patch 1 to 3 prepare the introduction of the generic flash support.
> Patch 4 adds the generic flash support
> Patch 5 adds 4BAIT support
> 
> Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>

Following this submission [1] adding support for the Macronix mx25um51245g,
I was made aware of this work, so I've given it a shot.

On a Marvell CN10K with the flash in question, this series get the spi-nor
to be properly detected with all the right parameters coming from SFDP :)

I just found a missing check in patch 5 (doesn't prevent the flash from working
though), but for the rest it looks fine.

Feel free to CC me in the next iterations, I can test it on the same HW.

Thank you for this work,

Maxime

[1]: https://lore.kernel.org/u-boot/20261222141512.1520740-1-maxime.chevallier@bootlin.com/

> ---
> Bastien Curutchet (5):
>       mtd: spi-nor: always check SFDP table
>       mtd: spi-nor: ensure nor->manufacturer exists before accessing it
>       mtd: spi-nor: add spi_nor_get_sfdp_header() helper
>       mtd: spi-nor: add generic SPI-NOR
>       mtd: spi-nor: parse SFDP 4BAIT
> 
>  drivers/mtd/spi/sf_internal.h  |   7 ++
>  drivers/mtd/spi/sfdp.c         | 176 +++++++++++++++++++++++++++++++++++++++--
>  drivers/mtd/spi/sfdp.h         |   4 +
>  drivers/mtd/spi/spi-nor-core.c |  35 +++++---
>  include/linux/mtd/spi-nor.h    |   1 +
>  5 files changed, 204 insertions(+), 19 deletions(-)
> ---
> base-commit: ab279909bd433e32668ee80a6a41d2fadc303182
> change-id: 20261104-spi-nor-sfdp-d5aafe788d6a
> 
> Best regards,

