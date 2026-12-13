Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B94606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 17:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kXUecH8w;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leSg/Kio
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9AA6A40661;
	Sun, 13 Dec 2026 17:47:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OeS5I3A0oAG6; Sun, 13 Dec 2026 17:47:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CBF6A40650
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797184032;
	b=YoJWQngyIE+d3qiZ9e1ZsnECtI694MK8RY2oeeA9YuJX4g1578xZmFb8pI6/TmSloJtM
	 oKozlDY8B9nU3hfBhpR0TzisOZI/5PQ9/LaiNiIXYdfrJX6IYn33eeak/R3BKj76EsJ6z
	 cOFS9HSsJQG7gaXlhSPXNMlVOe3fmpCSwqeN9uBNeRX8Wpy5R2wyfK81KvC92p6ovLZx2
	 d8IPNEwiBThRfu4grXTSbOvUvze2jj+muWEVUmEkPR+9+Efmw2fG5zqvZpVCM01MCL4+S
	 qsuIawPZrUW/bqHoI4oGZVFBDl25I/m+bTejXmrGIckP6zqHNOPWMGqoQHZ+WjxIshA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=aw7Hzya3GnPtG78umEUq/3jZz7Xzu5TZKAAJePaA0uA=;
	b=gm7+7y8I5HLVRWr8xP8Z08B0vYdTo8bm5u98RmJztTZmpGHboGLyRjUWZdI591PCm25X
	 gyNse/cEM5sdk+jrtYmwmWKDek3huNzZbGR+ZpjfnecPC9kEGuxQs989rVU/JjG4Aaw4w
	 +fp8GfkMd+EupiRrYTDa1+3QRZOWRaDgjGKNDckEsIT/g55QfAHe8t040tDk7t4xC7ufC
	 rEGu8m8qKtJBTNQ9MEzxH0SJ4q09Me06QPMhxNlIdatYBc300zlXPQlH1cNgkk948L7zN
	 IoW2zC1mQomDU9lVBWpOh7gjRt31Fku0dke03TSIJNJF1YBJbZZeM9OBs2mUjldP+uA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797184031;
	bh=aw7Hzya3GnPtG78umEUq/3jZz7Xzu5TZKAAJePaA0uA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kXUecH8wDIBpYAQinH2BVDWZrxhwavXgNHHBb1mPGZsxUzvFD12CFEs57TbpvKRI0
	 ZHUuwlYV5WRt5/HrjQRznuGcnnymlDRc8BLDYoYEHWr9k30om+64FqqFiK6J4oXRKQ
	 pTiCu1T3e87lylddCMkZgrkL0q4PEBvP6e/8ymwPx3IJAXE26RK/suJ9eT3pxPCei1
	 ulYuRUATxRTgvas+H7c98sqv9TMuFsW/xrfDO5l1fWMjvotMhWzVq9Sxz5aToyjHlf
	 udppQucvkNDwoNTC89Jyc92+2eqLu3JRA6W3pVA6Rh2OiOoTN/2oonTXsgfs8i3yzL
	 tJ4tnMWNqqXsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CBF6A40650;
	Sun, 13 Dec 2026 17:47:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DAF6111
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:47:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 83C7A60645
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:47:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4pGMkuAbqmbz for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 17:47:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8997660618
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=leSg/Kio
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8997660618
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:47:09 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c5273da69b9so472038766b.0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 09:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797184027; x=1797788827;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aw7Hzya3GnPtG78umEUq/3jZz7Xzu5TZKAAJePaA0uA=;
 b=leSg/KioOBOad8yEALpozg5E6HueYINwVq7iPXjUYqJrJICpitwF2hVwpNXej84AEI
 dDlTdcpczaxu6V4KJXt6eIXJqmSVLAzWT4uXQmh46yoHO+OPV6Lp3CrvVuJvVQLwBEYK
 c3sdVvGLakIvefyxn53RSuw6e3OVLv2Kv+kxiU3q42Cpe1cVmX6FOYC2fwSKatVCpDJj
 JW2+hFsWs9mGYTEA4S+voV/Mu/RZQc1lC/ziMU9vn66/oBSvTYcBTOM5Sdna+IA3B/hi
 E6KLtiDrGF0qAbJZjRCtmuPcWiI1y1vEV0zfPYu/V+DPPU5X6iomIn4JmlH0aD+sowjK
 hO2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797184027; x=1797788827;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aw7Hzya3GnPtG78umEUq/3jZz7Xzu5TZKAAJePaA0uA=;
 b=agHfpvDA9YHFc+LaMJSoA9XARLvD6NA/KYB9zF4JJq/YAfdXvkAXFi+EwX7wobzPb9
 xzwAJCAwKoZP1S8ZhA0onTX/N/B5vyB4F4FhqSLWbhnRxcvbHlcBxJaCXhjZQatMx0gm
 mBdO0lp31VY6N0qo0O6s24lHEn7l9Bwl+e40TNc/hzX3d6k4T0/jN5KcagH+zY1ojkpf
 LlTy/Q/I4M93wJIWC1diKXPoOjjIdBGYwdQ26Vt6+duQhurblgEm7+eK1+VOcw01s/Ka
 dmRWh4a8FekCvd61K+v9cO6NuTNl9WXrwIVKCwIdswjDmuNBqxoADPnF1dr0HCw8IcII
 q0Vw==
