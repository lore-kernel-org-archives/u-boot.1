Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D6C606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gg8Eb+t8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0jhu3m/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1AA940F2C;
	Wed, 16 Dec 2026 12:20:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xnl60-wQk9Jk; Wed, 16 Dec 2026 12:20:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D914840EAA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423615;
	b=TFev2iJUHnN7XGs9fkCfXXNshKdgfYDBOe5WCCNKY8qsnG2Hs4p4LFEw1y8Shn07f65S
	 cfaxkJHmvHdCruPe4Blucb8HINCsgz3ISaN2kUzw2gKi741auiZZ/BE/uiQv5VBt/aKyP
	 E+/VSV3wj5Y4OFxSqdvfbluP6Ue6XLy1jstEzYAY5wWymRivs3FKIZ2rxdBcH7RysjHSO
	 2+sZqMOAgoh0IPYuHDYtUKwn8H3lkWhOSiYiaMVLijQ3CJHBfxQL2YgcQw5ZhoHHdei4p
	 4zaC3EZ2pVOgxnNIRre1Wg8WwZU/osrTtbOCksoCTina9a4Kb9BuXyamOzjp72oxB7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423615;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7qUad/QlMuQVV1k9pH6zmHbJg6QbBXYXdhJFD3Cj2aE=;
	b=h5SCEHeT9YCmm9J64lxAlko6koZegaCLWtXn1+PGnnhTY4KNPkF0AxaV7sAUu0hwdt9x
	 fFgFLhkxrbtA+8+clWlLzFF52ZtE9OKbQfQFN6SlmO1P92qFXyw6P4vmrgMy5OngyFE72
	 NjaH05lbx6K1Hxp1Nyvhesex4AcyZpe3fRP/S1NqqDUQCKRKUUwKWMhD7bJQ9t7gMZwAm
	 yRcsgqylnQ+5/TKkCgd55l5mIFpKStZIJcqj7EZXWHo2SVdohnpDxbrlU2j5Hb9LKmqn3
	 sfCq6Gm0MjBPskVjhQk2HN5g1GG7sLnl/0CbfKyyzYL8kO20Pug5xRGLzcdfPAnm+RA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423615;
	bh=7qUad/QlMuQVV1k9pH6zmHbJg6QbBXYXdhJFD3Cj2aE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gg8Eb+t8LwKSui1lPvwbqDX0786NSpwVSA73Jc/eLe0ZHzU8dsJ++jaKhMIPw/lUT
	 bOcNYxxuTfLBBtl6qgKQBjyWMBEmjjNwLv2eLWmQ/0NynGyzR4JljP5TD4JqJLHeA6
	 lFmnlqGLWAhe3BMBXiwPQEpZtWTK8tLjdhfK30Pvcn3m6xKNNj+et52WCLADKPrv+k
	 WtYf9W3pGEYaAr2pX5z4+wfkUSkX/WyaeFcoTlmOe6PIyV+ibfVDYcs6mhzchNg4XC
	 Ja+rBqL6YJXSwl+773PBC8I5URIRuAg9u9kwctOip5KUCkSq5VbJNPV6EIBKwA9wY0
	 3usGCfKXhIxXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D914840EAA;
	Wed, 16 Dec 2026 12:20:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B5271A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:20:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 25C96820D4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:20:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NCokl4hlbeoC for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:20:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1463F8212A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=T0jhu3m/
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1463F8212A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:20:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 220F7435CD;
 Wed, 16 Dec 2026 12:20:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A17C1F00936;
 Wed, 16 Dec 2026 12:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797423610;
 bh=7qUad/QlMuQVV1k9pH6zmHbJg6QbBXYXdhJFD3Cj2aE=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=T0jhu3m/Mk9VidIXqUddALDKoRXNMqODm9Jt1PdwuSL6fR3b3SVj6Nh5tMjzNUUaa
 BpIlnboP7olP6myogM9yBT9nhp0pv6xPCwA0Stsd6h2I40uv4mWY9u63tmQqwC3XDf
 ql62NZLOLSSco8+LlC9aEoS2yTc3OBvYDBNxWzcgEq6kD1sCG01lvXTBGeIK/UIDHn
 5pCaShEnbpC9vE7NW2R5pUvxbskHDlaP9H7t6p6gUS3brrgMTvn1BfUAYW47ILZN+m
 h+jPHmZy2ypzyKN+2ZucUB4MI5u7Q5JBtd28/lHdtcBM0iMLdtjd6v4TQqiqgq+mx5
 bADTUT5g6//ag==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7] spi: Add Qualcomm GENI QUPv3 SPI controller driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Alice Guo <alice.guo@nxp.com>, 
 Ye Li <ye.li@nxp.com>, Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Boon Khai Ng <boon.khai.ng@altera.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>, 
 Sean Anderson <sean.anderson@linux.dev>
In-Reply-To: <20261117-spi-v6-v7-1-8115894d8285@oss.qualcomm.com>
References: <20261117-spi-v6-v7-1-8115894d8285@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:49:57 +0530
Message-Id: <179742359782.2855751.3509341460356120908.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=34512;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=CWWfyTXcLOyL6g4ico6GadUW1L/0a2UsEjwOBUVldj0=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVGt+He3qGfc809M+vLBN5FPHA2cRC3/LPR60nq/a4W
 yxdvCu9o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACaSK8/wP+/pvBfVE8pva0y9
 pj9rgd+PHrnWOeZddfXrBGaFNn3Pj2Zk6Fu65HVX/+n+CzKlLx9c8Gf9629XViswPekPs/O+e8v
 s+QE=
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

