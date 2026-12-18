Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BC0606A688
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0IRCm4b7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fe4RxY90
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE203409CF;
	Fri, 18 Dec 2026 14:08:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rDBH5Jad0CJ; Fri, 18 Dec 2026 14:08:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 105B640626
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602889;
	b=LsljNMS179MhSFQAtPvh0Z5QSaEaxnX0bFAfAaP/9MhMTsQkJJriBWpxCvLXPzk+M6Sz
	 fC0VP0kf4b7vdM3+k7bBvLoVteS6AVfPtOen4hWyk9xg9jT6InO0kSPRW8gNakzNm9R9x
	 eu/jOXPhrBYR4xtG+V0LIU10od9f03G3JYImUTHUeZ/6iGMHO77uFIvDeb9YgtE1RaAEy
	 Y+0BH/wv2R1y1S9JNzC76SpJDYFH7W1ngGaaJlVnQYxVpnrW6RwhMCR4TBWAHkFtnx2Tz
	 AZwXH1C/acXEegw9p0SBG9STozRI2JHS1iiuwC+7KJo2yoLiloddRImlOpBZVpV/PPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602889;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=G8hdBYs98XIMkdfPylrnvgJAYCGFKoC+GIlqHcJI6qs=;
	b=BkfnFCEvV5wWRT9dlvSU0K61K5Z20i+xgEBMSZeyVgCIK0SEBpCXnz7FkGwX9VdO4/i9
	 7ISt3r6pC6DKk+hzlMpaembYCCEtMSEynOr5P4HEBS9hopFyZwnAGZc5rG8RdFcrRtAtI
	 C5LF3DHoYhrWe41++sf7y3MEMsOg2PIM6PEyIy19rTRzXho7TDKVjGYrIUrp9HNklI8ZL
	 8S+57A4gT8CsUo4CDtgTOTGepEIDhPnuH7Fl8IhhtxPtwqG+J3hwuzr8v9yy/YrK/cbX/
	 JRE9wcBROaFvt5blinFFPuvphsC7XC8KfpN1EJrM0tVyqIOqz3Q+FYF0S5sZv9medDQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797602889;
	bh=G8hdBYs98XIMkdfPylrnvgJAYCGFKoC+GIlqHcJI6qs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0IRCm4b7Q8t8EkBez6ZCzrN8+UIeCzxtCZze3dVT1LRWQZ+5n2rItmqSk1klZq4EI
	 WOw56t1ptjBfiAPyghHcZpCJUq/V0kDF77NRd0Vm/hlhyjYF3qk6AZCUSgfmVs//Bj
	 A3kD/L/QPnw24mgUzb0tS7sJQ3IWj2VNBQ9VBhzGtSfgT/m7pSCZ96tOVzjvAzaJM9
	 c8TDsGwAOvD/8nlaVCWHCri9qXS1Wip+y977D7k6zebQkX0EZHFn6zvOELMAY1Pd9q
	 E1XRwldD8DNyWGC36R0Y2dv0ppUbnOe9gVp1drDLp4Q1RbwxnwmbTw7fSV8/YMULaI
	 2jMW6kR4F6fmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 105B640626;
	Fri, 18 Dec 2026 14:08:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2961AF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:08:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0F0A282024
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:08:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8BkgM5-LIXQI for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 14:08:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3DEC881F44
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Fe4RxY90
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3DEC881F44
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:08:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1037A42F25;
 Fri, 18 Dec 2026 14:08:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3323E1F000E4;
 Fri, 18 Dec 2026 14:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602884;
 bh=G8hdBYs98XIMkdfPylrnvgJAYCGFKoC+GIlqHcJI6qs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Fe4RxY90kunRLSVtbZ6/ru+6Z99SINUB06/r6/K2K6xXoZCjLdjmMHq8HqsZAQmjX
 WOpsXvv5v7BIJvMZzQqhlfmEAgc9Dc+gfWKi6jvm/2FNRzmS1hyBlTQf+mYrNVeK1O
 sv/aFHuREAE16dKaHF+1VCeHJPLcmAjlt5HZ5jkQvU+VfXbFhZ56U6MLTrT1Vm4+yF
 2rTMnMqCH4bs1HHm7HUNc7o2ebgUvziHJPkVk7krZcLG+PoSdkJpJBp+TnXQOtiuCr
 H9EZ8ySXUCGvDb+dSs5l2057MdDiPRzvANuabfARfD9Es+wXceJw8xNvWXeXp6Gqrc
 w30m7iemXv0Ng==
From: Yixun Lan <dlan@kernel.org>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Julien Stephan <jstephan@baylibre.com>
Cc: Yixun Lan <dlan@kernel.org>, Lukasz Majewski <lukma@nabladev.com>,
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Trevor Gamblin <tgamblin@baylibre.com>
Subject: Re: (subset) [PATCH v3 0/6] Add UFS support for the SpacemiT K3
 Pico-ITX
Date: Fri, 18 Dec 2026 22:07:32 +0800
Message-ID: <179760260933.4072674.11800658759646712318.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 11:11:27 +0100, Julien Stephan wrote:
> This series adds support for the UFS host controller of the SpacemiT K3
> SoC and enables it on the Pico-ITX board.
> 
> The driver is a port of the Linux driver from Yixun Lan, currently under
> review ("Add UFS Host driver support for SpacemiT K3", v10 [1]). As U-Boot
> has no hook around the power mode change, which the K3 needs to tune its
> M-PHY, a pwr_change_notify() op is added to the UFS core.
> The UFS reference clock, missing from the K3 clock driver, is added too.
> 
> [...]

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!

[1/6] clk: spacemit: k3: add UFS reference clock
      commit 5fcd0c03a87b978658414acdf25d1cf4b2b89a81
[5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS host controller
      commit eecdcc008d1476c5018c1365385ee68b92a21b86
[6/6] configs: spacemit: k3: enable UFS support
      commit d8eed54b8a59a9ecd3c798c5013489899c450a51

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
