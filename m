Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959DB606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZNf4UIP0;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=dX+c4OUW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6DD5A40D60;
	Thu, 17 Dec 2026 20:08:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FXXs9_xARRzM; Thu, 17 Dec 2026 20:08:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 184B7402EA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538088;
	b=XKhANz0VheEJm9Xh/pYBuVI5ULYk5Q1mmLtKxDPHsu/K6H0rW29ieu/1xfRU8wwJkV8W
	 P28XaPG+XcFHxCgaq3iI7VWuDvbISFtzQi1Z2hYqa39dPpttF7hM3iDm8N8tOZCXmQXoB
	 glc1iGxago4fS//WMEnHbGDkWHdZTIqRKHZAx+dhZibB+eU5mr3lSm+ayr1O3k9QQDxej
	 etjGHbpn8pRijbUTKJBtc9gGlSj9t61LmHKxAQRTahAp3fgyIptY04NmtqxcFwcjrEyHy
	 JqDgX7DQySpBWIxAT3wCvkiir6ygEAESM80mW6wKV6+tJ+wQIuSwOYr0lsTBk+hIFew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538088;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=fzh3YJccNzj+g/6hP/4bMwqZm7HDhFcgtcV8cBR8O8I=;
	b=oO8i7Htm0twe1CWIHNWkIlCdh4YzmNd+K1nnAuqVESMrSgZBrYf+okzIxBUVvZJJQu17
	 B+ufqBtAYSpLv9dvpXL8eZkiX21TgkzQ45fZorg/G6qVjFYxRvTM4FXS+96FbTKs7aBDO
	 MxOZkbRxe1d5ROpDjIx/REyvzzelkZzRR6IkaRmgjTKBOk1ZCVhat3r1xr393U4NbVaS/
	 ZpE37f7ttFYQrKR3OYnQztEg+bkOH2EtsEu8o5I8QGuknbz+vcjV/GI3NucwtBEh7L3Id
	 Hk8I1/U24wlxwQKFWL1fwlOfDXBpLo3N+7Kc2cSQGwhC8hwlOvWW78u4aAl2zvLYOow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538088;
	bh=fzh3YJccNzj+g/6hP/4bMwqZm7HDhFcgtcV8cBR8O8I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZNf4UIP0WXv90/7XHvqtU1UmnUUcvjNlIFZA28sPNhGzBv+H359GM40kbXM2UNg/i
	 HzBbL/UqHnyaYSyQpkNN9M9vxWAYwrtJzAhB6aNDpqg9mE1eQh82WnqzORpm8CN1uw
	 VDM/YoksHewyDd2Qp+hiSIsPMuD5/1Mdf7BwnHspgBsVjXNxbwoEVZupcZrRan/mqX
	 qyThWsnyT+NpbCYjUkXj6hKw7QU8scwYAqOjhA6oCLPQrLJKR8DDuPXd3vc2drevuc
	 H/GQ0cBADJfhQM8c5rlYIb4Vi1sFnZ2pQLLMsAdFKIYmA2bzMbN/HwH6frMF+LeAbC
	 gRIyot3NQz6Cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 184B7402EA;
	Thu, 17 Dec 2026 20:08:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A05BDF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8D45860F95
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yHnYOb7DHxDr for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:07:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B68E060FA1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=dX+c4OUW
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B68E060FA1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:55 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-50bbc4b1832so769338fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797538074; x=1798142874;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fzh3YJccNzj+g/6hP/4bMwqZm7HDhFcgtcV8cBR8O8I=;
 b=dX+c4OUWfSXUIHuO8Hovldsk/WVlgjN5CsCrsOJ+4C7t5mwFgNAuWnuTus3uSJ2W9o
 PjLSxbsXSVbgAzMnp7iQ8MnHNFdmN7yBozhMscEbBUKFfYnYRUzG6LjSyzeYlFB7QqfZ
 NX3jUoBWumfAZ/hCU4Mw1qVBGjSPjCpmj9nD8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538074; x=1798142874;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fzh3YJccNzj+g/6hP/4bMwqZm7HDhFcgtcV8cBR8O8I=;
 b=onwmoSZlVdEFFeC7EbHkeX98NUGMjArF/BxaectkH86mWGG2bKhQe8MuJ/PGfucyG3
 0b82kPPU4ZR9PiE8QOGLK3enhd+sJ7bbYA3u7NsdHda6eiO9vALtn1+s11DNVBzENgCT
 +QMr8N2wW8IHUR9FC5FoqoCg78TeWHWT7UTGinuChB2PVW6kQT9ZdA2ZmXF1aZ11/wSA
 U2QuaL+mOde8B1AbHDcga/aHUXfIhEHuT/ijZhYCXYn5knzZg1nZ/jZ+FjFZ8XAM8Yev
 TqHWnqIFrMAJ4g4G8iqrOeH0+fj2P8yXa8NANwSMR5iiDcHueoX6dwMECrtYUIodC5ht
 Z2pw==