On 2026-11-17 21:18 +0530, Vandhiadevan Karunamoorthy wrote:
> Add a DM_SPI driver for the SPI protocol of the Qualcomm GENI Serial
> Engine found in QUPv3 wrappers on Qualcomm SoCs such as SDM845, SM8250
> and SA8775P. It is based on the Linux driver
> drivers/spi/spi-geni-qcom.c. The Serial Engine firmware is loaded with
> the existing qcom_geni_load_firmware() helper.
> 
> Transfers use either the CPU-driven FIFO path or the Serial Engine DMA
> (SE-DMA). FIFO is chosen for small transfers when the hardware reports
> it as available, SE-DMA otherwise. The SPI clock is set in set_speed()
> from the Serial Engine source clock instead of relying on the rate left
> by earlier boot stages. The optional "qup-memory" interconnect path
> is looked up when the device tree describes one.
> 
> Add the register offsets used by the driver to include/soc/qcom/geni-se.h
> and the Kconfig entry and Makefile rule.
> 
> Validated in both FIFO and DMA modes on IPQ5424 and LeMans platforms.
> 
> Signed-off-by: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
> ---
> Depends-on: https://lore.kernel.org/u-boot/20261006-geni-rx-rfr-watermark-fix-v3-1-b368fe3fbf70@oss.qualcomm.com/
> 
> Changes in v7:
> - Set SE clock rate in set_speed() instead of using clk_get_rate()
> - Pick the closest source rate not above the requested speed
> - Fail set_speed() if no source rate fits
> - Base the transfer timeout on the programmed SPI clock
> - Rename dout/din to txbuf/rxbuf
> - Look up the optional qup-memory interconnect path
> - Shorten commit message, add Linux origin
> - Link to v6: https://lore.kernel.org/u-boot/20261008-spi-v6-v6-1-2a8f6c05ebb8@oss.qualcomm.com/
> 
> Changes in v6:
> - Update Depends-on to the RX_RFR_WATERMARK fix v3 posting (v5 pointed
>   at v2); it still provides geni_se_fifo_depth_mask() used by this driver
> - Fix stale u-boot@lists.denx.de recipient to u-boot@lists.u-boot-project.org
> - Drop stale Link/Message-Id trailers carried over from the v5 posting
> - Link to v5: https://lore.kernel.org/u-boot/20260913-geni-spi-v2-review-v5-1-b80cef576afa@oss.qualcomm.com/
> 
> Changes in v5:
> - Drop the geni_se_fifo_depth_mask() helper addition from this patch;
>   it is now provided by the RX_RFR_WATERMARK fix patch this one
>   depends on, avoiding duplicated fifo-depth decoding logic between
>   the two patches.
> - Link to v4: https://patch.msgid.link/20260828-geni-spi-v2-review-v4-1-8045ff1d7563@oss.qualcomm.com
> 
> Changes in v4:
> - Replace the per-transfer malloc_cache_aligned() RX bounce buffer
>   with a fixed-size, stack-allocated head/mid/tail split, removing
>   any heap or LMB dependency for unaligned SPI transfers.
> - Lower the "firmware not loaded" message from dev_info() to dev_dbg().
> - Link to v3: https://patch.msgid.link/20260828-geni-spi-v2-review-v3-1-228729b62381@oss.qualcomm.com
> 
> Changes in v3:
> - Use GPL-2.0-only SPDX identifier
> - Drop "Based on the Linux GENI SPI driver..." blurb
> - Fix RX DMA cache-invalidate alignment bug via bounce buffer
> - Abort on any transfer error, not just timeout
> - Log DMA TX/RX FSM reset timeouts in the abort path
> - Link to v2: https://lore.kernel.org/u-boot/20260817-geni-spi-v2-v2-1-78a7a4f4a20e@oss.qualcomm.com/
> 
> Changes in v2:
> - Drop cover letter
> - Drop DT property
> - Drop plain-text binding doc
> - Link to v1:
> https://lore.kernel.org/u-boot/20260814104520.3384723-2-vandhiadevan.karunamoorthy@oss.qualcomm.com/
> ---
>  drivers/spi/Kconfig         |   9 +
>  drivers/spi/Makefile        |   1 +
>  drivers/spi/qcom_geni_spi.c | 871 ++++++++++++++++++++++++++++++++++++++++++++
>  include/soc/qcom/geni-se.h  |   8 +
>  4 files changed, 889 insertions(+)
> 
> diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
> index 007ad5e7733..691b317a9fe 100644
> --- a/drivers/spi/Kconfig
> +++ b/drivers/spi/Kconfig
> @@ -463,6 +463,15 @@ config SPI_QUP
>  	  mode supports up to 50MHz, up to four chip selects, programmable
>  	  data path from 4 bits to 32 bits and numerous protocol variants.
>  
> +config SPI_GENI_QCOM
> +	bool "Qualcomm GENI SPI controller"
> +	depends on DM_SPI && QCOM_GENI
> +	help
> +	  Enable support for the SPI Serial Engine of the Qualcomm Generic
> +	  Interface (GENI) based Qualcomm Universal Peripheral (QUP) wrapper.
> +	  Used to access SPI devices such as SPI-NOR flash on Qualcomm SoCs
> +	  that have a GENI/QUPv3 wrapper, e.g. SDM845, SM8250, SA8775P.
> +

Any reason to not have this config option enabled in qcom_defconfig?
Also, for the SPI-NOR use-case enable corresponding options in defconfig
so that users can actually test this functionality.

