Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA18606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CV7st1r6;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=CxnuW+SC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE04B820A0;
	Thu, 17 Dec 2026 07:08:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f-4r28hrFszy; Thu, 17 Dec 2026 07:08:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38D9A82082
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797491334;
	b=WbkJYZvLFngoSO1+OpcUt4e1/XZIlVYIUQp7vvqHZA5sHP+j6++SgCi5m3bWbSOqwu7F
	 JqYkl74AK19M6NyCPDdbdbTGbNZuL1JTqNKZxOCYFQfp9RPo7p77ddtQAlH0poWdYKMZ2
	 2xqGBAkZuCef7jvX9Ul5SDws5kjHdJHlOWI4N45H4/FkkJcduhLd9Zo2TvxN5+xZaLd04
	 a+Po4fToBAJ19epQ23vmX6Axs2oQaKuI+zibfL068V+rrmTVx1WO7chHJFo9enSaps4q6
	 IYG/BZlmrRf5pFjSrkxkvfUf7Ao/IXXvXn+pJlo3kx+FM5pctcmxvciIq9NWJcRGVWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797491334;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jmu2nU2FQXa1arY85iYkV6xX/S5guVlDMuHzRkneleU=;
	b=jwYrR6+adQN+n2jrYl7GSxQ8/gPgn5UeHPJCGRWzjCbMxvz18y1sJxWjoG7/vPk8PbbT
	 2TrAvRoIGRWzZR3MDeO1gX7gBpLc1NQNBYaPcFFfwkYF2kox5R/WL0jWr0TXLr0ZWcNsc
	 FEylmOLmYdkgzUeINx6ECXgN9tJvB10lUfOUwREfvx3Phct3+C8bcgYgp47diq1EjfV+2
	 nSSkGtG922j3RF+s6esSdkFTrd1uLHjggzmDvTgFCxFHGEqLOqHy2YsHZxCDSfsN13tL7
	 UQxib0KJdhNuq0xM7VFzbwh+fyfYsGTeBRtP2827MnW0Y56cnO2pmZTdqHWHuiJ6Dqg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=CxnuW+SC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797491334;
	bh=jmu2nU2FQXa1arY85iYkV6xX/S5guVlDMuHzRkneleU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CV7st1r6hl0uePYhPdgJ6ZL2c141MLKTMuJvizrqsR/pVeTWMOxrV4Vzk9vYlTqdq
	 H1iPRoyysagc+CRj3xlOTMvJgVjreqNsb3Wq2Fj0iEeRa7aC/1b/m2LbmckhjzyBgh
	 YqQykyODRul6NUdMCEIDDpE0prujnY4NtYpNaCPR63V5dHuuGAG2zV/Sg7uXkv1KFN
	 tESyhnfx2CYFMsokFSjJND4U2OY3dcnPPhGVdchg8z0UAie49RAwTfo6bAjG2lJ+cC
	 e3hNdR8fOOVr97Iy8uEjF2kMlVUL3L6cqLxkiRVNfqlOZAr/csYofLlGOtBGfILv0J
	 afA7jSdv2zxug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 38D9A82082;
	Thu, 17 Dec 2026 07:08:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 75EF6105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:08:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5C27182064
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:08:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X_BYX7b0gULv for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:08:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 602138206C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=CxnuW+SC
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 602138206C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:08:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8844F10F243; Thu, 17 Dec 2026 08:08:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797491326;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=jmu2nU2FQXa1arY85iYkV6xX/S5guVlDMuHzRkneleU=;
 b=CxnuW+SCA4MVjQoHRTeWXjba8OCBB/Dw0EQZTSc+OZRmCmr0dn2P/sKap/N1hkyzNBuL+M
 +HOKtsK3/scHLALGDvtZqLh0iJWXsWtvk1WpOoTbdG7j8ZR3GT/68hugOEGs6c7W6p6xvR
 PlSgR0en6tWA4dzKOGsL7MfdYAl4U7nXLAve+N63GvRSMi/CHMy4+iudPY2Y2H+JSxTeUr
 CZC/E3lq+l4IdKhEJfxUz3nQeGm2G7kgPIJDC9dsZi/sHiopWmDLvucFXy7XsTOPNdzUDH
 +rRd53l3vQlqUpByDOCIKQ5O9Zm1XkBKNeu/zwkv+qVXANTcXESLime/XswsKQ==
Message-ID: <04ea843e-3335-819f-3e81-c76a191851ea@nabladev.com>
Date: Thu, 17 Dec 2026 08:08:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH] binman: Allow RSA 3076 keys for pre-load signing
Content-Language: en-US
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: paul.henrys_ext@softathome.com, trini@konsulko.com,
 alpernebiyasak@gmail.com, sjg@chromium.org, upstream-uboot@sigma-star.at,
 Richard Weinberger <richard@nod.at>
References: <20261216192955.239456-1-rw@kernel.org>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261216192955.239456-1-rw@kernel.org>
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
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Richard!

droped the u-boot denx mailinglist address...

On 16.12.26 20:29, Richard Weinberger (sigma star gmbh) wrote:
> From: Richard Weinberger <richard@nod.at>
> 
> There is no reason to now allow it.
> So, let's add it to the allow list.
> 
> Signed-off-by: Richard Weinberger <richard@nod.at>
> ---
>   tools/binman/etype/pre_load.py | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/tools/binman/etype/pre_load.py b/tools/binman/etype/pre_load.py
> index 0d953cb258e..656e5519c02 100644
> --- a/tools/binman/etype/pre_load.py
> +++ b/tools/binman/etype/pre_load.py
> @@ -24,6 +24,7 @@ PRE_LOAD_MAGIC = b'UBSH'
>   RSAS = {
>       'rsa1024': 1024 / 8,
>       'rsa2048': 2048 / 8,
> +    'rsa3072': 3072 / 8,
>       'rsa4096': 4096 / 8
>   }
>   
> 

Please use the new u-boot mailinglist:

U-Boot Mailing List <u-boot@lists.u-boot-project.org>

May you resend the patch with the fix you posted later again
to the correct address?

Thanks!

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
