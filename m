Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F1E606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MZZcvj8s;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gaudOwOY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B366E80BDD;
	Mon, 30 Nov 2026 07:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lubrwaLnaKSJ; Mon, 30 Nov 2026 07:19:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE401806E1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023165;
	b=tfgfQeyP8q3g5KhZslj/zfQJ5/qUBqFLp3+IPUA7MY/XaC+JRsXZz9jZLHjl7bI6ksn7
	 H3XgBOxCgUl+KQbNMvAQrH0MHm2JVbNLzTTfWzOx0U7nsmdjCSVVxJspqbc30UNxHK+M0
	 eW1Onts7eVVA9AZK5jVlvZ3vJDSBZ4z6iD3Y5arGPIUAMO6n5koTR1lkOWvfuIz+Q8OsM
	 7vM4E3Y/TJGpPp3DVTWDnFjVS54MnGMPyZNecSl49Y9e8/i34dO+N2QHKUgNlO1xblMnZ
	 APA2LZuyjlhrsvvMr2mN4tImKjRrq5+qCbAlJxWux5XLelZZ9NInF+Cacntn9nALyRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023165;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:References:From:Subject:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iYJLRF0JyzZURMXDeRKiafwuDvDj8Nu24irlVUcZZMU=;
	b=YkrkaYkX3UIV7acWL9ITudoj461dOF70ptDYnPPXOEUM9X7zL10ARUElGOHZkZVtRWO8
	 k3oMYX3N1wmM7w5y5VuuwGkweN85LEgbp6Fy36C36leOlf38EH9k/c0e0E3BugHJzs2UX
	 ABGqAfkIZWr6eUvZxT1e0YqvC+zbL9UMZ2EfX/wA2DI/Mz0kTUDUO0ZKAf/072wFB5tKs
	 I6ILPExd7yHwzv9s85kl1oVud1xGGkXkrwWkiqdYLj3VMKdQZT+W3vxWOBJmMOWrYhIE2
	 CdNSDDFSLVJrTgGJcLkesRymtS1uAeK4pQ9mXBYGPhfE1Bmh5Y51lJuT4XTR6IU7ALA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gaudOwOY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023165;
	bh=iYJLRF0JyzZURMXDeRKiafwuDvDj8Nu24irlVUcZZMU=;
	h=Date:To:Cc:References:From:Subject:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MZZcvj8syjhbZomyQRo1cXSe35Bsy3nvsSeBAGAmr/RJvNu3TQOmy8T69fI00gId4
	 Z7HsPoW+GUgA7Vl3zs5gqvdUZ0aQMhLNA/N+lLyi2eUxXrDhydMVm021NdlBM9mRTO
	 92YXgPDLge7KvUqAE9EStOwiQBZL67oSw8mM92E78s69t5GoDn53FedntrhOsuISIM
	 c0xs1ZTczU12gRzrL6R+CI7jWHEWOfhXQmQTLEO44QvYlFeCd/j1Dnh8OsPS1ivl4X
	 yd0V/OQ85fusApG/EElt6U7OTspqDuB8PPjsbHfbi/9M4L3NOtZi+Kd/fKSdj2918e
	 W7gReyDez8HgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE401806E1;
	Mon, 30 Nov 2026 07:19:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C96B8D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:19:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AF569806E1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:19:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ILUHWEAzc5Jr for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 07:19:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 98F5780284
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=gaudOwOY
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 98F5780284
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:19:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DCDEF10D120; Mon, 30 Nov 2026 08:19:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796023156;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=iYJLRF0JyzZURMXDeRKiafwuDvDj8Nu24irlVUcZZMU=;
 b=gaudOwOYYVC1YFfK1dMoOXK1k0VsPk3/C0DQZyinrHy2vFQk0eHP3rRYJiTjhOxJ/4P/5j
 uYqvXcOrNmQvHKLvV5rTs6j4SROAQSiYDGRuuV/N0qQSijcmtkVTSxLXbL0qec9csIUqBm
 DIBZWNORDhNNXf1jh40Cge7dNoiTjp54zaWS3fn4UFSAEwqowWtiiOoMtzm7UijiEVHLxY
 YHjm6o0trKECdjtHKoPEM5ePvtiT9xdUFLvU0sT9kFI44aRWIaJjPopkFL8068eqd4405b
 beuEAj/aJjhaRCEsAmN3yiL0yOO3F/I2WfhUHr7ZgJ/4YOhEP0whu9VeZosJDA==
