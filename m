Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A93606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 10:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uka6D3RW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woMZdmEv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34B7160648;
	Sun, 20 Dec 2026 10:50:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4CDp5SpIlq8L; Sun, 20 Dec 2026 10:50:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 77FBF60641
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797763840;
	b=Ujb7jqC2LZXz3RbCFMEDV9pgtsHXjoU0/4jLsWGbjbaIH7ShcOF2MNdDonflAnVNfa1f
	 X0Sv37JALmq6KcG9HOOZ+BRck8Za/NAhWzOCUGgYrT0NVFCpaOd7TiqeT288UDhL58VV7
	 tcYKY7Wh0b8RFAOaKZm/QSxJFLxQbXcjqIlP/hbsAGrQ7FxmMMfRmAcp4DYWN7wl/Gqim
	 MYTcFf8nPG4t4qidEaDSacBAWTtdtkKq+GpKBzDA132pO6r874mOkycUdvQsfRyFaDUOV
	 8ESes/o9P+TIcEQnb6tFdekEazFXs0X1v9TgEkKYoyscxILXV1zPsscZNHhmq8gqheg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797763840;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=e19oL4ji2AvYDLFKx18InKhGjxMxG3s/nfXVF3fZRcQ=;
	b=dp4VDQyfYEG7Ff/nvKQ5QgU2JFfHMBkvoWnVskHoTRQdP0Fwa7UUo9St/RwT1nYfQ1dc
	 9z7Tq8EmtWjmOWn+Zgksxy8IoZ73S+dIwiWTFyaOUGp5q+QwswVdevXbvJg80i8M8GPPL
	 Vu75LQXdKM7My+eQ+EqsPNZqx5oYNTMJKw7SSh1TV+0B91U9hVQ715/6vsuse4q2pXlop
	 ZrZe7N4GUlAmK6C33z0DRZSA3IF6H03KdZjTqyihhbzB5JeHAtZouXhgVaDOCHXsZwfxj
	 AiuMnHWvo9Guy6zfy2ml+8A5eebvCwOqYrqXML8Sv8RFTDdUuV+HU2R4zvPWbdbHrbA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797763840;
	bh=e19oL4ji2AvYDLFKx18InKhGjxMxG3s/nfXVF3fZRcQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uka6D3RWNbusYextV7hGYyh0jzcpctginmWWH23XTkUWHKiFqnZd1VXmz+hbl09Y/
	 wLwuctAOqDch98m9TMlH7pgPnqz/kMlK4Ygnao86spLXF2ildaAa1ZSEiV3N+T8Nhf
	 nzBjlKKR18uikkmURjP3Y5kSgGo544NQ0PeYhZNJQSPTzPW85cBfjJIKT85yWs2HIN
	 UfUBeh6wDrDwJc2Fl4uybbmRjIXC1H7DeK9d3rE6Y7EHT3whz0diRx8Cuexflna2Ls
	 IfqAjVjxIiGd1h5e/LCEmGs4bc5bpKn4n5UTDygPG8T6KLa/w5iknY0ujqeG4H/2oG
	 wTc1Bv2kKXARw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 77FBF60641;
	Sun, 20 Dec 2026 10:50:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 177FD36A
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:50:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1485E409CC
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:50:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XgiJSVMRPPs5 for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 10:50:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1103D409A4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=woMZdmEv
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1103D409A4
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:50:36 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c598e30a5a8so222498066b.2
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 02:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797763835; x=1798368635;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=e19oL4ji2AvYDLFKx18InKhGjxMxG3s/nfXVF3fZRcQ=;
 b=woMZdmEvECBt9+6AiAntxSWEcSoKdpc/jV6IuZv+RUkVdczMlgsB+dkcGMFW3TpfNf
 DwiLC+lDwBQg8fIpxWXLeOkj8i2aGg5xRdkzvec2FB/P6y7CPQ7yp8kvKgaAOIGrYRcm
 3cQbatSAImZchrVjoX3fLveX/vJ7ffYAt9An8gzWVHm9gCPAIRnXkMCKrmBteq1fAWai
 DcNI4rOFuixcD9ThJoVok2Jc5Q6D0MY1tNj6JJFdSb3gSDx+BisOHndDc38U4hFjxd0d
 xptJ43IRm2jvyLRPf94yqcOylZPPK0c1U0CWq5f/DpIIiHmLRebGp5+TFe0lP6tvNx+K
 DyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797763835; x=1798368635;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=e19oL4ji2AvYDLFKx18InKhGjxMxG3s/nfXVF3fZRcQ=;
 b=VIDjaMYUzdSeA4xwz/L29ZXUfgVJZq7alhiN7C5IgtQOqX5SXK6TFXR8le3Qs7/jm/
 VjZ1sIyMoujH7kypDPaBVuzuJARNMw9VSZQN3VNM3hpdtFX50yuivIIZcPKp1NltCs9f
 rd4UQN5q3XVMbDzRON6J7HlPhKU2HqAr9uL9Hhk/Eqjk15tERm2s2XO+V2wl7Lf9XTmT
 se9E0moLgggvH4dZW2Jr9TebsfAbpNeOw/uzHeRJn1SMmCysjusI0JQkBWQNeOt39U9M
 khYLCLnLYZObHHrZE8sQy/kT3nXr64vVLBjbq4/C/nVdKamnheA1N2zx1jkac+dEdH24
 J6SA==
