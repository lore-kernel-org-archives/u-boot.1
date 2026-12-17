Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CE7606A333
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IVuaSZ92;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=g024Tc9m
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19BBA40D54;
	Thu, 17 Dec 2026 20:08:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0t_aAS8vrNSR; Thu, 17 Dec 2026 20:08:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 74E3940D55
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538080;
	b=T1DxH/iZ25V0el2Lw1zN/x84ijxyhiMUGVKp4ZJGpHqsHHG52zmbZsCs9RRaiVG01eJW
	 ECOeb445bjo31AGOGWwosVleXbfRp/F+IrUOHUPL9bvsZL8a/eR4eLU9hV7dnKM8J8nrO
	 bfTRWZB9jICX/fT9zcdpv80Xwr+ouNVivdNQgrShPBE1sdrI0PS+zQj1OzKIgELgvNjdV
	 VSm5vlhu4jmSmpDFOLt8Jif5CHjb7WxYO6r4zI5MPmK31nUr9ilEZ+w/SDV4DBuxpaxdR
	 d8OOc/4vANsxJmJ5/eNVP+5D7g9lUNtdECuLr/Z34iHv8qs6Yz7dw9sPudzxLnBbA9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2IIM2mUBAhs69JATyABU/7E/HU0nKJjvICD2mvtEhS4=;
	b=Z53+OY0hEZVau8tukFn/z2TMiuSmpauhbBQ1orr+gmVO1oWQEI3xxvjL5nQ5Sjwq1ada
	 21tadI057MDacnTmOT22D8JkZHXtE6cxubWP7L9p4TeknmScpxED6foAGj+XJfvnAzflw
	 ojOwDZxD9Tn1dOW8wxxtxhYnQtMUF15fStM6XRqxwkIBZ0s82zsy6wWntjVRPHoj/2kUz
	 CWP1tRbLNTzutS+fuo922y2aN7tLe9YGWCx6p+eRIUxE4iKMoA4BVII2VjLVp/RZPr+qi
	 +FJ/KOJg3MqSQDJbU0yzr8GPfTBk4mV/fLQwYZ/LsxB6Ykuf/SVA6Rmte5vGk15KAZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538080;
	bh=2IIM2mUBAhs69JATyABU/7E/HU0nKJjvICD2mvtEhS4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IVuaSZ92ZkrypLbInNkBh91MugDiUqw3hMsEVfD8zUK6NYqDEAEKqsIn3Hpp5NbKG
	 iLpFoAR+G8jQpzwzzN6sXdaxOsscAF4RkwSZA5CbFS0ohZthZJOYWq4gr53ATfHAH0
	 CUglsyn2NJdP9e2NwvValpFq2mi90Va0gNqusU8U5p2GEbbTEiiVYdprBu7xRSTqWu
	 pVs22QPFAH4JsRDMfQYQstwxDT3+/Q+XfXrq1Bcl9zq+037if+PBRA4QYW4vqYM1DX
	 bveBE/+ZRQ4HAQO2vOFltoM83yirOAk9grd7ZB3Qp0xYWxAH5PC/w5PtSc0dVYQ4wC
	 WFSYkuKIC2+Fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74E3940D55;
	Thu, 17 Dec 2026 20:08:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6393B1BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 11C4C606ED
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wXE9oE3O04s3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:07:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4C3ED60F72
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=g024Tc9m
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4C3ED60F72
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:51 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-4ada9579947so710315fac.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797538071; x=1798142871;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2IIM2mUBAhs69JATyABU/7E/HU0nKJjvICD2mvtEhS4=;
 b=g024Tc9mp0yIAY1+hhPvjpstflkWUYSdS5I2kOxEsBIy+tDSPOAH/LSKko1gfTsLUD
 bzWdYeuOcO3RWcglisMKkymkXe+oSzrkalf8gv7P0EWu3FKtbPecz7ctxphGr55WCTQU
 sE0WNPESPGgjPvnad5Dz3OwpbF5R+Zf9zn1NU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538071; x=1798142871;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2IIM2mUBAhs69JATyABU/7E/HU0nKJjvICD2mvtEhS4=;
 b=bgXbyFJzXJy8VtpYZbv4h4IteGj74aWb7YYSDZhJKAdJKFqs9VboziuJDyXKl3Vxkj
 lb8Y+9OvhFi78IIpW61es1WTfoNIIM6Jk2OQuiS8G0qD7khw+E+6y+3VMGb1XsCQBJJx
 FBZ0/sBbA6AJ0uV1uSlhn4nwbXb/ibF7dL8R9m74AN5UEwZpe5E4fIOVWVEol/6rZ5fb
 +rlALSPUKKW6GjnHm0FVvmgymdvxN5cOl9o8vG8Ugs3UQHRm0W8FCT3e0Vq39bMWFvZ3
 0i2YhgCJTiqY9ZB+CH1ojgGCs7srArfxjYQ0qp55bpywKRAiyFbmZH0S0GHyi2UQuIyz
 JtGg==
