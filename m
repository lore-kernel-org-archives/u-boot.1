Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE12606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 05:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=t6z8FmYI;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=FmEnjRYP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5451440568;
	Mon, 30 Nov 2026 05:20:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2oLLMBhsMh1h; Mon, 30 Nov 2026 05:20:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F0AF84054C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796016012;
	b=ejS7kLq2IEfe08WEjPh178mgi3YUljGjh0xYnwGZEL9ApADA+h2X4ubVujYffdqJ93cQ
	 7EwFnoOYcE+rbvUpjTlU2lPfIBTh5WDHYiL7kPf+H9OlX2o2E0Y1WFcscQZek9NSVkkv4
	 e1xPVcsX/6hocQ2f28eSQ7QbXNrGozGVDKp44mYU9IAs0H77wqX/5AZmjWiVTef9o2/qS
	 GujfnHR0ARtxWPZJp6XURW2DLROEYWQa/F3XgmJco1y0FERoJ8xqJUt1L1qU7Tu3eP+SZ
	 jqfD9zfk0YSoOGDnWrd+WCGw5Brdt/at2P039pS77JZXsGBEXlLwdwaXdIyPOGJB4EQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796016012;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GqOiWJvnZNqGH7fhWd2N96zgbfvVySRAwztyy1D57oU=;
	b=d7IPoP2pJZcCK2r6tTodLMej9kDLhSKlT5j9qMRPdcgbQKHhKZzXJvNOhy95Z4cwUWge
	 n+QnIzJMpNULnBBg1qQpOWOJKfck4UrfJSbvkYZuOZQygNiPI0hmbbP1dZaHharM9wmfr
	 fSRWDHQ90qoxhs8pJ08treEXAEH8bYfZIZay1nS54Z2UyARqEbE27HVF8YKimuNIO8zpC
	 XGqciFFkGcOSHxonK3HWMFLnb9ifoIJXGtQsnZMcf2BUMoN37jDXmLCqiO4MvU0pTznPZ
	 rvHMkpzIgRuY+sBfkd0Cd3PaTg/9sJNeHPL0CW77/jqLlLkmeoHmaJNdTPEX5QZK5Lg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796016012;
	bh=GqOiWJvnZNqGH7fhWd2N96zgbfvVySRAwztyy1D57oU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=t6z8FmYINT/odDBxN3YFVyviEHSx9ebwcHeZgxx84z7dU4heEcFtwHs9LzcHGZ2t5
	 Qdaqq5C71Xuw3u8wNmx8x9AxYNJXKDwezCnBbSbAa67lWC//vSv0K9nKutPXQI9PKv
	 UaXW0fbVjidFzMyb6DonTdInHdAsnWGVls0wraVBtIEhC+R2uBQ8JwqdCtCyxYpwiw
	 6N70kGvGfVlQngodVdZgK4VJR7ZrH7UNGz0UCSRE47DwvDnCp1kHpb3G+ru+S48D36
	 mW6iBTPNHjULgbC4+S2mocOq75rOrCzJf+Nml8fPLJXo6Aemi7oYt4JH7Y0o2Ak4tI
	 J/M7rY90HvzbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F0AF84054C;
	Mon, 30 Nov 2026 05:20:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 949E12BD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 05:20:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 718E980AD5
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 05:20:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HbByWax0THGM for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 05:20:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 36DCD80AD3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=FmEnjRYP
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 36DCD80AD3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 05:20:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A7FA810CB61; Mon, 30 Nov 2026 06:20:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796016002;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=GqOiWJvnZNqGH7fhWd2N96zgbfvVySRAwztyy1D57oU=;
 b=FmEnjRYPA5UvS8iy7DHqkIMXHT+MZqT5lyKTnK05rTG+5Vsl9IP4DeXMYKIuh19lkNnBXR
 13A46mJOehrcBPpFl7hPlNCP/Z7q+CM1DQ+vrHmPEjdSumZEDkVK2dfHiIszLJLQP9pWB3
 E74xpbhWKCjUa4MxNPvS8Tcr3oSdXPPCb2ue3zxe7pHuIR3lkGeCaucFMVeW3SngLCTUgg
 uc5e5iXPYf0GaiFjA1eHYVtIOD4n2bJ3hepFgK39Le+b25MA3G46lDZ1xDvCthQ7RZVaYq
 0DUkaLBZeXjMJGM+ANK0WP+afPccrNhMF0KiOqhxwjs7vqBSpDeKdpVkWXapBA==
Message-ID: <1c11e94f-7437-07b6-3ffb-d73aa6c4aa78@nabladev.com>
Date: Mon, 30 Nov 2026 06:19:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v2] serial: mpc8xx: cap SMC receive buffer length
Content-Language: en-US
To: Jaeyeong Lee <lee@jaeyeong.cc>, Christophe Leroy <chleroy@kernel.org>,
 Bradley Morgan <bradley.morgan@linux.dev>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
References: <179024275173.70674.16356876476594066413@proton.me>
 <179579209485.3201180.9953622119991566579.u-boot@jaeyeong.cc>
 <f917b336-db53-4bfa-9caf-11827755ff03@kernel.org>
 <179582176494.3807001.3645437772294577275.u-boot-v2@jaeyeong.cc>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <179582176494.3807001.3645437772294577275.u-boot-v2@jaeyeong.cc>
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

On 28.11.26 00:22, Jaeyeong Lee wrote:
> The MPC8xx serial object starts at DPRAM offset 0x800 while the SPI
> receive descriptor starts at 0x840. The serial receive buffer begins
> after two buffer descriptors and an index, and is followed by the
> transmit byte.
> 
> Cap SYS_SMC_RXBUFLEN at 32 for all configurations. This keeps the
> complete serial object below the SPI descriptor area without coupling
> the serial configuration to the SPI driver. Document the constraint
> next to the DPRAM layout.
> 
> Link: https://lore.kernel.org/u-boot/179024275173.70674.16356876476594066413@proton.me/
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
> ---
> Changes in v2:
> - Cap SYS_SMC_RXBUFLEN at 32 regardless of whether SPI is enabled.
> - Drop the static assertion and document the limit near CPM_SPI_BASE.
> 
>   arch/powerpc/include/asm/cpm_8xx.h | 1 +
>   drivers/serial/Kconfig             | 1 +
>   2 files changed, 2 insertions(+)

Thanks!

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko

-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
