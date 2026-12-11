Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86718606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yOSCgkkZ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hxltcp1d
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C4EE40550;
	Fri, 11 Dec 2026 10:58:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OcNCqUaQu2tW; Fri, 11 Dec 2026 10:58:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A197240553
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796986700;
	b=anAZLAwMYw2dscd6ORzgDxyxkwNWUzlAf9YBMbxT2537s7SYLrl/83wAF0Y74qa3+sNX
	 T4O29ToCz9G57NNuNUd8TTlyGpxdZ5oa8FBx3lrKgIQRejAptL8FIumQ7WpN9UqC+l3WZ
	 9TG5SUfaGSP4LLLODiwY/Z3PsFMVMXZyvOtqO//u9/ULXQS2MCmuI1/0iHz8zcq55VGCg
	 LI/TSioRBpBtV/dh1uYeIB8/XKLY02TIEBeLSVkq3q+Q5Nn5qgeg7XD/0AA4ojIF1UzAS
	 eZCHgMKOEJIAH8NtIxikGqvUYXl44qsvklsBfvF8khtkiWHryfqvF3Za+ujAXlnXqow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796986700;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vPpGGfgE5xsF0ICOXHW+RZd4wAev8dG9ye6hNJLMdwY=;
	b=WhW4MFfgg9ZeY5sZz+AUlpQjLHEbX8q91ns2WatLf4WkXavYeTlwVCEarbPqPJiHBCOe
	 KHbnAImLckVjHqR3CPARhM0EYmtcQBpzDU0bFwnadsPePtxKmfXNKcHxmw8DaWu+LscVL
	 2zFNecvyMqD/u1y9dGa7D/Cej8IjVF7q8aWRHBSYWL5+O9UbF0+ID+nV93M+r98t2Wqkw
	 PwPSmeZGCkFOna3gCrf+5DMAeQFr/yGxgVNfAn/jV6YQTJ/d3ughmVFeIfxnImZD7UsBo
	 HzhIuRq2/slFxMDcecmqYKc8pLbqX/l282L20dEkPdVXTJetn9UUUA73bi+mcgU2EBw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796986700;
	bh=vPpGGfgE5xsF0ICOXHW+RZd4wAev8dG9ye6hNJLMdwY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yOSCgkkZ+DKhVfcGIlYikkgkX7PMHtiRkxAcMaVwj8IjPjWhMCep/b7FQnXW1L6lt
	 fxDMVzPBmXrTUPy7pe/zSdUTK4Qb7Qn3oLeO6fvAbSxMknr3lZcYsID0dTXTPE09fz
	 Z4+W7I/4+zubwcAosyl6NIUJCx+nEUNTFZdMphkRgwAY2G+hqDi/I2ZjPJzAKP8tq5
	 Z3nq1YR+gjmt0EnRkgLvml9IDvBgmOy0wnz3HD+AZh4EHesWqfLGBd3VyX2NVBxLBN
	 vRCYL6nWvW/nPHz4WqDlTp8Lo6yzky3K2Yi53cXKsfyYYJhcfz5TOVHkLg7ZgoNae+
	 aBSnjpUQVjyKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A197240553;
	Fri, 11 Dec 2026 10:58:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C5A092FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:58:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AB6A760681
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:58:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HcZCPG7jBTHp for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:58:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6092605E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Hxltcp1d
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D6092605E8
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:58:17 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-48e47347279so440738f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796986695; x=1797591495;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vPpGGfgE5xsF0ICOXHW+RZd4wAev8dG9ye6hNJLMdwY=;
 b=Hxltcp1d+edtAe9FjmrnmKRfyyS+GgoRXr0+Qe5Xp54ESArjbhDxisiZVeV+MJ29s4
 HDgXzdK8WPuiXRiqNANPd5TwB0nG3TGT2J75BhGPKDX+/ArLdBjAv1m+FiMoKRvWkz9n
 8uy9Bm/SvGnjtXzd0FWahWNukEjzJPXhT0oJRGzUxzp9XE6vnd339WgrWPAoiMPHIRiF
 IlnbzBPeOde/yX7iA+G19aV82+/N8joxk26GCSE+V9BqSycxTFVmYUsemVvNAlLht2/t
 n5IVLYoC707bmMAPPrE2q8rKIPhpPb7W5E93ommzaRMCmuokiJX3DEYDXPXoTsTih7WG
 kGLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986695; x=1797591495;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vPpGGfgE5xsF0ICOXHW+RZd4wAev8dG9ye6hNJLMdwY=;
 b=EayFfyTQXxYEYT7eLR5Cvr/NXvdP5HMrpch9PIyd1NixJ5lTS9KtV8btrbrJmOmlOF
 dth6y8oZdsYboRXbgiCOTfkh1rkv6sQehlWT9rtMXBvnmy+leFrER8WR03HIwoYproLK
 OJW1CtOsJR1jt++dYPnqeNgI3guxhJaIEN0+B4IoMlS3tiRc4xhRqoo8slg994YJigUP
 GGXGWr6jOiwW+CIsbAcpYO3GDAFxvls5iP9UDpSccibXt7UexFcLuF6eZC1GtPVS0RIJ
 7x/28WFKdNLMACKVUN1SU4jnXhEMhpkZkMiGaItWcUxSZHqNPq4xsQIOq08rsRrAqlfR
 +YAA==
