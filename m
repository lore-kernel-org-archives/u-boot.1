Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58F2606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1EyK9a80;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WxMdIk2z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D9B560874;
	Wed, 16 Dec 2026 11:30:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EIE-9gUfaGRx; Wed, 16 Dec 2026 11:30:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C3CCD606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420601;
	b=Z6qAogmWke98n/FwiNnQz2hB+8HAEUW2aD1aWeXC2gWb5LDVJtJC9x2fUY+r/r6hdsXS
	 fo7j8mClc5LLUUgiuTeIua9ssvCFSVk5ZxqZcT8E6tZDweBaRaXodN1T6PvYamXVV4MFo
	 KXYxqKxsSyvk+Oz+DoVebcZM7AYukX8lfaU9Alay7o5Jno6kG/2Ea4NZw2A2K5SLujIgU
	 JzLrQuUYK0eGdoP3Q690clZbW68j0UbPogpqFHG4kly9xmYQeAVZrlQqrZa5onh4KJ6Gb
	 fO/Rawwr80F8L+CyzXCj3Kn3XewFVozxqdCXYzCpf/kAKWrdhZoRwB5HIkjiBFw7CmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BHBXFwD1mb+jsgUN6erZ4XLtw0wOk/2e+a+1uEVdwzo=;
	b=auqYphtceHXNkxl3ezaKlBMzL7zE5GHLwg5RIZPt/Mv25ou+QyuWRJo/KzqCd67knFlv
	 qr4emj2/6U8i7z0PIOQCOGN9SLgqPbsjXWz5QB40xIR4MBbohUq6CVinUE1h7pD8W1NUP
	 KO2dmW+eVi1mu+q6Eh8/Q++ZuIj1vgkGULew3SySr19JnQW7ErscoVDwIb7KvJUfJ1E7P
	 roNsELQGbv5/CddKS42eGR2FBOJb/0RpCbA3dofNg2jiIERRCj/M6uxXreAvZ6rqmBBDJ
	 2Yak5eL2qEQ++FmLNRZBnjfemKqCsW7nF5aWsCmSQxszlqWi9D0Jo0TZi9LUy4K/pVg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420601;
	bh=BHBXFwD1mb+jsgUN6erZ4XLtw0wOk/2e+a+1uEVdwzo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1EyK9a80lrKrYq9/pQbZmTDwxYIeXOKNTZuT8gOSU26L2J8WWWxU2naDHfAXx0v1K
	 hGqqiT54j0n1bwKqi4J8MCUV2vqaELIfssCYKlf8QCJkF7POR1lQdwwL3hysPauAsP
	 +OOe3u7tiNZ7aRWPiCKy57C9WKJ05kSAK8unCTshkTtkkhZNq7eHccXlXgz7Pv1uJM
	 MbTWvrv0tajCnH7IyQ1EJZKsIaiL/9tgxeg3qxtEvcODYcXVWXoRoRVtRb6mcsj/rC
	 +hmXg5gBCLXX7eleB5yCIEgVG52AGBoH9WcaEx61EEG+sMmEx8dlgGpppSbwngWJ1c
	 3Au4WcxoZvpeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C3CCD606C2;
	Wed, 16 Dec 2026 11:30:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 732F0372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:30:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 58C6C40103
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:30:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zId-GCsHducT for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 11:29:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CB34240180
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=WxMdIk2z
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CB34240180
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:29:57 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1471425f8f.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797420596; x=1798025396;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BHBXFwD1mb+jsgUN6erZ4XLtw0wOk/2e+a+1uEVdwzo=;
 b=WxMdIk2ziwIRqe1Rh60U8cwe1DiZ3k5q2kS4irdfnbmKPedyWvlqqvMOzHwdo1KKwN
 YUbiUSioOyIwpHLZq/pXLW2USnRFapRBV4w5O6yLRCSxHWs2v2rALIh0KvFKWvvDstBz
 qr7NDjt2dEHC/FFWVUEqytLCUP3g3wf+rQ/Fl97lGbsiTw7epoSkmrO5vR3F53njxqzf
 X4vbg1oQDQtXiPPc/ruSCHr8Nk03yFHA4KzqTiAApSrCCL2AJOWOijIV9rkPD83EBCfc
 qDjYKo83mcxhKgAySTD/aZXvdoxAnogJaklBSV2QzNPNMhbiR/4cYq3tZJ9Yq2g46li5
 ADNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420596; x=1798025396;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BHBXFwD1mb+jsgUN6erZ4XLtw0wOk/2e+a+1uEVdwzo=;
 b=O72BvyNLzq0i9J9o8w3AbHDeI1MFwnkSd3BXRAGLsNizSc4trwrQcI+RPGrPcSNjY/
 y1AfnHXL1c3a6RzrSCFJ/6JteiwQA46YfPxisK1B7F+vtu/8zX/CIvA/XNS21ybk7/5Y
 QrFiB/muDmaEgWAI917v5uQu3A6qz0AO5slKQWE3fStd9u1A3hzXlfGSgokcfZ/02ZPG
 +FpN2o5Tjj7ClJGF4fh63F1ViJ4H2lztloMAWc38omLk/bMkRqRB5qo11OvqBxNqZUKB
 4+1+waLC12qUnmvRO56ERDW1SZKqD2Ebj21YKAdWo4xaBYJtCq1X8ZNlHaT+Df0qS/T/
 SRvw==
