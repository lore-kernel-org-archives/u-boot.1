Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765FF606A333
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sT9XUNhb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBhbuWID
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF53640EE9;
	Thu, 17 Dec 2026 08:42:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z2z9CCKdZrZ1; Thu, 17 Dec 2026 08:42:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BFD9540E93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496919;
	b=WS9/wu/daYkdzyhz4/I7Rgq/jVNTj+wwPWahRBvkCEWb1HSyqpI3db99I6YCra6xqcdi
	 Ziy8C4JHhXDshyyCioX9QNR5rb1C388HF4aKm3CdkDaDN5K5XGJBpohoAaiqMJdPj2lrG
	 UgUmPu+n/i6mjSpzNf1BsVrz2dVHg/tjwfcoUmeEZb4CRxnN3XXS4w+5GqJUwjsZiQVwZ
	 6xNuUTt0G7VE5G0S6UXumhHwjLDtcwCsL2UpqQq3//Pt19NY4lXe5HFksLvinnHXhbSFH
	 MCm7E7ksyzWr8flGZmQnoKsg4Wq7PYEvMqdII8BYdKdl2nXVwd/RcFdLPwjJj1kvgkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Nl4HKKL+1BdI7mjNXKRTcRVleyt7Fdz+LheXcbQxCJo=;
	b=c4oCHkJFaEib8zI/fEiKNUVC3nilvE4MdaQWSwKQXZSLEOr0yNhaaXHYdVB6AoMGRWj4
	 SdgPkAwhm4LMFGtEZfkG9W7DysBz+1aaTgjvG02WJrQeY1B83LJ5rc5foIw3aeCZc4jw7
	 qikJP00v7Epy9hrz0yGbTqErkMRru0jELBj2Xw5puB67pFTOaezYv6jLY9LILLeMmaeay
	 a7Kf6dibJiJ8lcbnKkKQKTz0823mbtVXE7cL5g/WfwCcVeKRC6JpGuExuHV2cMcTJQOTO
	 7LenGXKwImaNjZuayInpWJ2GeWFJKXeNKrB/fHMDhQUYrajT35ojDs6flxmbNWgeHVw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496919;
	bh=Nl4HKKL+1BdI7mjNXKRTcRVleyt7Fdz+LheXcbQxCJo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sT9XUNhbhIos1gkVQKvvgf6j2P0UIsbeMT0KgTttIZu5wWt7Yj3pV31JrMAyRexlz
	 x8w/U4ZjUUhV84/Qpxdw7uutq0rq9CPCzBrlulcST8JyH173J2lSrTOKx5T2w4VkUG
	 WzHpd5bvCKiVyn4TW4rRpj2w+jBMQDRFVOcXENTP2d9rUrzPLT9+XToZ/LCIF4k8Cm
	 4vkJmlBOathEFlhY7L3qWar+FLvaw1/kd1BPHgwbDv+Blevwa8Nx3CnCmoDe+Z14DZ
	 R8PjDelGrZutBUjn8zGlTBAVqpCriy2rbrqBWeuj2f55f07XF3TpL+8KSJNAitiN1V
	 nmoGU+9Ptpx0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BFD9540E93;
	Thu, 17 Dec 2026 08:41:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C05EE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:41:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 293BE80FAF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:41:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fqIFYPsgdsFU for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:41:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D50780C7B
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=bBhbuWID
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2D50780C7B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:41:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E19140F0E;
 Thu, 17 Dec 2026 08:41:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11E41F00936;
 Thu, 17 Dec 2026 08:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496916;
 bh=Nl4HKKL+1BdI7mjNXKRTcRVleyt7Fdz+LheXcbQxCJo=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=bBhbuWIDsF08LGMNY+WsZY2z26kJIK7hEhzAVJRvZTKkIlMBvXEx48CiMbbtIOUmF
 GQFhF4tWbmWDpY/ly4DY2QBB4WOFI7RNOBsUpS8ReX8RPU2ci9MuJ6Bnn0tA8kL6Og
 qevc5KWAc5ZB6SiaYnJ81M+MPo7jzQYg9Hi6zeRl9uyhg2j2snaTik+p+tVXTrtCFY
 hBysFXYeXBrUZWZlL5BrK9SxU4Tuima4YHp8Sb9YC1tQOW+lKeQuwk1cB8r0fTnieW
 DETZBNIT1vX0DOAT+dIb1XErriZxC/WtJ127YGL6G3at2q/1K7WPTeSb76y7hemhs5
 akbv1Xc9wJBHQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/7] i2c: geni: Add 32MHz clock support
