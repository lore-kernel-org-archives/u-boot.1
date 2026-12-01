Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534C2606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 22:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ljulBGet;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kPPrtB24
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2422481E8A;
	Tue,  1 Dec 2026 22:12:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nH6Pp_7sGhcS; Tue,  1 Dec 2026 22:12:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5813281EB4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163126;
	b=aIqnJbx8VAohg/XE5Rq+H87cHYGoC4hDXpyFNwTL1GSVRAP6ZvZYDQqwt7SMjNUxecJO
	 4s64B1VLUuZWSXTZjwcgTbuWyq8VSoL7TuU/rCE35m3FEWUOhhFE/pGGL/WK0FHS/txx8
	 2/vEpn+JJMPh+Fzq6FOktGKSUst4cOEWi0T4TYxj0eeyn1Qn20OQ1NiwBJVAuy7tyt84g
	 5hIwHDGgKCFtPGsjEA0mwt+Qko8wsCP8d+Edp2p8kkrrtJslgbVVQk2g6ZXCTWZPYWxeg
	 IRtgotFW7p6NOQTVJr+86L9uC/o+XtgUL5Jj+uGTCtvB3Pkgb5xUqsucdkSMxqO2+Yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=O2JAKy+VT35eR/URavyosUeIl6qTbV+B98g54yMUpkI=;
	b=lAK31sosg3WXQiwqK7iCUJwb+IsXEc4RMHyB/sVVeiRZLR5U9JL6aEdHTH/0Bk9978wH
	 Xsi6dg4/UyCjSAnw2H3IKTRjXgc4QOBkJdOfDD8clC3hddDzoGpPeaDgN/Fsu3plYqWQd
	 scx6O/ptfLTLC1p9UyT5hoBZkly0Zb85hYQsEJmOwY5AVpzaMl/tDuJKWSp055bEUouzm
	 nnduEIE1g1cB2dtpGR08YpZq5uPGKPXfH60bg72POCtI7dmca5cJd/i0AEsRPs1vKvIx4
	 iCUrUngnFYg7NWeGAIfM4/PZ9CUV8W+H9OLtsBnuspKbKW4rVeY6LIX4szOGbeHlMeA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796163126;
	bh=O2JAKy+VT35eR/URavyosUeIl6qTbV+B98g54yMUpkI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ljulBGetKOUnn+QjH2pa7ic7pqWU/n4+hT7FJdU1KZd+I1ckauUy0NoU0NDX5lNwN
	 uHV6qsT4aJ10Kk0tqwBL1jFbsblRQZ6OcaJ6wcBlRWVlxuFGDI74xJNPQpSqDY1Nqh
	 VENRtIm6AfjbK/1nx1txNLEyEcFJjrrJs0ZsQd4Ocy7I9uMRXt1s5XD9NPaFdIP19W
	 nF73fg9/J1rtzRefOZp4Ue1+3OEVAYgf02PVkuWr0WAxaEi4EEpUPOol5x4xRxPeJm
	 rFH9kkpZgEM6td5aisj7xDH7f97K9tQxrhESXJzMnnH+/KsY3WE2Bakrx1b6w49HKj
	 IJjuwkNsWdVEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5813281EB4;
	Tue,  1 Dec 2026 22:12:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 277F74C2
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:12:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1918B4018D
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:12:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vf5sLRIdDfjM for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 22:12:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3EE674008A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=kPPrtB24
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3EE674008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:12:03 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-71af0656bedso7567945eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 14:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796163122; x=1796767922;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=O2JAKy+VT35eR/URavyosUeIl6qTbV+B98g54yMUpkI=;
 b=kPPrtB24kX35JwT3OryHmRvkKNxIijPevJASPEFqsoJ9nBa6gdfs0V0OfHKlUodyMF
 l5UWHnudlDx0OWInyqNYCzBaItrIfy0EiIwDyCOOjzHFGlIbxwhQm34epCr3EKjxIFQN
 0DMEDnZPLH5bZ+FPM9/WJ6jdywIrHBTatGdlwc1dwo/BFcO2PuxEOlsuolwpkuAvw7Zz
 hWMh9ktfqdVXFh3GTUg6CllxewTvAXMX58vv8XoAM3DRTPbJppjpds6e5yRfMXr8PYxS
 XUHvdsSXEHO4Ax6khV+BzE2rge29AWsQNJqPJahYoXAViUkQv3O+Xymq9yashhuwnDyA
 ZkGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796163122; x=1796767922;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O2JAKy+VT35eR/URavyosUeIl6qTbV+B98g54yMUpkI=;
 b=rp1Xr9UFmhB8FUxkcjHxcFKuT/vceKlqWvYK4UFe5ZHNFwOQuqXqh7ErZQZKynUF1Y
 FWhOh1i5ca97Ferc2ojWnbhK90xyI2aVr2CGaXDprxQ8Z+QxD2a85lNRKmCRCGovM4y4
 ps2nSYjk38QmR0f5IEw2kCrdwBFobL1RQO4hkUGrvuCOqboUiPI4EYM92/2IIAM1+7y1
 R08njhVVsp95NdlgOL4qNQrUV9b2qLyDktBzie7imOfQ0lJqiUQrqjyu57CN8QF+LDFt
 lRtfNPeyJ9B8BrqJim9NxU6RMwLFhE70Zn3P4ziL0LFsGCmSYaB4ACbvPFmKHX2X4XbX
 wXPg==
