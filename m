Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8DC606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o+M+Gj62;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HYTANRd4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EA470821AD;
	Fri, 18 Dec 2026 21:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1HFo_FRg9xaM; Fri, 18 Dec 2026 21:56:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 418C48222D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631000;
	b=bpfhyiSQMdOjWuMXagvatKj8cwgPJmq4iKmESSiUMzFakyNoYrWstu+U7zh/46/Ma2Vw
	 t5F4qial1aLe12ZZO+xnlhIUPYPY8vKXlIc4sk1UOaolKGQ83sVpOEqcNL7/M8vJlRTSN
	 mdkIVuFdjiYVdeZgXaCFmqiLgykrYfbZmM39hMkm7GMq4yUckPJ6Ong2b9cKIp1EmD643
	 HOdDw72vk/4+vmmhhWggH0TvEBBtA4OAXHGspaP2kAk/OuWCIImmJMNAsojDszvr3kcI8
	 4SgrOzdQ2SfxAjgV4h4LYDMrJ0TrDG8UPrQ0wf22bB+7YDuAHSXJvHLfrZMbHMEulOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631000;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ShzRJNV8mxeS6IzZX7IlvvzhQOhArv2zXP0ltyltngY=;
	b=Da2x0id3WuIRlJw2hZbdAXnOIGtX2FSt4QgAhGC5VET8ejSCmi/dB8L95xftT6l5VKHm
	 8PuKbZpw7w4AmCCj0vs9PdGddNTpT/gJycICOmFTFOZHQQQJhv4lE7uvywsvs2IVNV0NH
	 P2dfp07JFVTpZlmVK1LpDO9OOMrQHIlDI7sI2mxOXMblcInc9U2ABYr5S34piw4CEc5TN
	 0suv8naMgz4sqnLqBtgRp26EytK6p/qT95thgrTZ4yR3bOPw9enWPIuwvuP+Dtnay4NYw
	 ccq1XNcS3ioXlmRPpAXSqJ6QEJPyXxUwwoVBxHgiDZuhPTTzvbHtnKTtzTor7YbToWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HYTANRd4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631000;
	bh=ShzRJNV8mxeS6IzZX7IlvvzhQOhArv2zXP0ltyltngY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o+M+Gj62iwYuE7oO7SIteKZV9EPC4Gb7IG/yNSycsIqUNFPTuXMCnJNrN5Twy8QlS
	 mmfhW5ZknAwgwVhSDr8ndoxWOZfw4mubCw67dyogRNc+xz48QqM9uDZn45rZ7nYbET
	 eEPnClwDibHwi7Vf4SWyv7ojQmKU8QOFb4wQZFLYlngIxLKsz8WzA+QAfzbNnVGhTi
	 CHkJnLdnqYW0HijVA1BBufU3U3lT3Dn2ydGkjU0yrHeGjBfBVNcPANwSwP0GWM99be
	 QFQQbQnAhxOVl1hiu2Vpbj4S6Fbecn/2PS6G1lMTH8i+MA7EJxxXAA2LUDy1t8Jw5A
	 6xhQJa9vD4bhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 418C48222D;
	Fri, 18 Dec 2026 21:56:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F2FD311
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 613F381125
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RpGrKjydU9_u for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AABFE810A8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=HYTANRd4
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AABFE810A8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:35 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4d3796f9f13so1468940fac.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797630994; x=1798235794;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ShzRJNV8mxeS6IzZX7IlvvzhQOhArv2zXP0ltyltngY=;
 b=HYTANRd4y7yo+AFXYJaYEH12Rt+9sF0yVDs4MDSJDe4yPRSVlBeDRZc5wWuJvjNUeu
 BPM4uSVR/WfPAdmkxXBupF//xCaZ5FnOhflGfexTni6WxVIGiFai4MY/hbn+vt1iJckl
 QkLKmPW8iy9XPbXHrFq0Hmg6C+ojB9FketGpQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630994; x=1798235794;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ShzRJNV8mxeS6IzZX7IlvvzhQOhArv2zXP0ltyltngY=;
 b=YDmSqjxM37VEo2NYh8qDbEIP3l9lx/0qm8GtIcjdnMP3v6BORYuZ+YsrbTFaljmYFD
 umKvclrhA3mw7MFIP4O54ACw72Gi4cWCviXacO+WLfx1HeKlFHq1jB7umV0cZV/9oK1z
 mw/xWwnM/Tb5Dn+qlLhiyQ2zxXwqAHhilQ5Jg7jmJItE7XyA6vdUut3mhft/HG6CmE9G
 NvLel/5CnqC8jCY9p2Qg7obq4K/c6K7A3da2TD84M0ra3LUuWHFqfWNWlRGgV8gV7U68
 WiSEFEZVKjW+HNnA/iEH3odkqDs1DS01mGTQAWTmZ1W4vYLl5Yf9tky2uP38dU1jSjIO
 fUDw==
