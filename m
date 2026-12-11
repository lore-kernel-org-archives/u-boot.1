Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341E9606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 11:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YdDLgYxs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTg1GTJz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 043E4605E8;
	Fri, 11 Dec 2026 11:31:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tUX5ZO2TmCQy; Fri, 11 Dec 2026 11:31:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FBB86066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796988670;
	b=XnZVua8nK8yYdyqPOaevrVCZc9oJsiwEVcTOg4jkHmKJ23P/MTLP+2UCVXwlAIWSyXLh
	 3LjFW5yfmcsHoJchR1h9OskjztbMSBPQIvS/gDBQIuFfxU8Otwpph3YpXrYnX8hJDJS2V
	 3n/PoaQYUIVsW8pFnx3Oop3X7h/f6MIm9F+wKEdlZHOTTDHGYXhCoyuwwuqeJwREJl2E9
	 6P8UVEzF0m/qPobN2M/s3dOIfuAdpHH9+Y5qEnnUZVLoRGR2lZLGiJS8NrBhPmKvHus9L
	 3Sx4AZCJ8YIhRaEFErqVMJ2Wx9Fibxsjmr97lkSh3WRqTFiNCG6kGH9RHVZxpH8r6Lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796988670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XhKzpz5ZjuHKccJRE8w0v7y9H3kn1z61z7Oyl27YPxk=;
	b=eBnAv+adIcdJQStE8aPWr1E6xeJSw8U/i7vzVBasSn0fXgMFcU2CfTzo+jUG2eF7dzwm
	 /rpDaNvekFW6zs7DhnCnpDE7m3cDRTOX7JZkHwmO96BfunklwFmZu9Z2Ve19H4su0ZMzh
	 WEBQKexWva8rQOMCN8BkCVpPabbFCqiDWckyE3scTWQOVjQ2izXlQhcrPJGLKT2PRf5aX
	 9LEuqXqMJY16JfBpgVo5aL531YFvKnwY08+gyH+gR89Lh9N0BrPLrvJKHSc77QvWmIDnk
	 4EVJ6UHgxQbj4JukHPM6sDHdsRyjYbONL2jX0Z6cjGZrtGI2fLIEyvcBH/H87z4/3HQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796988670;
	bh=XhKzpz5ZjuHKccJRE8w0v7y9H3kn1z61z7Oyl27YPxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YdDLgYxsDx5cywSE2gGrUum1AOW2FIEodiBg6n+4Qnbe5ZTcRxXqdDbtCa9phSojl
	 1grmlM00u4tJWrM272AcVsg7cHVxB/PFXjlIhgAHmtXVuQ9bch3aPbXQ4pra9hDb9S
	 f6rMrqrUNVx4Sz42Ev8CuS+L+f/QCzJ83Y6EZc7ZYYFB+iXs4/TqOP5UEBbpE77ZVv
	 Xdy/jyvGji72SevbnfO5scFKgDWSbvcpQdWmirl8ytSSN4ZCTvmty5uHTvpjN/IKHo
	 o/rSBDDI+B0GXy8R9aMrIKYC+30K0TWFJka1KMUg+FV7xVQ2vesFeby9NxcIY1AeX7
	 77jnDyFQ1tEqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FBB86066C;
	Fri, 11 Dec 2026 11:31:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9158B426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:31:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 77D28406FE
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:31:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A_LbDUyzz6pL for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 11:31:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC1E7406CD
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=OTg1GTJz
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DC1E7406CD
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:31:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7265B614A5;
 Fri, 11 Dec 2026 11:31:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79D21F0092B;
 Fri, 11 Dec 2026 11:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796988666;
 bh=XhKzpz5ZjuHKccJRE8w0v7y9H3kn1z61z7Oyl27YPxk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=OTg1GTJzqcUKkG2ug1tPAnbhX1clvLOF4A1BHfEtYxk/Q/KiDHZOQn6LJ1hnWyIPG
 v2IdhA/cSO1pi7V9P+qduqk0Hr4/OAJemnVpiwqG7Ug9y9F0XsFZvrMUnyDoMiWAlA
 MFhA/3FTlv+HU0qkV+cT6+tS4+RRlKnOOy0/x8gxB5aKrdS+TigLdkhqIFDlwxI8ZQ
 8GRriY9wXlc16+l28x7PmI91ULaYQjVKJ6cFN38B3aCG0cFmy3crQ2QDiMKTgwjZ8U
 dX8DkJmWfxHCQCYtgxKiXKTOgZnk6UlOhA5b2bwckSB/ciJcHd9aYDXtx2mUG58C/x
 CcOS8nwC29cUA==
Date: Fri, 11 Dec 2026 11:31:02 +0000
From: Yixun Lan <dlan@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>
Subject: Re: [PATCH v3 4/6] ufs: add SpacemiT K3 UFS host controller driver
Message-ID: <20261211113102-GKC170650@kernel.org>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-4-5623243c47e6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-4-5623243c47e6@baylibre.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil Armstrong,

On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> Add support for the UFS host controller found on the SpacemiT K3
> SoC. The controller needs vendor specific M-PHY bring-up, UniPro
> attribute tuning before link startup and analog tuning around the
> power mode change. The M-PHY supports up to HS-G3 on two lanes.
> 
> Ported from the Linux driver posted by Yixun Lan [1], keeping its naming
> and structure to ease comparison; the hibernate, event and PM hooks are
> left out as U-Boot does not use them.
> 

As I plan to collect SpacemiT patches and send a PR for 'next' tree
in a few days, are you ok if I also take patch 2,3,4 along with it,
or would you prefer to go via your UFS tree, then I could handle
the rest. Either way should work for me, thank you!

-- 
Yixun Lan (dlan)
