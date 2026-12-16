Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E5E606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TPMBHCV9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ0fK3p0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1009A81ED1;
	Wed, 16 Dec 2026 11:57:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ndLQsCnxrlaj; Wed, 16 Dec 2026 11:57:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 501AC81F03
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797422250;
	b=XVNX8AsExKcdM0FKci4GVG7WN0IXoU3/6U0pe78hqyhO9z3TxmVMehRWmDi8Rt0ZD1nG
	 FZ73Rc36rp/D1QSkbv6JEeLMhh4CEhFJFGSuxOAv72hQInS6MZYXLZnUmEZkA4EFZbvcJ
	 tyI6MncdG/+nkMq0dIpH2rF+LGh7ftE7iuTrOmi/QzDak1GFC60ttSCXhy/RqtovocIif
	 GnJGuhkFmZsezj4hQzBk7Pz3aBrwoTxmmvl3XDT31QaqCaZ1mZDpOnX0/7WtGPBoYmySa
	 5vYd25wIpQ17nNk2O71tOcmY6XYLgAr8bRJfsCmgbaXnIockARHMgVE7HQgaXD8u6YA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797422250;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=amzVmv8du8MwZMGwewWhpNDr6CiT8sn3VcfGJ8s6iYA=;
	b=B/0tOSgug6nU6pcsdaXtHSzF3zt22O1AW7zofgPPXHgmjpSiriN8bO9qNiR58v1wu9e/
	 YATwL9zlyeu78XjyYBANf8k0AByYqD6hdAa2yqPUCPuVki8bDNbyd5JG6dUIRAs72k0Y/
	 wNkSNI1Y1BzY87fH9t9RiZTZSwKmK12u7hAM3SCcdWJqQkcuIDWvAIIAf137O1WUJDzpJ
	 HDTHMqDqFP83uN9COOwsr8ytFmOaSrKu6c0C4qKqD7H3gldoWKxu7PSO6JEwL4EmfLdxd
	 QQojvptWVk3EgcydGIkgbPIj5PXqzgjLUbmLk0jQhBmeY2EXYAhLnP+5CDcPDduQqRw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797422250;
	bh=amzVmv8du8MwZMGwewWhpNDr6CiT8sn3VcfGJ8s6iYA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TPMBHCV9ggp1gM/jfYaH8hyrJJSH7PPK6rUWWL/vHMKfXxjGgZaFj0TVAT2judga7
	 2TqsQb5bTCn0fDgv50qMPE7EbMu3r24uXbTIfEi2u0qwwvFALsdfWmTiqFNpbZ4hUA
	 VVsXr7Efs+RJegSPzIbY935QTlQQgHq+Q8waifM5GHZf+zVSrn6FGDQM9XjCAdfDdv
	 Hu5Sy9Pp9eIF5xpZHM8dqXISMUVAGXsKdrr6t9zkhr655GcYcSYuTYMuSJ6AQdjtJx
	 myx/VuiDacdQdRRgQHHdF80gQFLSfKKTtrBsEhQenTZ0rxE77RSeq++qKSbhBZtnSL
	 LfjX0LZUC7/yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 501AC81F03;
	Wed, 16 Dec 2026 11:57:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 642CF4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:57:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5612140FE3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:57:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b5b3BOTOM0D7 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 11:57:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6D08C40F97
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=YJ0fK3p0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6D08C40F97
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:57:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2973D612D7;
 Wed, 16 Dec 2026 11:57:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2801F00936;
 Wed, 16 Dec 2026 11:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797422245;
 bh=amzVmv8du8MwZMGwewWhpNDr6CiT8sn3VcfGJ8s6iYA=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=YJ0fK3p0d/ZZCdT9Ph5kBJ8SgxZAuxR0xcpJ4X+QekQcwpniicyXrUizUxLkTfOQk
 t2OcwrfScKzr/dyMiwdm8YEA/epy12WS3IoR2DZk0gEeNAceEdQeshghbisF5jnHJx
 7N1DWqeQYw74Jyb3jh4ZDHXBovbMdV3f4BDuANW2j/QHVTUSXY0ASEP/McG/TWDhzr
 UzzYx1MLhJlgWIy47Qvki2VGZoCDmd74YaGY3AjwdHi0pS6z7yXtCvqxPWaDGsb7fY
 X1jdnrm1CM3oJv71dJHnmLVeHzs9DEHVMWbQioS4pWe/ZrCH50x59JCZM0q0LKKbMJ
 5DmXVV8kUhVIg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: qcom: sa8775p: add USB2 clocks and GDSC
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Royyan Zahir <royzah@gmail.com>, Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20261116-sa8775p-usb2-clocks-v1-1-36e28f6d47d8@oss.qualcomm.com>
References: <20261116-sa8775p-usb2-clocks-v1-1-36e28f6d47d8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:27:14 +0530
Message-Id: <179742223449.2855751.1225507418571573415.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3259;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=Q1Ka1/R9UXUqNcyI1VzP9qXtDO8fjaPQYlzQ6xBZx9s=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVauZElPN8be2yFQxfvcBoVeNTrgXa1/ZOi3LxVA7bL
 9dkpm7UUcrCIMbFICumyJL69du0bUL/akOtTvDAzGFlAhnCwMUpABNZbMPw30Hq2B+lW0znty93
 q37U/X5drpX7v5ui8qdbG6/YHOdddZjhr9Sq2GWht7877d286PXpKsUkTcWvvg0TuHgkC6dL9oS
 sZwMA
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

