Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8E3606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u0P07VG8;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=INltmQON
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA54340CED;
	Thu, 17 Dec 2026 17:54:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ji9dUHxO8X-Z; Thu, 17 Dec 2026 17:54:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D924F40CD7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797530043;
	b=ROdgbqwK1bGVz5u3Q0nwXEHskapM383uvpoIGnWW96Y3wFYqfaBQs4h1VF5JxyMFjo6F
	 SJ44wJvyf7pmwSuHt+WZ94FktjG0xWprud55sm/D8VEkpwAGE3mCp+MNJSNKhb3+kpqx1
	 gTLUsthvLPwlKXnR4u6eQ6ewjfb5r7AGVD79N9qpTzy/AI7pyjjwINFKykHDvuniwtcpU
	 wly+et3dp/NWzEO5C6zct4fbFw5VDojkx2vZ/kgfnb0g6OPcl5yc3KGV/5DkbYwwo//Je
	 u6jRpzfQMerlOoPgXAM9ac05xxdzkp4jdn/8eW1x9Z4TVBp/QRxrpPp+E+xkT9tKa6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797530043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=qNWtICJQFJeEhroLZLIUBIryRPKXz15M908ndUM4rxM=;
	b=UbcUXtb8TjjSBwicjmWtJBj6hx+JfhO2DeuceOYYESZxhzDQCeLfiFlNjxpHceoQ9huE
	 5SrudQOKGFOvfbVPhmwUIJcoXr8eVAOM7s5QghrpsgBDC3qTdYvJMPnEyIJQbD7E+ThAx
	 zf3/4a+7ZFS9/CzHA6Inpj2ugB9ix2MkEKwrFSw3b/hz96b/wZW8tvq4YyOKOzqdTb9De
	 6KD7nh0TnWqdpDwNuRNtdSBBS2XaARrRAbheQ+TMK2LT9T6iF60twR9v62lY0YKMhXwAA
	 kSP06zWlpSi4obQrHY2IPU7HKwc7R9zyvKh5+DjqBfgnM/7QkXcXT+gokzrEhA9/PqA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797530043;
	bh=qNWtICJQFJeEhroLZLIUBIryRPKXz15M908ndUM4rxM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u0P07VG8kjeofwo30N3RFB4mNeLnX+SHV6glhd2UaNDlcYTQjeHJNAbHWjwaKeHiS
	 omasPMeJG0QporMYYSf1nCVCVy8K41+J8LI7NWxgA+S1Nnh0yB8ZSBBLCV791gpoxr
	 Gi4zR+b5dSjHSeHbmeyxbzmFFccLjhNf3G4TK8k74b+IBd2Rm+NeyFj5mF2f4mr1Am
	 jwN7JAia0XJ0cfaEJTzi/BSAXRsxCa514OoscOob8qjZuTUa55YeKs5sr69zdKRS1n
	 atdMs22aDw9x7yQq35WdrLCnBsrL3lWc7tq4AD7BRU0RsVdaHlseWDm25rnt+8XAFJ
	 WUfWGldn0fGTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D924F40CD7;
	Thu, 17 Dec 2026 17:54:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 25C1A111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:54:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0B26360F3E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PXesgrNr-2re for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 204EF606D3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::5"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::5;
 helo=mail-oi2-x05.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=INltmQON
