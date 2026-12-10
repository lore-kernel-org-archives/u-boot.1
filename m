Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DD8606A335
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UzOtNJ74;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V39ljYtW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE94160B74;
	Thu, 10 Dec 2026 23:01:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8SN2vQnvyHQm; Thu, 10 Dec 2026 23:01:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D201C60B69
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796943668;
	b=TWG/vD0JTUyLlfEmNtzkx1mhhfK9vWGew2Y238d2Vs8BqY7ULAReoynotXewN5ZtIQEV
	 3HVy/x59u7fDVafmjWTzh6m4tVtnAm10BAEkNx4e0KbP1yFttypJk7x5uUnj6TH91IXE0
	 9S6ohaOTcFTexmK5BftGOWjptXZsUlEEk2sVHjA01WDmXyjt7rXE9XtUneXeyo35pAna6
	 SlRmxrlTvZKjiCWz4lQJw2sxxKy6ftJlEVfiwKa2xvNDPxSvYzFUlxN8PTo185E6i5s2E
	 t2F11m4/th1ptRzxbsjr1nM7UUgUZ+ekb6x+bEW6asyNqeiQ9+fVACXd0oRJjOwLCTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796943668;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CNY3pj0INdJrn1D+qxkUhgVYKQhdCc96C3gbZzyewZ0=;
	b=Iabb8yoFvBNYsEmzDZ90jwIFA7cvL506FnokMJyg81GiIcZWfDdTolB+/LvX3dU7jfCn
	 fEdsD7ZxP2Ea5ir+1WvBZpdP6dKYkEzfK6tiwfIcV9GDzTDKjhg0U7NLvn74E8rZ76xVZ
	 4PDSDJGtY+1/pc1mNaD4Z0o+lSanQPzH+eCaAt+X6LEvEvRF9rEslEd4wvSLmME0DdLwN
	 EG7SXUujAjp4HFDM2otCcm7v6XqnMNul2I4k2Qc15OUWb7si45lgH6y36rK1hbzRK3WCx
	 M1+RFkgf/73yITsvJT7t3fiSSHy0HtlYUbfPea+GRrxLSTe3p6wCgzGD/SI7mgq7jlA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796943667;
	bh=CNY3pj0INdJrn1D+qxkUhgVYKQhdCc96C3gbZzyewZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UzOtNJ74AjbL13glvZxMyG7DdMAK5BbX63Q9tRjCPdTrXA+zd8s9c6CKul3/pUObK
	 +MEzPCUrlGKg2f6CP7h+9Q5XngU+fhmtrMIYbzwzwhZ4EQWh5qjw+9tIuNPGor+Tqr
	 HiX4DH5M94teXBXHQeByMWFSMAni0Y4qKBPHWihsVjFMpg0Yi48Au6XRErflCKjYSp
	 C6YEPq6dTYH/aT+/Gguk7cq4pD0YRYDgCVA1bQSwio0IumgbAP7sXQcvxvRmdNK5dP
	 8lIIrg4FSiCoTIrS8Q9iz4LMdOMVNBIZma6Oo2n7AH+fZE0GHc/nVyI5LSZjSl/7lT
	 ECfrGIcv1qItQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D201C60B69;
	Thu, 10 Dec 2026 23:01:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B36436A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:01:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1CE5D81068
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:01:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4PxQM1kZigZN for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:01:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2A54880848
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=V39ljYtW
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2A54880848
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:01:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AA21A41A24;
 Thu, 10 Dec 2026 23:01:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116B61F0092B;
 Thu, 10 Dec 2026 23:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796943663;
 bh=CNY3pj0INdJrn1D+qxkUhgVYKQhdCc96C3gbZzyewZ0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=V39ljYtWeaRbjfPdNgGrWMBx9gL52kjs0jRHxqE9azB3XVLJ0XOU3w2xeoTvxc/fm
 K+BrQYXG8QXRjoEKe/IAfxKkh8LoGO42BCFa4SB/nbcadqmwjBHcafnwoBnOWFMpkH
 97BMSgjse26ZnMGzsqNZ6pGCrH+UGDBr6JL8ml+pGlTCQQnkA7fbfD4kgicFHHU2ym
 Ji0nl3zx4SbdabPMC5zVJWHTrb7oofbff5w43PPv0UtUcafPwuIH4Fev//U7xhlZNZ
 3B0xsKbLxp/J5Vf7jH/6Sc0KVzt/xdOPzTngfw1u/aMiSkweP9l7PL/6S2R2pv6jT+
 aomoMEISMmQTA==
From: Yixun Lan <dlan@kernel.org>
To: u-boot@lists.u-boot-project.org,
	Yixun Lan <dlan@kernel.org>
Cc: Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>
Subject: Re: [PATCH] clk: spacemit: k3: use dummy clock to solve parent lookup
Date: Thu, 10 Dec 2026 23:00:59 +0000
Message-ID: <179694364789.3483893.10060045797909719367.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261121-05-spacemit-k3-clk-dummy-v1-1-966f095638a9@kernel.org>
References: <20261121-05-spacemit-k3-clk-dummy-v1-1-966f095638a9@kernel.org>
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

On Sat, 21 Nov 2026 03:29:57 +0000, Yixun Lan wrote:
> Clock named "external_clk" is defined outside the clock subset tree
> which is not registered yet, fallback to use "clock-dummy" instead,
> so the framework can resolve the parent clock lookup successfully.
> 
> As the result, it fixes following clock warning:
>  clk_register: failed to get external_clk device (parent of espi_sclk)
> 
> [...]

Queued in SpacemiT Custodian tree at 'for-next' branch, thanks!

[1/1] clk: spacemit: k3: use dummy clock to solve parent lookup
      commit 0b03f2c2de0c0f2b0ee73f3eb35203f3726e6737

Please note: This branch may be rebased to a more recent mainline branch
before the final Pull Request, therefore the commit hash id may change.


https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