X-Forwarded-Encrypted: i=1;
 AL+hErHSqusZWPlS5jH6QbRJslfWN9dS/U0iVHA+zJkQ49X4dXmLSKq3yofm+mSzpXG12G3KOtD9R3Y=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHZnouYkCeYQI7qZOLPqwEJxtDtaVeXvPZ3MRPkjjXkrghaBTtx
 R3J5AvBZ7EwWKtBiEihbne8UvZoSEiLVaoRlM0+h41sNGbaVwsMDNQfInWoojtVAQfI=
X-Gm-Gg: AZFdTZdUnspCo+34CtwHaEtwfS6FbrTZfpl1sjRyGgQiKk9xykliPYW+8WBJXGSmNT1
 Bmokb81cMwZNx1IbcCrOvqyz3pBmojsSjIS3AvXc1PSPtOIvNhc6t4eMa6KYchN/fOZd9Kpo5+U
 6X8I9zte6C7SiuPfnRoqZ6WsIsbrzpbs+Kv+AA6idTO8v38FgdXnzO4SQjC3p1ecod5zVnW3a1g
 r6IGbMWhxvVMRF43op1ywIw8MVbI8fgiMcBWZXl35Ew2IuLlfq9jH0UWAFVjICFlt5DjQ7orM28
 vwPPYJslZXre8AjC8V3Bm9nK/m8hKjSEf3yaDgXlQ/NXdL5Q0Rk2h7GPbpNPlwxBBEvRQbzt+qY
 TzqFN0NMld1xbNtg+VqEDnbJJk9RF3rlE1YJOVUsNhZt50gnqWAS+JqQU+jidiYljldJuUZOr5Q
 AtPwP4KS3gcaUgZSx0Eojnxd3NpwBFjKS5v8fLZCKPV2xbma1fC7W/ryRw5JZi+F1pKrU4uxnbL
 VX9EjrFASV1xnhDAJYY3iuqa3vJaIry/9LfE3GjA3tW0gEViJ5Qnwj9lVpiQsTtgx6evI7GpT67
 RdfMX/ipa1ZH41iPHHBCrN71NPFWCFcTP6ccO8QzV5FCrSCBhigRoJLX4q35p5uy0eQ0fHr6GJv
 4bzsr+xOeqY/QeteiF18XAf2tHKdQxBz6k56TTvvLpO+yhvdQ7rxEUbGFTYSuk+PSZbuQiCyUJ5
 jngnFqH2H0obWZFHkqmlCwIzoFamJcnQXhtVcCLEnhCjx6Eei9e1A=
X-Received: by 2002:a05:6870:6b04:b0:507:27e4:86e with SMTP id
 586e51a60fabf-50c8d17f958mr2423693fac.12.1797538070858; 
 Thu, 17 Dec 2026 12:07:50 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50af7968018sm4142151fac.17.2026.12.17.12.07.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:50 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: lokeshvutla@ti.com, hnagalla@ti.com, Atul Akella <atul.akella@gmail.com>
Cc: peng.fan@nxp.com, u-kumar1@ti.com, u-boot@lists.u-boot-project.org
In-Reply-To: <20261115042507.1054-1-atul.akella@gmail.com>
References: <20261115042507.1054-1-atul.akella@gmail.com>
Subject: Re: [PATCH 0/2] remoteproc: ti_k3: fix DA to VA bounds checks
Message-Id: <179753807015.1207756.14144446168411043929.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 14:07:50 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 15 Nov 2026 09:55:05 +0530, Atul Akella wrote:

> The TI K3 DSP and M4 remoteproc drivers use addition based range
> checks in their DA to VA callbacks. These checks can overflow when
> evaluating the requested address range or the end of a memory region.
> 
> Replace them with subtraction based checks. Verify that the requested
> address is not below the region base, calculate its offset, and check
> that the requested length fits within the remaining region  size.
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] remoteproc: ti_k3_dsp: make bounds check overflow safe
      commit: ac25a50f7c85aa3aa1a1c6cde77cd772d9ffdac5
[2/2] remoteproc: ti_k3_m4: make bounds check overflow safe
      commit: c4063350fed13796f3b4598ea6782a1e8b2a024e
-- 
Tom


