Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E0560A3818
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 06:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=W+tU4OYA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV5TRXau
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5F4840607;
	Mon, 14 Dec 2026 06:31:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ALg3RkStdDLT; Mon, 14 Dec 2026 06:31:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B1142407A3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797229914;
	b=OcocC6Ncmf37/PaKSP5OLsenghGvmeLftM7BZez1Ad4SDYFTQbOYq9SRilImOfLJUqvX
	 prUSZbKKyAL4T2MXkijTO9NQWzglgs0mjL6mZBYwjJUTRUjSOMl4UFCogHbmWC/dBAgMM
	 TUZqI0cMqEKz6yXfeQvm1spzWcPIFkfNUwqfJYTr8Pnr6Roxr71qKCi5rxaMdwl16QpPC
	 iKqP7SE7OJKIe/MHc5kB+yPwYnC0IvNyNboBJ4bnrNe1e+nteaarHJ7Y4W5v2wrVQMtxZ
	 ZO1ZDlL9o10fCxjxTyZpg5GMbwRgsOL6uSOwzz3++msIA+GlW8JQtK45U4Pg/qfDezA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797229914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2Uj936+45C+QbDdHS0gMeuW5WUUEpvVr+llsCCj3jcs=;
	b=OO9kyLMqi1ArMGO9atZHHDXcTelFdgUWuZ9cu4qAP+AVuP4HHwf9OCwVKdZRTn9Hpop0
	 HD669ibhPEU8NPbUBMQjDs2xwLG1mhxeAC0s5nI7QsKfbIuyi3NEgc+CM2Z/+TCxm7hLI
	 qibSqSQOpZf+Trdawk8Tt05N9sAouzFpKTmZmUhw5TYjz3Lz54wimDfccsp2PvarCv7b0
	 lmr+WZOlNkoPUBznIakyBwpow0YcVh3Jdjt1lbwaaKBb55QpYaPmSJgbGzJzpfqOU8S26
	 01+67lOGVIWsHts11+mKRdZsY9w8mTSXeU5tIQFS5oDpzrt8aO/3nm4Ooy/ike48wAw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797229914;
	bh=2Uj936+45C+QbDdHS0gMeuW5WUUEpvVr+llsCCj3jcs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W+tU4OYAkO3aKM8VOZQmTblKNLiWYuhVOABOi39ISlKDhgMJyB2p17hsA4Hbbj22h
	 VEe8Sh8bm07MSdR446BIv+N5pIQBCzKsAHeKoyfcAJ2ADkDDbEYzs5aLnkCP/n8Tl1
	 A2JJwqTorXy6rQKGu27Ui/Pi1mARGnLrXikmOkjUr9amrweTL7+GpCjb1iDNL8RUsg
	 fnzF6+obmz5zIwiw0jvoF6LD1j4wR7XTB+Qcj+NBjT3FK+l8t/VRewalq6YVtxgeXz
	 6ezqcOLvtdFb/0abYtckJFi54kUypNEUEBfr30oVqg7kNs5/Ro2DH3cHoafQD0MKks
	 JynUKiLWz3wZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1142407A3;
	Mon, 14 Dec 2026 06:31:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1235B372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:48:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ECA7E606E8
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:48:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WTxVq0TkjtB4 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 05:48:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5FBF605EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mV5TRXau
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D5FBF605EA
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:48:00 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-3282db206d3so6901578eec.0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797227279; x=1797832079;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2Uj936+45C+QbDdHS0gMeuW5WUUEpvVr+llsCCj3jcs=;
 b=mV5TRXaudS+cXzBcKzqJcFRl7Aj+TK9Bocv7KrQAYBNxZMkblA/ezGvnWkOthriIG2
 DW7gGlNxH6NkZtyBzoO38zqdsoR9QTkjFvW2IUFRRS1WkG5phoXLq4l+QZlFRgzJh9CZ
 ubjTC9Cv5U86T1G8ycR/2HXol1zZ+vOkSPSO9tT9j7K2nX6cxEDnRoSq0c2mx+/1pKHY
 OJWtpiVlN2Q1P/zLefgn3Vmc6O707YZT3xRAjjMzZcVpk5BjFofsUgrRuAP1AeRuyN76
 Fj0nAynuJ3aDrjt/L+GQ+r4Edag9aHfA5wrFKP9bxYuKPGFRPuM5CFimk7AIjI2XmP+x
 kcAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797227279; x=1797832079;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2Uj936+45C+QbDdHS0gMeuW5WUUEpvVr+llsCCj3jcs=;
 b=Shv4tBQkHW3MtmaSTh0pkcNZibKoGjfW5pcih/JQuoqBKoU6LBuuvezgcpQdM90/zr
 Vjo/2lOwxtNQpZju8lsrua/slptmyO6wCHS/ftiEJ8hvqllQpZQkkzrKIoXa9LOdsVdR
 qY0mIOcjIp6ZvyZRNF0KuwIkuIPBy2pMmLTFFKZV6uMg5mLEqQumt/OqrlI5bjm2cm5M
 fq+ZSIlc+W7AdBOp+MU9AXR88JIAKxQyXOdtBsZurwUCzKu+68HQ6NQT7P62db1nMqX8
 2vwMOZ4zNjZdvHAvsYcTEPnFcPonKQysf22dciCH+dKDA/1D41gKd+UEFoP1t718deVu
 GmmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHhZIwJX0LYYr3cLUb7AlI4XFTKKa0zp9UIcJPN/HPUG8j6DUYgF3ogLiBLHWyDLgK3jc/fLMQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEeGMo9+d3XlM0EqOX7OECvjuBrbgPOocACFRQrgFShKr/R/U4m
 T+xmOtZnG8Yf5dANMY/kMQWTGjmxQSH+u1IK4WVgH4WWXrpdq8TatI9m
