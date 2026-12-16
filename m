Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D09606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AC1R0T8z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LM9QvzVl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9874160E9A;
	Wed, 16 Dec 2026 12:51:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lorn1fUTcfxo; Wed, 16 Dec 2026 12:51:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF0BA60EA0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797425464;
	b=SbS+WZnwXFN68IoGulu02RgimebBExj3CdXf4C8DDAqvJZJIaCgDEnWBoebhYZ9+PaDK
	 7oObVjq/M8cDXB5otQzSsMdugQz+9g/cTkSCPZBdOJWdiOP2VqLysVA+T3bHTqD0Sh32m
	 oC2WTLkvbPI2sFLeG7S2VfEOaMTp+WqaMKCYnJa47WR7AgMh2Flw+ASk4d0bAJkS866eb
	 39WaLKkKu27A1a1a4WEJKZMow7oyjHa/21zTRb6nwP4NlaMkbkHYkaii+JxveUQTbpN3b
	 dL/3cVFII37MHqYwJJDR9o9G9yZN5FSjj4Sn6vvbhMsbiij+3E76BB4ovA1on0U0btA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GEjqSuqFk+AIp/jJ1vofLvlrd35A1vZEuHPNREqj6Qs=;
	b=h4qc3rzklKpqTS/fBMJG6vdKMAq9kx6S9CBBEure9lX8gODSETXULT74EKLXHaGDbt0I
	 //NbznTNsVPbrKaGMu+makRJBN87PopG0cKA9MeOybnGuIoMwZDyAO5iRgi7apts+WEtq
	 BkDDmKNXzzCG2Z1k5cqbxIcpqkAlIi12SVSwF8a2V1b03bWXtv56iH8bnNskuVWaCsyn9
	 vsgu6hF/EMg2w/0ZHJLXqnfyCPlpwNF5DjPTaCB5+29NFU4dmu6A/MiUl3qGAsn+b29uo
	 J2LwIx4q1nQI4CI47D31xwpSmySh/ovEf3EDPwNnJBMsUbswP6aTHX7vd+HvtDzE0sA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797425464;
	bh=GEjqSuqFk+AIp/jJ1vofLvlrd35A1vZEuHPNREqj6Qs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AC1R0T8zHaXagQ3mxsi51UhTcEZS5YMm9AidDLet8jzA3lT+zeyEW7u/257kBl6dF
	 k/h7FN2FmuWL355YhivgNe/htJRjiPczZKNrXG1thai4EZmE0lZc+WJULsE3RpiwoR
	 XlNVMf4Vq7elRrzegcF13b624pXi8+jzLInGeVPU3TP66m8nL2fDGRyKhDC4InPT1A
	 5olEB2VmkA8Fk2aSMk5qt93FEqBNOMtX4eweEf9VOr3ePdluYb9KbuExscYbadsMqz
	 br8ahV7wilvvvkmdBu+/i/SMF+2hCeA2iXp5uDZ2lXabKipqDAon2Z3qC6ApASbhw1
	 spo6T2na04eNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF0BA60EA0;
	Wed, 16 Dec 2026 12:51:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F0211A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:51:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 608B540F6B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:51:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aEAYXim28695 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:51:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C3A1040F06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=LM9QvzVl
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C3A1040F06
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:51:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0274860108;
 Wed, 16 Dec 2026 12:50:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABAD1F00936;
 Wed, 16 Dec 2026 12:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797425458;
 bh=GEjqSuqFk+AIp/jJ1vofLvlrd35A1vZEuHPNREqj6Qs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LM9QvzVlNndwGFFk/VxkBQ1QTNqPL7LAQCQdrhLm+QKZ6EB6n+QI3xTiaT4bpGvvu
 YfU5pAHN83sjzPPUjNnMAwj3szpwdwhT8l9Z3dy7Yicqu3clRGJaT14jzCIxrak0+L
 sNT2fuA8CDdkZ4z1uiP9eTVaxgu4/STjA4s1ry4BVF2crhdezOd/AEwj3mUVWfzCYS
 H40HRn1bBMZlJK4SFhoy44RW7UFXrYzWOOIx3jumrweIx7IMCTQ6ovKlfWmPohfC0K
 ey3Lluh6oO3oKwLkR0C+8N+3n3Rr/k0KXOwERR70pr1cKvfpnqPZRZCQ/MoQLfglFi
 vIJyID1T14yvA==
Date: Wed, 16 Dec 2026 12:50:56 +0000
From: Yixun Lan <dlan@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>,
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
Subject: Re: [PATCH 2/6] riscv: dts: spacemit: k3: spl: Keep cpu@0
Message-ID: <20261216125056-GKB284469@kernel.org>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
 <20261216-k3-fastboot-v1-2-52556f105a5f@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-k3-fastboot-v1-2-52556f105a5f@pigmoral.tech>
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

Hi Junhui,


On 13:09 Wed 16 Dec     , Junhui Liu wrote:
> Add bootph-pre-ram to the /cpus and cpu@0 nodes so the SPL device tree
> retains the CPU ISA and riscv,cbom-block-size properties required by
> riscv_cpu_setup() for Zicbom detection.
> 
The title is a bit short and obscue, how about

  riscv: dts: spacemit: k3: Enable Zicbom detection for SPL

more explicitly about the goal we'd like to achieve..

> Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
Anyway, Looks good

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  arch/riscv/dts/spacemit-k3-u-boot.dtsi | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/arch/riscv/dts/spacemit-k3-u-boot.dtsi b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
> index 01194ceb9c7..b22f45ba77e 100644
> --- a/arch/riscv/dts/spacemit-k3-u-boot.dtsi
> +++ b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
> @@ -19,6 +19,14 @@
>  	};
>  };
>  
> +&cpus {
> +	bootph-pre-ram;
> +
> +	cpu@0 {
> +		bootph-pre-ram;
> +	};
> +};
> +
>  &i2c2 {
>  	bootph-pre-ram;
>  
> 
> -- 
> 2.56.1
> 

-- 
Yixun Lan (dlan)
