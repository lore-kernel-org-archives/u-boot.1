Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7A5606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 20:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ounMJBtB;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=d/ZOiYDk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 692EF60822;
	Wed, 30 Dec 2026 20:46:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QzLu9hget3dw; Wed, 30 Dec 2026 20:46:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C731760765
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798663608;
	b=cvfxcGw4wRCFnlgq+Cc7byDot0vlvgI/n2YHuSPiCdX7MGA6Um/tSnV+WUJFprvGEd9f
	 4fl8dJlAW+K0ACRLyPQIV2WAPLcZE8jGTq6IMswmne8LvqJeYQYb86q+hb6PlVR41wmRY
	 luwlLpxG676rYNOK5zrOr90kgMxKJxjZoOmxQwWt7lwN96y0dCaw1i7YJ8wRJ1E0Y1ZQ3
	 9d+Eu2XXTp7mI5FoF88ZZj0/GkOc6gBUBCHaWeYDCzey1Enyj2dCqvEdPyE6QtP9LiVFz
	 yMQsDbT4SJn8xkGxsT9q2lfokNkgXBCGQZ1fLWI23ftwoxVERmr4VyctvrSmZPOf44g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798663608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yXdBVYnMue/ouDi7LUtH1GqryukJ5UY8JxETwc3qZzc=;
	b=GoFeDaKKbT8D2HoXCcARhFfuBW0kOC+bSAxWmfZHAs6igZPMzwvLP82NjadHQ3+MO9zw
	 ZOxiM49iQJA89tfCWIYVFMhsKF9vXxyyPES8F4dzfum9yPLyAGEc36nA0ETa4ZU4xaeuK
	 2f1Fm16TNM4hUpQJdhlapQ9ffk8hXpU6iuUdHRmoksVean9JMC2c2SSp0MTmKlkt1A3Z6
	 aHna4W1h4gKaCDIbDVLARfwEBcpogpO9dkpXcLJ19ypMjzcr+ADzOzQK3LEicI4XV3kie
	 NRPTE8X+ttj7iQITH+2leDk6E+2QgCwitGPLmCh/GmycKOSrOJPH5axohlhHNt7bK3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798663608;
	bh=yXdBVYnMue/ouDi7LUtH1GqryukJ5UY8JxETwc3qZzc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ounMJBtBrHctLd3SDdTjeO6wiaA+3U36NSYwPZfrq9bPJzgPhOErt6r8AIJ7r4G8E
	 p3teDawZhIeA8WuxaDAkPh5QMzN9t14groJTZ5XMpPJSicEt6y0Fv5WR0a533fWfZG
	 X1RFj5u2cBzzucEmgBLXdPtMYC6RC6Q9YvMUl+3l4XHvJQGxE9k4S7yYAIyWcmSzTX
	 YZAHCDQcPUOv+NsS67UqTHQGQ0peVOk3YQUs475SrMHo11l+ov4aGwV1n+wTwcLzoO
	 5GNVGUv4zc7yCejGEoJqGgI1r8heuPvxO1F/BskdmjAfxCTxe4kTtExcD+PY5BzC/V
	 hIS6biNjONN1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C731760765;
	Wed, 30 Dec 2026 20:46:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A2AC23D9
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 93546405B9
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G0hv9fD89aPa for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 20:46:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EA53F405C0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=d/ZOiYDk
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EA53F405C0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:40 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-8668ee26fc7so4100112a34.3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798663599; x=1799268399;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yXdBVYnMue/ouDi7LUtH1GqryukJ5UY8JxETwc3qZzc=;
 b=d/ZOiYDkoVl6VIWd+V/Q3sVbN2W9Nw8LZiGp1ibzdOg9S8JchJaRxn0+ZQ0qVFcYwW
 MYjJEw9czSWtg1Lz0HCaqCjGZrrBVEp8twqxncMFtca8lLbgItPp0Afu7Q+lS9YV4JlQ
 TCKToWwOUaGYwr/9b0lM9zCnRiCxSLHcfVPYE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798663599; x=1799268399;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yXdBVYnMue/ouDi7LUtH1GqryukJ5UY8JxETwc3qZzc=;
 b=bWikqEsb4v0ORebW1O7uxvXK0fN5j7jiNxTnPHufBNltefrY+tzGM2p3VmN4C7Calg
 /G5h2Sn12xSTXi81RNwk0bg7nACfsucBQdJwGbRG6cC/7EMT7kJi1AY6XA9sVnLqim/L
 Sd96phHWiWjFPllo+YjminECK4rkrtWmtnC8tvZRHwPv0chCClMxiFfS05eXCD+2yOk/
 3DqG1lznG0AejNhLOIlhBVaU67aHOXQxyu3CVxweDyxQfR+F1i79o95nr0+2GA1lxjnU
 Muee2zXoRXDxvwHd0f5oZt7++3DG0NjMjCifPLK/jW+LVS1TCSVr6UVfxgOBZwVwMAxm
 E8/A==
