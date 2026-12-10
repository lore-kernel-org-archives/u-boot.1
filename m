Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B7F606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 08:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OLWwxE9W;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bcwVHVCR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84CF440BBA;
	Thu, 10 Dec 2026 08:17:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id or6rWGNHm8T1; Thu, 10 Dec 2026 08:17:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C8C5540B76
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796890677;
	b=thJeAOLV/IMnd5q8jgVYAd3NanQ7RKsewj8ehTDgMnLP2++hMHxt2a4Jwp80hGkFVkld
	 6icDP6y5CFZlbawNgcFvbknyvL++VK0xI++HJTpNWRocAssldhlgyoM+vOVKemgYZtQk7
	 Gb1RCXgBEWyGQrEANxYCb7MqzVLBbckWjheh9sCB2qAYbA0Q7V3JKqnfl5cOLiXK/UXm2
	 Ij1sFn4KRuiQqcnbbXTc+1h3oOzfSGRPXU3QUH4esCyXiGLu7tF6NUzy79vD8qWjs3MII
	 qmXq+DuXGvpubQpY7cZHmj9JkOx3GWu69d+/6+MRbys/XNMWRL3d9jeRaKXb9/fcIdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796890677;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=i8h5LmF4msb1ZRlsg72x1bORFGssxspttEGnukFPnRU=;
	b=PODveN4WD9GYh7wPRt8IgE7l432W1gpB5vNkHZyxF9IraYpzdJM6932SiKt9zTRVlfVj
	 vUjaTg4hLfG1qIERSeLZPH2pLwGzajdR+OCQmOwlxC8xtfU8NPiKTps/GegChmlfZJwWg
	 tvjKWlkyGcTqUkm9bSaBIyqYRp4rf7KcxXvwacTnJRYT2L+V4Z/t/ZdyFDuO4RDxQwhla
	 EAKrWGVpQIp4Gvq7bPY6y9oFmndgwhYRqwyWP7ISG63WO7oWd8KASGAjcDBA8jyv5cnXJ
	 3oaCkqN07fEQYRGGZCBGcpMu/g9w3myqCM0MDXsOt0UfMBIAQYv8knDbVkhTcwtjhsw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bcwVHVCR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796890676;
	bh=i8h5LmF4msb1ZRlsg72x1bORFGssxspttEGnukFPnRU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OLWwxE9WvU+spg1iUxW1WTy9a1jc18F8ukzgjWOGLVM5KwIb35LDvx5eLgQl+45K0
	 EcVYhGWGTn+vKy9uMRiPlZ7OmahuASJlga+OO11FWcK1DaRCJ52ty3t+mx78By7g9T
	 zHuyn/LxTO2pgYtiABYZlHVV45RsdGJMaVtcnZITSnwg4NlX3qI+wSpFBZ0Tw3nzlv
	 HgDr6nxTO3B7y39NvHwuXm7gsyPC67uA5VxtooWy/asgrsG+K5QUrdw/JiI93Rheza
	 Z4CXS/LgsQTvhNxP5RFJ3Zo7MNguf3lmCOAa5jjCpHFBxjiKqBKqqgmoJdMvHhqIbz
	 lRNcMnURevUgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C8C5540B76;
	Thu, 10 Dec 2026 08:17:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 991C3317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:17:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8AD0D40B76
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Iy9NF7jBd1AU for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:17:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7F25640B71
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.172;
 helo=mout-p-202.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=bcwVHVCR
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7F25640B71
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:17:53 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jlQYn64f0zMlsq;
 Thu, 10 Dec 2026 09:17:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796890669;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=i8h5LmF4msb1ZRlsg72x1bORFGssxspttEGnukFPnRU=;
 b=bcwVHVCRk44MPjpD80vUSi7cn4DoheUE4lP1ypaHIV1fpli9D1YVnIBzNoIx39AO+ZsXTW
 Uhq7E3C+QUnnAeDtY37syB2gAgYXVvms5tgmsK+X0MiF4Ec7T4w4WvzgO81azQoTlFoClN
 mlV6xaTOLE4tLtkQFRyQNOGDEh6SyEmObAWUUg8Zcyxnp1RmMptZo2cjBtex41rDlhCt5c
 XOCIHDHTw/HYkgRp4EjTCe/rky+NfsA/2XSDqLwBlbBqraU2VITm1DAb+j9MCj49D8Ki4I
 SBBzam1ASB6vYyDQDr/mktogcvK2/rruvv6EXe33MUw+nRDVCElzKXqWk5qCww==
