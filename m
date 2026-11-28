Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54A1606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 00:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z4Qqkiap;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=JWbZH/pp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6AEDD4052A;
	Sun, 29 Nov 2026 00:20:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id itJuZEjHsBp6; Sun, 29 Nov 2026 00:20:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6D58D404F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795911622;
	b=tRetDRsCZZYStj5RvSzwT6gm6gTks/c5sNecbzWzm1qr7AoaQHB2rTS0RQmJhw6c7KeV
	 Ruu0H5QnFqt0h97e6Ax+ZyZS1F2vH0v9uGjVQCs6yNQzm6tAkQ+Zim8fCKYqZMsbeUnSX
	 saVDqhaO3sFftD/W99bOJpGOk9vwrQbB+SaDFJwHfqTnxKDAQVXAVICaYLKAkNbYGlWDR
	 Esd/L5rUmkzzeM3Fvkwwh86eA2NDN0Ii2/+GagWN/B6/kwsxSf5LEJTpCoavZgRw+tUrd
	 Tfm/VVFPu2zo2p9hs8dSHr4EP74spmDmxUhErMoRy1vO97ojqQS4RU74E/zuUlX2njA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795911622;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OLT0Xk2HdCOvbca7RAs27mXubAT3D08/CG/JZy7k4EM=;
	b=SNt26o6r/pVZcaoIHlMb3x0iHeVimRdO8AYtXrSRz9432l1c1NLDYzSgWUvqu9JnxSDv
	 mRtpNtst/xG9T0ql13MnX4ZBeZSbggQy6V3zaYTZJdWSRHs9nh5BrhbWY21UFgxwJ0pWu
	 XAfDHyEVl47gmOCL+quaDURtQcwfXISZGjtmwqvajho27HPIZ9JilZyPQa3mAV161thoq
	 oa6bXgBd9Eh8o3r8cvNDzy1zLGJdEzG76Nj697tCxvRzyu1CxgCYADz1z/ayuHwFA8aQg
	 YgiRXffXOUUYtwBqRuxxcPTq5O2ifqudM/UO3hYU6+6AeOiSqQ76x/YXfa0HoQg/ZAQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795911622;
	bh=OLT0Xk2HdCOvbca7RAs27mXubAT3D08/CG/JZy7k4EM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z4QqkiapcgmBqBPSDb701zi2P3HPB3VCkAS+u3usgPyvlnQBi6m83nnzLXBeF5etr
	 k1VG/0kNHflywBUSBi8mdxPlcvQonYBO78bz36k3i22hY8h24o/97YsIBof7gw8r3j
	 MJP4OTAQzU+IAeaDNt0xipRQMgMOwdBExhX43qhRSnQ6S8swcgSOCPrOADu1NH5fTB
	 6XaQfHZGxu6r05mVIjTepjlr6d3LCMadMI6chWH8PmrVvZAtdwQgetSKE8utXqIBFw
	 ITqbu8Z9N+qR58DEQfAwe+oJ6uUKB5wWH19Agwo757i/abNW0YdznpNlLz089uOd7w
	 AAk6zKg8aXsyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D58D404F2;
	Sun, 29 Nov 2026 00:20:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 86B8049D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 00:20:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 75B7D4009B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 00:20:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xJ3fAh3VWSS4 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 00:20:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 352144005B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=JWbZH/pp
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 352144005B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 00:20:18 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jcSTr0CvKz8vSH;
 Sun, 29 Nov 2026 01:20:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1795911616;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OLT0Xk2HdCOvbca7RAs27mXubAT3D08/CG/JZy7k4EM=;
 b=JWbZH/pp8AbXPPHH0ea1j75gpbcwm9hge7LdQrb45etSUxqiLOdqlQtm0++mml2RfHjuUV
 PbxX2jN1nUY419oAEZTWGEfJOfoWz6nbfd+Uv6d64tMoQqPZq2W+NNMIKxT4iZSqu0rPxX
 RZi6KTay5OLm3pvsyj0hgxUHvKSAM/7jTltHUTB5hOee7DxVp94ITp3WXppTnrgzAROHHx
 NW72m6hPHI9vLH/BUs3emIAZi/Q0XyDrcsE2HOC/QDY1abETkChzT/8zVieneUbYEPSdqr
 AgGoAKrrnBFwMSvzNH8CwCiWEm0SAVkXiqEl5cXvf9XHrIWSWxy9mUupjU096g==
Message-ID: <8bc27084-3758-4f06-9d26-6379b5835947@mailbox.org>
Date: Sat, 28 Nov 2026 10:44:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] usb: onboard-hub: update supported hubs on stm32
 boards
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>
References: <20261124-usb-onboard-hub-v2-0-ec527e27994a@foss.st.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261124-usb-onboard-hub-v2-0-ec527e27994a@foss.st.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: b0c3b6c7237dc293698
X-MBO-RS-META: ej9gkpoat85eins4d61cpmug3ch5aakd
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/24/26 10:10 AM, Fabrice Gasnier wrote:
> STM32MP1/STM32MP2 boards use Microchip USB2514 HUB or USB2422 HUB.
> The USB2514 HUB can take two supplies. The USB2422 isn't yet supported,
> so add support for it.
> 
> Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Applied both to usb/main, thanks !
