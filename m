Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B1B606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 19:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=od2zYrWN;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=VoX0ik79
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA26280D05;
	Tue, 15 Dec 2026 19:01:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qo71gS3pBkeV; Tue, 15 Dec 2026 19:01:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2529C80C8B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797361314;
	b=gctiiGZ40ACqmIw11RqZAeoLn9gV+E3neEp7PDorEdl9QYyZio+fya7fkwMBUvmmVQAs
	 g9/IzsdCVKKJpz1gLAJPhzyqTwG9YPqajEL+oYwXTjkv+l+AIdw+fAvDW+k4Pkh/vPfCV
	 Pg03sjWKrr/S7vIv6n0TWAKxfH2rb73I7tX5VAmrsU63ofxvbVRWLRn903HzWUpki66qf
	 NMkY0u15T1m0hFUetNWeoedA7LSaUwZB6B0vZaZATaXhpbGNy/8uk7ieCqBYnwj/QuOuK
	 y7ABVMaFJQ99/N4oZBkxoR6mAMx5wEMUnwx3XQXCWihqtlowNVMDDee0ZiE6PNUtgyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797361314;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=CaQMYeBsUdlOP2phEnRTdoDWqiUOiez2VxO9Q0p/TFU=;
	b=oA4h1q0cw5b5eRk4g4YpuWJa/fAlvpkO4GNc04YdWK5EomeyfKWUPgNA2ombK2YJWG3Z
	 gg1wEfqk7fUOUWZi+7elMeyCBxjDDl3leDyc9uAHyCgh0XrMpyAznQZSbx/fNY+6B7kxn
	 4h+GimYOspxbOQOUtail7CBTip6zLt8XzllI7JjRljjyKqGvPEw6VDM6FnL4Sj7h+nUXs
	 Lgx/TVEfTct0PmHjL0vWf/4S0AxsxHQdMa/cBqbg3/x0LRquoRKva3HDu3ax3GbloNX/O
	 n2XxIfe561URG5lvjCUvVFvOyPLsVezYOMW6eTxE8RbgRK3+AWzHRzWllrVMw/PO9IA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=VoX0ik79;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797361314;
	bh=CaQMYeBsUdlOP2phEnRTdoDWqiUOiez2VxO9Q0p/TFU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=od2zYrWNqRhMXq598mVV2T/2tl3UR7gx3WTumH/XH6PSwHWaLkzKqOjvXDuIPj8ie
	 kMT1V8o2cgXcpCckYvHwYghRmbgzN4r8jPB/5HKZAgQEvP9sJguBrZOujLHLPGRXDq
	 1nQ7V4T27QrXAdjoOqQpLd7rWAtbBsjL3BziYZ0vQtDHHoBUpMQrwVVauc6A7rXu2w
	 bxOcXYtfCYB+2KrfDX/O4Qzf37+qpT3TUnTPKo5q9pUASFSivngAYGzZUZGvR4HrGw
	 rI58cVg9Q33PbdeVyQhRxqSJhnm0FF4IHI1yc+HsujqBJm5rec/s+deINprOPnpWMW
	 KMQsBj80euPOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2529C80C8B;
	Tue, 15 Dec 2026 19:01:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C4374AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:01:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 42ADA80C8B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:01:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HCslSsHOgWG2 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 19:01:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8BC8880C87
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=VoX0ik79
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com
 [IPv6:2607:f8b0:4864:20::235])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8BC8880C87
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:01:49 +0000 (UTC)
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-53dda625f63so687678b6e.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797361309; x=1797966109;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CaQMYeBsUdlOP2phEnRTdoDWqiUOiez2VxO9Q0p/TFU=;
 b=VoX0ik79QCkQ69bBTH7zsYWTyxhLd08pbjA9bTITA0CP+5XfioOR7KWfFxHEDmfPqd
 vzsb1EcrUp2+dSwR0CQ9t/0vYwpXckMYQS03W6r3rG/mp56fQiF+UEuPC5GshUrw8s1E
 tcaXIcJQEqSOw6hWQegz6JkxKaxDdVhFc+OdU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361309; x=1797966109;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CaQMYeBsUdlOP2phEnRTdoDWqiUOiez2VxO9Q0p/TFU=;
 b=RQWgN7YUrY2zN86Tz9r5aLXJUBlDXoA8CTr68GUkJwsQQuUDryHdWu5p7nnPDl3vWH
 W35fk8t2O80S36h5X2Neh+CLj/EGA0jPH7rnhv0/0Ft4nODhL8dNU0RhBj4fM/+N+Z5D
 7b1ARQZzvfP9CcIPz7+GyTR+GmVOTe411V15n7K/dFK3EqFIa+6dAUhAMLQOuYQr8dn1
 FXpjpseQzUO5SugU7W2dMp6wFYHuCQS4h4IJ2oWHqclu6Cl3JkeZo9yeCG6amS1gNijP
 WNl3NoP+rXBCfTlqLoGom5Jrz5OHMXe1prO76MNEG/jO3O+6/3EKtsdmmi7gd54k7M+K
 zr2g==