X-Gm-Gg: AZFdTZf2aXMXSaLlajD37OYdsdpMTOjjmyAkgxEuPmc0RPyUPsstWYLfEV7XzOn+3G9
 grLSdU2vr756qBzwOHHKDB0g9A+GBsnN/AO/svI9R44OTeJkQURHTGkWRhZuhUu4yNV+FIdN3/C
 s1IShdKa3v7hSaydrX02DE99lDtWAnYP/WYyKxPUKbIq+cY/1ty1++mjke9q3G5bu/qXh6U8gix
 1trXDe/H932nvqJf7lgsGZyvGcFGenCD9OG/74efTmI+TlNIaBNiU1Mq0y7GBTehEefHBrQxwNn
 KiJpTLBmgWes313dlC6+oTIQF3cYPXnEsVjBbBFntmkSj/in5pkSoG8J2s30V+bBuAkDJs5GDQL
 K5KhreOwmVXoaBPBX0uExSceAuUUB9uQ2XgKcNi5orKm8pVOpsnNTCO5Rp1gA+p8fqg3l29UfWM
 lyEHxh4unHK9lQw/iCHKjDJaAGdYo1Q849N41Ukn9wen1PB9zfv11t4RNt97fkAoZwqJohxQUjE
 twZwxfpP8GuylWfe+UvgMjWnYNwFC6InxZd+mHezw6fiOfPlikfHJSIiBklKGja6d32lI+NSs0D
 O5eXL6v0HSx1c2tK8g2//GaND9sQDw==
X-Received: by 2002:a05:7301:5f04:b0:386:cf0c:8482 with SMTP id
 5a478bee46e88-389fc959539mr6652098eec.24.1797227279333; 
 Sun, 13 Dec 2026 21:47:59 -0800 (PST)
