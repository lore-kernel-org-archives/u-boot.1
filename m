Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4873606A32F
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 22:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JnmRjNs5;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=M6m5l7gi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A1F64FA31;
	Wed,  2 Dec 2026 22:30:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TfY6aAm0BVLO; Wed,  2 Dec 2026 22:30:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B4D644F9C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796250605;
	b=HnM3X4nL8klRyk9gZ+l7ZXm1lHa4meVapRAVRe4jlQCU/lv5JvuBGFy8mfDwJ0IcsKFB
	 92H3RRX7n3l9nNoWh/ob9WXwabBDQXFCS5mAHkXssXtQnyB/kIbzNjvAXGqzIVZA99duT
	 r2squX7dLMUZ+kHwJBsBIctrx0pHByKK+F4XAhSr3HmYSJ3nGEK/ANe577MZoMCSqT+65
	 98Yzd2iWAmhxfGGECANdLowVCme3ZJl19i08Lk/rqa25/NNfK0Z9QyJaP1pTu/7XPtYu/
	 hJAQppdwuYrhRc8EDz9LMRHmgZ0FiG6+ffFOsiJjZuc5Mj0+kUzfZ/CQeWErN+l470w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796250605;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=E70tlTxsTYANfJbYHMvdtfKR+IFvChejXM6LsN+BU6Y=;
	b=f5uZLYxjHJSTAdgT1e7DyFQGh8hPSPbFkvaHff/q/O5dWrnW4Gkt8wcpCBB+PJtLhF4Z
	 n99VF0wQJTdnFIp/L/69WJDTBWIGlaGSTYmFdClO3OvC2zH7J6Kfwlb2G4ACrZzfH1rKa
	 AI3JNwemwlKHYRjFaGGD5ZInTxnU5rnLBoVtwNWcFchOXTiBaAvzFiamvFt4Rdls2qjuz
	 qaGXSBp/I3zLmZ0qCJv4ZTyebeEfwv29TtrkgDKFRkDNbcpnDqu+Ke8SQdGuIma7yV24x
	 bIJR8C6VkcGbLMsyCngIyDAFbxkAwEmAa+5Od9wTJ7WDIf39IhZ9BG8aDgFTIO+3dcw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796250605;
	bh=E70tlTxsTYANfJbYHMvdtfKR+IFvChejXM6LsN+BU6Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JnmRjNs5OTd6NCPeLGQzhovVE5dnyMgefEE0Q67Pe2BrthfYJzBwOgJb6xelkX13k
	 ZKO1GBaRFUxP/rF1CT0Zclhpmcq8sm7w0eb96ci3KnYpE8/mb6FV5Cagv8pk7GWc/1
	 Cp/yjF5Hst3qAhAwoYffL6EJigmyOLEZTDUg2oRxUdMSagTsuG6yZ0UdW0d+nHOSu6
	 k/9NlSfLNYbzHCK4bFPfViVa0KXCtcnDmB/JuVCprbpMTbMzzqKi+p9GrL00KHdDNw
	 zyaAAskcobL4huI0pUyfsxumf9wRxKmQ7bkgizoBW+1FJ18zSJqrvYRhIXBq6ylGJ6
	 X/3cAe1RkC5XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4D644F9C6;
	Wed,  2 Dec 2026 22:30:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E3945296
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:30:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C901F6F8F7
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:30:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rqf7vpz850pe for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 22:30:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8285A614AB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::101"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::101; helo=mout-p-101.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=M6m5l7gi
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8285A614AB
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:30:02 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfsrk4ptdz8scv;
 Wed, 02 Dec 2026 23:29:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796250598;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=E70tlTxsTYANfJbYHMvdtfKR+IFvChejXM6LsN+BU6Y=;
 b=M6m5l7giOnrbZcYu7ino/R1b1oKyv2OfHZXgZRxGz36LY+IjHjeCHzC424lwmhtRLClY6S
 ushBUGZGlOq1WeCjniEKN/Ux9Q11ulC/0C5OZvWlSjr3R/kvk9TS/z4nIUMWaalRB7bAUM
 Wkl96mkL7SkqbEGhk5U+KjTswc/tRIC9fAHNjr/svkBqn+axNV2WyJ2a2O11OpUhxF90A7
 Mcv8yyo8rT4sFL1loqqfXbBDkMu8OdbxszN4GeZvhimJGAQwPofR0h+N3jGbvi+N8Z4/PV
 aXXRurLiikMwXwbDfiFvRoHLC1Mp+MjxTenB17cNabWa/yi3o/0NTJQxsZserg==
Message-ID: <60ed2a41-6c93-40de-bca6-1afe9ae5eda8@mailbox.org>
Date: Wed, 2 Dec 2026 23:29:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] net: nfs: Introduce NFSv3 over TCP with LwIP
To: Peter Robinson <pbrobinson@gmail.com>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-3-marek.vasut+renesas@mailbox.org>
 <CALeDE9NtLujYoZr+L8Rg+nN=cP+3MgxrtBc9LGGAY6cqrK_NjA@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CALeDE9NtLujYoZr+L8Rg+nN=cP+3MgxrtBc9LGGAY6cqrK_NjA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: tm86twh9am98m8zw4jxtpzyacid9r5cn
X-MBO-RS-ID: 2ad10a636c1a53c4e93
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:10 PM, Peter Robinson wrote:
> On Sat, 21 Nov 2026 at 17:01, Marek Vasut <marek.vasut+renesas@mailbox.org>
> wrote:
> 
>> Add support for NFS over TCP in addition to NFS over UDP which is
>>
> 
> Dare I ask the question if it makes sense just to consider going straight
> to NFSv4, I think some distros are even removing v3 support these days.

That would be my second step, switching the transport was the simpler 
first step.

>> long being disabled on most distributions. Introduce "nfsservertcp"
>> environment variable which must be set to 1 to select NFS over TCP
>> instead of NFS over UDP to avoid breaking existing users.
>>
> 
> Isn't there a way to test to see if one works and falls back to the other
> variant, like a port check or something? It feels like this should be
> automatic.

mount -t nfs -o proto= is also not automatic, so do we really want to 
make this automatic ?

>> The implementation adds parallel set of functions for handling the
>> TCP streams that are established with the server -- portmap at port
>> 111, NFS and data connection as determined from the portmap. Unlike
>> the UDP, each TCP stream has its own struct nfs_conn_ctx associated
>> with it to track its state.
>>
> 
> Portmap goes away with NFSv4 so that might be simplier?
Please see the first point -- one step at a time.

-- 
Best regards,
Marek Vasut
