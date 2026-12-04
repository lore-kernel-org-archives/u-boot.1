Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0127F606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=phJ3aPfb;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=aow41OUj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A17EF40DD2;
	Fri,  4 Dec 2026 18:30:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3xFFRBHlmyOO; Fri,  4 Dec 2026 18:30:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0721440AC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796409000;
	b=AFx6L280yL6oWnszaaEQBBVN+um7fe1pgJt7Ocn+JpHx61YFZQoLQBffBZhWW1rdfC8D
	 NBZbcgY6sxOWxOSQOynU3Ow/qivQ4A0V7knw1gaoTlmNRyJm4UXpXHKMavuDXGADu+Ryc
	 7zAI69TctkVcYHJQJeC2slPvOu0LREztx2A/vC/mVcZWJuFpHWLL66g+xc9M+lNmPpnJZ
	 37JxKoTBy7sEyGnL8sfSsEYxdJm4Hy+2dopgtHERC5E7thx1NxGNXNalXtwuL5WGIrZ1Z
	 8VG7StciuMpLxmn4FMkLY01DqCAhjya0lgQkZ2r1fFWXyPQqZ8x6vlZIy+RC7MRtGUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796409000;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dt7o2an+fFU6jHpchPxAYnhDPt+RqGyCtROjmsnHNk8=;
	b=Z38SUnaYlcNG4ndRTSTEZuN6W6XmYpz+Vhn5+CygbiUoXWsmX8dSu2ciagcKKeu1b+/w
	 pnF2C849dCKEEf0sK0MMt1giWHtxqij/lWDmMciObu4d26wbJVtrQ2zVGSeYvMmXwd+fy
	 5eq2UQnBApRV75lshlfG7z70fzosQ6ExnrYRj3/OitqzdVcZXJhqOAyYEM5aKaMg76BiC
	 s1aKpPZLxcUmxOlswrLcbyfbgh6g59pT8gowkvjfX2HUggSBTZ70PR3im+W4Chp3KpfUK
	 YcKUiHGxu5RGhoHEP6WVPaPKHEeUEp1qyWgqHDGZjsffDdtt1j6K4nE9Iu5gXotr/hg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796409000;
	bh=dt7o2an+fFU6jHpchPxAYnhDPt+RqGyCtROjmsnHNk8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=phJ3aPfbByKp7+RZmx8FMBFnZehm4M5ttBMZpLGXjDVUMDKTajhvwPvWlI0Z348vB
	 uJp+5JbPUbYd0m3saLN9k9wjZ8l0WWYfsz+/S1vZFzU1U521ttIFKhfUgQuU+t4pYQ
	 vnoywC+f3PK1KMJVmLbwjsSD6Eb9iBiYqbhCIWXKV1xk4cEF74PwJaRgWMgQKHbJm7
	 qh8NDBOmADhQd8NQWKdUJLS47SZhIaF6alnPVRtDR52u0CgdoneLXA3b/aG6TMZCNj
	 dHHF/OxzcGN9X9QhsqM1P9a2uDBEqx2ZhuYwB0QXbUSaHYACsZ8fXSsyvOFg50Xp/X
	 rDau5HTdWEO7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0721440AC2;
	Fri,  4 Dec 2026 18:30:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C1A12C7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:29:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7075883CDD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:29:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qS9HzzDsNH4l for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:29:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B570183CDA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=aow41OUj
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B570183CDA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:29:57 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-71b0d330acfso816133eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 10:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796408996; x=1797013796;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dt7o2an+fFU6jHpchPxAYnhDPt+RqGyCtROjmsnHNk8=;
 b=aow41OUjoRozZRpz3Hy6avQrRqC/Od+pGcI7R02ec2smGsaOtPiGbu2JWwRouT9Iqx
 zDteRZmhoQPMcRxxoybjxCcjz1jL7/xP7DcmGtiZQx7U6bOyg3cO6oCXaQZd7TPLQqzk
 t6ZsN98xRfid4cy+CbPZHAccKFc62KMajTRuI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408996; x=1797013796;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dt7o2an+fFU6jHpchPxAYnhDPt+RqGyCtROjmsnHNk8=;
 b=A0lcQjOEXV4Yzq0iEUQVADVFHlMDG7gUTFZIFIL5KmUpo1Z9nlqYChXUb8lP9p4yjZ
 87ea2Brj6eylF9Jb0FQFGcDdlj99BTbhnXOdsS6j2nlCVz08++mjpwaTdz0OEUgDtb4K
 fsCLtYVfmjRRBzGyOimdAhnoRfzmuRPR7PtxqpJwj7HW4oBSDZXxjWcD/C+MGuX/XW1q
 2q410RhOw/mRigDGASLdP/AXfbR7xEIgf4YffRZ4k0lfyLxhPTTJwrKQBHt5r1/UehF0
 JgJXSrMCVOfJbNVL4sXtb4FTyVQs1WrcPuY/Sy0q6dTrKoyxS1fSDbCSos23juZo9cC7
 OHqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFfeS4q21KSoN1xbxs+FBl69oynDUlMjaKMLwSk/+u8uT5RcghKFE/nyHUE4KHfiZ++GZ8twlU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9PEY1his3jiA2xTlxndsaBIxy+1JpV3bw7ajirZBWY+8Y7+WWT
 wbTiOighRNgsFrXsfNM+Ubv10NHqTtM28d63gx/oqp8LS0trcIgGWyKVog4JiBQUUNokXte6mCO
 yPwUq7nPnWZWr
