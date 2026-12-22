Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32EA606A681
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 09:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OrYBB5rG;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ACG6E3h5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9CFA80C53;
	Tue, 22 Dec 2026 09:08:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Rvx0GULCoOZ; Tue, 22 Dec 2026 09:08:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 289FB80BF1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797930512;
	b=TwapebiOw2ldCsuee/BqaFCE/tGZ9WpaM5IuPb6mkEG0SjmnsdSAxgoWsyag801sCvIJ
	 ldYZQOiaH/Ijz2Dgejxzd5FoTvtaBqsQz+lVq2Lh846MpQpriJ+EFqZDDvVjfglJ/pbcj
	 Jc1FAp0Mz5apyHXMFNK2WHcbqZeV+CBTsKJ1wi0inDuhDoa96lqT1bo/Sei07E/pKlj2w
	 KJ9oonoa9LX4AxfEVwfv10aP8ckXt65G3bmgTEttLJY9FY+OvMc+7B33NGVpwivPIC9Ln
	 0s8NenUpibzO65XF7PbRCtxaUKvCdg+/L/goU/f0zV5LOTbYO/3p3Cj79uD0J29N04A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930512;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vvGx+qrh6u+ab2zCFXQ1KbutoNoA1lrwA0o0zAGZFD0=;
	b=RGKgFmlKm0RgaM8iQxxMH+Qv6uWCGplemQLWuagOsUBovJNQRlDEuJDRQcWgzTrm/Zdp
	 6iQlwTNrzu2RGuvLKdKVT1+wADLha0KY/dhlOC9w1hUuuZ7hUYwjcol/2aQRMN6gOodGk
	 7pApBeVIUBdQOxHEWZmOKt8edSat6cdhK/1f0RYMDAmsRHQO0/ILZEUhkgeTw2r7edvlU
	 e+0H/dw2HHRC0OhaOOzi5zUxj58iAgpLAkZP7bRgebv4gTYF4R++eyPNDSmCxkw3lM/KJ
	 WK1xKoKstrK4MoJfyArZ6qEYgfZ8SkSL3/CNefV5yoxzYMdIGUzdFscHZwY9oOKV+bA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797930512;
	bh=vvGx+qrh6u+ab2zCFXQ1KbutoNoA1lrwA0o0zAGZFD0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OrYBB5rGpnz8Nxz3wurgviWFnsqsgIhJ2DKVQ++lvHp2xP3QXoZkt3BWKnMdeHRvP
	 4RQwqsj3RFKe550PdaCj93bqXemWHiAUGB4IBL+FM5DLXNYLzQNaamzMl+A68ycY6r
	 tMdMgk3GaR05kSVkaBHx7TuBjKAjBdV4jcWg17XgzMu3XAdgvvNA2VUO9L+VTlENnc
	 HXt02/OvnC2fJCnFOc1VUrzn1PJWnbXQo5u6vXDH4aXFYN8HtiOoZsDY86gxoYHK2Z
	 Fscd5a5VI1P8LLSbdtcXv68Xiw9ZxjJtfUQxbP//Nrz1TFFB48dU6iRnJy4i8k27KW
	 t2uL3Ya/9ny3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 289FB80BF1;
	Tue, 22 Dec 2026 09:08:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8179ABF4
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 09:08:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7E0D4403FC
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 09:08:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZzhth4EVfDe for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 09:08:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D9A9403F0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=ACG6E3h5
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9D9A9403F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 09:08:26 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so3754995e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 01:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797930505; x=1798535305;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vvGx+qrh6u+ab2zCFXQ1KbutoNoA1lrwA0o0zAGZFD0=;
 b=ACG6E3h5WHRgJGQC8wqOSdjKKR5DzZl/ZRiaSbBtFqtBetrC3A9RSiUPg+rQL6ycXd
 Wt57IqkjpFBX61BsVduoYXhWUw1jrjcnWiBoie7IvZO/9gWqp0AfTDAgybMnqhX+nDJT
 FyqOjs1OLa5Nr5OeayQItxy1o6gnRydLIJSjx/28a2iMHuEC5VQFuKn349UFM7eLLHr6
 D6rZ8XNK4MjG2f6Mze1nxMYBe14E0gFlEPCynUMQlBhMLGRbq9VqlnPeKId56LuJx6Xu
 Ofc3x/y6I3EcfQdjJJ8x74IKVWup6GqGKQj3sOHtwwbAAL9JKK9Eh/AJzZ76shdZw+Bh
 1uKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797930505; x=1798535305;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vvGx+qrh6u+ab2zCFXQ1KbutoNoA1lrwA0o0zAGZFD0=;
 b=i/KqyLAdHHvLuuKZJdpfyRcyCShW88KhuIUoaNkJ5tFhZ7ZO1noZxK+F4V8QocRB/5
 TyDrvTgdTUGMxazRJHH//mqRfpSuoIHjliM9Tpq3OwUmqrqxLGu1WwurlBmSX1UmXAqx
 1LhwBrp/UIHFTUH9YQwQulVSMdkl+IKTo39tevSp8rw+O/+mxtDqGy7j2xMGsgg2Sivq
 qauPI/WzsxQplryTrBYyx8EnxlHU6aC+Tpp1bZ9dkkWR55nJ6x33EJ8kkeAGsHjOfBHi
 ZKKENVA6OEthJGVZSXOCAVZ2+NuQyrcNiA3XqC9Hpn14fXtnfgURZmiEFpHxs69lAGgl
 xSXg==
