Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE06606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QoDeJlzT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCXexLzw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8090282159;
	Wed, 16 Dec 2026 14:43:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k2g4ozTm7T8y; Wed, 16 Dec 2026 14:43:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D050B8213F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432214;
	b=ZHZW09oVhirvDCnJrhS4A7XnYPk+PDygC3Gii0ylKu2oxAsWGBvup0cyG0Y4usCkSj5L
	 TFozGR8kJ/3QOkpAQMBXd0qktabfzPlvm0+MC/DtLgMy1K7lRpZr8be8Ej8XYmOTSw7Tb
	 y0tcqBuCx7xoVywzCNsxdIwl3hIZDoz/9ZLw4U9sgSkn6scycerljBoA86NFcS1mS3Gao
	 gPt3YykDZ4YDGGMgakucoSda97uTcoTL7jryuKhq6aGvLh4PBcU3vXpvh7QJW5sPe64an
	 Rv5deQelXqmPFKN6DJWTis6+jhwPsj8hS2Nk+/pd4xT7IJKVBbDy/c17heH1+iQpYHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432214;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IfzaCViuXFlVbjziPKsbet2LRIPELAsRf9jIwzMJZ2c=;
	b=cZCuSE2dVnc36rTm8y9Wryavi7ijwGJ6l4/bwygRG/PCIF8ecdaaVDEu4+tG4mwHU9kn
	 QlUNTKRwHImsXgsRwRynQraHlM+mG3BM5Sa1Nf2hzV9Y/ELoZwZtwOurxlj3Duxt7azEY
	 vy4pCgTjPD7UqbAulZ2ZPRYa98fgusoRIe/DmIts7JGfmtXzbbhDwQTH7jiuf1bUpUeXL
	 /gFGHv/x5AF+XaZAxQTCaKrU8Gj1HGUmoKOuF7QJH3V4jUkCnvqW6/aJy1aUtVz2hM796
	 7M4wM2dojyvZ/KHkHAaPaZWH+2R49f/Zy3IJv1/Rs6w3nLKXXQ7C52k+4gGZKe0bz5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCXexLzw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432213;
	bh=IfzaCViuXFlVbjziPKsbet2LRIPELAsRf9jIwzMJZ2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QoDeJlzTKu3vIhzFJbiiZgvZvSUdyh7iHpZnZHv0NdlhnwXbPVhGGVSQjug7K9jQg
	 u7Km/ZWy0aAEUejJw6hidWP7u+3QaIZvrwBAQvIfjkXf7FkLxw1bwhEe0fIK07GUYr
	 4se0oOl0PRZbjJA9fqmVhMgl5lT5T8+D/94v2FBT5S9TTQGYz6GjTk0Klv6WLJMWCt
	 CagYHDAyJlfCz0GnDGRmSnx9XF2dlPvEcPDN6mvB2hI+nL0KwMn2ouksQIfYglsjJ3
	 p5MaCS2SBZLwy8wWNUkr7QjWhQxVrM21P0wxrpWLilZ4zbZdC8rUNs7nMT1jQ2zX9B
	 A9CI7HaPg3PHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D050B8213F;
	Wed, 16 Dec 2026 14:43:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D4791BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:43:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 21A3F8213F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:43:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ARjgsk6RR_bl for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:43:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 772AE8213E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=eCXexLzw
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 772AE8213E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:43:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D9B246023D;
 Wed, 16 Dec 2026 14:43:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8841F00936;
 Wed, 16 Dec 2026 14:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432209;
 bh=IfzaCViuXFlVbjziPKsbet2LRIPELAsRf9jIwzMJZ2c=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=eCXexLzwLOeUQtHuU4zy9mSmiFb/hnOhi0D6dch+fDEz4Du0rlqs73YDqdHntWc1Z
 S0W3yXEt2ngKOjEQwEZXF38DgLolnTFtiWACeg+Nbysj0h42ov723zkHtEvQoFE5O/
 H7Z0sSTrTgvi+FrMLhlPCOS3VURypTFnsekUGPwN8VSDLD9/n3YRlb81Ui6bj8quVf
 rU0IEAP85yIVFj9ejYRAD9mCcA9CLDOjee/2efjNRhQRvv/YvZjt1xP7AAlu1X2UaK
 xzDsPd04asgSrEsmKL2iiAPTPneJUhm3fHQT47iIgCFC2OBcrvXUxg+/eJz1RyniwF
 i/pIbI2dmylGA==
Date: Wed, 16 Dec 2026 14:43:26 +0000
From: Yixun Lan <dlan@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org,
 Eric Chung <eric.chung@riscstar.com>, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH] doc: spacemit: fix K1 MMC guide heading hierarchy
Message-ID: <20261216144326-GKE284469@kernel.org>
References: <20261216-k1-doc-fix-v1-1-f9d89acf2bc4@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-k1-doc-fix-v1-1-f9d89acf2bc4@pigmoral.tech>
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

On 20:09 Wed 16 Dec     , Junhui Liu wrote:
> The chapter and guide headings use the same heading markers as the
> document title, causing Sphinx to list them as separate entries in the
> SpacemiT table of contents.
> 
> Change these headings to second-level headings so they appear under
> the document title.
> 
> Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  doc/board/spacemit/k1-mmc.rst | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/doc/board/spacemit/k1-mmc.rst b/doc/board/spacemit/k1-mmc.rst
> index 4f35e836fcf..33c430f5852 100644
> --- a/doc/board/spacemit/k1-mmc.rst
> +++ b/doc/board/spacemit/k1-mmc.rst
> @@ -14,10 +14,10 @@ Tested boards: Banana Pi BPI-F3, MusePi Pro.
>  
>  
>  Chapter 1: eMMC Flash (U-Boot via USB Fastboot)
> -===============================================
> +-----------------------------------------------
>  
>  SpacemiT K1 U-Boot Flash Guide
> -==============================
> +------------------------------
>  
>  This guide explains how to flash U-Boot on SpacemiT K1 based boards. It covers
>  flashing images via USB fastboot.
> @@ -172,11 +172,11 @@ Enter the corresponding number to select one.
>  
>  
>  Chapter 2: SD Card Boot
> -=======================
> +-----------------------
>  
>  
>  SpacemiT K1 Bianbu SD Card Image Flashing and U-Boot Update Guide
> -==================================================================
> +------------------------------------------------------------------
>  
>  This guide explains how to prepare a bootable SD card with Bianbu OS for
>  SpacemiT K1 based boards and how to replace the U-Boot binary on the SD
> 
> ---
> base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
> change-id: 20261216-k1-doc-fix-c99bed5fa146
> 
> Best regards,
> --  
> Junhui Liu <junhui.liu@pigmoral.tech>
> 

-- 
Yixun Lan (dlan)
