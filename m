Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124DA606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CBa1kHle;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcvFaTe8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D8E2660B56;
	Thu, 17 Dec 2026 07:54:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8-PZLskZM8rn; Thu, 17 Dec 2026 07:54:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1B3CF60B3C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494055;
	b=AUEdBx4bWDzQntlaUUQdJvZD8LgCtchdlCQi9GoNnw1DutUlx8+3LPYhxf7kyvUp29qH
	 60FfGgZ/5V4ybj9rPFV5WRNX5y43UjJ5SqBSKCaqtMHujSzHrO0WAHPMonCIJu2enpWUw
	 +mhERL1LJm26+nqiNCKjtMgoiEPG2mHGSiMkRM4jl4B1SpJ7uTRPosGbjJxJ6hWKjCJ1u
	 F7FXU8JuWToX57O2UD45WvJh+AlZT4e0VNtbI91mFH8nwiLj7gdO2FqEbq/YDC2fNZI9o
	 g2dZiGl4gw9+4wjcXfHTW+1TnoxOi22MQVt7/bxF4rotq8UCHbAX5Qnh/OG2ciJkDMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494055;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PxXuCQ3Rra/dDE83wlixRsAZYdyqmvX10GTbnOMJtzs=;
	b=qjEyRhl5+oEi8PQAoJvw5KpufeKGQZJ6Tbbcq//Gwyty8lL1KIePBXuM7T6yIXbRUxpi
	 K8USoIyLLQnhBDQED5grBDjV02u/bSoGdrckbwRyBRIURN+x9XU8WxT0GNsaFFW2CXw+x
	 8fzDmjGcwxI8gEKUjQOZnMdKXXciKGATqa7a7exKUr5jtr2fMEdUUV6JrXaaFV3teaWe5
	 dfMg4XN/g9rjzRJGD6gMdRsOY1KxS0rNcVipaO5a1lPPVTGNRIYBF7YksicwxGEKp+iru
	 EZKw1yKAU2qLa6kBCKZCxv8eEFZTMarDIbSkTXgejtyV+HQ51cwhxOgx5u2kkkUB6gQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494055;
	bh=PxXuCQ3Rra/dDE83wlixRsAZYdyqmvX10GTbnOMJtzs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CBa1kHleWny5XVrXf5fgUpwrInAmokk+DdzjzkrKrr34stcYdnn9VW4ZVDDl9OSI9
	 VMup7bxl2wIB/VRig7euUbHcMoCGZQn0tu50MhUzVOamBvCZgROj1KLodbKoD3oJjN
	 WbI8Mq5jr6cTic8RuaTu17C0amTo8z8VmuJvHTu078qZp5jCF5YqYUp2ADZnwKJcUJ
	 EYhuvucZ/4o1TXqy2T5Waznm7RvGkR//+ovcJ+hGfrA1J/LXiq047j3ahc7fnsCon4
	 5UdAV4lmIoJMP8mrymOdthT0lpcaBeO32jADFKKTxqBVcximtBHigmSWiRyXq9c0af
	 8GUpeU7rRJ9UA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B3CF60B3C;
	Thu, 17 Dec 2026 07:54:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 68E6825C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:54:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5B0EC40DB1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:54:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H6eaVNRAqP3u for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:54:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B5B640C61
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=AcvFaTe8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8B5B640C61
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:54:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC36042444;
 Thu, 17 Dec 2026 07:54:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BA611F00936;
 Thu, 17 Dec 2026 07:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494051;
 bh=PxXuCQ3Rra/dDE83wlixRsAZYdyqmvX10GTbnOMJtzs=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=AcvFaTe8U18ZEyX0BQWS3Lvv0XWuD1aT1vYWna5YpQu+wer/G1XSAElpdsDB6c3Ko
 IsA3hRVPzIw67F5lktQC1c6k9DLEpKpLwz267EC9xrPoCEO1MZzdT0Up/9GPXCGeMo
 sgkbabA/CoXNkOXwSymev2+xxHZ0LWx1Ph77jE78EVCTfi03uxbL/a93xHNLL3w2v2
 V6vnb1AJOgOdqVWMq2DK7HOfP090NgU8am24NKLbZHdC4CxrjlMB3wg/e6VhgHODT9
 By8GcZfka7f6LEzeJy3KEa5wESdsvJtGFgZ9+2Ya5tg7fYIPDXxM0mr48Yv8YD/QOM
 Ncyjv5CuNLb6Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] sysreset: qcom-pshold: configure PON reset type
 before deasserting PS_HOLD
