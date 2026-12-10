Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB471606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BPNn7K2K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCOYNl0X
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D6D3807AD;
	Thu, 10 Dec 2026 23:08:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f0EOXrARmC16; Thu, 10 Dec 2026 23:08:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1B55806BA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944088;
	b=c79te7t71knm9Q0M4VRg1KHw3VAmA/Fd2QK/InuPSPsWVum1FtqcGCN4LwrrdgmGv31n
	 GdTswyFjTyujPH/QsLl8gr3XCRNxCJjrefCov8TI6ZWuGqEXgXm2OMT8N/8LDWeLl1HQ9
	 mxO3ShvVG3I3czdT1JXGiymgD+M2fYfTtiORY92Bl30epDPW/LpcCu0oj0JWbIWzHAxC3
	 8ypMG1cHcpiF1e9uAm2mtLl+6YE4WFP5Gp/a7IeThfwvMmZyRlo/mSk7AMr5uxlkKndpx
	 zxfvz0/ZRgdVYok+KaaECZ6ATckT4uoKseY7GMtmJ0tzow6bhLAIkzpOvFYmh2baeJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944088;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IU7Bbew8Cu+UutG59qyAFxLWy38eeShey0Ix4rEMygA=;
	b=IJFtldLjoxENBR/ZuHiLxltOIpTz/J9t2+FwzKNvSFQZlO0LqdMPj4mTOblYtfeewIN7
	 TKn8IM7nV5tIhqAKwmFQMh5uo15vLGIMYirNWyXKfS4/L/dIJjVR60pM/4EP/WBOpiKZm
	 vUBraPnX+5QdHljPg9m8OlOCmDEUO+v2G4e399I3u20bf6tOCRnWUerFkW7RGcnyw8ppL
	 4GbfcOtzGZjJ0NPfuYIAmy+ymUmqAieS7KBOWwap5+NfqvpWygizdkgkw0L/52XgbB4yO
	 MsTcX6aW63VPb8NfD1M2yUfyDhO4N0YjD6HhggjzOoy/nG+ng4OmOkrYrQhpTZCOdgg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCOYNl0X;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944088;
	bh=IU7Bbew8Cu+UutG59qyAFxLWy38eeShey0Ix4rEMygA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BPNn7K2K8qfZRc84SWCFFucHgTCmSuYvnj1aVxh+Td9gySV5lsbNj+Syb1LORR15y
	 PHBxF3LNgYZuwHoLoCfzco7yyEBk6qfLj65LOtgZudldOJVUEiQ8wqR/YMHVWqfVdq
	 RlNRo0A8xTYxBt1uhSciWHJ/E86XQfF2zetOGFG4pRuaAf5loIGBuKyVR7FSTY8F3m
	 68AHeUwWJLOztS/J8htzHIBU+9nSq1Jy8LPJE7oaLsL5YqtwRnGUcvNzrC6XqFWv58
	 mjjb4VTqJeSs0AiHw+0oToyut86UaiDSxjFIILQB5L/RzMdqItrk2Cu9hgFMPir6mi
	 xvh3uYlWFTCpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1B55806BA;
	Thu, 10 Dec 2026 23:08:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B0D98426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:08:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 96C68806BA
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:08:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9AUYcKJahbgw for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:08:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D1C8480626
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=aCOYNl0X
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D1C8480626
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:08:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1A1BE42E5E;
 Thu, 10 Dec 2026 23:08:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090B91F0092B;
 Thu, 10 Dec 2026 23:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796944086;
 bh=IU7Bbew8Cu+UutG59qyAFxLWy38eeShey0Ix4rEMygA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=aCOYNl0XiYLP/VqGmdb+hyk28LcDSDRaBdRE/09JWColbhPCxyTzsGkxJB1/1KMab
 gT8VimLmgJeM8YZ2mLcwpYRmOA8HkRbSC6gw3Tz1olRHiUiO6K1WbJXStetpzMpQO3
 /LvuWGuVvH+0YfiCV/g17p3GK6ritxRx0sHK9N4SEufIiS9uaLvCn3idT8K27gJMlq
 Xbv2aL/JdKSEuXpJ4PTVO3TmJe2C5Tah5CAjxejgODO5qu25l0grQH7+uGr91gLe/N
 np1i8amTraggVXmQ/d+oIpbSZsrRopbtRXi/pArTvGJKy87f1AS2V0t61wowWCu/wV
 jPHxovp8Puy1g==
From: Yixun Lan <dlan@kernel.org>
To: u-boot@lists.u-boot-project.org,
	Anand Moon <linux.amoon@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>,
	Junhui Liu <junhui.liu@pigmoral.tech>
Subject: Re: (subset) [PATCH v3 00/13] riscv: spacemit: Add GPIO and pinctrl
 support in SPL
Date: Thu, 10 Dec 2026 23:08:02 +0000
Message-ID: <179694403546.3485403.15436232717080766601.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127103030.4647-1-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:29:59 +0000, Anand Moon wrote:
> This series improves SPL initialization and SD card support for
> SpacemiT K1-based boards, including the Banana Pi BPI-F3 and
> MusePi Pro.
> 
> Start by consolidating common U-Boot-specific device tree nodes
> and properties into a shared K1 DTSI and removing redundant
> board-specific overrides.
> 
> [...]

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!

[05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl driver
        commit d1275fd57c9283c988d3fdf6d3e188055b43a100
[06/13] gpio: spacemit: Add SPL support for K1/K3 GPIO driver
        commit 5ebbe173a40d5922ec73c9d9f309d3850c6a0227

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
