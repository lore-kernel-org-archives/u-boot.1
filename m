Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42BA606A321
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 17:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fs1wPkZV;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=NQmrgGy1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3831060858;
	Tue, 15 Dec 2026 17:27:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 86lW9BJ07OvF; Tue, 15 Dec 2026 17:27:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 248BB608D1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797355663;
	b=GX4fNShrk7LuVGiPCeEpdtLKXJjh28a0qdL49U2sFQYND4JxHiZnbyBqBMPpINH/mwkC
	 BdDTIsLbfVAVZhRuhbfK33n13rymnsCrdNVd9tj1o09Hd9kW0jGAJ+MCyxD3pjKTH80LB
	 ZFkKtqnawD+6Ld28RZi1xJ2o4bLDWLPBCH/UNqKGK7VS4zNOCXGzKRdKDuJJtyGWJrui5
	 VbNllG0PjsM0P801P5Gh6wRbGaAEhUkjPUeUnyttZiMhpWy053MI6DxGE6PfnMKogYjsx
	 cDr+83kG7Dm+pXBT+GdxQy9IOm2R3ZzsxIMZBT7QCyAfyfPxGQ+ZRzI5XBVDoL21cOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=eA1LoCUxrFEhBm4iyvGaW/0L5lWAHNALfCy7D1r3FDA=;
	b=ChKcZ/PMQ8vof9ldGkLCmUoKFuThY/ICLumVaTFq+I00Nz25rn24yZ+MSAR5bFobRM11
	 q0X0oUf2SitVYYlt2NQ0WcgCe7rIiXH77eEQAB0j0fcjjLqEi0LUlU8/NC+Ro2ClIthuU
	 ALnKYFNAErtLLtjqVDsc4pi7M0rXXMWISvtGenug0cv7xZdSwF5M7YlfXbonfqSnARTTq
	 GTueu8/KDnYHKrldmBPwc6LLBgtShhpU6V6NwIKLbcUdYpMw5NUuEn7u3ZIPcrZrGcSz0
	 oRF4i5ySxubILvRON3vysnEDlND+DtRHIBFuZLCAFvCQYyhM85w4vmg6Ng29H7Ya/PQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797355663;
	bh=eA1LoCUxrFEhBm4iyvGaW/0L5lWAHNALfCy7D1r3FDA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fs1wPkZVMUWeRN+pCsKJfuukVKL0gqjUNfkZpSM4BIZ98HtHLvNd3J61Ng4Znb/9m
	 F0V8qDmVBXRNasMPdI56OdblFjSxYCGGkZmHstj0jmPdXtQMGwcDsF+y/aqyQIV492
	 NwbwsC9gQpM/foD1JNW2mdc+rDNCpeqGuYns2W/sj5AWLzJ0+1prSXdyoORTDtbw2P
	 kRUCxQZ0dDPq3LTZ6Xfwf3X9F1N7xIZHtl9hN2Ywq51ECua/ofDrC5/qv6v84RM6sT
	 ZY9ZxcSQHNe8XBXVrfNwWezKsKXmbDkJbONyF5IdNv06ypliCneSMg1x7aUZAPj/BG
	 fE+9jsbPdVyjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 248BB608D1;
	Tue, 15 Dec 2026 17:27:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B801A364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:27:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A85DE811DC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:27:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n8Hu2IXgRh6G for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 17:27:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E3F7C811D1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=NQmrgGy1
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E3F7C811D1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797355656;
 bh=sIX4ED8jimPcHyaJ4Osj3Cvr/N4vcfbr6FrgXTjZGBc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=NQmrgGy1gv6Go0ymxb1mO24y708ipS9uv/t+Y4D1grjGxzNOrdS9friaMB/R2DYGv
 XP/VAFtqMU//X0NJMlJ1jQtUZwpVhS220NaqG5e+XP+5QLoN5nrl6Jmg2fwt4bCTLg
 X5qHO5g6dA1IthALoXGeXPNJWi15UyExlEShPKxcfYzfO0/nm4NS6T8ff/LyTgbjIW
 /I/v0LQESIhtt5gqD58nVEc5VSrYlnHtrj3HIuf5ojUj1Xm0RY2l8d8jCkWQbFiX7+
 tMM+ZWfwtIDiWLJmnAP9qfDcAy8pxLeRASNi+0qVklQN9d6ZNMQ/5XfAE5FGWO8D2v
 rHgPh7vAXSE8Q==
