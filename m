Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6799A606A325
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ujDdcdcb;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=N8ZuQCFl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C4BA404EC;
	Mon, 30 Nov 2026 06:57:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E4mYuMs4UwAT; Mon, 30 Nov 2026 06:57:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9784040561
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796021836;
	b=r1lDxYOVWq4DNmdw51jRm+nz6qFLB6bINP4noTPWQUSr1e6bZGZSykUdFZoYDdwUBO5a
	 hGmmtPssf7uPrb0tFfXL/1mnsZVQq62k79wSWYwSi8KZdeNrWVMdNoDekWgKJXTvqwFlS
	 cWcQgQJwfKXgtEI0ofLj8VoBHj8ltPiYfRcLlXlXdgam6wqPCDtVzbEwrGHSnXifAfesk
	 NoqVB6NW/Fhb9srM8V51AIDnPNnXFrrY+BHDWtL1Oj3cvNBAQgBUZ3VmMNLpaxnsSdxh5
	 8cQWiXgm192Tp4VsZr+EjcOmb+Sg32vmCm43hWJkAhOJ6EcQiCILO1QG4feOdAQ2wVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796021836;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gUem1KhSgnckNuuCNAZQQSGq0iZRtKJ7kxhHq3++nLA=;
	b=CgGH5mtOp8sKPOVZEd48sBmCB7zhVYK7VqnXDIdqqLX65TpaAjv9fio/YzpD0spr4Vbu
	 Qd96WmJoJQQRoPF3ZF5uHpqyWhT8efIwawij0KbjTm9vMGH1QPH6qHxm6UYqsVKC5Aiul
	 GFYJe66aN2LjM3aGDc/wM6uq33g9uId/+WwZpjSnbk2YQgLlk2fSEWxd2fHH8UiAw2HNf
	 hFEpkfaQS3xY/G9USlf5jH+TGqe8qaK7221Tgat75mrkf/REEBobmDPSW3dhqcguqICNx
	 Zuk1IkwE3allErJPOrCBg1lb8+MSIoCn2yrHKU30hmkeVBA4ZLOB1uj/kH+BTTiYJyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796021836;
	bh=gUem1KhSgnckNuuCNAZQQSGq0iZRtKJ7kxhHq3++nLA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ujDdcdcbiEQRu9OIobLluBE1kE73athtxm6+A9xL2qJ4o3fduZe4QtIHC6ZfoLSbL
	 S+QdKqJ+VlBBMgYT/wI9WYclCZm4aoH/TIfZBp+MyHoYeCU5zlMZrpQSD8ndpBQlXY
	 vanFxQFEgfcipxnTcX836ADvBVFY8yx2HxrgSU6OdHpnmP5+rJWOyLRh8Wustsc49m
	 kylHwG5SS1h+lIX9GhXgqgqvuCq7RVJCCLj0eUnI/OLNiWCS5NhNE3fkl1MMIjD1qc
	 LBVEFnPOYBIg6gwE16sJJliFOKmlulF/jMaxZT8OgYwsZ6bMqGx9BtsbwPQyrQ73Ab
	 0T0/xmvnQ8InA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9784040561;
	Mon, 30 Nov 2026 06:57:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DBBD373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:57:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 60EEC40099
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:57:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5yFCpzRTDatk for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:57:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5629640098
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=N8ZuQCFl
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5629640098
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:57:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3CDAB10CF0A; Mon, 30 Nov 2026 07:57:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796021825;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=gUem1KhSgnckNuuCNAZQQSGq0iZRtKJ7kxhHq3++nLA=;
 b=N8ZuQCFljyy3L9SncivtjGqtbOL0v4VY84VpIpBbJOjes0XV+H1US8/qY0MtYKjIj2N2dd
 VTHAeeS2BR11oofER7XTQA9fzYk7ueHK5FaLkgMcp42mqcIZkWQY5rQpQQB0F4lILixK9i
 Bf7/9+Z4g6mi0tU9drf4ACa9+NE0xqwLrPwrTRiuX3wlmBV4dM6djKS9puDb+88+dBCoOC
 2Tzls4A+gOfbf6pkU8mEih/CCD0C4t/TuqBfiMFiFk2rg8Ki3nitFXeQfN0ze+vd7/meZu
 AN5Zq6QqbhNl/iJ1+6QbV3YX+y16u0qhCfHDV9WrjA19GpUGmy5lbek3QPRsIw==
Message-ID: <227e3964-a96d-eb0c-e42b-17e6430b6d01@nabladev.com>
Date: Mon, 30 Nov 2026 07:57:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v2 1/8] i2c: mediatek: align DMA buffers to cache lines
Content-Language: en-US
To: Carlo Caione <ccaione@baylibre.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org, Chris Chen <chris-qj.chen@mediatek.com>,
 Simon Glass <sjg@chromium.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 David Lechner <dlechner@baylibre.com>, Julien Stephan
 <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>,
 Lukasz Majewski <lukma@nabladev.com>, Macpaul Lin
 <macpaul.lin@mediatek.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261123-ccaione-upstream-mtk-g720-i2c-v2-0-7d3f843db7ef@baylibre.com>
 <20261123-ccaione-upstream-mtk-g720-i2c-v2-1-7d3f843db7ef@baylibre.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261123-ccaione-upstream-mtk-g720-i2c-v2-1-7d3f843db7ef@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Carlo,

On 23.11.26 11:22, Carlo Caione wrote:
> I2C message buffers may share a cache line with unrelated data.
> Use aligned bounce buffers for DMA and invalidate the RX buffer before
> copying the data back to the caller.
> 
> Fixes: 9ad71f63401b ("i2c: add support for MediaTek I2C interface")
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>   drivers/i2c/mtk_i2c.c | 28 ++++++++++++++++++++--------
>   1 file changed, 20 insertions(+), 8 deletions(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