From: Sumit Garg <sumit.garg@kernel.org>
To: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, 
 balaji.selvanathan@oss.qualcomm.com, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20260926072736.3351143-2-sumit.dhami@oss.qualcomm.com>
References: <20260926072736.3351143-1-sumit.dhami@oss.qualcomm.com>
 <20260926072736.3351143-2-sumit.dhami@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:24:04 +0530
Message-Id: <179749404444.26825.6375718593695072723.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2581;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=tOVlxCMdttG6LeoywIFxbqZeKrafCNFrarJc7aHqpP8=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVpyrYhE31vbI4dZWUc7i8DstGg5A3Om/NtleLX5198
 +k+Xtn6jlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIj2UM/+wEF1gevuNq/cBT
 tGCtZu6OqxNy1B7fj+xaYlAQz635oJaR4f7yDbf21mhJtTxYsj1O8e/EeNXOK4liXg97TcK8198
 6xQcA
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Reset types defines behavior of the PMIC during a reset or shutdown
> event (e.g. hard reset event). The type of reset event is determined by
> configuration register PON_PBS_PS_HOLD_SW_CTL in the PON module.
> PON_PBS_PS_HOLD_RESET_CTL2 register contains the field S2_RESET_EN that
> enables reset. To configure PON_PBS_PS_HOLD_SW_CTL, the register
> PON_PBS_PS_HOLD_RESET_CTL2.S2_RESET_EN needs to be disabled before
> re-enabling it again.
> 
> Configure PON_PBS_PS_HOLD_SW_CTL and PON_PBS_PS_HOLD_RESET_CTL2
> registers before dropping PS_HOLD.
> 
> Signed-off-by: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
>
> diff --git a/drivers/sysreset/sysreset_qcom-pshold.c b/drivers/sysreset/sysreset_qcom-pshold.c
> index 45290478536..c7251551c04 100644
> --- a/drivers/sysreset/sysreset_qcom-pshold.c
> +++ b/drivers/sysreset/sysreset_qcom-pshold.c
> @@ -13,15 +13,92 @@
>  #include <sysreset.h>
>  #include <asm/io.h>
>  #include <linux/delay.h>
> +#include <linux/errno.h>
> +#include <power/pmic.h>
> +
> +#define PON_PBS_RESET_TYPE_SHUTDOWN		0x04
> +#define PON_PBS_RESET_TYPE_HARD			0x07
> +
> +#define PON_PBS_RESET_CTL2_S2_RESET_EN_BMSK		0x80
> +
> +struct qcom_pshold_pon_data {
> +	const char *pon_compatible;
> +	u32 pbs_base;
> +	u8 sw_ctl_offset;
> +	u8 reset_ctl2_offset;
> +};
> +
> +static const struct qcom_pshold_pon_data qcom_pshold_pon_data_table[] = {
> +	{
> +		.pon_compatible = "qcom,pmk8350-pon",
> +		.pbs_base = 0x800,
> +		.sw_ctl_offset = 0x52,
> +		.reset_ctl2_offset = 0x53,
> +	},
> +};
>  
>  struct qcom_pshold_priv {
>  	phys_addr_t base;
> +	bool have_pon;
> +	struct udevice *pmic;
> +	const struct qcom_pshold_pon_data *pon_data;
>  };
>  
> +static int qcom_pshold_pon_cfg(struct qcom_pshold_priv *priv, u8 reset_type)
> +{
> +	u32 sw_ctl = priv->pon_data->pbs_base + priv->pon_data->sw_ctl_offset;
> +	u32 reset_ctl2 = priv->pon_data->pbs_base +
> +			  priv->pon_data->reset_ctl2_offset;
> +	int ret;
> +
> +	ret = pmic_reg_write(priv->pmic, reset_ctl2, 0x0);

This rather clobbers the other bits of these registers. Linux (pm8941-pwrkey) does a
read-modify-write here, updating only the PS_HOLD enable bit and the reset type field.
Please do the same, pmic_clrsetbits() can be used for that.

Also, Linux programs PON_PS_HOLD_RST_CTL/CTL2 (0x5a/0x5b) from the PON base, where do the
0x52/0x53 offsets in the PBS block come from? A reference to the Linux driver or the
spec in the commit message would help.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
