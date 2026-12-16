Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57574606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oJyY1/JP;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WoCbpL75
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3696D8225A;
	Wed, 16 Dec 2026 13:46:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vktcb0PSafKK; Wed, 16 Dec 2026 13:46:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 897C982229
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797428769;
	b=YQw+LMQHyptM0du3qGkXDlNb0FomCtDAfVwewEO/ujZIhouOFIYDeUwIkUfMNFcEEX5w
	 s+RcNDqajapta0zzd4hTxV86rVJeJTAu1CZ0HDH6zfaSf7NPLDgW09ns4QqbQTN2MmXhV
	 StUdzaxqFecD9Z8qFvlDcplIU72gWBBsPZYRXGuzb5IIOlw4TCE7cEDl3xPal4Cqi734I
	 LT5tVjjJF/MxYVg5qnKWbdgSJH6W7XrLPRyNDNvdqdIMHVLWhDuUluLZVFP5rAdUhbeIB
	 Za2z20WnORPsOzMPhMP3xuPzoQQRSscq4UsxHSEKHqEmVrDWEFuhPQRV0eQb+Ggj+Uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797428769;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zlPDxGvDUFLmrrSIT9zzMfCfhEgUGQ7tdWXYKOvnrkw=;
	b=YywxTqXxaek3fYbnM9Axf9cTKIUn98UwCy9wXHmt/4bPd4wG8qwe96vgadZnhn9ZW/MU
	 o2GaCEIORKBlOxN4UmVHGWa6oSHSmPQnmOutA8ylcf7ilb/vEv9TlgbsyuC7haUtaGwaR
	 3RlYokNGBoaLPUmm7PlFWI7hmL4ddyd5YznIS3Sv2cors7VBL9MhqX37xt4HL0U4tAFLb
	 sIqkYwVbrXsfpL6WokkzWOp8uOrlb2YzcCSag76QLeJT2W9UwGJK+ZY5Xl7JtNihEgA8B
	 2MTUHgp+gj/+zMEHvF370RctqDXHXO/sEqq82/50cx/ctorPEnmx78DWfmrzfCjHERw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WoCbpL75;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797428769;
	bh=zlPDxGvDUFLmrrSIT9zzMfCfhEgUGQ7tdWXYKOvnrkw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oJyY1/JPvrZcSfHx+r0lZijsVYdl2R5b49bEgiRguWPYL4hWw8S9S5OhfWCRqxX/p
	 8705CQEhzPWgV/SoVR2QuhGTCdGsZ1Iz78Lw9NOKaBLVEHxV/nfdOR13u4pwbyNbuc
	 nYrDj+jYnQWa7l5JRiWWc4pNmXHsotlxYL4tB0zi6iUKpVl8YyQ2f1DXWTqJkY2Icr
	 LaHY17s2OD6pTQ8OB6tXhmAz56PF2Agv98weXStOofU4EygY1aRE6dtgCWXqvgL7ko
	 zdOxlpcenrbFNtgVahq9n8tdqRBWePBv6bYfvtE27pF9pMloAzkN5G1gx4tVD2olkP
	 f9jPw+dMi4/ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 897C982229;
	Wed, 16 Dec 2026 13:46:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B373111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:46:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 01EFD82210
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:46:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hn4ABgonGdBh for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:46:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F152821F5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1134; helo=mail-yw1-x1134.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=WoCbpL75
Received: from mail-yw1-x1134.google.com (mail-yw1-x1134.google.com
 [IPv6:2607:f8b0:4864:20::1134])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4F152821F5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:46:06 +0000 (UTC)
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b4d26094beso20598177b3.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797428765; x=1798033565;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zlPDxGvDUFLmrrSIT9zzMfCfhEgUGQ7tdWXYKOvnrkw=;
 b=WoCbpL75oLAv/fbkUqB2Q2cocC7a/cniQyu6OfDk/9vpo6AhdBjt3FcVQYA7OfOg39
 Hk6e8K+Vx5AME0pj2mvNix7xjk41I6LB6icFxRO1Ujw4YBhYdBmutWCyufWQTVX7tOh2
 Og8yNwUZ+q84f7VN8vIFVg+FtbBVnxlKAJ7q21waysNlUfL+vGrTDFhmpCVDOP4vNCuO
 uaR0INq6RzZEp2XSpqwfEZh/MOZFS1+NbMumfy+3WtUGW2DSSayW6kAidiNCpfETU2Kq
 9sl1h/vs6P9Oz6q7t0j5RvbNdqhc+R9/LThS3rYjqAaz3KQiLWGTWtHBVRdShupsdujl
 CT/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797428765; x=1798033565;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zlPDxGvDUFLmrrSIT9zzMfCfhEgUGQ7tdWXYKOvnrkw=;
 b=futFZPshMKxs0ZrXt2XvRZ6W4l90w755GIKR9xcMCjlwleNCmjDEoce3zfvH5a3p4B
 peUvB7KtOAd84OYhWAeLfEgN9WGI2GYlof/UOiNWkO1SXhrV0/j4fazUh1vq4P2Z5P0X
 15jr1gedQVmEggMGSeiBaJoPD59V+S8tag1UU68lC3H3ZqC0yia0+bPR+fC+z5zVAjZk
 HjnSF9NxoPZvU8+8w3DfbZmWoFHuM61jg688rMqridwmP8oYzCK5OqkA7BXjWCfuB1oe
 1oxYBmDTNVYGRfz4YEP9vH3SH6XfIANosjEy2mQRvIIEcAmUp+oCsKhJ8thXYz/SqDlm
 4hPg==
