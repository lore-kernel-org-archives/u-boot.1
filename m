Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D008606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PDCIvEUK;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ZysWeysZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54DDE60708;
	Thu, 17 Dec 2026 20:07:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7UmZ-u7q5wQd; Thu, 17 Dec 2026 20:07:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8816C6072A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538069;
	b=fU2smYzPxt9nXnN0K1p7XX8soWQuDo1WgmDC6/J8knq/JrClI5Dlttv3O/Pz3V9RXSqy
	 /W8yUsZD393FAsowB6A0RMWSRgj+az5p/w0AijkVBNX7Pd9WetE8z84lfPkdcRx4yDi6a
	 E0tGl6WE/eSo5XMwWuR6wktULuskCyxYD7qv5McS4mzaAEH2vU/9SjGJNT+0pzCZdA6xm
	 S3Zq/fveUUEk8mRNDJhC7asSB62tvCCmYREkWrUDoKaINqm/J/JAaH7McuArfAYFt17zt
	 EMVUBPwPjfPJKajOFIos1uNUQkAF5AAOEWMVN80kfnJkLPVN/eyyuB8pKGt1jrwE0SQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538069;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=riavuqPrlYwoirQmgZax5n874Qy4c8L4Dd0Nck9uCds=;
	b=Y7mGpoZcSZpHXqucmePl3KfhCJSv+u7AjJ0bSLeLHcAqbPUHJcQxULnfvA7xiMTXr/TJ
	 l8r54HjHo4S/n2al+6nc4Z8ti0Fz78GcopfA/tbg0ODubmCL+V67gnRrHLdGw0HplzLzZ
	 y8heIdh2nxBALE81rG0WWFEkSTABsAodH7enA5CDqTIMYwUT7U8174kO820NfcQV+APBI
	 zOjVto/qA1KescRAzX2ZNpS22VZeZb3J+MFnZfc+QqX2qCeR+c2lMqgvJpgdTFFjJQHTA
	 FxRn6lSszORdrbKrteWZkZfv6d7Ry32tJ7YYqFAmK4DUDaR+Rmcn1SWkJcSa8BV0hNQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538069;
	bh=riavuqPrlYwoirQmgZax5n874Qy4c8L4Dd0Nck9uCds=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PDCIvEUKCKp6evdiw8YdPkvdbporxoawpFgHRy/CagTv9T5jUlssIt3tsz3TgpX3d
	 MndrRnJg3F8kJdZcQ5aO3qgGVhhI2z3KSMJBhvaC5y4A6CBbW6TiS1+PYIMl25NHsL
	 uN4JSR1Xvy4Y7dwGRUBlEsYof3E3xGps0cY1xY1+Q4t+rNweOlh6Mgcq+CCwR4mikp
	 EAl9K4qRcRNe3kT73Vb1woLN5fm8k7K1UzYPHiBBi7mNzlUIN6KhMzGKqQpahkJaTu
	 EkmKWTrBxD/7GuyHbPzLoAzhIjZK0UbyP5BuAW42CImKLB9kayRdWb7I6qN1ri53h+
	 b1nRC+x538+vQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8816C6072A;
	Thu, 17 Dec 2026 20:07:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BA7C3F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B7D988217F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3H0Vubq1K980 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:07:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 15C7982057
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ZysWeysZ
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 15C7982057
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:46 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-475920b9ca2so405635fac.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797538066; x=1798142866;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=riavuqPrlYwoirQmgZax5n874Qy4c8L4Dd0Nck9uCds=;
 b=ZysWeysZEl8PrCZ9LsdG3kitO/uURx+gtlnWPU1r3fDxlyl92ePXely/Z0uJ9WnABb
 /OFR0ywi5aqFumv0LC+XFgN8aDrl0qqxy3X5N34Na5yzxBW0L3VJZVQdavLalnrsP/Iv
 AeYNwlbOnyrsptsxJMEQn5TGQ6BP5gA4C6Z4U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538066; x=1798142866;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=riavuqPrlYwoirQmgZax5n874Qy4c8L4Dd0Nck9uCds=;
 b=Hh1PuvFEe5I8R9Owvs9rRp3mQLCv1Tpw6dqT38ixy/9XdHAiIXRcM1rKnhktKiVWik
 OZt1zh3me/IcPc5dOKqs3VJnYfcWUvA0Wy/2CpiRbH17zzWPLatElAM26K1JrEsapNgc
 QS3arKOjBKMts/P7oCmoshVCA6olGYkSK+qfw4h4jNkLSc0VcmHPdFRgSIvoxVK6jRdv
 8tBUIBvB0Yt5HtwZzSmoCg7OXtBj0RtDMZd5jvonss7noeqeqioSTb7f0z6wbMfCrzVt
 gHZabi67yUrrkql2yzpbmaWqfNkhtkh8fY4aQG/N94tUsda60tGUQCIfzJy5FFiLvBEb
 g5zQ==
