Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD57606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GZ7CQ5Wk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwVItj1I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 427028225D;
	Wed, 16 Dec 2026 12:49:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cMYCCWNJXJ_T; Wed, 16 Dec 2026 12:49:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 35DE88220E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797425395;
	b=JzUPMi2M2q9iXFw+abjp14hdLjslax3to9ztC8KZe8PL5CcTeKTQ65G69R4dqQuslBn1
	 LDo2SnBvVa5frYrMKeJdfbJN/fySW+3J/7yDAu50MBc6oRIAigxbuxj9igqZUTQli2hhh
	 YbTe6Smhlf9MusEV68Xbac5FYLX8o4CDZSU9hgNxPIqM99cgCjmDx/AsLRmhtKf0TiylH
	 XRbSCFNPZepuR2XKz2OOYVblkp9MwWumjZ71ARfe8xDsF/Duo5QiKujzPrFbnqsC812/9
	 xc9esA5MFOMkCziTLMebxh8yJsSYQfIFfcpeL7oxGIVxHJrfCdb9G3A7CENbednOFSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3KNWm6r/kUpokxZrWAmhKrJduwmIowSglnlA0Dq8flU=;
	b=XUS78SqIfDuTA6OjC4a1jLzfhJRCKYCI3VhRq4nACFJdrJmVnx4VO4mJxgG8Sn6ahY9P
	 1KrDCvPl5xJp3ruIndZvIM6biqWhSznD6jUxWkP/R8LAqI0MS4N2jsIeYEA783M8LJOXc
	 Ojtk7ln+E1LHmMx7BeDEYt67jlC8yxMGUSTrfQm3RiZ7u6gMikVgbBLCEv39GWGAavRX4
	 g3rQKFtIrLhYYbzXTgGk0ijSWaNOM37nSYsuXl8icYPM6QJTHxfoHTGpUSdNMO9oGOt+3
	 v1HQf6eLcjIwHQ+nCVEXnDo8xtg6Z42CvEEl/mJXz84ag2OnThcbe2PUW18xSC039nA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwVItj1I;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797425395;
	bh=3KNWm6r/kUpokxZrWAmhKrJduwmIowSglnlA0Dq8flU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GZ7CQ5WkfCBvIIWSQmdqOW1INZ5JvrFhWdBGjgmI1bEoPCGg4srDWdQbibAmenA+Q
	 iF8rdov3+db5SnsPDdAH6w6duDeW5ylIy2GTT9PUzhz2yLj5+Hj6vbXgkIChs647o7
	 fYzEZiaR26CLb4sf6J7lM++Jy7vfvGNqO+IIvMvLSiiiQ8m92w4MLlbCBxAKPpQJBc
	 r+THc+87mB9kd3APhU4O3p8MZS4iDQRnCyi+X7ggOmRatRkI4XtUtQmNbqtSkUTMGv
	 zoxKWD0MnjixYBcF7XESOAYc8O935ude+em/2GPpKxWXRm67QwApH9FK2WL4WKzj2n
	 87FI4Y8w3rY9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 35DE88220E;
	Wed, 16 Dec 2026 12:49:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D7B731A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:49:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD6878220E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:49:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nsh1KZYiSOZx for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:49:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D564282201
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=cwVItj1I
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D564282201
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:49:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1733A42A9D;
 Wed, 16 Dec 2026 12:49:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E6771F00936;
 Wed, 16 Dec 2026 12:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797425391;
 bh=3KNWm6r/kUpokxZrWAmhKrJduwmIowSglnlA0Dq8flU=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=cwVItj1IB4ID61ZYHoTPdoFkKseSeI91r18UfYJGsX70DaJgcoOKo+KGyBHHg2vKa
 z+9dNa0rhC/cCVw0BQlFPiy/AoDkuayYwsWUXNcdavXuMIgv416wZ+C5yr4x88Nh4v
 LFiLF6agzLBiiPxjZ7hWNO/pzxZEBi5YUjbnDnMbYSemUAGJrRBE/LYaDknGz7EkZr
 71ZAGerr2rRCUg4Y17QhJvyrysfldYFxi4I9Je0s2js7ybMS5f7/doqWvYhihEUDSu
 wOfAkAG+obKJXCqX6nWn0HpREqtTnPyPSNT11VJO2YwRpf7IeEYKY0C/qDc6POAe+a
 1lfpAL0M5cjxw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/5] net: dwc_eth_qos: allow platform-specific DMA
 channel and MTL offsets