X-Forwarded-Encrypted: i=1;
 AL+hErGgFSyKMn7P7F/NvjYAIlVPQqojzAJI4TvooHU9bOocWeeTuoXB4bqQhZv+hsfCExRgPJMGnU0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF1LmOT3Kv2pCekjzRqgfVO9o/wVaM83ZZ0KiPkaK+8/DMkm7DO
 kCZw1psnX4GmNEh4yFenAqI1gtYlCkr6WGwZHJiX8VqvzzOLE7p9mXeaqbszmBt6v/+D6rJeCp9
 5RvtzSBf9xdpNe7Y6FEpoJsz4qmjDBi0=
X-Gm-Gg: AZFdTZe9tazgiq2nQjZpehLeqd5WR1Vfs2Q1GBg7X1W/Db2ZRECBtyhZ1YH3DpEUlj8
 9TM9h1ufYJ7TIzTu885zOhevRj9vy+UVkgy6cQjVSy16gk/UzjNP5R9vFA4n+2p7VaDmBx/8fe/
 71VPHK2NZd9ygW3H1WGrKWMECtQ7uWLkSBRKtbj7EHhUGbOKxK6+tD2NG0K6BiMzfJi8zcJzz2L
 TLec8JKrHbABnbIfPRa4yoohsb39fq5O9Z6e+lRrLLKUVNnrDaZs4QTTrLGjv1ay2Vi+XEOrdnA
 BxwU+Rx+LENiKVYvRzKSJggyUf+aLiuZTjHQWTXA2OIkzHYz0IXy9KK0rar9jNz06rhmtEZP8mQ
 wXOpE9dRAeGDeMWKHQZryDZbGqQ9aH5TM0Va3aatf6tr3x/faXe+ek+TF7H4=
X-Received: by 2002:a17:907:9d19:b0:c52:5d33:2dc2 with SMTP id
 a640c23a62f3a-c599c2007d9mr207341466b.5.1797763834621; Sun, 20 Dec 2026
 02:50:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217003535.183294-1-pmazzini@gmail.com>
In-Reply-To: <20261217003535.183294-1-pmazzini@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 20 Dec 2026 11:50:23 +0100
X-Gm-Features: Aa3M54pSqk8mBX3B_XTn9bDaNI5_w0ZqTgfKL7qqtlHikf1aE05cUblAywtPleI
Message-ID: <CAC928HY1T9xx83XUtQhyPwuhxVQyOFy4Jyv_hath9KGZhn8hLA@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: dw_mmc: Use FIFO mode without an internal DMA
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

Il giorno gio 17 dic 2026 alle ore 01:35 Pablo Mazzini ha scritto:
> The driver supports DMA only through the internal DMA controller
> (IDMAC), which is present when HCON[17:16] is 0. Other DMA interface
> configurations, such as the external DMA interface on the RK3128,
> never complete IDMAC transfers.
>
> Force FIFO mode for them, whatever the device tree says, as Linux
> does. Add HCON defines and read the register once.
>
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> ---
> Changes in v2:
> - Reword the commit message (Massimo)
> - Add HCON defines and read the register once (Massimo)
>
>  drivers/mmc/dw_mmc.c | 8 +++++---
>  include/dwmmc.h      | 8 ++++++++
>  2 files changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/dw_mmc.c b/drivers/mmc/dw_mmc.c
> index c2424d7875c..7ca95d4fdad 100644
> --- a/drivers/mmc/dw_mmc.c
> +++ b/drivers/mmc/dw_mmc.c
> @@ -681,13 +681,15 @@ static void dwmci_init_fifo(struct dwmci_host *host)
>
>  static void dwmci_init_dma(struct dwmci_host *host)
>  {
> -       int addr_config;
> +       u32 hcon = dwmci_readl(host, DWMCI_HCON);
> +
> +       if (DWMCI_GET_TRANS_MODE(hcon) != DWMCI_DMAIF_IDMA)
> +               host->fifo_mode = true;
>
>         if (host->fifo_mode)
>                 return;
>
> -       addr_config = (dwmci_readl(host, DWMCI_HCON) >> 27) & 0x1;
> -       if (addr_config == 1) {
> +       if (DWMCI_IS_64BIT_ADDR(hcon)) {
>                 host->dma_64bit_address = true;
>                 host->regs = &dwmci_idmac_regs64;
>                 debug("%s: IDMAC supports 64-bit address mode\n", __func__);
> diff --git a/include/dwmmc.h b/include/dwmmc.h
> index 7e1a6646518..f8f9ae072c2 100644
> --- a/include/dwmmc.h
> +++ b/include/dwmmc.h
> @@ -125,6 +125,14 @@
>  #define DWMCI_FIFO_MASK                0x1fff
>  #define DWMCI_FIFO_SHIFT       17
>
> +/* HCON register */
> +#define DWMCI_GET_TRANS_MODE(x)        (((x) >> 16) & 0x3)
> +#define DWMCI_DMAIF_IDMA       0x0
> +#define DWMCI_DMAIF_DWDMA      0x1
> +#define DWMCI_DMAIF_GDMA       0x2
> +#define DWMCI_DMAIF_NODMA      0x3
> +#define DWMCI_IS_64BIT_ADDR(x) (((x) >> 27) & 0x1)
> +

With these new defines moved just below the FIFOTH register ones (as the HCON
register follows the FIFOTH one):

Reviewed-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>

Thanks. Regards.
Massimo

>  /* FIFOTH register */
>  #define MSIZE(x)               ((x) << 28)
>  #define RX_WMARK(x)            ((x) << 16)
> --
> 2.53.1
>
