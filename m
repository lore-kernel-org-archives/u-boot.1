Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77822606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 09:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jcD84hv1;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Lw5aDNs1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8DACD6065D;
	Mon, 28 Dec 2026 09:05:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L2626nn3oYp7; Mon, 28 Dec 2026 09:05:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B2962605EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798448735;
	b=X/ynx62czYBVGMw5hvDoQQsGwvUTZ8a1LMv7oP8Z3sv1j86U2OKPMvnaV4e6v5Gzh39Y
	 0cDOr36oOwuqHkwawzuZnlyBFsiTjUclQC6d1ptNA4gVS3b5l6nhFJckAZ1t8ocvrnd+L
	 rGkHGlRIv6kwkBg1QnEVVq+NUHh9VuzbU7ir4BguwAStqZDEct+Qk/fn4TAbVXM185Iqi
	 S0dN22vTn1wzbAePuiU/m6hrZT5NHflGwk7FoXshuhgQA8nSV16bdFqUMb6FZAqxwpA85
	 ALnkB8+VEFCEM6KEEN/hR35DRhwUuQaPgFDjDxs+sR/5qubnt6HClQ/kYLaAOwPmjOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798448735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3OZla0DXNy+DwHLM81h0fNSWhjO5hMp+Am/heRryyCk=;
	b=ARCAhNCw7SvdH6dTpErGmblECOu84pxx9TD/uVuJiV51JwlmkN0hL+bS4EvmxIXie7Us
	 fWEbyGp+49R8lEKZvW1/d97DxBh+FpgepI5+RTcorIcKkJAmgEsojSSK976C1a2eZAuwE
	 MA4qCWh8jtKQnHmxn0FbfbcnSKtG08TLXkgAovULIj0KyRmEO+TLSwyxMWdor00w+CtON
	 uKJC3P3br0QLrUhjpb3gkmoAGR+CRmn/0qlU/YaS2kNhwjGchDwloujzIS7oEB2oITgnu
	 T0jLbAN7C3ToT2ujOmXewWcNjyo+/RyLB0t3CG3AyBSqp0yr6hQt+e72D4G6OlEasJg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Lw5aDNs1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798448735;
	bh=3OZla0DXNy+DwHLM81h0fNSWhjO5hMp+Am/heRryyCk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jcD84hv1TtIkMoE9QeCuE84H2pjgdjCAxUWvkA25Wa7qyTe7kgQ+MJVXFquCj6WIa
	 kAptMV6rlR+1IzAX8CMSlQxT+4Up6PAHk6L0I9Vwjh4ShWgOu5UZrI2Z4vdtxD/WpX
	 hLyM2pOn9k3bhsU6VXzh1sw7VfXSmDTx1Y2OvABhTg5tsHUAkYL+sYI0iPPJMa8YjR
	 Ly2di82WaOTCfV7IClzYsfqJPYESuVBwOLtMvjGm8ldGJGhqtDR8eEQuO1rKSoCv+R
	 xu65igMQJGQ5MYdP8hQ+bWu1+yT6vDPMDBw813S42OJqwMY3d4DKrDlFj0IqBcvQX7
	 s1q0VoPL0zDTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B2962605EC;
	Mon, 28 Dec 2026 09:05:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 649372A8
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:05:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5635B605EC
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:05:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZOW6nXt5TsKE for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 09:05:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3C7FA605E4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=Lw5aDNs1
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3C7FA605E4
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:05:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 59FE94E41AFF;
 Mon, 28 Dec 2026 09:05:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2DC1860776;
 Mon, 28 Dec 2026 09:05:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9806E1155006C; Mon, 28 Dec 2026 10:05:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798448730; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=3OZla0DXNy+DwHLM81h0fNSWhjO5hMp+Am/heRryyCk=;
 b=Lw5aDNs1G2JdGmwQCsKIZAlCgJjvmlcYKpV0WptSx2lmqB1sUlmI0hJHv6vzS/o02N8fZD
 KBcpZJknML+0Ini/M4pQ2Y8BNEJD9XePQFRLezCRA/IgEd0dmlaQoiJxCOVKvl4XE5GXLN
 XS11IO3I64FkR/j8ppwqJS9hKTNUh661vscAgXj0ca/Q7mBjNF+2tm4GIL8MNTuEbDEyiK
 HfL2tgRJAN2raqxCRTuq6/UqqWKpzKGkhsuk/fy18m3FpvdPK9jIIkx+9y6KX3xsK7FdgI
 To9UxdjJydSqq5Bzb2bXVUfqdjlWzl3pETEf1sade8J/UtPm2/u9aBetgQfADQ==
Message-ID: <d033eeec-62fb-47ff-9383-cecb6dd11741@bootlin.com>
Date: Mon, 28 Dec 2026 10:05:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] mtd: spi-nor: add spi_nor_get_sfdp_header() helper
To: Takahiro.Kuwano@infineon.com, u-boot@lists.u-boot-project.org
Cc: thomas.petazzoni@bootlin.com, vigneshr@ti.com, trini@konsulko.com,
 aristo.chen@canonical.com, chengminglin@mxic.com.tw,
 linchengming884@gmail.com, alvinzhou@mxic.com.tw,
 Tudor.Ambarus@microchip.com, Cyrille.Pitchen@microchip.com,
 miquel.raynal@bootlin.com
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
 <20261202-spi-nor-sfdp-v1-3-7da74b91566d@bootlin.com>
 <MA9PR03MB672438F34E179FCA3CE51D26C193592@MA9PR03MB672438.eurprd03.prod.outlook.com>