Received: from [0.0.0.0] ([20.89.104.82]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7288d2bsm25881474eec.3.2026.12.13.21.47.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 21:47:58 -0800 (PST)
Message-ID: <5867cd6c-8e8c-4dd2-bb7e-18b3da0b0e1f@gmail.com>
Date: Mon, 14 Dec 2026 13:47:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] net: spacemit: k1: add Ethernet MAC driver
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org,
 u-boot-spacemit@groups.io, Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, Jerome Forissier
 <jerome.forissier@arm.com>, Huan Zhou <pericycle.cc@gmail.com>,
 Guodong Xu <guodong.xu@riscstar.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 David Lechner <dlechner@baylibre.com>, Raymond Mao
 <raymond.mao@riscstar.com>, Eric Chung <eric.chung@riscstar.com>,
 Yixun Lan <dlan@kernel.org>, James Hilliard <james.hilliard1@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, E Shattow <e@freeshell.de>,
 Dave Klotz <DaveWK225@protonmail.com>
References: <20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com>
 <20261129-b4-k1-emac-v4-1-3df1a62ad0bb@gmail.com> <ax694sJD5OCoikWd@pie>
Content-Language: en-US
From: Zixian Zeng <sycamoremoon376@gmail.com>
In-Reply-To: <ax694sJD5OCoikWd@pie>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 06:31:53 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/13 23:46, Yao Zi wrote:
> On Sun, Nov 29, 2026 at 02:14:02PM +0800, Zixian Zeng wrote:
>> Add Ethernet MAC driver support for the SpacemiT K1 SoC. The driver
>> supports RGMII and RMII interfaces, synchronous transmission, and exposes
>> the integrated MDIO controller through the MDIO uclass.
>>
>> The register definitions, descriptor layout, MDIO protocol, RGMII delay
>> line handling and hardware initialisation sequences are derived from the
>> mainline Linux commit bfec6d7f2001 (net: spacemit: Add K1 Ethernet MAC).
>>
>> Link: https://lore.kernel.org/all/20250914-net-k1-emac-v12-0-65b31b398f44@iscas.ac.cn/
>> Tested-by: Dave Klotz <DaveWK225@protonmail.com>
>> Tested-by: Yixun Lan <dlan@kernel.org> # MusePi Pro
>> Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
>> ---
>>   drivers/net/Kconfig            |   1 +
>>   drivers/net/Makefile           |   1 +
>>   drivers/net/spacemit/Kconfig   |  14 +
>>   drivers/net/spacemit/Makefile  |   3 +
>>   drivers/net/spacemit/k1_emac.c | 920 +++++++++++++++++++++++++++++++++++++++++
>>   5 files changed, 939 insertions(+)
> 
> [...]
> 
>> diff --git a/drivers/net/spacemit/Kconfig b/drivers/net/spacemit/Kconfig
>> new file mode 100644
>> index 00000000000..76784eff269
>> --- /dev/null
>> +++ b/drivers/net/spacemit/Kconfig
>> @@ -0,0 +1,14 @@
>> +# SPDX-License-Identifier: GPL-2.0+
>> +
>> +config SPACEMIT_K1_EMAC
>> +	bool "SpacemiT K1 Ethernet MAC support"
>> +	depends on TARGET_SPACEMIT_K1
>> +	select DM_DMA
>> +	select DM_ETH_PHY
>> +	select DM_MDIO
>> +	select PHYLIB
>> +	help
>> +	  Enable support for the Ethernet MAC integrated in the SpacemiT K1.
>> +	  The controller supports 10/100/1000 Mbps links through RGMII and
>> +	  10/100 Mbps links through RMII.
> 
>> Its internal MDIO controller is
>> +	  exposed through the driver-model MDIO uclass.
> 
> This seems too detailed for the Kconfig help.

Agreed. I'll drop the last sentence about the MDIO uclass and keep only
the link capabilities.