From: Sumit Garg <sumit.garg@kernel.org>
To: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
Cc: trini@konsulko.com, lukma@nabladev.com, jerome.forissier@arm.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 varadarajan.narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 aswin.murugan@oss.qualcomm.com, royzah@gmail.com, 
 deepak.g10@oss.qualcomm.com, dlechner@baylibre.com, 3305708832@qq.com, 
 macpaul.lin@mediatek.com, jstephan@baylibre.com, jbx6244@gmail.com, 
 dlan@kernel.org, anshuld@ti.com, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, kelam@qti.qualcomm.com, gpotnuru@qti.qualcomm.com
In-Reply-To: <20261124090210.2560500-2-mmanikan@qti.qualcomm.com>
References: <20261124090210.2560500-1-mmanikan@qti.qualcomm.com>
 <20261124090210.2560500-2-mmanikan@qti.qualcomm.com>
Date: Wed, 16 Dec 2026 18:19:40 +0530
Message-Id: <179742538025.2855751.17198843983390185578.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9821;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=hxsUg4WNZr6vv5K2NA/NURIgouEeFWEnd6mncn7GvLA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVOp6xiOboGGSfnWWrKHL1X3xwX6XeEu2K2xr2J/rXn
 50rZnG7o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACbiuILhN7uSyb+5P5oDtuvs
 D+FlTpqenLZMrqyktu+H/e6lGi1BsQy/mG+y8bab6LrEs9fJT5m6doXKY7fluXlXH7LPcd4WmXi
 LBQA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-24 14:32 +0530, Manikanta Mylavarapu wrote:
> From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> 
> The EQOS driver currently assumes that the global DMA registers start at
> offset 0x1000, the channel-0 DMA registers start at 0x1100 and the MTL
> queue registers start at 0x0d00.
> 
> This layout is not shared by all EQOS revisions. On SA8775P, the global
> DMA registers remain at 0x1000, while the MTL queue and channel-0 DMA
> register blocks are located at 0x8000 and 0x8100 respectively.
> 
> Split the global DMA and channel DMA register structures and add optional
> platform-data offsets for the channel DMA and MTL register blocks.
> 
> Keep 0x1100 and 0x0d00 as the defaults when a platform does not provide
> the new offsets. Existing platforms, including QCS404, therefore retain
> their current register layout.
> 
> Signed-off-by: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> ---
> Changes in v3:
> - No code changes.
> 
>  drivers/net/dwc_eth_qos.c | 43 +++++++++++++++++++++------------------
>  drivers/net/dwc_eth_qos.h | 35 ++++++++++++++++++-------------
>  2 files changed, 44 insertions(+), 34 deletions(-)

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