X-Gm-Message-State: AB4q+uGEuzV4S/ojosVKB+6YBYjymRv/ah9NQQEQ6O+dglmYT8IePnmd
 DVp7X2oNxxM2Wey8lql57UkD/dixnkxYrHTwpppdzZL4nEbvDnMdBhfJWuLBhlWscQu3cIX1iG+
 p8fMW
X-Gm-Gg: AZFdTZcaQYGD8rJXXa1Acsja2e3FZNbO0lEmFUkQD0He70nX/LfredVRNIRrIsebXH6
 LlFYCIFI8YOqm50LtTuBysXybS5PtXoeuqZEkZQD70825wiC7FS6jCXkaN88IldOIP1n+6chDZV
 0gDZ3Yh9PT7yAhPX41n0U72MhssfavokytJZRl/HLgtcURU294aSoakrVrAgph+hbSGdroioBtn
 TcNlYKARMQ0Ko0osCot9kPmU9B1bMLYyCAC4WtFX5LBvMCja6AKWtdHiBKuopqNGueT3OgroSVH
 K78GsvHJtdk9+6ecVo3wn1F1s9yMjzjsd1U6MLKW41S/bcyx2LthVi49KFzHWxfFuf03YKLJ2fz
 TWpBRvAXJjsER58m3KTMHoDJ/oTGvnjpoJ5ZyoDsYrHbJjo2vln80M2RZWco5x6VVz1RALWCls1
 Janhu+Y1FOEmxsHuHXmiNMYdmDHnbGeqLxi0aZEDLifY71QtGXIO4iLxgy3kHnRHdlkBfWYmgjc
 FHt6c+lYuszMU7HQZj/T0naaywcZgEWRAa/YsDiM7hcZ366SFcc/xr5p+Kt3iUluXdCzpypIxna
 xU6xG0HubDwl5Ei9zpXhMbPJaWsRgyv29tHx6J9/v9YUrxDGfUc=
X-Received: by 2002:adf:ef8a:0:b0:4a7:e4c7:2775 with SMTP id
 ffacd0b85a97d-4e34018e813mr2993146f8f.45.1796986695301; 
 Fri, 11 Dec 2026 02:58:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34290bd2esm5131703f8f.47.2026.12.11.02.58.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:58:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 4/6] ufs: add SpacemiT K3 UFS host controller driver
From: Guillaume La Roque <glaroque@baylibre.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-4-5623243c47e6@baylibre.com>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-4-5623243c47e6@baylibre.com>
Date: Fri, 11 Dec 2026 11:58:12 +0100
Message-Id: <179698669248.3573794.4539550569144551218.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986694; l=697;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=+RBh/iZgCgpwyvm5Tm1ObuLzAW4ZUuUiJQ/Gi/+ARCk=;
 b=poDurmUcri0wqrQ4bx1J0/vBf3waShFNQNIcz8ba4oU7Mn2eRNa1FPwss4dxjgmF7/fZMyP5z
 vLu5pgAjcyDCokQW+e1zFe40s38x/i6hRKjTLqsoqjyE1gnz9W6LLFc
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 11:11:31 +0100, Julien Stephan <jstephan@baylibre.com> wrote:
> Add support for the UFS host controller found on the SpacemiT K3
> SoC. The controller needs vendor specific M-PHY bring-up, UniPro
> attribute tuning before link startup and analog tuning around the
> power mode change. The M-PHY supports up to HS-G3 on two lanes.
> 
> Ported from the Linux driver posted by Yixun Lan [1], keeping its naming
> and structure to ease comparison; the hibernate, event and PM hooks are
> left out as U-Boot does not use them.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
