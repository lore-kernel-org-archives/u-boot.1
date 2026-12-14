Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C03606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 20:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VlQhy8Nu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=RAApWLOR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCCC760A54;
	Mon, 14 Dec 2026 20:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8J1ZWrnEmW2L; Mon, 14 Dec 2026 20:17:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FD9460656
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797279472;
	b=s+7d3CNTZ87jWOv4ZpjDyyEJKsBkP8BDCu+KDE5Wuy+0CETCwyqQrwrUj0bW0wEpnn6W
	 3zlnEOsVz362mg2dlZPKKL8/dV/5qQU6+rMNXtavrLd34jqB+YYwm4gpxzR1lqAc76mLY
	 SdE8rAJxZn9Jx1ryst/3Hc5CRu6I1DqOTeklh5unqQzmOG8Zou2pOK3+eeiVFH4MgSLm2
	 RyihbvCBKJXk2uPtDQzC5dZIYP9/79fFIdPE8gM2++z8/7aZynHWOOEEiRgsK0021+cK8
	 9MgA3xSgvqnZ+IbmGm0AnMyQamUBQJJifhGu58HkhIVOccat3iwro44ZLqvHmPmpzPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797279472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6YMX+GnIl04O0CcAv/LD/zq4rT2msB93Ut3HIjeFmrc=;
	b=hC9oVzcJWeSQ3p/+A3GOlIyDAHdY9p3bmox5p+rNvoc1qVEZeqt8UF7jFgZi+yx7QdUr
	 okygGuhoB+RzhthplIht1EorZXCPErLm6yxIcLEDFSpQNhxRMswJL2GtJIFt9Aa7M+v1f
	 sSKIP5RhE74VIFP9cvPjRRbOoUhVBB9lPxOtNNgevpDxgoLSC8g+gbBmSAM6lRK5TfZa6
	 jeOhrnh5SsCcpK1+A1+IMlO2NZybaO5UyNlCouO/4nDlWY/5BFDY/ZZzMvLLHT/TJZTqh
	 lGBDuskpANOSdx/2AathJ0xQgNjKAJxVMpDWJO151ZehqcYBudag3dLgIvlUuLfRnIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797279472;
	bh=6YMX+GnIl04O0CcAv/LD/zq4rT2msB93Ut3HIjeFmrc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VlQhy8NuTxRIUjL/GoqmOeqOQLMY0p/X7kMlAMZnu3iSYIyunMeHYJPLsbLh8qoEr
	 wKkVl6esP7aqcBzR9qvMvmE5kE8mBR3PhSOu2Xkh1ljPsSNAgKCBH+OM6w7N2+J6ed
	 ZZQP+vsoxKq8z00nMBqeCkZSbBQtiTTCTM1NbdH3NhSdvRO9bE4QzkExW7lP/VR3Tr
	 pPVW2dMxq1BGTDV3wH6mGnbnHAZeoZvhUWNYRezr4X0l/+O2FUXuCjBV9t+rW3mJ5J
	 TGoiKNpI/UI9OvdqK2MYSe5y0AOYZV8rJkWIaX8I1vurCgvUrHsrbcoLoRRw42XbIv
	 Ohu2Mtlu9jhEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FD9460656;
	Mon, 14 Dec 2026 20:17:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 71FC5111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 20:17:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6B66D4061E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 20:17:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EkYjZcxWmIRP for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 20:17:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 348A9405F4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256
 header.s=zmail header.b=RAApWLOR
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 348A9405F4
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 20:17:49 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=RAApWLORF+4dOqzhY1BwVZHrG1wuHVqLPButt6MPuzN3jjRvE2oyufgYXIzFXa5ntK7JPF/Zy5oEtjscAP14o3Soxhf+idzNrbyiaxiievTnTdKY7UGjmwjXTHzT15u15RXkfU+vCixpGmmpa2whkXY8lPti/5UAu0b5RpfZoNY=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=6YMX+GnIl04O0CcAv/LD/zq4rT2msB93Ut3HIjeFmrc=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797279447040226.4752512924871;
 Mon, 14 Dec 2026 12:17:27 -0800 (PST)
Date: Mon, 14 Dec 2026 20:17:05 +0000
From: Yao Zi <me@ziyao.cc>
To: Zixian Zeng <sycamoremoon376@gmail.com>, Yao Zi <me@ziyao.cc>,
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
 Dave Klotz <DaveWK225@protonmail.com>
