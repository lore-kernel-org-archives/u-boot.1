Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BCB606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y1V6btv5;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=e/HXyBpc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A8A2A40BB3;
	Wed, 23 Dec 2026 23:42:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hrfK5wh1eozn; Wed, 23 Dec 2026 23:42:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B1F7C40B69
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069376;
	b=SBR8GgyX9N+lSXfbzhYmGyk8RBBsDiJd24MZkLg1mSTv9i5hDhHmm0HYTdwvUsZqUl5q
	 ExpEqxCFYUVRDlkJ61d8NTtzraUixRVbl/d3k4ES4h1OBW3gf0rKTYVvqH0uHHXSQ5iT/
	 lQOE/QQf267PncdcmjcROBmJ5FXQrh/BEyvV00erdq7LrE56smLBKjN+rW2fucnVwFsQU
	 9ZWcui0rRJMce1cPGRHdPdVaje3Tw455Wpq8KR0KiJNTSCZM7RlUQs754LSA1oMRZxj8R
	 +dwGztso9GQgqEnQ0ZPqfIEmzxm4b+Ftqz4Qpcsni8Tx8Sv0aTWe8bw/XJgUJyDWXdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IcDPr6hwGVCQjyJcFq6XO/kFl/XVADwhiU9AmF8Rn8E=;
	b=BPUBpBipa4tnJh3BHjsO1X+L0o3hoSjkwmVOkqHWARhhg/tM2r5TzvEXhZrkRi2jLrIP
	 au/HMn2WyljOu538ngZoRPsKMT9e5uztVI+0EomrAbEVNXFtpNv7O0L2uacm8c4hEfh5U
	 ko8B4Eidhneu9nZXNx4ySsBrEPId+LnHVwHh+g9kZ5kmc+TsasLa+JDxGhk3luGPptLWE
	 mRmPeorL9FBBKE9uSayOW8RGWWhXgzFjpND1w1pe5sNCoqf33hNbVxG9OL/H+3jl7sj2V
	 bUPrBArCr3HJjcVTuVkq2GwCcAPTnfPOvr/owRuRDBRgcXL+2EuGL5MpdnttZEWDxgQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069376;
	bh=IcDPr6hwGVCQjyJcFq6XO/kFl/XVADwhiU9AmF8Rn8E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y1V6btv5dsk+iDLVWlD4+dil8OBHEDIV30VQePJ7gi9PAs3SL8eOcuf4DYvN9r56h
	 vGh9Frd/Dn2HWHvMHE8wRKIQ3yZ5vqHaJQKxqK+a1N2RfmSoeNXDNuiEeWc39OI9Y1
	 7XaW7nqL3fIk0DYWoxRbluXnTXzoOzkeFPGKVej+5I2Is/daZ+w0eaTx7oDtVgEBQ/
	 ak+1JQjZrFOWr8nrtZbdwOsV4N0hizHxbZY51Gn3MU8HVczK+pEZTvvDPs4ifpoKnJ
	 EqJrvNxF8Rk97mYzMEClr/p+dxTYYhjaQj2w8oN5uH8Bdrhe3AFaAfQpcQcvwVIwzc
	 95ispbcgz39PA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1F7C40B69;
	Wed, 23 Dec 2026 23:42:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C7D9B1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:42:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD90280F36
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:42:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I0LpNSaUYOCu for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:42:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8950380F29
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=e/HXyBpc
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8950380F29
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:42:50 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jvpT22RJMzKqVn;
 Thu, 24 Dec 2026 00:42:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798069366;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IcDPr6hwGVCQjyJcFq6XO/kFl/XVADwhiU9AmF8Rn8E=;
 b=e/HXyBpcDYEXeS2TVgWDzAIFQLYrp7oP20denQIWbE40pDD02jAEpWB5QFQ3977ra7pnmK
 GaWMLNCTFjgngFDFxaNLDrEZRiXnxraWXz6PYpYHoG8UcIQG/W7uHqOW0lhdOn9AvR3u2r
 2gWz3q5yh8y7OEK+KVwHHp/vgCAV8Qlm7EfLXcNNb6I6mF81N/UXDUCOoO+n8bP9IAT4Na
 ewktrjIOIhOKkMRuqf/JRFucQ4xY+RnbtOe87KC+jYpBMwKqO2YOW0eYf66UfWJ9aD7h6+
 a0IOHf4OIcAuT8jEKb4y+bhU49z4cDQTssxo4u/ysyrDQvmlvwJlro+rbqzQtw==
Message-ID: <680682d0-5038-4122-96f8-a786274e3cd5@mailbox.org>
Date: Wed, 23 Dec 2026 22:48:58 +0100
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
 <fe4ccc82-5465-455f-9107-41d482792de6@mailbox.org>
 <ab037320-7d63-4bfc-aca3-d210755f3098@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <ab037320-7d63-4bfc-aca3-d210755f3098@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: c7rsdxwhzpjd58tdeyo86x4ow6dr76jr
X-MBO-RS-ID: a992023cfd1aa54343e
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 9:58 PM, Clément Le Goffic wrote:
> On 12/23/26 5:00 PM, Marek Vasut wrote:
>> On 12/23/26 3:11 PM, Clément Le Goffic wrote:
>>
>> Hello Clement,
>>
>>> On 12/22/26 8:54 PM, Marek Vasut wrote:
>>>> On 12/18/26 10:47 AM, Clément Le Goffic wrote:
>>>>> Adding an erase operation to the flash environment driver would
>>>>> duplicate the sector erase and write code of both env_flash_save()
>>>>> variants.
>>>>>
>>>>> Factor it out into env_flash_rewrite_sect().
>>>>> This also fixes both variants, which returned success when the sector
>>>>> erase failed.
>>>>>
>>>>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>>>>
>>>> This really has to be split up into smaller chunks, else it is unreviewable.
>>>>
>>>> [...]
>>>>
>>>>> +static int env_flash_erase_write(ulong addr, ulong end, env_t *env_new,
>>>>> +                 uchar *obsolete_flag, char *tail_data)
>>>>
>>>> [...]
>>>>
>>>>> +        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>>>>> +              addr + CONFIG_ENV_SIZE, tail);
>>>>
>>>> [...]
>>>>
>>>>> -        debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
>>>>> -            (long)flash_addr_new + CONFIG_ENV_SIZE, up_data);
>>>>
>>>> [...]
>>>>
>>>>> -        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>>>>> -            (ulong)flash_addr + CONFIG_ENV_SIZE, up_data);
>>>>
>>>> [...]
>>>>
>>>> There are various subtle differences which are real hard to spot unless the code is incrementally changed.>
>>>> This is what I have in mind, compile-tested only:
>>>>
>>>> https://lore.kernel.org/u-boot/20261222195238.99502-1-marek.vasut+renesas@mailbox.org/
>>>
>>> Ok I get what you have in mind thanks for sharing.
>>> I'll split it in v5.
>> You can probably pick the 01..05 patches, they are simple and non-contentious.
> 
> For v5 I took 01 and 02 as is, and reworked 03 and 04 into one patch.
The 03/04 were kept separate to keep reviewing easier.
