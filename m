Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3634606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 01:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yx0XUZ8Q;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=i8GJsQC1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0129C60B55;
	Sat, 12 Dec 2026 01:00:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yMHGFJOcpyBu; Sat, 12 Dec 2026 01:00:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1FE6960B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797037254;
	b=CuJvJvuQe7PuRpF+iDebi5CUs7ZyvHTVol89DUmhPEpDaG3UOIUUyrAYB7jHl8wNM3rw
	 dCHYMtyc7dpQ+rXlJJv65DACSa7QJypwpVFQlAf/61cnQoJLnfeORWYTPxPrcyWB2k5PI
	 9533QdZP2G3+HocxMOAt0gFWv7Gnqov8JuGpbkE0EQkGbWSO6MTyS90mMwUYm4B8JfhnB
	 kQ4cISJh3JBGP/XpZb1GAcm239GdifE7OTTo+IaUAP8e5z45OLHP7gOopexfaKQ8fkTeU
	 AN9eMjhN7zjxDCSk52mgvgxkpvnbiMHjo4l6h528QrWCXKH/lvj7HuKgtdteqsK3u2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797037254;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=vO62rod396m9Rz0Atd2YgJi04H6a1UCYdBg4HwuPKg8=;
	b=A8pD78tG3e1pBqCcyoTJvy0gfPq59BzsqZ45G3cEZUvmtrsJKouI6nRR0NGBJQcTtTDG
	 x6+wYjuvGwxS8t/NKwYSE4IK1LLJEyR4J0rvFrq2k33Q3EOlH4W9CTrYAHdFp7gzmjTmY
	 MgXimAdXPpRjIENegoak+7VY2sibQhnK6LO83/cHay4TyYfvmP3lAiP3YZkbg3CuhmjGh
	 zoNM8DJuAwlgfsDlvNqpoqXDRYmMTregVD9EuUVH02UI1X3qIzPF3YBJhzP4KtcxGBGi4
	 zLmNmDG0sNAyRm0epgXo24g7zqA5vhLG2BBaxOM6ryCQ4r/OkVg5a3hKs09lXrAL7Vg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=i8GJsQC1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797037254;
	bh=vO62rod396m9Rz0Atd2YgJi04H6a1UCYdBg4HwuPKg8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yx0XUZ8Q3QZVjQCC0QuWHk4Br5SOKmspEm6fhGfgFqKwbPrHoGgGZDiY+b6Ysaxe+
	 6W+85POiCceZoh0HQFQDu1nN6aCZPYJ3kLktVTs6ENqPIg4+3+YGdd8jf6rdkVcRgd
	 Ktl6W+JHXZUNuvhGpJY9eFa4WaAEDMBqn6qpd6sAkXZbpryHL3yaOtMko0R95ZnY1j
	 5JBo4EoSvCZggMsh/f0afBRx9klTagYBujvUUkm0b7BADHU3Tpv+11vlfrB3wNXcOz
	 eAV+a6eCtDPKyiFVfS8/7/ic97c1W5BJq0xzMhUoNeWIUKUyOQ5VZAcVairs9XZLxh
	 MIsGk8kOZfiyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1FE6960B02;
	Sat, 12 Dec 2026 01:00:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C5B6F750
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:00:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ABFC660B02
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:00:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xYylFkZInHis for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 01:00:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8B546605DB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:30::b"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:30::b;
 helo=mail-oa2-x0b.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=i8GJsQC1