X-Gm-Message-State: AB4q+uEHCW96He317wRB2ckMlpniCrhOR0js9NM6F6L3Oqii243hxPPH
 Tg+D6TyvdMK0fnVVpKKVYWHI5Y3cufq6VVW4dVTW8zy/MxNtSJX0jDV1u9OQ3wdZOFy5/BTR/9B
 QMBe/1y3Q+ZQf
X-Gm-Gg: AZFdTZcE/cPTSAoE3hbTRUjk/6uZ3PF8RMTMVoxa4tRUANdyX4Jbz682kS+t4eYoKNs
 qLVYTjJgXTb0yllShE201NbtIpXXgojCyRKJQTBS8DsebL0yNjBi2ZwxzR7BCcs2N30PHRjqURR
 4LuaINDLEEC5U5/p5hTIjuPeW6f4uulvQY1Catn8jSoZMAvScBZQa/mlekXqpvDuVtst0c0xV6O
 piniA1/tAJwxYLxFOPTqxBCTScvcbPmJGVwXnOeWgwLi/myeKKVu6rritd0EjBE/U9wYK0DjvIM
 2fn73i2H+FDIerRz0h0HUJdLsb4x6wJBLsmHbX7fEw46abkQ5OZxH6g/35FaTm4cG5Mx9fCH0us
 lUILp5SVfFcfPtc/mDHX+yJp0ZYW36vmaKA7jMU/49l30QiiHXEAMEkTVNEGKB7D9f8HkAVzh1j
 HL2hpTdlP2YBg5pw17798KZwyk96m6fk0h2laEja0UdyT8r4LHiRB9yzDd8QixZ529tPX4bLKxn
 z6Doj4lz1EUn9vbvR0pv2cJ8jSGRyPPJJ8yUlzIcObhUFc4MQZLhb3cfBuS1uBKFq6ETJE5wD4B
 +TeMZAUAYObJx6m5npQItfalR9Ya8CQexbg4geJsbQKolUz6tsQZ5VNaf4kaHbx+OruxUxoId3F
 a0zNsUms4pRH5ZPGwpvhWw5OPQ+EspARfVXqzbWgJ88j4X/47jC7fUK+3DXOtWNsRD8zmGWwD5U
 JY9Aq42an9VjTJbrnW8uYYgN8CiPxvoJQDEo7Rn271Dgfm/8GOBC8=
X-Received: by 2002:a05:6870:75cd:b0:475:a1ec:9623 with SMTP id
 586e51a60fabf-50c8ecdbe44mr5199867fac.37.1797630993810; 
 Fri, 18 Dec 2026 13:56:33 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:33 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Piotr Kubik <piotr@kubik.pl>
Cc: Aristo Chen <aristo.chen@canonical.com>
In-Reply-To: <20261211-pstore-deflate-v1-0-eba15f9a4133@kubik.pl>
References: <20261211-pstore-deflate-v1-0-eba15f9a4133@kubik.pl>
Subject: Re: (subset) [PATCH 0/2] cmd: pstore: decompress compressed dump
 records
Message-Id: <179763099323.1640626.2757894028408346421.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:33 -0600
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

On Fri, 11 Dec 2026 18:36:46 +0100, Piotr Kubik wrote:

> Linux compresses the dmesg dump in ramoops by default when
> CONFIG_PSTORE_COMPRESS is set, so after a panic pstore display only
> says "Compressed buffer, display not available". This series lets
> U-Boot inflate the record when GZIP is enabled, so the panic log can be
> read easily from U-Boot when the kernel no longer boots.
> 
> Patch 1 fixes the gunzip()/zunzip() comments in gzip.h, which describe
> *lenp wrongly.
> Patch 2 does the decompression.
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] gzip: fix the description of lenp and the return value
      commit: 5bf66bd3013330baa40c3e3e8b989af467d1ff58
-- 
Tom


