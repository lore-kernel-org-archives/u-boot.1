Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A25606A31F
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 15:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=A6m/bmAu;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=VL49gjqh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6DCD40AFB;
	Wed, 23 Dec 2026 15:17:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 568y-D3qKBFP; Wed, 23 Dec 2026 15:17:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE92F40B07
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798039045;
	b=HsExWiXOgq4lgo6P1WQaMqfw08XfxbC7SlFVz/w4HsIK5m93nkR57lgCHI1cZvNVQhB2
	 WRNRN6sRUdale/pB8Jp+Zei92kgUvcY3Ep3m/R14Do2MUmipzOfxwRB/NUYsXzCbXPRwa
	 k1JxOhtFz0P3fhhlxw4uJPBE4k4FWgL3GwB1wTJ8siwH/2YYyGm9eqtx/RYYJpdcyZVPS
	 2eK9f/i8twZANRrPLEgOOyOemHA4KD8NWwj8wxXKIFgvr0Qh40K7l4ON63XoUnVGY3nrh
	 mZEohFHH147FRxgLWIInzhxIOi4GLhkWmNzNkINSGmgRsN2wyxWJiSW/6gfPjkXvhSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798039045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DV8FzU9iSLj/nLAQFL5NR0HpslVkinz504uv64515qA=;
	b=lt/+3D0x+b4zxGL0cmyz0FpDIIiBS4rDOlFAi2o4lM1HGobT2IyeAfNDGqHfWhSoWWGk
	 3vOUSGJ2Tiz+XK7ErB8CYNJKAjH4zFEcfYB+yhpoclyFa7JHJ55Yz5W+aPgJ+HipExk5v
	 LvZIalFGfWGCtcKVaiwzXXaJTwaGhuHeAmUUxyPOHESSP14pl0PwI6Hzt6yIOGWp4m8Yg
	 QxjYsTGi7rUqX7JbDwfhUIKyRSgkztyMm05UTIE7cbDC2CWfP6OOBvbmagLptg1HC4/dc
	 MlegwlHyh7r0BQeye4QC9d8vm6LAQhuTQyrJMf2YmO7MsyqVSK6rQjxfHNtnBe/86LQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798039045;
	bh=DV8FzU9iSLj/nLAQFL5NR0HpslVkinz504uv64515qA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A6m/bmAumWcCMtgrKUM5wMr89rtVmVJDHB5El+sCnQGHeMcMLaGKmxusRVbiKZ7Ke
	 Pk2j5Hrh5RTkcqCC8V9vrMjut3Ob5KX7JSe1c5Z2vLdpet7SKdKOnABDjastUz3C0U
	 fpedc+fqv1ZOh8R6Q0PUEur8ZIvTwCozryDKN/9pkEMgTIGfYouk5XxI25PBV6Z/Su
	 sTOhsVMAvQ87138Rjmf1LCjQoPmhp0T9j7mitbfi5vUtfAqUx5xAYTTO631wxMM00z
	 T3v+DMMk0sq1PEiBxqMGzfMZK/G0qvOBAs1vXyIkyqmngFlT2KO821YCFWZ212CFKD
	 lGP/FoLdrsZFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE92F40B07;
	Wed, 23 Dec 2026 15:17:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C7D9352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:17:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 01CFB40198
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:17:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rOix8xde2Kx6 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 15:17:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 489A240098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=VL49gjqh
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 489A240098
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:17:20 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-72fdbc0d8f7so1058234eaf.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798039040; x=1798643840;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DV8FzU9iSLj/nLAQFL5NR0HpslVkinz504uv64515qA=;
 b=VL49gjqhxB90rtB39Lc0osLeaHWUv9jT6L9Ifr7d2bo2DPSsQlxkb4U4sE25jqBzqd
 0dto9LtODfhiT/+/wG97EW1xExd0HqyLRisdjgNPp6XlyTLIsTDbIXfYCyziJ+2zDaEU
 Uuv4Zeq1RaIW8f8v4zFwrDD2vmESUfwVvn5wE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798039040; x=1798643840;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DV8FzU9iSLj/nLAQFL5NR0HpslVkinz504uv64515qA=;
 b=vEx36IYlSj8wB8LO8IEFPk2KhyVMxL9AvsEZCnbOgW29gh3pX7dcwoe6jSTVXlOmVP
 tiZcU1/zSdIMk2ORQ6QGAmLchHJD7hqs+DrG2mA+aREOYSMJHBggx9ijrGmBQpkR60cC
 1TsHEBpWydNZnmr8Fvqc5VbM6smoFIZe0rMNvOHjkVduXipopcTzt7UiIxrvCCJ0+sNl
 PVXGmB02NS0sU7ZQTqY2sl5a7J2acG2Uf67aERN2d5phK6no9XoKn70zzmw38M+7dWlo
 FjoxmEBxqrtNl1xY/eCEXh8dfi+Avi12zMjd9EjobHgKke2958adWdSbBPU9Pp29KxzE
 zRIw==
