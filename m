Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F17D606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 13:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JxGkvtvq;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=jrGoVUUD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A077E60A69;
	Thu, 10 Dec 2026 13:00:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tzafd9xKxCwo; Thu, 10 Dec 2026 13:00:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 69E55608BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796907617;
	b=TYFTbjeFOyLxgAZJmMxB1MMq6XDYcekL+Q7wMm+DzEK1xKJ0S/bfpGz7hG9QAq66LnuC
	 bl8T3BaeOc1AU42VaV1vexIknS4m5YMXLszQEW/xzpkj/D72+1p/vGs+HK5g25UWtRPrw
	 rOKcuOcUMx/LHVQmgp9wMGCMeXFbdWmqRTIrNuqmS8Qplm5MBkY4BmgRM1aafL8T2edpy
	 sXXSIS+sq5Gxo2R5yG2GiJZZHHC/qNqiWypL0AXwM66HYyy5ZsyLrAOpHe3P8HEbj0DT0
	 O+j6dN0Zu5qJ1XVq+GlV8iunns0CLQ4+xSgdPyhjqcv7cC7raFlktLy96GZ7PFqJ15Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796907617;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=i6mpAgUfyUfHiMgTBok3+IFJWiZe22srtn+lkFIQXMA=;
	b=bLINc3SqScTuXmnxo1BKpVPzJtjhnOdXAwAUw6JvrVe6nDRmPmJCZ8tk4yOSIxojv6lc
	 ToebqgTqV3yg6M6kgkwi/yWY2BL1ta8kNJV/F3muIk8HjOQ+bAQiO6g+SbapgOnbaG59l
	 rlGcGlNh2XsBvj+d5VsNGvMPqNN41dram/t1J0dmoK8kSPkPPi9lBomPIhvLP+ih/iZYy
	 9AljPltkLGQcxH96i65aA+9rKnhXN89viAwSy59NUER8gMs/+dmwFQIuugAx7cTHx+i+7
	 A7AbhFjz0aiYCtnCaVSOzuUiAHHhlJXAFtaf/thswAUi+dkot7M4E80QlA08oY234XQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796907617;
	bh=i6mpAgUfyUfHiMgTBok3+IFJWiZe22srtn+lkFIQXMA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JxGkvtvqVoHQW9aF4LcldwXp3ywnI/tJo1HNEkU1jf18fQUAC/T56VEQu0j7da33U
	 a8Vg8IExcU9W+5L0RgaXmM7ZNnFKiFETPCt62vNSTHnp2qNa1K6TjvXwmK7nXmEJkh
	 iygrd1RGhXFrzwafitpQBmtThhAWbCxTIRkrZZpIhYFacaeQTjbA+S+mIT3y3guERR
	 9kYbZPLLuHW2fqBeLwMF4gFPBlywfm7k25GoQmJu5G0Jzrud8xTpLeNogUZM4jQOKY
	 xJ+Tg2QEp6UE2GLCMbSv3AuJyhi3MebHcKfx4zcSTc63UHXBia4yIoCZqGJCm4aXgm
	 GDkXFQLtBthPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69E55608BF;
	Thu, 10 Dec 2026 13:00:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8678E372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:00:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 83DC98201E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:00:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U2huTBFoCi-r for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 13:00:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 855E18201B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=max.merchel@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=jrGoVUUD
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 855E18201B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:Content-Type:
 In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
 :Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
 bh=i6mpAgUfyUfHiMgTBok3+IFJWiZe22srtn+lkFIQXMA=; b=jrGoVUUDlpygDiKlmP/RXEyQ90
 xvoXR+suG6rzEBKb0F7TB21U0bDxTME7EBxH5bbWhQWg6TLRqKqTBF7PhwKov90kLlXAS45qgZKEZ
 TCVkZrsatm9+nYf4pmk8sGipjXYl6reIJa/e5+G4fXQtLr/SqXCSuKGXKitPbweKtwDp6jk38sbcd
 VyN6j4zd9wCTo0yFYVraR2QLgMFydPm8pDU9X9WoYxcyUiNh1koynCAPMdG4KbcQ63ZMb/k17RmfI
 VLek2v9fkk/ytvdRMe0sfMZC8SFyRyrNAkYxhOd7R5bFNLww4XtJUmcweh8HadFqNAJAF49UB9X2D
 ZgsR+7Dw==;
Received: from sslproxy05.your-server.de ([78.46.172.2])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <max.merchel@ew.tq-group.com>)
 id 1xbdko-000HOS-2T; Thu, 10 Dec 2026 14:00:09 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy05.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <max.merchel@ew.tq-group.com>)
 id 1xbdkn-000Pch-38; Thu, 10 Dec 2026 14:00:09 +0100
Message-ID: <115f79d4-7e83-470c-baee-ff7fb8e51b55@ew.tq-group.com>
Date: Thu, 10 Dec 2026 14:00:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] tqma6: add uuu config
To: u-boot@lists.u-boot-project.org, u-boot@ew.tq-group.com
Cc: Tom Rini <trini@konsulko.com>, Paul Gerber <Paul.Gerber@tq-group.com>,
 Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Alexander Feilke <alexander.feilke@ew.tq-group.com>
References: <20261210-tqma6-uuu-v1-0-6b6d2fa2a91d@ew.tq-group.com>
Content-Language: en-US
From: Max Merchel <max.merchel@ew.tq-group.com>
In-Reply-To: <20261210-tqma6-uuu-v1-0-6b6d2fa2a91d@ew.tq-group.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.7/28207/Thu Dec 10 07:26:00 2026)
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 08:28, Max Merchel wrote:
> This series adds UUU support and convert the old README to RST format
>
I fix an problem and send the V2.

https://lists.u-boot-project.org/pipermail/u-boot/2026-December/643774.html

-- 
Best regards,
Max

TQ-Systems GmbH | Mühlstraße 2, Gut Delling | 82229 Seefeld, Germany
Amtsgericht München, HRB 105018
Geschäftsführer: Detlef Schneider, Rüdiger Stahl, Stefan Schneider
http://www.tq-group.com/