From: Sumit Garg <sumit.garg@kernel.org>
To: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 trini@konsulko.com, ilias.apalodimas@linaro.org, peng.fan@nxp.com, 
 jh80.chung@samsung.com, sjg@chromium.org, Michael.Srba@seznam.cz, 
 Varadarajan.Narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 aswin.murugan@oss.qualcomm.com
In-Reply-To: <20261021125003.2948090-5-gurumoorthy.santhakumar@oss.qualcomm.com>
References: <20261021125003.2948090-1-gurumoorthy.santhakumar@oss.qualcomm.com>
 <20261021125003.2948090-5-gurumoorthy.santhakumar@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:11:44 +0530
Message-Id: <179749690411.26825.13747886711773287337.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2192;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=7CgZjwVbYroEhlmwcM04etUOoU67m8/8doGa4Mm1pfY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVF3gbirXukRD1Md6wJfL+qdUrd78/ezFgfcRRZwXtm
 UWu89gEOkpZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAiPOWMDF92d9TluRtyFS86
 cDfu1H5JueYmVqde/YifUk4Lo2X2ODD8U3af47xDgDfwzalNrD7N//Y9/9+ztvjp9jmmrarip//
 xcQMA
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

> Add the 32MHz GENI I2C timing table and select timing values based on the
> effective serial-engine clock rate.
> 
> Depends on: misc: qcom_geni: Add minicore support
> 
> Link: https://lore.kernel.org/u-boot/20261005-spl-v10-1-c4ca29bf27ed@oss.qualcomm.com/
> 
> Signed-off-by: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
>
> diff --git a/drivers/i2c/geni_i2c.c b/drivers/i2c/geni_i2c.c
> index c6d0d4f206d..15bfe640f59 100644
> --- a/drivers/i2c/geni_i2c.c
> +++ b/drivers/i2c/geni_i2c.c
> @@ -96,18 +96,38 @@ struct geni_i2c_priv {
>   * clk_freq_out = t / t_cycle
>   * source_clock = 19.2 MHz
>   */
> -static const struct geni_i2c_clk_fld geni_i2c_clk_map[] = {
> +static const struct geni_i2c_clk_fld geni_i2c_clk_map_19p2mhz[] = {
>  	{I2C_SPEED_STANDARD_RATE, 7, 10, 12, 26},
>  	{I2C_SPEED_FAST_RATE, 2,  5, 11, 22},
>  	{I2C_SPEED_FAST_PLUS_RATE, 1, 2,  8, 18},
>  };
>  
> -static int geni_i2c_clk_map_idx(struct geni_i2c_priv *geni, unsigned int clk_freq)
> +/* source_clock = 32 MHz */
> +static const struct geni_i2c_clk_fld geni_i2c_clk_map_32mhz[] = {
> +	{I2C_SPEED_STANDARD_RATE, 12, 9, 10, 26},
> +	{I2C_SPEED_FAST_RATE, 4,  3, 9, 19},
> +	{I2C_SPEED_FAST_PLUS_RATE, 2, 3, 5, 15},
> +};
> +
> +static int geni_i2c_clk_map_idx(struct geni_i2c_priv *geni,
> +				unsigned int clk_freq)
>  {
> -	const struct geni_i2c_clk_fld *itr = geni_i2c_clk_map;
> +	const struct geni_i2c_clk_fld *itr;
> +	int array_size;
>  	int i;
> +	ulong se_rate = clk_get_rate(&geni->se);
> +
> +	if (se_rate == 32000000) {
> +		itr = geni_i2c_clk_map_32mhz;
> +		array_size = ARRAY_SIZE(geni_i2c_clk_map_32mhz);
> +	} else if (se_rate == 19200000) {
> +		itr = geni_i2c_clk_map_19p2mhz;
> +		array_size = ARRAY_SIZE(geni_i2c_clk_map_19p2mhz);
> +	} else {
> +		return -EINVAL;

Won't this break GENI I2C on all other Snapdragon SoCs? Only the ipq5424 clock driver
implements get_rate(), for the rest clk_get_rate() returns an error, so this returns
-EINVAL and geni_i2c_probe() fails. Rather keep the 19.2 MHz table as the default when
the rate isn't known.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
