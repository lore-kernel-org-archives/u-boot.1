Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46D6606A683
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xKIaV5jF;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=h5TSEhbR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7935940EBD;
	Fri,  4 Dec 2026 16:11:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kL3J4P_K53IX; Fri,  4 Dec 2026 16:11:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B4FC540ED5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796400706;
	b=pHuPNZDvX/7aXhAUkHAN7oldealPerYCVj+SlIK4gP/JZEjzpIB8tn8Xfrt7phFUi4xo
	 CfEudSvkbQF+6YE3y50/B3w+nmmdnJERVaTw9vK6TB/lcquEEBSqHIR1s8nDW3BAjZe+X
	 zsuIpSWV3QAxv9zk/PveonzbhZsJbaOk0guWwgWq0CQDmElqOP3rx1RRz+SkDDZHec58Y
	 ADOOSgemBPinPPqICRVlsCuAQZ/ZL6yBS3WNaYV8yKGJd3bguObKpK/3AJaXnXzKNc8Kw
	 iAKwDj/CTejelTeT5cwcEMvy/tADB28hwwnL2w0YSBrS4sm+NYN3NEy5H1cPVIfXx3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796400706;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XIEFHg2irvTDrdzkdSfHBXT4A11M2+PCFFSbUP9RoAw=;
	b=UaDSiiTwX795uZvGQiRx63RjqjhIjGXs98YDTXuHuTbXXyuMzCLuKKsK707++PIchn+8
	 AXCPP6w37aU7/iy2Mnod3wxrCiZhwUgZVd0slHoQ6fFIOEAyR3oQ/ILOvzrTXgYSNJgFo
	 GT5bxaG8MHG3vRNrzCHqJqnighOKxz/gkb/mVtPtCelgwkMRcWR+ImEAUxuoKFRLr8iSt
	 RkmCZVPvuYjqShel7+tHluQyNk92kZRvJPlezCgVh1YA4mOk+EwOiOdJlQ6xMSk+dp7FG
	 n5kc8Rzu74Vk6NZEp4fjjl4HbUP+uDZ/76d6iy/AHKD3puYKHcLBB96892ni9MNNA3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796400706;
	bh=XIEFHg2irvTDrdzkdSfHBXT4A11M2+PCFFSbUP9RoAw=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xKIaV5jFk+8L46Pvwd+r8FO0t1WjbhW+QnYboKs+4yOl9Dta89IgM7yjxgIfiUwLH
	 CD5B3CZrcefUdi+VagFBdl7xXhFApCoIvc/2MmtvQdDrqscvGoLNhUgrERuNnVwpYO
	 5y17kAitL3iJIFyi/lLvwZnkfRVA8PZDTkQSGuT5Y/pbe/vnJksbGQgXzJ54Ss96F3
	 qAHoVUH5lfA1F+mh0kS82V+AHH+GOQ2cdyE8u80EkHtg3R6fmZwhmVi4L8sSX5Bwk5
	 rE1ipwq5Er3iDuYcqUD8xbaGcNsUwuNyexZy2NBKEy7pC1czbMZVGRkzeDMo+M2vQj
	 HrRqhEkg3TmmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4FC540ED5;
	Fri,  4 Dec 2026 16:11:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FACAE0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4D7B785F7D
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id reFI8bU2Zydf for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 90D9085E30
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=h5TSEhbR
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 90D9085E30
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:40 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-862aca1ed4dso457143a34.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796400699; x=1797005499;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XIEFHg2irvTDrdzkdSfHBXT4A11M2+PCFFSbUP9RoAw=;
 b=h5TSEhbRwUoukb4xIXMMnV5Wq0bdjx8ipP2kh1Js5gnAKfbUVepPqwrjfdLOag3FwK
 H4agp8lU7qRD0AtKkYO1MmWa5NopgF57K2hKxDsrn9/wNmTMkoettEHNtRfB4O3AQ2LY
 rU3c0GWh60a+18xJUO6UqBxj2lIXncpuystc4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400699; x=1797005499;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XIEFHg2irvTDrdzkdSfHBXT4A11M2+PCFFSbUP9RoAw=;
 b=iwwe82qJFiesd8feQ+rV3F+yg4Mp/YaIEtv7WsJO/1XKGzM4pQawkvoiJyuH2PIF21
 WbpKfVRaIVrreHuqQqtNUfCgx4YiE0EMVcLdeK10BtDZIki1CPBVac57gzKWRyoWqJNd
 MSN7ZEibXUnSlylKP9QjDZP0R5SV9Pvz/NdzSgeK6TnWH3gHGOuYVzLxB8oQz615auXB
 PB84IbnsFAUu3X9lfPYAK9vIBenqtNNXHkCTRtnBzCuDQiZ03x4gFKPFGoDexcCBycdY
 CTiiLP7pAgwoeK1L8VvKFdVcvScpgMcAHWUHltCRjm68k1F78nF0g56v0vPsR8BRqDeX
 TWLA==
