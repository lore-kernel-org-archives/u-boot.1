Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D89606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 20:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c2EAE4JF;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Ae9erTeL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D61E8607F2;
	Wed, 30 Dec 2026 20:46:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2ApyGWZVJS1a; Wed, 30 Dec 2026 20:46:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2E0576074F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798663607;
	b=Dm5KnZc+eIOzNK8tYwKG2pRN70Xe4EC2PKOBeb1wV/30DI9+Xsa+iolE97dNBP5898V/
	 gYj8VjVcv+FcbKDmCfAj6PZRh7zmqA4QbElLvcsI54CW7FhZyvT1k4CDmcIa+MyWuYj0a
	 3ajiqAaqjzEqF0SDXdiub7kgq4+m+aeaKB0Wl7TAbmbJvbH3kb/BffZiY3hfzdNgW7hP3
	 yxhw0gn3V2ft20LxpGCZ4JkRUUz4/YdFVSpdy4oHAE8tnWgkUEbtmqYGp4nh2ZXq3bdxB
	 5LjEeOfi2WZJSXVIkOMqefby2IHy1aJdZehOZF+8829maI+gqlOMowfBTH1FfL0Vfaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798663607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5v+3fGntwSRPP4O/NIkDPDS7mRLI8VyOi3XCNHIB9rw=;
	b=CXZFVoYbqgzpFNl8iMDAxZioI5IkMNvoJr+dLUfLxg/aLSXXa00rZZzExrBhwelLCoWL
	 TgsuXTKIh/ahJVb6HSsRDFbgxLZcjeL0U+8cBiqFYNx3Uf7GQK0CEFaZg3xBS7Aszt51v
	 nllglRExuI9kYJflQ6JFNuW/XU1IekxUUjYN5w3a2Z9gvJgOOUILU+PtMCa0d+OynAhjG
	 UQY4cOs9kO25okTn3cLYoJWJH3QSapk910fT1GtiQ0Zs8m97RboqCGcKvihEzhjz/jiyg
	 KV3RDAH/l6w3+u6e1PVJ8fbgdfRvtbpicXxdy00cFtokNPKvN/B5fbf0iDRJTyGIeLQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798663607;
	bh=5v+3fGntwSRPP4O/NIkDPDS7mRLI8VyOi3XCNHIB9rw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c2EAE4JFwtRPaV9W4ncDdxP7jpKU5LaMCOqxNERLpRIhJSdxvtrySnNavPSseURnD
	 xRkSzmBR3P8USLtMylUNi71AO+A5ctmxWixM38p+hvMaGCw9w0zw6OYHqs0J9WZ6AK
	 Pvu9ejH2g5PLr6CPLgPnL2JbwXjYi94y5X72m+5w8+3UDO2Lt/WSMUnG+8Ic1KiZbo
	 fIr1TJiIggVSDYhuecM8ksiYrlHqNyu4dgKIcLCN40k3qw7XYAyItGa0XAZuA2h6aU
	 RpqsbP4sJbK5dnoPXuhZ46Awhxrep4pjtsOmJUExq+HD1Vp7vf0/pOEDunDJUFyQ84
	 A4VEpZGHSubqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E0576074F;
	Wed, 30 Dec 2026 20:46:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AA88106
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 08479405C8
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o-QA9RUR-fG1 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 20:46:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4C5CB405B9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Ae9erTeL
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C5CB405B9
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:39 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-732af8e9c59so3970514eaf.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:46:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798663599; x=1799268399;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5v+3fGntwSRPP4O/NIkDPDS7mRLI8VyOi3XCNHIB9rw=;
 b=Ae9erTeL/zHsLheJWcpcIgssrPzX34r/2V7ogcG+IeXP+rF0RRyKeCQo0Bh4ZDKnbP
 wnOUj5Wi1vjg5oERL+Z5a+ceSjDHV8WSDZSm6Q+MrGlzzCRk/xiyWoVr0G6g0JYZtsBP
 D8mZM/2kc/BABK4/YIqFKc0ftpdhWFR42B6BU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798663599; x=1799268399;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5v+3fGntwSRPP4O/NIkDPDS7mRLI8VyOi3XCNHIB9rw=;
 b=kQqaL/3PP5hvt8W9Ez/NqrVVWlQOUVH/opyBufD6HfMZ52yv008ExVUNgBFGoTah+T
 9syraaofTl07Bf1lsctt9KL6SNWfv3bkdnq4rX+QcPC/kDuSu1+CVOqKfaJVZhj5EtPl
 reYXyINckdqNHUm/m0Vm+16loDRMSgA/ypBMzgnTWRxFJee8Du9Z0ea5zga9xNs5IXhf
 w4X9DNCkc3+j7uc8UMTVN1OgLjmmIkv3pKVODH4Z2ZVbMcJPWCwP1+Nl0WKqH1xaV2Oy
 7ry8czXBUCl5VkZKM6+y17SMzOH+zlRAIFA9yaGsjdpadUjAPnJ5jnLYwptkINA7xKr3
 XOQw==