X-Forwarded-Encrypted: i=1;
 AL+hErH6+wJ1wazLj39elOEevpEhHQTC6tGncaDoo8/glgrV4uRCy27YZ8WCt8PEVJNwkCZhcO9QenQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEG7uEHgy/7OcjWDwFgNplV1A1+RhBwegKLyPcf0ePVwmlO8u3u
 4gp+URDqzjGGPiESHuTnpRSbCvfeOj62Bu88Mde9MFY35wwk4DkZo10NNFNGikmOgHMzZBTIrTu
 aUf/jOjABJ81497RxKnJ1lRzRVnBQVsI=
X-Gm-Gg: AZFdTZfyO7JNRYxrCNhXLH+NLKV0FjDrWWgLBUBFgj3Rtb2K+s7lZeG4W+eTT5kyPj0
 xanlQUJjibx8eS/cEKiz4TlZEspI8fmnfszCnyxezY1Rb8Ycjy0BJ7d+MlvZ27fCvnv8pzhlxe/
 Pz2GJ+ijL1lhHj2jNSvxQpTwkIHfyWw9Jx0mGz0SH1aVLPphfOIjnyCc6zDt9EHlOQXD+pDytSz
 NmvoHtCsztknqWieKCkmG0Dj6+lQr3tAnBpWx5zFvnWVMiNd2HzEFuq/+w2ynvDZ/HkovTRN4LH
 ozfnzLBvMNqjzXLN9qNHYg1UeRff+EBQC3hKa9HPTPvxSpzCPcMGohjjQuHTCXeKZRf7x+1MqOr
 GD56dbeolfzXTVVFoW2Cac33aSeVYsPtH5YppMw==
X-Received: by 2002:a17:906:730d:b0:c50:5275:fb97 with SMTP id
 a640c23a62f3a-c55f3a02c1cmr203611066b.47.1797184027024; Sun, 13 Dec 2026
 09:47:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210021408.325844-1-pmazzini@gmail.com>
In-Reply-To: <20261210021408.325844-1-pmazzini@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 13 Dec 2026 18:46:55 +0100
X-Gm-Features: Aa3M54oqkhbd7-vDqilKD9ZoaW5iYfQkY5M7NrxaUnPOAg1eSULIYw8_WI4Et1A
Message-ID: <CAC928HZUpNU_jj8V3-XOiaNrHNQdUSDrGSGHqHhyL4_dgrB15A@mail.gmail.com>
Subject: Re: [PATCH] mmc: dw_mmc: Use the FIFO without an internal DMA
 controller
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pablo,

Il giorno gio 10 dic 2026 alle ore 15:23 Pablo Mazzini ha scritto:
> The controller has an internal DMA controller (IDMAC) only when
> HCON[17:16] is 0. Other configurations, such as the RK3128 one with
> an external DMA interface, never complete IDMAC transfers.

I would rephrase the commit comment to state that this is a limitation of the
driver: because this driver supports DMA transfers only when the internal DMA
interface is synthesized into the controller, any other DMA interface
configuration (HCON[17:16] != 0) must be handled in FIFO mode.

>
> Fall back to FIFO mode when there is no IDMAC, as Linux does.

This is more of a forcing than a fallback solution, with respect to Device Tree
configuration.

>
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> ---
>  drivers/mmc/dw_mmc.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/mmc/dw_mmc.c b/drivers/mmc/dw_mmc.c
> index c2424d7875c..63d62346ed1 100644
> --- a/drivers/mmc/dw_mmc.c
> +++ b/drivers/mmc/dw_mmc.c
> @@ -683,6 +683,10 @@ static void dwmci_init_dma(struct dwmci_host *host)
>  {
>         int addr_config;
>
> +       /* HCON[17:16] is 0 only when the internal DMA controller is present */
> +       if ((dwmci_readl(host, DWMCI_HCON) >> 16) & 0x3)
> +               host->fifo_mode = true;

Adding defines in the header file and using them would help code readability
and understanding with no need of comments. Something like Linux ones:

#define DMA_INTERFACE_IDMA (0x0)
#define DMA_INTERFACE_DWDMA (0x1)
#define DMA_INTERFACE_GDMA (0x2)
#define DMA_INTERFACE_NODMA (0x3)
#define SDMMC_GET_TRANS_MODE(x) (((x)>>16) & 0x3)

> +
>         if (host->fifo_mode)
>                 return;

Moreover, just below these lines, the DWMCI_HCON register is read again to
check 32/64-bit addressing. Therefore, what do you think of something like:

          u32 hcon = dwmci_readl(host, DWMCI_HCON);

          if (DWMCI_GET_TRANS_MODE(hcon) != DWMCI_DMAIF_IDMA)
                  host->fifo_mode = true;

          if (host->fifo_mode)
                  return;

          if (DWMCI_IS_64BIT_ADDR(hcon)) {
                  host->dma_64bit_address = true;
                  ...etc...

with:

#define DWMCI_DMAIF_IDMA (0x0)
#define DWMCI_DMAIF_DWDMA (0x1)
#define DWMCI_DMAIF_GDMA (0x2)
#define DWMCI_DMAIF_NODMA (0x3)

#define DWMCI_GET_TRANS_MODE(x) (((x)>>16) & 0x3)
#define DWMCI_IS_64BIT_ADDR(x) (((x)>>27) & 0x1)

>
>
> base-commit: d61c3cd83d7d2d9dc036f7a9554bfec8be62219a
> --
> 2.53.1
>
