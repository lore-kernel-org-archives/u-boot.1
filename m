Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E2C606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 13:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gzDggUaD;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=aLmH4gdt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9DF2C40634;
	Sun, 13 Dec 2026 13:53:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YZOLSHoBY_pu; Sun, 13 Dec 2026 13:53:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C972940360
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797169996;
	b=mmP8MRpwP37lzNnFiARYyTG8v2kyHxbd4rdIhRr9xqinhDZvhozGejt67RcvfeeU4Kzr
	 vqmKz9LYqxLBHCKM6yEkhczoff2HEhodFb6gW2ChTH2VMROV92FlGE68CmuMOJm0ifckR
	 3mR6KtrcBFWN12OmuTBjDvwWUE7QtgYXvUaxsP9ulS30iQcV/43s3AcQjlNoum9UR4eXl
	 8e9+du9+gLJop3WoDWNuNqlRhfiaRjrhEeoyP2QvQh6x18znlFITYtQwxCFkb2e9jaFUf
	 kf3Z+bxZ8mgdkS3KGnvoONwhLycO/eQIePsPNoUM5q+i4r4IXZBAhvROhrYOut4v1RA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OmmCQGpqRpmKxpwjhFjPh21nDZzv09Mgu8maBt5ZrB0=;
	b=G3TEFQqeBJSPEzdvbaUvSqcfXDi2Scg4Pj6POGKY6Sey8fMDZgm4qBUDIoe8dG+B3HkT
	 bdB9yo7BWgQ0QVEKnTe2nJ3Cg7rVUhJtpSr4ir7AZD9pYGRDjPhIxTLksJzp5jQAyhSA1
	 cAjqXlV7ofxuBQBmkl0CfRQ7jAWYiFwhMnk3sUs8KvWmKnAoVFZ8S6wyppzWVskUe1qx+
	 XTKywpPoD5wDKlNDr+2BexozwYVjdMwbkE6w0YDB7TyqXaRZkV8Coc1RfuAGE1+iwDwSr
	 oO3OKocPQJDe4QczTsQzhz8FTHGGto5pDJJzmTIAXdO+rKETcx9yW/fqj2QbStj/Q0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=aLmH4gdt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797169995;
	bh=OmmCQGpqRpmKxpwjhFjPh21nDZzv09Mgu8maBt5ZrB0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gzDggUaDXti/tYqAhdPXw3Q9HKB/zsZm68mRfU1UT/O9a9HIq0oV9TXSUdmgaVHT+
	 r+HN8015a7wjwv72b/tJ6ZcHonjFShH634Tc6aVkfAXFd5erk48lF2A0Bm7low1kPk
	 919xNcEPW35pEXk2D6LSsUsZsRenNcRK06zX94xFCj9e/Dm8UmhB1TOEAuhU1gl5bq
	 Jlbh4lJ1Ey31N3hq2iS4MUuAVKLkTnpgyHbb5WBcojN0iK6XP5PY3XM3O+uTNUr1uz
	 0p8Pz6y/eDK2yvpD4jpgsHFFnVzhtyno0DXHA8nPpvfpprWimvPPWE5iWUeTZnQuZQ
	 KNCki5IBaTAkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C972940360;
	Sun, 13 Dec 2026 13:53:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C754364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 13:53:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0299140360
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 13:53:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jHTonDsFEw9c for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 13:53:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 22C8D4033B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=aLmH4gdt
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 22C8D4033B
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 13:53:11 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jnPsJ3FqLzMllf;
 Sun, 13 Dec 2026 14:53:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797169988;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OmmCQGpqRpmKxpwjhFjPh21nDZzv09Mgu8maBt5ZrB0=;
 b=aLmH4gdtVufWoUM+ScNWjicmUSMPZCmBJF3KYxCr+UjXjBKmI05T/wBV7BYEiE+0M0Be/Q
 pOJBHhFUODxWKqydQv2feG7QuG6JyY5DXAbg85ZyaY3TzCllxlgLANgSDlt1qtGEBNvyK8
 Qhq4WXJlZdvc8kpzCqZ/blbl9vlClPDrnIqkD/gfajt5HQEGyb7lJB/6ZTSd63RfWaZ+oX
 Y4u/teeW/9AFI2xoq7KIQsENU8WlQZA3E9smqVUbggCn+hjeEgv66GGp7UtjZak6jL//Pa
 cp+sraWYkKIyGSasP5pG1vEOI7Rx3inGqo7ytq5hUiuTwKeeo3ZcmDUKlooDhw==