>  config RENESAS_RPC_SPI
>  	bool "Renesas RPC SPI driver"
>  	depends on RCAR_64 || RZA1
> diff --git a/drivers/spi/Makefile b/drivers/spi/Makefile
> index 13d9c5dce80..c1ade77c75a 100644
> --- a/drivers/spi/Makefile
> +++ b/drivers/spi/Makefile
> @@ -68,6 +68,7 @@ obj-$(CONFIG_OMAP3_SPI) += omap3_spi.o
>  obj-$(CONFIG_PIC32_SPI) += pic32_spi.o
>  obj-$(CONFIG_PL022_SPI) += pl022_spi.o
>  obj-$(CONFIG_SPI_QUP) += spi-qup.o
> +obj-$(CONFIG_SPI_GENI_QCOM) += qcom_geni_spi.o
>  obj-$(CONFIG_SPI_MXIC) += spi-mxic.o
>  obj-$(CONFIG_RENESAS_RPC_SPI) += renesas_rpc_spi.o
>  obj-$(CONFIG_ROCKCHIP_SFC) += rockchip_sfc.o
> diff --git a/drivers/spi/qcom_geni_spi.c b/drivers/spi/qcom_geni_spi.c
> new file mode 100644
> index 00000000000..beed14ba838
> --- /dev/null
> +++ b/drivers/spi/qcom_geni_spi.c
> @@ -0,0 +1,871 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Qualcomm GENI QUPv3 SPI controller driver
> + *
> + * Copyright (c) 2017-2018, The Linux foundation. All rights reserved.
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <log.h>
> +#include <dm.h>
> +#include <dm/device.h>
> +#include <dm/read.h>
> +#include <dm/device_compat.h>
> +#include <linux/delay.h>
> +#include <linux/errno.h>
> +#include <linux/err.h>
> +#include <linux/bitops.h>
> +#include <linux/kernel.h>
> +#include <linux/math64.h>
> +#include <asm/cache.h>
> +#include <asm/io.h>
> +#include <cpu_func.h>
> +#include <spi.h>
> +#include <clk.h>
> +#include <interconnect.h>
> +#include <time.h>
> +#include <soc/qcom/geni-se.h>
> +#include <soc/qcom/qup-fw-load.h>
> +
> +/* SPI-protocol-specific SE registers, on top of the generic ones in geni-se.h */
> +#define SE_SPI_CPHA			0x224
> +#define SE_SPI_LOOPBACK		0x22c
> +#define SE_SPI_CPOL			0x230
> +#define SE_SPI_DEMUX_OUTPUT_INV	0x24c
> +#define SE_SPI_DEMUX_SEL		0x250
> +#define SE_SPI_TRANS_CFG		0x25c
> +#define SE_SPI_DELAYS_COUNTERS		0x278
> +#define SE_SPI_WORD_LEN		0x268
> +#define SE_SPI_TX_TRANS_LEN		0x26c
> +#define SE_SPI_RX_TRANS_LEN		0x270
> +
> +/* Maximum number of source rates probed from the clock provider */
> +#define MAX_CLK_PERF_LEVEL		32
> +
> +#define CPHA				BIT(0)
> +
> +#define LOOPBACK_ENABLE			0x1
> +#define LOOPBACK_MSK			GENMASK(1, 0)
> +
> +#define CPOL				BIT(2)
> +
> +/* SE_SPI_TRANS_CFG */
> +#define CS_TOGGLE			BIT(1)
> +
> +#define WORD_LEN_MSK			GENMASK(9, 0)
> +#define SPI_WORD_LEN_BITS		8
> +#define MIN_WORD_LEN			4
> +
> +#define SPI_TX_ONLY			1
> +#define SPI_RX_ONLY			2
> +#define SPI_TX_RX			7
> +#define FRAGMENTATION			BIT(2)
> +
> +#define SPI_ERR	(M_CMD_OVERRUN_EN | M_ILLEGAL_CMD_EN | M_CMD_FAILURE_EN | \
> +		  M_RX_FIFO_RD_ERR_EN | M_RX_FIFO_WR_ERR_EN | \
> +		  M_TX_FIFO_RD_ERR_EN | M_TX_FIFO_WR_ERR_EN)
> +
> +#define SPI_XFER_TIMEOUT_MS		250
> +
> +/* SPI-NOR reads/writes are page/sector sized; skip DMA setup below this */
> +#define SPI_DMA_MIN_XFER_BYTES		64
> +
> +struct qcom_geni_spi_priv {
> +	phys_addr_t wrapper;
> +	phys_addr_t base;
> +	struct clk se;
> +	u32 tx_wm;
> +	u32 tx_fifo_depth;
> +	u32 bpw;
> +	u32 bytes_per_fifo_word;
> +	u32 oversampling;
> +	ulong sclk_hz;
> +	bool fifo_capable;
> +};
> +
> +/* Bytes packed into each 32-bit FIFO word, based on word length */
> +static unsigned int qcom_geni_spi_bytes_per_fifo_word(unsigned int bpw)
> +{
> +	if (bpw <= 8)
> +		return 4;
> +	else if (bpw <= 16)
> +		return 2;
> +	return 1;
> +}
> +
> +/* Scale the wait budget with transfer size instead of a flat constant */
> +static ulong qcom_geni_spi_xfer_timeout_ms(struct qcom_geni_spi_priv *priv,
> +					   unsigned int len)
> +{
> +	/* Use the programmed SPI clock, the SE clock is not the bit rate */
> +	ulong rate = priv->sclk_hz;
> +	ulong ms;
> +
> +	if (IS_ERR_VALUE(rate) || !rate)
> +		return SPI_XFER_TIMEOUT_MS + len / 1000;
> +
> +	/* len is in bytes; add generous margin for controller/DMA overhead */
> +	ms = DIV_ROUND_UP_ULL((u64)len * 8 * 1000, rate) * 4;
> +
> +	return max_t(ulong, ms, SPI_XFER_TIMEOUT_MS);
> +}
> +
> +#define NUM_PACKING_VECTORS		4
> +#define PACKING_START_SHIFT		5
> +#define PACKING_DIR_SHIFT		4
> +#define PACKING_LEN_SHIFT		1
> +#define PACKING_STOP_BIT		BIT(0)
> +#define PACKING_VECTOR_SHIFT		10

Keep macros at the top along with others.

