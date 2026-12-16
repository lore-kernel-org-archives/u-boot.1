Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FD7606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qk1PbnRO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxqPT09Y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 809C3821C8;
	Wed, 16 Dec 2026 12:00:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MGnG8lIz6u65; Wed, 16 Dec 2026 12:00:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC91C821BD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797422443;
	b=hLRSgEvFeyIDtPs4pCS6Xtg4RC7gZZG+Ms+x7e17aVqCfcTQ1i6om0FDDBt4ocjghGBk
	 hhEu+Lc59phj2bg9WvAcyhocTUDRotNeK1xMdG627qZOVQHzs1hqAU6c1C5LC+5pp8j08
	 +TqFhXR0qlehatmoOnz4xq/Ple34hiDw4SI1NkTZd3o8izwVd6/KGxsbX+cISTp07ditU
	 Z8YXCeYjgeJfGQFIjz3nRmyB2Gg4bjRjY+j7pO2k22a4TmOik8C6d/qGY+ZpyEv09pusD
	 HliFu2RFx+HxArFy7FDLH4wUwspFLoZTXFtVsHr7F5d71Q0JmYYl+FO73Bfm5pr1Nfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797422443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JK/BTSO/bcX3K3/EVTRIb5MP/dSqeGfwJyDIc5T0kFg=;
	b=FQBLViLSdigZmFIVUIqipTOjSdH4kpbKX+yv4fH0EJXW4PipzE+f9+9nHa75MuUjmpEP
	 BrN0oIjDQg4Y4xVIgp8FNf0dK7gTsxHFn3ON9J+PrdQ2fDLnGppUgJgIgX94cwfRityII
	 eNtMfsIJAtvXNLNtxRXf6w3G9vmAT0HAAHPyryh0jhanfrZaUqddN1gyFBgwiKJyxuZ0w
	 VsSWGMO0JJhblOq1WGG5F43K1pfqiAvxTNMrZwJ47aWOF7Fx1/lqJEvkzOjXocHnQwXS3
	 r91xZd/FnmRG/te5/8w9Veybhp1/BOdlMEjyyPUUtjnnPUOXChHWt1iWZuFobXNFIew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797422443;
	bh=JK/BTSO/bcX3K3/EVTRIb5MP/dSqeGfwJyDIc5T0kFg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qk1PbnRO78I4d37dpvGXDW6RLedXWlasAzV0fikhuhpt0D4hjR5amKryw8fa8U9Zx
	 +24HUEZMOuUrVznIj5QCmdp3B2a84GcwM3sMeA3c+BX2LiSpQUsdarZJ3YM8n6UoZw
	 k2EbW4Dsz1SVHAN3LokvVp/LhRCoLZ3JOK4Z1h0hOayaKMjOzvM7E8PM7GSuy0XkbJ
	 3SNa5tskRjpn0thitls3D5i8JtQHBuhqo3Wo5al9HOj8ZCi/KFRSxOBkXRTe1Vl7O8
	 9yoFDvvl08RxJ6NoJzIb7kgeZuDd4XgNIftadfs4bQoFBIFL4Q3XhyPr1JTIkn4HRI
	 WVhZ1QSV+KTcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC91C821BD;
	Wed, 16 Dec 2026 12:00:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D777225C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:00:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C949B40F41
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:00:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id km6BONrgghfw for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:00:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 29BBA40EA5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=LxqPT09Y
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 29BBA40EA5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:00:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DF14161CA6;
 Wed, 16 Dec 2026 12:00:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7742D1F00936;
 Wed, 16 Dec 2026 12:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797422440;
 bh=JK/BTSO/bcX3K3/EVTRIb5MP/dSqeGfwJyDIc5T0kFg=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=LxqPT09Y673Z/p09EkIAyxTE1SSgdcpPms0GzggkniKGH04bdKA1VXelZ3MnfdRLZ
 1OvdJlFqJ8JL7EAvAwlHGxzGuaU2A00aaw6rmCgtTflz9OhOhAP4FKmJjY4zODzRbd
 EZy0WHnx5XW3sFmRnFHi04JpEkKv70o77zZVLdODuHN914G6NWGfRZZ8lRNKD0HxhX
 cka9lBEcGNXjqxaYv15JAcAPfOwMEtjfErKxPBVof3PPItP5neEN56YjaL7hDN/U2Z
 X1TDFUOeviiH8LZ/EyFpP1QPtuI39XqSnYbf1orlEO2CYNe5kLaZWK3vOYGOmqIiRo
 NwZ/0fm1Mu89g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] gpio: pca953x: add ti,tca9538 compatible
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Simon Glass <sjg@chromium.org>, Francois Berder <fberder@outlook.fr>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <20261116-pca953x-tca9538-v1-1-1cc09ccffcf7@oss.qualcomm.com>
References: <20261116-pca953x-tca9538-v1-0-1cc09ccffcf7@oss.qualcomm.com>
 <20261116-pca953x-tca9538-v1-1-1cc09ccffcf7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:30:34 +0530
Message-Id: <179742243453.2855751.2825010800043471684.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1054;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=7PZC/qwbKBlAKy0WXZ/Hgoi0x+B/MAPkCTXmyM27nj4=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKValPWXNR4oiT3X+n09cet1U5LpqzO3RU2OyTliY5I7
 ZbklwtFOkpZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAieZsY/gpMtlsbsjB8596f
 uye+Zesv6bxuM/2v48QdH6c92hI+ZWkII8OVPbmF+b+nfpNdauU97ejmzi08Lw6/srijbdq6Pol
 Z7D0jAA==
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-16 17:09 +0530, Balaji Selvanathan wrote:
> Add ti,tca9538 compatible for TCA9538 I2C GPIO expander support.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
>  drivers/gpio/pca953x_gpio.c | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

> 
> diff --git a/drivers/gpio/pca953x_gpio.c b/drivers/gpio/pca953x_gpio.c
> index 965a5fcf30b..7088a49e27e 100644
> --- a/drivers/gpio/pca953x_gpio.c
> +++ b/drivers/gpio/pca953x_gpio.c
> @@ -406,6 +406,7 @@ static const struct udevice_id pca953x_ids[] = {
>  	{ .compatible = "ti,tca6408", .data = OF_953X(8, PCA_INT), },
>  	{ .compatible = "ti,tca6416", .data = OF_953X(16, PCA_INT), },
>  	{ .compatible = "ti,tca6424", .data = OF_953X(24, PCA_INT), },
> +	{ .compatible = "ti,tca9538", .data = OF_953X(8, PCA_INT), },
>  	{ .compatible = "ti,tca9539", .data = OF_953X(16, PCA_INT), },
>  	{ .compatible = "ti,tca9554", .data = OF_953X(8, PCA_INT), },
>  
> 
> -- 
> 2.34.1
> 
> 