Message-ID: <6d37fccb-8ec3-423b-8b65-aaa59ab75537@mailbox.org>
Date: Sun, 13 Dec 2026 14:53:06 +0100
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
 <f9fe0cf2-03de-466e-9d06-5a57fcd6f45e@mailbox.org>
 <20261210135753.GZ3176972@bill-the-cat>
 <20261210140645.GA3176972@bill-the-cat>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261210140645.GA3176972@bill-the-cat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: f06849e3c277697d55c
X-MBO-RS-META: nd3hp66uqsmbr6amw57ttgmd9b8x8tet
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

On 12/10/26 3:06 PM, Tom Rini wrote:
> On Thu, Dec 10, 2026 at 07:57:53AM -0600, Tom Rini wrote:
>> On Thu, Dec 10, 2026 at 09:15:44AM +0100, Marek Vasut wrote:
>>> On 12/8/26 9:04 PM, Tom Rini wrote:
>>>> On Tue, Nov 24, 2026 at 12:22:01PM -0600, Tom Rini wrote:
>>>>> On Tue, Nov 24, 2026 at 03:51:32PM +0100, Marek Vasut wrote:
>>>>>> On 11/24/26 3:26 PM, Tom Rini wrote:
>>>>>>> To save even more space, as it is an issue again, disable the expanded
>>>>>>> help text for commands.
>>>>>>>
>>>>>>> Signed-off-by: Tom Rini <trini@konsulko.com>
>>>>>>> ---
>>>>>>>     configs/rcar3_salvator-x_defconfig | 1 +
>>>>>>>     1 file changed, 1 insertion(+)
>>>>>>>
>>>>>>> diff --git a/configs/rcar3_salvator-x_defconfig b/configs/rcar3_salvator-x_defconfig
>>>>>>> index 50bfa1853241..3a51886fcf2b 100644
>>>>>>> --- a/configs/rcar3_salvator-x_defconfig
>>>>>>> +++ b/configs/rcar3_salvator-x_defconfig
>>>>>>> @@ -31,6 +31,7 @@ CONFIG_BOOTCOMMAND="setexpr dloadaddr ${loadaddr} + 0x200000 && setexpr dloadadd
>>>>>>>     CONFIG_DEFAULT_FDT_FILE="r8a77951-salvator-x.dtb"
>>>>>>>     # CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
>>>>>>>     CONFIG_SYS_EEPROM_PAGE_WRITE_DELAY_MS=10
>>>>>>> +# CONFIG_SYS_LONGHELP is not set
>>>>>>>     CONFIG_CMD_DFU=y
>>>>>>>     CONFIG_CMD_MMC=y
>>>>>>>     CONFIG_CMD_PCI=y
>>>>>>
>>>>>> Where did this show up ?
>>>>>
>>>>> When merging the rc3 tag in to the next branch.
>>>>>
>>>>>> I don't want to disable longhelp, that is a really bad user-facing change.
>>>>>
>>>>> I disagree. I'm not sure there's a case where users are relying on
>>>>> longhelp and don't have access to the internet to verify syntax of
>>>>> something. Your DFU patch also resolves the issue, so I'm happy to
>>>>> reject my patch.
>>>>
>>>> So, with trying to merge -rc4 to next, we hit this problem again. Maybe
>>>> lwIP needs to be turned off on this platform?
>>> Why is the S-XS growing so much in such a late rc ?
>>
>> It's an interesting question. It's not growing in main, it's growing
>> when re-synced back to next.
> 
> What did change, a bit later than I would have liked, but was still a
> while ago now, is we brought in updating our lwIP tag, with -rc3. Which
> grew everyone using lwIP due to upstream fixes and so forth.
I assume the S-XS issue is now mitigated by the disabling the SPI NOR, 
so no need to inhibit the longhelp ?