> +
> +/* Configure how the SE packs/unpacks "bpw"-bit words into 32-bit FIFO entries */
> +static void qcom_geni_spi_config_packing(struct qcom_geni_spi_priv *priv, int bpw,
> +					 bool msb_to_lsb)
> +{
> +	u32 cfg0, cfg1, cfg[NUM_PACKING_VECTORS] = {0};
> +	int len, temp_bpw = bpw;
> +	int idx_start = msb_to_lsb ? bpw - 1 : 0;
> +	int idx = idx_start;
> +	int idx_delta = msb_to_lsb ? -BITS_PER_BYTE : BITS_PER_BYTE;
> +	int i, iter, pack_words;
> +	unsigned int ceil_bpw;
> +
> +	if (bpw <= 8)
> +		pack_words = 4;
> +	else if (bpw <= 16)
> +		pack_words = 2;
> +	else
> +		pack_words = 1;
> +
> +	ceil_bpw = (bpw & (BITS_PER_BYTE - 1)) ?
> +		((bpw & ~(BITS_PER_BYTE - 1)) + BITS_PER_BYTE) : bpw;
> +
> +	iter = (ceil_bpw * pack_words) >> 3;
> +	if (iter <= 0 || iter > NUM_PACKING_VECTORS)
> +		return;
> +
> +	for (i = 0; i < iter; i++) {
> +		len = min_t(int, temp_bpw, BITS_PER_BYTE) - 1;
> +		cfg[i] = idx << PACKING_START_SHIFT;
> +		cfg[i] |= msb_to_lsb << PACKING_DIR_SHIFT;
> +		cfg[i] |= len << PACKING_LEN_SHIFT;
> +
> +		if (temp_bpw <= BITS_PER_BYTE) {
> +			idx = ((i + 1) * BITS_PER_BYTE) + idx_start;
> +			temp_bpw = bpw;
> +		} else {
> +			idx = idx + idx_delta;
> +			temp_bpw = temp_bpw - BITS_PER_BYTE;
> +		}
> +	}
> +	cfg[iter - 1] |= PACKING_STOP_BIT;
> +	cfg0 = cfg[0] | (cfg[1] << PACKING_VECTOR_SHIFT);
> +	cfg1 = cfg[2] | (cfg[3] << PACKING_VECTOR_SHIFT);
> +
> +	writel(cfg0, priv->base + SE_GENI_TX_PACKING_CFG0);
> +	writel(cfg1, priv->base + SE_GENI_TX_PACKING_CFG1);
> +	writel(cfg0, priv->base + SE_GENI_RX_PACKING_CFG0);
> +	writel(cfg1, priv->base + SE_GENI_RX_PACKING_CFG1);
> +
> +	writel(bpw / 16, priv->base + SE_GENI_BYTE_GRAN);
> +}
> +
> +static int qcom_geni_spi_fifo_xfer(struct qcom_geni_spi_priv *priv, const u8 *tx,
> +				   u8 *rx, unsigned int len, ulong timeout_ms)
> +{
> +	ulong start = get_timer(0);
> +	unsigned int tx_cur = 0, rx_cur = 0;
> +
> +	while (get_timer(start) < timeout_ms) {
> +		u32 status = readl(priv->base + SE_GENI_M_IRQ_STATUS);
> +		unsigned int i;
> +
> +		if (status & SPI_ERR) {
> +			writel(status, priv->base + SE_GENI_M_IRQ_CLEAR);
> +			if (tx)
> +				writel(0, priv->base + SE_GENI_TX_WATERMARK_REG);
> +			return -EIO;
> +		}
> +
> +		if (tx && (status & M_TX_FIFO_WATERMARK_EN)) {
> +			for (i = 0; i < priv->tx_wm && tx_cur < len; i++) {
> +				u32 word = 0;
> +				unsigned int p;
> +
> +				for (p = 0; p < priv->bytes_per_fifo_word && tx_cur < len; p++)
> +					word |= tx[tx_cur++] << (p * 8);
> +
> +				writel(word, priv->base + SE_GENI_TX_FIFOn);
> +			}
> +
> +			if (tx_cur == len)
> +				writel(0, priv->base + SE_GENI_TX_WATERMARK_REG);
> +		}
> +
> +		if (status & (M_RX_FIFO_WATERMARK_EN | M_RX_FIFO_LAST_EN)) {
> +			u32 rxstatus = readl(priv->base + SE_GENI_RX_FIFO_STATUS);
> +			u32 rxcnt = rxstatus & RX_FIFO_WC_MSK;
> +
> +			if (rx) {
> +				for (i = 0; rx_cur < len && i < rxcnt; i++) {
> +					u32 word = readl(priv->base + SE_GENI_RX_FIFOn);
> +					unsigned int p;
> +
> +					for (p = 0; p < priv->bytes_per_fifo_word &&
> +					     rx_cur < len; p++) {
> +						rx[rx_cur++] = word & 0xff;
> +						word >>= 8;
> +					}
> +				}
> +			} else {
> +				for (i = 0; i < rxcnt; i++)
> +					readl(priv->base + SE_GENI_RX_FIFOn);
> +			}
> +		}
> +
> +		writel(status, priv->base + SE_GENI_M_IRQ_CLEAR);
> +
> +		if (status & M_CMD_DONE_EN) {
> +			/* Drain any residual RX words after CMD_DONE */
> +			if (rx && rx_cur < len) {
> +				u32 rxstatus = readl(priv->base + SE_GENI_RX_FIFO_STATUS);
> +				u32 rxcnt = rxstatus & RX_FIFO_WC_MSK;
> +				unsigned int i;
> +
> +				for (i = 0; rx_cur < len && i < rxcnt; i++) {
> +					u32 word = readl(priv->base + SE_GENI_RX_FIFOn);
> +					unsigned int p;
> +
> +					for (p = 0; p < priv->bytes_per_fifo_word &&
> +					     rx_cur < len; p++) {
> +						rx[rx_cur++] = word & 0xff;
> +						word >>= 8;
> +					}
> +				}
> +			}
> +			return 0;
> +		}
> +	}
> +
> +	return -ETIMEDOUT;
> +}
> +
> +static int qcom_geni_spi_abort(struct udevice *dev, struct qcom_geni_spi_priv *priv)
> +{
> +	ulong start = get_timer(0);
> +	u32 status;
> +
> +	writel(M_GENI_CMD_ABORT, priv->base + SE_GENI_M_CMD_CTRL_REG);
> +
> +	do {
> +		status = readl(priv->base + SE_GENI_M_IRQ_STATUS);
> +		if (get_timer(start) > SPI_XFER_TIMEOUT_MS)
> +			return -ETIMEDOUT;
> +	} while (!(status & M_CMD_ABORT_EN));
> +
> +	writel(status, priv->base + SE_GENI_M_IRQ_CLEAR);
> +
> +	/* Reset TX/RX DMA FSMs so the next transfer starts clean */
> +	start = get_timer(0);
> +	writel(1, priv->base + SE_DMA_TX_FSM_RST);
> +	do {
> +		status = readl(priv->base + SE_DMA_TX_IRQ_STAT);
> +		if (get_timer(start) > SPI_XFER_TIMEOUT_MS) {
> +			dev_err(dev, "DMA TX RESET failed\n");
> +			break;
> +		}
> +	} while (!(status & TX_RESET_DONE));
> +	writel(status, priv->base + SE_DMA_TX_IRQ_CLR);
> +
> +	start = get_timer(0);
> +	writel(1, priv->base + SE_DMA_RX_FSM_RST);
> +	do {
> +		status = readl(priv->base + SE_DMA_RX_IRQ_STAT);
> +		if (get_timer(start) > SPI_XFER_TIMEOUT_MS) {
> +			dev_err(dev, "DMA RX RESET failed\n");
> +			break;
> +		}
> +	} while (!(status & RX_RESET_DONE));

All these timer loops above you can simplify with readl_poll_timeout().

> +	writel(status, priv->base + SE_DMA_RX_IRQ_CLR);
> +
> +	return 0;
> +}
> +
> +/* SE-DMA: the SE moves data directly to/from a physical buffer */
> +static void qcom_geni_spi_dma_tx_start(struct qcom_geni_spi_priv *priv, const u8 *tx,
> +				       unsigned int len)
> +{
> +	phys_addr_t buf = (phys_addr_t)(uintptr_t)tx;
> +
> +	flush_dcache_range(ALIGN_DOWN((ulong)tx, ARCH_DMA_MINALIGN),
> +			   ALIGN((ulong)tx + len, ARCH_DMA_MINALIGN));
> +
> +	writel(lower_32_bits(buf), priv->base + SE_DMA_TX_PTR_L);
> +	writel(upper_32_bits(buf), priv->base + SE_DMA_TX_PTR_H);
> +	writel(GENI_SE_DMA_EOT_BUF, priv->base + SE_DMA_TX_ATTR);
> +	writel(len, priv->base + SE_DMA_TX_LEN);
> +}
> +
> +static void qcom_geni_spi_dma_rx_start(struct qcom_geni_spi_priv *priv, u8 *rx,
> +				       unsigned int len)
> +{
> +	phys_addr_t buf = (phys_addr_t)(uintptr_t)rx;
> +
> +	/* Discard stale dirty cache lines before the DMA write lands */
> +	invalidate_dcache_range(ALIGN_DOWN((ulong)rx, ARCH_DMA_MINALIGN),
> +				ALIGN((ulong)rx + len, ARCH_DMA_MINALIGN));
> +
> +	writel(lower_32_bits(buf), priv->base + SE_DMA_RX_PTR_L);
> +	writel(upper_32_bits(buf), priv->base + SE_DMA_RX_PTR_H);
> +	writel(0, priv->base + SE_DMA_RX_ATTR);
> +	writel(len, priv->base + SE_DMA_RX_LEN);
> +}
> +
> +static int qcom_geni_spi_dma_wait_tx(struct qcom_geni_spi_priv *priv, ulong timeout_ms)
> +{
> +	ulong start = get_timer(0);
> +	u32 status;
> +
> +	while (get_timer(start) < timeout_ms) {
> +		status = readl(priv->base + SE_DMA_TX_IRQ_STAT);
> +		if (!status) {
> +			udelay(1);
> +			continue;
> +		}

Simplify using readl_poll_sleep_timeout().

> +
> +		writel(status, priv->base + SE_DMA_TX_IRQ_CLR);
> +
> +		if (status & TX_SBE)
> +			return -EIO;
> +		if (status & TX_DMA_DONE)
> +			return 0;
> +	}
> +
> +	return -ETIMEDOUT;
> +}
> +
> +static int qcom_geni_spi_dma_wait_rx(struct qcom_geni_spi_priv *priv, u8 *rx,
> +				     unsigned int len, ulong timeout_ms)
> +{
> +	ulong start = get_timer(0);
> +	u32 status;
> +
> +	while (get_timer(start) < timeout_ms) {
> +		status = readl(priv->base + SE_DMA_RX_IRQ_STAT);
> +		if (!status) {
> +			udelay(1);
> +			continue;
> +		}

Ditto here.

-Sumit

> +
> +		writel(status, priv->base + SE_DMA_RX_IRQ_CLR);
> +
> +		if (status & RX_SBE)
> +			return -EIO;
> +		if (status & RX_DMA_DONE) {
> +			/* Force the AXI write to retire before trusting the buffer */
> +			readl(priv->base + SE_DMA_RX_LEN);
> +			invalidate_dcache_range(ALIGN_DOWN((ulong)rx, ARCH_DMA_MINALIGN),
> +						ALIGN((ulong)rx + len, ARCH_DMA_MINALIGN));
> +			return 0;
> +		}
> +	}
> +
> +	return -ETIMEDOUT;
> +}
> +
> +static int qcom_geni_spi_dma_xfer_wait(struct qcom_geni_spi_priv *priv, const u8 *tx,
> +				       u8 *rx, unsigned int len, ulong timeout_ms)
> +{
> +	int ret;
> +
> +	if (tx) {
> +		ret = qcom_geni_spi_dma_wait_tx(priv, timeout_ms);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	if (rx) {
> +		ret = qcom_geni_spi_dma_wait_rx(priv, rx, len, timeout_ms);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +/* TX/RX_TRANS_LEN and DMA_TX/RX_LEN are 24-bit HW fields; split large transfers */
> +#define SPI_GENI_MAX_XFER_BYTES		0xFFFFFF
> +
> +/* RX DMA requires a cache-line-aligned start and length to invalidate safely */
> +static bool qcom_geni_spi_rx_needs_bounce(const void *rx, unsigned int len)
> +{
> +	return !IS_ALIGNED((ulong)rx, ARCH_DMA_MINALIGN) ||
> +	       !IS_ALIGNED(len, ARCH_DMA_MINALIGN);
> +}
> +
> +static int qcom_geni_spi_xfer_chunk(struct udevice *dev, struct qcom_geni_spi_priv *priv,
> +				    unsigned int len, const void *txbuf, void *rxbuf,
> +				    bool use_dma, bool last_chunk, ulong timeout_ms)
> +{
> +	u32 cmd, m_param = 0;
> +	int ret;
> +
> +	writel(txbuf ? len : 0, priv->base + SE_SPI_TX_TRANS_LEN);
> +	writel(rxbuf ? len : 0, priv->base + SE_SPI_RX_TRANS_LEN);
> +
> +	/* SPI_TX_ONLY | SPI_RX_ONLY is not a valid opcode, use SPI_TX_RX instead */
> +	if (txbuf && rxbuf)
> +		cmd = SPI_TX_RX;
> +	else if (rxbuf)
> +		cmd = SPI_RX_ONLY;
> +	else if (txbuf)
> +		cmd = SPI_TX_ONLY;
> +	else
> +		cmd = 0;
> +
> +	if (!last_chunk)
> +		m_param |= FRAGMENTATION;
> +
> +	if (use_dma) {
> +		setbits_le32(priv->base + SE_GENI_DMA_MODE_EN, GENI_DMA_MODE_EN);
> +
> +		/* DMA: issue M_CMD0 first, then arm DMA descriptors */
> +		writel((cmd << M_OPCODE_SHFT) | (m_param & M_PARAMS_MSK),
> +		       priv->base + SE_GENI_M_CMD0);
> +		if (rxbuf)
> +			qcom_geni_spi_dma_rx_start(priv, rxbuf, len);
> +		if (txbuf)
> +			qcom_geni_spi_dma_tx_start(priv, txbuf, len);
> +
> +		ret = qcom_geni_spi_dma_xfer_wait(priv, txbuf, rxbuf, len, timeout_ms);
> +
> +		/* Clear M_CMD_DONE so status doesn't accumulate across transfers */
> +		writel(readl(priv->base + SE_GENI_M_IRQ_STATUS),
> +		       priv->base + SE_GENI_M_IRQ_CLEAR);
> +	} else {
> +		clrbits_le32(priv->base + SE_GENI_DMA_MODE_EN, GENI_DMA_MODE_EN);
> +
> +		/*
> +		 * Set watermarks before M_CMD0. Only set TX_WATERMARK when
> +		 * we have TX data, since SPI_RX_ONLY doesn't use the TX FIFO.
> +		 */
> +		if (txbuf)
> +			writel(1, priv->base + SE_GENI_TX_WATERMARK_REG);
> +		/* RX_WATERMARK=0: SE fires RX_FIFO_LAST at end of transfer */
> +		if (rxbuf)
> +			writel(0, priv->base + SE_GENI_RX_WATERMARK_REG);
> +
> +		writel((cmd << M_OPCODE_SHFT) | (m_param & M_PARAMS_MSK),
> +		       priv->base + SE_GENI_M_CMD0);
> +
> +		ret = qcom_geni_spi_fifo_xfer(priv, txbuf, rxbuf, len, timeout_ms);
> +	}
> +
> +	return ret;
> +}
> +
> +static int qcom_geni_spi_xfer_once(struct udevice *dev, unsigned int len,
> +				   const void *txbuf, void *rxbuf, bool xfer_end)
> +{
> +	struct udevice *bus = dev_get_parent(dev);
> +	struct qcom_geni_spi_priv *priv = dev_get_priv(bus);
> +	ulong timeout_ms = qcom_geni_spi_xfer_timeout_ms(priv, len);
> +	bool use_dma = !priv->fifo_capable || len >= SPI_DMA_MIN_XFER_BYTES;
> +	u8 edge_buf[2][ARCH_DMA_MINALIGN] __aligned(ARCH_DMA_MINALIGN);
> +	unsigned int head_len = 0, tail_len = 0, mid_len = len, done = 0;
> +	int ret = 0;
> +
> +	if (rxbuf && use_dma && qcom_geni_spi_rx_needs_bounce(rxbuf, len)) {
> +		head_len = min_t(unsigned int,
> +				 ALIGN((ulong)rxbuf, ARCH_DMA_MINALIGN) - (ulong)rxbuf,
> +				 len);
> +		tail_len = (len - head_len) % ARCH_DMA_MINALIGN;
> +		mid_len = len - head_len - tail_len;
> +	}
> +
> +	if (head_len) {
> +		ret = qcom_geni_spi_xfer_chunk(dev, priv, head_len, txbuf, edge_buf[0],
> +					       use_dma, xfer_end && !mid_len && !tail_len,
> +					       timeout_ms);
> +		if (!ret)
> +			memcpy(rxbuf, edge_buf[0], head_len);
> +		done += head_len;
> +	}
> +
> +	if (!ret && mid_len) {
> +		ret = qcom_geni_spi_xfer_chunk(dev, priv, mid_len,
> +					       txbuf ? (const u8 *)txbuf + done : NULL,
> +					       rxbuf ? (u8 *)rxbuf + done : NULL,
> +					       use_dma, xfer_end && !tail_len, timeout_ms);
> +		done += mid_len;
> +	}
> +
> +	if (!ret && tail_len) {
> +		ret = qcom_geni_spi_xfer_chunk(dev, priv, tail_len,
> +					       txbuf ? (const u8 *)txbuf + done : NULL,
> +					       edge_buf[1], use_dma, xfer_end, timeout_ms);
> +		if (!ret)
> +			memcpy((u8 *)rxbuf + done, edge_buf[1], tail_len);
> +	}
> +
> +	if (ret) {
> +		int abort_ret = qcom_geni_spi_abort(dev, priv);
> +
> +		if (abort_ret)
> +			dev_err(dev, "abort failed: %d\n", abort_ret);
> +	}
> +
> +	return ret;
> +}
> +
> +static int qcom_geni_spi_xfer(struct udevice *dev, unsigned int bitlen,
> +			      const void *txbuf, void *rxbuf, unsigned long flags)
> +{
> +	struct udevice *bus = dev_get_parent(dev);
> +	struct qcom_geni_spi_priv *priv = dev_get_priv(bus);
> +	unsigned int len = DIV_ROUND_UP(bitlen, 8);
> +	unsigned int done = 0;
> +	int ret;
> +
> +	if (flags & SPI_XFER_BEGIN)
> +		writel(0xffffffff, priv->base + SE_GENI_M_IRQ_CLEAR);
> +
> +	while (done < len) {
> +		unsigned int chunk = min_t(unsigned int, len - done,
> +					    SPI_GENI_MAX_XFER_BYTES);
> +		bool xfer_end = (flags & SPI_XFER_END) && (done + chunk == len);
> +
> +		ret = qcom_geni_spi_xfer_once(dev,
> +					      chunk,
> +					  txbuf ? (const u8 *)txbuf + done : NULL,
> +					  rxbuf ? (u8 *)rxbuf + done : NULL,
> +					  xfer_end);
> +		if (ret)
> +			return ret;
> +
> +		done += chunk;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * qcom_geni_spi_set_speed() - Set the SPI clock for a bus speed
> + * @bus:	SPI controller device
> + * @speed:	Requested SPI clock in Hz
> + *
> + * The Serial Engine source clock is shared by every protocol on the QUP
> + * wrapper, so the rate left by earlier boot stages cannot be assumed.
> + *
> + * This relies on the clock provider implementing the SE clock in
> + * clk_set_rate() and returning the rate it granted. .round_rate is not
> + * used because the Qualcomm clock provider does not implement it.
> + *
> + * The exact rate (oversampling * @speed) is tried first and used if the
> + * provider grants it. Otherwise the source rates are enumerated by
> + * requesting rate + 1 repeatedly, which assumes the provider grants the
> + * first rate that is >= the request, as qcom_find_freq() does. This walks
> + * the source rates in ascending order, as geni_se_clk_tbl_get() does in
> + * Linux. The source rate whose divided output is closest to, and not
> + * above, @speed is kept and the divider is derived from it.
> + *
> + * Return: 0 on success, -EINVAL if @speed is 0 or no source rate can
> + * reach it, or the error from clk_set_rate()
> + */
> +static int qcom_geni_spi_set_speed(struct udevice *bus, uint speed)
> +{
> +	struct qcom_geni_spi_priv *priv = dev_get_priv(bus);
> +	ulong req, rate, next = 1, prev = 0, best_rate = 0, best_delta = ULONG_MAX;
> +	u32 div, best_div = 1;
> +	int i;
> +
> +	if (!speed)
> +		return -EINVAL;
> +
> +	req = (ulong)priv->oversampling * speed;
> +
> +	/* A provider that can make the exact rate needs no search */
> +	rate = clk_set_rate(&priv->se, req);
> +	if (!IS_ERR_VALUE(rate) && rate == req) {
> +		best_rate = rate;
> +		goto program;
> +	}
> +
> +	for (i = 0; i < MAX_CLK_PERF_LEVEL; i++) {
> +		ulong delta;
> +
> +		rate = clk_set_rate(&priv->se, next);
> +		if (IS_ERR_VALUE(rate) || !rate) {
> +			if (best_rate)
> +				break;
> +			dev_err(bus, "failed to set SE clock for %u Hz: %ld\n",
> +				speed, (long)rate);
> +			return IS_ERR_VALUE(rate) ? (int)rate : -EINVAL;
> +		}
> +
> +		/* Same rate again: the provider has no higher source rate */
> +		if (rate <= prev)
> +			break;
> +		prev = rate;
> +
> +		div = DIV_ROUND_UP(rate, req);
> +		if (div > (CLK_DIV_MSK >> CLK_DIV_SHFT)) {
> +			/* Higher source rates only need a larger divider */
> +			break;
> +		}
> +
> +		delta = abs_diff(req, rate / div);
> +		if (delta < best_delta) {
> +			best_delta = delta;
> +			best_rate = rate;
> +			best_div = div;
> +		}
> +
> +		if (!delta)
> +			break;
> +
> +		next = rate + 1;
> +	}
> +
> +	if (!best_rate) {
> +		dev_err(bus, "no SE clock rate for %u Hz\n", speed);
> +		return -EINVAL;
> +	}
> +
> +	/* The last probed rate may not be the best one */
> +	if (rate != best_rate) {
> +		rate = clk_set_rate(&priv->se, best_rate);
> +		if (IS_ERR_VALUE(rate) || rate != best_rate) {
> +			dev_err(bus, "failed to set SE clock for %u Hz\n", speed);
> +			return -EINVAL;
> +		}
> +	}
> +
> +program:
> +	priv->sclk_hz = best_rate / (best_div * priv->oversampling);
> +
> +	writel(0, priv->base + SE_GENI_CLK_SEL);
> +	writel((best_div << CLK_DIV_SHFT) | SER_CLK_EN, priv->base + GENI_SER_M_CLK_CFG);
> +
> +	return 0;
> +}
> +
> +static int qcom_geni_spi_set_mode(struct udevice *bus, uint mode)
> +{
> +	struct qcom_geni_spi_priv *priv = dev_get_priv(bus);
> +	u32 val;
> +
> +	val = readl(priv->base + SE_SPI_LOOPBACK);
> +	val &= ~LOOPBACK_MSK;
> +	if (mode & SPI_LOOP)
> +		val |= LOOPBACK_ENABLE;
> +	writel(val, priv->base + SE_SPI_LOOPBACK);
> +
> +	val = readl(priv->base + SE_SPI_CPHA);
> +	if (mode & SPI_CPHA)
> +		val |= CPHA;
> +	else
> +		val &= ~CPHA;
> +	writel(val, priv->base + SE_SPI_CPHA);
> +
> +	val = readl(priv->base + SE_SPI_CPOL);
> +	if (mode & SPI_CPOL)
> +		val |= CPOL;
> +	else
> +		val &= ~CPOL;
> +	writel(val, priv->base + SE_SPI_CPOL);
> +
> +	return 0;
> +}
> +
> +static int qcom_geni_spi_claim_bus(struct udevice *dev)
> +{
> +	struct udevice *bus = dev_get_parent(dev);
> +	struct qcom_geni_spi_priv *priv = dev_get_priv(bus);
> +	struct dm_spi_slave_plat *slave_plat = dev_get_parent_plat(dev);
> +	unsigned int cs = slave_plat->cs[0];
> +	unsigned int bpw = slave_plat->wordlen ? slave_plat->wordlen : SPI_WORD_LEN_BITS;
> +
> +	priv->bpw = bpw;
> +	priv->bytes_per_fifo_word = qcom_geni_spi_bytes_per_fifo_word(bpw);
> +
> +	writel((bpw - MIN_WORD_LEN) & WORD_LEN_MSK, priv->base + SE_SPI_WORD_LEN);
> +	writel(cs, priv->base + SE_SPI_DEMUX_SEL);
> +	writel(slave_plat->mode & SPI_CS_HIGH ? BIT(cs) : 0,
> +	       priv->base + SE_SPI_DEMUX_OUTPUT_INV);
> +
> +	qcom_geni_spi_config_packing(priv, bpw, true);
> +
> +	writel(0xffffffff, priv->base + SE_GENI_M_IRQ_CLEAR);
> +
> +	return 0;
> +}
> +
> +static int qcom_geni_spi_release_bus(struct udevice *dev)
> +{
> +	return 0;
> +}
> +
> +static u32 qcom_geni_spi_get_tx_fifo_depth(struct qcom_geni_spi_priv *priv)
> +{
> +	u32 val, hw_version, depth_mask;
> +
> +	hw_version = readl(priv->wrapper + QUP_HW_VER_REG);
> +	depth_mask = geni_se_fifo_depth_mask(hw_version, TX_FIFO_DEPTH_MSK_256_BYTES,
> +					     TX_FIFO_DEPTH_MSK);
> +
> +	val = readl(priv->base + SE_HW_PARAM_0);
> +
> +	return (val & depth_mask) >> TX_FIFO_DEPTH_SHFT;
> +}
> +
> +/* QUP v1.0 undersamples the SPI clock and needs 2x the requested bit rate */
> +static u32 qcom_geni_spi_get_oversampling(struct qcom_geni_spi_priv *priv)
> +{
> +	u32 hw_version = readl(priv->wrapper + QUP_HW_VER_REG);
> +	u32 hw_major = GENI_SE_VERSION_MAJOR(hw_version);
> +	u32 hw_minor = GENI_SE_VERSION_MINOR(hw_version);
> +
> +	if (hw_major == 1 && hw_minor == 0)
> +		return 2;
> +
> +	return 1;
> +}
> +
> +static void qcom_geni_spi_hw_init(struct qcom_geni_spi_priv *priv)
> +{
> +	u32 val;
> +
> +	writel(0xffffffff, priv->base + SE_GENI_M_IRQ_CLEAR);
> +
> +	val = readl(priv->base + GENI_CGC_CTRL);
> +	val |= DEFAULT_CGC_EN;
> +	writel(val, priv->base + GENI_CGC_CTRL);
> +
> +	writel(DEFAULT_IO_OUTPUT_CTRL_MSK, priv->base + GENI_OUTPUT_CTRL);
> +	writel(FORCE_DEFAULT, priv->base + GENI_FORCE_DEFAULT_REG);
> +
> +	val = readl(priv->base + SE_IRQ_EN);
> +	val |= GENI_M_IRQ_EN;
> +	writel(val, priv->base + SE_IRQ_EN);
> +
> +	writel(priv->tx_wm, priv->base + SE_GENI_TX_WATERMARK_REG);
> +
> +	val = readl(priv->base + SE_GENI_M_IRQ_EN);
> +	val |= M_COMMON_GENI_M_IRQ_EN | M_CMD_DONE_EN | SPI_ERR;
> +	writel(val, priv->base + SE_GENI_M_IRQ_EN);
> +
> +	writel(0xffffffff, priv->base + SE_DMA_TX_IRQ_CLR);
> +	writel(0xffffffff, priv->base + SE_DMA_RX_IRQ_CLR);
> +	writel(TX_DMA_DONE | TX_SBE, priv->base + SE_DMA_TX_IRQ_EN_SET);
> +	writel(RX_DMA_DONE | RX_SBE, priv->base + SE_DMA_RX_IRQ_EN_SET);
> +
> +	/* We always control CS manually, don't let the SE auto-toggle it */
> +	val = readl(priv->base + SE_SPI_TRANS_CFG);
> +	val &= ~CS_TOGGLE;
> +	writel(val, priv->base + SE_SPI_TRANS_CFG);
> +}
> +
> +static int qcom_geni_spi_probe(struct udevice *dev)
> +{
> +	struct qcom_geni_spi_priv *priv = dev_get_priv(dev);
> +	struct icc_path *icc;
> +	u32 proto;
> +	int ret;
> +
> +	priv->wrapper = dev_read_addr(dev->parent);
> +	if (priv->wrapper == FDT_ADDR_T_NONE)
> +		return -EINVAL;
> +
> +	priv->base = dev_read_addr(dev);
> +	if (priv->base == FDT_ADDR_T_NONE)
> +		return -EINVAL;
> +
> +	/* NULL (no interconnects property) is not an error, only report failures */
> +	icc = of_icc_get(dev, "qup-memory");
> +	if (IS_ERR(icc))
> +		dev_err(dev, "qup-memory path failed: %ld\n", PTR_ERR(icc));
> +
> +	ret = clk_get_by_name(dev, "se", &priv->se);
> +	if (ret) {
> +		dev_err(dev, "clk_get_by_name(se) failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = clk_enable(&priv->se);
> +	if (ret) {
> +		dev_err(dev, "clk_enable(se) failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	proto = readl(priv->base + GENI_FW_REVISION_RO);
> +	proto &= FW_REV_PROTOCOL_MSK;
> +	proto >>= FW_REV_PROTOCOL_SHFT;
> +
> +	if (proto == GENI_SE_INVALID_PROTO) {
> +		dev_dbg(dev, "firmware not loaded, loading now\n");
> +		ret = qcom_geni_load_firmware(priv->base, dev);
> +		if (ret) {
> +			dev_err(dev, "firmware load failed: %d\n", ret);
> +			clk_disable(&priv->se);
> +			return ret;
> +		}
> +		proto = readl(priv->base + GENI_FW_REVISION_RO);
> +		proto &= FW_REV_PROTOCOL_MSK;
> +		proto >>= FW_REV_PROTOCOL_SHFT;
> +		dev_info(dev, "firmware loaded, proto=0x%x\n", proto);
> +	} else {
> +		dev_info(dev, "firmware already loaded, proto=0x%x\n", proto);
> +	}
> +
> +	if (proto != GENI_SE_SPI) {
> +		dev_err(dev, "Invalid proto %d\n", proto);
> +		clk_disable(&priv->se);
> +		return -ENXIO;
> +	}
> +
> +	/*
> +	 * SE-DMA is an inherent capability of the GENI SE core (mirrors
> +	 * upstream Linux's spi-geni-qcom.c, which never gates SE-DMA by DT
> +	 * or hardware version). Only FIFO availability needs checking here.
> +	 */
> +	priv->fifo_capable = !(readl(priv->base + GENI_IF_DISABLE_RO) & FIFO_IF_DISABLE);
> +
> +	priv->tx_fifo_depth = qcom_geni_spi_get_tx_fifo_depth(priv);
> +	if (!priv->tx_fifo_depth) {
> +		dev_err(dev, "Invalid TX FIFO depth\n");
> +		clk_disable(&priv->se);
> +		return -ENXIO;
> +	}
> +	priv->tx_wm = priv->tx_fifo_depth - 1;
> +	priv->oversampling = qcom_geni_spi_get_oversampling(priv);
> +
> +	qcom_geni_spi_hw_init(priv);
> +
> +	return 0;
> +}
> +
> +static const struct dm_spi_ops qcom_geni_spi_ops = {
> +	.claim_bus	= qcom_geni_spi_claim_bus,
> +	.release_bus	= qcom_geni_spi_release_bus,
> +	.xfer		= qcom_geni_spi_xfer,
> +	.set_speed	= qcom_geni_spi_set_speed,
> +	.set_mode	= qcom_geni_spi_set_mode,
> +	/*
> +	 * cs_info is not needed, since we require all chip selects to be
> +	 * in the device tree explicitly
> +	 */
> +};
> +
> +static const struct udevice_id qcom_geni_spi_ids[] = {
> +	{ .compatible = "qcom,geni-spi" },
> +	{ }
> +};
> +
> +U_BOOT_DRIVER(qcom_geni_spi) = {
> +	.name	= "qcom_geni_spi",
> +	.id	= UCLASS_SPI,
> +	.of_match = qcom_geni_spi_ids,
> +	.probe	= qcom_geni_spi_probe,
> +	.priv_auto = sizeof(struct qcom_geni_spi_priv),
> +	.ops	= &qcom_geni_spi_ops,
> +};
> diff --git a/include/soc/qcom/geni-se.h b/include/soc/qcom/geni-se.h
> index 3063b37010d..7abdc76a6ed 100644
> --- a/include/soc/qcom/geni-se.h
> +++ b/include/soc/qcom/geni-se.h
> @@ -64,10 +64,18 @@ enum geni_se_protocol_type {
>  #define SE_GENI_RX_WATERMARK_REG	0x810
>  #define SE_GENI_RX_RFR_WATERMARK_REG	0x814
>  #define SE_GENI_IOS			0x908
> +#define SE_DMA_TX_PTR_L			0xc30
> +#define SE_DMA_TX_PTR_H			0xc34
> +#define SE_DMA_TX_ATTR			0xc38
> +#define SE_DMA_TX_LEN			0xc3c
>  #define SE_DMA_TX_IRQ_STAT		0xc40
>  #define SE_DMA_TX_IRQ_CLR		0xc44
>  #define SE_DMA_TX_IRQ_EN_SET		0xc4c
>  #define SE_DMA_TX_FSM_RST		0xc58
> +#define SE_DMA_RX_PTR_L			0xd30
> +#define SE_DMA_RX_PTR_H			0xd34
> +#define SE_DMA_RX_ATTR			0xd38
> +#define SE_DMA_RX_LEN			0xd3c
>  #define SE_DMA_RX_IRQ_STAT		0xd40
>  #define SE_DMA_RX_IRQ_CLR		0xd44
>  #define SE_DMA_RX_IRQ_EN_SET		0xd4c
> 
> ---
> base-commit: ab4dc5aacf957835c295b59ef2dd28281839cb20
> change-id: 20261006-spi-v6-1caa26821d6a
> 
> Best regards,
> --  
> Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
> 
> 
> 


