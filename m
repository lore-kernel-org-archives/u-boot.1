Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6504606A327
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 15:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=03zd23WL;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=DFo1UrMn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECFEB60622;
	Sun, 13 Dec 2026 15:47:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FrtQaIndREoR; Sun, 13 Dec 2026 15:47:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B9F376060D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797176859;
	b=rz8AyUogutL4Z4P1tca2qAYJFJErVw9Z0gelYFl2IWkuUJV6YDjHHA3Ko8tfsn+COMFA
	 QrmYQ7rH7v2+Fly62ta7UD5Z8ceZQ5IRohJA/NtWIHJJTmbRQIFPlUCGnkh2r1yEndxIj
	 vFDyR4EPFwOUeTt9qbkrIdZt/aHUa7COM2PsoOUYp+uNutxTeMk9qBEL/YyFzT0NPZN1b
	 IsS/zfPkGZIBpq+XmJbUa7IPAZIhrE7HSQQdw9yl71TE1+VofT6Tl2wVUv1LvnCvCUCaK
	 HmKQ/3M/RFR+7r2v8l/XvITgWKvwOO+LFGqK3RVGvjA6fMsLtfHbGcqszAKaqK1sAjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797176859;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=i5G6m4dbCD40yDMQyUSWvQPmVtOekosI6OgZQn1PZ7o=;
	b=XGyLmogDxNBkTPqA5nIvDElqX3iYEccC8x1+uzu2yg6HjgObINb1l3WwuxJuWb0PXf6i
	 ZskAwAwRqYuhXK2QO0b8tvEg+xTQa4tFv7YKmagR3XeS43LoVawLJ3Nh84bs9cHGLIX5w
	 IeBO47ksRkqBcOY1V9zkDUWi7vIwOEJIGLkQq/9zw+7FHRMdDteeWVZh1nDXSY9xOLPg1
	 C6SNW3qBLFJ8H6lsrJP9fihoNq9GT1DacblmpbkGAVR0r5mvCY4eJYXmiolsTx/YOHfHu
	 +Ej6w2FcL6UxhZ/bTfssXGgrBrrLRIMZnSLr/puaoJ/BbFlFSOA+U+0CYltCN6L1Umg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797176859;
	bh=i5G6m4dbCD40yDMQyUSWvQPmVtOekosI6OgZQn1PZ7o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=03zd23WLKLOn6WgK+Q1rE9oqdHf3jGhHSYfBuDLaHdmvHoXp1Zcss54nE4fmwfHjZ
	 Z9RnQJJeO0uY4yW2x7FJlWN9TDb6sMLh4wUm1rYB8oykL95l4z2V3mgh/i7G81d63X
	 lZWgK8yAtPQLtRnxwlOYo2MjoXaspefms4qf7MW1QINauxG+qjH7gMWw+477xR0Bs/
	 tQFPQeNre8wQhQtJ7mNTeHaqiL81/ydIHgB3zQBenJw443UwwWajhD8uP0q3iFsD/5
	 37rQNV3cVDWQ3crkCvmPEbpaNbEOIVvbJXhJypSwYWQNK1Y9gAKvxVITHfG3CzLlbt
	 O+N7r5zaEUW3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9F376060D;
	Sun, 13 Dec 2026 15:47:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 73E57364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 15:47:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 59E8080D1B
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 15:47:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CCiTrmj9Nt7f for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 15:47:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2616E80D10
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=DFo1UrMn
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2616E80D10
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 15:47:36 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=DFo1UrMnnd7M+gApK3Wm1wl6Htvfyiof1l65u155kwCEoZmC/F1neTQFwbHh8FyVx6VEC63fzFMyMm3OE3JKGRV2597BAV6ULu0eaN6wn8OK2lTNVMqKWbkIH8PfArhMuxv25rO59weKj6C9uXVi7yxNmHBd5Y3e/dyWgoWAozk=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=i5G6m4dbCD40yDMQyUSWvQPmVtOekosI6OgZQn1PZ7o=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797176824309669.3596914369759;
 Sun, 13 Dec 2026 07:47:04 -0800 (PST)
Date: Sun, 13 Dec 2026 15:46:42 +0000
From: Yao Zi <me@ziyao.cc>
To: Zixian Zeng <sycamoremoon376@gmail.com>,
 u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Huan Zhou <pericycle.cc@gmail.com>, Guodong Xu <guodong.xu@riscstar.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Eric Chung <eric.chung@riscstar.com>, Yixun Lan <dlan@kernel.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, E Shattow <e@freeshell.de>,
 Yao Zi <me@ziyao.cc>, Dave Klotz <DaveWK225@protonmail.com>
