Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA2A606A324
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 21:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gBzZOaHB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYMmYpXM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 10F4140E4C;
	Tue, 15 Dec 2026 21:45:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5PmjbZaKJZt8; Tue, 15 Dec 2026 21:45:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E14C140DF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797371133;
	b=TDtyGtadtGzryrKDh51y4StAbVs+/XlWqYjDA47iI2pAQ9+AVWMcXkhrqyrjmWebK72+
	 KXjkvy4dH/tWHPyyq2sDbu0+HSxhhwwwuAIJFvd0bOpRH2y7RoTPUdEWbWqBonssV1XDF
	 +8tI/qbps400uMG08SxR5+15W3y6xgEA7oPjc1R7x21JLa38QEVWQX33cQCHjxnNtAx6c
	 iLGh3xI9yYXTBsXPBiTqXptnJrgh5EjmrsQlAzmYY21fovgRL+nQ5PUUOhulfFJNK8QLv
	 raDQjD9V/oTDtcbrH/0hmou1GHpYQMCAPQuAP67oq50alC/XMfQmAccRygSjyHol4tA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797371133;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AUAQHq4D0Bwmpc7nkSU/2aSEM0hc/lqFPrQ4t/vjsbw=;
	b=b3eLrMNpHtmozt39y7tEmJyrFZTAaZF2O1vn7d3GDAHmF+gXThUuxH3ORl7M1Nm+L9JM
	 4BARJvMm5/Wj+ndbPfcAf1X6OQWIkMiUNW5652HQ7IyafyLi3ZMIlijg0KEsWxtW+uLuA
	 VNWgqGXc/0zH8oLZYNS/Si3hSTBuMN8D3bInO/ahmi+1fZhhSB5JbdBjcIXOdH1viymXA
	 opqUpHDZjFrhHeW/9JtGkD9QWOPmJNRomr6+EFt4b3qKA8ejO2yKYyoeLVtxvaVlr3sUQ
	 bDjzubq10sWpgZx0FBozNRlmjmrXp8kfjxBg3kDq/iJzEywCM2WNZH3+Od/MuSWvlUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797371133;
	bh=AUAQHq4D0Bwmpc7nkSU/2aSEM0hc/lqFPrQ4t/vjsbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gBzZOaHBipy9KOYmuE0EUZgaNg3+sjvRgOLx1DGtqTdGiYtVL8PIwXyC93A5ZbYy5
	 xkLo/wFwBP5lOQ+m0WiWuJkuhAal5nGE3iP9ARR8dOA2LXNDudknpUnsns/ufPINac
	 p2uBBNApKHg5MvohoQLiU0/fTQ091LR/IJqRlQ4ba2dlv93Q2UOapvHDAwa4AiqoYP
	 FE+rUqeoWJ0NJoNct/o52UU+A53gJA4TiHThV/26zQNYfWqN7NEf8u1PvNnUWuAY/s
	 bZHio05ZlCc4fJtczml6XZ4UKfeByE160FBUE2YAaR6DRrIr/GOgA4CDFN26wbimrd
	 KxjbwwOzfwkBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E14C140DF9;
	Tue, 15 Dec 2026 21:45:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C9012372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:45:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BA72B4018C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:45:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aC2q7rV8rgPu for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 21:45:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F10A8400D8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=KYMmYpXM
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F10A8400D8
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:45:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 721B0400E9;
 Tue, 15 Dec 2026 21:45:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A251F00936;
 Tue, 15 Dec 2026 21:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797371130;
 bh=AUAQHq4D0Bwmpc7nkSU/2aSEM0hc/lqFPrQ4t/vjsbw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=KYMmYpXMP72+H5niWaZeMvyWWbdYA3lUVcS488ZrIigCk+ShSmHKGsY/CmZTNRbKF
 g/7iRZI8mFbQVHY5W4Gal/zRZNYUG7dmPXWZYrjKkA14PoK/pTHIIXG6ps14q3Cxet
 niJWEeRUHYQX5BE8er+HUJ9uYk4RuNTrMAjhTl/FS15lhkrPFqC3oRQFoHuPdbrSa1
 tEnaSEiDQw5sJ0+oymMpdBCaFJAtKO6OKbsXSTK4l9nVHUhZdXAVsStd6wt3aWrn1p
 59nlZg+sN97KJ9Gv5t3h55cIKCzur6lN+rnfVNy3ZyQPX97T5+31bOCCg1Rpq/pjfh
 ed9Af6aXhuaQw==
From: Yixun Lan <dlan@kernel.org>
To: u-boot@lists.u-boot-project.org,
	Yixun Lan <dlan@kernel.org>
Cc: Peng Fan <peng.fan@nxp.com>, Lukasz Majewski <lukma@nabladev.com>,
 Tom Rini <trini@konsulko.com>, Junhui Liu <junhui.liu@pigmoral.tech>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Subject: Re: [PATCH v2] clk: spacemit: k1: Add QSPI clock in SPL phase
Date: Tue, 15 Dec 2026 21:45:26 +0000
Message-ID: <179737067654.931083.17161431477271958788.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215-06-k1-qspl-spl-clk-v2-1-64c8f5ebb37e@kernel.org>
References: <20261215-06-k1-qspl-spl-clk-v2-1-64c8f5ebb37e@kernel.org>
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 09:24:26 +0000, Yixun Lan wrote:
> With the fsl_qspi driver support optional clock[1] and SpacemiT
> clock driver adopt generic CCF callbacks[2], the K1 SoC boards got
> a spi failure message in SPL phase:
>     Enable system-controller@d4282800 failed
>     fsl_qspi spi@d420c000: Failed to enable clocks: -2
> 
> The problem is that k1 SoC implement a reduced clock tree for the
> SPL phase, which currently has no qspi clock support, while in device
> tree level, if a qspi device explicitly request the clock support,
> fail to provide it from clock driver will cause a clock failure.
> 
> [...]

Queued in SpacemiT Custodian tree at 'for-main' branch, thanks!

[1/1] clk: spacemit: k1: Add QSPI clock in SPL phase
      commit 278ab380715ddbd9fa8bd4ce8acb7ef2a135b8a2

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