Received: from mail-oa2-x0b.google.com (mail-oa2-x0b.google.com
 [IPv6:2607:f8b0:4864:30::b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8B546605DB
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:00:49 +0000 (UTC)
Received: by mail-oa2-x0b.google.com with SMTP id
 586e51a60fabf-4a77fe1bc0bso235112fac.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797037249; x=1797642049;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vO62rod396m9Rz0Atd2YgJi04H6a1UCYdBg4HwuPKg8=;
 b=i8GJsQC1QLJsi3OQLqiGgZpe2+hIaH/c2EbNeR8BWrlYsx50FgvrLCgKFl3g9+7bJz
 k4ep12oxo9QNDWRujKPXGyqadddtILoj1PC58xvrm3+KAxNpvNVna5OcGjPZIzbLdlSk
 mTeVelUoCuDHdnD7BJLTH7B1WCQmCuBZNTM4g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797037249; x=1797642049;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vO62rod396m9Rz0Atd2YgJi04H6a1UCYdBg4HwuPKg8=;
 b=Q4t1zsqjmnrCQP/rYbpx4uKCqpyrLDRkUuqAuOwMJN/M94jxlnlMT+0N7Uc3IN1b8A
 nB4I1ygio0+45im42J+ZWiNYlVHWjR2MFGIlWtwfpK9qF31jPPVrIg5dOFX3oB23TosH
 is5NRbTtQtMgo4PIHDOnOLBxylNsu3zKT8+T0l6LS/kgbVCD7niU0MIaQEP+lw4Z3vZF
 t7l1y05hJkXr64k/hUpRHnIZPqjwBY4pq+ynbtdoC6c87ORTBcODb+tzjWthOX2FS65g
 Oksxex/AbD6vv+n89OSoUbFwPKGBax2OEs/bBJ4eIeDMzz4bKKHM7KCn3VxGtA9G53Ml
 Kr4w==
X-Gm-Message-State: AB4q+uHXOiXrrk9cHNcy53VOELvpJH9gHcS8D3/zbI0uccmJ4lxdtmVq
 +ou/KQWU+XQ+LILrTpA3IGxSmsgkUORqEJs23rG4p2Opv1Wg/53+eR6S18XR3KUZ6qV+hunLFVk
 mNKBO+WestZSTCxw=
X-Gm-Gg: AZFdTZd0mHt6PIyEE8xaut0NZ0vPCFYZGUxwb3QhvxeoqPzEQXkuB8nh2zGBY/0oDhV
 CPmq0wX5BjKFww1mlB/FSn+DC2BoJSQ8vcmKU2AdT0OCa6xoko5bJRcMELrEJhmwFCx5SiQ2Ct2
 6LqsK7s3nrDkLV5OaPp9xlvNLVet+PbdFp7rqO06vpKTczylzeVk6GH6Q70ydElhsJkLg8Vtqia
 733snzJ1yyZu0IwWgd1mlXH3MgxXhyNzP3IXQMAN/HhWHz9U5jpupWFljBAK643KGm8iUE9wY6t
 z99wqi2YcHUTRxXUDRqKga0sSPnRxi82r+TEC2KNS5uZ6IOi9weqmLzzW4ce/IobJm8MhCbgfi9
 xGuLlIXvIFnZv3JQEq+YvlAN17jxG2n7qxqyzYCPm6jN/+4R+7EqzU7HJurvhQ38pzRcXkQBmGj
 mOAmg6srhV2rMSmfBlOvgRspnu+CZpQ6dybjNE+IXgw7vy8oGSF4y4BUE9SECtN0lyJBWvYLU/K
 YCpmCeokFc7rutMBSbwdjFupF448EkCz1AaBgZfJYFk/4fD0znhH50+qpgqWuXyKbfLlbC+Rn3o
 pmFDUvQjDbjpJz+qL+b56j/KEtxE2X1nuMbpYPwDBPDCTg0zmZZ8QoZvSSU1r0tgiEE85kpfId/
 ufT+rNZkIM8C+xZOhnKNuxDeKQeA2oaoTdKIWjgDHzAsJR2ncNHEIieONOdUbsu6wlUpncpu9of
 vk6+iib7iAy7di7tjX9fdDLs9O2dmy3Q==
X-Received: by 2002:a05:6871:3a21:b0:4ad:2386:45ca with SMTP id
 586e51a60fabf-4fe2d0726f4mr201359fac.55.1797037249084; 
 Fri, 11 Dec 2026 17:00:49 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm3548316fac.15.2026.12.11.17.00.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 17:00:48 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Leo Yu-Chi Liang <leo.liang@sifive.com>
Cc: u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>, 
 Yao Zi <me@ziyao.cc>
In-Reply-To: <20261211060441.1941036-2-leo.liang@sifive.com>
References: <20261211060441.1941036-2-leo.liang@sifive.com>
Subject: Re: [GIT PULL] u-boot-riscv/riscv-features-for-next
Message-Id: <179703724806.3398125.2236294010040514718.b4-ty@konsulko.com>
Date: Fri, 11 Dec 2026 19:00:48 -0600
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 22:04:40 -0800, Leo Yu-Chi Liang wrote:

> The following changes since commit 1ee9117fd7025b47e53dbed378e7d583bc5710e8:
> 
>   Merge patch series "tqma6: add uuu config" (2026-12-10 10:58:20 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-riscv.git riscv-features-for-next
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