X-Gm-Message-State: AB4q+uFxdTigWkulIlDM8g6yYAutVMzmIt5w5aLNftwNxf8M0OxsfsVc
 mSwNrKd3adnML8Q639NTa7JvcwYWYDUX+jq1NYRSb0aIfXua8z0eIkWiowZ6mg5S9gxp/CqbOul
 V7IK7OZousc+m
X-Gm-Gg: AZFdTZfY0/DZutKHjxVtr68UBrpM34GWsTbzk2i8FW/ey1/hTLeq3RJS6LwjO2pRRYe
 3hr9ztMAKglxeH2EUmOpJeuDXNVq8nj5d7h0iT0TrqHiOxpw/OfakBhXiVguhARXmoa2mZQ+7sA
 kEZwEjoo9kFXyUuYz/kqUarXxRn86/22aJm22nJ8apcUhfOLDSTD/Bnt1hqtAZyu3BFkR/6xjhK
 xHx1tVtJ5oTezkI/C7SKLXronY+5UWxCgRwbxEY31x6+YorUbjagsZKTUQuHVRxAXHFIf+lUDUO
 WVOxjSrKHyfmt8fbz/4UbDkZ7+WID0JRvBrcH5+iuy+vxi82paCiOyHlSjcp3UIoJOrR09+NSdA
 e7CsbywWYAUHYjydU71kt6xTzYa0fjJ3KpjTbTP3cDQy4nEpaYKOQVA87/YcLtdOmvUgJxni23u
 k6F+8ninf1DPeszMZIXqHlNuzAk9jtxXSEYnjmZ2G9SX1TLxHpkeyFhzVNfl+SnHv/jBa9YFdrE
 4BF0Qm8/C9iYmiYi4BVrjakFsQIIVfb9dwvi+ezRgyXonJSp2w0Gue947ku9eYPIhPi4c1WatZM
 YHSFB3uN6xgLQlruTNGhCqI9aT3ii8+9nUXzr1QuLViKU8ltSsSDOZ9METJu9QUAOmlgzCAUYYl
 b1qHS04nHYMiwbu9I+dEfe95B3NCVzVR1gO+k+cPDUi4JE9IkioCJHvHoKRalxJStMUR4XfISD3
 ZjrSnYqBVPLz0nSZMvpjaNr0PRbpXL8A==
X-Received: by 2002:a05:6808:6608:b0:4f4:4eef:52cc with SMTP id
 5614622812f47-581e5500e19mr524505b6e.43.1797361308792; 
 Tue, 15 Dec 2026 11:01:48 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc20f3e3sm2185443fac.14.2026.12.15.11.01.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:01:48 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>
Cc: Jeremy Compostella <jeremy.compostella@intel.com>
In-Reply-To: <20261124195555.261178-1-alpernebiyasak@gmail.com>
References: <20261124195555.261178-1-alpernebiyasak@gmail.com>
Subject: Re: [PATCH] coreboot: Add Alper as a maintainer for coreboot
 builds
Message-Id: <179736130805.314944.17591443123157554306.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 13:01:48 -0600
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

On Tue, 24 Nov 2026 22:55:54 +0300, Alper Nebi Yasak wrote:

> I have some experience building and testing U-Boot as a coreboot payload
> since I wanted to use that combination for Chromebooks (mostly ARM64) to
> reuse the work that Google upstreams to coreboot for this class of
> devices. I intend to continue working on that project again soon. It
> doesn't look like anyone has offered to take over maintainership for
> coreboot payload builds yet, and I would prefer if upstream support for
> this use case can be kept alive and hopefully improved.
> 
> [...]

Applied to u-boot/main, thanks!

[1/1] coreboot: Add Alper as a maintainer for coreboot builds
      commit: 05ef32987d314efbc811b99c6bf53815cf192727
-- 
Tom


