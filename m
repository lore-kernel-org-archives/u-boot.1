Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EF9606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KYic0JSu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+tL8MVr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F937406C3;
	Mon, 14 Dec 2026 12:02:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aw8R-3r9Rzqq; Mon, 14 Dec 2026 12:02:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F1F764067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797249727;
	b=EKQ0tWU2HSzdrjF+G82FlaZpI8qjg5ewSvH9SL03EkvKhDJA3JRm2wlgccbNpYqNhZ9c
	 IXX1lYzfS+Ur79GFbrvApNA+li0h3uaBltUazT+5/ilPMdkjhhaw19A940A7UUiPBtcRf
	 g8fEGI1bKgrKdkAEZeQCb3g2lqjUfVGUXmWQBzKIL9dNiXKEAfEXrD8z1e5O/3YzOJ1+6
	 CTTGojpkuhRa1lDfXIoTt8fjIWFnsPjvY3nbLJCyhn1rfwAoBUakK+0CHp56y7D6GnZeN
	 fIYqF2177Z1zrXlWdEYGqOdhBcduiAq3fucFr8g/zy4oPjUn5NmYdskOuftHxn5/UCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797249727;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yqaspL1grH+wUByjTWuaInvMtuPIMUsQyLInVoglWx4=;
	b=Hx2Z++B3kV0TsBLZm2T4rKFqF6vo61bbnFA/8GeouzxCwsMrCOkPIuT65hlkziIJesKP
	 KElosnUPrMrP1+oR/S2IidXGBXqi2/sM9zkSghwMbbH11Kf9mxflKNAtmQfuEaACjBZeq
	 UTdz10jGgWmTt2j39H3c7qHE1lANmyBZ9RnO38yyOz71YsTdtP2yGWOt9ry01GcH4Uwk7
	 Qcl2hNqmHf8s0s34mP4pRRdG/wKNBXS+yVtxKbD/aLIzSf65X+DUVxQkzHV1HAoG/QOVI
	 kNC7cDMtVARVUxd73bJt5DwO7XxpakVp9YdqdcGxCW64o0k4dPeyb3iWJ2pVU2Fv4EA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797249727;
	bh=yqaspL1grH+wUByjTWuaInvMtuPIMUsQyLInVoglWx4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KYic0JSuLwXGfZPcywuz3QClgRDPFuUkhO1G3F++92mqel3LGJMf8SO4fluqEdbDJ
	 zACWnw8HbrMfT+mAgxpkNclUZAmry0Ki+pELzhR83ITKggIlSzZ8tZcXitmL0TNEm5
	 VfcOM6GYqF2jkGi2G8hNE8Reg7AtPs3ez5iztUpW6zYhkmJJRB6ktGai49+juhoNiH
	 E2DpfpiCgpc5byJOh+aIUGVx7OiQHMa3ue3QRNKi/R3vYhPILj8TjrBp8fX19FF7rk
	 mdoT7/jNxah1tw5xdslFn+pkFytp//Vrqbs1MhWalsstURg2wP7PlgMkvGK35bB8uP
	 gAWYK3RDIA8AA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1F764067A;
	Mon, 14 Dec 2026 12:02:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F2BB2DF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:02:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 456B4606DE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:02:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jYA1Sm--Z-bx for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:02:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7DA0F606DB
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=ehristev@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Y+tL8MVr
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7DA0F606DB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:02:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3DF9A61385;
 Mon, 14 Dec 2026 12:02:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5001C1F00936;
 Mon, 14 Dec 2026 12:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797249723;
 bh=yqaspL1grH+wUByjTWuaInvMtuPIMUsQyLInVoglWx4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=Y+tL8MVrKf3a4bg3T5Y84Twp8Hs/SrbbPyI3PXra+B1a85LiWpaNHdnAk6bdv2Kwh
 OuivLIP+9Q3H+Z976d57mfar6e29gt5JsAVF5A2gac1Lqvh4aMjeFcZZeMhoCETERU
 td0iYg2kLkm6IYEDK6yChJ0NZNAraqC7Serwrma00LE99MC1eZ/Giaqt30hlclSc5X
 7vOekMt29UKZL5NlwKwZqb/MiLesRvIWLfWa9BiCUZiXnV43fX4Ws0txmj2KxB19X4
 QSZdv+p8uPxORtON8d+pTWtCWrh7sO5+jxb3sB7fNGWmGUVwU0AE9fI8hbJAH3L5dL
 CIxtp8SHetATQ==
Message-ID: <5e66b499-c314-4b74-bc4b-e228db1e04fd@kernel.org>
Date: Mon, 14 Dec 2026 14:01:52 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/15] arm: define ARCH_MICROCHIPSW
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 lukma@nabladev.com, hs@nabladev.com, peng.fan@nxp.com,
 jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, marek.vasut+usb@mailbox.org,
 u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-2-robert.marko@sartura.hr>
Content-Language: en-US
From: Eugen Hristev <ehristev@kernel.org>
In-Reply-To: <20261211133730.975206-2-robert.marko@sartura.hr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Robert,

ARM is caps,

On 12/11/26 15:36, Robert Marko wrote:
> Define the Microchip switch SoC architecture before the driver patches
> that reference it. Keep the option disabled until the first SoC and
> board support are added.
> 
> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> ---
> 
> Changes in v2:
> - New patch. Define ARCH_MICROCHIPSW before its driver dependencies
>   and keep it unavailable until the LAN969x target is added.
> 
>  arch/arm/Kconfig | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
> index 93a0c663043..b54e145ec2c 100644
> --- a/arch/arm/Kconfig
> +++ b/arch/arm/Kconfig
> @@ -883,6 +883,15 @@ config ARCH_MEDIATEK
>  	  Support for the MediaTek SoCs family developed by MediaTek Inc.
>  	  Please refer to doc/README.mediatek for more information.
>  
> +config ARCH_MICROCHIPSW
> +	bool "Microchip switch SoCs"
> +	depends on n
depends on N is wierd

Please remove it, it does not make sense to add it now and remove it in
a later patch.



> +	select DM
> +	select OF_CONTROL
> +	imply CMD_DM
> +	help
> +	  Support for Microchip switch SoCs.
> +
>  config ARCH_MMP
>  	bool "Marvell MMP"
>  	select ARM64

