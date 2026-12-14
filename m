Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EAE606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 05:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1F6aJvll;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4oAzHx2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1DBC606F0;
	Mon, 14 Dec 2026 05:24:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 46UVRJo2gqnQ; Mon, 14 Dec 2026 05:24:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA568606DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797225877;
	b=HCzPfj/r9ArUjs+tXTKEz/7EDiFOmUERMdjYZsImm4c8wvkIqIJkezCNsgP9PJL4gG5z
	 ZcAYUDsKhNKsvRfNYibG/MjNhd0dTXIJWiyoGI2U63s+BS0N1dJtXx7eckX7VhVDZiPMb
	 WFyl0yZ5+BoX5GViYPlYH4+WQ7ovbf194vY1idqTNcBjOCGoca3Nq6r9PPSW42qvzZ8bL
	 xyvQrjiCGWmUsPkR2TYgDjBeQILwqbWFSq5dC65xflfZwqNrdmGURmFEb0B0/ZCO08B8i
	 2oHrbpXSxrjkBn5Nq1jIJT+d1JQcN85DtTg+QIfel5BkOSmXTU48MLFIan5t54bAJww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797225877;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bchDKm0SFqmmW2W4U3OLShtx0yZtcX/K2OviCM2RG6Y=;
	b=aT+v01Dw2fdmebTVvz+C8paQlxCIcISTiArDmAhPkXOScu+wUdByW0czFCI/4/+6YFDC
	 +lGTL0P114Y75hD1Hn9k9/CXzOd0e9DgFT84ZtozENbzPV99VBKSy3o9UFh8FT3iBCtwF
	 8xlq0U7+xltdQQi8OnuLSWl7RNvY5jswVnr7KgwN3BJP+NdCCVRqRDq9OKQ9pA+506TB7
	 sHXfNyFhNcE6dOwQCAaOKxJIb4PVp7NX1Blc6q40dgZ4KIm5RoJ/i2/2f8AJK4ekk0r11
	 /iM33JyZfbXZkXZ/pYFHhEEwfwhKVXAz1qZ4fNi6wZl8H+W8GfnH9hKPirHwdH1yGyA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797225877;
	bh=bchDKm0SFqmmW2W4U3OLShtx0yZtcX/K2OviCM2RG6Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1F6aJvllorEqHwL7Tdva4T/NBZWeXiZGXxI0Zoj00m2qYzvBsE6fEWmxgJV4cLAGS
	 41yfln4PKfttNpP5sFDHwFtoui0zNrthXCnZ5MMQLmbGANk1x/6b60HiomisMUhaLW
	 cdPJfVpWgwQpXCfLO7kL1gWk3s8EdmxiknHza4sOPMnDctnE5PwfDDOqC9HJW7HLKp
	 Z9G+AdAymApnjBTX8Du+GvbDoJfIPO+lbBC9eqchLMo4PFM9I7H9R4S2WRaNlGgMOa
	 BlFwzKfutRqhV3CmkXpafN0azC9vWvDruHye1wm3on0xObE/Mjdh9M07Es08QTh7RM
	 7hZYIiP4HfYgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA568606DB;
	Mon, 14 Dec 2026 05:24:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F0C8A364
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:24:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E2CC440B05
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:24:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CghpvX_6YkuM for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 05:24:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3A030407B3
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=B4oAzHx2
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3A030407B3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 05:24:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EC15E4045C;
 Mon, 14 Dec 2026 05:24:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497751F01563;
 Mon, 14 Dec 2026 05:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797225872;
 bh=bchDKm0SFqmmW2W4U3OLShtx0yZtcX/K2OviCM2RG6Y=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=B4oAzHx2ETdT3KgFuI4HIeXAvh8uoZC9/Q+gsLD0HjqB+/rWfjzdezvwSF7iu5acB
 LnJ6XbinBe4W/AU+QfaeaNr3QwIJCyekFqQKxxjixqt0F4F+NrWWV/0Hgc5gWHOPM+
 1dZgqGemrnMPdN5CZe6SLXYTf9VCTPdnz6D3jyaEnj3UUbnIsuWeL6sv5/7JIgTaRR
 KwwwfZHne1vjpoheGGEyOR5PkDsO7ke5CNl2CWWlQKOZ5OzzUIzNLMICvtAbTFCnbA
 a/h/vz8+Ty0dWqF0GihMaideSXq6PcIRqZGeqUg0g2ILya40UTVJaMf1WaSGgDSIov
 +KkOBLKRkv2FQ==
Date: Mon, 14 Dec 2026 05:24:29 +0000
From: Yixun Lan <dlan@kernel.org>
To: Guodong Xu <guodong.xu@linux.dev>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>, Marek Vasut <marex@nabladev.com>
Subject: Re: [PATCH] .mailmap: Add entry for Guodong Xu
Message-ID: <20261214052429-GKK94693@kernel.org>
References: <20261213-mailmap-guodong-xu-v1-1-6b8466c89dce@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-mailmap-guodong-xu-v1-1-6b8466c89dce@linux.dev>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guodong,

On 21:31 Sun 13 Dec     , Guodong Xu wrote:
> Use my linux.dev address for U-Boot correspondence, including for
> contributions made with my RISCstar address, which no longer receives
> mail. It is not tied to a personal or employer mailbox.
> 
> Signed-off-by: Guodong Xu <guodong.xu@linux.dev>

Thanks for update, I've got lots failure reports which is annoying

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
> The Linux kernel's .mailmap carries the same mapping since commit
> b2ddfc1c1afd ("mailmap: update entry for Guodong Xu").
> ---
>  .mailmap | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/.mailmap b/.mailmap
> index 69864244d02..cb048d92402 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -57,6 +57,7 @@ Fabio Estevam <fabio.estevam@nxp.com>
>  Ferass El Hafidi <funderscore@nura.eco> <funderscore@postmarketos.org>
>  Greg Malysa <malysagreg@gmail.com> <greg.malysa@timesys.com>
>  Gregory CLEMENT <gregory.clement@bootlin.com> <gregory.clement@free-electrons.com>
> +Guodong Xu <guodong.xu@linux.dev> <guodong@riscstar.com>
>  Harini Katakam <harini.katakam@amd.com> <harini.katakam@xilinx.com>
>  Harsha <harsha.harsha@amd.com> <harsha.harsha@xilinx.com>
>  Heiko Schocher <hs@nabladev.com> <[hs@denx.de]>
> 
> ---
> base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
> change-id: 20261213-mailmap-guodong-xu-f8ea2219e0f6
> 
> Best regards,
> --  
> Guodong Xu <guodong.xu@linux.dev>
> 

-- 
Yixun Lan (dlan)
