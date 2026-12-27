Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55E6606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 02:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fPRcJVdB;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ixcG0+9F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D21D80859;
	Mon, 28 Dec 2026 02:50:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Qym4D4enXsK; Mon, 28 Dec 2026 02:50:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B340080741
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798426230;
	b=OvYzePvh+bjcg2i4qJH/FFkkW1OnOMZ0NCKXxhqhEy6O5f8gKxG/ykxGN4JChLsxsl7l
	 wGcKeYROKUx+MIV6UAKmgH4tBTVlTxaOGj+XbxqQU7mns3NyJbxvWe4wzfLnijKjDED/8
	 HPX3ipqq+XEfFs1t3mpCcZqX7izRaKrWk6oLX2bWRh+3e55GrH+VKt8hOoAdKag04CTRY
	 MgYRYYG+6KwnA5QLS17693AzkpQ9YedVm3Gl3zyguJtOUHIdRmXm1FbW+m8+2wL3M8DzT
	 KMlOlMx57/BG7ioh1La6Cra2OdRGvkm+v3BRwLBmujEwxGatYLyoZBHOBTcGeJq4V7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798426230;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eYkKSSs0xr+143MGydWrRn3vau6HkwHoAVfGUlO0FI0=;
	b=BzbkGYWMlq92b8gCvVWMXC2qRJu9FUxlVMF+5+7eDMmDfQ+ZoUPdNftHmjOgFWsN5vAw
	 PWKisp5gBXujP0TK/wvk3X7ILXWe/nKdlO1pSF3VD9Jl0i31OaBKZHufy9FKFQjKQ2miv
	 L57BTV3IwsV8mruiehgh09zWXi/6KcOvEIKS1chyxlEDxmEIp8/39P/4Ekrc0fvaF+8cH
	 jRlunmULjA7e8JWSiDZwTLAFeV8R6ga9ECQ+wEQFFlOlf9nJ0HfPf94B2jw6rypO9vAWj
	 MJ2Tz3u8b0RQGp49fbC32aX8eIT7BR1AkjAAPiQomXN6mo69xvZ4B3LlPem+rbi+7Jg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798426230;
	bh=eYkKSSs0xr+143MGydWrRn3vau6HkwHoAVfGUlO0FI0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fPRcJVdBgal3Rln++ofoBJ1DWHzxT1D4ZgrgVa1SErw/TZX14y/43A3oPV/PeVT4z
	 UfblY4R06sPUImjjCTzXzun95yqWuxg7iZrT7wFtr40P9E1uTXGE9y6cokpjUIUslX
	 GM0fRUkA5rN6UOwIBFEly8zmDXVQRd9Yo5p6vi0voAXlW0GeYfj2Aek6zE4f4vn8Ju
	 TP3ve7fy+UmfO2dvJO+FvWDjKtDyZ1eDKkKAvtVqNy3Ko/YcoVqIhMk0OMNQVIX+BL
	 9LGEwywZ9kh5UUI3lPsOCtPKeDCn1d2sObZ8TIJWTQyyd0lLHbA1EODAyi8KgzpIiT
	 X7+h9ScC/XkPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B340080741;
	Mon, 28 Dec 2026 02:50:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2445843
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 02:50:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 15B516060B
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 02:50:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OX6YtEz1PV0x for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 02:50:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 950FB605F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=ixcG0+9F
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 950FB605F8
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 02:50:27 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jyLRg6THMzKnTf;
 Mon, 28 Dec 2026 03:50:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798426223;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=eYkKSSs0xr+143MGydWrRn3vau6HkwHoAVfGUlO0FI0=;
 b=ixcG0+9F78qoATE7Ux7SUs5vqvcLIZ7SUocXQzoSnrpcmPgdUU3W7Iy9iy+Fehzg00mi7e
 e39C0DGLSqQ19suUkbljY3PVXmjT1aFNPg3UG7xn9zckWkyYDaF/R8sXDH7vVNY/WbJolW
 VtTGMzagn/1lGFEXWWYOaA/r1VUDgV0wH3Nav5+LRNNR8wJCW3Sp3Z6zOH3Fj5ygLiBsJE
 NZ/4chz1OMXxqxmr6LmSF/4hAJ2zgEFRGuaTrQiwYZI3Kr0+MBpaU3wpHUcivyZ0CTz0tq
 0x3725n5HMhHN7rNg+YP31EXfqPmQrBhg9QBJpYxJFE9t/jeRKpQh9Z4bxMrxg==
Message-ID: <5b901762-a96a-43d5-8dbd-9a934fbb3825@mailbox.org>
Date: Sun, 27 Dec 2026 19:17:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: xhci: Fix USB 2 root port disable
To: Flaviu Tamas <me@flaviutamas.com>
Cc: u-boot@lists.u-boot-project.org, Bin Meng <bmeng.cn@gmail.com>,
 Tom Rini <trini@konsulko.com>
References: <20261220-b4-xhci-usb2-disable-v1-1-269887b5647f@flaviutamas.com>
 <aae5801c-bb19-4a7d-bf95-58a9cd362d46@mailbox.org>
 <CAKCn7JGvWjf10VcRLea-fWpL=OcYEE=RvxTDd4J+Q3tQBL1RLw@mail.gmail.com>
 <82e9595a-13e5-44d1-a8de-8cf495be88bb@mailbox.org>
 <CAKCn7JGtSYkMD+1d0TozWgvHzjG0ALgnUBmekjy90xeKE4Mcnw@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CAKCn7JGtSYkMD+1d0TozWgvHzjG0ALgnUBmekjy90xeKE4Mcnw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: f15e22f3cbba78589a4
X-MBO-RS-META: edozoz4n4sbso8u6ht3hoymnxwiopi4h
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/27/26 6:15 PM, Flaviu Tamas wrote:
>>   And is there a Linux kernel commit which implemented this ?
> 
> The original implementation, 6219c047d3fe
> 
> The u-boot xhci code is structured very differently from the Linux
> xhci code. It seems very plausible to me like this was just human
> error in porting.
> 
> The USB 3 carve out came from 6dd0a3a7e079 about a year later.

Can you please add such a xhci_disable_port() wrapper for this PE bit 
manipulation in V2 ? Also, please include the details above in the 
commit message, they are helpful. Thank you !
