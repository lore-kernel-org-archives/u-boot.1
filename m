Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C30606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 06:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OyYgPahO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2vTF7q8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E794E81F18;
	Thu, 10 Dec 2026 06:51:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QaXZhj8dlO5z; Thu, 10 Dec 2026 06:51:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 34DE781EAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796885484;
	b=dhYcntuUtQ/8GfQA/gDTk1U6/Rti0EqQBZ0m1Vv7dtEIvgfL5imMPcuz1y1GnkpMxqtS
	 VKrQQOotYTJWUF4wRq+K+LYCV7akjD8+J9RQ7SWEt+hc2hoc9QZzkW3n7hvKUQbqx2e7L
	 pvWhWFp8a7E5ok8XYPsDuzRbve/zQtNpOjKGn2TOxDSksj0XpPXsQ2/fcmwVhejj1N2xx
	 onkvrXlVhTQ1NP+YLFmHmHK8TDcyLamM8uII93pn3XfHaQYWBaL2raP3HevMZkYuOQEsl
	 WyT/QSUQWW7SvLihoCN2+T77XTt9TSQCnfh6JKV9UFD0EZGDO1PKD1N5b1bFPX+HCpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796885484;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dFJrHbI6dG9sq+BwsXVXrG+hRBzI5BllEZC8JWgVKH8=;
	b=QdcRHNC0OqLFgBj4eGOmot1M0mrmzQuELMA+H0efCFq/uNybbbz7cuxBv4vKbK1QZrmA
	 LzOqgKEkJRb02TOuecP+lPbbb3Hj7yd4todMYNc9DbjmjzWWfIWkK4i/V00AAaJk6eCa0
	 0K2duJDEdoC3ToSlnpPhmiJGV1rjUHxO4jSGi08RjTXhXH0/ikxaKKE4iY8TLVzLipM8O
	 ejHWRPCZLtttTSILRpkFDb6AbPQiZGLAC3d9mE3D2Tu5yT8BrDci1q4SrmaDFx59MQyUj
	 tRkqT4CLyk85+JQsN2SHfXuouRUR0I9ccKKH3p2wS9xeAUl68gRHzEc65ZG0jfxOq9Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796885484;
	bh=dFJrHbI6dG9sq+BwsXVXrG+hRBzI5BllEZC8JWgVKH8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OyYgPahOiNJrHW850gAPAF+ckFCoHnZYCcWH62RbRe/u65ug9QaorUWwzHrkfosTy
	 rRldAMlm9EyNcHVp+Ku6Z63icpCiOx/8a4ZzraoBK1/0WM/psqvcdv9R4Mx+QjTDeO
	 TDG+JoE72wkFIhpB26wqibJ2lAEnsNuNRzesbym9NJxBZDRBbrMRltIP8ljifIXo8j
	 FecpTzHsBZo4MPqn18gqTxpq/TczZarH6hQQ21BCPtlXMZxrJdwHkCt2E0Yej0FAAS
	 ixddWahOTg+4VRDBeZO+p0BYmyCw9FFZroBAuv7tG4ye1+C9w4znO71AfiR5ubpNet
	 4Sd+Fs1n9oCeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34DE781EAC;
	Thu, 10 Dec 2026 06:51:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 55999426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:51:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3BA6F400FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:51:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f7v1kHZl-tPU for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 06:51:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 892E440042
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=j2vTF7q8
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 892E440042
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:51:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 42B6241221;
 Thu, 10 Dec 2026 06:51:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743081F0092B;
 Thu, 10 Dec 2026 06:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796885480;
 bh=dFJrHbI6dG9sq+BwsXVXrG+hRBzI5BllEZC8JWgVKH8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=j2vTF7q8qS1ZSXV5amMXQo2nd1dqVF8ZBH/7p7kEy3RkevAWH10guPTEI3ZN0eX83
 OkJa9Vp3PCR7cdnGuUCyjwLWHZxierFkf/+4YMlc2UuJAilDdjiJA1ddsWfyomP9Bc
 RIr3RQhf/pwupi3t43mTF9kVCx3X8qx1K0KckecHN1eUIaSaFx/0ErGoPyqBzXwfCs
 kZNm5Qv2eK+4UR2r4ZIGaNFwgXN1ftARjm0YV/47+lERq8Wa+2rp4QUpUv0Ng+MgT/
 qm3RprboDnne+wWXBTBkfeDLChco9VHYqrtaJtKOpXDtGi/XJrSoTTMXN5v4PgmF5D
 wz3hVAAc/FLuA==
Date: Thu, 10 Dec 2026 06:51:16 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Trevor Gamblin <tgamblin@baylibre.com>
Subject: Re: [PATCH v2 1/6] clk: spacemit: k3: add UFS reference clock
Message-ID: <20261210065116-GKC94693@kernel.org>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
 <20261209-k3-pico-itx-add-ufs-support-v2-1-e56f07aec547@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-1-e56f07aec547@baylibre.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 10:03 Wed 09 Dec     , Julien Stephan wrote:
> Based on upstream Linux:
>   8abba78dc0ee ("clk: spacemit: k3: Add UFS refclk clock")
> 
> CLK_APMU_UFS_REFCLK is defined in the K3 clock binding but not
> implemented, so any consumer referencing it fails to get the clock.
> 
> Add it as a fixed /2 factor of pll1_d64_38p4, giving the 19.2 MHz UFS
> reference clock.
> 
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  drivers/clk/spacemit/clk-k3.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/clk/spacemit/clk-k3.c b/drivers/clk/spacemit/clk-k3.c
> index f4f1bb7bf04..e5ff23ee687 100644
> --- a/drivers/clk/spacemit/clk-k3.c
> +++ b/drivers/clk/spacemit/clk-k3.c
> @@ -1121,6 +1121,8 @@ CCU_MUX_DIV_GATE_FC_DEFINE(CLK_APMU_UFS_ACLK, ufs_aclk, ufs_aclk, ufs_aclk_paren
>  			   APMU_UFS_CLK_RES_CTRL, 5, 3, BIT(8),
>  			   2, 3, BIT(1), 0);
>  
> +CCU_FACTOR_DEFINE(CLK_APMU_UFS_REFCLK, ufs_refclk, ufs_refclk, "pll1_d64_38p4", 2, 1);
> +
>  static const char * const edp0_pclk_parents[] = {
>  	"lcd_pxclk", "external_clk",
>  };
> @@ -1601,6 +1603,7 @@ static struct clk *k3_ccu_apmu_clks[] = {
>  	&dsi4ln2_dpu_aclk.common.clk,
>  	&dpu_aclk.common.clk,
>  	&ufs_aclk.common.clk,
> +	&ufs_refclk.common.clk,
>  	&edp0_pxclk.common.clk,
>  	&edp1_pxclk.common.clk,
>  	&pciea_mstr_clk.common.clk,
> 
> -- 
> 2.56.1
> 

-- 
Yixun Lan (dlan)