Received: from mail-oi2-x05.google.com (mail-oi2-x05.google.com
 [IPv6:2607:f8b0:4864:32::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 204EF606D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:53:59 +0000 (UTC)
Received: by mail-oi2-x05.google.com with SMTP id
 5614622812f47-5803be34d75so340646b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797530039; x=1798134839;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qNWtICJQFJeEhroLZLIUBIryRPKXz15M908ndUM4rxM=;
 b=INltmQONtKSpSgrEoO0KOIRqgbdYL56ilKO/vQzM+eljFx+dQAJdTATCDGX/sKiZ37
 BCNFlkRHiGHLMJzwnyvmEb2BMenVqN7Jwdg8IaK8Q8ywSWOrhBr9d1BbMM/amG2ammfR
 zjFVcCj6oinYRnTLu3CB+ek7tsvTKTiTE5tmM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530039; x=1798134839;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qNWtICJQFJeEhroLZLIUBIryRPKXz15M908ndUM4rxM=;
 b=b9/NwN1S3+0ZV8wvGSoZFQNYnmKcM+mYkx14Atbe9d5iSCsI60IDuEy5j/8F5HZ2g9
 Q9Br7pFruVeeRyIv+c+oiOulBZx6DZx/XVcVCpuMFCTpVz7JGw/0eFZZkSk2W+g3Hvab
 ilOwsRhBhp+/0fbOL1RGPXxdt7brVnVQdnMRY9u/5ZnjCBV8f429XSy2aIzXSpQslDWV
 zI/tOeuHAft8AyuknErcKTbwMqWQSqkUt9lQLUzKeRCV/oZBbGI7akUwhY+Ap02zy+zm
 l+5yx+eiuZ6fv5GyQoybhZr+cR3/dRXsSgh0qkdfIVioHkeIuDK9N/ff4CUl6HcxOLxL
 QVtw==
X-Gm-Message-State: AB4q+uE/wgZOCsQ3olOEgZvZhj4nnChD7xeVcG0aJFEVoPmBx+Cc/evL
 6+8/3IW9aDZZI5vX14R8/cvFCBc5wBF8zYEwsv3DzarbBYD2Jq1j73KB2IgMjzfET+s=
X-Gm-Gg: AZFdTZfX1dkwa52DfjPLgqadTmdRIgNYlxEA5I9ZyvlXlPHqvMn9xuQE7GpfNzpKTF7
 T3bTy1gjQ5TqcTy/RkgBUJl8SSUbMZwT4sdYFM6eoJjTKiz/wdDoKNDdVGNucCUoMgeC2xmzr2o
 9z8FQbwedFjJZPFxjtUSL5oAR5q6Tx5lIpjql88KhWQm/XonbL5Cx1trOyrKsL2Fs580O5C6ZD1
 LB8uVyiqDA4OYJkLXW/MJycNJaKh+ThNQlPpDyDI3xn2mfKw603QA1duOtj1C/gctrYiHNgGIl5
 09NEUa4RCGe9VEnwY1hvtJu+4nuwz7tJjNYsY9XbR7Oy11yRcuQPptUTlvf6lor3IbtZGvgw7J6
 XKrlr681pw44Fkk0uYTA7zn/Qj3cCNgmMfF5kliSX0k3AWwC0xgmlErEp5/HxTC/uawPrZFmXYH
 tlAl9EwUQ1h1u0tvHzR4gg18N/616C53A9rYrlpGpVq/jmbMI9jXpQEcDoB8KRUzAv9O/C6xcko
 pP/5FdmdqJcXEohd73c5xBhRZk5CR/s2pbE3W4ktYwxFblnPGTs5xJDzs9hGsRGriqQ1FSLzIzb
 NA4t/eq4s4sF0V/5i9S80WbEq/0SANti159ROAHQYQdN99Q7ksT7Sto4yJrO75rdXST7K1XRU4J
 d4NzCSnEjGcQXwj1UbHLcxcSulLQ98/funPLC5kTpf3w8FPbdAKwOIESb06UzdS2LgTD9XYWCm+
 6V6JLy4MH3PstlkvopdVuZC2+VRAZ2zNEyuhh/EwNaUnpIhSzxvbw=
X-Received: by 2002:a05:6808:3028:b0:580:cddc:f239 with SMTP id
 5614622812f47-582743f9027mr1895633b6e.68.1797530038898; 
 Thu, 17 Dec 2026 09:53:58 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043e90b5dsm7136066b6e.12.2026.12.17.09.53.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 09:53:58 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>
In-Reply-To: <xhkdb8q1ombwt.fsf@mkorpers-koolstof.csb>
References: <xhkdb8q1ombwt.fsf@mkorpers-koolstof.csb>
Subject: Re: [GIT PULL] Please pull u-boot-dfu-next-20261216 into main
Message-Id: <179753003752.1179575.950066444165510055.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 11:53:57 -0600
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 11:36:34 +0100, Mattijs Korpershoek wrote:

> Please find the following PR for main.
> If you judge this should go into 'next' instead, please feel free to do so.
> 
> Usb Gadget:
> * ci_udc: Clear ep descriptors on probe to solve 'ums' command aborts
> 
> CI:
> * https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/pipelines/2498
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