> [...]
> 
>> diff --git a/drivers/net/spacemit/Makefile b/drivers/net/spacemit/Makefile
>> new file mode 100644
>> index 00000000000..ca595ddfc9a
>> --- /dev/null
>> +++ b/drivers/net/spacemit/Makefile
> 
> [...]
> 
>> +static void k1_emac_advance_rx(struct k1_emac_priv *priv)
>> +{
>> +	unsigned int index = priv->rx_index;
>> +	unsigned int first;
>> +
>> +	/*
>> +	 * Multiple 16-byte descriptors share a cache line. Do not clean that
>> +	 * line while DMA may still be updating another descriptor in it. Return
>> +	 * descriptors to DMA only after the complete cache-line-sized group has
>> +	 * been consumed.
>> +	 */
>> +	if (!((index + 1) % K1_DESCS_PER_CACHELINE)) {
>> +		first = index + 1 - K1_DESCS_PER_CACHELINE;
>> +		for (; first <= index; first++)
>> +			k1_emac_prepare_rx(priv, first);
>> +
>> +		/* Complete descriptor stores before cleaning the cache line. */
> 
> This comment seems a little misleading. Stores to the descriptor are
> of course overlapping with the later flushing, thus would be naturally
> ordered.
> 
> But I think we do need to keep this mb() to order the flush of the
> buffer before starting the engine again. If my understanding is correct,
> please fix the comment.
> 

Yes, you're right, that was a careless mistake.

>> +		mb();
>> +		k1_desc_flush(&priv->rx_desc[index]);
>> +		writel(1, priv->base + K1_DMA_RX_POLL_DEMAND);
>> +	}
>> +
>> +	priv->rx_index = (index + 1) % K1_RX_DESC_COUNT;
>> +}
> 
> [...]
> 
>> +static int k1_emac_send(struct udevice *dev, void *packet, int length)
>> +{
>> +	struct k1_emac_priv *priv = dev_get_priv(dev);
>> +	unsigned int index = priv->tx_index;
>> +	struct k1_emac_desc *desc = &priv->tx_desc[index];
>> +	u8 *buffer = k1_tx_buf_at(priv, index);
>> +	unsigned int retry;
>> +
>> +	if (length <= 0 || length > K1_DMA_BUF_SIZE)
>> +		return -EMSGSIZE;
>> +
>> +	k1_desc_invalidate(desc);
>> +	if (desc->status & K1_TX_DESC_OWN)
>> +		return -EBUSY;
>> +
>> +	memcpy(buffer, packet, length);
>> +	flush_dcache_range((ulong)buffer,
>> +			   ALIGN((ulong)buffer + length, ARCH_DMA_MINALIGN));
>> +
>> +	/* Clear stale state before handing the descriptor to DMA. */
>> +	writel(K1_DMA_STATUS_TX_DESC_UNAVAILABLE, priv->base + K1_DMA_STATUS);
>> +	/* Complete the W1C write before asking the DMA engine to resume. */
>> +	readl(priv->base + K1_DMA_STATUS);
> 
> Why? It seems totally correct if it completes after we prepare the
> descriptor, and it's already ordered before the write to TX_POLL_DEMAND.
>

True. I agree to drop the readl(), since the following writel() called __iowmb().

>> +	desc->buffer_addr1 = priv->tx_buf_dma[index];
>> +	desc->buffer_addr2 = 0;
>> +	desc->control = FIELD_PREP(K1_TX_DESC_BUFFER_SIZE, length) |
>> +			K1_TX_DESC_FIRST | K1_TX_DESC_LAST;
>> +	if (index == K1_TX_DESC_COUNT - 1)
>> +		desc->control |= K1_TX_DESC_END_RING;
>> +	desc->status = K1_TX_DESC_OWN;
>> +	k1_desc_flush(desc);
>> +	writel(1, priv->base + K1_DMA_TX_POLL_DEMAND);
>> +
>> +	for (retry = 0; retry < K1_TX_TIMEOUT_MS * USEC_PER_MSEC / 10; retry++) {
>> +		k1_desc_invalidate(desc);
>> +		/*
>> +		 * OWN is cleared before transmission finishes. Descriptor
>> +		 * unavailable is raised after DMA completes the packet and moves
>> +		 * to the next CPU-owned descriptor.
>> +		 */
> 
> It sounds that it's redundant to poll against desc->status, right?
> 

You're right. OWN it is logically implied by TX_DESC_UNAVAILABLE.
But it has another usage, when the descriptor is still engine-owned,
the polling loop does not issue an MMIO read because of short-circuit.
But it introduced the k1_desc_invalidate(desc) operation, hard to say
if this better for performance. Happy to drop it.

>> +		if (!(desc->status & K1_TX_DESC_OWN) &&
>> +		    (readl(priv->base + K1_DMA_STATUS) &
>> +		     K1_DMA_STATUS_TX_DESC_UNAVAILABLE)) {
>> +			priv->tx_index = (index + 1) % K1_TX_DESC_COUNT;
>> +			return 0;
>> +		}
>> +		udelay(10);
>> +	}
>> +
>> +	dev_err(dev, "transmit timed out (DMA status %#x)\n",
>> +		readl(priv->base + K1_DMA_STATUS));
>> +	return -ETIMEDOUT;
>> +}
> 
> [...]
> 
>> +static int k1_emac_mdio_read(struct udevice *mdio_dev, int addr, int devad,
>> +			     int reg)
>> +{
>> +	struct k1_emac_priv *priv = dev_get_priv(mdio_dev->parent);
>> +	u32 command;
>> +	int ret;
>> +
>> +	if (devad != MDIO_DEVAD_NONE)
>> +		return -EOPNOTSUPP;
>> +
>> +	command = FIELD_PREP(K1_MAC_MDIO_PHY_ADDR, addr) |
>> +		  FIELD_PREP(K1_MAC_MDIO_REG_ADDR, reg) |
>> +		  K1_MAC_MDIO_READ | K1_MAC_MDIO_START;
>> +	writel(0, priv->base + K1_MAC_MDIO_DATA);
> 
> Won't this register be cleared by the MAC later after completion of the
> read? Is it really necessary to clear it explicitly?
> 

It is a carry-over from the Linux driver with no documented reason.
The MAC latches MDIO_DATA when the transaction completes and we only read it
after START has cleared, so the pre-clear is not needed for correctness.
Passed mii command test, I'll drop it.

>> +	writel(command, priv->base + K1_MAC_MDIO_CONTROL);
>> +
>> +	ret = k1_emac_mdio_wait(priv);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return readl(priv->base + K1_MAC_MDIO_DATA) & 0xffff;
>> +}
>> +
>> +static int k1_emac_mdio_write(struct udevice *mdio_dev, int addr, int devad,
>> +			      int reg, u16 value)
>> +{
>> +	struct k1_emac_priv *priv = dev_get_priv(mdio_dev->parent);
>> +	u32 command;
>> +
>> +	if (devad != MDIO_DEVAD_NONE)
>> +		return -EOPNOTSUPP;
>> +
>> +	writel(value, priv->base + K1_MAC_MDIO_DATA);
>> +	command = FIELD_PREP(K1_MAC_MDIO_PHY_ADDR, addr) |
>> +		  FIELD_PREP(K1_MAC_MDIO_REG_ADDR, reg) |
>> +		  K1_MAC_MDIO_START;
>> +	writel(command, priv->base + K1_MAC_MDIO_CONTROL);
>> +
>> +	return k1_emac_mdio_wait(priv);
>> +}
> 
> For MDIO stuff, I noticed there's a "MAC MDIO Clock Division Control
> Register" in the TRM, but it isn't configured in this driver. Why?
> 

Uhh, It's carry-over from the Linux driver too: k1_emac.h defines
MAC_MDIO_CLK_DIV but never writes it, so both rely on the reset default.
Should I program it explicitly?

>> +static const struct mdio_ops k1_emac_mdio_ops = {
>> +	.read = k1_emac_mdio_read,
>> +	.write = k1_emac_mdio_write,
>> +};
>> +
>> +U_BOOT_DRIVER(k1_emac_mdio) = {
>> +	.name = "spacemit_k1_emac_mdio",
>> +	.id = UCLASS_MDIO,
>> +	.ops = &k1_emac_mdio_ops,
>> +};
> 
> [...]
> 

Best regards,
Zixian