Subject: Re: [PATCH v4 1/2] net: spacemit: k1: add Ethernet MAC driver
Message-ID: <ayBOwZNBOIJhDL0p@pie>
References: <20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com>
 <20261129-b4-k1-emac-v4-1-3df1a62ad0bb@gmail.com>
 <ax694sJD5OCoikWd@pie>
 <5867cd6c-8e8c-4dd2-bb7e-18b3da0b0e1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5867cd6c-8e8c-4dd2-bb7e-18b3da0b0e1f@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.263.65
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:47:54PM +0800, Zixian Zeng wrote:
> On 2026/12/13 23:46, Yao Zi wrote:
> > On Sun, Nov 29, 2026 at 02:14:02PM +0800, Zixian Zeng wrote:
> > > Add Ethernet MAC driver support for the SpacemiT K1 SoC. The driver
> > > supports RGMII and RMII interfaces, synchronous transmission, and exposes
> > > the integrated MDIO controller through the MDIO uclass.
> > > 
> > > The register definitions, descriptor layout, MDIO protocol, RGMII delay
> > > line handling and hardware initialisation sequences are derived from the
> > > mainline Linux commit bfec6d7f2001 (net: spacemit: Add K1 Ethernet MAC).
> > > 
> > > Link: https://lore.kernel.org/all/20250914-net-k1-emac-v12-0-65b31b398f44@iscas.ac.cn/
> > > Tested-by: Dave Klotz <DaveWK225@protonmail.com>
> > > Tested-by: Yixun Lan <dlan@kernel.org> # MusePi Pro
> > > Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
> > > ---
> > >   drivers/net/Kconfig            |   1 +
> > >   drivers/net/Makefile           |   1 +
> > >   drivers/net/spacemit/Kconfig   |  14 +
> > >   drivers/net/spacemit/Makefile  |   3 +
> > >   drivers/net/spacemit/k1_emac.c | 920 +++++++++++++++++++++++++++++++++++++++++
> > >   5 files changed, 939 insertions(+)

[...]