X-Gm-Gg: AZFdTZeB9VC8JZQeekym+3/0MWfeFGz99OkqQv2CgPvYw2tsXxCwbUoC1auwuGNSg8w
 aD8Nnih8yaAVSeiPVI37GImKs0bpt2caeWYwHM7DwMHdCrI8xwzdCNC0ajhODEzs3aZm9hUzLPA
 h3td6iOw7wGz6VFi7ELLgwfO7gd5PsKnx7x4qZdEBgJgnCEwSEcfqsMhT7N9x0X62SO2NAHV/IO
 1c64apTZhdkpDih6fhxpN3hlW0Gwl6K17it8+Br/XCjtSEqFWT+P3M3P0RpU1iorRqeedmK6xti
 kG0xElBvm9vfqlLATBYpkmjN34PY080gzUcLUjQl6iY6g3B4aZJuCe5ZiZiQpc9BYH/lAhGDQrc
 PwrCR1kBVGDwlahh4tlRkOihAPkA9RPC8/Gevlhn2zL0wwpfwaR/kY1zYxoYR7xsISy8oqhthGk
 Or8C8ZwO7W1LHr2sk6F/3Kqct7iniEUjYP7ZMp3sC5ggSk6bHVskAhR9v8tppGqksprRhQt70K/
 ohh7YVOaVyOcxqVnz6v029VBjgqqTKM+dVEqtwrLlS9NrZ1lQ6W5Qch/Sse879B7xKFpz24kpaJ
 IYGnJoxQ+Gz6rT2qiJCPAD0SsysjFQIJvTss1fGN2JNNHWGii5ognZrR9XAPSUM7TV+x9AWoXqT
 Q/1qyuGj/o5m7qSpcbuKIKCgqBqppfETNqIWS37TXiBlydIhEg+NfPLbz8hzKDWBIMbyD3fYta6
 o2e4EDc6TDRnvuTBwX2I0poGjZ0baKmA==
X-Received: by 2002:a05:6820:8596:10b0:71a:d6ae:502f with SMTP id
 006d021491bc7-71bf208f1c1mr1215145eaf.40.1796408996428; 
 Fri, 04 Dec 2026 10:29:56 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef0cd34asm3129918eaf.3.2026.12.04.10.29.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:29:55 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Wadim Egorov <w.egorov@phytec.de>, Dominik Haller <d.haller@phytec.de>
Cc: upstream@lists.phytec.de, u-boot@lists.u-boot-project.org
In-Reply-To: <20261114020400.131274-1-d.haller@phytec.de>
References: <20261114020400.131274-1-d.haller@phytec.de>
Subject: Re: [PATCH 1/2] board: phytec: phycore_am62x: Limit RAM_SIZE_FIX
Message-Id: <179640899536.2162521.3236254965615860793.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 12:29:55 -0600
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

On Fri, 13 Nov 2026 18:03:57 -0800, Dominik Haller wrote:

> Add guard for PHYCORE_AM62X_RAM_SIZE_FIX to hide it from all the other AM62
> configs.
> 
> 

Applied to u-boot/next, thanks!

[1/2] board: phytec: phycore_am62x: Limit RAM_SIZE_FIX
      commit: c064697cbd027d5995f0da229bd754b824e1c47a
[2/2] board: phytec: phycore_am64x: Limit RAM_SIZE_FIX
      commit: a56182a3cc8af86bf412e6b636e88e20b1202032
-- 
Tom