Message-ID: <f9fe0cf2-03de-466e-9d06-5a57fcd6f45e@mailbox.org>
Date: Thu, 10 Dec 2026 09:15:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: renesas: Reduce size on Renesas R-Car Gen3
 Salvator-X(S) again
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261124142648.947401-1-trini@konsulko.com>
 <3dc6575e-792a-4e51-83fa-fcb64ff880c5@mailbox.org>
 <20261124182201.GU3176972@bill-the-cat>
 <20261208200442.GT3176972@bill-the-cat>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261208200442.GT3176972@bill-the-cat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 0f70eaec513273315b0
X-MBO-RS-META: uhwk9cse9pyshcsxn66sy43ojnrdsz9h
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

On 12/8/26 9:04 PM, Tom Rini wrote:
> On Tue, Nov 24, 2026 at 12:22:01PM -0600, Tom Rini wrote:
>> On Tue, Nov 24, 2026 at 03:51:32PM +0100, Marek Vasut wrote:
>>> On 11/24/26 3:26 PM, Tom Rini wrote:
>>>> To save even more space, as it is an issue again, disable the expanded
>>>> help text for commands.
>>>>
>>>> Signed-off-by: Tom Rini <trini@konsulko.com>
>>>> ---
>>>>    configs/rcar3_salvator-x_defconfig | 1 +
>>>>    1 file changed, 1 insertion(+)
>>>>
>>>> diff --git a/configs/rcar3_salvator-x_defconfig b/configs/rcar3_salvator-x_defconfig
>>>> index 50bfa1853241..3a51886fcf2b 100644
>>>> --- a/configs/rcar3_salvator-x_defconfig
>>>> +++ b/configs/rcar3_salvator-x_defconfig
>>>> @@ -31,6 +31,7 @@ CONFIG_BOOTCOMMAND="setexpr dloadaddr ${loadaddr} + 0x200000 && setexpr dloadadd
>>>>    CONFIG_DEFAULT_FDT_FILE="r8a77951-salvator-x.dtb"
>>>>    # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
>>>>    CONFIG_SYS_EEPROM_PAGE_WRITE_DELAY_MS=10
>>>> +# CONFIG_SYS_LONGHELP is not set
>>>>    CONFIG_CMD_DFU=y
>>>>    CONFIG_CMD_MMC=y
>>>>    CONFIG_CMD_PCI=y
>>>
>>> Where did this show up ?
>>
>> When merging the rc3 tag in to the next branch.
>>
>>> I don't want to disable longhelp, that is a really bad user-facing change.
>>
>> I disagree. I'm not sure there's a case where users are relying on
>> longhelp and don't have access to the internet to verify syntax of
>> something. Your DFU patch also resolves the issue, so I'm happy to
>> reject my patch.
> 
> So, with trying to merge -rc4 to next, we hit this problem again. Maybe
> lwIP needs to be turned off on this platform?
Why is the S-XS growing so much in such a late rc ?

And no, I very much do not want to turn off LwIP on this platform since 
I spent this year repeatedly optimizing the size of exactly this 
platform to be able to turn LwIP on consistently on all of the R-Car. 
And for some reason, the platform keep growing, without gaining any new 
functionality. Maybe this growth needs to be stopped or better 
controlled, instead of removing functionality due to out of control bloat ?

Alternatively, how about landing the RELR support from Ilias, then this 
problem goes away as the S-XS size drops by about 100k ?

Otherwise, I can take a look, but earliest on 2026-12-12.