X-Gm-Message-State: AB4q+uECZS6pKw/mn63rUqdeK99mTAgEl3IeawP8rF+djnd6fxgaHy2B
 XO4DjPD6UXq4FKtOoKDu0KHLxrRyyybmnImrh8ZZLCT00q44TE31mDh4FmP/PIpeBrA=
X-Gm-Gg: AZFdTZcbVR1dYN4ZR9TuQviEbVqq+PmUJOhyNisQqN6+/e9sFU080gIwf7wwjT+SS+Z
 ayP3D929NJsUIk6WzmFjvkQ9YvZsm74V4pVEjyf05+NQeITMtG3wIYXVRE+5kUQ+4qzwdCY7/3A
 glI/VfzEp6yZcHKetoGQ1rzyk8PCtW+1bYl0uFCBgCHu4/GjQ7lQqW8VoMCx5j0jYQcJ4lMDEbV
 m+SzKUJENdniLKON8TnaWiu5mf/NpnV0jZH1hzzQ8EKMbGl0ybBLtRmtDVhcA8HJ24Wzrg9mqM2
 RX1ogzByMaftG8602pIS6SQh4yMMO1VGPR7FHr3OivkTBWvJRdHddzjDylvOzlbWwxiXeIW+kti
 J76IxmFRAzbr///O2isyVhVNzfYzMRow6P99se2lwFL6MzmLrykmdlZCqAddPvrhG+x1tuzFUAH
 qyHQGrfVUFxkl3waBvFwUQj3VQwlKtvWznlmW++uxwP/Nhv5xMLaa+90KMMhrKYtjmTFOlJNF6v
 nWMssvsJU7QjKMZGnU5A3b0E0OaB56dJNdg66xHRsRrxotKmMhQMT3mrc+I5arcNdWnDUIKxwl9
 yipXsUmTU5eVMhau/Bfl+cOIRxFzi9HvABWsGHsgLikNm7YLPg3CVYLWgez31bquXs5FArigg9k
 oABWzvzjdvO46f4OHl2vKi0PyjGEyPIB7ySnUSa6X5l5Q5oNr3t6ey0dYUyTahesN+6NoXu5bZa
 V8aO90HZexypwGngUV4pNbDxmYtPub5l9kO7IzbyNR+SW1GFGk3sQ=
X-Received: by 2002:a05:6871:64c:b0:4e1:965d:867d with SMTP id
 586e51a60fabf-50c8e8002fbmr2054220fac.29.1797538065831; 
 Thu, 17 Dec 2026 12:07:45 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50af7968018sm4142151fac.17.2026.12.17.12.07.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:45 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, 
 Romain Gantois <romain.gantois@bootlin.com>
In-Reply-To: <xhkdbbj6kmf7e.fsf@mkorpers-koolstof.csb>
References: <xhkdbbj6kmf7e.fsf@mkorpers-koolstof.csb>
Subject: Re: [GIT PULL] Please pull u-boot-dfu-next-20261216 into next
Message-Id: <179753806458.1207756.5179399414331273972.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 14:07:44 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 10:25:25 +0100, Mattijs Korpershoek wrote:

> Please find the following PR for next:
> 
> Fastboot:
> * Add board_fastboot_flash/erase/get_part_info hooks
> 
> Usb Gadget:
> * Add Renesas RZ/N1 USBF gadget controller
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


