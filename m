Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CDE606A334
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n6w+QH9+;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=WVDOXXO1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ECF1640B77;
	Wed, 23 Dec 2026 17:42:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c4feCiEPeNUs; Wed, 23 Dec 2026 17:42:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C12A740B6B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798047726;
	b=VmRGwavPjWaP/6ut6HWGgYj5fr7bUIej7Ckb/CsOKx0XYb7k451l0PSkeEZMhGm8xKHR
	 CsiCXTtcVDw9bJgH2+IPlYncZaUzQAxub0g4loos2r1dSXNk28QDK+GKfKf1xgsRfJcy2
	 4ioE1TxkPhHrROh6G9klsOpKWBv4wOvQrrhKHX2/0ykLy5WrQvhC/uZtytGYzQcvt4cE3
	 ADHrYuvUq2akdYrUCVnoRfsYo4AWDCbOJhwwglviEV6ABvv4Kpgw6wLlzBU5wjyqkBiBF
	 YEtX9mvwmlYA6qwztGNgkKjdtyBeU70DzK3Ti3Uv2JtVWjJbWIq1zC1kGwhr+sNEmkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798047726;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sGDd7tJnH85IoC4vkEStvVEKLZjOnpPE+9YmW3+rNuo=;
	b=XEu6ETl1Aerztv8GKo3pl1hyNcQM+D/hf2/U8P12RyjbYCnXFmJXkZEYv/GY97ApTc6v
	 zHNfVYHqWrELEgbJVZEP+GZuOejjSCRfNueah6bWvFjsDrwZUdKcrVNucMSjZNSd040eS
	 gSdEN+C1xavdgZndO3Q6HMH28WaArEQu9eDzPtshk2yojhD1eVVhm1Zyn+QHMJRFqJPb/
	 oyf/betKF6mNbyjlQfUrLB6+Hg5DPoYV7hDotNQCjvCJpvwTyM3TbMb8pfkgzyDWTiKBd
	 5lI2QCYEvFmiOIBzyyDD1vbEFLhF3DtWUbE+fWsY3wT4kb33gZw0scIX1ax68rpuSpw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798047726;
	bh=sGDd7tJnH85IoC4vkEStvVEKLZjOnpPE+9YmW3+rNuo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n6w+QH9+zecy+6Rv0IQSX8bUwfTCaBZbBXlXVvPyO+7cqM8DtowrOzVfGhi1HCq7W
	 eV69KmY4QxKNuZGuXULzHRvJu10bG4qOdlFw8bP1HYue/r8t8hk6yqgOQ3qw2W7sLN
	 9Euez6G04R8nDwPjbj07mpLrqcuAYOCyt9qnpN3qWBfPWMeRGQZd1c0aFj/BH/2Rop
	 pBmlHX5VttKW2CCsUcK0zJY/BWZU0UcqhpSWAW6TuhXAUIYSW7q8DfplZge/99I8Jr
	 nbkyzx/IqhD9MzsovqhVa5Vng88mQNEHZEfrT5cPAtcbn5T/ao3rS6I1zhm440wq56
	 zVkiETJo6W19w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C12A740B6B;
	Wed, 23 Dec 2026 17:42:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EBF991A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:42:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D1D3660AED
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:42:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1WAKsGaFSKcE for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:42:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C016E60A9B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.172;
 helo=mout-p-202.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=WVDOXXO1
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C016E60A9B
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:42:01 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jvfSg53bczMm63;
 Wed, 23 Dec 2026 18:41:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798047715;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sGDd7tJnH85IoC4vkEStvVEKLZjOnpPE+9YmW3+rNuo=;
 b=WVDOXXO1DbiCe7BSIVNCNzp6HmLG81SVf8w0/UqLDu0sdIcS0GZaC/qDj93yqL/S4k7KJv
 9j2gwFzze2ehFD9fwk5RDR1sQS7o+cc2VPsaXedPXwIby2Zm4T7xdvwJMKWiopHZFL9Pa0
 z8FmTU3uBAZkN+Y4kI1xXqylmFkBGySsUyfy7t3HGYLTP2ANUSQBxrvedADv9O1RoCTvT6
 rDfoDF2CZ6gjvWp/xGAUled22nnigh4809Rj7lM1P4VkThgbOElBDLIJM9sTKbFg7GE2mP
 LNZsfD5d8MyrE75+mpebFv4TmX+WvDGDh+OsmjZ5KoetbXu7KJtbGTonXFj3NA==
Message-ID: <fe4ccc82-5465-455f-9107-41d482792de6@mailbox.org>
Date: Wed, 23 Dec 2026 17:00:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/8] env: flash: Factor out the sector erase and write
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-4-65d35a7f7e67@baylibre.com>
 <540a327f-e7ae-4d48-8605-d7200c163107@mailbox.org>
 <785200bf-b598-4e86-b2ff-cc3997843f91@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <785200bf-b598-4e86-b2ff-cc3997843f91@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: tb5ots8bhnwk5djg99fyugj68rshpsyf
X-MBO-RS-ID: 3341340f1802409d4c0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 3:11 PM, Clément Le Goffic wrote:

Hello Clement,

> On 12/22/26 8:54 PM, Marek Vasut wrote:
>> On 12/18/26 10:47 AM, Clément Le Goffic wrote:
>>> Adding an erase operation to the flash environment driver would
>>> duplicate the sector erase and write code of both env_flash_save()
>>> variants.
>>>
>>> Factor it out into env_flash_rewrite_sect().
>>> This also fixes both variants, which returned success when the sector
>>> erase failed.
>>>
>>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>>
>> This really has to be split up into smaller chunks, else it is unreviewable.
>>
>> [...]
>>
>>> +static int env_flash_erase_write(ulong addr, ulong end, env_t *env_new,
>>> +                 uchar *obsolete_flag, char *tail_data)
>>
>> [...]
>>
>>> +        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>>> +              addr + CONFIG_ENV_SIZE, tail);
>>
>> [...]
>>
>>> -        debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
>>> -            (long)flash_addr_new + CONFIG_ENV_SIZE, up_data);
>>
>> [...]
>>
>>> -        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>>> -            (ulong)flash_addr + CONFIG_ENV_SIZE, up_data);
>>
>> [...]
>>
>> There are various subtle differences which are real hard to spot unless the code is incrementally changed.>
>> This is what I have in mind, compile-tested only:
>>
>> https://lore.kernel.org/u-boot/20261222195238.99502-1-marek.vasut+renesas@mailbox.org/
> 
> Ok I get what you have in mind thanks for sharing.
> I'll split it in v5.
You can probably pick the 01..05 patches, they are simple and 
non-contentious.

I hope to get input on 06 , that one worries me a bit.

07 and 08 are also OK.

09..12 are likely similar to something in the rest of this series.