Message-ID: <0ad12d83-83d2-102e-4bf2-df4a504cc30d@nabladev.com>
Date: Mon, 30 Nov 2026 08:19:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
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
From: Heiko Schocher <hs@nabladev.com>
Subject: Re: [PATCH v2 0/8] Enable I2C on the MediaTek Genio 520 and 720 EVKs
In-Reply-To: <20261123-ccaione-upstream-mtk-g720-i2c-v2-0-7d3f843db7ef@baylibre.com>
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

Hi mediatek maintainers,

On 23.11.26 11:22, Carlo Caione wrote:
> The Genio 520 and 720 EVKs share the same I2C wiring: an MT6375 on
> I2C4 and an RT1715 on I2C5. Add support for the MT8188 I2C controller
> and enable both buses. The series also fixes clock gating, pin pull-ups
> and DMA buffer handling.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
> Changes in v2:
> - Split the DMA buffer alignment fix from 36-bit DMA support. Put the
>    address-only probe fix before the new controller support.
> - Correct the MT8188 timing calculation and limit the clock divider to
>    its 5-bit range. Reset the DMA handshake for multi-message transfers
>    that do not use the combined write-read mode.
> - Give each MT8189 I2C clock wrapper its own compatible and gate table.
>    Use the MT8188 fallback and an explicit clock divider in the SoC DT.
> - Set I2C4 and I2C5 to 400 kHz and match the Linux pin group names.
> - Link to v1: https://patch.msgid.link/20261118-ccaione-upstream-mtk-g720-i2c-v1-0-916dd6cc8d1a@baylibre.com
> 
> ---
> Carlo Caione (8):
>        i2c: mediatek: align DMA buffers to cache lines
>        i2c: mediatek: skip DMA for address-only probes
>        i2c: mediatek: support 36-bit DMA addresses
>        i2c: mediatek: support the MT8188 controller
>        clk: mediatek: mt8189: index I2C gates by wrapper-local ID
>        pinctrl: mediatek: mt8189: fix the I2C3-6 pull resistor offset
>        arm: dts: mt8189: describe the I2C controllers and wrapper clocks
>        arm: mediatek: enable I2C4 and I2C5 on the Genio 520 and 720 EVKs
> 
>   arch/arm/dts/mt8189.dtsi                  | 150 ++++++++++++
>   arch/arm/dts/mt8371-genio-common.dtsi     |  32 +++
>   configs/mt8189.config                     |   3 +
>   drivers/clk/mediatek/clk-mt8189.c         |  38 ++-
>   drivers/i2c/mtk_i2c.c                     | 375 ++++++++++++++++++++++++++++--
>   drivers/pinctrl/mediatek/pinctrl-mt8189.c |  16 +-
>   6 files changed, 582 insertions(+), 32 deletions(-)
> ---
> base-commit: fdc9a05c74e01db407e538ebf7024eb9e332e0b8
> change-id: 20261118-ccaione-upstream-mtk-g720-i2c-12986a67bfeb
> 
> Best regards,
> --
> Carlo Caione <ccaione@baylibre.com>
> 

This patchseries is assigned to me...

I have reviewed the series and given my Reviewed-by on 1-4, the i2c
driver changes.

5-8 touch drivers/clk/mediatek/, drivers/pinctrl/mediatek/ and the
mt8189 dts/board files, which are not my area...

Can I pick up the whole series for u-boot-i2c next, or do you have any
issues with one of patches 5-8 ?

If okay, I can pick up them, or may you want to pick up patches 5-8
on your own? Or you may want to pick up the whole series, all works fine
for me...

Thanks!

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