Subject: Re: [PATCH v4 1/2] net: spacemit: k1: add Ethernet MAC driver
Message-ID: <ax694sJD5OCoikWd@pie>
References: <20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com>
 <20261129-b4-k1-emac-v4-1-3df1a62ad0bb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-b4-k1-emac-v4-1-3df1a62ad0bb@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.144.82
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 02:14:02PM +0800, Zixian Zeng wrote:
> Add Ethernet MAC driver support for the SpacemiT K1 SoC. The driver
> supports RGMII and RMII interfaces, synchronous transmission, and exposes
> the integrated MDIO controller through the MDIO uclass.
> 
> The register definitions, descriptor layout, MDIO protocol, RGMII delay
> line handling and hardware initialisation sequences are derived from the
> mainline Linux commit bfec6d7f2001 (net: spacemit: Add K1 Ethernet MAC).
> 
> Link: https://lore.kernel.org/all/20250914-net-k1-emac-v12-0-65b31b398f44@iscas.ac.cn/
> Tested-by: Dave Klotz <DaveWK225@protonmail.com>
> Tested-by: Yixun Lan <dlan@kernel.org> # MusePi Pro
> Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
> ---
>  drivers/net/Kconfig            |   1 +
>  drivers/net/Makefile           |   1 +
>  drivers/net/spacemit/Kconfig   |  14 +
>  drivers/net/spacemit/Makefile  |   3 +
>  drivers/net/spacemit/k1_emac.c | 920 +++++++++++++++++++++++++++++++++++++++++
>  5 files changed, 939 insertions(+)

[...]

> diff --git a/drivers/net/spacemit/Kconfig b/drivers/net/spacemit/Kconfig
> new file mode 100644
> index 00000000000..76784eff269
> --- /dev/null
> +++ b/drivers/net/spacemit/Kconfig
> @@ -0,0 +1,14 @@
> +# SPDX-License-Identifier: GPL-2.0+
> +
> +config SPACEMIT_K1_EMAC
> +	bool "SpacemiT K1 Ethernet MAC support"
> +	depends on TARGET_SPACEMIT_K1
> +	select DM_DMA
> +	select DM_ETH_PHY
> +	select DM_MDIO
> +	select PHYLIB
> +	help
> +	  Enable support for the Ethernet MAC integrated in the SpacemiT K1.
> +	  The controller supports 10/100/1000 Mbps links through RGMII and
> +	  10/100 Mbps links through RMII.

> Its internal MDIO controller is
> +	  exposed through the driver-model MDIO uclass.

This seems too detailed for the Kconfig help.

[...]

> diff --git a/drivers/net/spacemit/Makefile b/drivers/net/spacemit/Makefile
> new file mode 100644
> index 00000000000..ca595ddfc9a
> --- /dev/null
> +++ b/drivers/net/spacemit/Makefile

[...]

> +static void k1_emac_advance_rx(struct k1_emac_priv *priv)
> +{
> +	unsigned int index = priv->rx_index;
> +	unsigned int first;
> +
> +	/*
> +	 * Multiple 16-byte descriptors share a cache line. Do not clean that
> +	 * line while DMA may still be updating another descriptor in it. Return
> +	 * descriptors to DMA only after the complete cache-line-sized group has
> +	 * been consumed.
> +	 */
> +	if (!((index + 1) % K1_DESCS_PER_CACHELINE)) {
> +		first = index + 1 - K1_DESCS_PER_CACHELINE;
> +		for (; first <= index; first++)
> +			k1_emac_prepare_rx(priv, first);
> +
> +		/* Complete descriptor stores before cleaning the cache line. */

This comment seems a little misleading. Stores to the descriptor are
of course overlapping with the later flushing, thus would be naturally
ordered.

But I think we do need to keep this mb() to order the flush of the
buffer before starting the engine again. If my understanding is correct,
please fix the comment.

> +		mb();
> +		k1_desc_flush(&priv->rx_desc[index]);
> +		writel(1, priv->base + K1_DMA_RX_POLL_DEMAND);
> +	}
> +
> +	priv->rx_index = (index + 1) % K1_RX_DESC_COUNT;
> +}

[...]

