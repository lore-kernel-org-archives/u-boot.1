Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0B3606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xUy4KjQD;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=K+yDsh8E
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 467FD605F7;
	Mon, 30 Nov 2026 06:59:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FAbWjUqjBAjE; Mon, 30 Nov 2026 06:59:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A4FCC60600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796021961;
	b=d8/bZ9lEeGlwQ+sFdgt7RRKhQTxPqiyydTi8yHe7++QwlnBYgao0K4TXH9ajx6VMNG2H
	 caTxxietbN3510qA5ZWHb0YrjQJg95eQq+LY0tGy7PbBfg4dnL0KNZLPs+cOeqcN/HWxq
	 F4662dW78pM9mdUes1mzFCNcb0AXKWfdcsUn88haSSOL3D4SK3bMHFxrgUbt/yASIL00U
	 1A5NFMbcS4I8zuFWsH4M68ajqLXqPrvsZTbgyvGcJDRqetngOC8psYF2G/vkFuxaFIMWY
	 pcweWiAVqDnksqi9nQejFw3duJ15wX/LLWey1Do9fxqQFeirkoEgdziZNBG/mZ/+8OA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796021961;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=I0dvZ0/LdG3q+/kRa5rDb5Wzyg46ivTuARJXISHv++k=;
	b=AVZLaJPEMFr8r/gFzdbiNVru9eq/K5uqkDaTTjGekmBOh6X6NseaNJ4Pz5sDMFpxNd0p
	 oU99GmBYnuVuPX8O4Dq41UCfxGOiRC4QmlUPlwKQj0SPGPKjZJ8kqfbR4u8St6VOrLFKS
	 vn746Y6Ni3iESWJkEHtsed9LPlE7z0A0CV2g9sX0i8ZJiLhT00yp7BNIol25ANlLBcKA+
	 hsyW5r2HlNvLFGl7QyYqUMre1Fh+zRu9JQsc9nMoSrh4U31+c1v6dDhaZuMZZukcfYVyo
	 0nS7OFC4f6zKw3UNfFmtHpzr/vPxNLKH3OA8RR8+qVV1PoXw4vzP7p7K9Hoc3trkDPA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796021961;
	bh=I0dvZ0/LdG3q+/kRa5rDb5Wzyg46ivTuARJXISHv++k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xUy4KjQD9i6rs1P/vCJVMlExkPxspQRHuQldWppoOw3OzU3UF00JaAgRcWXvriCgW
	 UyN/M90Mz9SIS8wzSsgK6ouXS+OS46Djg3w+5WP0GNBkar0Sb/JA0RBGVefNsW90hu
	 F3TNv6e9KLMPeF/r9SLBgLnKxjDgnilrwSyilfdYhxp/GKE/zoT+dbkQ98eNNEIcH7
	 h1TKN9PEvZ3cz81slSNGqSN0yQhltHUZpN4iYvnNmP2McnXz7uFBl48zTneMI0VTdt
	 HIEX66k8qpcpbYlTXqJR2ppTuYmRSczGGNa3R43TpWUUWrvQ3O7raE1hg3auiEsWlI
	 iTnNDycQemfTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A4FCC60600;
	Mon, 30 Nov 2026 06:59:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2450E2BD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:59:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0B04640099
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:59:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hL-Pd7x7rtfs for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:59:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 49F8940098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=K+yDsh8E
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 49F8940098
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:59:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A8E7710CDAB; Mon, 30 Nov 2026 07:59:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796021952;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=I0dvZ0/LdG3q+/kRa5rDb5Wzyg46ivTuARJXISHv++k=;
 b=K+yDsh8EMK9pxTK/xh4MJL+4rum1oTmTSfHSTnN8AbUKHQAbJ+7O5+0aWNrvm797K/Lqfp
 xJA6SoCXP0b33jB0cXBw0CDLK4ptLGgYUG7RM0Cpw3px9MpM2Eo7ApR6L9ME4+x0FzUjTo
 YZsfNhJxZbibDeYKXdjDo1iatBe5GmVE9DOg0N4ecxlPOMcbQkdE6Djt8082IFidMiuOaZ
 zo106cd8z5cbbPvNxKtF3AiJtd+IY2SmnpwwrWPefuOrF7joE9VhmXyZqnWUsN85xe6ZvW
 1Fl/ZVJZpeJxSBEKGHoAMRNPgvy08SGBxVob2VzEHSHIbxYbp5mPGyPqrHNOGQ==
Message-ID: <1cccb0d1-f6a1-36a8-a9e8-513f49e200d9@nabladev.com>
Date: Mon, 30 Nov 2026 07:59:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v2 2/8] i2c: mediatek: skip DMA for address-only probes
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
 <20261123-ccaione-upstream-mtk-g720-i2c-v2-2-7d3f843db7ef@baylibre.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261123-ccaione-upstream-mtk-g720-i2c-v2-2-7d3f843db7ef@baylibre.com>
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
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Carlo,

On 23.11.26 11:22, Carlo Caione wrote:
> The driver sets TRANS_ADDR_ONLY for a probe but still starts DMA with
> a zero-length buffer. On the Genio 720 the probe succeeds, then the
> next read times out. Start the controller without DMA for these probes.
> 
> Fixes: 9ad71f63401b ("i2c: add support for MediaTek I2C interface")
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>   drivers/i2c/mtk_i2c.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko

-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