X-Forwarded-Encrypted: i=1;
 AL+hErHuLFQiLRWTiNjRlQAuR8KK4/J3tSUrQ0NkOZJPWSmK1WPElvC3PDjLMTxZ498aQBjCPj3gmnQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+dSx8eKDT2Nzwb6JLUUntc4IieF7RD6dKvJ8i58nYSxYRKO1kc
 BTjK1hPC/el/BvuEAZPEIpfMHLc8t5BVDu+WqQ3mxdV6BaZvCnD18KfykB+XuHZOoD2zil+ipIZ
 e7CIV
X-Gm-Gg: AZFdTZdDk/ocoTBYHTMMT2KiOtLWkFSU2opZwL6QEDz7mt/yHSBJzz7BienxYrOo837
 SGD3YZ/xpA+8mu/Ny4t0EISUCNCehhM24xGS0UDrTjbzRVtfiitktpH0BfB1fs++9A0wdDrnzLW
 ujA1ZjOIjZ7dLZ/oR+7Koj6CnqsRwUbBaTnN7AQOhxQdBEDx/O/n8QWtul/C56mn2v+hsMn6ZzU
 dKvabk/i8eJkFF+chcpIm9qwxToUacfbqiHWulFiXvYODux8PM/HpWUJV/jKCpJuUfxzp4WtD7W
 s+Ty3jbshQRQshGo+dL8XZHFV3VyDMMewUBRZ7LCRieTHBX40htz9LQqIlvR9oTg/Vrelm0O0yn
 uxotkjK7yBF0beWAiI3ag5v0PVJ7nHO7NGaZsekREeCgaDi/JSFbxSzbE9L9XW4X/avu1WlpKSO
 rZvfGYvwLIwqcwOPBAYdyHn/cXRvpikcNUBElLHJbCetw+7gB3LCOi+pvkAFUGyeZEEH1XbTngy
 jkADsQNDWi+jcb6S6Fi0WS12BtzvDTrn0xkRQnLTL+UjHMySP7IfjUafsA5epqdYH3xdQWKcHA+
 gR0n9RyUMslVSQZbUFFCJaGASwZMvmWd
X-Received: by 2002:a05:6820:c454:10b0:71a:f543:d4b4 with SMTP id
 006d021491bc7-71b39586643mr21698589eaf.73.1796163122388; 
 Tue, 01 Dec 2026 14:12:02 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86316910337sm26340180a34.23.2026.12.01.14.12.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:12:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/4 RESEND] binman: Add HSM signing support to
 pre-load entry type
From: David Lechner <dlechner@baylibre.com>
To: yan wang <yan.wang@softathome.com>
Cc: sjg@chromium.org, alpernebiyasak@gmail.com, trini@konsulko.com, 
 alchark@flipper.net, paul.henrys_ext@softathome.com, 
 philippe.reynes@softathome.com, marex@nabladev.com, raymondmaoca@gmail.com, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261117095322.16813-1-yan.wang@softathome.com>
References: <20261117095322.16813-1-yan.wang@softathome.com>
Date: Tue, 01 Dec 2026 16:11:53 -0600
Message-Id: <179616311327.3054856.12663532537975317174.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=615; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=Y7uWOZjh9tW0mfeu+M6+AvZeacbj8CEEw1cuMVoHhQY=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrD0Yp1KoR6tTJyeFz0ApQh5khbyvvpECML8fXE
 I9sKViYeSWJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw9GKRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/Ax30H/2IBjtycBq7XWrmlJgHRo7kM74A37IIvrxQi+NE
 0X29Lay1Kjp+yShyWy1qvHX5NzwPyynrf9Ocy7YD9Xb+90tg4YVlRgxE7nvjIp8vcbbvdgy7oaq
 ndgYRwZHBz+ftQK2dXlMcgHEL1ejuwaltDR/j1HrMDD08v7zS1mpAqNPmaDEwPHSVUvoszyr0c2
 VXdsrVlhYmbHUn4H7Vg/bGznaC8fOBjCDXmlPkhOOjgFd2tdhax26ILarkBUJxz6x3n0LVKu4S7
 KEpg6w0Gxssd2PxhH7vmUksRqJskWR2Mz/CCRNH1QfGUGbFtuHJUiJRVuOWmsq/OnFvuIKU6Z4J
 FKvY=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-17 10:53 +0100, yan wang wrote:
> The pre-load entry type currently only supports signing with a key
> file on disk. This series lets it sign through a Hardware Security
> Module (HSM) using PKCS#11, so that the private key never has to
> leave the token.

I just noticed that we have another series that is adding signing support via an
OpenSSL engine [1]. There is an engine for PKCS#11. Could we use that instead of
adding PKCS#11 signing through pkcs11-tool?

[1]: https://lore.kernel.org/u-boot/20261012101054.2104707-1-lorenz@sigma-star.at/

-- 
David Lechner <dlechner@baylibre.com>