X-Gm-Message-State: AB4q+uGR+bAEfabzt69VfwcgsYNPhfnDDo19vKiNUcN87LRccS5zF2Mb
 ZhePl0Am6oueaU90X7NlWf8bY3kKQsATl71RbPlfs7MariOW39HLf0VeSEarYKhBoCE=
X-Gm-Gg: AZFdTZcgylhr2+9jz0xB7k3CVsJ7I3JKqyr90HUWZQvhi10Hb71Nx21cz3kCH+yLT7y
 J3O0w5hIDIaJFBXJGKkC0UlEq9QcZpHFda7ZHvKj3+zlAbrm6mKL3+fQnWpef4OhmreDt/reHd8
 4MB4EBGkOLAo5Kg5xB39DsRZmnl5t9hwL2Up9EpGsC2aRJdMt3Gutb7ZyA4ROHARZClWTJoL7RT
 bFQieY7cJk+EHSrdVk9heAHK309qZLr3fp/vfrOk478aVj7YBuTrJ/0NXXGAJgr+Ul22Z4Xb1CB
 NslandcL0RlHaQZ/cRQYF8BjOwlt/uJ0jdhVY03eHLYBAsB74LKR+d6gniVZhd0fwOZQ4ZhtFuV
 aVrDkg1QxIJKpdf6KsKHf7p5FrdvTP4w1qQjfgkqEbx46ANUWJW4OwN1xoMcF/sYcEyxoSFooTW
 ZkwwHtzc8IimjUt6BgUN+M+VF85VBZLD8NrTwWruWYjS8gU6NeygIauhFrYTN6tPTSAO7dDwpZW
 QunwoqS8BXyjo/wmpxJv8frP+/FOM1bKXIQ8KHn5jPTGKAPQ5o7qy7vo5mIbytRbwYC/08Ixcky
 5WsE3eMUAHd/qS5m+NKYP0j2asirZJ0dpcOdfB6WG2Q5nXFvZ64GaqvFZLPRG5yQX3erPmbwHQl
 aAbXFE0PRKr5+Fj4jZYYGaMygdaG6S0+7L7kA/Y9Jk5a3hYkrx9djf5OBiTuWvbC/4UvqFfnM/d
 4roJs+RH8dVSFOlQwvxkoLbJHv99MpfHANa1kTcowEaVW3URyYVcDJKQmcSKSsHbrmVcYNyvN1
X-Received: by 2002:a05:6820:a298:10b0:739:a702:58ac with SMTP id
 006d021491bc7-73ac3c219acmr13837531eaf.20.1798663598689; 
 Wed, 30 Dec 2026 12:46:38 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86853f0e304sm10034983a34.13.2026.12.30.12.46.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 12:46:38 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: lukma@nabladev.com
In-Reply-To: <20261217192317.995148-1-joshua.yeong@starfivetech.com>
References: <20261217192317.995148-1-joshua.yeong@starfivetech.com>
Subject: Re: [PATCH] clk: Use the provider's own clock for a default parent
 without cells
Message-Id: <179866359787.141134.3946157872610802942.b4-ty@konsulko.com>
Date: Wed, 30 Dec 2026 14:46:37 -0600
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

On Fri, 18 Dec 2026 03:23:17 +0800, Joshua Yeong wrote:

> Under CLK_CCF, clk_set_default_parents() and clk_set_default_rates()
> look up each assigned clock again with clk_get_by_id(). A phandle to a
> provider without clock cells, such as a fixed-clock, carries no ID, so
> it is looked up as ID 0 and resolves to whichever clock has that ID
> first. A mux then refuses it as a parent ("Could not fetch index"),
> and the device fails to probe.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] clk: Use the provider's own clock for a default parent without cells
      commit: d190ac4549c3414f3b59c062cc4111931c9cedc4
-- 
Tom