X-Forwarded-Encrypted: i=1;
 AL+hErFsmgPFH3OQk6rTdzvt/yZiuGohvbIgldpGfn6WdYW04d1my81+nc9YPYDQd8l18e5j5QrxqX8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGXDR+T8QcEjc7w2eyC+WIA5lBSddTPAgk6ag7nmlYCwoR/0DwT
 qRSgEtDPvvDk/qtg6nQta7jslx6fFPHb33/dJU8VZxZRet9gtpfsn8wRBwhgUJXEQLY=
X-Gm-Gg: AZFdTZflDba5YDxehoVu24CCoDJbUBjMw4S2HiVb3jGZ/RP2QC7y7lWhFzHg6ALdHEr
 tXyDVDPM2T9jMMZMiEeUTVTkDjOS98cE9EBoBsDOiwH8CNj+iyaRptnm28dgI/YdO53wrrFity4
 +Dc25P9MkhWRqLMSyMDDhREBds+3/OWyDLxiEU2KRkfzECsLtNZVXdypAf3c3Xh8NybP+WhidWw
 OgC4/a62YkySXD/+uqtjxbaodPotCyqXQHecYag6Yfe6jIa4BE8aJ2nhoAYbx69812dp4uQL5no
 axEwGHxNdNDdTFCdr4ONWUzucnvG+g3IKqZJriyzreFK8b4TmtxwMT3kZXxdQKDnvXPEzE6Bl0z
 GZcQjbsBIRkkXkrvYg+fn6IxKPqrnR64i9wosRAUjPTtI3VbT7K7HJ11WCCllEqBCvU68+ORlpr
 7s6Vw7F+pQB/HFuOwPD6sbXsp5mF5sC86buFeOIfnBOpmHepYNoH7QxThnNNGykIKyrONZW/DKu
 mkPv4NU6ol+Hkrhzkb8+gq+1De1O2UHzsyIzgssUpUUwTJ3bQAvsZcNZMmImXJfGQ+hdwspChGP
 4YMAzSFl1D2NRBKr1/l28AVHDy+fDP9cYJ2XOKTXWnxAaZHspbcqpZHggCYzyRGZkrAt9T6st7E
 ycR9oqw==
X-Received: by 2002:a05:690c:c0c6:b0:8b7:95e2:2f07 with SMTP id
 00721157ae682-8b7bb1d5a86mr10180787b3.67.1797428765316; 
 Wed, 16 Dec 2026 05:46:05 -0800 (PST)
Received: from [10.1.5.134] (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a84492e4sm24022277b3.16.2026.12.16.05.46.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:46:04 -0800 (PST)
Message-ID: <2c90c39f-ff53-4641-a7fe-a9cefd5a01d4@baylibre.com>
Date: Wed, 16 Dec 2026 14:46:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/11] env: flash: Add env erase and enable it on R-Car
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Johan Jonker
 <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Bradley Morgan <bradley.morgan@linux.dev>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
 <c22cdff2-2e8a-437f-8322-43f1b382e238@mailbox.org>
Content-Language: en-US, fr
From: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Autocrypt: addr=clegoffic@baylibre.com; keydata=
 xjMEafx9bxYJKwYBBAHaRw8BAQdAtc85GIwDXLz0rh9thWXC80Lji0otVDVncXT4qaS4j1fN
 K0Nsw6ltZW50IExlIEdvZmZpYyA8Y2xlZ29mZmljQGJheWxpYnJlLmNvbT7ClgQTFgoAPhYh
 BJjMiHuM4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsDBQkJZgGABQsJCAcCBhUKCQgLAgQWAgMB
 Ah4BAheAAAoJEH6EW4KtCh6Tt+sA/jVC35rY1npFlOy7YnncTdrID8Qf855JA78IzXgvzpGp
 AP9FkuuT80m66PP3DvgYX9kVnG17mSDKO0+v2W18v6ZgCM44BGn8fW8SCisGAQQBl1UBBQEB
 B0DMwF4u//aQyzsFlO8rPJ/cqsAuPH80IeIA3HOEo5mlVgMBCAfCfgQYFgoAJhYhBJjMiHuM
 4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsMBQkJZgGAAAoJEH6EW4KtCh6TdSgBAMDS0MiWCivt
 LjzZc9bs+P/xdXywUjDKq3lpQGJ6vZ0GAP9vI6DnN7vwVK6jt6/+0aBGkog5Ura9+WwRFEdM
 vLfPDQ==
In-Reply-To: <c22cdff2-2e8a-437f-8322-43f1b382e238@mailbox.org>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:39 PM, Marek Vasut wrote:
> On 12/16/26 1:30 PM, Clément Le Goffic wrote:
>> Add the missing erase operation to the flash environment driver and
>> enable env erase on all R-Car boards.
>> Also fix an RPC setup that made the R-Car X5H Cortex-M33 port hang with
>> some saved environments.
> Please split this into env changes, driver changes, config changes and send those separately. These patches go through separate trees. Thank you.

I'm not sure to fully understand, which commit is/are not atomic enough?
Can't 1-8 be taken by Tom's tree and 9-11 by Renesas' tree ?

Best regards,
Clément
