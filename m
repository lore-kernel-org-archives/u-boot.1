Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3912606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 19:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=07XxvqBy;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nHVHVCst
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1CA806061D;
	Sun, 20 Dec 2026 19:24:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 975EODGI_9jl; Sun, 20 Dec 2026 19:24:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 538586061E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797794670;
	b=Rm5VxHTSy+3b5IJGB3IePjBpO2LGZe9Yt9uJlNw43+84F0SpM/3xWSO8jER+AICALDjr
	 t9bYeKOnTbX7viuHEX1ORGpc2zWJOkCG7wLKPzoQnxUOA9sRGWDsHUzRzRFAW+5xZqcd7
	 rkrlco/ixR9iGfsSIbf5HApHvxYEFgWTScYQzuruQFuJuage64/GdeSOay6ed4/zh531w
	 7DDasOUT+LdVYpdWfFpuPXROyJDrr7c+/KmtDgeGJcLskzS0q8Gxt6cTmNZuFGrH58Kns
	 AJ/ICbYL8iPbrGAUuYw7DFuRDjRotXP6OpIDjJYs0ieQPd6L7O/nYBf/BljXtdUsqgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797794670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XlHb/EyQNgtODiUO5mqpxJ0rTlRaQRVuIgSQCZ6vZmg=;
	b=XHqOZB0DC7xEZzYd5FZXt/BFc1n2d9A29gnUdVlNVtpDqJlbGDwN3K6iaZsqpT2rAzJY
	 ArN5lQuYLTXn9nyftxHnBN4oDbspxItBUD66usofDr4firJ2cYLs5kMaiHds8lHReUI+y
	 a17B6eDMpiVtUCSQRxGG8oT5u43eyrQrR3mFqHch//bEnbgGkXOjCx3Kiy1ghfv0rEVQI
	 0gquFzxHafwGPxxGm/VsJGmyN8V4CuYps7o7xbL0IA1vxLXLxDiRswievYAS9OvTg1s/8
	 AaKey5sR+VgyO6SUxOz4phPYssL4hB9Tu5Z6WcZMhUZax9MwXM5xUh3JUX6p4gLNCIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797794670;
	bh=XlHb/EyQNgtODiUO5mqpxJ0rTlRaQRVuIgSQCZ6vZmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=07XxvqByP9la11sPKgjeZXHQWgGp5P5wQOcGJqgqHEEkYlNMrQiX10ZIDXdsuYcfQ
	 gv4puQfhWzUvOGfqhOFy+RK3UyDiLRkrZjnZXq2YJh086vexqARO8Ck9XAnBUV5GQi
	 r1VgK3UGR1gZE0UgVpHOR8+CKiGSeQbHr2cB8/8397Cjr0a6CjibgyXEERa8bA24dP
	 VSVD+XHx9SmpiC1r6EXG1RYQ6AXPW1MaARXMBzin0yVPmpz6QrRvdkmVQGABs0fy8+
	 g6TTc3ETX49x4NWFnYrWiPl6xub1bRppZV4LhYZ1w+rmT+MthUXaLwCVPIirzojBlO
	 FdSd+iObGX95A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 538586061E;
	Sun, 20 Dec 2026 19:24:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 00DBCEC9
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 19:24:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ED05B80DE8
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 19:24:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AWhXSukgdgWr for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 19:24:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3545080DE7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=nHVHVCst
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com
 [IPv6:2607:f8b0:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3545080DE7
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 19:24:27 +0000 (UTC)
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8e44359a6c7so1503473b3a.0
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797794667; x=1798399467;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XlHb/EyQNgtODiUO5mqpxJ0rTlRaQRVuIgSQCZ6vZmg=;
 b=nHVHVCstgJEIoEnYadRLK/2+cDLEi4MZsANqt5Lx5DXX9/DjkRDDXfN/1Zdxl31pqx
 e4KzhXzg7lvdccQEcB81G0SRVPZEt4vX8y6dLrXvQ5tnZjRfVvD3v9wdXXoxJj5tRboy
 5osCf4cXZ7OT5+L/3Kakarpd/Nrr5bIrk1CqcoC7Il59/vuKqrHFZs8t7LRONa2UJZIb
 toAnZkGL4L0KhvNG7j1o83Bmr4vEdvZvrNTbB/ehFlZFpchbMiknU4xp7PoNIi6WMPSd
 dzKW7DtLFx/+RRPIFteXCnjHbjVcWqkpJ/e/7I0snIVh10mFIaFL+5fS8CQ2KXadBXwM
 G2IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797794667; x=1798399467;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XlHb/EyQNgtODiUO5mqpxJ0rTlRaQRVuIgSQCZ6vZmg=;
 b=JMfrM0iNp+8/J70BlBXrG8noRGBqOiBODYonRgfF99LhLjfq2C/LsDXqHFlWe5JsEL
 4wcv+ODctId8VWCZnSM+QUipSCGABhxoYWuo+3ncbAK7vhrS88Tlo30u82rnf7VM9WP5
 EnP8tgDGHROkgezKlZr9YX0e1OdnbM4GOiPI1RuYdQ+U56XnPItGd50lYMEBX/X/4vh+
 /GkpFekmm3BfwnD1ITzhV0VpoCXpY+3K2kHESKgTspvZ6DhmKZCWcsBldSMJgxbitG7c
 2+pXiAby5KCQFxU0jq0KLgi0sxO0x47mUWPsyWPYY0J1frrWOjD/hNeQ4i9I+Jh81HCK
 vt+g==
X-Forwarded-Encrypted: i=1;
 AL+hErFzXmdCl1P8Jhl9agQgGhjChlU0kRzA7WS+ohrDrLBilHoMsMoh4b6W6AqtVn+ZztjeDxwzgtQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFTo22nfAh40uN595cEVuTIP3iZe+Ckg4jGuuAAUNH4odaKryoV
 OGGVNa+vMs/eRFPhxceG8t7zmd5xHtgrdfV4kgfib0QMLpdyQYJ/yvRRksI+sSfAL2k=
X-Gm-Gg: AZFdTZeVxyXkHH7mdSYm8Ou8uyquSKNfIRvr2kfE1acpGUrSCEjigcfOebGCR8QDl2/
 KyBMKgk0DNhgAAEcvBcEGmm6AZ57WMUvX8IAE8Ff1BxcO1vKhDLTU9LnP8Z1uLu87CoN4X9G3zJ
 h5SbZhP/4yd7Zo3Dr7Eb3cf4WRZT+hRs4amlDjtky8bw/Wf0TZchKgaqR/BbCl5FlfTeiuT86OY
 9elf0oOXHxuhXtqz8fV1z9Nj0c57+W15R+agcwoG6KWmCUpR2aZftjec9YD9B/gY0P5DmIAdfsx
 9LrjyEIyusxz9sOO5wv2G7LEfvlUz/0on0o49z6wyStlezJdU6NxEPtx6Mms/rhUqXLDlmWVOJ1
 liErsJPR7eFgKpy+rxQaEzNf/ZuuyB/sxxzqB7IazmHwymqcphRPuvjC8J59tzAKcXnNRuVhFcM
 EEFpG105oEz67XfjeuoBo5bHqK56VjRD5TrPRtpuHePCo1eJNQ3pjufzb0AALQBPVsCr+iUqEWF
 FoCBLM+ZRTqA7TuvJBdMA7Aq+LPszTwvcoCX/TOKRJUaP1pB//X0btM7mf7Q3+zpvzXPhOccF3Q
 p9cLrU1ltFJc6wHUFddPlcVurOILqRig5oYpfSJsR00UrJyg0/H45LT7/kdX0rvGKilzAZx0R27
 k+1NAzHeGlbeDD2wSn0PPmv8/7kldkPcHcjfxbdioT6TkXwZ158Vm7Y25
X-Received: by 2002:a05:6a00:430b:b0:8ef:8ba:76c2 with SMTP id
 d2e1a72fcca58-8f246dca60cmr3803335b3a.50.1797794667133; 
 Sun, 20 Dec 2026 11:24:27 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com.
 [34.82.163.115]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626bad5sm3577924b3a.33.2026.12.20.11.24.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 11:24:26 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Bart Van Assche <bvanassche@acm.org>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Jim Liu <JJLIU0@nuvoton.com>, Tomer Maimon <tmaimon77@gmail.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] arm: npcm7xx: enable Cortex-A9 errata 794072 and 845369
Date: Sun, 20 Dec 2026 19:24:24 +0000
Message-ID: <20261220192424.2194272-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <29fdf00a-6084-4674-8317-8af53e4abefd@acm.org>
References: <20261220104649.884128-1-william@wkennington.com>
 <29fdf00a-6084-4674-8317-8af53e4abefd@acm.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 07:22:07AM -0800, Bart Van Assche wrote:
> This is not the right way to send someone else's work upstream. The
> right way to do this is as follows:
> 1. Ask permission off-list before sending someone else's work upstream.
> 2. Keep the Signed-off-by of the original author.
> 3. If any changes are made to the original patch, explain in square
>    brackets and under the original Signed-off-by what has been changed.
>
> If you would have contacted me before having published the above patch I
> could have told you that this patch has already been queued on the
> GitHub "next" branch as commit b93210ed5f54bd80c4f42c451731613526beb517.

Oops, I had a couple of patches going for using HEAD on the 7xx and 8xx
and didn't notice that this one slipped through the cracks without
proper attribution. I didn't check the list / next either. Will be more
careful next time.

Please drop this patch; it is superseded by commit
b93210ed5f54bd80c4f42c451731613526beb517 on next.

William