> +static int k1_emac_send(struct udevice *dev, void *packet, int length)
> +{
> +	struct k1_emac_priv *priv = dev_get_priv(dev);
> +	unsigned int index = priv->tx_index;
> +	struct k1_emac_desc *desc = &priv->tx_desc[index];
> +	u8 *buffer = k1_tx_buf_at(priv, index);
> +	unsigned int retry;
> +
> +	if (length <= 0 || length > K1_DMA_BUF_SIZE)
> +		return -EMSGSIZE;
> +
> +	k1_desc_invalidate(desc);
> +	if (desc->status & K1_TX_DESC_OWN)
> +		return -EBUSY;
> +
> +	memcpy(buffer, packet, length);
> +	flush_dcache_range((ulong)buffer,
> +			   ALIGN((ulong)buffer + length, ARCH_DMA_MINALIGN));
> +
> +	/* Clear stale state before handing the descriptor to DMA. */
> +	writel(K1_DMA_STATUS_TX_DESC_UNAVAILABLE, priv->base + K1_DMA_STATUS);
> +	/* Complete the W1C write before asking the DMA engine to resume. */
> +	readl(priv->base + K1_DMA_STATUS);

Why? It seems totally correct if it completes after we prepare the
descriptor, and it's already ordered before the write to TX_POLL_DEMAND.

> +	desc->buffer_addr1 = priv->tx_buf_dma[index];
> +	desc->buffer_addr2 = 0;
> +	desc->control = FIELD_PREP(K1_TX_DESC_BUFFER_SIZE, length) |
> +			K1_TX_DESC_FIRST | K1_TX_DESC_LAST;
> +	if (index == K1_TX_DESC_COUNT - 1)
> +		desc->control |= K1_TX_DESC_END_RING;
> +	desc->status = K1_TX_DESC_OWN;
> +	k1_desc_flush(desc);
> +	writel(1, priv->base + K1_DMA_TX_POLL_DEMAND);
> +
> +	for (retry = 0; retry < K1_TX_TIMEOUT_MS * USEC_PER_MSEC / 10; retry++) {
> +		k1_desc_invalidate(desc);
> +		/*
> +		 * OWN is cleared before transmission finishes. Descriptor
> +		 * unavailable is raised after DMA completes the packet and moves
> +		 * to the next CPU-owned descriptor.
> +		 */

It sounds that it's redundant to poll against desc->status, right?

> +		if (!(desc->status & K1_TX_DESC_OWN) &&
> +		    (readl(priv->base + K1_DMA_STATUS) &
> +		     K1_DMA_STATUS_TX_DESC_UNAVAILABLE)) {
> +			priv->tx_index = (index + 1) % K1_TX_DESC_COUNT;
> +			return 0;
> +		}
> +		udelay(10);
> +	}
> +
> +	dev_err(dev, "transmit timed out (DMA status %#x)\n",
> +		readl(priv->base + K1_DMA_STATUS));
> +	return -ETIMEDOUT;
> +}

[...]

> +static int k1_emac_mdio_read(struct udevice *mdio_dev, int addr, int devad,
> +			     int reg)
> +{
> +	struct k1_emac_priv *priv = dev_get_priv(mdio_dev->parent);
> +	u32 command;
> +	int ret;
> +
> +	if (devad != MDIO_DEVAD_NONE)
> +		return -EOPNOTSUPP;
> +
> +	command = FIELD_PREP(K1_MAC_MDIO_PHY_ADDR, addr) |
> +		  FIELD_PREP(K1_MAC_MDIO_REG_ADDR, reg) |
> +		  K1_MAC_MDIO_READ | K1_MAC_MDIO_START;
> +	writel(0, priv->base + K1_MAC_MDIO_DATA);

Won't this register be cleared by the MAC later after completion of the
read? Is it really necessary to clear it explicitly?

> +	writel(command, priv->base + K1_MAC_MDIO_CONTROL);
> +
> +	ret = k1_emac_mdio_wait(priv);
> +	if (ret)
> +		return ret;
> +
> +	return readl(priv->base + K1_MAC_MDIO_DATA) & 0xffff;
> +}
> +
> +static int k1_emac_mdio_write(struct udevice *mdio_dev, int addr, int devad,
> +			      int reg, u16 value)
> +{
> +	struct k1_emac_priv *priv = dev_get_priv(mdio_dev->parent);
> +	u32 command;
> +
> +	if (devad != MDIO_DEVAD_NONE)
> +		return -EOPNOTSUPP;
> +
> +	writel(value, priv->base + K1_MAC_MDIO_DATA);
> +	command = FIELD_PREP(K1_MAC_MDIO_PHY_ADDR, addr) |
> +		  FIELD_PREP(K1_MAC_MDIO_REG_ADDR, reg) |
> +		  K1_MAC_MDIO_START;
> +	writel(command, priv->base + K1_MAC_MDIO_CONTROL);
> +
> +	return k1_emac_mdio_wait(priv);
> +}

For MDIO stuff, I noticed there's a "MAC MDIO Clock Division Control
Register" in the TRM, but it isn't configured in this driver. Why?

> +static const struct mdio_ops k1_emac_mdio_ops = {
> +	.read = k1_emac_mdio_read,
> +	.write = k1_emac_mdio_write,
> +};
> +
> +U_BOOT_DRIVER(k1_emac_mdio) = {
> +	.name = "spacemit_k1_emac_mdio",
> +	.id = UCLASS_MDIO,
> +	.ops = &k1_emac_mdio_ops,
> +};

[...]

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
