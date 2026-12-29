Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6474F606A683
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YJKzKO2Q;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=QBwLIG8T
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 67F7A40644;
	Thu, 31 Dec 2026 03:54:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I2vY2kC35-c3; Thu, 31 Dec 2026 03:54:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 854B74063A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689291;
	b=NEdW7Lfhf9eejb8yqbVYMbOF+RI10ciVwsKAbEyObWLmcVPAIjPRyhkD2X1GG+J2mL4p
	 PFMlmZfZpg5am5rMLko6NIAdB/wfJ1PIDCYmW3rSqSAL3Gp/21AEWINRpFmpfiL+iLh9z
	 4nVJf/b883udBqMvtHBIaRn3XoaYrN4S3gvj9cSD8ymTrO+R6wM/UqTwBt9pxmkF2H74C
	 ushHlMYYMuQKygtlSaUg4xa0ytCYu6wBJh0T9ZRBXBMyLQNm9cYSiBw4A+EhB1ZxiEJaC
	 m5dSW8nDkJzkHcibnG9Tr2sHq+Vq+/gQV40JX4yx9euQoG0aRNqntgzIQ2ynLxNXWDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689291;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SfEUzMPIOXg2S4lpEyU28bBo1bZpthWmruIeYKJLz/Y=;
	b=R4w+v4K2MsCXDg0xhEjofPABNQzyQC7x4smp8wu+TcZWN+i6WIeHYgU8yk9UdjjWI2Re
	 EXbUNxOeoEUJ26sts1fnWPNKNmxf0rBIidCDsOwtOkBJy3cDabzLSG0CsAsCRCGpGEPFO
	 IMegombLdQKUlYJF++Jide7N8sfp1o+ePtvrNgfxpdqL+nxsiM/HZybUre/RrUbP6r0Nz
	 tnYVy3lxZI7jivxRnWvZiBeYiplNAWFFvANz8FeUKxJBTzt6jjY0p149rS3L4qEZrFXaY
	 afu+2UohuEikCQ8hBt5/tN18QMuseIP7aMepQ+UbXBJTuVOISW2jR1QZ7usGn62xlfA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689291;
	bh=SfEUzMPIOXg2S4lpEyU28bBo1bZpthWmruIeYKJLz/Y=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YJKzKO2QXWuJ6p6W0vkIJGwlMjaPaleSY43jl23vgelMr43v3W4jC0Bbm3tb72WHw
	 kSFhtfLiRRpZhVDXzR4ISOmJBHceof3uqjrOIFgMlSEhtnDScKJnb1TSgHnymxVkMw
	 oZxNMbXx5Nt0aZQaoRaoWfhNyA/sGerv4ZN0GwO08WE+P2AkSKwPu7P1C0E2zcNnyl
	 gM/FtXZRXxe+9zR7D1PlLXGJD7cn/gdEeSoQ2+3vGlutNjFhA/9/HcOQtx+Qswbe1L
	 UdGNCyzOi1eQQxjDxF6dmW66fVsGWMS76+VR+rl1ktwbl4wJSNLkM13CX0dGCNxKCY
	 amUuFcQz60siQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 854B74063A;
	Thu, 31 Dec 2026 03:54:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 357B433E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2786260712
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dbPtooJ7I8LA for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1636860702
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=QBwLIG8T
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1636860702
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:40 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4k0CkP3JztzKp2s;
 Thu, 31 Dec 2026 04:54:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689277;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SfEUzMPIOXg2S4lpEyU28bBo1bZpthWmruIeYKJLz/Y=;
 b=QBwLIG8Te15sTE9yFER9cj4Q5D/bmnyzLgVo/1Y6w8IlOia7U8JdSevtVpy8EzPtbRUoaQ
 ziDhlDBHHZDrNqzhn8Oy7ixLFyoPcKaxFiNMofw7xm7SYk+/lTQWTx1f8eGub8B/KQ2K1H
 fxP+1MWWxodhPodGt5IugJVEqQzXkmTQIgNiIcElBUR1k0wgq2pa98DNxSq7kRnrGUOLoM
 d3siIIYeexofXo3L+CASguQ/nCV9kPpbq8u6ZnwWBU8sgbz8loUwLMWv/IcJ4Dqia/aDQ5
 KHI6VJmllnGxYKY3e2aaau1bskwaeBjNM4rj64864A+pdqgJMgRKjPbibU+DWg==
Message-ID: <eb7b1e0d-fc42-45df-a428-b72d0c3fa4df@mailbox.org>
Date: Tue, 29 Dec 2026 23:37:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH v5 05/14] env: flash: Return an error when saving fails
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-5-e055d9382a80@baylibre.com>
Content-Language: en-US
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-5-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: xoxt5kow6pyowh17w6ghabgmjx5peqgi
X-MBO-RS-ID: c09a63a2ee51f4a21c6
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:26 PM, Clément Le Goffic wrote:
> env_flash_save() returns success when the sector erase or the write of the
> rest of the sector fails, and with a redundant environment also when the
> malloc fails.
> 
> Return an error in all these cases.
> 
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
> ---
>   env/flash.c | 37 +++++++++++++++++++++++--------------
>   1 file changed, 23 insertions(+), 14 deletions(-)
> 
> diff --git a/env/flash.c b/env/flash.c
> index 895aa9c24d33..a376476a45ac 100644
> --- a/env/flash.c
> +++ b/env/flash.c
> @@ -124,19 +124,21 @@ static int env_flash_save(void)
>   	env_t	env_new;
>   	char	*saved_data = NULL;
>   	char	flag = ENV_REDUND_OBSOLETE, new_flag = ENV_REDUND_ACTIVE;
> -	int	rc = 1;
> +	int	rc;
>   #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
>   	ulong	up_data = 0;
>   #endif
>   
>   	debug("Protect off %08lX ... %08lX\n", old_addr, old_end);
>   
> -	if (flash_sect_protect(0, old_addr, old_end))
> +	rc = flash_sect_protect(0, old_addr, old_end);
> +	if (rc)
>   		goto done;

This can directly return.

>   	debug("Protect off %08lX ... %08lX\n", addr, end);
>   
> -	if (flash_sect_protect(0, addr, end))
> +	rc = flash_sect_protect(0, addr, end);
> +	if (rc)
>   		goto done;

The done: jump label fail path at the end does free memory allocated 
only past this point, and does restore flash protection of this block, 
even if flash_sect_protect() call on this block failed. None of that is 
necessary, the error handling needs to be reworked a bit more. Please 
see [RFC][PATCH 06/12] env: flash: Reorder saveenv implementation which 
contains that cleaned up error handling. Error handling clean up should 
ideally be a separate preparatory patch.

>   	rc = env_export(&env_new);
> @@ -152,6 +154,7 @@ static int env_flash_save(void)
>   		if (saved_data == NULL) {
>   			printf("Unable to save the rest of sector (%ld)\n",
>   				up_data);
> +			rc = -ENOMEM;
>   			goto done;

This function returns 1 on error, 0 otherwise. This -ENOMEM (which 
should be documented in the commit message, I missed that in the RFC 
too) changes the behavior slightly. This should still return 1 here, not 
-ENOMEM, to keep the function behavior intact.

[...]
