Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99142606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=smd+dcdr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMESGeGf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6BDAC6088B;
	Wed, 16 Dec 2026 12:42:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id svAcZX76UOVD; Wed, 16 Dec 2026 12:42:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C08D160AEA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424944;
	b=nKcITAOhoa3JId5atudXWqFXHw6Cw7+VEcNB2Gov00xrnKRrw1RIErx/QWLHSCw/VpGO
	 e1S9k3o6nfQgbxLrEKIAsSm/anP/e9PncjuKu0AGNWcxDsE9+Ilru3bXnLR2aTSc1g3vc
	 4SvRnpABd/WSgO4XX52qJDwrIeWrr9naUCLGXeMEn8mP0Rs2TqsJFoQH+WFq6ALdf1OQx
	 MAsj2CPQ1rEfZWlyaJlUdeh9upvb6vBgkLe/aoZksFH2P14gY6OiJ2+V4uJVNcZEidzzU
	 dp7uEQRyhihjxoH8qUE2eYwpTdtGQpIvjkLQlQPBSokuulfG/B8ziEw3VFXSOMi3XLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424944;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=icrWToH4tsiGYVCx2YrcGlegR4Br6AgRWZF9hSnoLpc=;
	b=IQpdw7vbYlYpIxIINt7cBayOSf8pNi7uD5LnzZCjKcefv5DTcBFlFdhI9htg+kBl8wnv
	 wlyarTFUp7JWWS/2r5PlMZ/Yt04OIm+IBlSnDp7YA0lxRwGr8Mc7+S3t8XVMbBxzFzbKx
	 Td/XrK9AJ3GomnzHU+Q2SdbDTTAyi0boNoofH3TSRCbohxXtlcHRulkUHLWvEs3C6OtlY
	 hKdhVBlodXYM/XYCx0GJ3yPYRs1kkQTjbhJWAsMpI1NxHSS2nZv0HMI+orqNb7zxpSbMa
	 eWLWIWc4HMmm40kKvGFfWT6j8EbaIKxmLZrfq7oB/GKiDekpcBgk3AX1UqtIErvamig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424944;
	bh=icrWToH4tsiGYVCx2YrcGlegR4Br6AgRWZF9hSnoLpc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=smd+dcdr3EpuGH5bwfi9nOd75Fz/g1J9CnQZd9T3cksU1CKy1tOh5G47XW1P98aLv
	 AIa8dbHtysr8N4aG2Ud1TdEAhdqdlruk8I/dV6IuAXX/5ojr+8lT5FVe83USctVGdf
	 Cpqs0rkMQePGlc8u1D/q11VU1Rji6XKNRt2CqD9TlT0OiMeOZDG7HzgN5ofcX8mOrd
	 8KIFLXU24yhtcyPr3KqHx2T+IL15jtdKPX+TJIkTRV9iYOHQrHAh+K38ZrF0oX2bxq
	 qr1AykKd6pnoZzuBxiahYvUqw/b2K4k7Gq+vlJ5CZS8wJZFntiBd9AuE8cWT874dgF
	 I8RmGbtJuT8PQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C08D160AEA;
	Wed, 16 Dec 2026 12:42:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DFA381A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:42:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D166540F70
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:42:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6g6bDyQYmSKA for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:42:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2759240F31
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VMESGeGf
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2759240F31
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:42:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 243C940B4E;
 Wed, 16 Dec 2026 12:42:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808BE1F00936;
 Wed, 16 Dec 2026 12:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797424941;
 bh=icrWToH4tsiGYVCx2YrcGlegR4Br6AgRWZF9hSnoLpc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=VMESGeGf+cKN1qQFwOzlzp4SKTpsl5Ft2t1oLWnmFjfmoEYq+ARn3p9R+8aIYXorD
 JVseA89aFlfiY1N/pCmaDRiLh9EKIBKFJ4oiXcJTrExsrXp7W/+hOf7VeS+nVvLGbg
 phY7g5SaFDO/E8Hv2TA7oDpzv/8HAloqJ2Pu0QqT1FSeXcVrrsf7Y9Y0/CvHE2mmdX
 xEPL6aREyE8m0KjMSqESH6csJX5Lj5804E1lIvgcBb3CB0rF1mXxJJojhQHwUUs9Z+
 Sknl7fR9Rb9TpQynZcrx2M3WaMykuCHKvScpqLOu0gMAlZbqKSuXUnrNmOqx+jEA7v
 f/6IbuI83z5sA==
Date: Wed, 16 Dec 2026 12:42:18 +0000
From: Yixun Lan <dlan@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>,
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
Subject: Re: [PATCH 1/6] riscv: cpu: Fix Zicbom/Zicboz detection in SPL
Message-ID: <20261216124218-GKA284469@kernel.org>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
 <20261216-k3-fastboot-v1-1-52556f105a5f@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-k3-fastboot-v1-1-52556f105a5f@pigmoral.tech>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 13:09 Wed 16 Dec     , Junhui Liu wrote:
> riscv_ext_zicbom_validate() and riscv_ext_zicboz_validate() check
> CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM), which always evaluates to false in
> SPL because no SPL_RISCV_ISA_ZICBOM option exists. Consequently, SPL
> skips reading riscv,cbom-block-size and riscv,cboz-block-size from the
> device tree, preventing Zicbom cache maintenance.
> 
> Use IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) to fix this rather than
> introducing a separate SPL_RISCV_ISA_ZICBOM option, since Zicbom is a
> hardware ISA capability present in both SPL and U-Boot proper.
> 
> Fixes: ab15e20ea9c7 ("riscv: Enhance extension probing")
> Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>

I'm fine with not introducing CONFIG_SPL_ for zicbom option, so

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  arch/riscv/cpu/cpu.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/riscv/cpu/cpu.c b/arch/riscv/cpu/cpu.c
> index a65e6951384..59a63aae159 100644
> --- a/arch/riscv/cpu/cpu.c
> +++ b/arch/riscv/cpu/cpu.c
> @@ -76,7 +76,7 @@ static int riscv_ext_zicbom_validate(const struct riscv_isa_ext_data *data,
>  {
>  	struct udevice *dev;
>  
> -	if (!CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM) || riscv_cbom_block_size)
> +	if (!IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) || riscv_cbom_block_size)
>  		return 0;
>  
>  	uclass_first_device(UCLASS_CPU, &dev);
> @@ -106,7 +106,7 @@ static int riscv_ext_zicboz_validate(const struct riscv_isa_ext_data *data,
>  {
>  	struct udevice *dev;
>  
> -	if (!CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM) || riscv_cboz_block_size)
> +	if (!IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) || riscv_cboz_block_size)
>  		return 0;
>  
>  	uclass_first_device(UCLASS_CPU, &dev);
> 
> -- 
> 2.56.1
> 

-- 
Yixun Lan (dlan)