On 2026-11-16 17:00 +0530, Balaji Selvanathan wrote:
> Add the GCC clocks and power domain needed to bring up the USB2 (HS
> only) controller.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/clock-sa8775p.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 
> diff --git a/drivers/clk/qcom/clock-sa8775p.c b/drivers/clk/qcom/clock-sa8775p.c
> index fa341d05f69..322bb3059b0 100644
> --- a/drivers/clk/qcom/clock-sa8775p.c
> +++ b/drivers/clk/qcom/clock-sa8775p.c
> @@ -17,6 +17,8 @@
>  
>  #define USB30_PRIM_MOCK_UTMI_CLK_CMD_RCGR	0x1b040
>  #define USB30_PRIM_MASTER_CLK_CMD_RCGR		0x1b028
> +#define USB20_MOCK_UTMI_CLK_CMD_RCGR		0x1c040
> +#define USB20_MASTER_CLK_CMD_RCGR		0x1c028
>  #define USB3_PRIM_PHY_AUX_CMD_RCGR		0x1b06c
>  
>  #define UFS_PHY_AXI_CLK_CMD_RCGR		0x8302c
> @@ -121,6 +123,15 @@ static ulong sa8775p_set_rate(struct clk *clk, ulong rate)
>  				     5, 0, 0, CFG_CLK_SRC_GPLL0, 8);
>  		clk_rcg_set_rate(priv->base, USB3_PRIM_PHY_AUX_CMD_RCGR, 0, 0);
>  		return rate;
> +	case GCC_USB20_MOCK_UTMI_CLK:
> +		WARN(rate != 19200000, "Unexpected rate for USB20_MOCK_UTMI_CLK: %lu\n", rate);
> +		clk_rcg_set_rate(priv->base, USB20_MOCK_UTMI_CLK_CMD_RCGR, 0, CFG_CLK_SRC_CXO);
> +		return rate;
> +	case GCC_USB20_MASTER_CLK:
> +		WARN(rate != 120000000, "Unexpected rate for USB20_MASTER_CLK: %lu\n", rate);
> +		clk_rcg_set_rate_mnd(priv->base, USB20_MASTER_CLK_CMD_RCGR,
> +				     9, 0, 0, CFG_CLK_SRC_GPLL0, 8);
> +		return 120000000;

Why not just return rate here like you do above?

-Sumit

>  
>  	case GCC_UFS_PHY_AXI_CLK:
>  		freq = qcom_find_freq(ftbl_gcc_ufs_phy_axi_clk_src, rate);
> @@ -159,6 +170,11 @@ static const struct gate_clk sa8775p_clks[] = {
>  	GATE_CLK_POLLED(GCC_AGGRE_USB3_PRIM_AXI_CLK, 0x1b084, BIT(0), 0x1b084),
>  	GATE_CLK_POLLED(GCC_USB30_PRIM_SLEEP_CLK, 0x1b020, BIT(0), 0x1b020),
>  	GATE_CLK_POLLED(GCC_USB30_PRIM_MOCK_UTMI_CLK, 0x1b024, BIT(0), 0x1b024),
> +	GATE_CLK_POLLED(GCC_CFG_NOC_USB2_PRIM_AXI_CLK, 0x1c060, BIT(0), 0x1c060),
> +	GATE_CLK_POLLED(GCC_USB20_MASTER_CLK, 0x1c018, BIT(0), 0x1c018),
> +	GATE_CLK_POLLED(GCC_AGGRE_USB2_PRIM_AXI_CLK, 0x1c05c, BIT(0), 0x1c05c),
> +	GATE_CLK_POLLED(GCC_USB20_SLEEP_CLK, 0x1c020, BIT(0), 0x1c020),
> +	GATE_CLK_POLLED(GCC_USB20_MOCK_UTMI_CLK, 0x1c024, BIT(0), 0x1c024),
>  	GATE_CLK_POLLED(GCC_USB3_PRIM_PHY_AUX_CLK, 0x1b05c, BIT(0), 0x1b05c),
>  	GATE_CLK_POLLED(GCC_USB3_PRIM_PHY_COM_AUX_CLK, 0x1b060, BIT(0), 0x1b060),
>  	GATE_CLK(GCC_USB3_PRIM_PHY_PIPE_CLK, 0x1b064, BIT(0)),
> @@ -284,6 +300,7 @@ static const struct qcom_reset_map sa8775p_gcc_resets[] = {
>  
>  static const struct qcom_power_map sa8775p_gdscs[] = {
>  	[UFS_PHY_GDSC] = { .reg = 0x83004, .flags = RETAIN_FF_ENABLE | POLL_CFG_GDSCR },
> +	[USB20_PRIM_GDSC] = { .reg = 0x1c004, .flags = RETAIN_FF_ENABLE | POLL_CFG_GDSCR },
>  	[USB30_PRIM_GDSC] = { .reg = 0x1B004, .flags = RETAIN_FF_ENABLE | POLL_CFG_GDSCR },
>  };
>  
> 
> ---
> base-commit: 6487c50b8a40f2668ab98a892b9300ad5c181f38
> change-id: 20261116-sa8775p-usb2-clocks-a6a86451e79a
> 
> Best regards,
> -- 
> Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> 
> 
> 


