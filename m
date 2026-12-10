Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CF6606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y0QmIO5h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpzeARom
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 324E640BEB;
	Thu, 10 Dec 2026 22:32:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zO_T0LZTvkVg; Thu, 10 Dec 2026 22:32:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B849F40BD4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796941970;
	b=GV6Xu4Y4NeSHFU53dZqCVFO4w8yYVJbBD0zKbF0F0gj1lzJ2NtvP4Jm3t5f/TFqOkFcB
	 qCGC3osUoMa5f8+QBDiulEkJ1/dauIYOSZ50WrxQnPCqaLHTEoPkVC4pslgDc9Olco5qa
	 8QwXvrZtI8QVRen/2QJUO2/vHT+DCuYC6ndlkOykJd75tx9ixqTbncCgvIiPPMwVn1M7c
	 d5HupdatHAt3kUnWm583CSNz41sYGXdKEi3M8Vj64o9UpQ1Sd61bM5o+Vlvw3hH4X5IOW
	 yfxzGcG2AjPaAM1lJ+ss3pql7rCvclSacAbeEkUI99krQa0P9mNuNM88/+5Wng2ncjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796941970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=f8ool6L56H+MqfouI9cZbDEIYo2EO1IUvXEQeDTLUBo=;
	b=H6kuIYXVd12f3+CJY8aGNKAoaoRNpLiWDqZaDFQCkLYPFlZ7qGY95703Qos8946SA5vn
	 spzhk9NBGHd51Pr1i0YtUcpnLcOv1T4LFo7HMbD3Gmh1tPeOpqcFxtHDhjBeqqFPmEqS0
	 TcZRqHcdsWpi4DuOxAJI+3OhpwOm69deoje3VbIhbVSwgQI2lpDKkBVj6Qtuplgnuysc4
	 Bb3y6mxSN2wd94uiTThsWYzUSVAxap+pIMXPujzQ/4Ymk0pby8mjAPjqSzX1FHiL1uNwd
	 OOZntOF1quDPEzCguLl2+5EX4V0Y74DD9gVyKqspWkilHy7MDfeo9vfxwjEvi7887/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796941970;
	bh=f8ool6L56H+MqfouI9cZbDEIYo2EO1IUvXEQeDTLUBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y0QmIO5hLNCZzCUmK+536UGyE2QrxujWEkilpi0efnd3bBsETlmT36yPf4ZrCIB/+
	 d+CZ/H6rgDs1zyFP6urO2T+Jy1ylFdlGtc+6+t5PlUNTzRNUUmGTndz9ZXX+2C3dz8
	 FnkotPiQ0sCwBU4XbkQznUmsr6MyI96JLpTlFoKcvD4aPK5A5BFNz4CXTIVhihCH1+
	 E1NBqqZI9g3IDXViw0wISjSHkdgIJbKqykTEjwHyZ3Oeld3xAbN+gq78iVWkxHelOW
	 v3gxyPzeXWBBdeCPLecExQ4V3TR9mK0fMfQcZDicYf78FB0y5hNPofFT4H3lTQOSgE
	 6ZKfQfm4/lLVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B849F40BD4;
	Thu, 10 Dec 2026 22:32:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CAF7A36A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:32:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B177160821
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:32:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sc5aXIbaN9DY for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:32:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF17360661
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=KpzeARom
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DF17360661
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:32:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C205161168;
 Thu, 10 Dec 2026 22:32:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F75B1F00A07;
 Thu, 10 Dec 2026 22:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796941965;
 bh=f8ool6L56H+MqfouI9cZbDEIYo2EO1IUvXEQeDTLUBo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=KpzeARomL0zI7eqqRVUMcoWttbONQ3x9esCPokM11AC2XDmkttF4HNhmjWWHe0yBg
 z/4c+E28lKv+guaMuOwbQtFL3TyLgtA2PauRkG0EU5Jwt6CAL+6+NjhMMK3HOkr+7N
 FzgeKHdD3dJwLCpREV6q/lf04sMByc8Cfaffb/MCyL6DS3iy1EwruKJg/lS7nFZKEM
 eoy0FPLnfEVwo5z1yddR0c4O3gEtFBVuY3YBWIDXCbaqfnBqgJjTDrQ8F4pdK2NS3L
 md6CG+iPIjI+eQSBWBvDwmkjzuB7foK53JTZoLmFqHc9b1pmCdgwOnR2QiD6jB+sjV
 5DgdHebFy2woQ==
From: Yixun Lan <dlan@kernel.org>
To: u-boot@lists.u-boot-project.org,
	Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yixun Lan <dlan@kernel.org>, Lukasz Majewski <lukma@nabladev.com>,
 Tom Rini <trini@konsulko.com>, Anand Moon <linux.amoon@gmail.com>
Subject: Re: [PATCH] clk: spacemit: k1: Use generic CCF enable/disable
 callbacks
Date: Thu, 10 Dec 2026 22:32:41 +0000
Message-ID: <179694192423.3478816.10312998858048904160.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261124-k1-clk-fix-v1-1-fca6382fdf48@pigmoral.tech>
References: <20261124-k1-clk-fix-v1-1-fca6382fdf48@pigmoral.tech>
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 15:38:04 +0800, Junhui Liu wrote:
> The custom enable/disable callbacks look up the requested clock in the
> provider's clock table, handle its parent and call the gate operations
> directly. If the ID is not found, they still use the caller's struct clk
> as a hardware clock. The gate operations then interpret it as part of a
> struct ccu_mix and access invalid register mapping data, which can cause
> a load access fault.
> 
> [...]

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!

[1/1] clk: spacemit: k1: Use generic CCF enable/disable callbacks
      commit 6b7b0a01cb682c6afa3f61bc7e66459f4bd045a3

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