X-Gm-Message-State: AB4q+uGdbL1lnnhbxYYllHCZNiAMDUj4ItnyrDYrnC4cIwrwUhdGNgDj
 62G/3S9EqKQVUJgGUwldRFUWEq+jQzAq4ZEv3F7tW92WoEwgjAb5/nhehSxX32N2zgQ=
X-Gm-Gg: AZFdTZekqlIOKqifU2d/twFfJlMF0mklJ12ZpmuvpLRJkNgcvDBWdOLEamW6iZ7qNTU
 r52YKEulHX7qOOqadOdlYsw8S2uJ/P5W3pSELOPjw3XqbpuaZnOFxbyCulfD87SKyj+/IrcWOka
 Oo/tQmmPxZ06A0exQCZ9oA6ef9U3k6jI7gh8he/qOpB/HbOwP4+qmjGBFoHj+iTuu4TVYEJMHnW
 cfezGt2knQy1Zyhz+4mYYSkwCPrOxTUZCePj3mzIDjzy0X4+AIl6X1hH/Lqynx0lHq+kTv/FXu7
 pimo+zeivtIXQ9LDMiHR5dEMjbPD20SjTAv3EGTgydusuhvXiE933mCCN212Q5edpvKqJrcbgXf
 Tjxl+7HdAaba/k4Anq35X3wf40oiWLTfUdvMR2ZRUZdcVgvDVoiY9aVM25VcRZTsu6Y6XVSAjrY
 eYnLHkJHOAEo8Yqw4lxh1vQumS5khIZjbtaiquO0my3QEj/idxedcVlT2qEZ12L3WrkQOX2FQiz
 gVrzirs5zM6fJstntz4OeQeg6sgsOKKqztXDL2xOXklxUVOz6NfMx2Y2Pangwcb/xRZzHQAeJA3
 kt9IfqTImBH9N9xTThC4vwTdR75HmIU0DhuZb1zLFbK6ybZWMDThhvVqdMtsQbx28eSCG6IvsOF
 9H3bLmQ8FZBfqddF6LrEAEVsa++HTtoXXYRd18v/h/QAPBlke2Bd+FPU8KdQWW4lyOKGJIVsxE5
 vmbzyKurHkNxBxJGHSt2l99rdwhcMcs7CA5EbntYYPFgEtgBBDgDQ=
X-Received: by 2002:a05:6830:6809:b0:868:7e67:6bc4 with SMTP id
 46e09a7af769-8687e676c0emr3346280a34.5.1798663599572; 
 Wed, 30 Dec 2026 12:46:39 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86853f0e304sm10034983a34.13.2026.12.30.12.46.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 12:46:39 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Theo GOUREAU <theo.goureau-ext@st.com>
In-Reply-To: <20261217-upstream_fix_button-gpio-v1-1-fb7a99d5547b@foss.st.com>
References: <20261217-upstream_fix_button-gpio-v1-1-fb7a99d5547b@foss.st.com>
Subject: Re: [PATCH] dm: button: bind button only if node is enabled
Message-Id: <179866359881.141134.8608425571256323735.b4-ty@konsulko.com>
Date: Wed, 30 Dec 2026 14:46:38 -0600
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 17:56:48 +0100, Patrice Chotard wrote:

> Check the 'status' property of GPIO buttons in the device tree. If the
> status is present and not 'okay', the GPIO button will not be bound.
> 
> 

Applied to u-boot/next, thanks!

[1/1] dm: button: bind button only if node is enabled
      commit: 7c8884ab97f86d1827be2cbe626ace9d6df40645
-- 
Tom


