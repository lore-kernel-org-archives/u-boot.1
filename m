Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEEB606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 04:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e/D/0Oqg;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=b5wHwsv8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2BB6809D3;
	Tue,  1 Dec 2026 04:13:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YfjrgNbFj8Dl; Tue,  1 Dec 2026 04:13:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 44E1680986
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796098411;
	b=aomp+aTordDQHvH98YFuA/xtrK9RKI31oX5LmeCS996aBfUnaHvhhiXuph+kxAjincCT
	 SnFcUowYedojIu2lZhNNDOo+3iSIRX/CIkYOR76tHZHlC0+bIySn27Q7ujqGkL2+JptIg
	 0gV0xsNtBWr+Du3q3KjazBRti5Wp7/6br7LziwQZbzb+iffBxGA8t/o2Ylx9x8HD16UBr
	 x8pU1yaZzjOOj/HvT+Ff3IXK3LpIrn77iPUD+VIAZmROZdT8Yb+HTKWILP6VecKxt1yGR
	 PaAyy/psV21YjcqaSbknOKZQ7LkpUZjxGl42O1qp51m0Ah36GhKAgbDsPgCQAd9bauw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796098411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TZuR8BT0iWzDWyTR9v00WW0M3VE1VFo5AbVHLjRaf74=;
	b=iYFuhLdXOtP6PzyV5Jpi7/iPXaA4bUArLWbJircp+UOJDDT7q8MZan13erhuy/v3fXql
	 xN4uCslFMO83DhZgvRI+HAXeKbcW4ORTziSM+S+IuGSUbr+3/Lnyj8kikloyhNGV+AOeZ
	 GkNb3+038w7eNAzPXD3CpZE1jTYxzXJdQAs7Qg7/GFPSMp4EBa0XRo3xwL6q7RtqIV3fh
	 ueAjGMO153R4juzXgUFkLnwtxGY6H4zmfVGn11tVxKyYGPp8fyEdMnl5iQNtaMBnslVUM
	 9ztFHzpOKdIPCtcEpqQuxG5PAIAkudASxdvcVlHUX/0MBDJ3c+ng0HAp0el+QRru2mg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796098411;
	bh=TZuR8BT0iWzDWyTR9v00WW0M3VE1VFo5AbVHLjRaf74=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e/D/0OqgFR2jQ0zYaaC/Fu/8qu7rZAEHLCv589w8A8zy9h8zNNB+eq18pdlIzcsX2
	 FLXPXTfWkKxyyaV6z8PQU81hY2GiIDeuqN9txN1VtU6qndsDQGtfkaOzBP0QYKyNgG
	 o9Ihlyps9EEybMqHiW6egTCvz1nqGD4NWawNDJyZBJQunZE02/PCKva2ZPA67m/dn+
	 QjFdEYManKJDdU4ZZEVhwETYZQMxAkf6SuAe6TG8oIVVDO6vt2ZbuWJIEcP6SgIw6f
	 7mZ50El4n9Jp4RHwsCSHG1kWHL27xoNjnTjNpq5s7QkYMPtF2rPi2xEA5dyjCmlral
	 nwc1jX1iRyUCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44E1680986;
	Tue,  1 Dec 2026 04:13:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 39675158
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 04:13:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 16CFC4018D
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 04:13:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5QNsZEl4urVx for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 04:13:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2DB8140024
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=b5wHwsv8
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2DB8140024
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 04:13:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 64A9310A861; Tue, 01 Dec 2026 05:13:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796098401;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=TZuR8BT0iWzDWyTR9v00WW0M3VE1VFo5AbVHLjRaf74=;
 b=b5wHwsv85ITLa6mR1mocQyraL3z24vOCU+iGavpBd+lTYfxBCdegBc8IQXBcrs/d3xBX/8
 gyRtL9Nk99znmTUREqgsh1GOENCoeHLmDQM/ga2WVq6YmYlLOPeMURWEtHZc2qxSSE5MdZ
 ohXoUKtseGPh55Mo0nOyXDDyU9g98PtK2k93YBjzpAtrnUcx0MqmrgYvTRx3uN2t8GSXZT
 +mrWReZnmYcBjxDen0NPsQhv8RPIqyoSj8BHkC/XvnMIHzuSNhaP8KZhgEzNk0qg3A0Iz0
 n+aBI2/gzN+x6wNkwL/wEoYaFRLrsxqUXAgWM8gxcyL4aB0hpv5hpyXQSZN37w==
Message-ID: <9401e116-7d93-6f50-a6dd-acff5e0b12c7@nabladev.com>
Date: Tue, 1 Dec 2026 05:13:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH] powerpc: mpc8xx: remove unused I2C DPRAM definitions
Content-Language: en-US
To: Jaeyeong Lee <lee@jaeyeong.cc>, u-boot@lists.u-boot-project.org
Cc: Bradley Morgan <bradley.morgan@linux.dev>, Tom Rini <trini@konsulko.com>, 
 Christophe Leroy <chleroy@kernel.org>
References: <179585333468.377168.5944554103549100837@jaeyeong.cc>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <179585333468.377168.5944554103549100837@jaeyeong.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Jaeyeong,

On 28.11.26 09:08, Jaeyeong Lee wrote:
> CPM_I2C_BASE lost its last user when the MPC8xx I2C driver was removed.
> 
> BD_IIC_START has had no users since the MBX boards were removed.
> 
> Remove both stale DPRAM definitions.
> 
> Suggested-by: Christophe Leroy <chleroy@kernel.org>
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
> ---
>   arch/powerpc/include/asm/cpm_8xx.h | 3 ---
>   1 file changed, 3 deletions(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