X-Forwarded-Encrypted: i=1;
 AL+hErGnAB93zk8ZJ1GTfzyykkuy/jnlONGvZBsbnVLtrKdgHYYwnQ5fqxqAvwXSXgB4GXR+ANEQHyo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHo54pK5Rhl+OFB2qnLD9OFBnaI2HWM7fr+UVZBc+35q8658ryB
 Sx25L8YKmlL9XkM4UOMm4O/ActEEvo10U/fwgEFfxDeWeaoXX9nkq9aAi+hRVSsmm+145PrIc5U
 IvRel0md8SA==
X-Gm-Gg: AZFdTZdhDZZf+TNcLDxtKnMUymN9Bob/cjxAAKqpeplqOIxcOpI3xgJs9wOqaXdnYa+
 3klnZxUMY8si1YdaAOnCXIRb7gDhyjyzOz9h/6Mq7L/PMuDDcmcjoNxUbUkR98ZlMbKWlZBagMj
 0LNA5u/v6oNi8q2OTe36IvMm6lcY8iucA0bXmCeTr2gcvF2Dz6k1xIc+aAUdaX7JmVeK5ZsIyT+
 KlhjGcS1GXf2OGh+iQMGRNXtvr1jrNRTT+iM8mLzjytQbX1vU3lp/cjJpbPjl4LNsNGkIvaiFfz
 9tO8hBPv+YDBSESwZldYCYeakpU+/6DYeri6egkiKf5alShdbSJTqr7ID9WVKZDgbfvcXWqe8fr
 aqGD3feCE1Amvv96UscgsNTbCDOGxwxnEZI20TAlpn+9sjnS8B/jd0Dwa+zGSzf5F+bNiFLHHJf
 OBuL7e2jfvAXNVkPhRlj/W09w8seG5ETRAlHwKIS02mogN102XrxOiWGXxL765zZvJcf7BomwJF
 E5Pyg0C4c5Se26PbXuhw6C1CC7Wt19A6/Pt+h7YliS7uFC/FQ/lZYViTRpV2Z4fdn7AomB6ThnM
 FYMIWI1GIISD6NEIepYG4QDwkzvHenf31BxxQqqPiwYlgAbgcLAcVfXMcwRGZXFEfhsVNntL5/B
 hb+4N6vF6wxgM1KLStZCyiTb8ZjtKdxCYUKnvmf67+G+4F/spGXqOsM8nozfTVbm0W5AYvuaaas
 H97t8PK8n0Y9qHsYL4ODOELKQ+ehrvtSrzaloeJgy6+pIAYUxJmfefwpPXrK7ULTUGMURiQpXo
X-Received: by 2002:a05:6820:859c:10b0:71a:d76b:fb39 with SMTP id
 006d021491bc7-73abd60cae5mr3708187eaf.2.1798039039910; 
 Wed, 23 Dec 2026 07:17:19 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm14323392a34.4.2026.12.23.07.17.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:17:19 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: bmeng.cn@gmail.com, sjg@chromium.org, tuomas.tynkkynen@iki.fi, 
 Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: marscheng@google.com, jserv@ccns.ncku.edu.tw, eleanor15x@gmail.com, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261210181332.2899671-1-visitorckw@gmail.com>
References: <20261210181332.2899671-1-visitorckw@gmail.com>
Subject: Re: [PATCH 0/5] virtio: Add console, input, and pmem drivers
Message-Id: <179803903884.1143014.6600597822461765948.b4-ty@konsulko.com>
Date: Wed, 23 Dec 2026 09:17:18 -0600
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

On Thu, 10 Dec 2026 18:13:27 +0000, Kuan-Wei Chiu wrote:

> Add virtio-console, virtio-input, and virtio-pmem drivers and enables
> them in the qemu x86-64 and arm64 defconfigs.
> 
> The three drivers are independent of each other, but are sent together
> in one series to avoid conflicts in the shared virtio files.
> 
> On qemu x86_64 q35, virtio-pmem backing memory is placed above 4GB, so
> patch 3 extends the 64 bit identity page table built by x86 SPL in
> build_pagetable() from 4GB to 8GB before adding the virtio-pmem driver.
> 
> [...]

Applied to u-boot/next, thanks!

[1/5] virtio: console: Add virtio-console driver
      commit: 85a5cf23415840fb01e16e8216a27da578850c3b
[2/5] virtio: input: Add virtio-input driver
      commit: e79e93dadeefa98f6d8c3272da54b001a4b3ccfa
[3/5] x86: cpu: Extend identity mapping to 8GiB in 64-bit page table
      commit: 6da3089d44ea5448458d5d45f71f4848e9226f6b
[4/5] virtio: pmem: Add virtio-pmem driver
      commit: 92f8fddc671c42683fad81a62d7b15577cf98bea
[5/5] configs: Enable virtio-console, virtio-input, and virtio-pmem on QEMU
      commit: f3d159baf7ab8839dfe3b815d5f338273322a342
-- 
Tom


