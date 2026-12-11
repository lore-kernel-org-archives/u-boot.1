Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FB7606A69C
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 08:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HES8SgY/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kYDVfkPf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2AB760697;
	Fri, 11 Dec 2026 08:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5CMoggZKXLKb; Fri, 11 Dec 2026 08:17:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 234836066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977040;
	b=Xh74iqLu41n4DMjln5wzmVFGPvuDl6woHnJEKuF6Cyh47EaLhYWxVSoU15mrK9GGUg1v
	 wMrfQGE10uCsfbFWVetWuLrWRBrW6T0FtmcJiH/OmVfKkopfGSTMCbtVXNBh6Wvl7IHWJ
	 fHl7VvivGnf5+ONi1d/wqU+nRhQD0HeskVlmz/aKK4UodbLA5lvWCeYXzITzQW5Lw4vaJ
	 98KynENSVkG0bfxVSmjOC/1eUS2WRDc2l5SX5GAEnYHifeUQIOuX7KsoLAIaUPh0zZLx4
	 9qVNlgksuk0zWs/gsYR1VvOeuBYablaOkCV1MRSc8n5DSiWz5RwMB3Nw0WdlRMxVptQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gzykESFLzIDG7qZXR3QGEAVXZl8SdnsoGWOjr16iQd0=;
	b=FnSq+Ikzn9fybkbGTOVY0zLxeWmcqfKLLX6lX3W9Z4UpA11uK3bFvzCNgTOLwAoFKBUv
	 2zxLECvvj/+1tioWRqyOi5oJfjGifh725cjd7tR1u5xTJ2FZGQ9y32siMfklj/w5c/8lk
	 Aj9VjjgpnByMX6U7D9YScbQCOiHcP47R7xOCkAbk+qYWEzqGxHMoedTPi+aV1vsMrI2zi
	 jl1p4+sqvP3t92oXJxdPW0lrci411CgcLMowKNe6G02/KxuMTkb2K3zCZHUwzTRFHXBAu
	 1igAiAeFLsv2jliJLFgyY4FJG32u64Er5oasodXy+idUphMaCPczfY/7o8/25n9R7HA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796977040;
	bh=gzykESFLzIDG7qZXR3QGEAVXZl8SdnsoGWOjr16iQd0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HES8SgY/RgOIE0I/QoE5BlgY7iqNLzSotDMTbRtfT6PjGKTBM1lwFeGRl8jvUkQ28
	 4vuk42Xq5/hBt/HqdtvqrbZi40caWa8wRyXVFgMXmjAYuTP+bsdl7OD7GlgFCIDgkF
	 L9izWlLEd93sFEUxPIplWWLZLqw+As5hEU/Z28k3/0YXFHP0ZEuuYWo7NRu61BJp/S
	 XKxy/JnMATSJbNPUeSerzbHK7FjBn3r0DN3S7tII/p3sqgszEsX1VgFQR2aFzCi4pJ
	 SKuJ2F/TR+oOaX54uvrbelQx1/3laL9poLjGGvkrqz+LmahX+KFUZIk0LxceypIvhf
	 VOdXOMpISvH2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 234836066C;
	Fri, 11 Dec 2026 08:17:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EEC1372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:17:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 307F680A83
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:17:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gS9KD4Jm4nzw for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 08:17:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 39B9480A06
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=kYDVfkPf
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 39B9480A06
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:17:16 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4a358881793so340013f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 00:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796977035; x=1797581835;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gzykESFLzIDG7qZXR3QGEAVXZl8SdnsoGWOjr16iQd0=;
 b=kYDVfkPfgSeFv+tPpLi7i8IQROTWCgk0AjCfGzur3GiGtBvsrbiDEkz1jidgOwMCt3
 nFzAs7alfYnN6Z9rSXLB0bmJIJ4+yRdEejqYTf0XPnKYgN6xcsras5s8ZhCW0ZZdY8BP
 8X30Kma02Y0uf3zTCLAcYBcowfnpT/3Dkt/Gcu8w0nzT9KtP3jAuZQLlo2B9QEm8eKwv
 fRlKe5Uwl95n9DCDJP8SwdgM58v4CjPTND89kPJin5Jnk1IaqpsLM63daaJfjgDiML/w
 Kr/ohkUgOZYSa/ILGC6d2EhSQmMCa/DEvCS6Jn7ekZdOWQGQQlNhOszfB99hGLvs6bWa
 IZsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796977035; x=1797581835;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gzykESFLzIDG7qZXR3QGEAVXZl8SdnsoGWOjr16iQd0=;
 b=LKXXy68r9dy3axIB5JtIXPUfRUSzlq0ufsfq47ARzzaC0vuLTWE2vFpVIxMj4bgHbs
 HYS3nDVJ2IR6Ip34WiAQh52K/eWpVpYf0zNrXJa1gtQts9eGQTuIQrK/KvOrUQYOes+t
 O90YCoLHJb/uDMyE9BtzQc1QAXQtJKEs7kzyG43LJ00wxOgp3e9qSrSeos1Aud4V40Jk
 Ctj0db+tK69W8HebDqI0FYyQ1s2cmzvwjs6+K2nsHVgvxizogDL9ifHpHCL35ER9WmJb
 jDIYRJurXNhzrdcWeNbq1AAaZIR3R5DPCG2inpVcJ/CfeRY4qv3nJd2GlSRPEEhf+9wG
 iI0w==
