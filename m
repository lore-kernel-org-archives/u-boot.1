Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E896E606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 13:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k8J3LifY;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZMzJaWhP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 839CC80BB5;
	Thu, 31 Dec 2026 13:59:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lNsI5t5_eLxA; Thu, 31 Dec 2026 13:59:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D3FF180BA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798725558;
	b=WVn/cPJFu2Q12dyQe2nqQf0SBrboaWAxQlHeMLduqFckwc5Kk20uL4dxIkAig8myPaUY
	 m1AeWulU0wiby8PAo1y/ZgSMvyHT8OESvhnU9+uxvQdEMOyUCNhlw/wa35zB40mSyHeOe
	 co1SNvxRjWyIPUlsctWSiGZutCZUF2VPMy4a4QHgbW52U1USzVmj1RoWcwI8860AfoK07
	 Y9CCny5mIiYa0lp2UqIk6UZjjLbU1m7suhq1ZEvzbE9IFYM/GRT36ulj2Fe5aO/0+GV2q
	 +kvxw9r/ccASwMdLCvqDKQ/UyI2/t3BHvM5zhjUPLpiwSt7BXuF8lw5UlmH8pGTP4dA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798725558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=invRGdUCbZ7IajRbp/GXFZBzjiVRrzyy7daHxZQtDqk=;
	b=ibakxB6fAul9rtPqearZLhLPYnv+Zi+l9pH2gh2/dXs3WaeCA7yj67/htPF/lnOV8pIK
	 FpgRMVE3+xNn6lM9yHBP6I+6LmkY+73a3/sRj4PYA3CvY4aZbTlp8KmFK6mV40iv4W/BW
	 A5zIRdyrbTG1i8TwXbxnZH45CavVo5nKGvxmF34Li9qD1K9bri9TzJwFmpVzxxzO4rJJN
	 Sw/Z1Y4OCDylfVwF7K+j180pN7QvuUuB0/UpSjnB3zoJa4MjHXQhaZuah7JJKb5A5iLwo
	 O0NRKWirhM4hbbFFc5bf7sj2/5rC4hLvpsWO++EeLsNm0nIJ9AmOO5pOtfFJvfYeY7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798725558;
	bh=invRGdUCbZ7IajRbp/GXFZBzjiVRrzyy7daHxZQtDqk=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k8J3LifYoFdDGSTsy/cS7lHKiipDY6wsWBkBuUxLa4AxnpC5by2JD7b5IW6STETZH
	 FJUgHk5UseKs64eKkNk7/2kzsBCDvq2gstZ/rfCPuDqPMVp24x8NuBmmSPg6KT7SYG
	 Zkr4nsyn2jQf+CYb9GnAdcFlMjkp+Ffl7meK4nn4KJCMxR+jiV1pwzshZYJHeMrQHn
	 jynKXWWKvqzkSLE/p+UeXJz/Nr0GrULS46nc/2tNqPrcX4lK4cqWSiaTVU0NDo3eFk
	 uSiUARg2BdHQ04c4LtlbGLfPdbRWoUfGDCa6dleUO8kEAPn/VA679LGKPLiurj5vHk
	 PLYqBQxmTN/kA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3FF180BA8;
	Thu, 31 Dec 2026 13:59:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C750E448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 13:59:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AD010405A4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 13:59:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VZxx-KpMXiLY for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 13:59:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6555D40583
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.172;
 helo=mout-p-202.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=ZMzJaWhP
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6555D40583
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 13:59:15 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4k0T7z5XY2zMlfQ;
 Thu, 31 Dec 2026 14:59:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798725551;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=invRGdUCbZ7IajRbp/GXFZBzjiVRrzyy7daHxZQtDqk=;
 b=ZMzJaWhPakGUyY+Ib4OfrwHeWnfKNFRbRJDsPeKxRm9zBLufHVHVP36MuEkTnykQOZHRJ8
 Cmh4/59KHAbYoY/FfbV8cuM7qSUBlsOjNGobHCH6OxAyoTuMYlTyPb/Gki2yiFOM7MVQBM
 Gwo02qMq1FZklu1KnNmolREfbtP9YsP3eClBRbTsXhmnXxeZjRoacT1wgFiCodsJHhsLXi
 Cnw0MofWhVDdzi+C11m1XrwlVW2qVqutQQjiK4S/pCTpmhF1D6zyiqCteIJlCjF90sQoKW
 PozeS7eZic+6EWL8Lti3RdcIxrcrrfFJhbk643vibVO1gHdsdkoksDdbQuQ+4w==
Message-ID: <3fd6612e-e7e2-41ef-a59b-93312f93a02e@mailbox.org>
Date: Thu, 31 Dec 2026 14:59:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH 1/3] net: nfs: Reorder nfs_pkt_recv()
To: Jerome Forissier <jerome.forissier@arm.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd <nd@arm.com>
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <0240f723-1a24-4bf6-b85c-b1f31941d3bc@mailbox.org>
 <b6df3536-8f7b-452d-ad6e-469d9a3b1391@arm.com>
Content-Language: en-US
In-Reply-To: <b6df3536-8f7b-452d-ad6e-469d9a3b1391@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 9968f7ede9136d01061
X-MBO-RS-META: nspb1yau5r8cw1igxgx4gu7eimdmtwck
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

On 12/31/26 10:34 AM, Jerome Forissier wrote:

Hello Jerome,

> On 30/12/2026 18:40, Marek Vasut wrote:
>> On 11/21/26 6:01 PM, Marek Vasut wrote:
>>> Slightly change the formatting of nfs_pkt_recv() in preparation
>>> for removal of nfs_send() call from this function. No functional
>>> change.
>> Hello Jerome,
>>
>> is there anything I should address regarding this series ?
>>
>> Thank you.
> 
> Sorry for the delay. I have now reviewed the series and will send
> my comments as replies to the original patches shortly.

No worries, I am mostly catching up on backlog.

Thank you.
