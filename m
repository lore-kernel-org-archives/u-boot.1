Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58BC606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y6uEqPfG;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pB7RmJoa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D288040DB7;
	Tue, 15 Dec 2026 16:29:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wv7038fWSdes; Tue, 15 Dec 2026 16:29:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9357040D9D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352183;
	b=MBCx3iFrA5RhE2tXkatj3PFX3LI4pcIAFACOt+fiHBkGd6Di6MlTxdVRtk31n1isMaiy
	 /z8xdeC1UQcg8slD4UvZ+KIWAZLa7LNCHkBD5mvvrbKpqJpokEPSIX6ZnM/tau8i0h6hL
	 UcwZA3YUGFiZcIFVhuhnG66x2gGPSqn8f52hTt3Ju96+vaHoyt8xMiL86nmDSdHCFDQaL
	 t0vTaxRMrfBak2kvNQTJvLudkynC4uhhhBXrq3c3u8DAbY7Xa9lGftafW7HZ13cKS9sYj
	 NGAP1aiZd8NEIPVq+H1Wdeo7myrT6TUqmGdGDQp500bcRQU2I40wS21c2g+EA+2ZCww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352183;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=wvMZqPfbzaE1uByHZt1/ADbInShqW0NV6c6/DQ4U2KU=;
	b=cmpTKjSbt4V7STviS2pujNvksoYP/UUQ/9qW0flBTFuveYUxyD6WpWPo+2em8GEd0F5p
	 Y2rnKLEuthmhBmqRUwfkHSZQFsb/sYyI7Kymakbw4Jia4o961ziJbtRZQ5xMglxU999M8
	 1mMHpxmyi0BzaxP6ToDqIdaFEXyrgx0KPynG1NPNcwZlB+4nQHuHP6QQGx8tYiBbSyMn3
	 fPLswH8kQBqqGE0427W/VOgQHGG5d+bJlgzBcCRM7eCcEI4VsZnZvkKQ8hwQd8KpdvYvg
	 lVjQkMp/Xvk52KYU4WpIj1Wszv5CSOlor1TFXmM1ThKPFJsPmtZvYSd31L1QcJt14Mg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352183;
	bh=wvMZqPfbzaE1uByHZt1/ADbInShqW0NV6c6/DQ4U2KU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y6uEqPfGcaTnF2p5ogWUgKnhIA5AEz6KPlmRWOlpPAWVz7T5t7tWzSEpeiRUDYjtU
	 5+Q0uHx6lrpDpJJkmZA+rWqqULeBMWtE5A7RMb4nLai4UBJPYpmDHx5wlCxlOOXXqM
	 hV2lCMUO+a+4a1fQD4Y2P823jiNiposUxEgYQnUZqKsiiROzFFl/l3PxvzSyJgbYjp
	 XRLIOaWwF+wmC3W27xhEkCkytNMJzInvmiTNz+SC7q82T9IofHCq/SO2NgkGVob4CU
	 iqNc3fb4x0lyfIaKLjwAkrCQDFmV6pMghmulYvdQpbp5h1gRUaM2IDvvhc6PfbggaE
	 btc/f0xLZkUYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9357040D9D;
	Tue, 15 Dec 2026 16:29:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 35C03364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:29:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 27F01405F9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yg0iQPN6vKsq for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7D64D4005B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=pB7RmJoa
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7D64D4005B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:29:37 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-864b9111becso497623a34.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797352176; x=1797956976;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wvMZqPfbzaE1uByHZt1/ADbInShqW0NV6c6/DQ4U2KU=;
 b=pB7RmJoaZWjFw6nDainTNcfndkrlbGFfbxFgDh/Dt0afq2EqDZVgwGiCV+EZX4Fqxw
 sCu9Z9uYXASHonbjRtYr880tSLctwjAOns7K5jqV+htmnjrh411z4bRX6nMGxRwjimPJ
 wNZrQK8vSaqeGz6u/iHW3I6NAeu8PH7B4rd50=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352176; x=1797956976;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wvMZqPfbzaE1uByHZt1/ADbInShqW0NV6c6/DQ4U2KU=;
 b=eQPJ8K5A0dm3AvHt3/WIvseFahA3zFkWQ32tXnMU758DXC6dxytcpoC0gTuIZzPLzp
 osbwQimaS+7mdjSUBzV56Mpw5+a2omBcL2n5R5ViPclRk43gEbCa6u3nwzuAAFjt+uye
 LaDWm618+x8SmnwJYkO1lUznFSDV4plw1MW3etBTFVDkzKp0tP/lj3xyarDbCNs1vCq3
 y8KaQ4BU76xCXVpHpE2JTk3/0KJtHH/N8pnSRgL3RdYOG+QwTAuQm1ntNtdGJb/SP4EQ
 jJWUrY16JeAMjx80+OZXmmg+LQqi7VZBBB5u5FQImKZclpA3y3BP19Aon4Fl/UbehfN9
 1euw==