Received: from [100.64.1.83] (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id C142B17E034F;
 Tue, 15 Dec 2026 18:27:35 +0100 (CET)
Message-ID: <2a06b211-1952-4567-ba7e-7e652a3c64bc@collabora.com>
Date: Tue, 15 Dec 2026 18:27:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] drivers: spmi: add driver for MediaTek's SPMI PMIF
To: David Lechner <dlechner@baylibre.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>,
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Julien Stephan <jstephan@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Michael Srba <Michael.Srba@seznam.cz>, Johan Jonker <jbx6244@gmail.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Joy Zou <joy.zou@nxp.com>
References: <20261210-mt8196-spmi-v2-0-430268fa8342@collabora.com>
 <20261210-mt8196-spmi-v2-1-430268fa8342@collabora.com>
 <bbc96d0f-9877-488e-ab91-f8191e3a1681@baylibre.com>
Content-Language: en-US, fr
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Autocrypt: addr=arnaud.ferraris@collabora.com; keydata=
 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
 L9jD4jU=
In-Reply-To: <bbc96d0f-9877-488e-ab91-f8191e3a1681@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 14/12/2026 à 22:28, David Lechner a écrit :
> On 12/10/26 9:35 AM, Arnaud Ferraris wrote:
>> This driver (ported from the Linux kernel) implements 1-byte wide read
>> and write operations for the SPMI-PMIF bus found on MediaTek SoCs. It
>> currently supports MT8195 and MT8196.
> 
> It looks like there are some differences between this and the Linux driver.
> If these differences are intentional, we should say why here.
> 
> For example, Linux has 84c72fc05f73 ("spmi: mtk-pmif: Add workaround for
> FSM lockup/error in read operation") [1]. Do we need that in U-Boot?

This patch was merged after I created my driver so I missed it, I'll 
include this in v3. With it this driver should be functionally identical 
to the Linux one, unless you spotted any other difference I didn't notice?

> 
> [1]: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=84c72fc05f73
> 
>>
>> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
>> ---
>>   drivers/spmi/Kconfig         |   7 +
>>   drivers/spmi/Makefile        |   1 +
>>   drivers/spmi/spmi-mtk-pmif.c | 309 +++++++++++++++++++++++++++++++++++++++++++
>>   3 files changed, 317 insertions(+)
>>
>> diff --git a/drivers/spmi/Kconfig b/drivers/spmi/Kconfig
>> index f8972371150..cab82e83c24 100644
>> --- a/drivers/spmi/Kconfig
>> +++ b/drivers/spmi/Kconfig
>> @@ -27,6 +27,13 @@ config SPL_SPMI_MSM
>>   	  Support SPMI bus implementation found on Qualcomm Snapdragon SoCs
>>   	  in SPL.
>>   
>> +config SPMI_MTK_PMIF
>> +	bool "Support MediaTek SPMI-PMIF bus"
>> +	depends on SPMI
>> +	help
>> +	  Support SPMI bus implementation found on MediaTek SoCs. This
>> +	  driver currently support the MT8195 and MT8196 SoCs.
> 
> supports
> 
> making it a bullet list makes it easy to add more targets in the future if
> that is a possibility.
> 
>> +
>>   config SPMI_SANDBOX
>>   	bool "Support for Sandbox SPMI bus"
>>   	depends on SPMI
>> diff --git a/drivers/spmi/Makefile b/drivers/spmi/Makefile
>> index 8cb93c820e0..016a8e6b734 100644
>> --- a/drivers/spmi/Makefile
>> +++ b/drivers/spmi/Makefile
>> @@ -4,4 +4,5 @@
>>   
>>   obj-$(CONFIG_$(PHASE_)SPMI)  += spmi-uclass.o
>>   obj-$(CONFIG_$(PHASE_)SPMI_MSM) += spmi-msm.o
>> +obj-$(CONFIG_SPMI_MTK_PMIF) += spmi-mtk-pmif.o
>>   obj-$(CONFIG_SPMI_SANDBOX) += spmi-sandbox.o
>> diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
>> new file mode 100644
>> index 00000000000..603efd8ee86
>> --- /dev/null
>> +++ b/drivers/spmi/spmi-mtk-pmif.c
>> @@ -0,0 +1,309 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * Copyright (c) 2021 MediaTek Inc.
>> + * Copyright (c) 2025-2026 Collabora Ltd
>> + * Authors: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
>> + *          Arnaud Ferraris <arnaud.ferraris@collabora.com>
>> + */
>> +
>> +#include <asm/io.h>
>> +#include <clk.h>
>> +#include <dm.h>
>> +#include <dm/device_compat.h>
>> +#include <dm/device-internal.h>
>> +#include <linux/iopoll.h>
>> +#include <spmi/spmi.h>
> 
> missing <linux/bitops.h> for BIT() and <linux/errno.h> for EINVAL.
> 
>> +
>> +#define SWINF_IDLE		0x00
>> +#define SWINF_WFVLDCLR		0x06
>> +#define GET_SWINF(x)		(((x) >> 1) & 0x7)
>> +
>> +#define PMIF_CMD_EXT_REG_LONG	3
>> +
>> +#define PMIF_DELAY_US		2
>> +#define PMIF_TIMEOUT_US		(10 * 1000)
>> +
>> +#define PMIF_CHAN_OFFSET	0x5
>> +
>> +struct ch_reg {
>> +	u32 ch_sta;
>> +	u32 wdata;
>> +	u32 rdata;
>> +	u32 ch_send;
>> +	u32 ch_rdy;
>> +};
>> +
>> +struct pmif_data {
>> +	const u32 *regs;
>> +	u32 soc_chan;
> 
>> +	u8 spmi_ver;
>> +	u32 num_spmi_buses;
> 
> I don't see where these 2 fields are used. Can we drop them?
> 
>> +};
>> +
>> +struct pmif_bus {
>> +	void __iomem *base;
>> +	struct ch_reg chan;
>> +	const struct pmif_data *data;
>> +	struct clk_bulk clks;
>> +};
>> +
>> +enum pmif_regs {
>> +	PMIF_SWINF_0_STA,
>> +	PMIF_SWINF_0_WDATA_31_0,
>> +	PMIF_SWINF_0_RDATA_31_0,
>> +	PMIF_SWINF_0_ACC,
>> +	PMIF_SWINF_0_VLD_CLR,
>> +	PMIF_SWINF_1_STA,
>> +	PMIF_SWINF_1_WDATA_31_0,
>> +	PMIF_SWINF_1_RDATA_31_0,
>> +	PMIF_SWINF_1_ACC,
>> +	PMIF_SWINF_1_VLD_CLR,
>> +	PMIF_SWINF_2_STA,
>> +	PMIF_SWINF_2_WDATA_31_0,
>> +	PMIF_SWINF_2_RDATA_31_0,
>> +	PMIF_SWINF_2_ACC,
>> +	PMIF_SWINF_2_VLD_CLR,
>> +	PMIF_SWINF_3_STA,
>> +	PMIF_SWINF_3_WDATA_31_0,
>> +	PMIF_SWINF_3_RDATA_31_0,
>> +	PMIF_SWINF_3_ACC,
>> +	PMIF_SWINF_3_VLD_CLR,};
> 
> missing newline for closing brace
> 
>> +
>> +static const u32 mt8195_regs[] = {
>> +	[PMIF_SWINF_0_ACC] = 0x0800,
>> +	[PMIF_SWINF_0_WDATA_31_0] = 0x0804,
>> +	[PMIF_SWINF_0_RDATA_31_0] = 0x0814,
>> +	[PMIF_SWINF_0_VLD_CLR] = 0x0824,
>> +	[PMIF_SWINF_0_STA] = 0x0828,
>> +	[PMIF_SWINF_1_ACC] = 0x0840,
>> +	[PMIF_SWINF_1_WDATA_31_0] = 0x0844,
>> +	[PMIF_SWINF_1_RDATA_31_0] = 0x0854,
>> +	[PMIF_SWINF_1_VLD_CLR] = 0x0864,
>> +	[PMIF_SWINF_1_STA] = 0x0868,
>> +	[PMIF_SWINF_2_ACC] = 0x0880,
>> +	[PMIF_SWINF_2_WDATA_31_0] = 0x0884,
>> +	[PMIF_SWINF_2_RDATA_31_0] = 0x0894,
>> +	[PMIF_SWINF_2_VLD_CLR] = 0x08A4,
>> +	[PMIF_SWINF_2_STA] = 0x08A8,
>> +	[PMIF_SWINF_3_ACC] = 0x08C0,
>> +	[PMIF_SWINF_3_WDATA_31_0] = 0x08C4,
>> +	[PMIF_SWINF_3_RDATA_31_0] = 0x08D4,
>> +	[PMIF_SWINF_3_VLD_CLR] = 0x08E4,
>> +	[PMIF_SWINF_3_STA] = 0x08E8,
>> +};
>> +
>> +static u32 pmif_readl(struct pmif_bus *pbus, enum pmif_regs reg)
>> +{
>> +	return readl(pbus->base + pbus->data->regs[reg]);
>> +}
>> +
>> +static void pmif_writel(struct pmif_bus *pbus, u32 val, enum pmif_regs reg)
>> +{
>> +	writel(val, pbus->base + pbus->data->regs[reg]);
>> +}
>> +
>> +static bool pmif_is_fsm_vldclr(struct pmif_bus *pbus)
>> +{
>> +	u32 reg_rdata = pmif_readl(pbus, pbus->chan.ch_sta);
>> +
>> +	return GET_SWINF(reg_rdata) == SWINF_WFVLDCLR;
>> +}
>> +
>> +static int mtk_spmi_bus_read(struct udevice *dev, int sid, int pid, int reg)
>> +{
>> +	struct pmif_bus *pbus = dev_get_priv(dev);
>> +	struct ch_reg *inf_reg;
>> +	int ret, data;
>> +	u32 cmd;
>> +
>> +	/* Check for argument validation. */
>> +	if (sid & ~0xf) {
>> +		dev_err(dev, "exceed the max slv id\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	/* Wait for Software Interface FSM state to be IDLE. */
>> +	inf_reg = &pbus->chan;
>> +	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
>> +				       data, GET_SWINF(data) == SWINF_IDLE,
>> +				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
>> +	if (ret < 0) {
>> +		/* set channel ready if the data has transferred */
>> +		if (pmif_is_fsm_vldclr(pbus))
>> +			pmif_writel(pbus, 1, inf_reg->ch_rdy);
>> +		dev_err(dev, "failed to wait for SWINF_IDLE\n");
>> +		return ret;
>> +	}
>> +
>> +	/* Send the command. */
>> +	cmd = (PMIF_CMD_EXT_REG_LONG << 30) | (sid << 24) | reg;
>> +	pmif_writel(pbus, cmd, inf_reg->ch_send);
>> +
>> +	/*
>> +	 * Wait for Software Interface FSM state to be WFVLDCLR,
>> +	 * read the data and clear the valid flag.
>> +	 */
>> +	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
>> +				       data, GET_SWINF(data) == SWINF_WFVLDCLR,
>> +				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
>> +	if (ret < 0) {
>> +		dev_err(dev, "failed to wait for SWINF_WFVLDCLR\n");
>> +		return ret;
>> +	}
>> +
>> +	data = (int)(pmif_readl(pbus, inf_reg->rdata) & 0xff);
>> +	pmif_writel(pbus, 1, inf_reg->ch_rdy);
>> +
>> +	return data;
>> +}
>> +
>> +static int mtk_spmi_bus_write(struct udevice *dev, int sid, int pid, int reg, u8 val)
>> +{
>> +	struct pmif_bus *pbus = dev_get_priv(dev);
>> +	struct ch_reg *inf_reg;
>> +	int ret;
>> +	u32 data, cmd;
>> +
>> +	/* Check for argument validation. */
>> +	if (unlikely(sid & ~0xf)) {
>> +		dev_err(dev, "exceed the max slv id\n");
>> +		return -EINVAL;
>> +	}
> 
> Should we check reg as well?
> 
>> +
>> +	/* Wait for Software Interface FSM state to be IDLE. */
>> +	inf_reg = &pbus->chan;
>> +	ret = readl_poll_sleep_timeout(pbus->base + pbus->data->regs[inf_reg->ch_sta],
>> +				       data, GET_SWINF(data) == SWINF_IDLE,
>> +				       PMIF_DELAY_US, PMIF_TIMEOUT_US);
>> +	if (ret < 0) {
>> +		/* set channel ready if the data has transferred */
>> +		if (pmif_is_fsm_vldclr(pbus))
>> +			pmif_writel(pbus, 1, inf_reg->ch_rdy);
>> +		dev_err(dev, "failed to wait for SWINF_IDLE\n");
>> +		return ret;
>> +	}
>> +
>> +	pmif_writel(pbus, (u32)val, inf_reg->wdata);
>> +
>> +	/* Send the command. */
>> +	cmd = (PMIF_CMD_EXT_REG_LONG << 30) | BIT(29) | (sid << 24) | reg;
>> +	pmif_writel(pbus, cmd, inf_reg->ch_send);
>> +
>> +	return 0;
>> +}
>> +
>> +static const struct pmif_data mt8195_pmif_data = {
>> +	.regs = mt8195_regs,
>> +	.soc_chan = 2,
>> +};
>> +
>> +static const struct pmif_data mt8196_pmif_data = {
>> +	.regs = mt8195_regs,
>> +	.soc_chan = 2,
>> +	.spmi_ver = 2,
>> +	.num_spmi_buses = 2,
>> +};
>> +
>> +static int mtk_spmi_bus_probe(struct udevice *dev)
>> +{
>> +	struct pmif_data *drv_data = (struct pmif_data *)dev_get_driver_data(dev);
>> +	struct pmif_bus *pbus = dev_get_priv(dev);
>> +	u32 chan_offset;
>> +	int ret;
>> +
>> +	pbus->data = drv_data;
>> +	chan_offset = PMIF_CHAN_OFFSET * pbus->data->soc_chan;
>> +	pbus->chan.ch_sta = PMIF_SWINF_0_STA + chan_offset;
>> +	pbus->chan.wdata = PMIF_SWINF_0_WDATA_31_0 + chan_offset;
>> +	pbus->chan.rdata = PMIF_SWINF_0_RDATA_31_0 + chan_offset;
>> +	pbus->chan.ch_send = PMIF_SWINF_0_ACC + chan_offset;
>> +	pbus->chan.ch_rdy = PMIF_SWINF_0_VLD_CLR + chan_offset;
>> +
>> +	pbus->base = devfdt_remap_addr_name(dev, "pmif");
> 
> I think usually we use dev_remap_addr_name() for this rather than assuming
> flat tree.
> 
>> +	if (!pbus->base) {
>> +		dev_err(dev, "Failed to map PMIF address\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	ret = clk_get_bulk(dev, &pbus->clks);
>> +	if (ret < 0) {
>> +		dev_err(dev, "Failed to get clocks\n");
>> +		return ret;
>> +	}
>> +
>> +	ret = clk_enable_bulk(&pbus->clks);
>> +	if (ret) {
>> +		dev_err(dev, "Failed to enable clocks\n");
>> +		return ret;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static const struct udevice_id mtk_spmi_bus_match_table[] = {
>> +	{
>> +		.compatible = "mediatek,mt8195-spmi",
>> +		.data = (unsigned long)&mt8195_pmif_data,
>> +	}, {
>> +		/* sentinel */
>> +	},
>> +};
>> +
> 
> static const
>> +struct dm_spmi_ops mtk_spmi_bus_ops = {
>> +	.read = mtk_spmi_bus_read,
>> +	.write = mtk_spmi_bus_write,
>> +};
>> +
>> +U_BOOT_DRIVER(mtk_spmi_bus) = {
>> +	.name = "mtk-spmi-bus",
>> +	.id = UCLASS_SPMI,
>> +	.ops = &mtk_spmi_bus_ops,
>> +	.probe = mtk_spmi_bus_probe,
>> +	.of_match = mtk_spmi_bus_match_table,
>> +	.priv_auto = sizeof(struct pmif_bus),
>> +};
>> +
>> +/*
>> + * Note: This driver doesn't implement nor make use of any feature of the SPMI
>> + * arbiter. Instead it only processes the arbiter node in order to bind the
>> + * child busses to the relevant driver.
>> + */
>> +static int mtk_spmi_arb_bind(struct udevice *dev)
>> +{
>> +	struct pmif_data *drv_data = (struct pmif_data *)dev_get_driver_data(dev);
>> +	struct driver *drv = DM_DRIVER_GET(mtk_spmi_bus);
>> +	ofnode child, node = dev_ofnode(dev);
>> +	int ret;
>> +
>> +	ofnode_for_each_subnode(child, node) {
>> +		if (!ofnode_name_eq(child, "spmi"))
>> +			continue;
> 
> Should we also have this check?
> 
> 		if (!ofnode_is_enabled(child))
> 			continue;
> 
>> +
>> +		/* Bind the subnode to the mtk-spmi-bus driver */
>> +		ret = device_bind_with_driver_data(dev, drv, ofnode_get_name(child),
>> +						   (ulong)drv_data, child, NULL);
>> +		if (ret) {
>> +			dev_err(dev, "Error binding '%s' to driver '%s': %d\n",
>> +				ofnode_get_name(child), drv->name, ret);
>> +			return ret;
>> +		}
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static const struct udevice_id mtk_spmi_arb_match_table[] = {
>> +	{
>> +		.compatible = "mediatek,mt8196-spmi",
>> +		.data = (unsigned long)&mt8196_pmif_data,
>> +	}, {
>> +		/* sentinel */
>> +	},
>> +};
>> +
>> +U_BOOT_DRIVER(mtk_spmi_arb) = {
>> +	.name = "mtk-spmi-arb",
>> +	.id = UCLASS_SPMI,
> 
> This is the arbiter, it doesn't provide SPMI function. Perhaps UCLASS_NOP
> is better here?

Good point, I didn't know about UCLASS_NOP, thanks!

Will send the v3 addressing your feedback tomorrow.

Regards,
Arnaud

> 
>> +	.bind = mtk_spmi_arb_bind,
>> +	.of_match = mtk_spmi_arb_match_table,
>> +};
>>
> 