X-Gm-Message-State: APuU4Z8E7m6rYaVO/34G+SjKvRIZNMQhtqDMn7J1kJKWrmw07aNx139i
 vUqGNtIKzXRD7VOuyI8dLOPRcyqQ06gxsykzCOoVz4jYsomPcDU08o2PM43UMTS1k492Z4inhg/
 OZeWg4Msqvw46
X-Gm-Gg: AZFdTZfreOiexowF6YffIz1FZI5Mw9OZ9DvVd5/VL3FTpGQ5aCErSm/4GtP8heF3c3Q
 RU1CVrkC4ME/w0QlVb4jkIfXqBXmU1fnVcpITWCJvUZMXnGCcH02eybmRkirnfoclJR5vQBLuYK
 A0fj3HZRAWNxjHLl+/g25Szm9Ud+5hN67qWbV6eCpQTL+TNk+4bFBSpzv+aqM37MnivbC+Kz1Ea
 LQ7dOcNkzjGt2U1Fm3Qfd5t4dp45/CHrSa3iQ6FjfvhfVzfuc/2hfHK3J/Rlq9WYHDVlIxmBflG
 NpDAZePCby1IMlhzEiHkAVUvCxcEOWjIz1HPiYhm+HSza6HOOs9PVFMvktZfS2fF/BQ4mCzV0v2
 XxgpR2+5HIoFu86OgFKmEIx2ZnOW1MH/fYDcoUWHyRaXcYYqfJzW3Utwbvq3PZ2BEg7OnuvpWY2
 H47Y7hNkHrOlVaTkzUjQNwPgDKBdhWbuEGv96ot+KDIDfoXUfJUpfCspJ5E1QLDLp9O00CjgTkc
 ZT4l1fRI+MQFQpemMqGVcAN2F1w8tZSoKTnm3w6LunOPRPng5FcrXva9Ligld/lXfdA4b77/l0G
 Zjkm+cpPtNhxJBXoFc03k2ULB5Gzk4E/iUt4OjK/kiVCf6hlIthLU/K5HGEQYESnkjaIjeH9Ahj
 ozclM0qBIjbXXrsrkO65Z25V/3rHrG4uODVsAsspUAP/jcAWdHsT00SJ3ycqDfT9NkcLhLhWO6H
 Kd0mdmkKLiTbYVGJs0NZ8eecSRhLK5+g==
X-Received: by 2002:a05:6830:2302:b0:862:c6cb:2e09 with SMTP id
 46e09a7af769-863f89b29bfmr2656469a34.13.1796400699243; 
 Fri, 04 Dec 2026 08:11:39 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8313e75sm2444079a34.18.2026.12.04.08.11.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:11:38 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
In-Reply-To: <20261117164733.2806843-1-trini@konsulko.com>
References: <20261117164733.2806843-1-trini@konsulko.com>
Subject: Re: [PATCH] doc/git-mailrc: Start updating
Message-Id: <179640069859.2132058.3030494974859711741.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 10:11:38 -0600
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

On Tue, 17 Nov 2026 10:47:32 -0600, Tom Rini wrote:

> The file doc/git-mailrc can be used by git and other tools that read
> this file format, such as mutt, to make it easier to email patches by
> providing aliases. The file is also long out of date, so do a first pass
> at the moment to more closely update the current state of who maintains
> what.
> 
> 
> [...]

Applied to u-boot/main, thanks!

[1/1] doc/git-mailrc: Start updating
      commit: da5631046bfa9c9428dcbf3f511973cef694e0ba
-- 
Tom


