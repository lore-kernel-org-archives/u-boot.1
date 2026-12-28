Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDD2606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 09:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zXfobQQE;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0aqEqZDx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65C8580B78;
	Mon, 28 Dec 2026 09:45:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AvBn9eETvOtp; Mon, 28 Dec 2026 09:45:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 94E4580B79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798451152;
	b=cI2qXqfKlLZOC9BwbBgNv6A5xcwVORk4Nqv+eLEEzCwf/h5g2yqfKamu/Hg3tkeAIynP
	 ROilfRb3saQFA8JfyAXxJVpZL6SZG00Ri/l4GTWo2RbmSiH5+NgPW/ycqTmF7PQ1xiq+b
	 liwKG7YNkaDGsOzWRclwSHagcCcwyhH9geYssM+XUb3kGBzLMpkmKPsdJ6Mciv9eay+SF
	 CqZQOA33lLRSypgC0Psj9MZ9NP+uhcHKbzTnCoRxFWT5LgSXvw+2pHzLW//v31MIgw5MB
	 zhXeF/u45BzMo58WVarbv22+o8QNwuV7mVBKFLgBxMR2BMNvf6yZ8q4vu03edO5JHSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798451152;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3uXzIpetaqXhDi+UBTgCW8PBYGvPbMVsYWg+eVBPKo8=;
	b=NcG/yLQ1gHaPpR6uhWwrT7hnI6NyocZPmYvkwUY84oSGc6rfFXMwoUVNhaS2C7wI/sh0
	 8tqfkzQlD5vsp8EIP86tVY9Y805tUj0zAu5ZqZ2hmjRuVQrSKkVd6REq93BKACVDOs/Nd
	 kDOFRFGMHeNg9ll1I1q17MjALnfthdFobphm7cwX3d4zOGAGrZfZR+6Zjiz7W5yU1QgBm
	 FYO9PXVGgU1v/FH6lCeXEuuspQTpyD10Uoh/4FvLLKXe8J7yV4RaOF7PlW2TBOV01mVXs
	 CqptPF6ISriV4/VjGABLO1NIogsRA5YJKm9HuLShOEUo2uQS3SLi0dZckS2FPTWv7Rg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798451152;
	bh=3uXzIpetaqXhDi+UBTgCW8PBYGvPbMVsYWg+eVBPKo8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zXfobQQEwo6dszgElPMZ3tooUXOVFv0JyMb2CaXjm5PaPW676TWy8bqC3g3eT++lf
	 E8cppR0XmK1X5CqyIkfuXH8HFl34T7WXFRKkCO08okF/BciI/36Ymdt4S1efFsZWB1
	 Ir4GX7xkidiz055MzU8rBqIX6vFWgQkCv+lUprydJen49YEUstml8R/cXARPFqv2TI
	 /Bp9hpD4ZiU3hQ9QPu1Z91q/f+DR5Qervc1rLWU1Gc8wD6l0zZH6qI7n0XR+hlBX9O
	 2J+Fn4mGS7WnyuDY70XC++sDPenYg7g9GyWfd/E9gUm38ACipiu/Q82ZYxsrTiR04X
	 v2N1JoZZl9LVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 94E4580B79;
	Mon, 28 Dec 2026 09:45:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C2A921A6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:45:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B3D9340525
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:45:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vn-haImajDjx for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 09:45:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 45B054051F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=0aqEqZDx
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 45B054051F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:45:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7907DC12D59;
 Mon, 28 Dec 2026 09:45:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 99B9160776;
 Mon, 28 Dec 2026 09:45:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 95C0311550051; Mon, 28 Dec 2026 10:45:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798451146; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=3uXzIpetaqXhDi+UBTgCW8PBYGvPbMVsYWg+eVBPKo8=;
 b=0aqEqZDxT36ixS7h+CAioN0lwBi3DQXJcGJD1CkjFwVz3omj9nhnA+kc/XtaHNk+kXBZvF
 GLjYSBycrGBXxhA1BObRDFctYI/GEAY1WJRdVKUCbrGNHc0fzLU097hsq3ITx0UzKIajUO
 7f+XYcgggFqK9xYCXvNd9N0yt8yfZB7RtnEWG4idVXZ4XTqnKlik0HUaclwTzvkpx0MzV+
 LeLHmjb1X0qh3cJOdKS0S2e8gEyhgv9bLwQ+Lonjass26rtZwTneHPV7PM83uv1P4B2SuC
 dDzL77rMDVFV9yNPpNgD6o2vA8DG++c58h5b9b+R8kLSty+tdDdLi8gq5izW5w==