X-Forwarded-Encrypted: i=1;
 AL+hErFer0LYW7wKRN1Yz0iVXpdBbWAAmkxuJrozgHIzbQ6mAfwVnhI8I10hlQvFnyrbk12aGrzBUHg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEiO6Ds7Z9UpSO6AOwjcQ7fff7txjnv/UWDApDUFueCVgBro6xq
 APujxRzZ7xXvwwBBx27xtI5BqkNKePCrxfqeKE+SXysu0bOsOtfSTwMW93RwxWxPLS0=
X-Gm-Gg: AZFdTZcrAZjAMaKuQlrrCgf8vKeGEleCFss3wW+HleYu4pA1be2AiZq24Jsezt1J9fw
 2DH88mV7m6SyKsNqovV1FYjT5P00Shisk74YcOe/l6EAK/b5y/tu7Rd+9RA8d8Dq5otaABZCdUm
 PPIH86KpLPMlM6W+l1KX7eGl5s7VQbJNqYGq41N6mbM6oOVK18+HfJbp8zTIX0hp6MA7Ztz1fNi
 5RrNyVWIVLldDqBHsaHXmmCvxBtLtzfcrMUtVgWM49g5r8Zg+IfUqgUhDT7ARL15I3QyfweFnu1
 n7b+Ixjk97IxXNrlsbawSv2CMUxkOq/V4udHBTJ/LIfZxWaUSWG0JT4z9TA1t8R/ZiF8gI17cJ2
 rOGUoWpIwew0CXVAbiuzmgm/Y0fQ+66hrH2pq+u2AD3a4ZjTHAq8i697zUR/QvmH0qFyRlj4DiW
 baZmyrilBVNV/D7Qp1XG4OS26QZU3HCMZPuG/G7rpHso3T4q4LHt8PPwenPVJCh/ggQnqMSTm3R
 BcYbFyf2vT9Y2sU0es6/6nD2PtVJ0hMrtk7liNIbdPDJutgVopmfRN3h19TZYoDA+cjSLIScEEz
 e28tTByhId8n7kZ8bXadQ/haBS0CkAE9ivJ3TYKweyyrVgvHk1quHNNnwZsIxeEFSg/X8j6zLIF
 zdlbj3qgH71+x4ZiH9InhVxeVFGjeOt5rM06nzBKkdpAGjtTZRp0Azj1tYCXNqVu9IlqzZlXQbX
 /MKh+FBI+xX9A=
X-Received: by 2002:a05:600c:3b01:b0:4bd:b82a:3f3f with SMTP id
 5b1f17b1804b1-4bdcf85be4bmr24985825e9.3.1797930505035; 
 Tue, 22 Dec 2026 01:08:25 -0800 (PST)
Received: from ?IPV6:2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb?
 (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm235223315e9.1.2026.12.22.01.08.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 01:08:24 -0800 (PST)
Message-ID: <dcf98166-d7a0-43fb-9a92-43bcf19aaf53@baylibre.com>
Date: Tue, 22 Dec 2026 10:08:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/8] env: flash: Add env erase
To: Bradley Morgan <bradley.morgan@linux.dev>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <66E5322B-4E5C-460C-BBC6-557BD00B22CA@linux.dev>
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
In-Reply-To: <66E5322B-4E5C-460C-BBC6-557BD00B22CA@linux.dev>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bradley,

On 12/18/26 7:44 PM, Bradley Morgan wrote:
> Series:
> 
> Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

Thanks for the review,

> Nothing bad can happen from this, right?

I think so, it is mainly a rework of existing code with some bug fixes + the new env erase.
*fingers crossed* :P

Best regards,
Clément