> 
> diff --git a/drivers/net/dwc_eth_qos.c b/drivers/net/dwc_eth_qos.c
> index 565bda088b0..6f158202124 100644
> --- a/drivers/net/dwc_eth_qos.c
> +++ b/drivers/net/dwc_eth_qos.c
> @@ -936,11 +936,11 @@ static int eqos_start(struct udevice *dev)
>  	/* Configure DMA */
>  
>  	/* Enable OSP mode */
> -	setbits_le32(&eqos->dma_regs->ch0_tx_control,
> +	setbits_le32(&eqos->dma_ch_regs->ch0_tx_control,
>  		     EQOS_DMA_CH0_TX_CONTROL_OSP);
>  
>  	/* RX buffer size. Must be a multiple of bus width */
> -	clrsetbits_le32(&eqos->dma_regs->ch0_rx_control,
> +	clrsetbits_le32(&eqos->dma_ch_regs->ch0_rx_control,
>  			EQOS_DMA_CH0_RX_CONTROL_RBSZ_MASK <<
>  			EQOS_DMA_CH0_RX_CONTROL_RBSZ_SHIFT,
>  			EQOS_MAX_PACKET_SIZE <<
> @@ -949,7 +949,7 @@ static int eqos_start(struct udevice *dev)
>  	desc_pad = (eqos->desc_size - sizeof(struct eqos_desc)) /
>  		   eqos->config->axi_bus_width;
>  
> -	setbits_le32(&eqos->dma_regs->ch0_control,
> +	setbits_le32(&eqos->dma_ch_regs->ch0_control,
>  		     EQOS_DMA_CH0_CONTROL_PBLX8 |
>  		     (desc_pad << EQOS_DMA_CH0_CONTROL_DSL_SHIFT));
>  
> @@ -962,12 +962,12 @@ static int eqos_start(struct udevice *dev)
>  	pbl = tqs + 1;
>  	if (pbl > 32)
>  		pbl = 32;
> -	clrsetbits_le32(&eqos->dma_regs->ch0_tx_control,
> +	clrsetbits_le32(&eqos->dma_ch_regs->ch0_tx_control,
>  			EQOS_DMA_CH0_TX_CONTROL_TXPBL_MASK <<
>  			EQOS_DMA_CH0_TX_CONTROL_TXPBL_SHIFT,
>  			pbl << EQOS_DMA_CH0_TX_CONTROL_TXPBL_SHIFT);
>  
> -	clrsetbits_le32(&eqos->dma_regs->ch0_rx_control,
> +	clrsetbits_le32(&eqos->dma_ch_regs->ch0_rx_control,
>  			EQOS_DMA_CH0_RX_CONTROL_RXPBL_MASK <<
>  			EQOS_DMA_CH0_RX_CONTROL_RXPBL_SHIFT,
>  			8 << EQOS_DMA_CH0_RX_CONTROL_RXPBL_SHIFT);
> @@ -1001,16 +1001,16 @@ static int eqos_start(struct udevice *dev)
>  	}
>  
>  	addr64 = (ulong)eqos_get_desc(eqos, 0, false);
> -	writel(upper_32_bits(addr64), &eqos->dma_regs->ch0_txdesc_list_haddress);
> -	writel(lower_32_bits(addr64), &eqos->dma_regs->ch0_txdesc_list_address);
> +	writel(upper_32_bits(addr64), &eqos->dma_ch_regs->ch0_txdesc_list_haddress);
> +	writel(lower_32_bits(addr64), &eqos->dma_ch_regs->ch0_txdesc_list_address);
>  	writel(EQOS_DESCRIPTORS_TX - 1,
> -	       &eqos->dma_regs->ch0_txdesc_ring_length);
> +	       &eqos->dma_ch_regs->ch0_txdesc_ring_length);
>  
>  	addr64 = (ulong)eqos_get_desc(eqos, 0, true);
> -	writel(upper_32_bits(addr64), &eqos->dma_regs->ch0_rxdesc_list_haddress);
> -	writel(lower_32_bits(addr64), &eqos->dma_regs->ch0_rxdesc_list_address);
> +	writel(upper_32_bits(addr64), &eqos->dma_ch_regs->ch0_rxdesc_list_haddress);
> +	writel(lower_32_bits(addr64), &eqos->dma_ch_regs->ch0_rxdesc_list_address);
>  	writel(EQOS_DESCRIPTORS_RX - 1,
> -	       &eqos->dma_regs->ch0_rxdesc_ring_length);
> +	       &eqos->dma_ch_regs->ch0_rxdesc_ring_length);
>  
>  	/*
>  	 * Point TX tail pointer at the first descriptor, implying no descriptor
> @@ -1018,19 +1018,19 @@ static int eqos_start(struct udevice *dev)
>  	 * a packet in eqos_send().
>  	 */
>  	addr64 = (ulong)eqos_get_desc(eqos, 0, false);
> -	writel(lower_32_bits(addr64), &eqos->dma_regs->ch0_txdesc_tail_pointer);
> +	writel(lower_32_bits(addr64), &eqos->dma_ch_regs->ch0_txdesc_tail_pointer);
>  
>  	/*
>  	 * Point RX tail pointer at the last descriptor, implying all
>  	 * descriptors are owned by the DMA.
>  	 */
>  	addr64 = (ulong)eqos_get_desc(eqos, EQOS_DESCRIPTORS_RX - 1, true);
> -	writel(lower_32_bits(addr64), &eqos->dma_regs->ch0_rxdesc_tail_pointer);
> +	writel(lower_32_bits(addr64), &eqos->dma_ch_regs->ch0_rxdesc_tail_pointer);
>  
>  	/* Enable everything */
> -	setbits_le32(&eqos->dma_regs->ch0_tx_control,
> +	setbits_le32(&eqos->dma_ch_regs->ch0_tx_control,
>  		     EQOS_DMA_CH0_TX_CONTROL_ST);
> -	setbits_le32(&eqos->dma_regs->ch0_rx_control,
> +	setbits_le32(&eqos->dma_ch_regs->ch0_rx_control,
>  		     EQOS_DMA_CH0_RX_CONTROL_SR);
>  	setbits_le32(&eqos->mac_regs->configuration,
>  		     EQOS_MAC_CONFIGURATION_TE | EQOS_MAC_CONFIGURATION_RE);
> @@ -1062,7 +1062,7 @@ static void eqos_stop(struct udevice *dev)
>  	eqos->reg_access_ok = false;
>  
>  	/* Disable TX DMA */
> -	clrbits_le32(&eqos->dma_regs->ch0_tx_control,
> +	clrbits_le32(&eqos->dma_ch_regs->ch0_tx_control,
>  		     EQOS_DMA_CH0_TX_CONTROL_ST);
>  
>  	/* Wait for TX all packets to drain out of MTL */
> @@ -1091,7 +1091,7 @@ static void eqos_stop(struct udevice *dev)
>  	}
>  
>  	/* Turn off RX DMA */
> -	clrbits_le32(&eqos->dma_regs->ch0_rx_control,
> +	clrbits_le32(&eqos->dma_ch_regs->ch0_rx_control,
>  		     EQOS_DMA_CH0_RX_CONTROL_SR);
>  
>  	if (eqos->phy) {
> @@ -1130,7 +1130,7 @@ static int eqos_send(struct udevice *dev, void *packet, int length)
>  	eqos->config->ops->eqos_flush_desc(tx_desc);
>  
>  	writel(lower_32_bits((ulong)eqos_get_desc(eqos, eqos->tx_desc_idx, false)),
> -	       &eqos->dma_regs->ch0_txdesc_tail_pointer);
> +	       &eqos->dma_ch_regs->ch0_txdesc_tail_pointer);
>  
>  	for (i = 0; i < 1000000; i++) {
>  		eqos->config->ops->eqos_inval_desc(tx_desc);
> @@ -1212,7 +1212,7 @@ static int eqos_free_pkt(struct udevice *dev, uchar *packet, int length)
>  			eqos->config->ops->eqos_flush_desc(rx_desc);
>  		}
>  		writel(lower_32_bits((ulong)rx_desc),
> -		       &eqos->dma_regs->ch0_rxdesc_tail_pointer);
> +		       &eqos->dma_ch_regs->ch0_rxdesc_tail_pointer);
>  	}
>  
>  	eqos->rx_desc_idx++;
> @@ -1435,8 +1435,11 @@ static fdt_addr_t eqos_get_base_addr_common(struct udevice *dev, fdt_addr_t addr
>  
>  	eqos->regs = addr;
>  	eqos->mac_regs = (void *)(addr + EQOS_MAC_REGS_BASE);
> -	eqos->mtl_regs = (void *)(addr + EQOS_MTL_REGS_BASE);
> +	eqos->mtl_regs = (void *)(addr + (eqos->config->mtl_regs_base ?:
> +					   EQOS_MTL_REGS_BASE));
>  	eqos->dma_regs = (void *)(addr + EQOS_DMA_REGS_BASE);
> +	eqos->dma_ch_regs = (void *)(addr + (eqos->config->dma_ch_regs_base ?:
> +					      EQOS_DMA_CH_REGS_BASE));
>  
>  	return 0;
>  }
> diff --git a/drivers/net/dwc_eth_qos.h b/drivers/net/dwc_eth_qos.h
> index ef07660a765..b2e35c72423 100644
> --- a/drivers/net/dwc_eth_qos.h
> +++ b/drivers/net/dwc_eth_qos.h
> @@ -151,24 +151,28 @@ struct eqos_mtl_regs {
>  #define EQOS_MTL_RXQ0_DEBUG_RXQSTS_SHIFT		4
>  #define EQOS_MTL_RXQ0_DEBUG_RXQSTS_MASK			3
>  
> +/* Keep global DMA registers separate from per-channel registers. */
>  #define EQOS_DMA_REGS_BASE 0x1000
>  struct eqos_dma_regs {
>  	u32 mode;					/* 0x1000 */
>  	u32 sysbus_mode;				/* 0x1004 */
> -	u32 unused_1008[(0x1100 - 0x1008) / 4];	/* 0x1008 */
> -	u32 ch0_control;				/* 0x1100 */
> -	u32 ch0_tx_control;			/* 0x1104 */
> -	u32 ch0_rx_control;			/* 0x1108 */
> -	u32 unused_110c;				/* 0x110c */
> -	u32 ch0_txdesc_list_haddress;		/* 0x1110 */
> -	u32 ch0_txdesc_list_address;		/* 0x1114 */
> -	u32 ch0_rxdesc_list_haddress;		/* 0x1118 */
> -	u32 ch0_rxdesc_list_address;		/* 0x111c */
> -	u32 ch0_txdesc_tail_pointer;		/* 0x1120 */
> -	u32 unused_1124;				/* 0x1124 */
> -	u32 ch0_rxdesc_tail_pointer;		/* 0x1128 */
> -	u32 ch0_txdesc_ring_length;		/* 0x112c */
> -	u32 ch0_rxdesc_ring_length;		/* 0x1130 */
> +};
> +
> +#define EQOS_DMA_CH_REGS_BASE 0x1100
> +struct eqos_dma_ch_regs {
> +	u32 ch0_control;				/* +0x00 */
> +	u32 ch0_tx_control;			/* +0x04 */
> +	u32 ch0_rx_control;			/* +0x08 */
> +	u32 unused_0c;				/* +0x0c */
> +	u32 ch0_txdesc_list_haddress;		/* +0x10 */
> +	u32 ch0_txdesc_list_address;		/* +0x14 */
> +	u32 ch0_rxdesc_list_haddress;		/* +0x18 */
> +	u32 ch0_rxdesc_list_address;		/* +0x1c */
> +	u32 ch0_txdesc_tail_pointer;		/* +0x20 */
> +	u32 unused_24;				/* +0x24 */
> +	u32 ch0_rxdesc_tail_pointer;		/* +0x28 */
> +	u32 ch0_txdesc_ring_length;		/* +0x2c */
> +	u32 ch0_rxdesc_ring_length;		/* +0x30 */
>  };
>  
>  #define EQOS_DMA_MODE_SWR				BIT(0)
> @@ -242,6 +246,8 @@ struct eqos_config {
>  	int config_mac;
>  	int config_mac_mdio;
>  	unsigned int axi_bus_width;
> +	fdt_addr_t dma_ch_regs_base;
> +	fdt_addr_t mtl_regs_base;
>  	phy_interface_t (*interface)(const struct udevice *dev);
>  	struct eqos_ops *ops;
>  };
> @@ -272,6 +278,7 @@ struct eqos_priv {
>  	struct eqos_mac_regs *mac_regs;
>  	struct eqos_mtl_regs *mtl_regs;
>  	struct eqos_dma_regs *dma_regs;
> +	struct eqos_dma_ch_regs *dma_ch_regs;
>  	struct eqos_tegra186_regs *tegra186_regs;
>  	void *eqos_qcom_rgmii_regs;
>  	struct reset_ctl reset_ctl;
> -- 
> 2.34.1
> 