Message-ID: <6c9ef460-37b8-446f-bfde-e28671f7fb08@bootlin.com>
Date: Mon, 28 Dec 2026 10:45:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] mtd: spi-nor: parse SFDP 4BAIT
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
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
 <a234ec19-35b2-43b4-9610-0d1507055530@bootlin.com>
Content-Language: en-US
From: Bastien Curutchet <bastien.curutchet@bootlin.com>
In-Reply-To: <a234ec19-35b2-43b4-9610-0d1507055530@bootlin.com>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

On 12/23/26 8:50 AM, Maxime Chevallier wrote:
> Hi Bastien,
> 
> On 12/2/26 16:57, Bastien Curutchet wrote:
>> The 4-Bytes Address Instruction Table (4BAIT) is an optional SFDP table
>> that gives information about the supported 4-bytes address instructions.
>>
>> Add support for its parsing. This support is largely inspired from the
>> Linux support added by Cyrille Pitchen and Tudor Ambarus (cf [1]).
>> I only made it a bit simpler by using a new NOR flag to trigger the
>> opcode conversion later in the initialization instead of doing the
>> conversion at parsing.
>>
>> [1]: https://elixir.bootlin.com/linux/v7.3.4/source/drivers/mtd/spi-nor/sfdp.c#L992-L1169
>>
>> Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
> 
> [...]
> 
>> diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
>> index 890545daf5b..1c4e1df0965 100644
>> --- a/drivers/mtd/spi/spi-nor-core.c
>> +++ b/drivers/mtd/spi/spi-nor-core.c
>> @@ -2963,7 +2963,8 @@ int spi_nor_scan(struct spi_nor *nor)
>>   		/* enable 4-byte addressing if the device exceeds 16MiB */
>>   		nor->addr_width = 4;
>>   		if (JEDEC_MFR(info) == SNOR_MFR_SPANSION ||
>> -		    info->flags & SPI_NOR_4B_OPCODES)
>> +		    info->flags & SPI_NOR_4B_OPCODES ||
>> +		    nor->flags & SNOR_F_4B_OPCODES)
>>   			spi_nor_set_4byte_opcodes(nor, info);
> 
> Correct me if I'm wrong, but I think you need a similar check in spi_nor_init() :
> 
> 	if (nor->addr_width == 4 &&
> 	    !(nor->info->flags & SPI_NOR_OCTAL_DTR_READ) &&
> 	    (JEDEC_MFR(nor->info) != SNOR_MFR_SPANSION) &&
> 	    !(nor->info->flags & SPI_NOR_4B_OPCODES)) {
> 	
> 		// ...
> 
> 		set_4byte(nor, nor->info, 1);
> 	}
> 
> It checks nor->info->flags, but not nor->flags
> 
This set_4byte() function seems really manufacturer-specific; it checks 
the flash_info->id which is set through the manufacturer tables along 
with the SPI_NOR_4B_OPCODES in nor->info->flags.

With the generic flash, flash_info->id == 0 so we would enter the 
default branch of the set_4byte() function and access the SPINOR_OP_BRWR 
register, which is a Spansion-specific register (cf 
https://elixir.bootlin.com/u-boot/v2024.07/source/include/linux/mtd/spi-nor.h#L134-L135). 


I think that if the flash needs some specific configuration to enter the 
4-bytes addressing mode, we can't do without the manufacturer table so 
SPI_NOR_4B_OPCODES flag should be set in nor->info->flags.


Best regards,
Bastien


