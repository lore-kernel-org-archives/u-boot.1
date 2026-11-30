Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3437606A325
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wZ4PeVvh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R4ZVBPmh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68BFF80DD3;
	Mon, 30 Nov 2026 16:16:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l90AdoL-PpDo; Mon, 30 Nov 2026 16:16:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8182280D52
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055374;
	b=LercinkU0hotCzjP5XehOtWge2byu8HCxqOO+EY/72awknXARRIg2bJKsIhPMBsJ0qv7
	 J0LV3MSpS7CcXcibKxeqq11YfbkYYdAaS+lCniD1mlxhFZmBA58wvj9YC8kezD0b6T+1v
	 0TTfxDX1AfLeAMKQkaosTRDTQgwX41a78pSXWaAF/80Z0KShCV02b3c0vM3vau5J3RRoA
	 oo89i17UBw2h4b5CyJDB+0RjRjPMVsp/wIzlZu4NIv1Dej4Hs/JsyQO+AYlHrlwim6JLB
	 60vDLJs56GEabMewR1Wh9SmrkI4RUZZO/rdCWN3z+pZfyT+prJNM8dSbotQcJ+f4wkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055374;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=w6orzz1zdg8aCSjIGfV+PWKpR3gI0JdnjkchlEYFg2w=;
	b=MD5CDNcyAd8S2A1+ex7pv10fNXeUT1m17PBYmTSlWjvUtjOk6Kkz+CwhifjuYo7NoTk8
	 fCOPK98qgdh4JVuLlHizuP3RVjfQV4l34oeJP+IAuVd8w9a2lIrWuKyaQUlA5mdC0zR0e
	 9Aan8M7mLe0z9SRYeZWll1Xi5v3VsPms2MKyDRND94RSQOkI5zgoX886/+257V+El1vZ9
	 0+XDp10Gdf6wRtHoYV8oE4j7R5mYoLmJSi3XxYaxoRCe1DgF4mP6Du24Xie4b0WzyuwzE
	 SIiXzkz8Pt6gV3c5p6FQR5Q6gtG2ka8XNeoF5EVcarxzgCeOd/0rHFNdDqygVKcuvRw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R4ZVBPmh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796055374;
	bh=w6orzz1zdg8aCSjIGfV+PWKpR3gI0JdnjkchlEYFg2w=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wZ4PeVvhJzrna41kJN1obVFyr64RhvUDBdLjI0qPoq/dge/Ix3OMfYD4WB84RVBhD
	 raz+b1pJs3MUp4Gsw9g4JQ5mVmEUV3EIHTuTnKgbVlvxVnU014nEemiSuc3XaF5sHd
	 //KxjwCkLYaVmRI5U/joylbz0jkhC02CtyS20+0CNtBDZRBC9kutdcPQ9pA5ZjlBqe
	 SGw/fSNoOiQwWzHv78AClj3VcYWowXm06+1O6bhIruteflYogxCVYMXAPtPFVERHl6
	 /7gCHpXG1jz0nAqrxggCObZiFwN2mW67lBRaKRZHp6Nfy/P65WBwojzFOINmLMCnTv
	 s6Haz1JXLlCAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8182280D52;
	Mon, 30 Nov 2026 16:16:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 961FBA11
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:16:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 86D0280DA7
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:16:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mt3uK2i-KMFk for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:16:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29AC980D52
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::17"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::17; helo=mta1.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=R4ZVBPmh
Received: from mta1.migadu.com (out-23.mta1.migadu.com
 [IPv6:2001:41d0:203:375::17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 29AC980D52
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:16:05 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=O8RR88NV4JQMjq0a8nKd2KRybGneo60Wj3tC1AFlXOo=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796055362; v=1; x=1796660162;
 b=R4ZVBPmhVbcS3Uk8tw4DP8Gdu3b/iCkGa3T3BEw+hxg6zrHciXCXoaUVWpJ0swd5hYwBghkF
 uz70MMEghOEjtfwNEYRqDLVwjSRI6aJY+e4oMV1lb6j9qFY1StibzaB/oTSmxTlj7OFRDNNJYt8
 0QXrRlusAq5dUI6Lay9XsrvA=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 288600649b884223;
 Mon, 30 Nov 2026 16:16:02 +0000
X-Mizu-Trace-ID: 288600649b884223
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 16:15:59 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Heiko Schocher <hs@nabladev.com>, Jaeyeong Lee <lee@jaeyeong.cc>,
 Christophe Leroy <chleroy@kernel.org>
CC: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v2] serial: mpc8xx: cap SMC receive buffer length
In-Reply-To: <1c11e94f-7437-07b6-3ffb-d73aa6c4aa78@nabladev.com>
References: <179024275173.70674.16356876476594066413@proton.me>
 <179579209485.3201180.9953622119991566579.u-boot@jaeyeong.cc>
 <f917b336-db53-4bfa-9caf-11827755ff03@kernel.org>
 <179582176494.3807001.3645437772294577275.u-boot-v2@jaeyeong.cc>
 <1c11e94f-7437-07b6-3ffb-d73aa6c4aa78@nabladev.com>
Message-ID: <FC851B46-F2DF-45D1-A28A-BF25E3891874@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30 November 2026 05:19:46 GMT, Heiko Schocher <hs@nabladev.com> wrote:
>Hello Jaeyeong,
>
>On 28.11.26 00:22, Jaeyeong Lee wrote:
>> The MPC8xx serial object starts at DPRAM offset 0x800 while the SPI
>> receive descriptor starts at 0x840. The serial receive buffer begins
>> after two buffer descriptors and an index, and is followed by the
>> transmit byte.
>> 
>> Cap SYS_SMC_RXBUFLEN at 32 for all configurations. This keeps the
>> complete serial object below the SPI descriptor area without coupling
>> the serial configuration to the SPI driver. Document the constraint
>> next to the DPRAM layout.
>> 
>> Link:
>https://lore.kernel.org/u-boot/179024275173.70674.16356876476594066413@proton.me/
>> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
>> ---
>> Changes in v2:
>> - Cap SYS_SMC_RXBUFLEN at 32 regardless of whether SPI is enabled.
>> - Drop the static assertion and document the limit near CPM_SPI_BASE.
>> 
>>   arch/powerpc/include/asm/cpm_8xx.h | 1 +
>>   drivers/serial/Kconfig             | 1 +
>>   2 files changed, 2 insertions(+)
>
>Thanks!
>
>Reviewed-by: Heiko Schocher <hs@nabladev.com>

thanks for reviewing you lot, mind reviewing Jaeyeongs second patch? I
suggested
it being a series so it'll be easier for me to apply

>
>bye,
>Heiko
>
>

--- Thanks!
