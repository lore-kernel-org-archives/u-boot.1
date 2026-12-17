Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ADB606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Yc1+JrOr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InPrWWzg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9E8781E75;
	Thu, 17 Dec 2026 07:17:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TvqetcF4E17v; Thu, 17 Dec 2026 07:17:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 10734812F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797491845;
	b=gHafGT6TOx8g2IkPJ5JcWRiKCMpB6OdOb0jArnLOvkFATxDueE6BrOx1Ct/W3Qb8HyZ/
	 5KZ8xEyh2WaH8Q9LfJOmAWC6H7aCaxXRPVrf6gxBPUot+upwGcetOA8MClNtwJ1yb0KnY
	 BBIBruBIN00Sj5P97d+jGVSArKR4FFhI+ijnAMwy8TS7fCK6wpTgC+hzn9x5K4ivOBorq
	 TCFNJrUCKjM4/HkABt66UPu+1qoqTnusjTUeqMjEVt20Sx2hden2QWgCrh9VukxtvhS6X
	 +SUKYwR2GAbKpgyeLygRuS1bJhq6VoE7KRZ5O9hvG/lI83dEVTzzOsTj3JE+U+qHK+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797491845;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UqNkTKNo9Yrt8zxg5hdCzLapufAdDO0t3cxmHYP2RRo=;
	b=W3DQD8NljGU7lUZQNUoouxV3tXl26AS2E+0RzNXkb9oNzg8qiEh+269xd6E6GtYb+W6i
	 BdvT4Bl2qf9LO6/eKz1jqz3CqtmLVTr5z3Kws3ifZxaf3q6GZlVsXb2BHspuVJkMN4TCk
	 O4eIDabMQx7I4xhl/2vlMsBkkGiZFj7YYfBDiGJFQmrsaOmx4y3ywG7qGzsdqnWtsvPtp
	 oHuGxDyZVpUBF8iRCBcLU2vWMgR3SrDJMZfjX1v8FkIsE9w28TZveDKfnal3uihljXiSZ
	 2flEDpLAIjbwtm/oQgg8L+B/H5eidyEH4pYQbOu1WuZiBtkgC2ofHeP/0i9BczWakeg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InPrWWzg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797491845;
	bh=UqNkTKNo9Yrt8zxg5hdCzLapufAdDO0t3cxmHYP2RRo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Yc1+JrOr+RzwUcvliVz+H1RnddckRiOIEvDuI4tV76oqF2nJnS3WDQGQ1N4jLY8tw
	 qfnZWbgQYJuclTRlwdEgKzOyVf0rsicPv81NiEpWMeLF6sNoiS3stiuGlRh0rZKpz+
	 i+W2Hke7aeXbzBSp+RrO7u8EJvF7JLDC9dBNqSoz5z8k5Q5ece5hF6HZ3vhScI2aVx
	 aNu+99NmXImhxBWk80m/idsGs4/RQGN7g9l4yBZs+kIN+6+4VQu9VJ+e0KEhCf/cH2
	 KjwzSsqjPP30K1eUa2/c4uC4E+Yu/OupemCl9Da8bpwU4rhx5U277Y511kIB62c9fv
	 2uGdpbQcLctQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10734812F5;
	Thu, 17 Dec 2026 07:17:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CB1FFE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:17:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BC1DE812F5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6jPxO9ZDsTXm for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:17:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0FCBE812E7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=InPrWWzg
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0FCBE812E7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:17:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31B5C41804;
 Thu, 17 Dec 2026 07:17:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5600F1F00936;
 Thu, 17 Dec 2026 07:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797491842;
 bh=UqNkTKNo9Yrt8zxg5hdCzLapufAdDO0t3cxmHYP2RRo=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=InPrWWzg4f35kDqkMYMo3F6IusvgKORF2IVAZ/uD2g4JE7wS1mQ7pU3cqOfym3QrW
 GqwKNvmdB+8Z0HizyFYAY98ZRhL++Rrzl1sGWSpM3/+nAA5H7xPTPnNJVPuqvy048v
 XiEzHQkhbKkYwtlnEO/4J/mBGCtTVtGsL2YzMpoBMbu33yN4qLukPj63CSgWe+BOom
 0MsqXWsIQTCIgPuHpzwRxjO2C65VHSvT5bqeYKE3DJ6OwRKr3JcitVAw/dPk/auTex
 NDcbXHjyVsyEXK+lzKlbWTuT3PshB8x3M3t8xObnvy4uhTL2+4pBdt/jfgCykmrJnx
 9d6jsxNSx0ugg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: qcom: ipq5424: Configure SPI0 clock
