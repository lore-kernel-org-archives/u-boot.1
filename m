Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EED2606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 05:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nGURclAo;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Tm67dB9u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 387A881F23;
	Thu, 10 Dec 2026 05:30:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GEY23qjGFw_J; Thu, 10 Dec 2026 05:30:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7928881F25
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796880623;
	b=HZ4Z2KVhRP2ZzT/h4Iqk4vyVusKlNgEtmBQAzoyvMAVBbzHwPsDi4LdxVaVc1t+2Na/M
	 3jyO2pQGgeeKSVjyTg5WTAqXUMwEYcZTlyrtqx/0EdFnZtMYkkGkeAAijBZgWX3XSvprt
	 zTp7GsfJe8p+R3E0uQwoLbv6h3vy48jNsN5k9UEh8oii9Q/FuVLXFvOoU5I3NDyP5XD2o
	 4+k3jV3mQEI+AgBv0R0iUPkKxgHccyyYKauniPs65UmI9fyg4/j/triejvLzf0mmX10eT
	 7kOZRktKVqFR6RvlsNsjmOv5upsavfbNR6l/ONXoAmQnEiQvbLXxtbzATKK5kWCH4BA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796880623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gDjvOzkoFkAofI+2L2gn1mcl4loxRaXNNyXbdxZNWFs=;
	b=W4K0QJHjhQYwMSNXK+QSPsXP8dE/UY8uw6K6qzod853263XkDJqZsVeGh6YFkBk/lrgR
	 C8BDN7MP4iqh5d9QNQKmhSAG6xp4CU8wR07+yJGd/Pe5Uix7imp/e1FqJtmV0ojQ0/Uzq
	 Owwxom9x3nK6wLDhck7v8pJ6ta8gwNi1Ne0HiGrtw4ev4e+CrWoUZgeuO02a3PdMa/3uf
	 2lJCzgsrehHXAgLRRKNXUSbL6b688pVt1HJS6fKPGdiKMgkikuVzYwq6zyUpmpan7vkqJ
	 5k5Qi1Mt73nF+gxylCtbhulcwJ5OEvgT7zk7wOzvar6nqSzXqq5W2mBYhPDpzAodgmQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Tm67dB9u;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796880623;
	bh=gDjvOzkoFkAofI+2L2gn1mcl4loxRaXNNyXbdxZNWFs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nGURclAoATN3EJhNFgKQrtlq30S/G0cGPOyEw14AuiP3xfgHu0401/c6n5jVm2g6S
	 D981/SwdYnfMe4fNAIAX1zNaRbtEBwJzzE4SXqK2It2IjGVOP/gKM37csPqUKxe6Rm
	 HH4aLii880UFCBFUZpAHIktiwdiw2BxrsdYmxK6ree4U5pMldRzABDfoImR1UJEpGv
	 pxWMPJtScUeuBJ+MNj8/8L1zgyP/Nf4Do9fzQk7oNUWz1BH49ybNco5t5vEDXdJrgP
	 icP10cctMelXdt3ROm5AwDy68kEhqfuqdji60Uk9yDIdWwZEGiP2hbY9+yOAkYK0mf
	 EfVNKhCrlEEsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7928881F25;
	Thu, 10 Dec 2026 05:30:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1386B317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 05:30:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ED42D81F20
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 05:30:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S_ZZ6zATHNhc for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 05:30:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B04981F1F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=Tm67dB9u
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9B04981F1F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 05:30:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 40693102223; Thu, 10 Dec 2026 06:30:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796880614;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=gDjvOzkoFkAofI+2L2gn1mcl4loxRaXNNyXbdxZNWFs=;
 b=Tm67dB9ugfyAltSjvoIs4FpywYb5xOnrqY2LjMLnKX/TMrwlKime15K36s/fUM7b2EgV1c
 Pv+akRYo1IakdxNloH4U4JNfZKLeFYb1iGZ/F7PbdjQLJ1DqC+SXqKMPFnvZLCR7xyDaG4
 Ory04IVWFUMbGpeCC1aG4zE6y6WPEGThuWexZgoXniitFb1t1QDgaX4pj1eyKphh9CIa7w
 ryCBvv5Z8dXpK8JwfgtkYEGMlcezYRyyFfwSapkFOjc8E99oU1/U3C3a7UN1pjg5gC+egM
 mq7NOFA0JteRpqY7H0xY82uslvxVAtN6Uz6yiDRoNCpeX8efyqHDNpDC4L6FIw==
Message-ID: <32cc5c2e-ce9e-3d9c-74c6-c0a9a991cb1b@nabladev.com>
Date: Thu, 10 Dec 2026 06:30:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH] powerpc: bootm: propagate cmdline and bd_t allocation
 failures
Content-Language: en-US
To: Bradley Morgan <bradley.morgan@linux.dev>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Christophe Leroy <cleroy@kernel.org>
References: <20261202193101.353433-1-bradley.morgan@linux.dev>
 <56FAA915-37CE-4353-99F7-0F54996F97F2@linux.dev>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <56FAA915-37CE-4353-99F7-0F54996F97F2@linux.dev>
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Morgan,

On 09.12.26 17:54, Bradley Morgan wrote:
> On 2 December 2026 19:31:01 GMT, Bradley Morgan <bradley.morgan@linux.dev>
> wrote:
>> do_bootm_linux() ignores the return value from boot_cmdline_linux()
>> and boot_bd_t_linux(). If either allocation fails, bootm still jumps
>> to the kernel with a NULL command line or board info pointer, which
>> turns a clean allocation failure into a kernel fault with no useful
>> diagnostic.
>>
>> Return the error to bootm instead.
>>
> 
> +CC heiko.
> 
> Last call for review before merge
> 
>> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
>> ---
>> arch/powerpc/lib/bootm.c | 12 ++++--------
>> 1 file changed, 4 insertions(+), 8 deletions(-)

Looks good to me, thanks!

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko

-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
