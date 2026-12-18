Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF467606A33C
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 23:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LH8Iu91s;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cP+ak6MW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CFB441190;
	Fri, 18 Dec 2026 23:32:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DR9kFJsqViso; Fri, 18 Dec 2026 23:32:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 41FDC410E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797636749;
	b=kou3U+CoQ0D/BrUKqyUy3h2rkxpmtCfj+qfOp3OCB6QUEdY3vBN96JSNaObRZPndgdBr
	 o9Q336z2i0Os5jrGI1mPkee4Refqm5ZvjJvXxK+T9eXVekPNP0jKwbah/Va8DlZ8LGaIW
	 46bgpFfFYLTVHCsMaJKFZWm3TVmThfE2EFB1QT5J5W9NI49fdUJu9UafHXc1nO8Ej7nh8
	 /jvbZuT9RFCgWmLaDgjkVVvnmkzBKP0uYMXF2byC7C1sYugG+OILVVZo/xAwsuJkHDvyT
	 fErSMiHK88yhKPotV/xCIiVQKGi5Nm3Ex0czhFpJ75vPfq0oQ6AEPn+keg8Yv7ojF5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797636749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1gqyuA6AiFgRgXVI4vDaXVOUfRtpOEw8NXrayKV8cKg=;
	b=MFNOOYAw0v/rcLRM6b8F8e4g8FOWhDaVwFhPcrCXuohIpksfiiD2+jWw2HxkRZi/+4mo
	 crmxetRXH8I7d+v4CCTO6uCmxcQ6pHqW0cFGO4Z0CnTcwWvM4G5vWNQaHjpXC8ceVY8wv
	 fViWm/HpNS3Xtr1UjbihAijg8myWKx3ZTIWj6JeEOVkQkvawc8rXTHjk7pW1eSVFEiFZP
	 +7xQu8UjbdxCAeaMZBU/sox8lLrmAgjWAXWpJ377f6UQ0CKdjKTdzEALTmGYsjfNHlb/G
	 hlCTG4qfYRNnNLlth27reFHSbm7atLcmKnO6p7DyHGBR9rDJkFyh2nIBqJqn+yubyQA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797636749;
	bh=1gqyuA6AiFgRgXVI4vDaXVOUfRtpOEw8NXrayKV8cKg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LH8Iu91s/FTkoUz+XzdXXwTGXVGYukfvxq0GjSA5fA7mE8NVZryg8m41OJj4AaFYC
	 /bJT9hFRxJ4cD0Yp+yCSdWRIgfVLbmQUGzBwyiMJXJh9UYB7jxMLY9jfYz6wQoCdvt
	 IWkzhJ41cYnv5icTe6fn0/QjF3GLs8nY6zHNuAwvwA0631RiBrmKFOOlhkX2cy671X
	 KIT+/nDQNr59u4FPI66dWni5xvsrZdRDNO0LXNGy65qAtHY2JKQ9B5LtXMFEj0Ns/x
	 JapbS/ahfF74mMoSPMJ3n4XFNH5wVBp+Kes1qTDpAoOniW1b3+xFy0pdu+TO5vkktO
	 o4MfX4yoHCiUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 41FDC410E1;
	Fri, 18 Dec 2026 23:32:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C32A311
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:32:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 40EB1400F8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:32:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4bHA7M-Elt4V for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 23:32:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 02FC540070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::103"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::103; helo=mout-p-103.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=cP+ak6MW
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org
 [IPv6:2001:67c:2050:0:465::103])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 02FC540070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:32:24 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jrkTJ5m53zKmKW;
 Sat, 19 Dec 2026 00:32:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797636740;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1gqyuA6AiFgRgXVI4vDaXVOUfRtpOEw8NXrayKV8cKg=;
 b=cP+ak6MW/DeZdJ1Vw6udO2rHw7bSbufRhFS5mEtJARN2lhmPMY2G9MMmE9wSf+dTQe8Z4p
 YV/yriVe3UBWT7poO/eNg67IJTzzXn/ELOExN28SuXXgmHUjj1BgjBUnq3MF3Lw700HP5f
 Hpv03AzdZqO1Eett0usDkw1VR8J+qXa5NMBHL0Opar24xLmSsaTiKl+mEqaZaO0J6yc8OH
 5gtyGD7aZFcIj0GvDQJISB6VA/yppcN/0e9gczShsiX6orxRYCGW0GNpXA4IAMCL87388n
 eMXHq+7M9yyXQVgGBuOxFyMJgbrAQGIqlqKRZvLyiFE8RvhRowiuWcqslQefaQ==
Message-ID: <d89b4fc1-29a0-4998-84ee-7c74d73b8900@mailbox.org>
Date: Fri, 18 Dec 2026 23:11:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: storage: support USB drives above 2 TiB
To: Shi Liang <dolphine1209@gmail.com>, u-boot@lists.u-boot-project.org
Cc: marek.vasut+usb@mailbox.org, trini@konsulko.com
References: <20261218213713.3818680-1-dolphine1209@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261218213713.3818680-1-dolphine1209@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 8a492b18462338648c8
X-MBO-RS-META: nn5sb67t1rzakxc66rhf6ybted4x1met
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USB_DRIVES,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:37 PM, Shi Liang wrote:
> READ CAPACITY(10), READ(10) and WRITE(10) use a 32-bit LBA. With
> 512-byte logical blocks, these commands cannot address beyond the 2 TiB
> boundary, leaving the upper part of larger USB disks inaccessible.
> 
> When CONFIG_SYS_64BIT_LBA is enabled, use READ CAPACITY(16) and
> READ/WRITE(16) to report and access large disks. Keep the 10-byte
> commands for other builds and preserve the existing capacity-read
> fallback.
> 
> Tested:
> - Built with and without CONFIG_SYS_64BIT_LBA.
> - On QEMU ARM64 with a sparse 2200-GiB USB disk, read LBA
>    0x100000010 and write LBA 0x100000020; verified both by host readback.
> - On QEMU 32-bit ARM without CONFIG_SYS_64BIT_LBA, low-LBA read/write
>    and host readback passed.
> - On QEMU 32-bit ARM with CONFIG_SYS_64BIT_LBA, applied the separate
>    command-parser fix; high-LBA read/write and host readback passed.
> - On a GoFlex Home (ARM/armel) with CONFIG_SYS_64BIT_LBA enabled and the
>    separate parser fix, a read at LBA 0x100000000 reported block 4294967296.
> 
> The capacity-read failure fallback is preserved but was not exercised
> by the QEMU tests.
> 
> Signed-off-by: Shi Liang <dolphine1209@gmail.com>
Can we avoid the ifdeffery ?