X-Forwarded-Encrypted: i=1;
 AL+hErH+qdTyaG2MGMI+SjGMyUUX+FzQIADgLsgdwmVYmCdR9RXi/LSZ9heaKlzeR7mggpirvJwfTWk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG5LQgBP+ymAZcFxa+8bK4EKq4SEqDCaahbfhMguIw42UjrpaTf
 eW46N9cR9W7aETROZ0IEVqkd2sGtVo8+Zsa7VvZFamZyFHanCUlQ+bAMo8dKqwWJn64=
X-Gm-Gg: AZFdTZevd26AYSR6SiHyXWuC186zh386bvvJwE5tvPInNxEFW91cW65Q5mCQIANC8kc
 uxLspV7OvxVDnPB5ebzOr+UGcvo6+TeFQXXJokwiNRQXHOmKuFmRag7lcyplsT4OMUhHKZy/daB
 9NzW1PO+uO/OIBovk2EssCEnAj7NCqLh++/gpQMaq/G7xh6r0eZ1aRmdt9d51qB4OxJgv5iwBSf
 G1yk8huuSFc+uU6RvsaqIRuBcbui/wa2baNDNqZ260cCW8l4HHtplq1WNjNOywil6z5sYAcxbF7
 D5GBy2OEPkgOQudbciUBplpgL7/NK7HsEznoICllYC6FWRbDFY6CfrF+OkA47wB6atICO3S4eiH
 NTzrrajjfGC+itnViVygckkQiYzgVzzk/tfMwp35Q4Gr9QgXHGmNFclvT3lXqulrN4C1nmuQp1m
 9ajRd6CoMErdHaOYtGduKLlbr1DgDUEl4JfAG1UavA4igc+bNnGPovk5eGGGWbY14uwEpwLHhi3
 K5m9cZhbxmznGmhKcue/KbMUAx/qDXg5tVR+dfzQxXSa9ORaQBqkMCaVc/4aYGS0G3z1GTKET/k
 Pb7idLI9xKEONJhA6MjVNszWCxWxAp5rQ9fWUvmJKgQ2rxVKfY60UJgzXDDm2PH+YKMqW4b2V19
 bFVAaPFc=
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id
 ffacd0b85a97d-4e33ea6c49dmr2013382f8f.26.1796977035044; 
 Fri, 11 Dec 2026 00:17:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e342fc23f8sm4119853f8f.51.2026.12.11.00.17.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 00:17:14 -0800 (PST)
Message-ID: <4d2ff49b-9507-43e4-9c6e-94cdd392f311@baylibre.com>
Date: Fri, 11 Dec 2026 09:17:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] buildman: drop unreachable code in determine_series()
To: Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
 <20261210-remove-patman-v1-1-d1be3b14b16d@baylibre.com>
 <9f85df95-65d4-47c4-b765-f44b0594ddc8@cherry.de>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <9f85df95-65d4-47c4-b765-f44b0594ddc8@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,


Le 10/12/2026 à 21:32, Quentin Schulz a écrit :
> Hi Guillaume,
>
> On 12/10/26 2:40 PM, Guillaume La Roque wrote:
>> count_commits() never returns -1, so the 'count == -1' branch is dead.
>> Remove it, along with the has_range value only it used.
>>
>
> Separate commits would have made this easier to read I believe.


i will do in v2.

>
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
>
> Thanks!
> Quentin

Regards,
Guillaume