> > > +static int k1_emac_send(struct udevice *dev, void *packet, int length)
> > > +{
> > > +	struct k1_emac_priv *priv = dev_get_priv(dev);
> > > +	unsigned int index = priv->tx_index;
> > > +	struct k1_emac_desc *desc = &priv->tx_desc[index];
> > > +	u8 *buffer = k1_tx_buf_at(priv, index);
> > > +	unsigned int retry;
> > > +
> > > +	if (length <= 0 || length > K1_DMA_BUF_SIZE)
> > > +		return -EMSGSIZE;
> > > +
> > > +	k1_desc_invalidate(desc);
> > > +	if (desc->status & K1_TX_DESC_OWN)
> > > +		return -EBUSY;
> > > +
> > > +	memcpy(buffer, packet, length);
> > > +	flush_dcache_range((ulong)buffer,
> > > +			   ALIGN((ulong)buffer + length, ARCH_DMA_MINALIGN));
> > > +
> > > +	/* Clear stale state before handing the descriptor to DMA. */
> > > +	writel(K1_DMA_STATUS_TX_DESC_UNAVAILABLE, priv->base + K1_DMA_STATUS);
> > > +	/* Complete the W1C write before asking the DMA engine to resume. */
> > > +	readl(priv->base + K1_DMA_STATUS);
> > 
> > Why? It seems totally correct if it completes after we prepare the
> > descriptor, and it's already ordered before the write to TX_POLL_DEMAND.
> > 
> 
> True. I agree to drop the readl(), since the following writel() called __iowmb().
> 
> > > +	desc->buffer_addr1 = priv->tx_buf_dma[index];
> > > +	desc->buffer_addr2 = 0;
> > > +	desc->control = FIELD_PREP(K1_TX_DESC_BUFFER_SIZE, length) |
> > > +			K1_TX_DESC_FIRST | K1_TX_DESC_LAST;
> > > +	if (index == K1_TX_DESC_COUNT - 1)
> > > +		desc->control |= K1_TX_DESC_END_RING;
> > > +	desc->status = K1_TX_DESC_OWN;
> > > +	k1_desc_flush(desc);
> > > +	writel(1, priv->base + K1_DMA_TX_POLL_DEMAND);
> > > +
> > > +	for (retry = 0; retry < K1_TX_TIMEOUT_MS * USEC_PER_MSEC / 10; retry++) {
> > > +		k1_desc_invalidate(desc);
> > > +		/*
> > > +		 * OWN is cleared before transmission finishes. Descriptor
> > > +		 * unavailable is raised after DMA completes the packet and moves
> > > +		 * to the next CPU-owned descriptor.
> > > +		 */
> > 
> > It sounds that it's redundant to poll against desc->status, right?
> > 
> 
> You're right. OWN it is logically implied by TX_DESC_UNAVAILABLE.
> But it has another usage, when the descriptor is still engine-owned,
> the polling loop does not issue an MMIO read because of short-circuit.
> But it introduced the k1_desc_invalidate(desc) operation, hard to say
> if this better for performance. Happy to drop it.

I don't think the difference between an MMIO and and a normal memory
read matters here. It's the MAC doing the sending work, and it takes at
least 400ns to send 0.5KiB data over GbE network, which is already a lot
of cycles.

> > > +		if (!(desc->status & K1_TX_DESC_OWN) &&
> > > +		    (readl(priv->base + K1_DMA_STATUS) &
> > > +		     K1_DMA_STATUS_TX_DESC_UNAVAILABLE)) {
> > > +			priv->tx_index = (index + 1) % K1_TX_DESC_COUNT;
> > > +			return 0;
> > > +		}
> > > +		udelay(10);
> > > +	}
> > > +
> > > +	dev_err(dev, "transmit timed out (DMA status %#x)\n",
> > > +		readl(priv->base + K1_DMA_STATUS));
> > > +	return -ETIMEDOUT;
> > > +}
> > 
> > [...]
> > 
> > > +static int k1_emac_mdio_read(struct udevice *mdio_dev, int addr, int devad,
> > > +			     int reg)
> > > +{
> > > +	struct k1_emac_priv *priv = dev_get_priv(mdio_dev->parent);
> > > +	u32 command;
> > > +	int ret;
> > > +
> > > +	if (devad != MDIO_DEVAD_NONE)
> > > +		return -EOPNOTSUPP;
> > > +
> > > +	command = FIELD_PREP(K1_MAC_MDIO_PHY_ADDR, addr) |
> > > +		  FIELD_PREP(K1_MAC_MDIO_REG_ADDR, reg) |
> > > +		  K1_MAC_MDIO_READ | K1_MAC_MDIO_START;
> > > +	writel(0, priv->base + K1_MAC_MDIO_DATA);
> > 
> > Won't this register be cleared by the MAC later after completion of the
> > read? Is it really necessary to clear it explicitly?
> > 
> 
> It is a carry-over from the Linux driver with no documented reason.
> The MAC latches MDIO_DATA when the transaction completes and we only read it
> after START has cleared, so the pre-clear is not needed for correctness.
> Passed mii command test, I'll drop it.

Please confirm it with the vendor if possible, thanks.

> > > +	writel(command, priv->base + K1_MAC_MDIO_CONTROL);
> > > +
> > > +	ret = k1_emac_mdio_wait(priv);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > > +	return readl(priv->base + K1_MAC_MDIO_DATA) & 0xffff;
> > > +}
> > > +
> > > +static int k1_emac_mdio_write(struct udevice *mdio_dev, int addr, int devad,
> > > +			      int reg, u16 value)
> > > +{
> > > +	struct k1_emac_priv *priv = dev_get_priv(mdio_dev->parent);
> > > +	u32 command;
> > > +
> > > +	if (devad != MDIO_DEVAD_NONE)
> > > +		return -EOPNOTSUPP;
> > > +
> > > +	writel(value, priv->base + K1_MAC_MDIO_DATA);
> > > +	command = FIELD_PREP(K1_MAC_MDIO_PHY_ADDR, addr) |
> > > +		  FIELD_PREP(K1_MAC_MDIO_REG_ADDR, reg) |
> > > +		  K1_MAC_MDIO_START;
> > > +	writel(command, priv->base + K1_MAC_MDIO_CONTROL);
> > > +
> > > +	return k1_emac_mdio_wait(priv);
> > > +}
> > 
> > For MDIO stuff, I noticed there's a "MAC MDIO Clock Division Control
> > Register" in the TRM, but it isn't configured in this driver. Why?
> > 
> 
> Uhh, It's carry-over from the Linux driver too: k1_emac.h defines
> MAC_MDIO_CLK_DIV but never writes it, so both rely on the reset default.
> Should I program it explicitly?

If the reset default doesn't always generate a conforming MDIO clock,
yes.

> > > +static const struct mdio_ops k1_emac_mdio_ops = {
> > > +	.read = k1_emac_mdio_read,
> > > +	.write = k1_emac_mdio_write,
> > > +};
> > > +
> > > +U_BOOT_DRIVER(k1_emac_mdio) = {
> > > +	.name = "spacemit_k1_emac_mdio",
> > > +	.id = UCLASS_MDIO,
> > > +	.ops = &k1_emac_mdio_ops,
> > > +};
> > 
> > [...]
> > 
> 
> Best regards,
> Zixian
> 

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.
