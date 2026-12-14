Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AD8606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 23:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KJup/ovU;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hiXh/mTO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4BC5B60AB8;
	Mon, 14 Dec 2026 23:27:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R7cTAmCvWFQc; Mon, 14 Dec 2026 23:27:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 749336089A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797290828;
	b=C7eKhNy3eCcIkIl/SUtOv61/cJ5WsbyGraMSFL4H0ets2qrO+sNjiZWGq6CGsUpHh/pP
	 MB8lZnAL8k17K8ld9IM7B8zwRv46tXR3CXMiKh98i7tdstXVUtCZ8gIRWljHNOTUAWXm/
	 vpcnDYXmfkJkJxu7e/jtgDM9oe0hjG4GaHVrz4X1CvHJXibUz4IXxv0ZXSmuWmNcM2ieY
	 IehgwyllM6YXpI7ti9dgC00e2+pSvjRWzaRzdZ/FE04435bdZiIqO/TjVpJbFKoT71wT6
	 9So1n/yAqDCelgF5mYCkawqd0uNN5hfR8xDBLVvfoYB5k/Ato8MufT9ea/p7jdEX36w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797290828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=L5c9Rb0aSybc193sxen8qSu4vLCSTHYIvNn+rZOjjeI=;
	b=AlXjRH89fW0/paTuYxGogjT5C2GqCWwa0hx5CCnu/noLsWkFDSVJitnc8JsyTs70gf+X
	 sZjK0H7BWir2/kN9U8FRVIKLPCrEMUHsWg9QeuNsOf976CYNRnIWHuLulsGUL0u/pv4On
	 MUQXL1mzXYXI3r2kz+VL9B3b5049GEoRNxvL6+lDUsCBokMtKVp85ypVnrFKqebGTkQEZ
	 gpaR8oK2CxRKZUWakTBjMzmDm+dYzZQ3yT+G88OlSFjNl53/HytuWUNbTFlLH/YBx19ZY
	 eRQGkxrk+PZ3xGgVP7eD1lOr/zrBql7J3QpVprzANb/EZzP6rIlX72KKsS3UbxWZ3gA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b="hiXh/mTO";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797290828;
	bh=L5c9Rb0aSybc193sxen8qSu4vLCSTHYIvNn+rZOjjeI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KJup/ovUxHYfrSDuYHpDfYWcXMrz/4r089EWWLFzn3/dALM7lTG+octkFOKq82LTN
	 5r7UCP4O2AoKRHUqM3Q7p8M9o3z++MssedPcNlpFWI8i/JzM1ilo4ihHTDXtQPceip
	 idX4OoPtN7jPhGcfdpWYKlJ8woSbJyEdAFW3f7uxaZxntqQGuTN+gKzeDU3uiomo9O
	 HNuzigBSLhHuvuGrvQ/zbK0Q+G9QMBMSa60jntOiQ+2pI8zFA+3W3TTXeunG7Dj6HJ
	 omZSsZwigb+b2Gw7pEy5xyvE0DlUQ8Z/WUkN4YCzb5S9LLV61C20vFX25pIMSwLXX+
	 or2PsMPr1DE2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 749336089A;
	Mon, 14 Dec 2026 23:27:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EE841BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:27:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 80D1D6089A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:27:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PmBkP-W9Iym2 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 23:27:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 47EC8605F1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::15"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256
 header.s=smtp-20201208 header.b=hiXh/mTO
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 47EC8605F1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:27:04 +0000 (UTC)
Received: from l30177.home (unknown
 [IPv6:2a01:e0a:ac2:22b0:4c2:2270:26a3:10ca])
 (Authenticated sender: vjardin@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPSA id 073BF780395;
 Tue, 15 Dec 2026 00:26:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797290822;
 bh=PZfg8ggBVxKKH7xIN6l5vDqo323VZSzsEN78Pb68Odg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=hiXh/mTOBRKW+KK38mjkWsQIBYsmS9N7pzKSxdMEDzcSOvtIVZZfn2jV7jGMhJfCV
 BqS2gZ6OS2NkcU5ZwH9Q3UDfGodsM48nUmAfPqQdIbDGNHVco2wNOIlIR/oNBM0SZk
 ldH9YZ/SHxlaFeq9eZqYd6fIFeRvZyIEs4lC2kO9jFzRjQgweUwVco+aDrZDg1e1FE
 8RKf74mhI0xJTL4f0/JqCmK1SpQhRTYSEc67kYWDqsc9ffNvJBtEnZWdMxCqfxn4v8
 qQP4xxsdGFlyWAUYrJnlnIuGboZnxXGDrUhjTROM9qkWdrLPEiVbMLGet2/aOGymIL
 7d+mTO82BkOmQ==
Date: Tue, 15 Dec 2026 00:26:54 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: u-boot@lists.u-boot-project.org, Fabio Estevam <festevam@gmail.com>,
 Tom Rini <trini@konsulko.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Message-ID: <ayB7PnDrSjon6hGy@l30177.home>
References: <20261211095706.3622640-1-vjardin@free.fr>
 <ax--CuE2f32nxmut@lxl00025.wbi.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ax--CuE2f32nxmut@lxl00025.wbi.nxp.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

On Mon, Dec 14, 2026 at 12:10:28PM +0200, Vladimir Oltean wrote:
> The rcw_pmux_fields() and struct rcw_pmux_mask lose their raison d'être
> and I think you should drop them.
>
> In Linux, the guts driver exposes API to the rest of the kernel for
> SerDes protocol overrides and pinmux overrides, and the pinmux masks
> exist so that the pinmux override API cannot be abused to override other
> stuff.
>
> Here, rcw_pmux_override() is in the same C file as the caller (pinctrl
> and guts driver are merged into one), so in this case I consider it
> overly defensive programming to go through an extra validation layer.
> It is dead weight we could lose.

ok, gone with the v2

> Separately, when testing I noticed that some pin names are truncated.
> I think you should consider increasing PINNAME_SIZE. This is problematic
> because, say, xspi1-data74 and xspi1-data30 are not queryable individually,
> but are squashed together in the same truncated "xspi1-dat".
>
> => pinmux status xspi1-data74
> xspi1-data74 not found
> => pinmux status xspi1-dat
> xspi1-dat : flexspi
> xspi1-dat : flexspi

right, and it is kind of generic issue with u-boot
I did insert such improvement/fix into the v2 has a new patch
that bumps PINNAME_SIZE to 20 (was 10) bytes

Now, I get:

  => pinmux status xspi1-data74
  xspi1-data74        : gpio
  => pinmux status xspi1-data30
  xspi1-data30        : flexspi
  => pinmux status xspi1-dat
  xspi1-dat not found

FYI, see,
v2: https://lore.kernel.org/all/20261214231819.4099429-1-vjardin@free.fr/

thank you,
  Vincent