X-Gm-Message-State: AB4q+uF1PDwT8epb4IysFcZ18gsb3kbE6VmyEEsa2Iak0yxvxUWizv5A
 yrNwCkEOZGZBgP/sjUFlA2SZVNp23a65GTyGH6n6OaiPsplvEm//RCEmoxnBVnoIRis=
X-Gm-Gg: AZFdTZdBb92oKX37+mdriNHYhOHSBaw06o85wMNjqIWXew5yBJNDRrzEK0l4+N4Kdcm
 yGoIjuWU68o4RsSPhxzlqmoBIsVbTVaRi047qzqEdQi9gREDqgtfRHngoPeQTptggAR6pZixXhQ
 P2EjTLw4v8ad2yKXleyH77U2cSkhF2sBjLVM6kRALsW/sHHTxEx8UFL3YjyBbpP+9XcavjloLNT
 29sSavLJeobNsYpmL7+DMkd7F+WnWOPMy+614hoe+eqRe+5F54eWGCABcAO3sPNqkyLEzGO2QuJ
 Z6idEf2qOYqGX7/Nh1hZ1ylek7fji+KMoP7g6tu5p1NbOha4JKslunoTf8Zj6db1vGmPXUcY6sd
 6Ww2ZfJySJBtJFqah+DktY6776cz6vpBALjvt1baWKK/LkaNeJeOsBw+cr+MQTOxtYU5+L4Z9TT
 QbY9aWWgBKCE1dP+tX6hfU6Ea5fWrX1bLnFKUMy4N8PhdVmcwLK2u3xcFiTComa6ENGj2GDWZSU
 s4oXAQVDT8N7ZT3e/DZD03GhZhKM6bDe7IzjwraBiVqmwprnftTogxwpmwK//q82u90YWZEI7ti
 46RDmuHkOXm+J8+UQ0EIeiVRmgei3d+ZM/pixEAKlPzXQaQDbnkydaENCtPZFwPh5zMOFOTzpb3
 0RGn72bZfi9EyMBCVS8vlpuGHuplHtjqCtasgH1kgEvmvI8yiu3OrBzwcy172kbztwV9SA4c31D
 hcV2mA/HechOJPrj66Xc6JRnKxGizyk3GQNNMRs1wiZ/u6qAHHZ7k=
X-Received: by 2002:a05:6870:1b17:b0:4a7:424b:934 with SMTP id
 586e51a60fabf-50c8b3f5f3cmr2421493fac.12.1797538074441; 
 Thu, 17 Dec 2026 12:07:54 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50af7968018sm4142151fac.17.2026.12.17.12.07.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:53 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261126-longjmp-v1-1-4ac5fd87653e@arm.com>
References: <20261126-longjmp-v1-1-4ac5fd87653e@arm.com>
Subject: Re: [PATCH] arm: adjust val to 32-bit in aarch64 longjmp()
Message-Id: <179753807348.1207756.11281367039284128403.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 14:07:53 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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

On Thu, 26 Nov 2026 17:50:13 +0100, Vincent Stehlé wrote:

> The second longjmp() argument, val, is declared as a 32-bit int, but the
> AArch64 implementation is using it as 64-bit.
> 
> The calling convention [1] does not specify the value of the most
> significant bits of a 64-bit register containing an int, and they should be
> ignored.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] arm: adjust val to 32-bit in aarch64 longjmp()
      commit: 602ed87aad75881540010f5b4570549151333cb2
-- 
Tom


