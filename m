Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51802606A685
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QaW0kRmk;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=acvigasf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F53E60757;
	Thu, 31 Dec 2026 03:54:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id deKG3j1VmJEX; Thu, 31 Dec 2026 03:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D0CAE60707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689290;
	b=Dt889KFWIvf8LhlVgsoXh63exW4nY40AdNUQc/kYoTKd+LD2Yr5lLoX38zqvl7ZzQ5yC
	 yMl8SzZjFj7HdL0OiNlE+BzjZLSQBibrc7vLy6MHGbmlo0ok8JWjPKUuSfCCUoIlzSAFK
	 Drcu9VlzpamdrnwO2BkS6HZk5Vi1cPcr/zRCH4IlwSQHARYWjOoGyqn4AYp/GEPY9h0hx
	 lmmA2lIXoe81lFFKRmA01YObWcFx5rUVuOawufh2+hO0RWUWl4xXqDOX6Yf+Hc32oibNP
	 aPIepKSr/SBVEEi6/wg43hNHqL9W9nSN8v1vbUy0mYsr2fQdg/cFQsKhQkWZJoqb+HA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J2yTJ2Q6fOwALUP1KhAxiqEUe0rcGyt929AxPJSL+VU=;
	b=CwxpYf79JaLaLyixwPptVRdgslZq6RQSdc8B7t4l9aL25CN5iTXIVz00f90cAxLuTFUN
	 G5wVfrSVCIRSoExGZKGn1f485qeFFRHERCdqCDzYMQq8Z/pU2Aoyk4CnynqEADJRa/asy
	 PyXqA2wgRhVBYUgtoUeMzdPUAhAspOMa5yY3COSbPtdU/xmdiW3Rq7P37ZBgoOwkfYHcV
	 KYi8Am/tOCakNYMo38Pl8lrL4rGIwc45n11T61h6p7lMN8r8aWES71BArktQbDkxbsKNi
	 22FmcPQmp4Hd4Oh0o/5y/qSgWRbdjgSgDoll9FBUOyBAeZgZ5mDuXx+kXe9mR9nq5xg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689290;
	bh=J2yTJ2Q6fOwALUP1KhAxiqEUe0rcGyt929AxPJSL+VU=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QaW0kRmkSJorp8m2CMgLTBN4AQwPY0kAY7LlKBAewvKBeJq3mvQJrNI+NhrTZtS9d
	 x4wAMA11wsd3n+C7fWJyi72zznvEe0UN+GHdCr5yIvfHO3UCfrIRsYJ7vrmXUSv/QN
	 GSun3JJ8zKwUkxK5KiYNw2XF7T8XwjhyifCV46nmhDeuxRfnjGHkmkARYTVWJw7HQQ
	 3v/TQbSiA0NWCvQqH9Gs4h6kqilvvarCCH7vyGctiNSnmoLFaJeeR2e3ka83vasXvA
	 JG2SKwm2umeGpYEZg4134rxrgIYl5bpybwjSEVvUPzWu7qgd65arkONgsQr1KPmdqV
	 O0DNIsrXXO0VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0CAE60707;
	Thu, 31 Dec 2026 03:54:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D2309D7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B7FDF80B75
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ijXmP7MmwTb7 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AF0A780B6A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=acvigasf
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AF0A780B6A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:40 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4k0CkN5v5pzKs63;
 Thu, 31 Dec 2026 04:54:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689276;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=J2yTJ2Q6fOwALUP1KhAxiqEUe0rcGyt929AxPJSL+VU=;
 b=acvigasf5ga0GWx5KI3fZ09NhbM/1Xf69Gg8cUzqGcybgZfBLwrDgGfK1kmJGPs68O24FY
 hdRyT/Ytephh9WSoOIh1NWP4KHuC/MgqBfHHdvyZM+1LJyq6EC/h7vltXsOXc/KKuijtxG
 huLRxDgKoousxFjw70yA7zCz0oLGlGmSDbY3NJFRfWj3vctf3LCPLzz8n/IsuhsYKIDgop
 WcQQldCDXsDsnsaY4Ah9OdI7eJEFCKxrApGGx3A9aWBjzxGsJoLBUbHfK8DVu7suKwuAPd
 7ADLL7gxPHk5GymyZfVT5eznMHkO62aTbe4E72eROJfvM//4gtkuP0esm4thSA==
Message-ID: <0c742391-8f3e-4437-aff6-15ea15845b71@mailbox.org>
Date: Tue, 29 Dec 2026 23:36:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH v5 04/14] env: flash: Drop end_addr and end_addr_new
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-4-e055d9382a80@baylibre.com>
Content-Language: en-US
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-4-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 648a8586ed901e11d06
X-MBO-RS-META: p5gfgri9ti9xm6eyohzrx4zoy6xnrjpf
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


[...]

> @@ -241,11 +229,13 @@ static int env_flash_load(void)
>   		char flag = ENV_REDUND_OBSOLETE;
>   
>   		gd->env_valid = ENV_REDUND;
> -		flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
> +		flash_sect_protect(0, (ulong)flash_addr_new,
> +				   (ulong)flash_addr_new + CONFIG_ENV_SECT_SIZE - 1);
>   		flash_write(&flag,
>   			    (ulong)&flash_addr_new->flags,
>   			    sizeof(flash_addr_new->flags));
> -		flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
> +		flash_sect_protect(1, (ulong)flash_addr_new,
> +				   (ulong)flash_addr_new + CONFIG_ENV_SECT_SIZE - 1);
>   	}
>   
>   	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
> @@ -253,11 +243,13 @@ static int env_flash_load(void)
>   		char flag = ENV_REDUND_ACTIVE;
>   
>   		gd->env_valid = ENV_REDUND;
> -		flash_sect_protect(0, (ulong)flash_addr, end_addr);
> +		flash_sect_protect(0, (ulong)flash_addr,
> +				   (ulong)flash_addr + CONFIG_ENV_SECT_SIZE - 1);
>   		flash_write(&flag,
>   			    (ulong)&flash_addr->flags,
>   			    sizeof(flash_addr->flags));
> -		flash_sect_protect(1, (ulong)flash_addr, end_addr);
> +		flash_sect_protect(1, (ulong)flash_addr,
> +				   (ulong)flash_addr + CONFIG_ENV_SECT_SIZE - 1);

This looks like duplication, which could have been avoided ?

Please see [RFC][PATCH 05/12] env: flash: Align flash_addr and end_addr 
variable names , I specifically sent that RFC series to provide a hint 
how to reach [RFC][PATCH 09/12] env: flash: Create common 
env_flash_save_common() with minimal incremental changes, and thus 
minimal reviewer effort.
