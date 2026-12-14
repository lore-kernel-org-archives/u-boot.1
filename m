Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD96606A31F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=plceSrXP;
	dkim=pass header.d=weathered-steel.dev header.i=@weathered-steel.dev header.a=ed25519-sha256 header.s=v1-ed25519-20261118 header.b=DvnH57iQ;
	dkim=pass (2048-bit key, unprotected) header.d=weathered-steel.dev header.i=@weathered-steel.dev header.a=rsa-sha256 header.s=v1-rsa-20261118 header.b=fJ2bf3Cj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8ED1880F20;
	Mon, 14 Dec 2026 22:24:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K1kXtvabFgDL; Mon, 14 Dec 2026 22:24:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 02CA280E9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287054;
	b=jGsOUfbtE/OCiZM+TA31d8OU5Axs+My+mMsTI4rr9/4uf+c2zQvNyOmu314k1qonbM81
	 bX5iBPPjAnK7xi8A4itNKOgRHKNo6p9y3RRPuMNLI7AA58HS+qxBO2RVtuxyArUxyXZyn
	 gu6URp2TzubcpcgU/uMfSQDmljlSWo1I8KU+MfkVPxCq35su+OJRtYEj/6KXsp+Mn5IVy
	 4ZBLlQ1QRkkgMh8MQsZfO0kY8iBdjSSfL1sb+mEIO0iITwxq9Ho8DdnyTqt/OawX2Bs58
	 6RLn0iHr5L4hLt76IrSAIa/czNwB1jwGAOR9l2lzBtvnnO4XjsjLLbHoZLO09XaLhnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2OWyxI23ReEyOxOg5fYkJZq5AeF3V4lzZQ9aNVwSsFo=;
	b=pN/A4szNwzULLmjupfMAIG9KdUoUIiJitSHdIzC3mXHb9yeWw597+PxWZpibn4Xd+bkk
	 ls4NL4x38oba7ejyIbP2BbVz//7dPGZwG8m3NwyvlN1pnmOr0Knt/+FIi/hdMbRKCieZa
	 jHdtdBWdUvYXqv+xgEP8YWN0vpjWbAskdC5UKpERFyvKPqr03PmZaXBR6g9U9f6626+Hy
	 oYyofSA6nAloNczMOFHf6E4aUejSvEgayzIA4HVyVDPVmH6OaGtgSZviHm79j8Nk0yMuV
	 8U4I/LuGcfCo5XyDZQjNRH53ibx385gvqUTLbCvcnd1U3i3Wr2dgC43/GJcqSLjKizA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287054;
	bh=2OWyxI23ReEyOxOg5fYkJZq5AeF3V4lzZQ9aNVwSsFo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=plceSrXPV5ByZtfFokIDck4taG5pMFi2jP2Xsbw1U9G+dA7g1jBbXMlpyyfHc+CF4
	 szh3GSyDcIXQDYeOnw1gQghAvnDl8FJU3sZbcRLgbeh3SJgnIg+O1vt/Mhwg5xIJby
	 2NCLR1qnMS2B9SpFFOPL6BzNQvykL8O4Ncw8aY+Qk+5sDlvKV+yCuUon7d2Fpr+WV5
	 3yXRbI9nhiWj5T54Xl3wFhWMhQ83LCbBixgIa37+u5z3fK1afWok2PJR5MaV7PTP5V
	 fCG8VS5BDVXzZX7hRPLv79cM+eNQrSqZis0GmNi5jeIG09TUKrTYlLX1ILvszui1Qf
	 wRXN0tQGx4ZoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02CA280E9C;
	Mon, 14 Dec 2026 22:24:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CD7D5D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:53:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BFF58606EE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:53:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6oYCTc91p48h for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 19:53:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 96D64605F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=2.31.83.40
