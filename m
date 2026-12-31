Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C03606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 13:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qeIdIte/;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DVPeWZTc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7EB9A607A0;
	Thu, 31 Dec 2026 13:59:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uZTp9O6fPJMF; Thu, 31 Dec 2026 13:59:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 64FEB60661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798725564;
	b=rWkaGmaiDWlEntEg5qDAJ0/2sMaJJqbKYd6PegXrIHGfiavrO2PNFqdkuQQFXyc+VTf5
	 HB9dFis8GF3eNAaadIGS3j73cVCuwb5xzNFiH0sOPNIKpmfPUKBt4KtVjt2YmCLX7zjc1
	 SDagoyc6KOIQdF08VXhN9TGd50jIygD5/jJZeBnJnhJFfyGD6tSWXVzqUB2hxUV4Cz+v2
	 /hCucjeejbNiYH42S52Fr92BBiEmDaZQCHyTnlQsszoU9O98Tj0TCENTR4jo83ps5lBbu
	 tFusLR7Hlpil6g3wnhiRCtm0D8x/HlBB5sB5k9KRMZ22eXZ9kFe+faB3QY6feo8fwlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798725564;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LlJoOS2CmW84lJ0L2rTjjjZOuUjVCVQlvcsj8hKMr2o=;
	b=AO8Mqf02cLyORea5GzAbFIRbwvMNcm3/pbvoEOuFIwzVcFBcbgOpEXkzJ0eiejVai6uc
	 xYF54Wtc9TrViC50JfYX7ADAMFyZyMSnFc0VEa6dJe6LLLphAXrf2DNRtcYnAW9Vraj1A
	 WoGxOi2ZMUWjuSDNmuDQGWFyTIVI+/82FZuHhnkdz7QsyjwQ9mSc/n7pfRZhkID7N4fBm
	 AxNgiRxljgEE4MSJppNx079JzGqQpni1BQ99pHqtlBUjkYLCAjg2beMbXxtmekY+p/Qp/
	 Bw7krSxh2NUmeZuwRuipI4X6Qyip4O1gQu9AMb1/lh4CHkVyL2NsxozmOrZ12aYBFTw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798725564;
	bh=LlJoOS2CmW84lJ0L2rTjjjZOuUjVCVQlvcsj8hKMr2o=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qeIdIte//RYR4AeAF8tjI2F8/or25XuXURwAoURsO4SPTV0wKWh7rMFfCoaSOYHEP
	 1J8dVSOfEz6udtRNTU5q2TLMZ5kls749G7Pkb7xfuExBMH8nm+My28ubsfL8M0FLBe
	 ILg1W+1GbSdchAG7V6jGiuHksdQFaZmeQxbfW/biYETNDacyqEOZfhyvI2/41XCfT/
	 /kjU/yMWX9xHH5A1WIR/jgda8lg0YpXm/OUeCFn3CgGN9SFjN97qBdYFAmheUeCVPV
	 f5aclM6RdWxJQGELK8oADrf9NmyAN4ctirYAsD3iadrUF4ucvU0RjKSqwGMQbDrT+p
	 UWN8fsOmrVRSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64FEB60661;
	Thu, 31 Dec 2026 13:59:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E654448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 13:59:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4FE8780BF1
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 13:59:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IFdExJHBao5L for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 13:59:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4D07F80BBC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=DVPeWZTc
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4D07F80BBC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 13:59:19 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4k0T844FmszMlC5;
 Thu, 31 Dec 2026 14:59:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798725556;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LlJoOS2CmW84lJ0L2rTjjjZOuUjVCVQlvcsj8hKMr2o=;
 b=DVPeWZTcCGRaNRW0JC2JAheBC5aEkEOUlPvZ0Eb4QLBJl30hZK350UpBDPgNlQVT85PZnq
 RGJvQg4hgZvGtHuUqhUT9iSZp0rTnH84C3YYSIlGKe0wnTYlDhbchdS4u1bIrFChda86Cd
 WamsUymFJ40Iupzv56pui0bOB23TvGK5tGqvyybZ00syuvw2jMfD3wtFUhpTJsAnEW83n8
 91hkWdpK3ciMsUWTGCCJBS8RCRr1PvwMb79taRGqXTDQ4QQU9dxo7G9aa3VJFs3zqxdY2t
 f4G54BRFyjvTKtYoXfA+wWIKC9gx3JDCMEfbrzTU0l6ya0isbKVSx2z9x+uyvw==
Message-ID: <1265c42e-f08f-494e-a601-a3a5898ff740@mailbox.org>
Date: Thu, 31 Dec 2026 14:59:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH 2/3] net: nfs: Remove nfs_send() calls from nfs_pkt_recv()
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd@arm.com
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-2-marek.vasut+renesas@mailbox.org>
 <d4a02543-aaf9-4003-911a-a3bdf7ad0b22@arm.com>
Content-Language: en-US
In-Reply-To: <d4a02543-aaf9-4003-911a-a3bdf7ad0b22@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: 1doc1gngs553qoxp5fw1ggwetkdgg7mp
X-MBO-RS-ID: 21a4d9e76af2bd864bb
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 10:37 AM, Jerome Forissier wrote:
> Hi Marek,

Hello Jerome,

> On Sat, 21 Nov 2026 at 18:01, Marek Vasut wrote:
>> +int nfs_pkt_recv_nosend(uchar *pkt, unsigned int len)
>>   {
>> +	int local_state = nfs_state;
>>   	int rlen;
>>   	int reply;
>>   
>> +	if (nfs_state == STATE_UMOUNT_RETRY_REQ)
>> +		nfs_state = STATE_UMOUNT_REQ;
> 
> This loses the retry state before the packet is validated.

I don't understand, can you please elaborate on this ?

Thank you.
