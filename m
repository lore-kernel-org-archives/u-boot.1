Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A48606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 07:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fBu1n1UB;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1UzhxWY4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6592E40AEB;
	Wed, 23 Dec 2026 07:51:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9weLD9qVC3Ne; Wed, 23 Dec 2026 07:51:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A8D8A40AAD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012273;
	b=ikCmQQIBktIpz0QZQ+d7qu4b9BDn6PO/BlwtFEKhU+Re4XcS2uNB8C1mlhsyblr0taiI
	 orF+WONWK4fcCZL5+HXOI+kiQfGXGG02ADKZUsuFAhYMVohzrw8ppIyabXjZMoP2cS2V0
	 P29cSD7YodybYxREDNQVCgP82bpBtkz9CVUznHySE+iIqB0YAnFFJWKoilQ1XuLlN2klR
	 ApXNOSnhCA1ltuxg5V5aqOy15mk9gGyA/8YB6zFXuHQd/j9Dw7EEO7aakDPJFjBTxFFbB
	 4t0Zyr74fE7HwYuuC6ddCUTqaittM3khLn39IhvsbPOfbR2u8Qzm5yCCMI4t3D6HjKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012273;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wYToe0bTYwt2YQ9NdRtVOIQBa2UY5j5hLriWA/g1x3M=;
	b=Q4OBDW4dooU5pnJqTd5o3nq1OG27NMvcP4ZdoFMkNWdWFGuBdCRGGhgZBaJg58M0ntLI
	 zv3ZqZ+F5Hjpo4rSB/ELFz/xHMfy2ulg1nBvZZ+YDtblYUfMiV1XGmrpyN/tGQik005fL
	 eqeCuk5rFH7IsWGbko3adFkn8483O/bZfYlqLw31CAUENGrlWCDW7GqGqRqPSipmKRBwW
	 5UpD7UdT6tJClqhHvJi44lINCybCHko/d0OS1JcJEm2gZjb4Vy2xLuo32CZZPG0bvm1hj
	 zok+g0IjrWG8Wtraw4mTw5C5iGvZOU69kEHYQIBXTeMq8LKuPyurJnVKn6ll+0Cbvng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798012273;
	bh=wYToe0bTYwt2YQ9NdRtVOIQBa2UY5j5hLriWA/g1x3M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fBu1n1UBRgjTg/50FUT1DvMt1OQ0sa1zISFrjfIPqqCI2GepSduvuMpbBFYELHTD/
	 vprpb5E1dlHrKBXEsQTRZYFMslyW/7OwUUc1wyAxbKUeXEh59aN7+1AUASte5/l/6L
	 bG3wDuJ0TqQJjnWYhIENlsEsdgAhgviB11947cCfWM/s7zo0Xz4sh3gmXc4P/oYDf3
	 hdYDOzpFXCabqC+ng7LG2KeN/CUeWDQmik8+lmXyIJlKTkZw7LrdqdZUwoyfIyKXCy
	 uLJ5BCq2asCddptZff53RcqltEMDIzrS1uOUXoihbTKp7IEqlt203WPccBzAyc+aIg
	 zZXSc5qC9pKiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A8D8A40AAD;
	Wed, 23 Dec 2026 07:51:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B183E6C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:51:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A29016073D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hq8dfQ8dIxCc for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 07:51:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B56B2606D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=1UzhxWY4
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B56B2606D3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:51:07 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 20EB61A1BBA;
 Wed, 23 Dec 2026 07:51:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E917B6088F;
 Wed, 23 Dec 2026 07:51:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CEC8C103C1306; Wed, 23 Dec 2026 08:50:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798012264; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=wYToe0bTYwt2YQ9NdRtVOIQBa2UY5j5hLriWA/g1x3M=;
 b=1UzhxWY4kq/L2Gtir60qPBFVhK2iCOXQQ8jPK4Njg8/xeyQCNzFexoSeQzHDe4L3gyjQ9G
 q/vPl3awqtzkqiNqq8ffY+Wwqhmx2K4cNEwgfLJ1LzrM1GHe9kIZ+LXoWaiYaDlFcQCIso
 oo8VZWYAsJZxk+qb/nUMqacjZwB05dugoamc2zLrO1Fb1QASJMDu+r/QMKVWBqGu1vk1Fp
 1qPE+hq+PUK+7qIstyjSanAg3xB3OXbNFrBWwVdjxpt1BB0U4MZggWsPifaRJaG4Db4zk2
 nkIoWOYZTQB3fELcYTkLuWrwKOfKw2NH06S1iZtmsJzjMAVY9dV1U9l0vQsnng==
Message-ID: <a234ec19-35b2-43b4-9610-0d1507055530@bootlin.com>
Date: Wed, 23 Dec 2026 08:50:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] mtd: spi-nor: parse SFDP 4BAIT
To: Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>,
 Cheng Ming Lin <linchengming884@gmail.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Tudor Ambarus <Tudor.Ambarus@microchip.com>,
 Cyrille Pitchen <Cyrille.Pitchen@microchip.com>,
 =?UTF-8?Q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
 <20261202-spi-nor-sfdp-v1-5-7da74b91566d@bootlin.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261202-spi-nor-sfdp-v1-5-7da74b91566d@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bastien,

On 12/2/26 16:57, Bastien Curutchet wrote:
> The 4-Bytes Address Instruction Table (4BAIT) is an optional SFDP table
> that gives information about the supported 4-bytes address instructions.
> 
> Add support for its parsing. This support is largely inspired from the
> Linux support added by Cyrille Pitchen and Tudor Ambarus (cf [1]).
> I only made it a bit simpler by using a new NOR flag to trigger the
> opcode conversion later in the initialization instead of doing the
> conversion at parsing.
> 
> [1]: https://elixir.bootlin.com/linux/v7.3.4/source/drivers/mtd/spi-nor/sfdp.c#L992-L1169
> 
> Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>

[...]

> diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
> index 890545daf5b..1c4e1df0965 100644
> --- a/drivers/mtd/spi/spi-nor-core.c
> +++ b/drivers/mtd/spi/spi-nor-core.c
> @@ -2963,7 +2963,8 @@ int spi_nor_scan(struct spi_nor *nor)
>  		/* enable 4-byte addressing if the device exceeds 16MiB */
>  		nor->addr_width = 4;
>  		if (JEDEC_MFR(info) == SNOR_MFR_SPANSION ||
> -		    info->flags & SPI_NOR_4B_OPCODES)
> +		    info->flags & SPI_NOR_4B_OPCODES ||
> +		    nor->flags & SNOR_F_4B_OPCODES)
>  			spi_nor_set_4byte_opcodes(nor, info);

Correct me if I'm wrong, but I think you need a similar check in spi_nor_init() :

	if (nor->addr_width == 4 &&
	    !(nor->info->flags & SPI_NOR_OCTAL_DTR_READ) &&
	    (JEDEC_MFR(nor->info) != SNOR_MFR_SPANSION) &&
	    !(nor->info->flags & SPI_NOR_4B_OPCODES)) {
	
		// ...

		set_4byte(nor, nor->info, 1);
	}

It checks nor->info->flags, but not nor->flags

Maxime


