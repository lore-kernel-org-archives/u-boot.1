Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720F7606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 22:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qWWOtAPM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNBIH5zq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A65EC61025;
	Fri, 18 Dec 2026 22:12:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dKKIEpHf9F_k; Fri, 18 Dec 2026 22:12:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05B1A61010
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631975;
	b=T4hErz9A5qXz7HgurgM5ZdW1SaY5ADrdZG/7bi/ip+cnV8Nk4IPNs4LJFg5IqHR0WniC
	 2sJ4PNoLcx65IsPo6RRI38M1I94Dqmz9A0yxTGp9+hZRJgzpPO9w3PHMYmTphII6ptezL
	 v5qf8OB7UsLGjZXWAp66b1MLniC5pv4oDOBbOOFztQUif1WVwOd/X/7tUCjRePFu/cXUp
	 2dqz4JfQMR6DWjn36nliKgHaKgVPFVqOGmrAXIULWbzBiZVT2l7bzcbY253+BDqWhge/N
	 XCk34j+O+tF3QeL5fhaRmck9bpr4eukGfi4Nj1cp/UCeIpqacQgRP3Q4R6CWktg3mQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631975;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CzLFtjhQETRtRqdMbSPCCzL3i243vswPXtuGrhkt3YA=;
	b=PhUbPKpAh42fv41OfboV3WjzE8/kTpl9GBDQe4xBq44eqb1nlEu0kUcxmCtdqq2MYK0d
	 XULehwGa2JyVc4Z65Jxp1m+W6AsNw+AGy5hdDbQ1KPForPIAAmZwzdQqy9sxPubVttMd5
	 SpVZBq92XlxeIirW3vfysdDfMiuxQUkSh7ji4j0SyJzO6rwunQGqahyrUsCO9nOGBJNJc
	 3mT3b5QQ3KxuR8N6rnnSF1cqIm9m/WAuAXR2iWtdwlJWS1yHqBiS4sgtUKSrrE3KoqQhg
	 9YFK8P6TNObjN1d7M59GcDPw9Ff0fRr5dEr0IW/ln0ZVtanJQoupGw1MRWfTG1DV+gw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631975;
	bh=CzLFtjhQETRtRqdMbSPCCzL3i243vswPXtuGrhkt3YA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qWWOtAPMICcxOGQamsqIi1tpkKW/mv8WT1cToS33c5bzwpKgBMG0qHaOf1NyaTONE
	 qGJJ58VNZeIs1QkKIgmBtUUWq3AJqH8VQwz4UxFMy10oJvtqDrSPw1KlxLPhRq5siB
	 NUgIPTPFcO9F97JG8xAoCV4sKj+bB2qszRtk/HUXJsJFycltxMczt0mgI7sIJK8KP+
	 Fr2zYD1oMzGuxE+buge4wJwadOlMkzrYu/OU8TVEKtLw6WKt5KGktxo2dV91V/wDOz
	 iNkaB2J4zg4IGlp6K3sk8ZhPhQ8qk0EC5bg9GAd7OGM0+2gle5eXz9wPNXaHs8BM4G
	 q82mcQ6wPqLzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 05B1A61010;
	Fri, 18 Dec 2026 22:12:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CE48C311
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:12:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CA85282350
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:12:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LaerhCr8toJm for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 22:12:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 334428233F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=jNBIH5zq
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 334428233F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 22:12:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A86AD450A6;
 Fri, 18 Dec 2026 22:12:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 122B91F000D9;
 Fri, 18 Dec 2026 22:12:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797631971;
 bh=CzLFtjhQETRtRqdMbSPCCzL3i243vswPXtuGrhkt3YA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=jNBIH5zqnq3i0amdVqMGKDBoVTzKbAptHc9dcRaugX9RDu3w84x3Imf01lUa2FCak
 USovw1r5duOfA9a3xlqn7rvJJevXUtqhYnWj3ZUrn4TM/JDn/QG6egxOk7sTwVVwke
 mLuHrFO520v/UTaXIVy9g2V+rqrJ3CoAr4AUWlT0wer3ouZNwpBxx0yRycwA7g8+tK
 PIEarSj0nkirnhn624f/m8AQX4Ym39Fjy2YIVNpFoX9NnT59TYHXjAFJd9QFuQlojK
 aAc5Y5nN/rdQcZa3ME5On8z0sOoa6MVqLAHdHLptyJb8R+q9IPKg5Azujqm09FtrHJ
 sRafUKoQGJGaQ==
Date: Fri, 18 Dec 2026 22:12:49 +0000
From: Yixun Lan <dlan@kernel.org>
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: E Shattow <e@freeshell.de>, Huan Zhou <pericycle.cc@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Guodong Xu <guodong@riscstar.com>,
 Raymond Mao <raymond.mao@riscstar.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] spacemit: k1: add Milk-V Jupiter
Message-ID: <20261218221249-GKG253862@kernel.org>
References: <20261012151530.1564771-1-alan.tseng.cs@gmail.com>
 <5d323a11-da4e-4071-bdeb-ab5c03e8f85e@freeshell.de>
 <20261012231656.1769480-1-alan.tseng.cs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261012231656.1769480-1-alan.tseng.cs@gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hung-Chun,

On 07:16 Tue 13 Oct     , Hung-Chun Tseng wrote:
> Hi E,
> 
> On 10/12/26 15:59, E Shattow wrote:
> > Please firstly send a series upstream that adds such trivial nodes as
> > appropriate to all supported upstream spacemit/k1-*.dts boards.
> 
> Thanks for the review and the pointer. Understood: I'll send the
> bootph-pre-ram nodes to Linux first, as a series covering the K1 SoC
> nodes in k1.dtsi/k1-pinctrl.dtsi and the board-specific peripherals
> (EEPROM, PMIC, SPI NOR) in each spacemit/k1-*.dts, justified by the K1
> BootROM boot flow rather than U-Boot. I'll drop this patch for now and
> come back with a v2 that references the accepted Linux changes.
> 
Would you send out a v2? let's target jupiter support for 'next' branch

-- 
Yixun Lan (dlan)