X-Forwarded-Encrypted: i=1;
 AL+hErGNIHXYYgtxlGuGua6o2J4mlNr6EgG9nKwIILNnUiauBdnPcpMx2SXVxha/YCUqiYbyKkuBtkE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFmjQ7pcADXcJMo9CCHl2rG6+9xLHocnjuOyZYgvPrTNRmRS/nm
 cN3fTcLjQqJJkPeGK5KmEGPJ9itz3coN381jG6Ibyg6AZBlsTaO80jCpM0j1Z239zaw=
X-Gm-Gg: AZFdTZeQRLDfFQpLtCbAB0nQW24C0VVvpc+fuYxR7Tt5jgx3VvNs6awnnX+c/fKsEaC
 HaiaPUpPmo7Xhqkcroj0Dx8Kw3FVjVts4mEvw+HW//TOUEHMe9My5gDmScGaBqJ+yZZSOm1fJOT
 lee2cWtr5GrSE048Fjp04BjQF1CnxchMojPSRIUFa9gJu8XHJK3pZqk8biWL2pD1wvXRLNSMFr9
 uTfzNrhJfVW1jEhBHAa6EGHPq0zcGidpOsZKUIAYO306+bLNCagdDoEOQG7Odm76MjC1UvN01+k
 ExEYlgEdWexFAvDV939Zx1wXtZVjxhie7vBO3GkC2/L/oqfvEYK0ulhPfe4Saw2oUD94t34poS7
 oc93CoFpS8T64hfa67tM3dj0KDB9Amq55r69+Yr0/ATQsTyYz2YDmRwXfsJ8Apz601v50SYAkyU
 bZJQDs85OhPu77TVapUpIWId3UJIEP2BrbheDNaC3dndiv5JC/qYv9snXXJJ6nO2Dwrred4PbUD
 PgkvUyjMr3x+s2C+EoPj8HGBf9dJI+DMXxP0leQLYMN5pkis51cTLi3YNhW+v1hxCQrqzKSoegV
 nPh66A1phYPJk72D1KgGPVGO4xo6aaZQSsvBkdfZm+Q8s4CiAFdCx0o7bI6W1EgsplPXwAtQbZM
 KC7AvOg==
X-Received: by 2002:a05:6000:2489:b0:48e:2108:4d28 with SMTP id
 ffacd0b85a97d-4ea5bc7384fmr4419604f8f.13.1797420595114; 
 Wed, 16 Dec 2026 03:29:55 -0800 (PST)
Received: from [10.1.5.134] (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm4943659f8f.31.2026.12.16.03.29.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 03:29:54 -0800 (PST)
Message-ID: <aabd8e4b-576b-4e43-a402-1a99861ad7c1@baylibre.com>
Date: Wed, 16 Dec 2026 12:29:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] configs: rcar-gen5: Enable env erase on the Ironhide
 Cortex-A U-Boot
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261026-clegoffic-env-flash-erase-v1-0-18777abd1bde@baylibre.com>
 <20261026-clegoffic-env-flash-erase-v1-3-18777abd1bde@baylibre.com>
 <976abcd3-f947-4273-ac2a-97f7eb10f367@mailbox.org>
 <0e93d02f-c708-434f-8f9f-4cac16e393e5@baylibre.com>
 <31cb1345-a095-4afe-a2a8-3351be47459d@mailbox.org>
 <84a211c9-17be-406f-88a9-40c97401f011@baylibre.com>
 <9f331281-09e5-4a60-99b8-9aa3e6521ad1@mailbox.org>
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
In-Reply-To: <9f331281-09e5-4a60-99b8-9aa3e6521ad1@mailbox.org>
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

Hi Marek,

On 12/13/26 2:59 PM, Marek Vasut wrote:
> Are you still able to replicate it in current u-boot/next ?

No, u-boot.img now fits with the series and the CI passes [1].
So v3 will enable env erase on all R-Car boards.

Thanks for freeing space

[1] https://dev.azure.com/u-boot/u-boot/_build/results?buildId=13849

Best regards,
Clément