Content-Language: en-US
From: Bastien Curutchet <bastien.curutchet@bootlin.com>
In-Reply-To: <MA9PR03MB672438F34E179FCA3CE51D26C193592@MA9PR03MB672438.eurprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Takahiro,

On 12/21/26 9:49 AM, Takahiro.Kuwano@infineon.com wrote:
> Hi Bastien,
> 
>> The first step of the SFDP parsing is to get the SFDP header and check
>> its validity. In order to add support for a generic NOR using only SFDP
>> for the initialization, we'll need to do this earlier in the
>> initialization process.
>>
>> Extract this SFDP header check in a dedicated helper that will be used
>> in upcoming patches.
>>
>> Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
>> ---
>>   drivers/mtd/spi/sf_internal.h |  7 +++++++
>>   drivers/mtd/spi/sfdp.c        | 39 ++++++++++++++++++++++++++++++++-------
>>   2 files changed, 39 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/mtd/spi/sf_internal.h b/drivers/mtd/spi/sf_internal.h
>> index ef163122e61..f14bb285f04 100644
>> --- a/drivers/mtd/spi/sf_internal.h
>> +++ b/drivers/mtd/spi/sf_internal.h
>> @@ -193,12 +193,19 @@ static inline void spi_flash_mtd_unregister(struct spi_flash *flash)
>>   #if CONFIG_IS_ENABLED(SPI_FLASH_SFDP_SUPPORT)
>>   int spi_nor_parse_sfdp(struct spi_nor *nor,
>>                         struct spi_nor_flash_parameter *params);
>> +int spi_nor_get_sfdp_header(struct spi_nor *nor, struct sfdp_header *header);
>>   #else
>>   static inline int spi_nor_parse_sfdp(struct spi_nor *nor,
>>                                       struct spi_nor_flash_parameter *params)
>>   {
>>          return -EINVAL;
>>   }
>> +
>> +static inline int spi_nor_get_sfdp_header(struct spi_nor *nor,
>> +                                         struct sfdp_header *header)
>> +{
>> +       return -EINVAL;
>> +}
>>   #endif
>>
>>   #if !CONFIG_IS_ENABLED(SPI_FLASH_TINY)
>> diff --git a/drivers/mtd/spi/sfdp.c b/drivers/mtd/spi/sfdp.c
>> index e0bc6ddb444..1598880b297 100644
>> --- a/drivers/mtd/spi/sfdp.c
>> +++ b/drivers/mtd/spi/sfdp.c
>> @@ -587,6 +587,36 @@ out:
>>          return ret;
>>   }
>>
>> +/**
>> + * spi_nor_get_sfdp_header() - extract SFDP header
>> + * @nor:       pointer to a 'struct spi_nor'
>> + * @header:    pointer to a 'struct sfdp_header'
>> + *
>> + * Used to detect if the flash supports the RDSFDP command as well as the
>> + * presence of a valid SFDP table.
>> + *
>> + * Return: 0 on success, -errno otherwise.
>> + */
>> +int spi_nor_get_sfdp_header(struct spi_nor *nor, struct sfdp_header *header)
>> +{
>> +       int err;
>> +
>> +       /* Get the SFDP header. */
>> +       err = spi_nor_read_sfdp_dma_unsafe(nor, 0, sizeof(struct sfdp_header), header);
>> +       if (err < 0)
>> +               return err;
>> +
>> +       /* Check the SFDP header version. */
>> +       if (le32_to_cpu(header->signature) != SFDP_SIGNATURE ||
>> +           header->major != SFDP_JESD216_MAJOR) {
>> +               printf("\t invalid signature : %x (major %x)\n", le32_to_cpu(header->signature),
>> +                      header->major);
>> +               return -EINVAL;
>> +       }
>> +
>> +       return 0;
>> +}
>> +
> 
> In Linux, the helper is named as spi_nor_check_sfdp_signature(). As the name
> suggests, it just checks SFDP signature. Is there a particular reason not to
> follow that way?
> 

In spi_nor_parse_sfdp(), the following lines directly use the header to 
retrieve the BFPT table. As we already need to do a read to check the 
header signature, returning it directly after the check avoids an 
additional read.

>>   /**
>>    * spi_nor_parse_sfdp() - parse the Serial Flash Discoverable Parameters.
>>    * @nor:               pointer to a 'struct spi_nor'
>> @@ -611,15 +641,10 @@ int spi_nor_parse_sfdp(struct spi_nor *nor,
>>          int i, err;
>>
>>          /* Get the SFDP header. */
>> -       err = spi_nor_read_sfdp_dma_unsafe(nor, 0, sizeof(header), &header);
>> -       if (err < 0)
>> +       err = spi_nor_get_sfdp_header(nor, &header);
>> +       if (err)
>>                  return err;
>>
>> -       /* Check the SFDP header version. */
>> -       if (le32_to_cpu(header.signature) != SFDP_SIGNATURE ||
>> -           header.major != SFDP_JESD216_MAJOR)
>> -               return -EINVAL;
>> -
>>          /*
>>           * Verify that the first and only mandatory parameter header is a
>>           * Basic Flash Parameter Table header as specified in JESD216.
>>
>> --
>> 2.56.1
Best regards,
Bastien