X-Greylist: delayed 123 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 14 Dec 2026 19:53:21 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=weathered-steel.dev
Authentication-Results: smtp3.osuosl.org;
 dkim=pass header.d=weathered-steel.dev header.i=@weathered-steel.dev
 header.a=ed25519-sha256 header.s=v1-ed25519-20261118 header.b=DvnH57iQ; 
 dkim=pass (2048-bit key,
 unprotected) header.d=weathered-steel.dev header.i=@weathered-steel.dev
 header.a=rsa-sha256 header.s=v1-rsa-20261118 header.b=fJ2bf3Cj
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2.31.83.40;
 helo=email.weathered-steel.dev; envelope-from=elle@weathered-steel.dev;
 receiver=<UNKNOWN> 
Received: from email.weathered-steel.dev (email.weathered-steel.dev
 [2.31.83.40]) by smtp3.osuosl.org (Postfix) with ESMTPS id 96D64605F3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 19:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261118;
 d=weathered-steel.dev; c=relaxed/relaxed; r=y; 
 h=From:To:Subject:Date:Message-ID; t=1797277874; bh=2OWyxI23ReEyOxOg5fYkJZq
 5AeF3V4lzZQ9aNVwSsFo=; b=DvnH57iQ6Vbf9ARUdqzmQNT4No62wydKfilsC8ipBJVAIb9skK
 pp3itDRqatqK/ekrOt6q0FcodOZGwEtlUGCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261118; d=weathered-steel.dev;
 c=relaxed/relaxed; r=y; 
 h=From:To:Subject:Date:Message-ID; t=1797277874; bh=2OWyxI23ReEyOxOg5fYkJZq
 5AeF3V4lzZQ9aNVwSsFo=; b=fJ2bf3CjzCo0LyB85k6e3JVfM2zPV/h8MzD3sX9fGWZt0yTG9g
 qqPqo/mNeF6ySOhP5U2HfiIDWwwRAoyjdxNPkVHyvV3Z+YvrP73leRMyLZqHm8DIuHexjTHy6qA
 3REhyALcSyIh915ioTDkg++fLnL8gm75v1DtZl60JqQHODQTlsvEH5HJEBoFDLUo30BTGYVkxRN
 OZhk30R+hbvILj0jDMbVyGjJSCojWOkZSvzSXu5gPaYMUk8V0mA6gRHvP+SXsH5B+nzeVNu2F/Y
 wJb2J+k90ZOSaZuahI+r84AbRVr1YI8aXnHz5ylxdDn91JE/6kx7xwtd3ol3RCA5grw==;
Message-ID: <0b1d611b-5c8a-46cb-a177-ad40c1b8ebd5@weathered-steel.dev>
Date: Mon, 14 Dec 2026 19:51:46 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rsa: define OPENSSL_ENGINE_STUBS
To: Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
References: <20261214-openssl-engine-stubs-v1-1-9592484ebf1d@weathered-steel.dev>
 <8e5b98a4-0f13-4b98-b301-56b7509f01b6@cherry.de>
Content-Language: en-US
From: Elle Rhumsaa <elle@weathered-steel.dev>
In-Reply-To: <8e5b98a4-0f13-4b98-b301-56b7509f01b6@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 22:24:02 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 09:41, Quentin Schulz wrote:
> Hi Elle,

Hi Quentin,

>
> On 12/14/26 5:38 AM, Elle Rhumsaa via B4 Relay wrote:
>> [You don't often get email from 
>> devnull+elle.weathered-steel.dev@kernel.org. Learn why this is 
>> important at https://aka.ms/LearnAboutSenderIdentification ]
>>
>> From: Elle Rhumsaa <elle@weathered-steel.dev>
>>
>> Defines the `OPENSSL_ENGINE_STUBS` macro to provide stubs for the
>> deprecated OpenSSL Engine APIs.
>>
>
> This constant only exists on OpenSSL 4.x, which doesn't support 
> engines. The proper fix is to remove engine support where it's not 
> supported. Can you give 
> https://lore.kernel.org/u-boot/20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de 
> a try instead please? And report if it doesn't work for you.
>

Thank you for the patch link, it's a much more thorough change set to 
address the issue I was running into. I'll pull in those patches, and 
try it out.

Feel free to ignore my changes here.

> Cheers,
> Quentin

All the best,
Elle