X-Gm-Message-State: AB4q+uH+Ifma3Mlf6zJSSl7jSFL7CF6sMI4Avpwvmz2TjexEvAmoe33X
 FkzIEiQ6RATIJCBI9FOWtOSKC24Ztwi4kLS62rCg2nmcGgFV8us4o8II/zPvmacJ6c4rZuM71NR
 3L9eI1wnPwbkx
X-Gm-Gg: AZFdTZcGYaGrSa9ZBUrMaEnkuZHKbvba447oSH/n4VDk9zA5JfwhJEDEZVQ8srs0CsV
 EtrrZZDjXZxoYlNADFT88/PFt15/34rAzPmRFuUW7bci4Kx88JHjdRoYF/Lal3r6HWBTkksnPwr
 Zd+Ug34T6vyw1C6F6Ju46XNvH97uAQofHaHX5+CYUbzjDaLaH88kWUDLSMkm+MBd+FqjcGSoNPO
 JcR1eBkLn0oJbc6oiFSOrOup36VI2s+FEVH4dTV6IeRw8dqLpWRlDianL3kvIQ9EfLpvVPYcor+
 EfFWoklVKcacRtBWoHIAdu40tlapOclBDm7T6oLeIkjHR6JrixoPn/hWA5XuNGUZEe0i8VCTana
 k+oSj2eQLlw7GSa8cKNa0JCcgPjfMg957LeLe7lByf5289iCdpyv4cZfizwu7AcY0pT9x2AzueL
 4Yl6iW8qOfswt9QWPHlwmDYB9JMg7kGd6Xdjp9UL5BRywDdnkuSjFoyk4WalUHhPwPECPhs+fOW
 b/TRLTnX9AXKSeGDQXITOvl7t5sWdUw8pJ4iLX89ZZL9Gw25pGR/UBNksFetBk9m1vXTtGl4SXJ
 YOgq3CXuuziSMbFiNizFTydloTu8cp9B4q4GTbmLV+YBCDYC5NuOvAnYa0OULdGBDm43gCwGwhK
 D0/1nAYxohkkxxfwr6cfVlpnjTxwd4C+NLr1YFtpquaAimeq85jCPf7WfhYh+f4yRMEj+BwXxLQ
 K0wLExZ8SA8lNPnCFHvRjLJ0gjKy+VDHM=
X-Received: by 2002:a05:6820:f032:b0:71c:602d:16fd with SMTP id
 006d021491bc7-71dfa1a1e5dmr2359145eaf.52.1797352176144; 
 Tue, 15 Dec 2026 08:29:36 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa2d7cd1sm2081130eaf.11.2026.12.15.08.29.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:29:35 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Mathew McBride <matt@traverse.com.au>
In-Reply-To: <20261116173446.3487821-1-marek.vasut+renesas@mailbox.org>
References: <20261116173446.3487821-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] board: traverse: Constify driver ops
Message-Id: <179735217508.282827.9122319456222392489.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 10:29:35 -0600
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

On Mon, 16 Nov 2026 18:34:40 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] board: traverse: Constify driver ops
      commit: 492b03877061ef9296829a21dd74cab554a355c4
-- 
Tom