From: Sumit Garg <sumit.garg@kernel.org>
To: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org
In-Reply-To: <20261023064813.1059535-1-gurumoorthy.santhakumar@oss.qualcomm.com>
References: <20261023064813.1059535-1-gurumoorthy.santhakumar@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:47:15 +0530
Message-Id: <179749183547.26825.13074977781497098717.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2070;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=dto3vVCGF8p0wt/Mr418yzJPX2S3+PMMvzuPgz2vGRY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVe+qs3x7Y/CG//t2Mw1IvOXWiT03ZtmfbCpu9BtJnG
 HP3hUn97ShlYRDjYpAVU2RJ/fpt2jahf7WhVid4YOawMoEMYeDiFICJyBxlZLgdqRchMPn93Rv2
 vp0bdJ79UOzgnBh1Jv9f9Lp59Vz1dlYMf6UeZN8p92N/aMfy1Y6xy/KFhvCa4NNTVDqDplatUZ9
 dzAAA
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The SPI0 serial engine needs its clock configured before it can be
> used. Add the SPI0 clock gate and set the clock source to 50 MHz for
> the RDP466 board.
> 
> Signed-off-by: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
>
> diff --git a/arch/arm/dts/ipq5424-rdp466-u-boot.dtsi b/arch/arm/dts/ipq5424-rdp466-u-boot.dtsi
> index 56677cd6f6d..4da734e2c91 100644
> --- a/arch/arm/dts/ipq5424-rdp466-u-boot.dtsi
> +++ b/arch/arm/dts/ipq5424-rdp466-u-boot.dtsi
> @@ -17,6 +17,11 @@
>  	};
>  };
>  
> +	&spi0 {
> +		assigned-clocks = <&gcc GCC_QUPV3_SPI0_CLK>;
> +		assigned-clock-rates = <50000000>;

Shouldn't the GENI SPI driver rather set the SE clock rate based on the requested SPI
frequency instead of fixing it here in DT? That way nothing would be needed in -u-boot.dtsi.

> +	};
> +
>  	&sdhc {
>  		sdhci-caps-mask = <0x0 0x04000000>;
>  		sdhci-caps = <0x0 0x04000000>;	/* SDHCI_CAN_VDD_180 */
> diff --git a/drivers/clk/qcom/clock-ipq5424.c b/drivers/clk/qcom/clock-ipq5424.c
> index 40823a30ead..927ec7a38ad 100644
> --- a/drivers/clk/qcom/clock-ipq5424.c
> +++ b/drivers/clk/qcom/clock-ipq5424.c
> @@ -20,15 +20,28 @@
>  
>  #define GCC_IM_SLEEP_CBCR	0x1834020u
>  
> +#define GCC_QUPV3_SPI0_CMD_RCGR	0x04004
> +
> +static const struct freq_tbl ftbl_gcc_qupv3_spi0_clk_src[] = {
> +	F(50000000, CFG_CLK_SRC_GPLL0, 16, 0, 0),
> +	{}
> +};
> +
>  static ulong ipq5424_set_rate(struct clk *clk, ulong rate)
>  {
>  	struct msm_clk_priv *priv = dev_get_priv(clk->dev);
> +	const struct freq_tbl *freq;
>  
>  	switch (clk->id) {
>  	case GCC_QUPV3_UART1_CLK:
>  		clk_rcg_set_rate_mnd(priv->base, priv->data->clks[clk->id].reg,
>  				     0, 144, 15625, CFG_CLK_SRC_GPLL0, 16);
>  		return rate;
> +	case GCC_QUPV3_SPI0_CLK:
> +		freq = qcom_find_freq(ftbl_gcc_qupv3_spi0_clk_src, rate);
> +		clk_rcg_set_rate_mnd(priv->base, GCC_QUPV3_SPI0_CMD_RCGR,

Linux uses an MND width of 8 for gcc_qupv3_spi0_clk_src, why 16 here?

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
